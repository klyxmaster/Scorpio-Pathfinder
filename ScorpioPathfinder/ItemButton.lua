-- Quest item button: a secure button that uses the current step's `use` item (quest items you click on a mob
-- or object), like RestedXP's active item frame. It shows the first `use` item that is in the bags, with its
-- icon, count and cooldown. Secure frames cannot change in combat, so updates then wait for it to end.
-- Bound to a key under Key Bindings > AddOns > ScorpioPathfinder; Shift-drag moves it.
local SCORPIO = ScorpioPathfinder
SCORPIO.ItemButton = {}
local IB = SCORPIO.ItemButton
local API = SCORPIO.API

_G["BINDING_NAME_CLICK ScorpioPathfinderItemButton:LeftButton"] = "Use the step's quest item"

local button
local pending = false

--- The item to offer for a step: the first applicable `use` action whose item is in the bags.
function IB:ItemFor(step)
  for _, a in ipairs(step and step.actions or {}) do
    if a.verb == "use" and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
      for _, id in ipairs(a.args or {}) do
        if type(id) == "number" and API.GetItemCount(id) > 0 then return id end
      end
    end
  end
  return nil
end

local function build()
  button = CreateFrame("Button", "ScorpioPathfinderItemButton", UIParent, "SecureActionButtonTemplate")
  button:SetSize(36, 36)
  SCORPIO.RestorePosition(button, "itemPosition", { "CENTER", "CENTER", 44, 140 })
  button:RegisterForClicks("AnyUp", "AnyDown")
  button:SetAttribute("type", "item")
  button:SetMovable(true)
  button:SetClampedToScreen(true)
  button:RegisterForDrag("LeftButton")
  button:SetScript("OnDragStart", function(self)
    if IsShiftKeyDown() and not SCORPIO.db.settings.locked and not InCombatLockdown() then
      self.moving = true
      self:StartMoving()
    end
  end)
  button:SetScript("OnDragStop", function(self)
    if not self.moving then return end
    self.moving = false
    SCORPIO.SavePosition(self, "itemPosition")
  end)
  button.icon = button:CreateTexture(nil, "ARTWORK")
  button.icon:SetAllPoints()
  button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  button.count = button:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
  button.count:SetPoint("BOTTOMRIGHT", -2, 2)
  button.cooldown = CreateFrame("Cooldown", nil, button, "CooldownFrameTemplate")
  button.cooldown:SetAllPoints()
  button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if self.itemId and GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemId) else GameTooltip:SetText("Quest item", 1, 1, 1) end
    GameTooltip:AddLine("Shift-drag to move", 0.6, 0.6, 0.6)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

--- Icon, count and cooldown; safe in combat (no secure changes).
function IB:UpdateLook()
  if not button or not button.itemId then return end
  local id = button.itemId
  button.icon:SetTexture(API.GetItemIcon(id) or "Interface\\Icons\\INV_Misc_QuestionMark")
  local n = API.GetItemCount(id)
  button.count:SetText(n > 1 and n or "")
  local start, duration = API.GetItemCooldown(id)
  if button.cooldown.SetCooldown then button.cooldown:SetCooldown(start, duration) end
end

--- Point the button at the current step's item (deferred while in combat).
function IB:Refresh()
  if InCombatLockdown and InCombatLockdown() then
    pending = true
    self:UpdateLook()
    return
  end
  pending = false
  local id
  if SCORPIO.Steps.guide and SCORPIO.db.settings.itemButton then
    -- the current step's item, or else one a carried step uses
    for _, step in ipairs(SCORPIO.Steps:Working()) do
      id = self:ItemFor(step)
      if id then break end
    end
  end
  if not id then
    if button then button:Hide(); button.itemId = nil end
    return
  end
  if not button then build() end
  if button.itemId ~= id then
    button.itemId = id
    button:SetAttribute("item", "item:" .. id)
  end
  self:UpdateLook()
  button:Show()
end

local events = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_REGEN_ENABLED", "BAG_UPDATE_COOLDOWN", "BAG_UPDATE_DELAYED" }) do pcall(events.RegisterEvent, events, e) end
events:SetScript("OnEvent", function(_, event)
  if event == "PLAYER_REGEN_ENABLED" then
    if pending then IB:Refresh() end
  elseif event == "BAG_UPDATE_DELAYED" then
    -- an item may have arrived or run out
    if SCORPIO.db and SCORPIO.Steps.guide then IB:Refresh() end
  else
    IB:UpdateLook()
  end
end)
