-- Quest data recorder: what the game itself says about each quest, for guide authoring tools's databases.
-- Records, account-wide in ScorpioPathfinderDB.recorded.quests[questId]:
--   title, level        from the quest log
--   xp                  the XP the turn-in gave, with what it depends on: xpLevel (the character's level before
--                       the turn-in), xpRate (the XP rate the addon assumes) and season (era, som, sod)
--   start, finish       the NPC (or object) that gave / took the quest: kind, id, name, and where the player stood
--   obj[i]              each objective's type, text and required count, the creatures killed as it went up
--                       (units[id] = name),
--                       and a few positions where it went up
-- Copy WTF/Account/<account>/SavedVariables/ScorpioPathfinder.lua into the original authoring tools's data/recorded/ and rebuild
-- the database: recorded values win over pfQuest, Wowhead and the guides. Turn off in the settings panel.
local SCORPIO = ScorpioPathfinder
SCORPIO.Recorder = {}
local R = SCORPIO.Recorder
local API = SCORPIO.API

local MAX_SPOTS = 12

function R.Enabled()
  return SCORPIO.db and SCORPIO.db.settings.record ~= false
end

function R.Store()
  ScorpioPathfinderDB = ScorpioPathfinderDB or {}
  local rec = ScorpioPathfinderDB.recorded
  if not rec then
    rec = { version = 1, quests = {} }
    ScorpioPathfinderDB.recorded = rec
  end
  return rec
end

local function quest(id)
  local q = R.Store().quests[id]
  if not q then
    q = {}
    R.Store().quests[id] = q
  end
  q.game = SCORPIO.Player.state.game
  q.seen = date and date("%Y-%m-%d") or nil
  return q
end

--- The NPC or object the player is talking to, and where the player stands.
function R.Here()
  local kind, id = API.GuidEntity(UnitGUID and UnitGUID("npc"))
  local map, x, y = API.PlayerPosition()
  local spot = { map = map, x = x, y = y }
  if kind then
    spot.kind, spot.id, spot.name = kind, id, UnitName and UnitName("npc") or nil
  end
  return spot
end

-- objective counts last seen, to notice when one goes up: [questId][i] = numFulfilled
local counts = {}
-- the last creature the player killed: { id, name, at }
local lastKill
-- the character's level when a quest's reward window opened: a turn-in that levels you up reports the new level
local levelAtReward = {}

--- Read the quest log: levels, objectives, and where objective counts went up.
function R.ScanLog()
  if not R.Enabled() then return end
  local now = GetTime and GetTime() or 0
  for _, entry in ipairs(API.QuestLog()) do
    local q = quest(entry.id)
    q.title = entry.title or q.title
    if entry.level and entry.level > 0 then q.level = entry.level end
    local objectives = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(entry.id)
    if objectives then
      q.obj = q.obj or {}
      local seen = counts[entry.id] or {}
      for i, o in ipairs(objectives) do
        local rec = q.obj[i] or {}
        q.obj[i] = rec
        rec.type, rec.text, rec.need = o.type, (o.text or ""):gsub(":?%s*%d+%s*/%s*%d+%s*$", ""), o.numRequired
        local have = o.numFulfilled or 0
        if seen[i] and have > seen[i] then
          -- it went up just now: remember where, and what was just killed
          local map, x, y = API.PlayerPosition()
          rec.spots = rec.spots or {}
          if map and #rec.spots < MAX_SPOTS then rec.spots[#rec.spots + 1] = { map, x, y } end
          if o.type == "monster" then
            local kill = lastKill and now - lastKill.at < 3 and lastKill
            if not kill then -- no combat log on this client
              local kind, id, name = API.DeadTarget()
              if kind then kill = { id = id, name = name } end
            end
            if kill then
              rec.units = rec.units or {}
              rec.units[kill.id] = kill.name or true
            end
          end
        end
        seen[i] = have
      end
      counts[entry.id] = seen
    end
  end
end

local frame = CreateFrame("Frame")
for _, e in ipairs({ "QUEST_DETAIL", "QUEST_ACCEPTED", "QUEST_COMPLETE", "QUEST_TURNED_IN", "QUEST_LOG_UPDATE", "PLAYER_ENTERING_WORLD" }) do
  pcall(frame.RegisterEvent, frame, e)
end
if API.CombatLogAllowed() then frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED") end
local scanQueued = false
function R.OnEvent(event, ...)
  if not R.Enabled() then return end
  if event == "QUEST_DETAIL" then
    local id = GetQuestID and GetQuestID()
    if id and id > 0 then
      local q = quest(id)
      q.title = GetTitleText and GetTitleText() or q.title
      local here = R.Here()
      if here.kind then q.start = here end -- quests from items have no NPC
    end
  elseif event == "QUEST_COMPLETE" then
    local id = GetQuestID and GetQuestID()
    if id and id > 0 then
      local here = R.Here()
      if here.kind then quest(id).finish = here end
      levelAtReward[id] = UnitLevel and UnitLevel("player") or nil
    end
  elseif event == "QUEST_TURNED_IN" then
    local id, xp = ...
    if id then
      local q = quest(id)
      q.done = true
      if xp and xp > 0 then
        -- what the studio needs to turn it back into the quest's own XP: rate, and the level that scales it down
        local p = SCORPIO.Player.state
        q.xp, q.xpLevel, q.xpRate, q.season = xp, levelAtReward[id] or (UnitLevel and UnitLevel("player")), p.xprate, p.season
      end
      levelAtReward[id] = nil
      counts[id] = nil
    end
  elseif event == "COMBAT_LOG_EVENT_UNFILTERED" then
    if not CombatLogGetCurrentEventInfo then return end
    local _, sub, _, sourceGUID, _, _, _, destGUID, destName = CombatLogGetCurrentEventInfo()
    if sub == "PARTY_KILL" and sourceGUID == UnitGUID("player") then
      local kind, id = API.GuidEntity(destGUID)
      if kind == "U" then lastKill = { id = id, name = destName, at = GetTime() } end
    end
  else
    -- QUEST_ACCEPTED, QUEST_LOG_UPDATE, login: read the log once things settle
    if scanQueued or not C_Timer then return end
    scanQueued = true
    C_Timer.After(0.5, function()
      scanQueued = false
      R.ScanLog()
    end)
  end
end
frame:SetScript("OnEvent", function(_, ...) R.OnEvent(...) end)

--- `/sp record`: what has been recorded so far.
function R.Summary()
  local n, givers, enders = 0, 0, 0
  for _, q in pairs(R.Store().quests) do
    n = n + 1
    if q.start then givers = givers + 1 end
    if q.finish then enders = enders + 1 end
  end
  SCORPIO.Print("recorded %d quests (%d givers, %d turn-ins)%s. Quest data is stored locally in your saved variables.", n, givers, enders, R.Enabled() and "" or " - recording is off (settings)")
end
