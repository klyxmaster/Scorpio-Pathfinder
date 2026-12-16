-- World map / minimap pins, path dots and the waypoint arrow for the current step.
local SCORPIO = ScorpioPathfinder
SCORPIO.Map = {}
local Map = SCORPIO.Map
local HBD = LibStub and LibStub("HereBeDragons-2.0", true)
local Pins = LibStub and LibStub("HereBeDragons-Pins-2.0", true)

-- The pins' textures, drawn by the original authoring tools's scripts/gen-addon-icons.ts: a badge per kind of step, the glow a
-- pin gets under the pointer, and a path's dots.
local ICONS = "Interface\\AddOns\\ScorpioPathfinder\\Icons\\"
local KIND_COLOR = {
  accept = { 0.96, 0.71, 0.18 }, turnin = { 0.96, 0.71, 0.18 }, objective = { 0.94, 0.33, 0.31 },
  flight = { 0.31, 0.76, 0.97 }, hearth = { 1, 0.66, 0.3 }, train = { 0.72, 0.58, 0.96 },
  vendor = { 0.35, 0.82, 0.54 }, ["goto"] = { 0.91, 0.93, 0.96 },
}
local VERB_KIND = {
  turnin = "turnin", accept = "accept", complete = "objective", kill = "objective", collect = "objective",
  use = "objective", fly = "flight", taxi = "flight", hearth = "hearth", train = "train", buy = "vendor", sell = "vendor",
}
-- when one place has several things to do, the badge shows the one that matters most
local KIND_RANK = { turnin = 1, accept = 2, objective = 3, flight = 4, train = 5, vendor = 6, hearth = 7 }

--- What a step's goto (its action number `at`) is for: the most telling action after it, up to the next goto (a
--- step's actions follow the place they happen at), else the whole step's. "goto" when there is nothing to tell.
function Map.KindOf(step, at)
  local actions = step.actions or {}
  local function best(from, to)
    local kind
    for i = from, to do
      local a = actions[i]
      local k = a and VERB_KIND[a.verb]
      if k and not (a.when and not SCORPIO.Conditions.Eval(a.when)) and (not kind or KIND_RANK[k] < KIND_RANK[kind]) then kind = k end
    end
    return kind
  end
  local stop = #actions
  for i = (at or 0) + 1, #actions do
    if actions[i].verb == "goto" then stop = i - 1; break end
  end
  return best((at or 0) + 1, stop) or best(1, #actions) or "goto"
end

-- How a pin shows how soon its step comes: size on the world map and the minimap, and whether it is grayed out.
local STATE = {
  now = { world = 22, mini = 18, label = "Now" },
  carried = { world = 19, mini = 16, label = "On the way" },
  next = { world = 16, mini = 13, gray = true, label = "Coming up" },
}

-- HereBeDragons re-parents an icon's frame onto the map it is shown on, so the world map and the minimap
-- each need their own frames: one pool per map type and kind (pins, path dots).
local pools = { world = {}, mini = {}, worldDot = {}, miniDot = {} }

local function stepIndex(step)
  local g = SCORPIO.Steps.guide
  for i, s in ipairs(g and g.steps or {}) do
    if s == step then return i end
  end
end

--- The pin's tooltip: which step and how soon, what it says, where, and how far.
local function showTip(self)
  local info = self.info
  if not info then return end
  self:SetSize(self.size * 1.35, self.size * 1.35)
  self.glow:SetVertexColor(unpack(KIND_COLOR[info.kind] or KIND_COLOR["goto"]))
  self.glow:Show()
  -- above the pins around it while the pointer is on it
  self.level = self:GetFrameLevel()
  self:SetFrameLevel(self.level + 20)
  GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
  local n = stepIndex(info.step)
  GameTooltip:AddDoubleLine(n and ("Step " .. n) or "Step", STATE[info.state].label, 1, 0.82, 0, 0.7, 0.7, 0.7)
  for _, line in ipairs(SCORPIO.UI and SCORPIO.UI.StepLines and SCORPIO.UI:StepLines(info.step) or {}) do GameTooltip:AddLine(line, 1, 1, 1, true) end
  local where = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(info.map)
  local away = ""
  if HBD then
    local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(info.x / 100, info.y / 100, info.map)
    local px, py, pinst = HBD:GetPlayerWorldPosition()
    local _, yards
    if wx and px and inst == pinst then _, yards = HBD:GetWorldVector(inst, px, py, wx, wy) end
    if yards then away = string.format("  ·  %d yd away", math.floor(yards + 0.5)) end
  end
  GameTooltip:AddLine(string.format("%s %.1f, %.1f%s", where and where.name or "", info.x, info.y, away), 0.6, 0.6, 0.6)
  GameTooltip:Show()
end

local function hideTip(self)
  self:SetSize(self.size, self.size)
  self.glow:Hide()
  if self.level then self:SetFrameLevel(self.level) end
  GameTooltip:Hide()
end

--- Pin `i` of a pool, set up for one goto of a step.
local function pin(pool, i, info, size)
  local list = pools[pool]
  local f = list[i]
  if not f then
    f = CreateFrame("Frame", nil, UIParent)
    f.icon = f:CreateTexture(nil, "ARTWORK")
    f.icon:SetAllPoints()
    f.glow = f:CreateTexture(nil, "OVERLAY")
    f.glow:SetTexture(ICONS .. "glow")
    f.glow:SetBlendMode("ADD")
    f.glow:SetPoint("TOPLEFT", -6, 6)
    f.glow:SetPoint("BOTTOMRIGHT", 6, -6)
    f.glow:Hide()
    if pool == "world" then
      -- the step's number, so the order shows on the map
      f.num = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
      f.num:SetPoint("TOPLEFT", f, "BOTTOMRIGHT", -6, 6)
    end
    f:EnableMouse(true)
    f:SetScript("OnEnter", showTip)
    f:SetScript("OnLeave", hideTip)
    list[i] = f
  end
  f.info, f.size = info, size
  f:SetSize(size, size)
  f.icon:SetTexture(ICONS .. info.kind)
  local gray = STATE[info.state].gray
  f.icon:SetDesaturated(gray and true or false)
  f:SetAlpha(gray and 0.8 or 1)
  if f.num then
    local n = info.state ~= "now" and stepIndex(info.step)
    f.num:SetText(n and tostring(n) or "")
  end
  f.glow:Hide()
  return f
end

--- Dot `i` of a path pool.
local function dot(pool, i, color, size)
  local list = pools[pool]
  local f = list[i]
  if not f then
    f = CreateFrame("Frame", nil, UIParent)
    f.tex = f:CreateTexture(nil, "OVERLAY")
    f.tex:SetAllPoints()
    f.tex:SetTexture(ICONS .. "dot")
    list[i] = f
  end
  f:SetSize(size, size)
  f.tex:SetVertexColor(unpack(color))
  return f
end

local PATH_SPACING = 20 -- yards between path dots
local PATH_MAX_DOTS = 200 -- per refresh, to keep long routes cheap
local PATH_COLOR = { 0.35, 0.75, 1, 0.95 }

--- Dots along a path of { x, y } map percentages, about `spacing` apart. `length(p, q)` gives a segment's
--- length in yards (nil when unknown, which falls back to 8 dots per segment). `closed` joins the last
--- point back to the first. Returns at most `max` points.
function Map.PathDots(points, closed, length, spacing, max)
  local out = {}
  local n = #points
  local segments = closed and n > 2 and n or n - 1
  for i = 1, segments do
    local p, q = points[i], points[i % n + 1]
    local len = length(p, q)
    local steps = len and math.max(1, math.floor(len / spacing + 0.5)) or 8
    for k = 0, steps - 1 do
      if #out >= max then return out end
      local t = k / steps
      out[#out + 1] = { p[1] + (q[1] - p[1]) * t, p[2] + (q[2] - p[2]) * t }
    end
  end
  if not closed and n > 0 and #out < max then out[#out + 1] = { points[n][1], points[n][2] } end
  return out
end

local function zoneId(guide, zone)
  if type(zone) == "number" then return zone end
  return guide.names and guide.names.zone and guide.names.zone[zone]
end

local arrow
local target -- { map, x, y, action, reach, label } where reach is the radius that counts as arriving
local manual -- temporary player-selected GPS destination; never a guide completion action

local function point(guide, a)
  if not a or not a.args then return nil end
  if a.verb ~= "goto" and a.verb ~= "waypoint" then return nil end
  local map = zoneId(guide, a.args[1])
  local x, y = a.args[2], a.args[3]
  if not map or type(x) ~= "number" or type(y) ~= "number" or x < 0 or x > 100 or y < 0 or y > 100 then return nil end
  return {map=map, x=x, y=y, action=a}
end

-- A displayed objective belongs to the preceding goto in its authored group,
-- even when that goto's quest-completion condition is now false.
function Map.ObjectiveDestination(step, guide, action)
  local p
  for _, a in ipairs(step.actions or {}) do
    if a == action then
      return point(guide, a) or p
    end
    if a.verb == "goto" then p = point(guide, a) end
  end
end

-- Bare coordinate pairs inherit the step's map when unambiguous. A named
-- zone in the line can override it. Never guess between multiple step maps.
function Map.LineDestinations(step, guide, text, action, displayed)
  local out, seen = {}, {}
  local associated = action and Map.ObjectiveDestination(step, guide, action)
  local default, ambiguous
  for _, a in ipairs(step.actions or {}) do
    local p = point(guide, a)
    if p then
      if default and default ~= p.map then ambiguous = true end
      default = p.map
    end
  end
  if ambiguous then default = nil end
  local text = (text or ""):gsub("|T.-|t", ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
  local function add(p)
    if not p then return end
    local key = string.format("%s:%.5f:%.5f", p.map, p.x, p.y)
    if not seen[key] then p.step=step; seen[key] = true; out[#out+1] = p end
  end
  local pos = 1
  local previousEnd = 0
  local lastMap
  while true do
    local i,j,sx,sy = text:find("(%d+%.?%d*)%s*,%s*(%d+%.?%d*)", pos)
    if not i then break end
    pos = j+1
    local x,y = tonumber(sx),tonumber(sy)
    local prior, following = text:sub(i-1,i-1), text:sub(j+1,j+1)
    local context = text:sub(previousEnd+1,i-1):lower()
    local parentheses = context:match("%(%s*$") and text:sub(j+1):match("^%s*%)")
    local explicit = sx:find(".",1,true) or sy:find(".",1,true) or parentheses
      or context:find("coord",1,true) or context:find("/way",1,true)
    if explicit and not prior:match("[%w%.%-]") and not following:match("[%d%%/]") and not text:sub(j+1,j+2):match("^%.%d") and x and y and x<=100 and y<=100 then
      local named, longest
      for k,v in pairs(guide.names and guide.names.zone or {}) do
        local name,id=k,v
        if type(name) == "number" then name,id = id,name end
        if type(name) == "string" and type(id) == "number" and context:find(name:lower(),1,true) and (not longest or #name>longest) then
          named,longest=id,#name
        end
      end
      local map = named or lastMap or (displayed and displayed.map) or (associated and associated.map) or default
      if not map and not ambiguous and SCORPIO.Steps and step==SCORPIO.Steps:Current() and C_Map and C_Map.GetBestMapForUnit then
        map=C_Map.GetBestMapForUnit("player")
      end
      if map then
        local matching = displayed or associated
        if matching and matching.map==map and matching.x==x and matching.y==y then add(matching)
        else add({map=map,x=x,y=y,action={verb="goto",args={map,x,y},opts={}}}) end
        lastMap=map
      end
      previousEnd=j
    end
  end
  if #out==0 then add(displayed or associated) end
  return out
end

function Map:SelectDestination(p)
  if not p then return end
  local steps = SCORPIO.Steps
  if manual and manual.map==p.map and manual.x==p.x and manual.y==p.y then
    manual=nil
    SCORPIO.Print("Automatic GPS navigation restored.")
  else
    manual={map=p.map,x=p.x,y=p.y,action=p.action or {verb="goto",args={p.map,p.x,p.y},opts={}},
      label="Selected",step=p.step or steps:Current(),guide=steps.guide,origin=steps:Current(),manual=true}
    SCORPIO.Print("GPS selected: %s %.2f, %.2f",Map.ZoneName(p.map),p.x,p.y)
  end
  Map:Refresh()
end

function Map:ClearDestination()
  if not manual then return end
  manual=nil
  SCORPIO.Print("Automatic GPS navigation restored.")
  Map:Refresh()
end

--- Where the player's corpse lies while they are dead: a target for the arrow, or nil (alive, or the client can't
--- say, as before releasing the spirit). Asked of the map the player is on, then its parents: a ghost released to
--- a graveyard in the next zone finds the corpse on the continent's map.
function Map.CorpseTarget()
  if not (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) then return nil end
  if not (C_DeathInfo and C_DeathInfo.GetCorpseMapPosition and C_Map and C_Map.GetBestMapForUnit) then return nil end
  local map = C_Map.GetBestMapForUnit("player")
  for _ = 1, 6 do
    if not map or map == 0 then return nil end
    local pos = C_DeathInfo.GetCorpseMapPosition(map)
    local x, y
    if pos then x, y = pos.x, pos.y end
    if x and y and (x > 0 or y > 0) then return { map = map, x = x * 100, y = y * 100, label = "Corpse" } end
    local info = C_Map.GetMapInfo and C_Map.GetMapInfo(map)
    map = info and info.parentMapID
  end
end

-- Route state for the current step lives in SCORPIO.Steps:Reached(): the gotos and waypoints reached so far. Like
-- RestedXP, a route is walked in order: the arrow shows the first open point, and a `loop` step starts over once
-- all are reached. A player who cuts a corner or comes from elsewhere would never stand on the points behind them,
-- so SCORPIO.Steps:Passed() holds the points they went beyond (Map.SkipAhead, Map.SeedRoute): skipped by the arrow, but
-- never counted as reached, so a goto the step needs is still walked to.

-- how often the arrow looks for a later point the player has got to, in seconds
local SKIP_EVERY = 0.25
-- a point without a radius counts as got to within this many yards, for skipping only (it is never reached)
local SKIP_REACH = 15
-- how far beside a route segment the player may stand, in yards, for the route to start there (at least; twice
-- the segment's first point's radius when that is more)
local CORRIDOR = 30

local function onMap(a)
  return type(a.args[2]) == "number" and type(a.args[3]) == "number" and not (a.when and not SCORPIO.Conditions.Eval(a.when))
end

--- The open points of a step's route, in order, and whether any point was reached or passed.
--- gotos: radius 0 is a pin only (no arrow), unless optional; reached and done gotos are skipped. Any goto
--- with a radius above 0 is reached there, optional ones too (RestedXP's `.goto zone,x,y,35,0`).
--- waypoints: arrow only; without a radius (or radius 0) they are never reached and count as low.
--- `completes`: a goto the step needs the player to stand at, which nothing skips.
local function routePoints(step, g)
  local reached, passed = SCORPIO.Steps:Reached(), SCORPIO.Steps:Passed()
  local points, anyReached = {}, false
  for _, a in ipairs(step.actions or {}) do
    local o = a.opts or {}
    local r = tonumber(o.radius)
    local map = (a.verb == "goto" or a.verb == "waypoint") and onMap(a) and zoneId(g, a.args[1])
    if map then
      if reached[a] or passed[a] then anyReached = true end
      local open, low
      if a.verb == "goto" then
        open = not (r == 0 and not o.optional) and SCORPIO.Steps:ActionDone(a) ~= true
        low = o.low or (r == 0)
      else
        open = true
        low = o.low or not r or r <= 0
      end
      if open and not reached[a] and not passed[a] then
        points[#points + 1] = {
          map = map, x = a.args[2], y = a.args[3], action = a, reach = r and r > 0 and r or nil, low = low and true or false,
          completes = a.verb == "goto" and r ~= nil and r > 0 and not o.optional,
        }
      end
    end
  end
  return points, anyReached
end

--- The arrow's target for a step: the first open point in order, normal priority before `low`. It carries its
--- route (`route`, `index`) for skipping ahead.
local function pickTarget(step, g)
  local points, anyReached = routePoints(step, g)
  local first, firstLow
  for i, p in ipairs(points) do
    if not p.low then first = i; break end
    firstLow = firstLow or i
  end
  local i = first or firstLow
  if not i then
    if anyReached and SCORPIO.Steps.FlagOn(step, "loop") then
      local reached, passed = SCORPIO.Steps:Reached(), SCORPIO.Steps:Passed()
      for k in pairs(reached) do reached[k] = nil end
      for k in pairs(passed) do passed[k] = nil end
      return pickTarget(step, g)
    end
    return nil
  end
  local t = points[i]
  t.step, t.route, t.index = step, points, i
  return t
end

-- Human-readable destination, shared by the guide and navigation arrow.
function Map.ZoneName(map, fallback)
  local info = map and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
  return (info and info.name) or fallback or (map and ("Map " .. tostring(map))) or "Unknown destination"
end

function Map.StepDestination(step, g)
  local points = routePoints(step, g)
  local selected
  for _, point in ipairs(points) do
    selected = selected or point
    if not point.low then selected = point; break end
  end
  return selected
end

function Map.IsLocalDestination(map)
  local current = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
  for _ = 1, 6 do
    if not current or current == 0 then break end
    if current == map then return true end
    local info = C_Map.GetMapInfo(current)
    current = info and info.parentMapID
  end
  return false
end

-- a point's world position, worked out once (false when the map has none)
local function world(p)
  if p.wx == nil then
    local wx, wy, inst = HBD:GetWorldCoordinatesFromZone(p.x / 100, p.y / 100, p.map)
    if type(wx) == "number" and type(wy) == "number" then p.wx, p.wy, p.inst = wx, wy, inst else p.wx = false end
  end
  return p.wx
end

local function yards(x1, y1, x2, y2) return math.sqrt((x2 - x1) ^ 2 + (y2 - y1) ^ 2) end

-- the last point of a route that skipping may consider, from point `from` on: up to and with the first goto the
-- step needs, since the points after it come after it
local function skipLimit(route, from)
  for i = from, #route do
    if route[i].completes then return i end
  end
  return #route
end

local function pass(route, upto)
  local passed = SCORPIO.Steps:Passed()
  for i = 1, upto do
    if not route[i].completes then passed[route[i].action] = true end
  end
end

--- Skipping ahead: when the player is within reach of a point after the arrow's target, the points before it are
--- passed. Only reaching a point counts (not being nearer to it), since waypoints lead around what lies in the
--- straight line. Not on a `loop` step: there the route starts over at its last point, and skipping to it again
--- would never let it. true when something was passed.
function Map.SkipAhead(t, px, py, inst)
  local route = t and t.route
  if not route or not HBD or SCORPIO.Steps.FlagOn(t.step, "loop") then return false end
  for k = skipLimit(route, t.index), t.index + 1, -1 do
    local p = route[k]
    if world(p) and p.inst == inst and yards(px, py, p.wx, p.wy) <= (p.reach or SKIP_REACH) then
      pass(route, k - 1)
      return true
    end
  end
  return false
end

--- Where a step's route starts, when it comes up: if the player stands beside one of its segments (within the
--- corridor) and beyond its first point, the points before that segment's end are passed. true when something was.
function Map.SeedRoute(step, g, px, py, inst)
  if not HBD then return false end
  local route = routePoints(step, g)
  local best, bestD
  for i = 1, skipLimit(route, 1) - 1 do
    local a, b = route[i], route[i + 1]
    if world(a) and world(b) and a.inst == inst and b.inst == inst then
      local dx, dy = b.wx - a.wx, b.wy - a.wy
      local len2 = dx * dx + dy * dy
      local along = len2 > 0 and ((px - a.wx) * dx + (py - a.wy) * dy) / len2 or 0
      if along > 0 then
        along = math.min(along, 1)
        local d = yards(px, py, a.wx + along * dx, a.wy + along * dy)
        if d <= math.max(CORRIDOR, 2 * (a.reach or SKIP_REACH)) and (not bestD or d < bestD) then best, bestD = i, d end
      end
    end
  end
  if best then pass(route, best) end
  return best ~= nil
end

-- once per step, the first time the player's position is known while it is worked on (not for loops, whose route
-- has no start)
local function seedRoute(step, g)
  local seeded = SCORPIO.Steps:Seeded()
  if seeded[step] or not HBD or SCORPIO.Steps.FlagOn(step, "loop") then return end
  local px, py, inst = HBD:GetPlayerWorldPosition()
  if type(px) ~= "number" or type(py) ~= "number" then return end
  seeded[step] = true
  Map.SeedRoute(step, g, px, py, inst)
end

local function ensureArrow()
  if arrow then return arrow end
  arrow = CreateFrame("Frame", "ScorpioPathfinderArrow", UIParent)
  arrow:SetSize(56, 90)
  SCORPIO.RestorePosition(arrow, "arrowPosition", { "CENTER", "CENTER", 0, 200 })
  arrow:SetMovable(true)
  arrow:SetClampedToScreen(true)
  arrow:EnableMouse(true)
  arrow:RegisterForDrag("LeftButton")
  arrow:SetScript("OnMouseUp", function(_, button)
    if button=="RightButton" then Map:ClearDestination() end
  end)
  arrow:SetScript("OnDragStart", function(self) if not SCORPIO.db.settings.locked then self:StartMoving() end end)
  arrow:SetScript("OnDragStop", function(self) SCORPIO.SavePosition(self, "arrowPosition") end)
  arrow.tex = arrow:CreateTexture(nil, "ARTWORK")
  arrow.tex:SetTexture("Interface\\Minimap\\MinimapArrow")
  arrow.tex:SetPoint("TOP")
  arrow.tex:SetSize(48, 48)
  arrow.heightBars = CreateFrame("Frame", nil, arrow)
  arrow.heightBars:SetSize(28, 32)
  arrow.heightBars:SetPoint("LEFT", arrow.tex, "RIGHT", 3, 0)
  arrow.heightBars.bars = {}
  for i=1,3 do
    local bar=arrow.heightBars:CreateTexture(nil,"ARTWORK")
    bar:SetSize(22,5)
    bar:SetPoint("TOPLEFT",3,-(i-1)*9)
    arrow.heightBars.bars[i]=bar
  end
  arrow.heightBars.amount=arrow.heightBars:CreateFontString(nil,"OVERLAY","GameFontNormalSmall")
  arrow.heightBars.amount:SetPoint("TOP",arrow.heightBars,"BOTTOM",0,0)
  arrow.heightBars:Hide()
  local function showHeight(dz,source)
    local known=type(dz)=="number" and dz==dz and math.abs(dz)<math.huge
    local active=known and (dz>5 and 1 or (dz<-5 and 3 or 2))
    local colors={{0.55,1,0.1},{1,0.9,0.15},{1,0.47,0.08}}
    for i,bar in ipairs(arrow.heightBars.bars) do
      if known and i==active then
        bar:SetColorTexture(colors[i][1],colors[i][2],colors[i][3],1)
      elseif known then
        bar:SetColorTexture(0.15,0.15,0.15,0.85)
      else
        bar:SetColorTexture(0.45,0.45,0.45,0.9)
      end
    end
    if known then
      local amount=math.abs(dz)<0.5 and "0" or string.format("%+.0f",dz)
      arrow.heightBars.amount:SetText((source=="terrain" and "~" or "")..amount.." yd")
    else
      arrow.heightBars.amount:SetText("? yd")
    end
    arrow.heightBars:Show()
  end
  arrow.dist = arrow:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  arrow.zone = arrow:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  arrow.zone:SetPoint("TOP", arrow.tex, "BOTTOM", 0, -2)
  arrow.zone:SetTextColor(0.91, 0.76, 0.49)
  arrow.dist:SetPoint("TOP", arrow.zone, "BOTTOM", 0, -2)
  -- Smooth the world bearing over a fraction of a second so the arrow glides instead of
  -- ticking. Character facing still applies immediately; a new destination resets it.
  local BEARING_RATE = 8 -- per second: about 90% of a change is shown within 0.3 s
  local function hideDirection(self)
    self.tex:Hide()
    self.rot, self.bearing, self.bearingKey = nil, nil, nil
  end
  arrow:SetScript("OnUpdate", function(self, elapsed)
    if not target or not HBD then self:Hide(); return end
    if self.zoneTarget ~= target then
      self.zoneTarget = target
      self.zone:SetText(Map.ZoneName(target.map, target.action and type(target.action.args[1]) == "string" and target.action.args[1] or nil))
    end
    if target.wx == nil then
      target.wx, target.wy, target.inst = HBD:GetWorldCoordinatesFromZone(target.x / 100, target.y / 100, target.map)
      target.wx = target.wx or false
    end
    local px, py, inst = HBD:GetPlayerWorldPosition()
    if type(px) ~= "number" or type(py) ~= "number" or type(target.wx) ~= "number" or
       type(target.wy) ~= "number" or inst ~= target.inst then
      showHeight()
      hideDirection(self)
      if self.shown ~= "?" then self.shown = "?"; self.dist:SetText("Distance unavailable") end
      return
    end
    self.heightWait=(self.heightWait or 0)-(elapsed or 0)
    if self.heightTarget~=target or self.heightWait<=0 then
      self.heightTarget=target
      self.heightWait=0.25
      local dz,source
      if SCORPIO.Elevation and not target.travel then dz,source=SCORPIO.Elevation.Delta(target) end
      showHeight(dz,source)
    end
    local angle, distance = HBD:GetWorldVector(inst, px, py, target.wx, target.wy)
    if type(distance) ~= "number" then
      hideDirection(self)
      if self.shown ~= "?" then self.shown = "?"; self.dist:SetText("Distance unavailable") end
      return
    end
    -- Advance an arrived guide waypoint before drawing its outdated bearing.
    -- The authored waypoint radius and quest completion logic are unchanged.
    self.skipWait = (self.skipWait or 0) - (elapsed or SKIP_EVERY)
    if self.skipWait <= 0 then
      self.skipWait = SKIP_EVERY
      if Map.SkipAhead(target, px, py, inst) then
        hideDirection(self); Map:Refresh()
        return
      end
    end
    if target.reach and distance <= target.reach then
      hideDirection(self)
      SCORPIO.Steps:Reached()[target.action] = true
      Map:Refresh()
      SCORPIO.Steps:Queue()
      return
    end
    -- Terrain routing changes the steering point, not the guide destination.
    local walk, pending
    local aimX, aimY = target.wx, target.wy
    if SCORPIO.Route and angle then
      local ok, sx, sy, left, status = pcall(SCORPIO.Route.Steer, target, px, py, inst, distance)
      if ok then
        pending = status
        if type(sx) == "number" and type(sy) == "number" then
          angle = HBD:GetWorldVector(inst, px, py, sx, sy)
          aimX, aimY, walk = sx, sy, left
        end
      end
    end
    if (walk and true or false) ~= self.routed then
      self.routed = walk and true or false
      if walk then self.tex:SetVertexColor(0.55, 0.9, 1) else self.tex:SetVertexColor(1, 1, 1) end
    end
    local facing = GetPlayerFacing and GetPlayerFacing()
    local unavailable = type(angle) ~= "number" or type(facing) ~= "number"
    if unavailable or distance < 0.5 then
      -- No reliable position or facing data right now.
      hideDirection(self)
    else
      local key = string.format("%s:%s:%.4f:%.4f", tostring(inst), tostring(target.map), target.wx, target.wy)
      if key ~= self.bearingKey or not self.bearing then
        -- new destination: show its direction at once (straight while its route is planned)
        self.bearing, self.bearingKey = angle, key
      elseif not pending then
        -- while a route is recalculated, hold the last direction steady instead of blinking out
        local diff = (angle - self.bearing + math.pi) % (2 * math.pi) - math.pi
        self.bearing = self.bearing + diff * math.min(1, (elapsed or 0) * BEARING_RATE)
      end
      local rot = self.bearing - facing
      if rot ~= self.rot then self.rot = rot; self.tex:SetRotation(rot) end
      self.tex:Show()
    end
    local text = (target.label and target.label .. ": " or "") .. math.floor(distance + 0.5) .. " yd" .. (Map.IsLocalDestination(target.map) and "" or " (direct)")
    if pending then text = text .. (pending == "recalculating" and "  ·  recalculating" or "  ·  planning route")
    elseif unavailable and distance >= 0.5 then text = text .. "  ·  direction unavailable"
    elseif walk and walk > distance * 1.05 then text = text .. "  ·  walk " .. math.floor(walk + 0.5) end
    if text ~= self.shown then self.shown = text; self.dist:SetText(text) end
  end)
  return arrow
end

--- The arrow's current target (nil when there is none).
function Map:Target() return target end

-- The waypoint ScorpioPathfinder last gave TomTom, and what it was for, so it is only replaced when the target moves.
local tomtom = { uid = nil, key = nil }

-- the first line of what the target's step says, without color codes, as the TomTom waypoint's title
local function tomtomTitle(t)
  if t.label then return "Scorpio Pathfinder: " .. t.label end
  local lines = t.step and SCORPIO.UI and SCORPIO.UI.StepLines and SCORPIO.UI:StepLines(t.step)
  local line = lines and lines[1]
  if type(line) ~= "string" or line == "" then return "Scorpio Pathfinder" end
  return (line:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""))
end

--- With TomTom installed (and "Set TomTom waypoints" on), its arrow follows ScorpioPathfinder's: one waypoint at the
--- current target, replaced as the target moves and removed when there is none. ScorpioPathfinder's own pins already show
--- the place, so TomTom's are left off, and TomTom doesn't clear it on arrival: the step engine moves it on.
function Map.SyncTomTom(t)
  local tt = _G.TomTom
  if not (tt and tt.AddWaypoint) or not SCORPIO.db.settings.tomtom then t = nil end
  local key = t and string.format("%s:%.2f:%.2f:%s", tostring(t.map), t.x, t.y, tomtomTitle(t))
  if key == tomtom.key then return end
  if tomtom.uid and tt and tt.RemoveWaypoint and (not tt.IsValidWaypoint or tt:IsValidWaypoint(tomtom.uid)) then
    tt:RemoveWaypoint(tomtom.uid)
  end
  tomtom.uid, tomtom.key = nil, key
  if not t then return end
  tomtom.uid = tt:AddWaypoint(t.map, t.x / 100, t.y / 100, {
    title = tomtomTitle(t), from = "ScorpioPathfinder", persistent = false, minimap = false, world = false,
    silent = true, cleardistance = 0, arrivaldistance = t.reach,
  })
end

--- Rebuild pins and the arrow for the current step.
function Map:Refresh()
  if not Pins then return end
  Pins:RemoveAllWorldMapIcons("ScorpioPathfinder")
  Pins:RemoveAllMinimapIcons("ScorpioPathfinder")
  target = nil
  local steps = SCORPIO.Steps
  local g = steps.guide
  local cur = steps:Current()
  if manual and (manual.guide ~= g or manual.origin ~= cur) then manual=nil end
  if not g or not cur then
    -- no guide, but a corpse to walk back to
    target = Map.CorpseTarget()
    if target and SCORPIO.db.settings.showArrow then ensureArrow():Show() elseif arrow then arrow:Hide() end
    Map.SyncTomTom(target)
    return
  end
  -- pins for gotos only; waypoints are arrow-only, as in RestedXP. Each shows what is done there (Map.KindOf), and
  -- how soon by its size: the current step's largest, carried steps', then the next two steps' grayed out.
  local n = 0
  local function add(step, state)
    for i, a in ipairs(step.actions or {}) do
      local map = a.verb == "goto" and onMap(a) and zoneId(g, a.args[1])
      if map then
        n = n + 1
        local info = { step = step, state = state, kind = Map.KindOf(step, i), map = map, x = a.args[2], y = a.args[3] }
        local s = STATE[state]
        Pins:AddWorldMapIconMap("ScorpioPathfinder", pin("world", n, info, s.world), map, a.args[2] / 100, a.args[3] / 100, HBD_PINS_WORLDMAP_SHOW_PARENT)
        -- only the current step's pins wait at the minimap's edge when they are out of its range
        Pins:AddMinimapIconMap("ScorpioPathfinder", pin("mini", n, info, s.mini), map, a.args[2] / 100, a.args[3] / 100, true, state == "now")
      end
    end
  end
  -- later steps first, so the current step's pins are drawn over theirs where they share a place
  for _, s in ipairs(steps:Upcoming(2)) do add(s, "next") end
  for _, s in ipairs(steps:Carried()) do add(s, "carried") end
  add(cur, "now")
  -- the current step's `path` lines, drawn as dots
  local dots = 0
  for _, a in ipairs(cur.actions or {}) do
    local map = a.verb == "path" and not (a.when and not SCORPIO.Conditions.Eval(a.when)) and zoneId(g, a.args[1])
    if map then
      local points = {}
      for k = 2, #a.args do
        local p = a.args[k]
        if type(p) == "table" and type(p[1]) == "number" and type(p[2]) == "number" then points[#points + 1] = p end
      end
      local function length(p, q)
        if not HBD then return nil end
        local x1, y1, i1 = HBD:GetWorldCoordinatesFromZone(p[1] / 100, p[2] / 100, map)
        local x2, y2, i2 = HBD:GetWorldCoordinatesFromZone(q[1] / 100, q[2] / 100, map)
        if not x1 or not x2 or i1 ~= i2 then return nil end
        return HBD:GetWorldDistance(i1, x1, y1, x2, y2)
      end
      for _, d in ipairs(Map.PathDots(points, a.opts and a.opts.loop, length, PATH_SPACING, PATH_MAX_DOTS - dots)) do
        dots = dots + 1
        Pins:AddWorldMapIconMap("ScorpioPathfinder", dot("worldDot", dots, PATH_COLOR, 7), map, d[1] / 100, d[2] / 100, HBD_PINS_WORLDMAP_SHOW_PARENT)
        Pins:AddMinimapIconMap("ScorpioPathfinder", dot("miniDot", dots, PATH_COLOR, 6), map, d[1] / 100, d[2] / 100, true, false)
      end
    end
  end
  -- the arrow follows the current step, or a carried step's place when the current one has none
  if not manual then
    for _, s in ipairs(steps:Working()) do
      seedRoute(s, g)
      target = pickTarget(s, g)
      if target then break end
    end
  end
  if manual then
    target=manual
    n=n+1
    local info={step=cur,state="now",kind="goto",map=manual.map,x=manual.x,y=manual.y}
    Pins:AddWorldMapIconMap("ScorpioPathfinder",pin("world",n,info,STATE.now.world),manual.map,manual.x/100,manual.y/100,HBD_PINS_WORLDMAP_SHOW_PARENT)
    Pins:AddMinimapIconMap("ScorpioPathfinder",pin("mini",n,info,STATE.now.mini),manual.map,manual.x/100,manual.y/100,true,true)
  end
  -- dead: the way back to the corpse comes before the guide's next place
  local corpse = Map.CorpseTarget()
  if corpse then target = corpse
  elseif target and SCORPIO.SmartTravel then
    local plan=SCORPIO.SmartTravel.Plan(target)
    local routed=SCORPIO.SmartTravel.Target(target,plan)
    target=routed or (manual and target==manual and target or nil)
  end
  if target and SCORPIO.db.settings.showArrow then ensureArrow():Show() elseif arrow then arrow:Hide() end

  Map.SyncTomTom(target)
end
