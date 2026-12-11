-- Game API differences between clients. Classic Era still has the old globals (GetItemCount, GetSpellInfo,
-- GetFactionInfo, …); newer clients, WoW Forever among them, moved them into C_* namespaces and some return
-- tables. Everything below picks whichever this client has, the way RestedXP does.
local LF = ScorpioPathfinder
LF.API = {}
local API = LF.API

--- Items of `id` in the bags (and bank when `includeBank`).
function API.GetItemCount(id, includeBank)
  local f = (C_Item and C_Item.GetItemCount) or GetItemCount
  return f and f(id, includeBank) or 0
end

--- A spell's name, or nil.
function API.GetSpellName(id)
  if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
  if C_Spell and C_Spell.GetSpellInfo then
    local info = C_Spell.GetSpellInfo(id)
    return info and info.name
  end
  return GetSpellInfo and (GetSpellInfo(id))
end

--- Does the player know this spell (or have it from a talent/racial)?
function API.IsSpellKnown(id)
  if IsPlayerSpell and IsPlayerSpell(id) then return true end
  local known = (C_SpellBook and C_SpellBook.IsSpellKnown) or IsSpellKnown
  return known and known(id) or false
end

--- Skill lines as { name, rank, header } in order (professions, weapon skills, …).
function API.SkillLines()
  local num = (C_SkillInfo and C_SkillInfo.GetNumSkillLines) or GetNumSkillLines
  local info = (C_SkillInfo and C_SkillInfo.GetSkillLineInfo) or GetSkillLineInfo
  local out = {}
  if not (num and info) then return out end
  for i = 1, num() or 0 do
    local name, header, _, rank = info(i)
    if type(name) == "table" then name, header, rank = name.name or name.skillLineName, name.isHeader, name.rank or name.skillLineRank end
    out[#out + 1] = { name = name, rank = rank, header = header }
  end
  return out
end

--- Factions as { name, id, standing } where standing is 1 (hated) … 8 (exalted).
function API.Factions()
  local out = {}
  if C_Reputation and C_Reputation.GetNumFactions and C_Reputation.GetFactionDataByIndex then
    for i = 1, C_Reputation.GetNumFactions() or 0 do
      local d = C_Reputation.GetFactionDataByIndex(i)
      if d then out[#out + 1] = { name = d.name, id = d.factionID, standing = d.reaction } end
    end
  elseif GetNumFactions and GetFactionInfo then
    for i = 1, GetNumFactions() or 0 do
      local name, _, standing, _, _, _, _, _, _, _, _, _, _, id = GetFactionInfo(i)
      out[#out + 1] = { name = name, id = id, standing = standing }
    end
  end
  return out
end

--- Is an aura with this spell's name on the player?
function API.HasAura(spellId)
  local name = API.GetSpellName(spellId)
  if not name then return false end
  if C_UnitAuras and C_UnitAuras.GetAuraDataBySpellName then return C_UnitAuras.GetAuraDataBySpellName("player", name) ~= nil end
  if AuraUtil and AuraUtil.FindAuraByName then return AuraUtil.FindAuraByName(name, "player") ~= nil end
  return false
end

-- Completed quest IDs are character-specific and kept only in memory.
local history, historyCount, historySource = {}, 0, "unavailable"
local function safeQuestCall(fn, ...)
  if type(fn) ~= "function" then return nil end
  local ok, result = pcall(fn, ...)
  if ok then return result end
end
function API.RefreshQuestHistory()
  local q = C_QuestLog or {}
  local ids = safeQuestCall(q.GetAllCompletedQuestIDs)
  local source = "full quest history"
  local fresh = {}
  if type(ids) == "table" then
    for key, id in pairs(ids) do
      if type(id) == "number" and id > 0 then fresh[id] = true
      elseif id == true and type(key) == "number" and key > 0 then fresh[key] = true end
    end
  elseif type(GetQuestsCompleted) == "function" then
    local legacy = {}
    local ok, result = pcall(GetQuestsCompleted, legacy)
    if ok then
      if type(result) == "table" then legacy = result end
      for id, done in pairs(legacy) do
        if type(id) == "number" and (done == true or done == 1) then fresh[id] = true end
      end
      source = "legacy quest history"
    else source = "individual quest checks" end
  else source = "individual quest checks" end
  -- An empty or failed response must not erase previously confirmed IDs in this session.
  for id in pairs(fresh) do history[id] = true end
  historyCount = 0
  for _ in pairs(history) do historyCount = historyCount + 1 end
  historySource = source
  return historyCount, historySource
end
function API.QuestHistoryStatus() return historyCount, historySource end
-- An active or ready quest is not yet handed in, even if history has a stale flag.
function API.QuestOnLog(id)
  local q = C_QuestLog or {}
  local on = safeQuestCall(q.IsOnQuest, id)
  if on == true or on == 1 then return true end
  local index = safeQuestCall(q.GetLogIndexForQuestID, id)
  if type(index) == "number" and index > 0 then return true end
  -- Fall back to the live quest log on clients with incomplete quest APIs.
  for _, entry in ipairs(API.QuestLog()) do
    if entry.id == id then return true end
  end
  return false
end
function API.QuestCompleted(id)
  if API.QuestOnLog(id) then return false end
  if history[id] then return true end
  local q = C_QuestLog or {}
  local v = safeQuestCall(q.IsQuestFlaggedCompleted or IsQuestFlaggedCompleted, id)
  return v == true or v == 1
end

-- Ready is different from rewarded. Support both modern and legacy quest logs.
function API.QuestReady(id)
  local q = C_QuestLog or {}
  local v = safeQuestCall(q.IsComplete, id)
  if v == true or v == 1 then return true end
  for _, entry in ipairs(API.QuestLog()) do
    if entry.id == id then return entry.ready == true or entry.ready == 1 end
  end
  return false
end

-- A bare complete action refers to the whole quest, not just objective 1.
function API.QuestObjectivesDone(id)
  local objectives = safeQuestCall(C_QuestLog and C_QuestLog.GetQuestObjectives, id)
  if type(objectives) ~= "table" or #objectives == 0 then return false end
  for _, o in ipairs(objectives) do
    local finished = o.finished == true or o.finished == 1
    local fulfilled, required = tonumber(o.numFulfilled), tonumber(o.numRequired)
    if not finished and not (fulfilled and required and required > 0 and fulfilled >= required) then return false end
  end
  return true
end

--- The quest log as { id, title, level } for every quest in it (headers skipped).
function API.QuestLog()
  local out = {}
  if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
    for i = 1, C_QuestLog.GetNumQuestLogEntries() or 0 do
      local info = C_QuestLog.GetInfo(i)
      if info and not info.isHeader and info.questID and info.questID > 0 then
        out[#out + 1] = { id = info.questID, title = info.title, level = info.level, ready = info.isComplete }
      end
    end
  elseif GetNumQuestLogEntries and GetQuestLogTitle then
    for i = 1, GetNumQuestLogEntries() or 0 do
      local title, level, _, isHeader, _, isComplete, _, id = GetQuestLogTitle(i)
      if not isHeader and id and id > 0 then out[#out + 1] = { id = id, title = title, level = level, ready = isComplete } end
    end
  end
  return out
end

--- The player's map and position on it in percent (nil inside instances and where the map has no coordinates).
function API.PlayerPosition()
  local map = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
  local pos = map and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(map, "player")
  if not pos then return nil end
  local x, y = pos:GetXY()
  if not x or (x == 0 and y == 0) then return nil end
  return map, math.floor(x * 1000 + 0.5) / 10, math.floor(y * 1000 + 0.5) / 10
end

--- Kind ("U" creature, "O" game object) and id of a unit from its GUID ("Creature-0-…-<id>-…").
function API.GuidEntity(guid)
  if type(guid) ~= "string" then return nil end
  local kind, _, _, _, _, id = strsplit("-", guid)
  id = tonumber(id)
  if not id then return nil end
  if kind == "Creature" or kind == "Vehicle" then return "U", id end
  if kind == "GameObject" then return "O", id end
  return nil
end

--- May addons listen to COMBAT_LOG_EVENT_UNFILTERED? Clients on the Midnight engine (retail 12.x, and WoW
--- Forever's 1.60) forbid it: registering it pops "blocked from an action only available to the Blizzard UI".
function API.CombatLogAllowed()
  local _, _, _, toc = GetBuildInfo()
  toc = tonumber(toc) or 0
  return toc < 16000 or (toc >= 20000 and toc < 120000)
end

--- The creature the player has targeted, if it is dead: kind, id, name. Stands in for the combat log's kills
--- where that is forbidden.
function API.DeadTarget()
  if not (UnitExists and UnitExists("target") and UnitIsDead and UnitIsDead("target")) then return nil end
  local kind, id = API.GuidEntity(UnitGUID("target"))
  if kind ~= "U" then return nil end
  return kind, id, UnitName("target")
end

--- An item's icon (file id or path), or nil while the client hasn't loaded it.
function API.GetItemIcon(id)
  if C_Item and C_Item.GetItemIconByID then return C_Item.GetItemIconByID(id) end
  return GetItemIcon and GetItemIcon(id) or nil
end

--- An item's cooldown as start, duration (0, 0 when ready).
function API.GetItemCooldown(id)
  local f = (C_Container and C_Container.GetItemCooldown) or GetItemCooldown
  if not f then return 0, 0 end
  local start, duration = f(id)
  return start or 0, duration or 0
end

--- Every item in the bags as { bag, slot, id, quality, count, noValue }.
function API.BagItems()
  local out = {}
  local numSlots = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
  local info = (C_Container and C_Container.GetContainerItemInfo) or GetContainerItemInfo
  if not (numSlots and info) then return out end
  for bag = 0, (NUM_BAG_SLOTS or 4) do
    for slot = 1, numSlots(bag) or 0 do
      local a, count, _, quality, _, _, _, _, noValue, id = info(bag, slot)
      if type(a) == "table" then
        out[#out + 1] = { bag = bag, slot = slot, id = a.itemID, quality = a.quality, count = a.stackCount, noValue = a.hasNoValue }
      elseif a then
        out[#out + 1] = { bag = bag, slot = slot, id = id, quality = quality, count = count, noValue = noValue }
      end
    end
  end
  return out
end

--- Use (at a vendor: sell) the item in a bag slot.
function API.UseContainerItem(bag, slot)
  local f = (C_Container and C_Container.UseContainerItem) or UseContainerItem
  if f then f(bag, slot) end
end

--- The open vendor's items as { index, id, name, stack } (stack: how many one purchase gives).
function API.MerchantItems()
  local out = {}
  for i = 1, (GetMerchantNumItems and GetMerchantNumItems()) or 0 do
    local name, stack, price
    if C_MerchantFrame and C_MerchantFrame.GetItemInfo then
      local t = C_MerchantFrame.GetItemInfo(i)
      name, stack, price = t and t.name, t and t.stackCount, t and t.price
    elseif GetMerchantItemInfo then
      local n, _, p, q = GetMerchantItemInfo(i)
      name, stack, price = n, q, p
    end
    -- price is in copper, per purchase (one stack of `stack` items)
    out[#out + 1] = { index = i, id = GetMerchantItemID and GetMerchantItemID(i) or nil, name = name, stack = stack or 1, price = price }
  end
  return out
end

--- Confirm "make this inn your home" (the CONFIRM_BINDER dialog).
function API.ConfirmBinder()
  if C_PlayerInteractionManager and C_PlayerInteractionManager.ConfirmationInteraction and Enum and Enum.PlayerInteractionType then
    C_PlayerInteractionManager.ConfirmationInteraction(Enum.PlayerInteractionType.Binder)
    -- as Blizzard's own CONFIRM_BINDER popup does after accepting
    if C_PlayerInteractionManager.ClearInteraction then C_PlayerInteractionManager.ClearInteraction(Enum.PlayerInteractionType.Binder) end
  elseif ConfirmBinder then
    ConfirmBinder()
  end
  if StaticPopup_Hide then StaticPopup_Hide("CONFIRM_BINDER") end
end
