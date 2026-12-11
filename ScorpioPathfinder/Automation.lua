-- Quest, gossip and flight-master automation for the current step, as RestedXP does it. Hold Shift to skip once.
--   quests: finished quests the active steps turn in are handed in and quests they accept are picked up, from
--           gossip and greeting windows too; rewards only when there is one choice or the guide names one (a `reward <quest> <item>` line,
--           `reward=n`) and "Pick the guide's quest rewards" is on
--   gossip                 pick the first option (when the NPC offers no quests)
--   gossip n / "text"      pick option n, or the option containing the text (when the NPC offers no quests)
--   gossip npc=N           pick the first option when talking to NPC N (when it offers no quests)
--   gossip a b c [npc=N]   a sequence: the 1st window gets a, the next b, … (wrapping); starts over when the
--                          gossip window closes. Like RestedXP's `.skipgossip N,a,b,c`, no quest check.
--   gossip i1 i2 id / gossip i option   pick the option with one of those gossipOptionIDs (and confirm it)
--   taxi Place        open the flight map at a flight master; done once a known flight path matches Place
--   fly Place         open the flight map and take the flight; done once the player is in the air
--   deathskip         done once the player is alive again after dying (resurrected at the Spirit Healer or the corpse)
local SCORPIO = ScorpioPathfinder
SCORPIO.Automation = { flown = {}, revived = {}, seq = {} } -- seq: position in each gossip sequence
local A = SCORPIO.Automation

local TAXI_ICON = 132057 -- the flight master's gossip icon

local GetOptions = C_GossipInfo and C_GossipInfo.GetOptions
local function numQuests()
  local avail = (C_GossipInfo and C_GossipInfo.GetNumAvailableQuests or GetNumGossipAvailableQuests or function() return 0 end)()
  local active = (C_GossipInfo and C_GossipInfo.GetNumActiveQuests or GetNumGossipActiveQuests or function() return 0 end)()
  return (avail or 0) + (active or 0)
end

local function options() return GetOptions and GetOptions() or {} end

local function selectIndex(i)
  local o = options()[i]
  if not o then return false end
  if o.gossipOptionID and C_GossipInfo.SelectOption then C_GossipInfo.SelectOption(o.gossipOptionID, "", true)
  elseif o.orderIndex and C_GossipInfo.SelectOptionByIndex then C_GossipInfo.SelectOptionByIndex(o.orderIndex, "", true)
  elseif SelectGossipOption then SelectGossipOption(i) end
  return true
end

local function selectId(id)
  for _, o in ipairs(options()) do
    if o.gossipOptionID == id then
      C_GossipInfo.SelectOption(id, "", true)
      return true
    end
  end
  return false
end

--- NPC id of the unit the player is talking to (or targeting).
function A.NpcId()
  local guid = UnitGUID and (UnitGUID("npc") or UnitGUID("target"))
  local id = guid and select(6, strsplit("-", guid))
  return tonumber(id)
end

-- applicable actions with this verb of the steps worked on (the current one, then the carried ones)
local function current(verb)
  local out = {}
  if not SCORPIO.Steps.guide then return out end
  for _, step in ipairs(SCORPIO.Steps:Working()) do
    for _, a in ipairs(step.actions or {}) do
      if a.verb == verb and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then out[#out + 1] = a end
    end
  end
  return out
end

--- Pick the gossip option the current step names. Returns true when it picked one.
function A:Gossip()
  for _, a in ipairs(current("gossip")) do
    local args, o = a.args or {}, a.opts or {}
    if o.id or o.option then
      for _, v in ipairs(args) do
        if tonumber(v) and selectId(tonumber(v)) then return true end
      end
    else
      local npc = tonumber(o.npc)
      -- older conversions wrote `gossip N` with N > 9 for "this NPC"
      if not npc and #args == 1 and type(args[1]) == "number" and args[1] > 9 then npc, args = args[1], {} end
      local sequence = #args > 1 or (npc ~= nil and #args > 0)
      if (not npc or A.NpcId() == npc) and (sequence or numQuests() == 0) then
        local pick = 1
        if #args == 1 then pick = args[1]
        elseif #args > 1 then
          self.seq[a] = (self.seq[a] or 0) % #args + 1
          pick = args[self.seq[a]]
        end
        if type(pick) == "number" then return selectIndex(pick) end
        for i, opt in ipairs(options()) do
          if opt.name and opt.name:lower():find(tostring(pick):lower(), 1, true) then return selectIndex(i) end
        end
      end
    end
  end
  -- a flight master's "Show me where I can fly" when the step gets a flight path or flies
  if #current("taxi") > 0 or #current("fly") > 0 then
    for i, o in ipairs(options()) do
      if o.icon == TAXI_ICON or o.type == "taxi" then return selectIndex(i) end
    end
  end
  return false
end

-- ---- quests: accept and turn in what the active steps name -----------------------

--- Quest ids the active steps accept or turn in (verb -> { [id] = action }).
function A.StepQuests(verb)
  local out = {}
  for _, step in ipairs(SCORPIO.Steps:Active()) do
    for _, a in ipairs(step.actions or {}) do
      if a.verb == verb and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
        for _, id in ipairs(a.args or {}) do
          if type(id) == "number" then out[id] = out[id] or a end
        end
      end
    end
  end
  return out
end

--- { [questId] = itemId }: the reward the active steps name for each quest they turn in (first step wins).
function A.StepRewards()
  local out = {}
  for _, step in ipairs(SCORPIO.Steps:Active()) do
    for _, a in ipairs(step.actions or {}) do
      if a.verb == "turnin" and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
        for _, id in ipairs(a.args or {}) do
          if type(id) == "number" and out[id] == nil then out[id] = SCORPIO.Steps:RewardFor(step, id) end
        end
      end
    end
  end
  return out
end

--- The id among `ids` whose name (from the guide) is `title`, for windows that only give titles.
local function idByTitle(ids, title)
  if not title then return nil end
  local names = SCORPIO.Steps.guide and SCORPIO.Steps.guide.names and SCORPIO.Steps.guide.names.quest or {}
  title = title:lower()
  for id in pairs(ids) do
    local n = names[id] or names[tostring(id)]
    if n and n:lower() == title then return id end
  end
  return nil
end

--- The quests an open NPC window offers, as { {id=, title=} }: gossip or quest greeting.
local function offeredQuests(event)
  local out = {}
  if event == "GOSSIP_SHOW" and C_GossipInfo and C_GossipInfo.GetAvailableQuests then
    for _, q in ipairs(C_GossipInfo.GetAvailableQuests() or {}) do out[#out + 1] = { id = q.questID, title = q.title } end
  elseif event == "QUEST_GREETING" and GetNumAvailableQuests then
    for i = 1, GetNumAvailableQuests() do
      local id = GetAvailableQuestInfo and select(5, GetAvailableQuestInfo(i))
      out[#out + 1] = { id = id, title = GetAvailableTitle(i) }
    end
  end
  return out
end

--- The quest giver is open and lists quests, but not the current step's pickup: the server does not offer it
--- (missing on this server, or not available to this character). Only trusted when the NPC offers another
--- quest this guide picks up, so it is the step's quest giver and not a passer-by. The pickup is skipped for
--- this character (Sync and the steps pass it by; `/sp syncmissed` goes back) and the guide moves on.
function A:CheckNotOffered(event)
  local Steps = SCORPIO.Steps
  local g, step = Steps.guide, Steps.guide and Steps:Current()
  if not step or not SCORPIO.db then return false end
  local offered = offeredQuests(event)
  if #offered == 0 then return false end
  local guideAccepts = {}
  for _, s in ipairs(g.steps) do
    for _, a in ipairs(s.actions or {}) do
      if a.verb == "accept" then for _, id in ipairs(a.args or {}) do if type(id) == "number" then guideAccepts[id] = true end end end
    end
  end
  local offeredIds, ours = {}, false
  for _, q in ipairs(offered) do
    local id = (q.id and q.id > 0) and q.id or idByTitle(guideAccepts, q.title)
    if id then offeredIds[id] = true; if guideAccepts[id] then ours = true end end
  end
  -- or the player stands at the step's own quest giver spot (its goto, within its radius or ~30 yards)
  if not ours then
    for _, a in ipairs(step.actions or {}) do
      if a.verb == "goto" and a.args and type(a.args[2]) == "number" then
        local d = Steps:GotoDistance(a)
        local r = math.max(tonumber(a.opts and a.opts.radius) or 0, 30)
        if d and d <= r then ours = true; break end
        if d == nil then
          local spot, map, x, y = Steps:SpotOf(step), SCORPIO.API.PlayerPosition()
          if spot and map == spot.map and x and math.abs(x - spot.x) <= 1.5 and math.abs(y - spot.y) <= 1.5 then ours = true; break end
        end
      end
    end
  end
  if not ours then return false end
  local missing = {}
  for _, a in ipairs(step.actions or {}) do
    if a.verb == "accept" and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
      for _, id in ipairs(a.args or {}) do
        if type(id) == "number" and not offeredIds[id] and Steps:QuestState(id) == "NOT_ACCEPTED" then missing[#missing + 1] = id end
      end
    end
  end
  if #missing == 0 then return false end
  SCORPIO.db.skippedQuests = SCORPIO.db.skippedQuests or {}
  local names = {}
  for _, id in ipairs(missing) do
    SCORPIO.db.skippedQuests[id] = true
    names[#names + 1] = SCORPIO.Text and SCORPIO.Text.Name(g, "quest", id) or tostring(id)
  end
  SCORPIO.Print("Not offered here: %s. Skipped; /sp syncmissed goes back to it.", table.concat(names, ", "))
  Steps.hold = nil
  Steps:Update()
  return true
end

--- Gossip window: hand in a finished quest the steps turn in, else open one they accept. True when it did.
function A:GossipQuests()
  local G, s = C_GossipInfo, SCORPIO.db.settings
  if not G then return false end
  if s.autoTurnIn and G.GetActiveQuests then
    local turnin = A.StepQuests("turnin")
    for _, q in ipairs(G.GetActiveQuests() or {}) do
      if q.isComplete and (turnin[q.questID] or idByTitle(turnin, q.title)) then
        G.SelectActiveQuest(q.questID)
        return true
      end
    end
  end
  if s.autoAccept and G.GetAvailableQuests then
    local accept = A.StepQuests("accept")
    for _, q in ipairs(G.GetAvailableQuests() or {}) do
      if accept[q.questID] or idByTitle(accept, q.title) then
        G.SelectAvailableQuest(q.questID)
        return true
      end
    end
  end
  return false
end

--- Quest greeting window (an NPC with only quests): the same, by quest id where the client has it, else by title.
function A:GreetingQuests()
  local s = SCORPIO.db.settings
  if s.autoTurnIn and GetNumActiveQuests then
    local turnin = A.StepQuests("turnin")
    for i = 1, GetNumActiveQuests() do
      local title, isComplete = GetActiveTitle(i)
      local id = GetActiveQuestID and GetActiveQuestID(i)
      if isComplete and ((id and turnin[id]) or idByTitle(turnin, title)) then
        SelectActiveQuest(i)
        return true
      end
    end
  end
  if s.autoAccept and GetNumAvailableQuests then
    local accept = A.StepQuests("accept")
    for i = 1, GetNumAvailableQuests() do
      local title = GetAvailableTitle(i)
      local id = GetAvailableQuestInfo and select(5, GetAvailableQuestInfo(i))
      if (id and accept[id]) or idByTitle(accept, title) then
        SelectAvailableQuest(i)
        return true
      end
    end
  end
  return false
end

--- The quest window itself: accept, complete, and pick the reward (the guide's `reward` line for the item, or
--- `reward=n`, else the only one).
function A:QuestFrame(event)
  local s = SCORPIO.db.settings
  local id = GetQuestID and GetQuestID()
  if not id or id == 0 then return end
  if event == "QUEST_DETAIL" then
    if s.autoAccept and A.StepQuests("accept")[id] then AcceptQuest() end
  elseif event == "QUEST_PROGRESS" then
    if s.autoTurnIn and A.StepQuests("turnin")[id] and IsQuestCompletable() then CompleteQuest() end
  elseif event == "QUEST_COMPLETE" then
    local a = s.autoTurnIn and A.StepQuests("turnin")[id]
    if not a then return end
    local choices = GetNumQuestChoices() or 0
    -- with no choice the client still wants an index: 1, as RestedXP passes
    if choices <= 1 then GetQuestReward(1)
    elseif s.autoReward then
      local item = A.StepRewards()[id]
      if item then
        -- the guide names an item, never a position: take the choice that offers it, else none
        for i = 1, choices do
          local link = GetQuestItemLink and GetQuestItemLink("choice", i)
          if tonumber(link and link:match("item:(%d+)")) == item then return GetQuestReward(i) end
        end
      else
        local reward = a.opts and tonumber(a.opts.reward)
        if reward and reward <= choices then GetQuestReward(reward) end
      end
    end
  end
end

-- ---- flight paths -------------------------------------------------------------

local function known()
  SCORPIO.db.taxiNodes = SCORPIO.db.taxiNodes or {}
  return SCORPIO.db.taxiNodes
end

local function matches(nodeName, place)
  return nodeName:lower():find(tostring(place):lower(), 1, true) ~= nil
end

--- Has this character learned a flight path whose name contains `place`?
function A:KnowsTaxi(place)
  if place == nil or place == "" then return nil end
  for name in pairs(known()) do
    if matches(name, place) then return true end
  end
  return false
end

--- The flight map is open: remember every node it shows as known, then fly if the step says so.
function A:TaxiMapOpened()
  local n = NumTaxiNodes and NumTaxiNodes() or 0
  for i = 1, n do
    local t = TaxiNodeGetType(i)
    if t == "CURRENT" or t == "REACHABLE" then known()[TaxiNodeName(i)] = true end
  end
  SCORPIO.Steps:Queue()
  self.pendingFlight = nil
  if UnitOnTaxi and UnitOnTaxi("player") then return end
  self.pendingFlight = current("fly")[1]
  if not SCORPIO.db.settings.autoTaxi or IsShiftKeyDown() then return end
  for _, a in ipairs(current("fly")) do
    local place = (a.args or {})[1]
    for i = 1, n do
      if place and TaxiNodeGetType(i) == "REACHABLE" and matches(TaxiNodeName(i), place) then
        self.pendingFlight = a
        TakeTaxiNode(i)
        return
      end
    end
  end
end

--- "New flight path discovered": the step's `taxi` places are learned.
function A:NewTaxiPath()
  for _, a in ipairs(current("taxi")) do
    local place = (a.args or {})[1]
    if place and place ~= "" then known()[tostring(place)] = true end
  end
end

--- Took off: the current step's `fly` actions are done.
function A:TookOff()
  for _, a in ipairs(current("fly")) do self.flown[a] = true end
end

--- Back to life after dying (a ghost no more, or the Spirit Healer's confirmation): the current step's
--- `deathskip` actions are done.
function A:Revived()
  for _, a in ipairs(current("deathskip")) do self.revived[a] = true end
end

local frame = CreateFrame("Frame")
for _, e in ipairs({ "GOSSIP_SHOW", "GOSSIP_CLOSED", "GOSSIP_CONFIRM", "TAXIMAP_OPENED", "UI_INFO_MESSAGE", "PLAYER_CONTROL_LOST",
                     "UNIT_SPELLCAST_SUCCEEDED", "PLAYER_UNGHOST", "CONFIRM_XP_LOSS", "QUEST_GREETING", "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "QUEST_ACCEPT_CONFIRM" }) do
  pcall(frame.RegisterEvent, frame, e)
end
local function onEvent(_, event, arg1, arg2, arg3)
  if not SCORPIO.db or not SCORPIO.Steps.guide then return end
  local s = SCORPIO.db.settings
  if event == "UNIT_SPELLCAST_SUCCEEDED" then
    if arg1 == "player" and tonumber(arg3) == 8690 then
        A.hearted = A.hearted or {}

        for _, a in ipairs(current("hearth")) do
            if not (a.opts and a.opts.set) then
                A.hearted[a] = true
            end
        end

        SCORPIO.Steps:Queue()
    end
elseif event == "GOSSIP_SHOW" then
    -- quests first (hand in, then pick up), then the step's gossip option
    if IsShiftKeyDown() then return end
    A:CheckNotOffered(event)
    if A:GossipQuests() then SCORPIO.Debug("handler: picked a quest"); return end
    if SCORPIO.Services and SCORPIO.Services:Binder() then SCORPIO.Debug("handler: picked the innkeeper"); return end
    SCORPIO.Debug("handler: no quest or innkeeper (autoHearth=%s, wanted=%s)", tostring(s.autoHearth), tostring(SCORPIO.Services and SCORPIO.Services:WantedHome() ~= nil))
    if s.autoGossip then SCORPIO.Debug("handler: gossip picked %s", tostring(A:Gossip())) end
  elseif event == "QUEST_GREETING" then
    if not IsShiftKeyDown() then A:CheckNotOffered(event); A:GreetingQuests() end
  elseif event == "QUEST_DETAIL" or event == "QUEST_PROGRESS" or event == "QUEST_COMPLETE" then
    if not IsShiftKeyDown() then A:QuestFrame(event) end
  elseif event == "QUEST_ACCEPT_CONFIRM" then
    -- an escort or shared quest someone started: (name, questTitle)
    if s.autoAccept and not IsShiftKeyDown() and idByTitle(A.StepQuests("accept"), arg2) and ConfirmAcceptQuest then ConfirmAcceptQuest() end
  elseif event == "GOSSIP_CLOSED" then
    A.seq = {}
  elseif event == "GOSSIP_CONFIRM" then
    -- confirm only options the step picks by id, and never one that costs money (gossipID, text, cost): a shared
    -- guide must not reset talents or pay for anything without the player's click
    if not s.autoGossip or IsShiftKeyDown() or (tonumber(arg3) or 0) > 0 then return end
    for _, a in ipairs(current("gossip")) do
      local o = a.opts or {}
      if o.id or o.option then
        for _, v in ipairs(a.args or {}) do
          if tonumber(v) == arg1 then C_GossipInfo.SelectOption(arg1, nil, true); return end
        end
      end
    end
  elseif event == "TAXIMAP_OPENED" then
    A:TaxiMapOpened()
    SCORPIO.Steps:Queue()
  elseif event == "UI_INFO_MESSAGE" then
    -- (messageType, message) on current clients, (message) on old ones
    local msg = arg2 or arg1
    if msg == ERR_NEWTAXIPATH then A:NewTaxiPath(); SCORPIO.Steps:Queue() end
  elseif event == "PLAYER_UNGHOST" or event == "CONFIRM_XP_LOSS" then
    A:Revived()
    SCORPIO.Steps:Queue()
  elseif event == "PLAYER_CONTROL_LOST" then
    local flight = A.pendingFlight
    C_Timer.After(1, function()
      if flight and A.pendingFlight == flight
        and UnitOnTaxi and UnitOnTaxi("player") then
        A.flown[flight] = true
        A.pendingFlight = nil
        SCORPIO.Steps:Queue()
      end
    end)
  end
end
-- with `/sp debug` on, an error in the handler is printed instead of hidden (scriptErrors is off by default)
frame:SetScript("OnEvent", function(...)
  if not (SCORPIO.db and SCORPIO.db.settings.debug) then return onEvent(...) end
  local ok, err = pcall(onEvent, ...)
  if not ok then SCORPIO.Debug("|cFFFF5555handler error|r: %s", tostring(err)) end
end)

-- ---- `/sp debug`: trace the gossip window ------------------------------------------------------------------------
-- What the NPC offers, what the step wants, every option picked or window closed (and from where), and what
-- followed. Registered apart from the handler above so it traces even with no guide loaded.
local function caller()
  local stack = debugstack and debugstack(3, 2, 0) or ""
  return (stack:gsub("Interface/AddOns/", ""):gsub("\n", " | "))
end

if hooksecurefunc and C_GossipInfo then
  for _, name in ipairs({ "SelectOption", "SelectOptionByIndex", "SelectActiveQuest", "SelectAvailableQuest", "CloseGossip" }) do
    if C_GossipInfo[name] then
      hooksecurefunc(C_GossipInfo, name, function(...)
        local ok, err = pcall(function(...) SCORPIO.Debug("C_GossipInfo.%s(%s) from %s", name, strjoin(", ", tostringall(...)), caller()) end, ...)
        if not ok then SCORPIO.Debug("C_GossipInfo.%s called (trace failed: %s)", name, tostring(err)) end
      end)
    end
  end
end

local trace = CreateFrame("Frame")
for _, e in ipairs({ "GOSSIP_SHOW", "GOSSIP_CLOSED", "GOSSIP_CONFIRM", "GOSSIP_CONFIRM_CANCEL", "TAXIMAP_OPENED", "TAXIMAP_CLOSED",
                     "CONFIRM_BINDER", "PLAYER_INTERACTION_MANAGER_FRAME_SHOW", "PLAYER_INTERACTION_MANAGER_FRAME_HIDE",
                     "ADDON_ACTION_BLOCKED", "ADDON_ACTION_FORBIDDEN" }) do
  pcall(trace.RegisterEvent, trace, e)
end
trace:SetScript("OnEvent", function(_, event, ...)
  if not (SCORPIO.db and SCORPIO.db.settings.debug) then return end
  SCORPIO.Debug("%s %s", event, strjoin(", ", tostringall(...)))
  if event ~= "GOSSIP_SHOW" then return end
  SCORPIO.Debug("  npc %s, quests %d, guide %s", tostring(A.NpcId()), numQuests(), tostring(SCORPIO.Steps.guide and SCORPIO.Steps.guide.id))
  for i, o in ipairs(options()) do
    SCORPIO.Debug("  option %d: id=%s order=%s icon=%s status=%s flags=%s %q", i, tostring(o.gossipOptionID), tostring(o.orderIndex),
      tostring(o.icon), tostring(o.status), tostring(o.flags), tostring(o.name))
  end
  local step = SCORPIO.Steps.guide and SCORPIO.Steps:Current()
  for _, a in ipairs(step and step.actions or {}) do
    SCORPIO.Debug("  step: %s %s", tostring(a.verb), strjoin(" ", tostringall(unpack(a.args or {}))))
  end
end)
