-- Scorpio Pathfinder: terrain routing for the waypoint arrow.
-- The arrow keeps its target (reaching it, skipping ahead and completing steps are unchanged); this only decides
-- where it points. When a walkable route over the terrain exists, the arrow points at the route's next turn and
-- tints blue, the text adds the walking distance, and the route shows as dots on the minimap and world map. With
-- no route (on a taxi, flying, too close, no height data, or no way found) it points straight at the target, as
-- before.
--
-- The height grid has no walls, so in capital cities, indoors, and wherever the ground isn't the grid's (holes,
-- bridges, caves) the terrain is not trusted. There the arrow follows learned trails instead: the places the player
-- has actually walked, recorded as they play (stored account-wide). Until a trail exists it points straight.
local SCORPIO = ScorpioPathfinder
local R = ScorpioPathfinderRouter
local Route = {}
SCORPIO.Route = Route
local HBD = LibStub and LibStub("HereBeDragons-2.0", true)
local Pins = LibStub and LibStub("HereBeDragons-Pins-2.0", true)

local NEAR = 35          -- closer than this, point straight at the target
local TURN = 7           -- max outdoor turn reach; narrower trails and short legs use smaller radii
local TRAIL_TURN = 3
local STEER_EVERY = 0.10
local STEER_MOVE = 1.5  -- yards: refresh early if movement would invalidate the cached bearing
local SWEEP_MAX = 15    -- never treat a teleport/large jump as traversing the route
local SWEEP_TIME = 0.6
local LOOK, TRAIL_LOOK = 15, 5      -- yards: aim this far ahead along the route, not at the next corner itself
local CORNER_CUT, TRAIL_CUT = 3, 1.5 -- yards: how far past a sharp bend the aim may slide (keeps it off walls)
local OFF_ROUTE = 40     -- further than this from the route: plan again from here
local OFF_TRAIL = 15     -- the same for a learned trail (streets are narrow)
local REPLAN_GAP = 0.8   -- seconds between plans for the same target; prompt, but bounded
local RETRY_AFTER = 30   -- seconds before a target with no route is tried again (or after moving 150 yards)
local BUDGET, COMBAT_BUDGET = 3, 1 -- milliseconds of searching per frame
local DOT_SPACING, DOT_MAX = 22, 90
local DOT_COLOR = { 0.35, 0.85, 1, 0.9 }
local ICON = "Interface\\AddOns\\ScorpioPathfinder\\Icons\\dot"

local st = {
  key = nil,       -- the target the route is for
  route = nil,     -- { map, pts = {{north, west}...}, length, partial, ... }
  at = 2,          -- index of the next turn in route.pts
  job = nil, jobKey = nil,
  failKey = nil, failTime = 0, failN = 0, failW = 0,
  planned = 0,     -- GetTime() of the last plan started
  last = nil,      -- text for /sp route
  steer = nil,     -- cached result between checks
  check = 0, seen = 0, inst = nil,
  request = nil, pending = nil, sample = nil,
  lastN = nil, lastW = nil,
}

local function on(key)
  local s = SCORPIO.db and SCORPIO.db.settings
  return s and s[key] ~= false
end

------------------------------------------------------------------------------------------------------------------
-- dots on the minimap and world map
------------------------------------------------------------------------------------------------------------------
local pools = { mini = {}, world = {} }
local drawn = nil

local function dot(pool, i, size)
  local f = pools[pool][i]
  if not f then
    f = CreateFrame("Frame", nil, UIParent)
    f.tex = f:CreateTexture(nil, "OVERLAY")
    f.tex:SetAllPoints()
    f.tex:SetTexture(ICON)
    f.tex:SetVertexColor(unpack(DOT_COLOR))
    pools[pool][i] = f
  end
  f:SetSize(size, size)
  return f
end

local function clearDots()
  if drawn and Pins then
    Pins:RemoveAllMinimapIcons("ScorpioPathfinderRoute")
    Pins:RemoveAllWorldMapIcons("ScorpioPathfinderRoute")
  end
  drawn = nil
end

local function drawDots(route, from, inst)
  clearDots()
  if not (Pins and route and on("routeDots")) then return end
  local pts = route.pts
  local n, carry = 0, 0
  for i = math.max(2, from), #pts do
    local a, b = pts[i - 1], pts[i]
    local dn, dw = b[1] - a[1], b[2] - a[2]
    local len = math.sqrt(dn * dn + dw * dw)
    local d = DOT_SPACING - carry
    while d < len and n < DOT_MAX do
      local t = d / len
      n = n + 1
      local north, west = a[1] + dn * t, a[2] + dw * t
      Pins:AddMinimapIconWorld("ScorpioPathfinderRoute", dot("mini", n, 5), inst, west, north, false)
      Pins:AddWorldMapIconWorld("ScorpioPathfinderRoute", dot("world", n, 5), inst, west, north, HBD_PINS_WORLDMAP_SHOW_PARENT)
      d = d + DOT_SPACING
    end
    carry = len - (d - DOT_SPACING)
  end
  drawn = n > 0 or nil
end

------------------------------------------------------------------------------------------------------------------
-- planning
------------------------------------------------------------------------------------------------------------------
local runner = CreateFrame("Frame")
runner:Hide()

local function finished(job)
  local route = job.route
  local ms = job.ms or 0
  if route then
    st.route, st.at, st.key, st.inst = route, 2, st.jobKey, job.inst
    st.last = string.format("%s%s: %.0f yd straight, %.0f yd by path, %d turns, %d cells, %.0f ms of work%s",
      route.city and "Street map, " or route.trail and "Walked trail, " or route.guess and "Terrain (height guess), " or (ScorpioPathfinderWalk and "Terrain (server walk map), " or "Terrain, "), route.partial and "part way" or "full route", route.direct, route.length, #route.pts - 2, route.nodes, ms,
      route.partial and " (the rest has no known way: the arrow points straight from the end)" or "")
    st.steer, st.pending, st.sample = nil, nil, nil
    st.check = 0 -- use the new route on the next arrow update, not a cached result
    drawDots(route, 2, job.inst)
  else
    st.route, st.key = nil, nil
    st.failKey, st.failTime = st.jobKey, GetTime()
    st.failN, st.failW = job.from[1], job.from[2]
    st.last = "No route: " .. tostring(job.why or "unknown") .. " (pointing straight)"
    st.steer, st.pending, st.sample = nil, nil, nil
    st.check = 0
    clearDots()
  end
  st.job, st.jobKey = nil, nil
end

runner:SetScript("OnUpdate", function(self)
  local job = st.job
  if not job then self:Hide(); return end
  local budget = (InCombatLockdown and InCombatLockdown()) and COMBAT_BUDGET or BUDGET
  local t0 = R.clock()
  local done = job:Run(budget)
  job.ms = (job.ms or 0) + (R.clock() - t0)
  if done then self:Hide(); finished(job) end
end)

local function plan(key, inst, pn, pw, tn, tw, trail)
  st.job = R.Job(inst, pn, pw, tn, tw, trail)
  st.job.inst = inst
  st.jobKey = key
  st.planned = GetTime()
  runner:Show()
end

-- reasons the terrain can't say anything about the way
local function blocked()
  if UnitOnTaxi and UnitOnTaxi("player") then return "on a flight" end
  if IsFlying and IsFlying() then return "flying" end
  if IsInInstance then
    local inside, kind = IsInInstance()
    if inside and kind ~= "none" then return "in an instance" end
  end
end

local function yards(n1, w1, n2, w2) return math.sqrt((n2 - n1) ^ 2 + (w2 - w1) ^ 2) end

------------------------------------------------------------------------------------------------------------------
-- learned trails
------------------------------------------------------------------------------------------------------------------
-- capital cities (UI map ids): built on top of flat ground, walls and all invisible to the height grid
local CITIES = { [1453] = true, [1454] = true, [1455] = true, [1456] = true, [1457] = true, [1458] = true }
local TRAIL_MAX = 40000 -- cells kept per map
local rec = { last = nil }

local function trailsFor(inst, create)
  local db = ScorpioPathfinderDB
  if type(db) ~= "table" or not inst then return end
  if not db.trails then
    if not create then return end
    db.trails = {}
  end
  local t = db.trails[inst]
  if not t and create then t = { adj = {}, n = 0 }; db.trails[inst] = t end
  return t
end

-- Trails that ship with the addon (Route/Cities.lua), merged with the player's own walked trails into one graph per
-- map, built the first time it is needed. Shipped trails mean city routes work on a fresh install.
local graphs = {}
local function mergeInto(g, src)
  if type(src) ~= "table" or type(src.adj) ~= "table" then return end
  for a, out in pairs(src.adj) do
    local mine = g.adj[a]
    if not mine then mine = {}; g.adj[a] = mine; g.n = g.n + 1 end
    for b in pairs(out) do
      mine[b] = true
      if not g.adj[b] then g.adj[b] = {}; g.n = g.n + 1 end
    end
  end
end
-- a built-in trail string (see Cities.lua) as a graph
local DIRS = { a = { 1, 0 }, b = { 1, -1 }, c = { 0, -1 }, d = { -1, -1 }, e = { -1, 0 }, f = { -1, 1 }, g = { 0, 1 }, h = { 1, 1 } }
local function decodeSeed(text)
  local adj = {}
  for code, dirs in text:gmatch("([0-9A-Z]+)([a-h]*);") do
    local k = tonumber(code, 36)
    if k then
      local out = adj[k] or {}
      adj[k] = out
      for ch in dirs:gmatch(".") do
        local d = DIRS[ch]
        out[k + d[1] * 50000 + d[2]] = true
      end
    end
  end
  return { adj = adj }
end

local function graphFor(inst)
  if not inst then return end
  local g = graphs[inst]
  if g then return g end
  local seed = ScorpioPathfinderRouteSeed and ScorpioPathfinderRouteSeed[inst]
  if type(seed) == "string" then seed = decodeSeed(seed) end
  local own = trailsFor(inst)
  if not seed and not own then return end
  g = { adj = {}, n = 0 }
  mergeInto(g, seed)
  mergeInto(g, own)
  graphs[inst] = g
  return g
end

local function playerMap() return C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player") end

--- Whether the height grid can be trusted where the player stands.
local function untrusted(inst, n, w, z)
  if CITIES[playerMap() or 0] then return "in a city" end
  if IsIndoors and IsIndoors() then return "indoors" end
  local ground = R.Height(inst, n, w)
  if not ground then return R.Covers(inst, n, w) and "under a building" or "off the height data" end
  if z and z ~= 0 and math.abs(z - ground) > 8 then return "on a bridge, ledge or cave floor" end
end

local function link(t, a, b)
  local adj = t.adj
  if not adj[a] then adj[a] = {}; t.n = t.n + 1 end
  if not adj[b] then adj[b] = {}; t.n = t.n + 1 end
  adj[a][b] = true
end

-- every 0.4 s: where the terrain can't be trusted, note the move since the last sample as trail links
local function record()
  if not (R and on("routeLearn")) then rec.last = nil; return end
  if (UnitOnTaxi and UnitOnTaxi("player")) or (IsFlying and IsFlying()) then rec.last = nil; return end
  local n, w, z, inst = UnitPosition("player")
  if type(n) ~= "number" or type(w) ~= "number" then rec.last = nil; return end
  local bad = untrusted(inst, n, w, z) and true or false
  local last = rec.last
  if last and last[3] == inst then
    local d = yards(last[1], last[2], n, w)
    if d < 1.5 then return end -- standing still (keep the old sample so slow walking still links up)
    if d <= 25 and (bad or last[4]) then
      local t = trailsFor(inst, true)
      local live = graphs[inst]
      if t and t.n < TRAIL_MAX then
        local steps = math.max(1, math.ceil(d / 2))
        local prev = R.TrailKey(last[1], last[2])
        for i = 1, steps do
          local f = i / steps
          local k = R.TrailKey(last[1] + (n - last[1]) * f, last[2] + (w - last[2]) * f)
          if k ~= prev then
            link(t, prev, k)
            if live then link(live, prev, k) end
            prev = k
          end
        end
      end
    end
  end
  rec.last = { n, w, inst, bad }
end

-- Distance to a finite leg and the *unclamped* projection along it.
local function distToSeg(pn, pw, a, b)
  local dn, dw = b[1] - a[1], b[2] - a[2]
  local L2 = dn * dn + dw * dw
  local along = L2 > 0 and ((pn - a[1]) * dn + (pw - a[2]) * dw) / L2 or 0
  local t = math.max(0, math.min(1, along))
  return yards(pn, pw, a[1] + dn * t, a[2] + dw * t), along
end

-- Advance along the chosen path in order. Never target a consumed turn again,
-- and never jump to a later parallel leg merely because it is nearer.
-- A short leg or a narrow/indoor trail needs a smaller capture radius.
local function nextTurn(route, at, pn, pw, previous)
  local pts = route.pts
  local sweepAt = 0
  while at < #pts do
    local a, b, c = pts[at - 1], pts[at], pts[at + 1]
    local inLen = yards(a[1], a[2], b[1], b[2])
    local outLen = yards(b[1], b[2], c[1], c[2])
    local limit = route.trail and TRAIL_TURN or TURN
    -- Keep genuine bends tighter than long straight segments; don't cut a
    -- corner through a wall just because a seven-yard arrival circle overlaps it.
    if inLen > 0.01 and outLen > 0.01 then
      local cosine = ((b[1]-a[1])*(c[1]-b[1]) + (b[2]-a[2])*(c[2]-b[2])) / (inLen*outLen)
      if cosine < 0.5 then limit = math.min(limit, route.trail and 2 or 4) end
    end
    local radius = math.min(limit, math.max(0.5, math.min(inLen, outLen) * 0.35))
    local currentD, along = distToSeg(pn, pw, a, b)
    local nextD, nextAlong = distToSeg(pn, pw, b, c)
    local close = yards(pn, pw, b[1], b[2]) <= radius
    -- A fast player may move through the small arrival circle between checks.
    -- Only use an actual short, recent movement sample, in travel order.
    local swept, fraction
    if previous then
      local d, t = distToSeg(b[1], b[2], previous, {pn, pw})
      if d <= radius and t >= sweepAt and t <= 1 then swept, fraction = true, t end
    end
    -- If already beyond this turn and on the immediate outgoing leg, move on.
    -- Being near an unrelated future leg or on the approach is not evidence.
    local crossed = along >= 1 and nextAlong > 0 and nextAlong <= 1.1 and nextD < currentD
    if not (inLen < 0.01 or close or swept or crossed) then break end
    if swept then sweepAt = fraction end
    at = at + 1
  end
  return at
end

-- The point LOOK yards further along the route from the player's place on the active leg. Aiming here instead of
-- at the next corner keeps the bearing steady: it never points back at a corner just passed, and it slides
-- smoothly round bends instead of swinging wildly in the last few yards before a corner.
local function lookAhead(route, at, along)
  local pts = route.pts
  local a, b = pts[at - 1], pts[at]
  local t = math.max(0, math.min(1, along))
  local cn, cw = a[1] + (b[1] - a[1]) * t, a[2] + (b[2] - a[2]) * t
  local remain = route.trail and TRAIL_LOOK or LOOK
  local cut = route.trail and TRAIL_CUT or CORNER_CUT
  local i = at
  while true do
    local q = pts[i]
    local seg = yards(cn, cw, q[1], q[2])
    if seg >= remain and seg > 0 then
      local f = remain / seg
      return cn + (q[1] - cn) * f, cw + (q[2] - cw) * f
    end
    if i >= #pts then return q[1], q[2] end
    remain = remain - seg
    -- past a sharp bend only look a little way round it, so the aim never cuts through the corner
    local p0, r = (i > 1) and pts[i - 1] or a, pts[i + 1]
    local inN, inW, outN, outW = q[1] - p0[1], q[2] - p0[2], r[1] - q[1], r[2] - q[2]
    local inL, outL = math.sqrt(inN * inN + inW * inW), math.sqrt(outN * outN + outW * outW)
    if inL > 0.01 and outL > 0.01 and (inN * outN + inW * outW) / (inL * outL) < 0.5 then
      remain = math.min(remain, cut)
    end
    cn, cw, i = q[1], q[2], i + 1
  end
end

local function drop(why)
  if st.job then st.job, st.jobKey = nil, nil; runner:Hide() end
  if st.route or drawn then st.route, st.key = nil, nil; clearDots() end
  st.steer, st.pending, st.sample = nil, nil, nil
  if why then st.last = "Pointing straight: " .. why end
end

--- Where the arrow should point for target `t` (which has its HereBeDragons world position in t.wx, t.wy, t.inst),
--- with the player at (px, py) on instance `inst`, `distance` yards away in a straight line.
--- Returns the steer point's HereBeDragons world x, y and the walking distance left.
--- A fourth result ("planning"/"recalculating") means direction is temporarily unknown.
--- No result and no status preserves the established straight-line fallback.
function Route.Steer(t, px, py, inst, distance)
  local now = GetTime()
  st.seen = now
  if not (R and on("routeArrow")) then drop(); st.check = 0; return end
  if not (t and type(t.wx) == "number" and type(t.wy) == "number" and distance) then drop(); st.check = 0; return end
  local why = blocked()
  if why then drop(why); st.check = 0; return end
  -- HereBeDragons' world x is west, y is north. Refreshes rebuild target
  -- tables, so compare actual coordinates, not table identity.
  local pn, pw, tn, tw = py, px, t.wy, t.wx
  local request = string.format("%s:%s:%.4f:%.4f", tostring(inst), tostring(t.map), tn, tw)
  if st.request ~= request then
    drop()
    st.request, st.check = request, 0
  end
  -- A pending or established route may go round a wall or cliff even when
  -- the final target is close in a straight line. Do not discard it at NEAR.
  if not st.route and not st.job and
     (distance < 12 or (distance < NEAR and not (R.CityAt and R.CityAt(inst, pn, pw)))) then
    drop(); st.check = 0; return
  end
  if now < st.check and st.lastN and yards(pn, pw, st.lastN, st.lastW) < STEER_MOVE then
    local cached = st.steer
    if cached then return cached[1], cached[2], cached[3] end
    return nil, nil, nil, st.pending
  end
  st.check = now + STEER_EVERY
  st.lastN, st.lastW = pn, pw
  st.steer, st.pending = nil, nil
  -- terrain, or the learned trails where the terrain can't be trusted (and on the way into a city, once near a trail)
  local trail
  local _, _, z = UnitPosition("player")
  local doubt = untrusted(inst, pn, pw, z)
  local trails = graphFor(inst)
  local cityMap = R.CityAt and R.CityAt(inst, pn, pw)
  -- on the way out of a town (target beyond its street map) the streets lead to the edge; near the edge the
  -- terrain takes over
  if cityMap and R.CityAt(inst, tn, tw) ~= cityMap and R.CityAt(inst, pn, pw, -40) ~= cityMap then cityMap = nil end
  if cityMap then
    -- a capital or town with a built-in street map: follow its streets
    trail = { city = cityMap, indoors = (IsIndoors and IsIndoors()) and true or false }
  elseif doubt or (CITIES[t.map] and trails and R.TrailNear(trails, pn, pw, 40)) then
    trail = trails
    if not (trail and R.TrailNear(trail, pn, pw, 16)) then
      drop(doubt and (doubt .. ": the height data has no walls here, and you have no walked trail here yet. The arrow learns the streets as you walk them.") or nil)
      return
    end
  end
  local mode = trail and (trail.city and ("c:" .. tostring(trail.city)) or "t") or "g"
  local key = request .. ":" .. mode
  if st.key ~= key then
    st.route, st.sample = nil, nil
    if drawn then clearDots() end
  end
  local route = st.route
  if not route then
    if st.jobKey == key then
      st.pending = "planning"; return nil, nil, nil, st.pending
    end
    if st.failKey == key and now - st.failTime < RETRY_AFTER and yards(pn, pw, st.failN, st.failW) < 150 then return end
    plan(key, inst, pn, pw, tn, tw, trail)
    st.pending = "planning"; return nil, nil, nil, st.pending
  end
  local pts = route.pts
  if #pts < 2 then drop(); return end
  local previous = st.sample
  if previous and (now - previous[3] > SWEEP_TIME or yards(pn, pw, previous[1], previous[2]) > SWEEP_MAX) then
    previous = nil
  end
  st.sample = {pn, pw, now}
  local at = nextTurn(route, math.max(2, st.at), pn, pw, previous)
  if at ~= st.at then st.at = at; drawDots(route, at, st.inst) end
  local activeD, along = distToSeg(pn, pw, pts[at - 1], pts[at])
  local corridor = route.trail and OFF_TRAIL or OFF_ROUTE
  -- If the player actually backtracks or leaves the committed leg, replan;
  -- do not resurrect an old turn or flash a direct bearing through a wall.
  local behind = along < 0 and activeD > (route.trail and 5 or 10)
  local overshot = at < #pts and along > 1 and activeD > (route.trail and TRAIL_TURN or TURN)
  if activeD > corridor or behind or overshot then
    if now - st.planned > REPLAN_GAP and not st.job then plan(key, inst, pn, pw, tn, tw, trail) end
    st.pending = "recalculating"; return nil, nil, nil, st.pending
  end
  -- We may briefly drift out of the corridor and return while a new job
  -- is running. If the committed leg is valid again, keep it; a late job
  -- starting from the off-route position would otherwise turn us around.
  if st.job and st.jobKey == key then
    st.job, st.jobKey = nil, nil
    runner:Hide()
  end
  local p = pts[at]
  local terminalRadius = route.trail and TRAIL_TURN or TURN
  local endpointSwept = previous and distToSeg(p[1], p[2], previous, {pn, pw}) <= terminalRadius
  if at == #pts and (route.partial or route.leaving) and
     (yards(pn, pw, p[1], p[2]) <= terminalRadius or endpointSwept) then
    -- The known path ends here. Let the existing direct/next-mode fallback take over;
    -- do not direct the player back to its endpoint after it has been reached.
    st.failKey, st.failTime, st.failN, st.failW = key, now, pn, pw
    drop("end of known path")
    return
  end
  local left = yards(pn, pw, p[1], p[2])
  for i = at + 1, #pts do left = left + yards(pts[i - 1][1], pts[i - 1][2], pts[i][1], pts[i][2]) end
  if route.partial then left = left + yards(p[1], p[2], tn, tw) end
  local aimN, aimW = lookAhead(route, at, along)
  st.steer = { aimW, aimN, left }
  return aimW, aimN, left
end

-- the arrow only asks while it is shown: once it stops asking, take the dots down
if C_Timer and C_Timer.NewTicker then
  C_Timer.NewTicker(1, function()
    if (drawn or st.job) and GetTime() - st.seen > 1.5 then drop() end
  end)
  C_Timer.NewTicker(0.4, function() pcall(record) end)
end

function Route.Command(rest)
  rest = (rest or ""):lower()
  if rest == "on" or rest == "off" then
    SCORPIO.Settings:Set("routeArrow", rest == "on")
    if rest == "off" then drop() end
    SCORPIO.Print("Terrain routing for the arrow is %s.", rest)
  elseif rest == "dots" then
    SCORPIO.Settings:Set("routeDots", not on("routeDots"))
    if not on("routeDots") then clearDots() elseif st.route then drawDots(st.route, st.at, st.inst) end
    SCORPIO.Print("Route dots are %s.", on("routeDots") and "on" or "off")
  elseif rest == "learn" then
    SCORPIO.Settings:Set("routeLearn", not on("routeLearn"))
    SCORPIO.Print("Learning walked trails is %s.", on("routeLearn") and "on" or "off")
  elseif rest == "forget" then
    local _, _, _, inst = UnitPosition("player")
    if ScorpioPathfinderDB and ScorpioPathfinderDB.trails and inst then ScorpioPathfinderDB.trails[inst] = nil end
    if inst then graphs[inst] = nil end
    drop()
    st.key, st.check, st.failKey = nil, 0, nil
    SCORPIO.Print("Forgot the walked trails on this continent.")
  elseif rest == "again" then
    drop()
    st.failKey, st.key, st.check = nil, nil, 0
    SCORPIO.Print("The route will be planned again.")
  else
    local _, _, _, inst = UnitPosition("player")
    local t = graphFor(inst)
    SCORPIO.Print("Terrain routing: %s (dots %s, learning trails %s, %d trail cells here, built-in and walked). /sp route on | off | dots | learn | forget | again", on("routeArrow") and "on" or "off", on("routeDots") and "on" or "off", on("routeLearn") and "on" or "off", t and t.n or 0)
    SCORPIO.Print(st.job and "Planning..." or st.last or "No route planned yet.")
  end
end
