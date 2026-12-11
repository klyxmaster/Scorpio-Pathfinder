-- Target button: one secure macro button that targets the current step's NPCs and mobs (`talk`, `kill`,
-- `target`, `scan`), like RestedXP's target frame. Secure frames cannot change in combat, so updates made
-- during combat wait for it to end. Bound to a key under Key Bindings > AddOns > ScorpioPathfinder.
local SCORPIO = ScorpioPathfinder
SCORPIO.Target = {}
local Target = SCORPIO.Target

BINDING_HEADER_SCORPIOPATHFINDER = "Scorpio Pathfinder"
_G["BINDING_NAME_CLICK ScorpioPathfinderTargetButton:LeftButton"] = "Target the step's NPC or mob"

local MAX_NAMES = 4 -- a macro is 255 characters; four names fit comfortably
local button
local pending = false

--- Unit names the step asks the player to find, in order, without duplicates.
function Target:Names(step, guide)
  local out, seen = {}, {}
  local function add(v)
    local name = type(v) == "number" and SCORPIO.Text.Name(guide, "npc", v) or v
    if type(name) ~= "string" then return end
    name = name:gsub("^%+", "") -- RXP's `.target +Name`
    -- names come from shared guides and end up in a macro: no line breaks, separators or slash commands
    name = name:gsub("[%c;]", ""):gsub("^[%s/]+", "")
    if name ~= "" and not seen[name] and #out < MAX_NAMES then seen[name] = true; out[#out + 1] = name end
  end
  for _, a in ipairs(step and step.actions or {}) do
    if (a.verb == "talk" or a.verb == "kill" or a.verb == "target" or a.verb == "scan") and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
      for _, v in ipairs(a.args or {}) do add(v) end
    end
  end
  return out
end

--- The macro for those names: the last one found wins, so list the most important first.
function Target.Macro(names)
  local lines = { "/cleartarget" }
  for i = #names, 1, -1 do lines[#lines + 1] = "/targetexact " .. names[i] end
  return table.concat(lines, "\n")
end

local function build()
  button = CreateFrame("Button", "ScorpioPathfinderTargetButton", UIParent, "SecureActionButtonTemplate")
  button:SetSize(36, 36)
  SCORPIO.RestorePosition(button, "targetPosition", { "CENTER", "CENTER", 0, 140 })
  button:RegisterForClicks("AnyUp", "AnyDown")
  button:SetAttribute("type", "macro")
  button:SetMovable(true)
  button:SetClampedToScreen(true)
  button:RegisterForDrag("LeftButton")
  -- Shift-drag moves it (a plain click targets); never in combat, where secure frames are locked
  button:SetScript("OnDragStart", function(self)
    if IsShiftKeyDown() and not SCORPIO.db.settings.locked and not InCombatLockdown() then
      self.moving = true
      self:StartMoving()
    end
  end)
  -- only a drag that actually moved it saves (a plain drag without Shift leaves it alone)
  button:SetScript("OnDragStop", function(self)
    if not self.moving then return end
    self.moving = false
    SCORPIO.SavePosition(self, "targetPosition")
  end)
  button.icon = button:CreateTexture(nil, "ARTWORK")
  button.icon:SetAllPoints()
  button.icon:SetTexture("Interface\\Icons\\Ability_Hunter_SniperShot")
  button:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  button.label = button:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
  button.label:SetPoint("TOP", button, "BOTTOM", 0, -2)
  button:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Target", 1, 1, 1)
    for _, n in ipairs(self.names or {}) do GameTooltip:AddLine(n) end
    GameTooltip:AddLine("Shift-drag to move", 0.6, 0.6, 0.6)
    GameTooltip:Show()
  end)
  button:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

--- Point the button at the current step's units (deferred while in combat).
function Target:Refresh()
  if InCombatLockdown and InCombatLockdown() then pending = true; return end
  pending = false
  local g = SCORPIO.Steps.guide
  local names = {}
  if g and SCORPIO.db.settings.targetButton then
    -- the current step's units first, then those of the steps carried alongside it
    local seen = {}
    for _, step in ipairs(SCORPIO.Steps:Working()) do
      for _, n in ipairs(self:Names(step, g)) do
        if not seen[n] and #names < MAX_NAMES then seen[n] = true; names[#names + 1] = n end
      end
    end
  end
  if #names == 0 then
    if button then button:Hide() end
    return
  end
  if not button then build() end
  button.names = names
  button:SetAttribute("macrotext", Target.Macro(names))
  button.label:SetText(names[1] .. (#names > 1 and string.format(" +%d", #names - 1) or ""))
  button:Show()
end

local events = CreateFrame("Frame")
events:RegisterEvent("PLAYER_REGEN_ENABLED")
events:SetScript("OnEvent", function() if pending then Target:Refresh() end end)
