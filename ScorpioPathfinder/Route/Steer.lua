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
local TURN = 7           -- a turn counts as reached within this many yards
local OFF_ROUTE = 40     -- further than this from the route: plan again from here
local OFF_TRAIL = 15     -- the same for a learned trail (streets are narrow)
local REPLAN_GAP = 3     -- seconds between plans for the same target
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
    st.last = string.format("%s%s: %d yd straight, %d yd by path, %d turns, %d cells, %.0f ms of work%s",
      route.city and "Street map, " or route.trail and "Walked trail, " or route.guess and "Terrain (height guess), " or (ScorpioPathfinderWalk and "Terrain (server walk map), " or "Terrain, "), route.partial and "part way" or "full route", route.direct, route.length, #route.pts - 2, route.nodes, ms,
      route.partial and " (the rest has no known way: the arrow points straight from the end)" or "")
    st.steer = nil
    drawDots(route, 2, job.inst)
  else
    st.route, st.key = nil, nil
    st.failKey, st.failTime = st.jobKey, GetTime()
    st.failN, st.failW = job.from[1], job.from[2]
    st.last = "No route: " .. tostring(job.why or "unknown") .. " (pointing straight)"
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

local function distToSeg(pn, pw, a, b)
  local dn, dw = b[1] - a[1], b[2] - a[2]
  local L2 = dn * dn + dw * dw
  local t = L2 > 0 and math.max(0, math.min(1, ((pn - a[1]) * dn + (pw - a[2]) * dw) / L2)) or 0
  return yards(pn, pw, a[1] + dn * t, a[2] + dw * t)
end

local function drop(why)
  if st.job then st.job, st.jobKey = nil, nil; runner:Hide() end
  if st.route or drawn then st.route, st.key = nil, nil; clearDots() end
  st.steer = nil
  if why then st.last = "Pointing straight: " .. why end
end

--- Where the arrow should point for target `t` (which has its HereBeDragons world position in t.wx, t.wy, t.inst),
--- with the player at (px, py) on instance `inst`, `distance` yards away in a straight line.
--- Returns the steer point's HereBeDragons world x, y and the walking distance left, or nothing to point straight.
function Route.Steer(t, px, py, inst, distance)
  local now = GetTime()
  st.seen = now
  if now < st.check then
    local s = st.steer
    if s then return s[1], s[2], s[3] end
    return
  end
  st.check = now + 0.2
  st.steer = nil
  if not (R and on("routeArrow")) then drop(); return end
  if not (t and t.wx and distance) then drop(); return end
  -- close by, point straight (in a city only when very close: walls stand between nearby places)
  if distance < 12 or (distance < NEAR and not (R.CityAt and R.CityAt(inst, py, px))) then drop(); return end
  local why = blocked()
  if why then drop(why); return end
  -- HereBeDragons' world x is west, y is north
  local pn, pw, tn, tw = py, px, t.wy, t.wx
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
  local key = string.format("%s:%d:%d:%s", tostring(inst), tn, tw, trail and (trail.city and "c" or "t") or "g")
  if st.key ~= key then
    st.route = nil
    if drawn then clearDots() end
  end
  local route = st.route
  if not route then
    if st.jobKey == key then return end
    if st.failKey == key and now - st.failTime < RETRY_AFTER and yards(pn, pw, st.failN, st.failW) < 150 then return end
    if st.jobKey ~= key or now - st.planned > REPLAN_GAP then plan(key, inst, pn, pw, tn, tw, trail) end
    return
  end
  -- where along the route the player is: the nearest of the next few legs
  local pts = route.pts
  local best, bestD = nil, math.huge
  for i = math.max(2, st.at - 1), math.min(#pts, st.at + 6) do
    local d = distToSeg(pn, pw, pts[i - 1], pts[i])
    if d < bestD then best, bestD = i, d end
  end
  if not best or bestD > (route.trail and OFF_TRAIL or OFF_ROUTE) then
    -- wandered off (or took a shortcut the grid doesn't know): plan again from here, pointing straight meanwhile
    if now - st.planned > REPLAN_GAP and not st.job then plan(key, inst, pn, pw, tn, tw, trail) end
    return
  end
  local at = best
  while at < #pts and yards(pn, pw, pts[at][1], pts[at][2]) < TURN do at = at + 1 end
  if at ~= st.at then st.at = at; drawDots(route, at, st.inst) end
  local p = pts[at]
  if at == #pts and route.partial and yards(pn, pw, p[1], p[2]) < TURN then return end
  local left = yards(pn, pw, p[1], p[2])
  for i = at + 1, #pts do left = left + yards(pts[i - 1][1], pts[i - 1][2], pts[i][1], pts[i][2]) end
  if route.partial then left = left + yards(p[1], p[2], tn, tw) end
  st.steer = { p[2], p[1], left }
  return p[2], p[1], left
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
    st.key, st.route = nil, nil
    clearDots()
    SCORPIO.Print("Forgot the walked trails on this continent.")
  elseif rest == "again" then
    st.failKey, st.key, st.route = nil, nil, nil
    clearDots()
    SCORPIO.Print("The route will be planned again.")
  else
    local _, _, _, inst = UnitPosition("player")
    local t = graphFor(inst)
    SCORPIO.Print("Terrain routing: %s (dots %s, learning trails %s, %d trail cells here, built-in and walked). /sp route on | off | dots | learn | forget | again", on("routeArrow") and "on" or "off", on("routeDots") and "on" or "off", on("routeLearn") and "on" or "off", t and t.n or 0)
    SCORPIO.Print(st.job and "Planning..." or st.last or "No route planned yet.")
  end
end
