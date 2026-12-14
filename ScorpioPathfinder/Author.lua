-- Guide authoring by playing: records what the player does into a ScorpioPathfinder guide.
--   /sp author start <title>   start recording (a small panel shows the step being recorded)
--   /sp author step            the next action starts a new step
--   /sp author note <text>     a text line on the current step
--   /sp author undo            remove the last recorded line
--   /sp author stop            finish: the guide is registered and saved like an imported one, and kept as
--                              .guide text in ScorpioPathfinderDB.authored for the studio (drop the saved variables
--                              file on it)
--   /sp author export          the last finished guide as an SCORPIO1 string to copy
-- Recorded: quest accepts and turn-ins (with the NPC and a goto where you stood), objective progress (where it
-- started, and the creatures killed for it), flight paths learned and flights taken, setting and using the
-- hearthstone, spells learned at trainers and items bought. A session survives /reload.
local SCORPIO = ScorpioPathfinder
SCORPIO.author = SCORPIO.author or {}
local Au = SCORPIO.author
local API = SCORPIO.API

local function db()
  ScorpioPathfinderDB = ScorpioPathfinderDB or {}
  ScorpioPathfinderDB.authored = ScorpioPathfinderDB.authored or {}
  return ScorpioPathfinderDB
end

--- The session being recorded (kept in the saved variables), or nil.
function Au.Session() return db().authoring end

local function quote(s)
  s = tostring(s)
  if s:match('^[^%s()=,":]+$') then return s end
  return '"' .. s:gsub('\\', '\\\\'):gsub('"', '\\"') .. '"'
end

local function slug(s)
  return (tostring(s):lower():gsub("['’]", ""):gsub("[^%w]+", "-"):gsub("^%-+", ""):gsub("%-+$", ""))
end

-- ---- recording ------------------------------------------------------------------------------------------------

--- Where the player stands, as a goto line (nil inside instances).
local function gotoHere()
  local map, x, y = API.PlayerPosition()
  if not map then return nil end
  return string.format("goto %d %.1f %.1f", map, x, y)
end

--- The current step for `key`, or a new one (with `first` lines, nils skipped) when the key changed or a new
--- step was asked for.
local function stepFor(key, ...)
  local s = Au.Session()
  local cur = s.steps[#s.steps]
  if cur and cur.key == key and not s.newStep then return cur end
  s.newStep = false
  cur = { key = key, lines = {} }
  for i = 1, select("#", ...) do
    local l = select(i, ...)
    if l then cur.lines[#cur.lines + 1] = l end
  end
  s.steps[#s.steps + 1] = cur
  return cur
end

local function add(step, line)
  for _, l in ipairs(step.lines) do if l == line then return end end
  step.lines[#step.lines + 1] = line
  Au.last = line
  if Au.UpdatePanel then Au.UpdatePanel() end
end

local function noteName(kind, id, name)
  if id and name and name ~= "" then Au.Session().names[kind][id] = name end
end

-- the NPC (or object) the player is talking to, with where they stand; it counts for a short while only,
-- so a quest from an item later on isn't put on the last NPC
local talking
local TALK_WINDOW = 30

local function currentNpc()
  if talking and GetTime() - talking.at <= TALK_WINDOW then return talking end
  return nil
end

--- The step for talking to the current NPC (goto + talk), or a plain spot when there is no NPC (item quests).
local function npcStep()
  local t = currentNpc()
  if t and t.kind == "U" then
    noteName("npc", t.id, t.name)
    return stepFor("npc:" .. t.id, t.go, "talk " .. t.id)
  end
  local go = (t and t.go) or gotoHere()
  return stepFor("spot:" .. (go or "?"), go)
end

function Au:QuestAccepted(id)
  local title = C_QuestLog.GetTitleForQuestID and C_QuestLog.GetTitleForQuestID(id)
  noteName("quest", id, title)
  add(npcStep(), "accept " .. id)
end

function Au:QuestTurnedIn(id)
  add(npcStep(), "turnin " .. id)
  self.counts[id] = nil
end

-- objective counts seen, to notice progress: [questId][i] = numFulfilled
Au.counts = {}
local lastKill

function Au:ScanObjectives()
  for _, entry in ipairs(API.QuestLog()) do
    local objectives = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(entry.id)
    local seen = self.counts[entry.id]
    if objectives then
      local now = {}
      for i, o in ipairs(objectives) do
        now[i] = o.numFulfilled or 0
        if seen and seen[i] and now[i] > seen[i] then
          noteName("quest", entry.id, entry.title)
          local step = stepFor("obj:" .. entry.id, gotoHere())
          add(step, string.format("complete %d objective=%d", entry.id, i))
          if o.type == "monster" then
            local name
            if lastKill and lastKill.name and GetTime() - lastKill.at < 3 then name = lastKill.name
            else name = select(3, API.DeadTarget()) end -- no combat log on this client
            if name then add(step, "kill " .. quote(name)) end
          end
        end
      end
      self.counts[entry.id] = now
    end
  end
end

function Au:TookFlight(dest)
  local t = currentNpc()
  local talk
  if t and t.kind == "U" then talk = "talk " .. t.id; noteName("npc", t.id, t.name) end
  local step = stepFor("fly:" .. dest, (t and t.go) or gotoHere(), talk)
  add(step, "fly " .. quote(dest))
  Au.Session().newStep = true -- you land somewhere else
end

function Au:NewFlightPath()
  local place = (GetSubZoneText and GetSubZoneText() ~= "" and GetSubZoneText()) or (GetZoneText and GetZoneText()) or "?"
  add(npcStep(), "taxi " .. quote(place))
end

function Au:Hearth()
  local step = stepFor("hearth", "hearth")
  Au.last = "hearth"
  Au.Session().newStep = true
  if Au.UpdatePanel then Au.UpdatePanel() end
  return step
end

function Au:HomeSet(place)
  add(npcStep(), "hearth set=" .. quote(place))
end

function Au:Learned(spellId)
  add(npcStep(), "train " .. spellId)
end

function Au:Bought(itemId, count)
  local step = npcStep()
  -- buying the same item again adds to the count
  for i, l in ipairs(step.lines) do
    local id, n = l:match("^buy (%d+) count=(%d+)$")
    if tonumber(id) == itemId then step.lines[i] = string.format("buy %d count=%d", itemId, n + count); return end
  end
  add(step, string.format("buy %d count=%d", itemId, count))
end

-- ---- session ----------------------------------------------------------------------------------------------------

function Au:Start(title)
  if self.Session() then SCORPIO.Print("already recording %s: /sp author stop first", self.Session().title); return end
  title = (title and title ~= "") and title or ("Recorded " .. (date and date("%Y-%m-%d %H:%M") or "guide"))
  local p = SCORPIO.Player:Refresh(true)
  db().authoring = {
    title = title, startLevel = UnitLevel("player"), faction = p.faction, game = p.game,
    author = UnitName and UnitName("player") or nil, steps = {}, names = { npc = {}, quest = {} },
  }
  self.counts = {}
  for _, entry in ipairs(API.QuestLog()) do -- current progress is the baseline
    local objectives = C_QuestLog.GetQuestObjectives and C_QuestLog.GetQuestObjectives(entry.id)
    if objectives then
      local now = {}
      for i, o in ipairs(objectives) do now[i] = o.numFulfilled or 0 end
      self.counts[entry.id] = now
    end
  end
  self.lastHome = GetBindLocation and GetBindLocation()
  SCORPIO.Print("recording %q: play the route, then /sp author stop", title)
  if self.ShowPanel then self:ShowPanel() end
end

function Au:NewStep()
  local s = self.Session()
  if s then s.newStep = true; SCORPIO.Print("the next action starts a new step") end
end

function Au:Note(text)
  local s = self.Session()
  if not s or not text or text == "" then return end
  local cur = s.steps[#s.steps]
  if not cur or s.newStep then cur = stepFor("note:" .. #s.steps, gotoHere()) end
  cur.lines[#cur.lines + 1] = "> " .. text
  Au.last = "> " .. text
  if Au.UpdatePanel then Au.UpdatePanel() end
end

function Au:Undo()
  local s = self.Session()
  local cur = s and s.steps[#s.steps]
  if not cur then return end
  local removed = table.remove(cur.lines)
  -- a step left with only where-and-who lines is dropped
  local meaningful = false
  for _, l in ipairs(cur.lines) do if not (l:match("^goto ") or l:match("^talk ")) then meaningful = true end end
  if not meaningful then table.remove(s.steps) end
  SCORPIO.Print("undone: %s", removed or "?")
  if Au.UpdatePanel then Au.UpdatePanel() end
end

--- The session as .guide text, with a names block for the addon's import.
function Au:Text(s)
  s = s or self.Session()
  local endLevel = UnitLevel("player")
  local out = {
    "format 1", "",
    string.format("guide %s/%s", slug(s.author or "recorded"), slug(s.title)),
    "  title: " .. s.title,
  }
  if s.author then out[#out + 1] = "  author: " .. s.author end
  if s.faction and s.faction ~= "" then out[#out + 1] = "  faction: " .. s.faction end
  if s.game then out[#out + 1] = "  games: " .. s.game end
  out[#out + 1] = string.format("  levels: %d-%d", s.startLevel or 1, math.max(endLevel or 1, s.startLevel or 1))
  for _, step in ipairs(s.steps) do
    if #step.lines > 0 then
      out[#out + 1] = ""
      out[#out + 1] = "step"
      for _, l in ipairs(step.lines) do if l then out[#out + 1] = "  " .. l end end
    end
  end
  local names = {}
  for id, n in pairs(s.names.npc) do names[#names + 1] = string.format("  npc %d %s", id, quote(n)) end
  for id, n in pairs(s.names.quest) do names[#names + 1] = string.format("  quest %d %s", id, quote(n)) end
  if #names > 0 then
    table.sort(names)
    out[#out + 1] = ""
    out[#out + 1] = "names"
    for _, l in ipairs(names) do out[#out + 1] = l end
  end
  return table.concat(out, "\n") .. "\n"
end

function Au:Stop()
  local s = self.Session()
  if not s then SCORPIO.Print("not recording: /sp author start <title>"); return end
  local text = self:Text(s)
  db().authoring = nil
  if self.HidePanel then self:HidePanel() end
  db().authored[#db().authored + 1] = { title = s.title, text = text, at = time and time() or 0 }
  -- not `SCORPIO.Import and SCORPIO.Import.Add(text)`: an `and` keeps only the first value, so errors would always be nil
  local guides, errors
  if SCORPIO.Import then guides, errors = SCORPIO.Import.Add(text) end
  if guides then
    SCORPIO.Print("saved %q (%d steps). It's in your guide list; /sp author export for an SCORPIO1 string, or keep the local saved variables.", s.title, #guides[1].steps)
  else
    SCORPIO.Print("saved %q, but it didn't compile: %s", s.title, errors and errors[1] or "?")
  end
end

-- ---- SCORPIO1 strings for export ---------------------------------------------------------------------------------------

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
function Au.Base64(bytes)
  local out = {}
  for i = 1, #bytes, 3 do
    local a, b, c = bytes:byte(i, i + 2)
    local n = a * 65536 + (b or 0) * 256 + (c or 0)
    local s1, s2, s3, s4 = math.floor(n / 262144) % 64, math.floor(n / 4096) % 64, math.floor(n / 64) % 64, n % 64
    out[#out + 1] = B64:sub(s1 + 1, s1 + 1) .. B64:sub(s2 + 1, s2 + 1) .. (b and B64:sub(s3 + 1, s3 + 1) or "=") .. (c and B64:sub(s4 + 1, s4 + 1) or "=")
  end
  return table.concat(out)
end

--- The last finished guide (or `index`) as an SCORPIO1 string, or nil.
function Au:SCORPIO1(index)
  local list = db().authored
  local g = list[index or #list]
  local LibDeflate = LibStub and LibStub("LibDeflate", true)
  if not g or not LibDeflate then return nil end
  return "SCORPIO1:" .. Au.Base64(LibDeflate:CompressDeflate(g.text, { level = 9 }))
end

-- ---- events ---------------------------------------------------------------------------------------------------

local frame = CreateFrame("Frame")
for _, e in ipairs({ "GOSSIP_SHOW", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "QUEST_GREETING", "TAXIMAP_OPENED", "MERCHANT_SHOW", "TRAINER_SHOW",
                     "QUEST_ACCEPTED", "QUEST_TURNED_IN", "QUEST_LOG_UPDATE", "UI_INFO_MESSAGE",
                     "UNIT_SPELLCAST_SUCCEEDED", "LEARNED_SPELL_IN_TAB", "PLAYER_ENTERING_WORLD", "TRAINER_CLOSED", "CHAT_MSG_SYSTEM" }) do
  pcall(frame.RegisterEvent, frame, e)
end
if API.CombatLogAllowed() then frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED") end
local atTrainer = false
local scanQueued = false

function Au.OnEvent(event, ...)
  if event == "PLAYER_ENTERING_WORLD" then
    if Au.Session() and Au.ShowPanel then Au:ShowPanel() end
    return
  end
  if not Au.Session() then return end
  if event == "GOSSIP_SHOW" or event == "QUEST_DETAIL" or event == "QUEST_PROGRESS" or event == "QUEST_COMPLETE"
      or event == "QUEST_GREETING" or event == "TAXIMAP_OPENED" or event == "MERCHANT_SHOW" or event == "TRAINER_SHOW" then
    local kind, id = API.GuidEntity(UnitGUID and UnitGUID("npc"))
    talking = { kind = kind, id = id, name = UnitName and UnitName("npc") or nil, go = gotoHere(), at = GetTime() }
    if event == "TRAINER_SHOW" then atTrainer = true end
  elseif event == "TRAINER_CLOSED" then
    atTrainer = false
  elseif event == "QUEST_ACCEPTED" then
    local a, b = ...
    Au:QuestAccepted(b or a) -- (questId) on newer clients, (logIndex, questId) on Classic
  elseif event == "QUEST_TURNED_IN" then
    Au:QuestTurnedIn((...))
  elseif event == "QUEST_LOG_UPDATE" then
    if scanQueued or not C_Timer then return end
    scanQueued = true
    C_Timer.After(0.3, function() scanQueued = false; if Au.Session() then Au:ScanObjectives() end end)
  elseif event == "UI_INFO_MESSAGE" then
    local a, b = ...
    if (b or a) == ERR_NEWTAXIPATH then Au:NewFlightPath() end
  elseif event == "COMBAT_LOG_EVENT_UNFILTERED" then
    if not CombatLogGetCurrentEventInfo then return end
    local _, sub, _, sourceGUID, _, _, _, destGUID, destName = CombatLogGetCurrentEventInfo()
    if sub == "PARTY_KILL" and sourceGUID == UnitGUID("player") and API.GuidEntity(destGUID) == "U" then
      lastKill = { name = destName, at = GetTime() }
    end
  elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
    local unit, _, spellId = ...
    if unit == "player" and spellId == 8690 then Au:Hearth() end -- the hearthstone
  elseif event == "LEARNED_SPELL_IN_TAB" then
    if atTrainer then Au:Learned((...)) end
  elseif event == "CHAT_MSG_SYSTEM" then
    -- "<place> is now your home." — compare the bind location instead of the (localized) text
    local home = GetBindLocation and GetBindLocation()
    if home and home ~= Au.lastHome then Au.lastHome = home; Au:HomeSet(home) end
  end
end
frame:SetScript("OnEvent", function(_, ...) Au.OnEvent(...) end)

-- flights and purchases have no event that names them: watch the calls
if hooksecurefunc then
  if TakeTaxiNode then
    hooksecurefunc("TakeTaxiNode", function(i) if Au.Session() and TaxiNodeName then Au:TookFlight(TaxiNodeName(i)) end end)
  end
  if BuyMerchantItem then
    hooksecurefunc("BuyMerchantItem", function(i, n)
      if not Au.Session() then return end
      local id = GetMerchantItemID and GetMerchantItemID(i)
      if id then Au:Bought(id, n or 1) end
    end)
  end
end

-- ---- panel ------------------------------------------------------------------------------------------------------

local panel

local function button(parent, text, w, onClick)
  local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
  b:SetSize(w, 20)
  b:SetText(text)
  b:SetScript("OnClick", onClick)
  return b
end

function Au:ShowPanel()
  if not panel then
    panel = CreateFrame("Frame", "ScorpioPathfinderAuthorPanel", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    panel:SetSize(280, 132)
    SCORPIO.RestorePosition(panel, "authorPosition", { "TOP", "TOP", 0, -120 })
    panel:SetMovable(true)
    panel:EnableMouse(true)
    panel:RegisterForDrag("LeftButton")
    panel:SetScript("OnDragStart", panel.StartMoving)
    panel:SetScript("OnDragStop", function(self) SCORPIO.SavePosition(self, "authorPosition") end)
    panel:SetClampedToScreen(true)
    if panel.SetBackdrop then
      panel:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
      panel:SetBackdropColor(0.15, 0, 0, 0.85)
    end
    panel.title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    panel.title:SetPoint("TOPLEFT", 10, -8)
    panel.title:SetPoint("TOPRIGHT", -10, -8)
    panel.title:SetJustifyH("LEFT")
    panel.lines = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    panel.lines:SetPoint("TOPLEFT", panel.title, "BOTTOMLEFT", 0, -6)
    panel.lines:SetPoint("RIGHT", -10, 0)
    panel.lines:SetJustifyH("LEFT")
    panel.lines:SetJustifyV("TOP")
    panel.lines:SetHeight(56)
    panel.note = CreateFrame("EditBox", nil, panel, "InputBoxTemplate")
    panel.note:SetSize(180, 18)
    panel.note:SetPoint("BOTTOMLEFT", 14, 30)
    panel.note:SetAutoFocus(false)
    panel.note:SetScript("OnEnterPressed", function(self) Au:Note(self:GetText()); self:SetText(""); self:ClearFocus() end)
    panel.note:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    local addNote = button(panel, "Note", 60, function() Au:Note(panel.note:GetText()); panel.note:SetText("") end)
    addNote:SetPoint("LEFT", panel.note, "RIGHT", 6, 0)
    local stepBtn = button(panel, "New step", 80, function() Au:NewStep() end)
    stepBtn:SetPoint("BOTTOMLEFT", 8, 6)
    local undoBtn = button(panel, "Undo", 60, function() Au:Undo() end)
    undoBtn:SetPoint("LEFT", stepBtn, "RIGHT", 4, 0)
    local stopBtn = button(panel, "Stop", 60, function() Au:Stop() end)
    stopBtn:SetPoint("BOTTOMRIGHT", -8, 6)
  end
  panel:Show()
  self.UpdatePanel()
end

function Au.UpdatePanel()
  local s = Au.Session()
  if not panel or not s then return end
  panel.title:SetText(string.format("|cFFFF5555● Recording|r %s · step %d", s.title, #s.steps))
  local cur = s.steps[#s.steps]
  local lines = {}
  if cur then for i = math.max(1, #cur.lines - 3), #cur.lines do lines[#lines + 1] = cur.lines[i] end end
  if s.newStep then lines[#lines + 1] = "|cFF888888(next action starts a new step)|r" end
  panel.lines:SetText(#lines > 0 and table.concat(lines, "\n") or "|cFF888888Pick up a quest, talk to someone, or add a note.|r")
end

function Au:HidePanel()
  if panel then panel:Hide() end
end

-- ---- export window ----------------------------------------------------------------------------------------------

local exportFrame

function Au:ShowExport()
  local s = self:SCORPIO1()
  if not s then SCORPIO.Print("nothing recorded yet: /sp author start <title>"); return end
  if not exportFrame then
    exportFrame = CreateFrame("Frame", "ScorpioPathfinderAuthorExport", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    exportFrame:SetSize(420, 160)
    exportFrame:SetPoint("CENTER")
    exportFrame:SetFrameStrata("DIALOG")
    if exportFrame.SetBackdrop then
      exportFrame:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
      exportFrame:SetBackdropColor(0, 0, 0, 0.9)
    end
    local t = exportFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    t:SetPoint("TOPLEFT", 10, -8)
    t:SetText("Copy with Ctrl+C, then /sp import it elsewhere or paste it into the studio")
    exportFrame.edit = CreateFrame("EditBox", nil, exportFrame, "InputBoxTemplate")
    exportFrame.edit:SetPoint("TOPLEFT", 14, -34)
    exportFrame.edit:SetPoint("RIGHT", -14, 0)
    exportFrame.edit:SetHeight(20)
    exportFrame.edit:SetAutoFocus(true)
    exportFrame.edit:SetScript("OnEscapePressed", function() exportFrame:Hide() end)
    local close = button(exportFrame, "Close", 80, function() exportFrame:Hide() end)
    close:SetPoint("BOTTOMRIGHT", -10, 10)
    if UISpecialFrames then table.insert(UISpecialFrames, "ScorpioPathfinderAuthorExport") end
  end
  exportFrame.edit:SetText(s)
  exportFrame:Show()
  exportFrame.edit:SetFocus()
  exportFrame.edit:HighlightText()
end

--- `/sp author …`
function Au:Command(rest)
  local sub, arg = (rest or ""):match("^(%S*)%s*(.-)$")
  sub = sub:lower()
  if sub == "start" then self:Start(arg)
  elseif sub == "stop" then self:Stop()
  elseif sub == "step" then self:NewStep()
  elseif sub == "note" then self:Note(arg)
  elseif sub == "undo" then self:Undo()
  elseif sub == "export" then self:ShowExport()
  else
    SCORPIO.Print("author: start <title>, step, note <text>, undo, stop, export%s", self.Session() and (" (recording " .. self.Session().title .. ")") or "")
  end
end
