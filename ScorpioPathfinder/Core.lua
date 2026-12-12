-- ScorpioPathfinder: core namespace, guide registry, saved variables, events, slash commands.
local ADDON_NAME = ...
ScorpioPathfinder = ScorpioPathfinder or {}
local SCORPIO = ScorpioPathfinder
SCORPIO.version = "1.2.86"
SCORPIO.guides = {}      -- id -> compiled guide table
SCORPIO.guideOrder = {}  -- ids in registration order
SCORPIO.modules = {}

-- Resolve the previous bundled names without registering duplicate guides.
function SCORPIO.ResolveGuideID(id)
  if not id then return nil end
  if SCORPIO.guides[id] then return id end
  local new = SCORPIO.GuideAliases and SCORPIO.GuideAliases[id]
  if new and SCORPIO.guides[new] then return new end
  return id
end

function SCORPIO.MigrateGuideNames()
  local db = SCORPIO.db
  for old, new in pairs(SCORPIO.GuideAliases or {}) do
    -- A separately imported guide with the old ID remains independent.
    if not SCORPIO.guides[old] and SCORPIO.guides[new] then
      if db.progress[old] and not db.progress[new] then
        db.progress[new] = db.progress[old]
        db.progress[old] = nil
      end
      if db.currentGuide == old then db.currentGuide = new end
    end
  end
  local runs = ScorpioPathfinderDB and ScorpioPathfinderDB.runs
  for _, run in ipairs(runs and runs.list or {}) do
    run.guide = SCORPIO.ResolveGuideID(run.guide)
  end
end

--- Register a compiled guide (emitted by guide authoring tools).
function SCORPIO.Register(guide)
  if type(guide) ~= "table" or type(guide.id) ~= "string" then
    error("ScorpioPathfinder.Register: expected a compiled guide table with an id")
  end
  if not SCORPIO.guides[guide.id] then table.insert(SCORPIO.guideOrder, guide.id) end
  SCORPIO.guides[guide.id] = guide
  guide.stepsById = {}
  for i, step in ipairs(guide.steps or {}) do
    step.index = i
    guide.stepsById[step.id] = step
  end
end

--- Called at the end of Guides/Live.lua: which guide guide authoring tools's live link wrote, and when.
function SCORPIO.SetLive(id, savedAt)
  SCORPIO.live = { id = id, savedAt = savedAt }
end

function SCORPIO.Print(fmt, ...)
  local msg = select("#", ...) > 0 and string.format(fmt, ...) or tostring(fmt)
  local chat = DEFAULT_CHAT_FRAME or ChatFrame1
  chat:AddMessage("|cFFE3BC78Scorpio Pathfinder|r: " .. msg)
end

--- Print only while `/sp debug` is on.
function SCORPIO.Debug(fmt, ...)
  if SCORPIO.db and SCORPIO.db.settings.debug then SCORPIO.Print("|cFF888888[debug]|r " .. fmt, ...) end
end

--- Remember where a dragged frame was dropped, per character, under settings[key].
function SCORPIO.SavePosition(frame, key)
  frame:StopMovingOrSizing()
  frame:SetUserPlaced(false) -- we restore it ourselves; keep the client's layout cache out of it
  local point, _, relPoint, x, y = frame:GetPoint(1)
  SCORPIO.db.settings[key] = { point, relPoint, math.floor(x + 0.5), math.floor(y + 0.5) }
end

--- Put a frame where it was last dropped, or at the default anchor { point, relPoint, x, y }.
function SCORPIO.RestorePosition(frame, key, default)
  local pos = SCORPIO.db.settings[key] or default
  frame:ClearAllPoints()
  frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
end

local defaults = {
  settings = { season = nil, hardcore = nil, xprate = nil, phase = 99, locked = false, hidden = false, scale = 1, showArrow = true, routeArrow = true, routeDots = true, routeLearn = true, tomtom = true, autoAccept = true, autoTurnIn = true, autoReward = true, autoGossip = true, autoTaxi = true, targetButton = true, itemButton = true, showPace = true, record = true, runs = true,
    autoSell = true, autoRepair = true, autoBuy = true, autoTrain = true, autoHearth = true, autoNextGuide = true },
}

local function initSavedVariables()
  ScorpioPathfinderDB = ScorpioPathfinderDB or {}
  ScorpioPathfinderCharDB = ScorpioPathfinderCharDB or {}
  local c = ScorpioPathfinderCharDB
  c.progress = c.progress or {}        -- guideId -> { index = n, done = { [stepId] = true } }
  c.settings = c.settings or {}
  for k, v in pairs(defaults.settings) do
    if c.settings[k] == nil then c.settings[k] = v end
  end
  SCORPIO.db = c
end

local frame = CreateFrame("Frame")
SCORPIO.frame = frame
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
local refreshEvents = {
  "QUEST_LOG_UPDATE", "UNIT_QUEST_LOG_CHANGED", "QUEST_ACCEPTED", "QUEST_TURNED_IN", "BAG_UPDATE_DELAYED",
  "PLAYER_LEVEL_UP", "ZONE_CHANGED", "ZONE_CHANGED_INDOORS", "ZONE_CHANGED_NEW_AREA", "SPELLS_CHANGED",
  "LEARNED_SPELL_IN_TAB", "UNIT_AURA", "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST", "GROUP_ROSTER_UPDATE", "SKILL_LINES_CHANGED",
}

frame:SetScript("OnEvent", function(_, event, arg1)
  if event == "ADDON_LOADED" then
    if arg1 ~= ADDON_NAME then return end
    initSavedVariables()
    SCORPIO.Settings:RegisterOptionsEntry()
  elseif event == "PLAYER_ENTERING_WORLD" then
    -- fires on every loading screen; set up once per login or /reload
    if SCORPIO.started then SCORPIO.Steps:Queue(); return end
    SCORPIO.started = true
    -- counted here, not at ADDON_LOADED: the guides imported with /sp import register after this file's handler
    SCORPIO.Print("v%s loaded with %d guide(s). /sp for commands.", SCORPIO.version, #SCORPIO.guideOrder)
    if #SCORPIO.guideOrder == 0 then
      SCORPIO.Print("No guides installed. Use /sp import to add a guide.")
    end
    -- restore the window first: nothing below may keep it hidden after a /reload
    SCORPIO.UI:Restore()
    -- RegisterEvent throws on event names this client doesn't know (they differ between Era, progression and retail)
    local skipped = {}
    for _, e in ipairs(refreshEvents) do
      if not pcall(frame.RegisterEvent, frame, e) then table.insert(skipped, e) end
    end
    if #skipped > 0 then SCORPIO.Print("events not available on this client: %s", table.concat(skipped, ", ")) end
    SCORPIO.Player:Refresh(true)
    SCORPIO.API.RefreshQuestHistory()
    SCORPIO.MigrateGuideNames()
    local legacySkyborne = SCORPIO.db.currentGuide == "scorpio-original-shared-skyborne-1-13"
    local migratedSkyborne = false
    if legacySkyborne and SCORPIO.Player.state.game == "forever" and SCORPIO.Player.state.race == "skyborne" then
      local faction = SCORPIO.Player.state.faction
      local replacement = faction == "alliance" and "a-00-skyborne" or faction == "horde" and "h-00-skyborne"
      if replacement and SCORPIO.guides[replacement] and SCORPIO:GuideApplies(SCORPIO.guides[replacement]) then
        SCORPIO.db.currentGuide = replacement
        migratedSkyborne = true
      end
    end
    local current = SCORPIO.db.currentGuide and SCORPIO.guides[SCORPIO.db.currentGuide]
    local progress = current and SCORPIO.db.progress[current.id]
    if current and SCORPIO:GuideApplies(current) and (SCORPIO:IsLevelingGuide(current) or (progress and progress.picked)) then
      SCORPIO.Steps:Load(current.id, migratedSkyborne or nil)
    else
      SCORPIO.Steps:Load(SCORPIO:DefaultGuide())
    end
    local live = SCORPIO.live and SCORPIO.guides[SCORPIO.live.id]
    if live then
      SCORPIO.Print("live guide: %s (written %s)%s", live.title or live.id, SCORPIO.live.savedAt or "?", SCORPIO.db.currentGuide == live.id and "" or " - /sp live opens it")
    end
  else
    if event == "UNIT_AURA" and arg1 ~= "player" then return end
    if event == "QUEST_LOG_UPDATE" or event == "UNIT_QUEST_LOG_CHANGED" or event == "QUEST_TURNED_IN" or event == "QUEST_ACCEPTED" then
      SCORPIO.API.RefreshQuestHistory()
    end
    SCORPIO.Steps:Queue()
  end
end)

--- Pick a sensible guide for this character: first applicable guide whose level range contains the player.
function SCORPIO:IsLevelingGuide(g)
  if not g then return false end
  local category = SCORPIO.GuideCategories and SCORPIO.GuideCategories[g.id]
  return not category or category == "starting" or category == "leveling"
end

function SCORPIO:DefaultGuide()
  local p = SCORPIO.Player:Refresh(true)
  local level = UnitLevel("player") or 1
  local best, bestScore
  for _, id in ipairs(SCORPIO.guideOrder) do
    local g = SCORPIO.guides[id]
    if SCORPIO:IsLevelingGuide(g) and SCORPIO:GuideApplies(g) and g.levels then
      local lo, hi = g.levels[1], g.levels[2] or g.levels[1]
      local gap = math.max(lo-level, level-hi, 0)
      local nearby = false
      for _, s in ipairs(g.steps or {}) do
        if not s.when or SCORPIO.Conditions.Eval(s.when) then
          for _, a in ipairs(s.actions or {}) do
            if (a.verb == "goto" or a.verb == "waypoint") and (not a.when or SCORPIO.Conditions.Eval(a.when)) then
              local z = a.args and a.args[1]
              local mid = type(z) == "number" and z or (g.names and g.names.zone and g.names.zone[z])
              if type(z) == "string" and not mid then mid = SCORPIO.ZONES and SCORPIO.ZONES[z:lower()] end
              if (mid and p.mapId and mid == p.mapId) or (type(z) == "string" and z:lower() == (p.zone or ""):lower()) then nearby = true; break end
            end
          end
        end
        if nearby then break end
      end
      local score = 100 - gap*20 + (nearby and 35 or 0)
      if not bestScore or score > bestScore then best, bestScore = id, score end
    end
  end
  return best
end

--- "Move on to the next guide" (on by default): catching up and finishing a guide load the next one in its chain.
function SCORPIO:AutoNextGuide()
  return not (SCORPIO.db and SCORPIO.db.settings.autoNextGuide == false)
end

--- Guide-level gates: games, seasons, faction, races, classes and the guide's `when`.
--- Returns false plus a short reason naming the first failing gate when the guide does not apply.
function SCORPIO:GuideApplies(g)
  local p = SCORPIO.Player.state
  local function has(list, v)
    if not list then return true end
    for _, x in ipairs(list) do if x == v then return true end end
    return false
  end
  -- like RestedXP, WoW Forever also takes Classic guides
  local gameOk = not g.games or has(g.games, p.game) or (p.game == "forever" and has(g.games, "classic"))
  if not gameOk then return false, "wrong game (" .. tostring(p.game) .. ")" end
  if g.seasons and not has(g.seasons, p.season) then return false, "wrong season" end
  if g.faction and g.faction ~= p.faction then return false, "wrong faction" end
  if g.races and not has(g.races, p.race) then return false, "wrong race" end
  if g.classes and not has(g.classes, p.class) then return false, "wrong class" end
  if g.when and not SCORPIO.Conditions.Eval(g.when) then return false, "when condition not met" end
  return true
end

--- The guide a finished guide hands over to: its `next:`, or, when that guide does not apply to this character
--- (a Forever-only chapter on Classic, say), the first guide further along the `next:` chain that does.
--- Returns the id and the guide, or nil when the chain has no guide for this character.
function SCORPIO:NextGuide(g)
  local seen, id = {}, g and SCORPIO.ResolveGuideID(g.next)
  while id and not seen[id] do
    seen[id] = true
    local n = SCORPIO.guides[id]
    if not n then return nil end
    if SCORPIO:GuideApplies(n) then return id, n end
    id = SCORPIO.ResolveGuideID(n.next)
  end
  return nil
end

local elevationTest
do
  local E = {}
  SCORPIO.Elevation = E
  -- Game flight-master and landmark coordinate facts from Azeroth Atlas HeightRefs.
  local refs = {
    [0] = {
      {1,1,-8888.98,-0.54,94.39},
      {1,2,-8832.77,478.623,109.616},
      {1,3,16391.811,16341.21,69.44},
      {1,4,-10628.89,1036.68,34.06},
      {1,5,-9429.1,-2231.4,68.65},
      {1,6,-4821.78,-1155.44,502.21},
      {1,7,-3792.26,-783.29,9.06},
      {1,8,-5421.91,-2930.01,347.25},
      {1,9,-14271.77,299.87,31.09},
      {1,10,478.86,1536.59,131.32},
      {1,11,1568.62,267.97,-43.1},
      {1,12,-10515.46,-1261.65,41.34},
      {1,13,-0.06,-859.91,58.83},
      {1,14,-711.48,-515.48,26.11},
      {1,15,2253.4,-5344.9,83.38},
      {1,16,-1240.53,-2515.11,22.16},
      {1,17,-916.29,-3496.89,70.45},
      {1,18,-14444.29,509.62,26.2},
      {1,19,-14473.05,464.15,36.43},
      {1,20,-12414.18,146.29,3.28},
      {1,21,-6633.99,-2180.05,244.14},
      {1,24,-6666,-2222.3,278.6},
      {1,36,-8644.62,433.28,59.46},
      {1,43,283.74,-2002.76,194.74},
      {1,45,-11112.25,-3435.74,79.09},
      {1,46,-986.43,-547.86,-3.86},
      {1,47,-12418.77,235.43,1.12},
      {1,56,-10456.97,-3279.25,21.35},
      {1,66,931.32,-1430.11,64.67},
      {1,67,2271.09,-5340.8,87.11},
      {1,68,2327.41,-5286.89,81.78},
      {1,70,-7504.03,-2187.54,165.53},
      {1,71,-8364.61,-2738.35,185.46},
      {1,74,-6552.59,-1168.27,309.31},
      {1,75,-6554.93,-1100.05,309.57},
      {1,76,-635.26,-4720.5,5.38},
      {1,78,3133.31,-3399.93,139.53},
      {1,84,2998.71,-3050.1,117.19},
      {1,85,3109.31,-4285.13,109.45},
      {1,86,2499.23,-4742.85,93.5},
      {1,87,1857.56,-3658.47,143.73},
      {1,3203,-7923.74,-4782.96,21.582},
      {1,3205,-4375.7,864.778,32.679},
      {1,3206,-6554.93,-1100.05,309.57},
      {1,3207,-711.48,-515.48,26.11},
      {1,3260,73.121,224.182,107.456},
      {1,3274,-8157.2,-5724.67,3.09},
      {1,3275,-8180.05,-5616.26,4.065},
      {1,3276,-9104.1,-4830.47,23.19},
      {2,1,-6134.28,383.763,399.254},
      {2,2,2249.85,278.414,34.114},
      {2,3,-10564.7,-1170.65,28.051},
      {2,4,1879.832,1588.203,90.172},
      {2,5,-4191.023,-2373.14,205.151},
      {2,6,-2610.258,-2350.558,81.591},
      {2,7,-9480.089,63.522,56.176},
      {2,8,-5021,-834.059,495.319},
      {2,9,-5585.951,-482.127,397.017},
      {2,10,-9227.69,-2201.47,63.933},
      {2,11,-3672.7,-828.455,9.899},
      {2,12,-11017.066,1510.168,43.166},
      {2,13,-8896.159,-179.328,80.291},
      {2,14,-10752.526,310.433,40.163},
      {2,15,-10503.7,1027.76,55.583},
      {2,16,-9153.77,364.057,90.483},
      {2,17,508.073,1619.02,125.272},
      {2,18,1849.69,235.699,61.656},
      {2,19,-5349.27,-2959.91,323.627},
      {2,22,-803.031,-531.727,15.965},
      {2,23,-27.035,-900.562,55.96},
      {2,24,-1251.05,-2526.81,20.712},
      {2,25,-991.57,-3528.34,56.548},
      {2,26,-6676.42,-2186.68,245.829},
      {2,27,-6392.65,-3158,299.765},
      {2,40,-14383.3,487.139,-29.562},
      {2,41,-12378.4,185.734,3.055},
      {2,227,-9389.26,458.427,38.285},
      {2,247,861.216,-558.217,146.61},
      {2,327,-1014.22,-3827.39,145.41},
      {2,709,969.176,-1825.52,99.607},
      {2,710,1262.19,-2579.41,126.37},
      {2,788,-10443.7,-3277.49,20.178},
      {2,792,234.85,-2127.76,118.095},
      {2,947,-5488.04,-658.67,394.304},
      {2,948,-5858.7,-2004.1,401.649},
      {2,949,-8676.57,-119.634,91.424},
      {2,950,-9948.39,69.157,33.3},
      {2,951,-9901.14,378.19,35.28},
      {2,954,-9067.35,-333.965,73.452},
      {2,955,-9281.33,-3318.81,122.249},
      {2,956,-8674.12,-2290.05,157.009},
      {2,1007,-13751.4,-18.316,49.277},
      {2,1008,-8970.76,-2002.7,140.756},
      {2,1010,-1194.05,-2119.16,61.881},
      {2,1011,-11112.2,-2335.63,117.131},
      {2,1012,-10803.2,-3739.01,27.559},
      {2,1013,-10429.9,-3828.52,37.991},
      {2,1014,-1778.21,-1513.16,64.921},
      {2,1015,316.946,-2119.3,122.042},
      {2,1016,2046.11,1829.45,107.823},
      {2,1017,3035.33,-2773.9,102.873},
      {2,1018,2483.98,-5183.79,76.114},
      {2,1027,-6092.01,-3179.35,257.188},
      {2,1028,-7320.59,-2265.09,244.548},
      {2,1029,-9615.71,667.327,38.652},
      {2,1030,-9184.5,-605.891,62.819},
      {2,1031,-14179.6,718,28.288},
      {2,1032,-4817.79,-2666.7,351.197},
      {2,1033,-4055,-3448.54,283.115},
      {2,1127,-11076,-1139.98,42.877},
      {2,1128,-10349.7,-1538.8,92.642},
      {2,1176,-7652.52,-3030.61,134.256},
      {2,1177,-7479.77,-2186.4,166.15},
      {2,1287,-10443.3,-2141.1,90.779},
      {2,1288,-10572,-1841.05,109.049},
      {2,1289,-10740.8,-1973.68,134.632},
      {2,1307,921.054,-1421.46,66.552},
      {2,1507,-573.459,-4590.51,10.413},
      {2,1508,-6513.68,-1142.76,309.818},
      {2,1551,2249.61,-2389.63,59.801},
      {2,1588,-11874.6,1250.73,11.272},
      {2,1683,-10854.8,-4093.43,21.743},
      {2,1698,-11456.9,-2981.41,6.548},
      {2,1699,-7741.19,-2722.21,178.01},
      {2,1701,2414.5,-3919.26,212.741},
      {2,1702,1233.05,1214.28,52.586},
      {2,1703,908.754,1255.63,45.969},
      {2,1749,2562.3,-4796.96,138.254},
      {2,1750,2562.07,-4797.24,138.207},
      {2,1751,2562.15,-4797.25,138.156},
      {2,1752,2561.74,-4797.14,138.466},
      {2,1753,2561.91,-4797.32,138.256},
      {2,1754,2561.96,-4796.84,138.533},
      {2,1755,2562.03,-4797.02,138.377},
      {2,1756,2967.53,-3034.37,150.091},
      {2,1757,2967.53,-3034.29,150.073},
      {2,1759,2967.11,-3034.13,0},
      {2,1760,2972.89,-3034.52,120.298},
      {2,1761,2966.69,-3033.86,148.839},
      {2,1762,2966.72,-3034.01,148.87},
      {2,1763,3170.26,-4376.45,139.633},
      {2,1764,3169.99,-4376.53,139.633},
      {2,1765,3169.65,-4376.62,139.633},
      {2,1766,3169.88,-4376.38,139.633},
      {2,1767,3169.82,-4376.17,139.633},
      {2,1768,3169.14,-4376.62,139.633},
      {2,1769,3168.74,-4376.37,139.634},
      {2,1770,1853.48,-3723.24,192.506},
      {2,1771,1853.35,-3723.33,192.43},
      {2,1772,1853.41,-3723.26,192.473},
      {2,1773,1853.13,-3723.44,192.305},
      {2,1774,1853.54,-3723.49,192.463},
      {2,1775,1853.47,-3723.38,192.465},
      {2,1776,1853.51,-3723.47,192.458},
      {2,1777,2967.45,-3034.87,149.886},
      {2,7713,-13227.9,229.294,33.391},
      {2,7714,-11825.8,99.131,16.822},
      {2,7715,-11962.1,-925.434,39.967},
      {2,7716,-12720.2,-489.447,28.97},
      {2,7717,-13677.7,-256.22,8.077},
      {2,8451,341.179,255.832,91.578},
      {2,8452,324.413,316.428,90.003},
      {2,8453,354.921,293.631,88.676},
      {2,8454,364.824,278.291,88.407},
      {2,8455,245.818,385.564,93.938},
      {2,8456,336.993,238.686,90.745},
      {2,8457,262.117,232.589,97.555},
      {2,8458,195.393,251.68,100.804},
      {2,8825,-8573.47,990.095,96.308},
    },
    [1] = {
      {1,22,-1197.21,29.71,176.95},
      {1,23,1677.59,-4315.71,61.17},
      {1,25,-441.8,-2596.08,96.06},
      {1,26,6341.38,557.68,16.29},
      {1,27,8643.59,841.05,23.3},
      {1,28,2827.34,-289.24,107.16},
      {1,29,966.57,1040.32,104.27},
      {1,30,-5407.71,-2414.3,90.32},
      {1,31,-4491.88,-775.89,-39.52},
      {1,32,-3825.37,-4516.58,10.44},
      {1,33,2681.13,1461.68,232.88},
      {1,34,-1965.17,-5824.29,-1.06},
      {1,35,1320.07,-4649.2,21.57},
      {1,37,139.24,1325.82,193.5},
      {1,38,-1767.64,3263.89,4.94},
      {1,39,-7223.97,-3734.59,8.39},
      {1,40,-7048.89,-3780.36,10.19},
      {1,41,-4373.8,3338.65,12.27},
      {1,42,-4419.86,199.31,25.06},
      {1,44,3661.52,-4390.38,113.05},
      {1,48,5068.4,-337.22,367.41},
      {1,49,7458.45,-2487.21,462.33},
      {1,52,6799.24,-4742.44,701.5},
      {1,53,6813.06,-4611.12,710.67},
      {1,54,-4203.87,3284,-12.86},
      {1,55,-3147.39,-2842.18,34.61},
      {1,57,8701.51,991.37,14.21},
      {1,58,3374.71,996.97,5.19},
      {1,61,2302.39,-2524.55,104.4},
      {1,62,7793.61,-2403.47,489.32},
      {1,63,7787.72,-2404.1,489.56},
      {1,64,2721.99,-3880.64,100.87},
      {1,65,6205.88,-1949.63,571.29},
      {1,69,7470.39,-2123.38,492.34},
      {1,72,-6811.39,836.74,49.81},
      {1,73,-6761.83,772.03,88.91},
      {1,77,-2380.67,-1882.67,95.85},
      {1,79,-6113.82,-1142.7,-187.63},
      {1,80,-894.59,-3773.01,11.48},
      {1,559,5283.19,-3306.7,1658.93},
      {1,2913,-5167.29,-2788.51,89.675},
      {1,2914,-5459.7,-2468.31,89.276},
      {1,2930,7470.69,-2126.77,492.415},
      {1,3208,-894.59,-3773.01,11.48},
      {1,3242,4393.52,-2836.35,1108.13},
      {1,3261,-5167.29,-2788.51,89.675},
      {1,3262,-4491.88,-775.89,-39.52},
      {2,28,-2323.92,-394.981,-9.128},
      {2,29,-1205.41,29.421,126.347},
      {2,30,-2906.49,-253.607,52.941},
      {2,31,312.659,-4745.52,9.547},
      {2,32,-604.098,-4202.92,38.728},
      {2,33,1381.77,-4371.16,26.023},
      {2,34,-819.492,-4918.24,19.34},
      {2,35,-455.9,-2652.15,95.587},
      {2,36,10462.7,805.993,1312.66},
      {2,37,9787.99,949.897,1306.73},
      {2,38,9951.75,2254.5,1335.42},
      {2,39,-951.364,-3680.07,8.04},
      {2,42,2720.43,-382.391,107.09},
      {2,44,2658.78,1449.71,226.135},
      {2,45,-4510.03,-779.474,-41.535},
      {2,46,-5454.07,-2445.5,90.113},
      {2,701,936.308,910.974,104.439},
      {2,707,3549.15,-5359.12,204.102},
      {2,708,3556.64,-6232.79,44.009},
      {2,767,-4917.35,-1375.5,-52.373},
      {2,789,-7139.15,-3752.11,8.54},
      {2,790,-4394.98,215.611,25.413},
      {2,791,-3680.17,-4388.51,10.555},
      {2,794,6723.46,-4662.5,722.806},
      {2,795,-1657.85,3097.92,30.5},
      {2,796,-4434.99,3276.74,11.778},
      {2,798,6439.33,411.951,10.863},
      {2,799,202.521,1308.24,190.236},
      {2,907,10479.6,812.281,1322.75},
      {2,908,10756.2,921.301,1338.56},
      {2,909,10050.6,1031.2,1329.95},
      {2,911,9864.17,1557.41,1329.3},
      {2,912,10316.4,1200.62,1458.09},
      {2,913,636.963,-4534.04,8.821},
      {2,929,726.297,-4242.41,17.292},
      {2,1047,-1501.49,-1036.19,151.716},
      {2,1048,4619.42,25.613,70.495},
      {2,1049,5056.04,220.755,22.907},
      {2,1050,6870.57,-662.396,86.643},
      {2,1067,-1668.51,-4329.2,3.267},
      {2,1068,-837.968,-2037,80.468},
      {2,1087,-3723.63,-2535.18,69.565},
      {2,1088,-2829.79,-2722.81,36.788},
      {2,1089,-2884.79,-3429.99,39.357},
      {2,1090,-2685.32,-3087.58,41.451},
      {2,1091,-3925.5,-2862.15,46.479},
      {2,1092,-4300.98,-4062.71,-10.595},
      {2,1093,-4346.02,-3321.15,34.255},
      {2,1094,-4698.06,-3720.58,50.464},
      {2,1095,-4987.73,-3832.99,44.85},
      {2,1096,-4335.04,-2639.53,39.632},
      {2,1097,-3476.59,-4109.08,17.104},
      {2,1098,-2949.47,-3893.5,35.03},
      {2,1104,-6143.21,-1078.89,-198.366},
      {2,1105,-6370.15,-1836.52,-258.029},
      {2,1106,-7693.45,-4878.96,0.658},
      {2,1107,-9635.41,-2787.2,7.858},
      {2,1108,-5086.21,-1919.44,88.181},
      {2,1109,-5466.71,-1636.27,29.025},
      {2,1110,-6239.42,-3973.12,-58.75},
      {2,1111,-6490.61,-3449.15,-58.783},
      {2,1112,-5065.61,-2367.61,-53.673},
      {2,1113,-5213.85,-2794.53,-7.092},
      {2,1114,-5848.05,-3412.38,-51.056},
      {2,1115,-5799.94,-3899.53,-96.743},
      {2,1116,-6569.91,-3894.97,-58.75},
      {2,1147,-2281.95,2499.6,73.754},
      {2,1148,-1422.62,2918.45,136.147},
      {2,1149,-1224.06,1736.67,90.022},
      {2,1150,-1407.87,1493.13,60.887},
      {2,1151,-2251.19,1513.55,63.588},
      {2,1168,-3842.71,1738.94,149.974},
      {2,1169,-4852.91,3616.63,16.419},
      {2,1171,-6206.25,1766.95,17.464},
      {2,1172,-6740.04,1636.32,15.284},
      {2,1173,-7929.11,1833.28,4.865},
      {2,1174,-4915.81,199.275,52.296},
      {2,1175,-4052.72,81.552,77.175},
      {2,1187,-5492.37,3622.79,3.704},
      {2,1211,3705.1,-6043.45,2.508},
      {2,1212,6900.63,-2298.18,588.521},
      {2,1213,6426.76,-4304.99,666.743},
      {2,1214,5718.83,-4507.31,761.083},
      {2,1215,2707.72,-3869.25,104.207},
      {2,1216,2195.67,-6438.33,2.131},
      {2,1217,7123.02,-4631.57,639.68},
      {2,1218,6817.78,-2097.68,624.837},
      {2,1219,6481.87,-1571,438.965},
      {2,1220,5111.98,-353.403,357.231},
      {2,1227,515.845,624.05,68.159},
      {2,1228,1543.57,70.134,-10.382},
      {2,1229,981.949,-358.9,15.232},
      {2,1230,1531.94,-576.57,68.961},
      {2,1231,2416.89,1792.39,394.939},
      {2,1232,3493.89,-119.601,0.715},
      {2,1233,3827.37,-161.305,-0.607},
      {2,1234,3362.22,1010.16,3.598},
      {2,1235,2231.21,-2222.91,94.41},
      {2,1237,2936.56,-2822.67,212.731},
      {2,1238,2880.33,-3287.54,157.819},
      {2,1239,1702.45,-3150.99,93.523},
      {2,1240,1776.64,-2065.15,104.194},
      {2,1241,1776.23,-2678.36,111.666},
      {2,1242,2130.27,-1190.25,99.863},
      {2,1243,2291.29,-1444.96,87.88},
      {2,1244,1612.52,-1465.1,157.023},
      {2,1245,1930.26,-732.677,114.534},
      {2,1246,7856.18,-2215.45,471.304},
      {2,1247,7961.75,-2491.77,487.883},
      {2,1248,7564.51,-2951.72,466.682},
      {2,1268,1575.91,-2463.94,98.55},
      {2,1469,-2352.66,-1921.67,95.783},
      {2,1471,2286.41,-2564.67,105.479},
      {2,1472,-7066.79,731.852,67.27},
      {2,1473,-7234.61,874.224,0.286},
      {2,1475,-4835.2,863.048,137.048},
      {2,1512,1035.13,-2113.34,122.945},
      {2,1513,1462.48,-1858.93,123.55},
      {2,1567,-6404.33,-292.647,1.045},
      {2,1684,-3132.98,-2880.71,34.718},
      {2,1685,-6886.15,718.398,42.798},
      {2,1687,-6996.15,1195.01,11.495},
      {2,1688,-6517.49,97.555,126.125},
      {2,1689,-6310.14,136.591,15.46},
      {2,1690,-7586.17,226.396,12.366},
      {2,1694,-8021.76,1105.84,3.549},
      {2,1696,6519.57,-4117.1,661.536},
      {2,1697,3366.79,-6226.81,-15.319},
      {2,1700,-8277.12,-3484.09,17.729},
      {2,1724,-6548.72,1150.51,-1.237},
      {2,1725,-7786.01,978.815,-2.903},
      {2,1726,-7463.3,1411.7,3.707},
      {2,1727,-7377.08,447.046,4.535},
      {2,7640,3599.77,57.82,36.048},
      {2,7641,2566.51,-1229.87,160.654},
      {2,7642,1843.63,-2536.54,104.344},
      {2,7643,1942.9,-1774.01,84.23},
      {2,7644,3243.19,492.924,18.418},
      {2,7645,2061.48,-559.187,116.375},
      {2,7646,2566.32,-1443.77,158.242},
      {2,7647,2250.05,-2325.5,118.309},
      {2,7648,3243.19,492.924,18.418},
      {2,7649,2566.32,-1443.77,158.242},
      {2,7650,2250.05,-2325.5,118.309},
      {2,7651,3599.77,57.82,36.048},
      {2,7652,2566.51,-1229.87,160.654},
      {2,7653,1843.63,-2536.54,104.344},
    },
    [30] = {
      {1,59,574.21,-46.65,37.61},
      {1,60,-1335.44,-319.69,90.66},
      {2,1099,793.751,-330.197,63.026},
      {2,1100,1.668,-292.675,15.784},
      {2,1101,-537.807,-168.363,57.705},
      {2,1102,-946.912,-195.454,76.96},
      {2,1103,-1369.01,-225.37,98.784},
      {2,1208,666.927,-305.544,30.291},
      {2,1209,-202.695,-112.569,78.49},
      {2,1210,-1083.31,-307.402,57.792},
      {2,1249,571.535,-80.543,37.911},
      {2,1250,668.04,-128.176,49.648},
      {2,1251,217.425,-359.764,42.382},
      {2,1252,-562.172,-273.554,52.328},
      {2,1254,-760.664,-347.326,68.035},
      {2,1255,-1302.65,-305.886,91.099},
      {2,1328,693.095,-19.197,51.12},
      {2,1347,-160.17,-454.107,50.424},
      {2,1348,640.261,-18.666,51.699},
      {2,1349,-531.316,-405.584,30.749},
      {2,1350,65.982,-415.573,49.328},
      {2,1351,-1415.05,-305.986,93.227},
      {2,1352,678.076,-137.378,76.076},
      {2,1353,678.437,-137.095,76.067},
      {2,1354,678.371,-137.14,76.068},
      {2,1355,557.858,-88.139,63.755},
      {2,1356,557.849,-88.283,63.711},
      {2,1357,557.752,-88.243,63.755},
      {2,1358,-948.309,-193.286,99.488},
      {2,1359,-948.542,-193.079,99.575},
      {2,1362,-1301.22,-306.564,127.979},
      {2,1363,-1301.4,-307.196,127.905},
      {2,1364,-1301.47,-307.241,127.894},
      {2,1368,-1083.54,-307.433,57.78},
      {2,1369,-1083.49,-307.617,57.793},
      {2,1370,-1083.67,-307.436,57.77},
      {2,1371,-1414.93,-305.602,93.188},
      {2,1372,-1414.79,-306.018,93.247},
      {2,1373,-1414.89,-306.056,93.245},
      {2,1374,-531.344,-405.273,30.765},
      {2,1375,-531.402,-405.326,30.762},
      {2,1376,-531.425,-405.326,30.762},
      {2,1377,-560.3,-271.439,87.902},
      {2,1378,-560.261,-271.528,87.891},
      {2,1379,-560.376,-271.281,87.923},
      {2,1380,209.101,-367.837,68.498},
      {2,1381,208.785,-367.938,68.597},
      {2,1382,209.023,-368.034,68.48},
      {2,1383,801.661,-330.015,86.718},
      {2,1384,801.41,-330.128,86.631},
      {2,1386,-202.963,-112.575,78.492},
      {2,1387,-203.153,-112.587,78.493},
      {2,1388,-203.09,-112.598,78.493},
      {2,1389,-160.264,-454.198,50.422},
      {2,1390,-160.169,-454.076,50.424},
      {2,1391,-160.403,-454.183,50.422},
      {2,1392,65.915,-415.562,49.333},
      {2,1393,65.891,-415.551,49.334},
      {2,1394,65.889,-415.616,49.343},
      {2,1395,641.501,-17.4,51.51},
      {2,1396,640.908,-18.187,51.803},
      {2,1397,640.699,-18.108,51.722},
      {2,1398,666.642,-305.542,30.291},
      {2,1399,666.699,-305.533,30.291},
      {2,1400,666.571,-305.432,30.291},
      {2,1405,-759.186,-348.19,104.581},
      {2,1406,-759.141,-348.12,104.591},
      {2,1407,-759.266,-348.044,104.588},
      {2,1527,-1297.9,-266.613,127.779},
      {2,1528,-1297.92,-266.629,127.782},
      {2,1529,-1298.02,-266.508,127.772},
      {2,1530,-1298.09,-266.702,127.798},
      {2,1568,-1436.1,-455.651,70.517},
      {2,1569,276.056,61.152,20.34},
      {2,1682,-202.932,-112.716,78.49},
    },
    [37] = {
      {2,20,-448.982,-1028.22,431.971},
      {2,21,-669.134,-483.289,387.273},
    },
    [529] = {
      {2,1609,1180.92,1185.77,-45.566},
      {2,1610,1181.56,1185.58,-45.492},
      {2,1611,1181.56,1185.74,-45.504},
      {2,1612,1181.51,1185.65,-45.502},
      {2,1613,1181.54,1185.6,-45.496},
      {2,1614,988.933,1012.57,-32.064},
      {2,1615,988.697,1012.58,-31.99},
      {2,1616,988.937,1012.34,-31.961},
      {2,1617,988.94,1012.11,-31.858},
      {2,1618,988.693,1012.81,-32.093},
      {2,1619,813.067,1182.09,32.926},
      {2,1620,813.073,1182.07,32.925},
      {2,1621,812.747,1182.13,32.935},
      {2,1622,812.705,1182.26,32.939},
      {2,1623,812.715,1182.26,32.939},
      {2,1624,1178.22,822.509,-87.893},
      {2,1625,1177.99,822.883,-87.937},
      {2,1626,1178.35,822.88,-88.243},
      {2,1627,1178.07,822.847,-87.983},
      {2,1628,1178.15,822.624,-87.904},
      {2,1629,824.262,826.35,-56.123},
      {2,1630,824.011,826.546,-57.462},
      {2,1631,823.875,826.557,-57.723},
      {2,1632,824.015,826.696,-57.709},
      {2,1633,823.875,826.418,-57.736},
    },
    [2991] = {
      {1,3361,3014.21,134.713,1161.36},
    },
    [2997] = {
      {2,8768,-352.644,2108.89,39.757},
      {2,8771,-349.664,1739.7,3.946},
      {2,8772,-132.08,1732.73,44.035},
      {2,8773,-109.12,2119.6,1.045},
      {2,8774,-224.735,1935.58,5.323},
    },
  }
  local job,last,testKey,testZ,nextAttempt=nil,nil,nil,nil,0
  local probe=CreateFrame("Frame")
  local function say(s) SCORPIO.Print("Elevation: %s",s) end
  local function call(f,...)
    if type(f)~="function" then return end
    local ok,a,b,c,d=pcall(f,...)
    if ok then return a,b,c,d end
  end
  local function num(v)
    if type(v)~="number" or (issecretvalue and issecretvalue(v)) or v~=v or math.abs(v)==math.huge then return nil end
    return v
  end
  local function here()
    local x,y,z,map=call(UnitPosition,"player")
    x,y,z,map=num(x),num(y),num(z),num(map)
    if not x or not y or not map then return end
    local m=C_Map and call(C_Map.GetBestMapForUnit,"player")
    local p=m and call(C_Map.GetPlayerMapPosition,m,"player")
    if p and C_Map.GetWorldPosFromMapPos then
      local mid,w=call(C_Map.GetWorldPosFromMapPos,m,p)
      if w and mid==map then
        local a,b=call(w.GetXY,w)
        a,b=num(a),num(b)
        if a and b and math.abs(a-x)<=0.15 and math.abs(b-y)<=0.15 then x,y=a,b end
      end
    end
    return x,y,z,map
  end
  local function unsafe()
	    if WorldMapFrame and WorldMapFrame:IsShown() then
		  return true
		end
		return call(UnitIsDeadOrGhost,"player") or call(InCombatLockdown) or call(UnitOnTaxi,"player") or call(IsFalling)
  end
  local function target()
    return SCORPIO.Map and SCORPIO.Map.Target and SCORPIO.Map:Target()
  end
  local function key(t)
    if not t or not t.action or t.travel or not t.step then return nil end
    local g=SCORPIO.Steps and SCORPIO.Steps.guide
    if not g or not g.id or not t.step.id then return nil end
    return string.format("%s:%s:%s:%.4f:%.4f",g.id,t.step.id,t.map,t.x,t.y)
  end
  local function stored()
    if not SCORPIO.db then return end
    SCORPIO.db.elevations=SCORPIO.db.elevations or {}
    return SCORPIO.db.elevations
  end
  local nativeCache={}
  local function knownPin(t)
    if not C_Map or not CreateVector2D or not C_Map.GetWorldPosFromMapPos then return end
    local k=string.format("%s:%.4f:%.4f",t.map,t.x,t.y)
    if nativeCache[k]~=nil then return nativeCache[k] or nil end
    local map,p=call(C_Map.GetWorldPosFromMapPos,t.map,CreateVector2D(t.x/100,t.y/100))
    local x,y
    if p then x,y=call(p.GetXY,p);x,y=num(x),num(y) end
    local found
    if x and y and refs[map] then
      for _,r in ipairs(refs[map]) do
        if (x-r[3])^2+(y-r[4])^2<=4 then
          if found and math.abs(found-r[5])>2 then found=nil;break end
          found=r[5]
        end
      end
    end
    nativeCache[k]=found or false
    return found
  end
  local terrainCache={}
  local lastLoad=-100
  local terrainReason="not checked"
  local function heightModule()
    local m=_G.ScorpioPathfinderTerrain or _G.AltimeterHeightData
    if not m and GetTime()-lastLoad>=10 and not call(InCombatLockdown) then
      lastLoad=GetTime()
      local loader=C_AddOns and C_AddOns.LoadAddOn or _G.LoadAddOn
      call(loader,"AltimeterHeightData")
      m=_G.AltimeterHeightData
    end
    if type(m)~="table" or type(m.Sample)~="function" then
      terrainReason="AltimeterHeightData not installed or loaded"
      return
    end
    if m.apiVersion~=1 then terrainReason="unsupported height-data API";return end
    return m
  end
  local function terrainZ(t)
    if not t or not C_Map or not CreateVector2D or not C_Map.GetWorldPosFromMapPos then
      terrainReason="world map conversion unavailable";return
    end
    local k=string.format("%s:%.4f:%.4f",t.map,t.x,t.y)
    local c=terrainCache[k]
    local now=GetTime()
    if c and (c.z~=nil or now-c.time<10) then terrainReason=c.reason;return c.z end
    if call(InCombatLockdown) then terrainReason="terrain loading deferred in combat";return end
    local m=heightModule()
    if not m then return end
    local map,w=call(C_Map.GetWorldPosFromMapPos,t.map,CreateVector2D(t.x/100,t.y/100))
    local x,y
    if w then x,y=call(w.GetXY,w);x,y=num(x),num(y) end
    map=num(map)
    if not (x and y and map) then terrainReason="world position unavailable";return end
    local ok,z,reason=pcall(m.Sample,x,y,map)
    z=ok and num(z) or nil
    local _,build=call(GetBuildInfo)
    local outdated=tostring(m.build)~=tostring(build)
    terrainReason=z and ("terrain estimate"..(outdated and " (dataset build "..tostring(m.build)..", client "..tostring(build)..")" or "")) or ("no terrain: "..tostring(ok and reason or "sampling failed"))
    terrainCache[k]={z=z,reason=terrainReason,time=now}
    return z
  end
  function E.TargetZ(t)
    local k=key(t)
    if not k then return end
    if k==testKey and testZ then return testZ,"test" end
    local z=num(tonumber(t.action.opts and t.action.opts.z))
    if z then return z,"guide" end
    local db=stored()
    z=db and num(db[k])
    if z then return z,"saved" end
    z=knownPin(t)
    if z then return z,"landmark" end
    z=terrainZ(t)
    if z then return z,"terrain" end
  end
  local function pinType(r)
    local t=Enum and Enum.SuperTrackingMapPinType
    if not t then return end
    if r[1]==1 then return t.TaxiNode end
    return t.AreaPOI
  end
  local function restore(j)
    local s=C_SuperTrack
    local kind,id=call(s.GetSuperTrackedMapPin)
    if (j.active and kind==pinType(j.active) and id==j.active[2]) or (j.owned and kind==pinType(j.owned) and id==j.owned[2]) then
      call(s.ClearSuperTrackedMapPin)
      if j.quest and j.quest>0 then call(s.SetSuperTrackedQuestID,j.quest)
      elseif j.user then call(s.SetSuperTrackedUserWaypoint,true)
      elseif j.kind~=nil and j.id then call(s.SetSuperTrackedMapPin,j.kind,j.id)
      elseif j.content~=nil and j.contentId then call(s.SetSuperTrackedContent,j.content,j.contentId)
      elseif j.vignette then call(s.SetSuperTrackedVignette,j.vignette) end
    end
  end
  local function finish(msg)
    local j=job;job=nil
    probe:SetScript("OnUpdate",nil)
    if j then restore(j) end
    if msg and j and j.mode~="auto" then say(msg) end
  end
  local function saveResult(mode,k,z,map,x,y)
    last={z=z,map=map,time=GetTime(),x=x,y=y}
    if mode=="save" then
      local t=target()
      local d=t and t.action and SCORPIO.Steps:GotoDistance(t.action)
      local db=stored()
      if db and key(t)==k and d and d<=10 then
        db[k]=z
        say(string.format("Saved destination elevation %.2f. Guide option: z=%.2f",z,z))
      else say("Not saved. Stand within 10 yards of the same waypoint and try again.") end
    end
  end
  -- Determine which of the two solutions from each landmark agrees with others.
  -- A single landmark cannot determine the sign; only Valanaar's tested lower branch is retained.
  local function solve(map,obs)
    if #obs==1 and map==2991 and #refs[map]==1 then
      local a=obs[1]
      if a.h>=8 then return a.z-a.h,1 end
      return
    end
    local candidates={}
    for _,a in ipairs(obs) do
      for _,c in ipairs({a.z-a.h,a.z+a.h}) do
        local n,weighted,weight,resid,lo,hi=0,0,0,0,math.huge,-math.huge
        for _,b in ipairs(obs) do
          local v1,v2=b.z-b.h,b.z+b.h
          local v=math.abs(v1-c)<math.abs(v2-c) and v1 or v2
          local diff=math.abs(v-c)
          if diff<=b.tol+ a.tol then
            local w=1/(b.tol*b.tol)
            n=n+1;weighted=weighted+v*w;weight=weight+w
            resid=resid+diff*w;lo=math.min(lo,b.z);hi=math.max(hi,b.z)
          end
        end
        if n>=2 and hi-lo>=12 then candidates[#candidates+1]={n=n,z=weighted/weight,err=resid/weight} end
      end
    end
    table.sort(candidates,function(a,b) if a.n~=b.n then return a.n>b.n end return a.err<b.err end)
    local best=candidates[1]
    if not best then return end
    for i=2,#candidates do
      local b=candidates[i]
      if b.n==best.n and math.abs(b.z-best.z)>8 and b.err<=best.err+2 then return end
    end
    return best.z,best.n
  end
  local function choose(map,x,y,hint)
    local pool,selected={},{}
    for _,r in ipairs(refs[map] or {}) do
      local dist=math.sqrt((x-r[3])^2+(y-r[4])^2)
      if dist>=25 and dist<=9000 and pinType(r)~=nil then
        local score=hint and dist/math.max(20,math.abs(r[5]-hint)) or dist
        pool[#pool+1]={r=r,score=score,dist=dist}
      end
    end
    for i=1,math.min(5,#pool) do
      local best,score
      for k,p in ipairs(pool) do
        local diverse=#selected==0
        for _,r in ipairs(selected) do if math.abs(p.r[5]-r[5])>=30 then diverse=true end end
        local s=p.score*(diverse and 1 or 3)
        if not score or s<score then best,score=k,s end
      end
      selected[#selected+1]=table.remove(pool,best).r
    end
    return selected
  end
  local function complete(j,x,y)
    local z,n=solve(j.map,j.obs)
    finish()
    if j.mode~="auto" then
      say(string.format("Map %d: %d usable references.",j.map,#j.obs))
      if j.map==2991 and j.obs[1] then
        local a=j.obs[1]
        say(string.format("Candidate Z %.2f OR %.2f (lower estimate used).",a.z-a.h,a.z+a.h))
      end
      if z then say(string.format("Calculated Z %.2f (%d reference%s).",z,n,n==1 and "" or "s"))
      else say("No unambiguous altitude from available landmarks.") end
    end
    if z then saveResult(j.mode,j.key,z,j.map,x,y) end
  end
  local function selectNext(j)
    j.index=j.index+1
    j.active=j.list[j.index]
    if not j.active then return false end
    j.frames=0;j.h=nil
    call(C_SuperTrack.SetSuperTrackedMapPin,pinType(j.active),j.active[2])
    return true
  end
  local function advance(j,x,y)
    if j.index>=#j.list then complete(j,x,y) else selectNext(j) end
  end
  local function measure()
    local j=job;if not j then return end
    local x,y,z,map=here()
    if not (x and y and map==j.map) or unsafe() then finish("Measurement interrupted.");return end
    if GetTime()-j.start>3 then complete(j,x,y);return end
    if j.mode~="auto" and math.abs(x-j.x)+math.abs(y-j.y)>0.2 then finish("Stand still and try again.");return end
    if (x-j.x)^2+(y-j.y)^2>100 then finish("Moved too far during measurement.");return end
    local ox,oy=j.px,j.py;j.px,j.py=x,y
    j.frames=j.frames+1
    if j.frames<3 then return end
    local r=j.active
    local kind,id=call(C_SuperTrack.GetSuperTrackedMapPin)
    if kind~=pinType(r) or id~=r[2] then
      if j.frames>8 then
        if (j.owned and kind==pinType(j.owned) and id==j.owned[2]) or (kind==j.kind and id==j.id) or id==nil then
          advance(j,x,y)
        else finish("Native tracking changed.") end
      end
      return
    end
    j.owned=r
    local d=num(call(C_Navigation.GetDistance))
    if not d or d<=0 then if j.frames>=8 then advance(j,x,y) end;return end
    local across=math.sqrt((ox-r[3])^2+(oy-r[4])^2)
    if d<across-0.5 then advance(j,x,y);return end
    local h=math.sqrt(math.max(0,d*d-across*across))
    if h<8 then advance(j,x,y);return end
    if j.h and math.abs(j.h-h)<(j.mode=="auto" and 3 or 0.5) then
      local stale=false
      for _,a in ipairs(j.obs) do
        if math.abs(a.d-d)<=0.05+math.sqrt((ox-a.x)^2+(oy-a.y)^2) then stale=true;break end
      end
      local tol=math.max(1.5,0.25*d/h)
      if not stale and tol<=12 then j.obs[#j.obs+1]={z=r[5],h=h,tol=tol,d=d,x=ox,y=oy} end
      if #j.obs>=3 then
        local solution=solve(j.map,j.obs)
        if solution then complete(j,x,y);return end
      end
      advance(j,x,y)
    elseif j.frames>=10 then advance(j,x,y)
    else j.h=h end
  end
  local function update()
    local ok,e=pcall(measure)
    if not ok then finish("Measurement error: "..tostring(e)) end
  end
  local function begin(mode,k)
    if job then if mode=="auto" then return end;finish("Previous measurement cancelled.") end
    if unsafe() then if mode~="auto" then say("Test while alive, grounded and out of combat.") end;return end
    local x,y,z,map=here()
    if not x or not y or not map then if mode~="auto" then say("Position unavailable.") end;return end
    if z and z~=0 then
      if mode~="auto" then say(string.format("Map %d: native Z %.2f.",map,z)) end
      saveResult(mode,k,z,map,x,y);return
    end
    if not refs[map] then if mode~="auto" then say("No elevation references for map "..map..".") end;return end
    local s,n=C_SuperTrack,C_Navigation
    if not(s and n and type(s.SetSuperTrackedMapPin)=="function" and type(s.ClearSuperTrackedMapPin)=="function" and type(s.GetSuperTrackedMapPin)=="function" and type(n.GetDistance)=="function") then
      if mode~="auto" then say("Required navigation APIs are not available.") end;return
    end
    local list=choose(map,x,y,last and last.map==map and last.z)
    if #list==0 then if mode~="auto" then say("No usable landmarks in range.") end;return end
    local kind,id=call(s.GetSuperTrackedMapPin)
    local content,contentId=call(s.GetSuperTrackedContent)
    job={mode=mode,key=k,map=map,x=x,y=y,px=x,py=y,start=GetTime(),list=list,index=0,obs={},quest=num(call(s.GetSuperTrackedQuestID)),user=call(s.IsSuperTrackingUserWaypoint),kind=kind,id=id,content=content,contentId=contentId,vignette=call(s.GetSuperTrackedVignette)}
    selectNext(job)
    if mode~="auto" then say("Measuring. Stand still for a moment.") end
    probe:SetScript("OnUpdate",update)
  end
  function E.Delta(t)
    local dest,source=E.TargetZ(t)
    if not dest or unsafe() then return end
    local x,y,z,map=here()
    if not x or not y or not map then return end
    if z and z~=0 then return dest-z,source end
    local now=GetTime()
    if refs[map] and now>=nextAttempt then nextAttempt=now+4;begin("auto") end
    if last and last.map==map and now-last.time<=12 and (x-last.x)^2+(y-last.y)^2<=3600 then
      return dest-last.z, (now-last.time>4 and "terrain" or source)
    end
    -- The client may report no native Z, or a landmark probe may fail while moving.
    -- Ground height is only an estimate (not a building floor); mark the delta accordingly.
    local m=_G.ScorpioPathfinderTerrain
    if type(m)=="table" and type(m.Sample)=="function" then
      local ground=num(call(m.Sample,x,y,map))
      if ground then return dest-ground,"terrain" end
    end
  end
  elevationTest=function() begin("manual") end
  function E.Command(cmd,rest)
    if cmd=="zstatus" then
      local t=target()
      local z,source=E.TargetZ(t)
      local _,build=call(GetBuildInfo)
      local m=heightModule()
      say("Client build "..tostring(build)..", terrain module "..(m and ((m.embedded and "embedded build " or "build ")..tostring(m.build)) or "unavailable")..".")
      if t then say(string.format("Waypoint %.2f, %.2f: %s",t.x,t.y,z and string.format("Z %.2f (%s)",z,source) or "Z unknown")) end
      if not z or source=="terrain" then say(terrainReason) end
    elseif cmd=="zsave" then
      local t=target();local k=key(t)
      local d=t and t.action and SCORPIO.Steps:GotoDistance(t.action)
      if not k or not d or d>10 then say("Stand within 10 yards of the current guide waypoint before saving.");return end
      if num(tonumber(t.action.opts and t.action.opts.z)) then say("This guide already specifies z=. Edit that value to change it.");return end
      begin("save",k)
    elseif cmd=="ztest" then
      if rest=="off" then testKey,testZ=nil,nil;say("Temporary test cleared.");return end
      local k=key(target());local z=num(tonumber(rest))
      if not k or not z then say("Usage: /sp ztest <height> or /sp ztest off");return end
      testKey,testZ=k,z;nextAttempt=0
      say("Temporary destination height "..z.." (current waypoint only).")
    end
  end
end

SLASH_SCORPIOPATHFINDERZ1 = "/spz"
SlashCmdList.SCORPIOPATHFINDERZ = elevationTest

-- slash commands
SLASH_SCORPIOPATHFINDER1 = "/sp"
SLASH_SCORPIOPATHFINDER2 = "/scorpiopathfinder"
SlashCmdList.SCORPIOPATHFINDER = function(msg)
  local cmd, rest = msg:match("^(%S*)%s*(.-)$")
  cmd = cmd:lower()
  if cmd == "" or cmd == "toggle" then SCORPIO.UI:Toggle()
  elseif cmd == "show" then SCORPIO.UI:Show()
  elseif cmd == "hide" then SCORPIO.UI:Hide()
  elseif cmd == "list" then
    for _, id in ipairs(SCORPIO.guideOrder) do
      local g = SCORPIO.guides[id]
      local ok, why = SCORPIO:GuideApplies(g)
      SCORPIO.Print("%s%s  (%s, %d steps)%s", ok and "" or "|cFF888888", id, g.title or "", #g.steps, ok and "" or ("  - " .. why))
    end
  elseif cmd == "author" then SCORPIO.author:Command(rest)
  elseif cmd == "record" then SCORPIO.Recorder.Summary()
  elseif cmd == "runs" then SCORPIO.Runs:List()
  elseif cmd == "report" then SCORPIO.Runs:Command(rest)
  elseif cmd == "live" then
    if SCORPIO.live and SCORPIO.guides[SCORPIO.live.id] then SCORPIO.Steps:Load(SCORPIO.live.id)
    else SCORPIO.Print("no live guide: no compatible live guide is installed") end
  elseif cmd == "guide" and rest ~= "" then
    rest = SCORPIO.ResolveGuideID(rest)
    if SCORPIO.guides[rest] then SCORPIO.Steps:Load(rest, nil, true) else SCORPIO.Print("No guide with id %s", rest) end
  elseif cmd == "next" then SCORPIO.Steps:Advance(1, true)
  elseif cmd == "prev" then SCORPIO.Steps:Advance(-1, true)
  elseif cmd == "reset" then SCORPIO.Steps:Reset()
  elseif cmd == "resync" then SCORPIO.Steps:Resync()
  elseif cmd == "syncdebug" then SCORPIO.Steps:SyncDebug()
  elseif cmd == "syncmissed" then SCORPIO.Steps:SyncMissed()
  elseif cmd == "sync" then SCORPIO.UI:ShowSmartSync()
  elseif cmd == "unavailable" then SCORPIO.Steps:Unavailable(rest)
  elseif cmd == "elevation" or cmd == "z" then elevationTest()
  elseif cmd == "zsave" or cmd == "ztest" or cmd == "zstatus" then SCORPIO.Elevation.Command(cmd,rest)
  elseif cmd == "theme" then SCORPIO.Themes.Command(rest)
  elseif cmd == "way" then
    if rest:lower() == "clear" then
      SCORPIO.Map:ClearDestination()
    else
      local x, y = rest:match("^(%d+%.?%d*)[%s,]+(%d+%.?%d*)$")
      x, y = tonumber(x), tonumber(y)
      local map = C_Map.GetBestMapForUnit("player")

      if x and y and x <= 100 and y <= 100 and map then
        SCORPIO.Map:SelectDestination({map=map, x=x, y=y})
      else
        SCORPIO.Print("Usage: /sp way <x> <y> or /sp way clear")
      end
    end
  elseif cmd == "arrow" then SCORPIO.Settings:Set("showArrow", not SCORPIO.db.settings.showArrow)
  elseif cmd == "route" then if SCORPIO.Route then SCORPIO.Route.Command(rest) else SCORPIO.Print("Terrain routing is not loaded.") end
  elseif cmd == "settings" or cmd == "config" or cmd == "options" then SCORPIO.Settings:Toggle()
  elseif cmd == "season" then
    local n = tonumber(rest)
    SCORPIO.Settings:Set("season", n)
    SCORPIO.Print("season override: %s", tostring(n))
  elseif cmd == "why" then SCORPIO.Steps:Explain()
  elseif cmd == "debug" then
    SCORPIO.db.settings.debug = not SCORPIO.db.settings.debug
    SCORPIO.Print("debug trace %s", SCORPIO.db.settings.debug and "on" or "off")
  elseif cmd == "lock" then
    SCORPIO.db.settings.locked = not SCORPIO.db.settings.locked
    SCORPIO.Print("window %s", SCORPIO.db.settings.locked and "locked" or "unlocked")
  else
    SCORPIO.Print("commands: show, hide, settings, theme, elevation, zsave, ztest, zstatus, list, guide <id>, live, import, remove <id>, author, record, runs, report <note>, next, prev, reset, resync, sync, syncdebug, syncmissed, unavailable [questID|list|clear], why, way <x> <y>, way clear, arrow, lock, season <0|1|2>")
  end
end
