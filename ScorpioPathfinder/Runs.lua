-- Run reports: how a guide actually played, for its author and for the original authoring tools's guide pages.
-- Records, account-wide in ScorpioPathfinderDB.runs.list, one run per character per guide played:
--   time per step (not counting AFK), the level on arriving at each step, deaths and where,
--   quest XP from turn-ins, and "this step is wrong" notes (/sp report, the ! button on the step window).
-- Nothing leaves the game: the player uploads the saved variables on the original authoring tools/runs if they want to.
-- No names, realms or GUIDs: a run names its character by a random id, so runs of one character group together.
-- Step ids are positional (s12), so each step also keeps a fingerprint of its first action (accept:6342); the
-- site shows a step's numbers only while the guide's step with that id still has that fingerprint.
local SCORPIO = ScorpioPathfinder
SCORPIO.Runs = {}
local Runs = SCORPIO.Runs
local API = SCORPIO.API

local TICK = 5          -- seconds between time samples
local MAX_RUNS = 100
local MAX_DEATHS = 50
local MAX_REPORTS = 30
local MAX_NOTE = 300

function Runs.Enabled()
  return SCORPIO.db and SCORPIO.db.settings.runs ~= false
end

function Runs.Store()
  ScorpioPathfinderDB = ScorpioPathfinderDB or {}
  local s = ScorpioPathfinderDB.runs
  if not s then
    s = { version = 1, list = {} }
    ScorpioPathfinderDB.runs = s
  end
  return s
end

local function now()
  return time and time() or 0
end

local CHARS = "abcdefghijklmnopqrstuvwxyz0123456789"
local function randomId(n)
  local out = {}
  for i = 1, n do
    local c = math.random(1, #CHARS)
    out[i] = CHARS:sub(c, c)
  end
  return table.concat(out)
end

--- This character's random id, made once and kept in its own saved variables.
function Runs.CharId()
  SCORPIO.db.runChar = SCORPIO.db.runChar or randomId(12)
  return SCORPIO.db.runChar
end

--- Level with the fraction of the way to the next one, to a tenth (11.6).
function Runs.Level()
  local max = UnitXPMax and UnitXPMax("player") or 0
  local lvl = (UnitLevel("player") or 1) + (max > 0 and (UnitXP("player") or 0) / max or 0)
  return math.floor(lvl * 10) / 10
end

--- A step's fingerprint: its first action other than a goto or waypoint, verb and first argument ("turnin:426");
--- for a step of gotos only, the first one's zone and rounded position ("goto:Tirisfal Glades:62:52"); "-" without
--- actions. Most steps start with a goto in the guide's one zone, so a goto's zone alone tells them apart from
--- nothing. `stepKey` in the original authoring tools's src/core/runs.ts computes the same from a guide's source.
function Runs.StepKey(step)
  local actions = step and step.actions or {}
  for _, a in ipairs(actions) do
    if a.verb ~= "goto" and a.verb ~= "waypoint" then
      local arg = a.args and a.args[1]
      return a.verb .. ":" .. (arg ~= nil and tostring(arg) or "")
    end
  end
  local a = actions[1]
  if not a then return "-" end
  local args = a.args or {}
  local function round(v) return type(v) == "number" and tostring(math.floor(v + 0.5)) or "" end
  return a.verb .. ":" .. tostring(args[1] or "") .. ":" .. round(args[2]) .. ":" .. round(args[3])
end

--- The unfinished run of this character on guide `id`; a new one when `create` is set and there is none.
function Runs:Open(id, create)
  local store, char = self.Store(), self.CharId()
  for i = #store.list, 1, -1 do
    local r = store.list[i]
    if r.char == char and r.guide == id and not r.finished then return r end
  end
  if not create then return nil end
  local p = SCORPIO.Player.state
  local level = self.Level()
  local r = {
    id = randomId(12), char = char, guide = id,
    game = p.game, season = p.season, hardcore = p.hardcore and true or false, xprate = p.xprate,
    race = p.race, class = p.class, faction = p.faction,
    started = now(), updated = now(), finished = false, played = 0,
    levels = { level, level }, steps = {}, deaths = {}, xp = {}, reports = {},
  }
  store.list[#store.list + 1] = r
  while #store.list > MAX_RUNS do table.remove(store.list, 1) end
  return r
end

--- The run being recorded for the guide the step engine has loaded; nil when recording is off. A new run opens
--- only while the guide has something left to play, so logging in on a finished guide doesn't start one.
function Runs:Current()
  local g = SCORPIO.Steps.guide
  if not g or not self.Enabled() then return nil end
  if not self.run or self.run.guide ~= g.id or self.run.finished then self.run = self:Open(g.id, not SCORPIO.Steps:AtEnd()) end
  return self.run
end

--- The record of `step` in run `r`, made on first sight with the level the player arrived at.
function Runs:StepRecord(r, step)
  local s = r.steps[step.id]
  if not s then
    s = { k = self.StepKey(step), t = 0, l = self.Level(), d = 0 }
    r.steps[step.id] = s
  end
  return s
end

--- Called by the step engine whenever the position may have changed.
--- The engine may be past the last step here (it then loads the next guide of the chain, or stays on the last).
function Runs:Observe()
  local r = self:Current()
  if not r then return end
  local g, index = SCORPIO.Steps.guide, SCORPIO.Steps.index
  local step = g.steps[math.min(index, #g.steps)]
  if not step then return end
  self:StepRecord(r, step)
  r.updated = now()
  r.levels[2] = self.Level()
  -- the guide's last step is done: the run is over (loading the next guide in the chain opens a new one)
  if SCORPIO.Steps:AtEnd() and not r.finished then
    r.finished = true
    SCORPIO.Print("%s", self:Summary(r, true))
  end
end

--- Count `seconds` of play on the current step, unless the player is away.
function Runs:Tick(seconds)
  if UnitIsAFK and UnitIsAFK("player") then return end
  local r = self:Current()
  local step = r and SCORPIO.Steps:Current()
  if not step then return end
  local s = self:StepRecord(r, step)
  s.t = s.t + seconds
  r.played = r.played + seconds
  r.updated = now()
end

function Runs:Died()
  local r = self:Current()
  local step = r and SCORPIO.Steps:Current()
  if not step then return end
  local s = self:StepRecord(r, step)
  s.d = s.d + 1
  if #r.deaths < MAX_DEATHS then
    local map, x, y = API.PlayerPosition()
    r.deaths[#r.deaths + 1] = { s = step.id, m = map, x = x, y = y, l = self.Level() }
  end
end

function Runs:QuestXP(questId, xp)
  local r = self:Current()
  if r and questId and xp and xp > 0 then r.xp[questId] = xp end
end

--- "This step is wrong": the note with the step, where the player stands, the quest log and the target.
--- Returns the report, or nil and why not.
function Runs:Report(note)
  note = (note or ""):gsub("^%s+", ""):gsub("%s+$", "")
  if note == "" then return nil, "write what is wrong: /sp report <note>" end
  if not self.Enabled() then return nil, "run reports are off (settings)" end
  local r = self:Current()
  local step = r and SCORPIO.Steps:Current()
  if not step then return nil, "no guide loaded" end
  if #r.reports >= MAX_REPORTS then return nil, "this run has " .. MAX_REPORTS .. " reports already" end
  local map, x, y = API.PlayerPosition()
  local quests = {}
  for _, q in ipairs(API.QuestLog()) do quests[#quests + 1] = q.id end
  local rep = { s = step.id, k = self.StepKey(step), note = note:sub(1, MAX_NOTE), at = now(), m = map, x = x, y = y, l = self.Level(), quests = quests }
  local kind, id = API.GuidEntity(UnitGUID and UnitGUID("target"))
  if kind then rep.target = { kind = kind, id = id, name = UnitName and UnitName("target") or nil } end
  r.reports[#r.reports + 1] = rep
  return rep
end

local function duration(s)
  if s >= 3600 then return string.format("%dh %02dm", s / 3600, (s % 3600) / 60) end
  return string.format("%dm", math.floor(s / 60))
end

--- One line about a run: guide, time, deaths, levels, reports.
function Runs:Summary(r, done)
  local g = SCORPIO.guides[r.guide]
  local deaths = 0
  for _, s in pairs(r.steps) do deaths = deaths + (s.d or 0) end
  local parts = {
    string.format("%s%s", done and "finished " or "", g and g.title or r.guide),
    duration(r.played or 0),
    string.format("%d death%s", deaths, deaths == 1 and "" or "s"),
    string.format("level %.1f to %.1f", r.levels[1], r.levels[2]),
  }
  if #r.reports > 0 then parts[#parts + 1] = string.format("%d report%s", #r.reports, #r.reports == 1 and "" or "s") end
  local line = table.concat(parts, ", ")
  if done then line = line .. ". Run report saved locally" end
  return line
end

--- `/sp runs`: the latest runs.
function Runs:List()
  local list = self.Store().list
  if #list == 0 then
    SCORPIO.Print("no runs recorded yet%s", self.Enabled() and "" or " - run reports are off (settings)")
    return
  end
  for i = #list, math.max(1, #list - 9), -1 do
    local r = list[i]
    SCORPIO.Print("%s%s", r.finished and "" or "|cFF888888(playing)|r ", self:Summary(r))
  end
  SCORPIO.Print("Reports are saved locally in your saved variables.")
end

--- `/sp report <note>`, and the step window's button.
function Runs:Command(note)
  local rep, why = self:Report(note)
  if rep then
    SCORPIO.Print("noted for step %s. Report saved locally.", rep.s)
  else
    SCORPIO.Print("%s", why)
  end
end

--- Ask for a note in a popup, then report it.
function Runs:Ask()
  if not StaticPopupDialogs or not StaticPopup_Show then return end
  StaticPopupDialogs.SCORPIOPATHFINDER_REPORT = StaticPopupDialogs.SCORPIOPATHFINDER_REPORT or {
    text = "What is wrong with this step?",
    button1 = ACCEPT or "Accept", button2 = CANCEL or "Cancel",
    hasEditBox = true, maxLetters = MAX_NOTE, editBoxWidth = 260,
    OnAccept = function(self) Runs:Command((self.editBox or self.EditBox):GetText()) end,
    EditBoxOnEnterPressed = function(self)
      Runs:Command(self:GetText())
      self:GetParent():Hide()
    end,
    EditBoxOnEscapePressed = function(self) self:GetParent():Hide() end,
    timeout = 0, whileDead = true, hideOnEscape = true,
  }
  StaticPopup_Show("SCORPIOPATHFINDER_REPORT")
end

--- For tests: forget the open run.
function Runs:Reset()
  self.run = nil
end

local frame = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_DEAD", "QUEST_TURNED_IN" }) do pcall(frame.RegisterEvent, frame, e) end
frame:SetScript("OnEvent", function(_, event, ...)
  if event == "PLAYER_DEAD" then Runs:Died()
  elseif event == "QUEST_TURNED_IN" then Runs:QuestXP(...) end
end)
if C_Timer and C_Timer.NewTicker then
  C_Timer.NewTicker(TICK, function() if SCORPIO.started then Runs:Tick(TICK) end end)
end
