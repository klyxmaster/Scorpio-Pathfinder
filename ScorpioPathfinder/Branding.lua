-- Scorpio Pathfinder branding extension for ScorpioPathfinder.
-- Keeps the original engine and saved variables intact.
local SCORPIO = ScorpioPathfinder
if not SCORPIO then return end


local loader = CreateFrame("Frame")
loader:RegisterEvent("PLAYER_ENTERING_WORLD")
loader:SetScript("OnEvent", function(self)
    if not Minimap or not SCORPIO.db then return end

    local button = CreateFrame("Button", "ScorpioPathfinderMinimapButton", Minimap)
    button:SetWidth(44)
    button:SetHeight(44)
    button:SetPoint("CENTER", Minimap, "CENTER", 78, -55)
    button:SetFrameStrata("MEDIUM")
    button:RegisterForClicks("LeftButtonUp", "RightButtonUp")

    local icon = button:CreateTexture(nil, "ARTWORK")
    icon:SetWidth(28)
    icon:SetHeight(28)
    icon:SetPoint("CENTER", button, "CENTER", 0, 0)
    icon:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\scorpio64")

    local border = button:CreateTexture(nil, "BACKGROUND")
    border:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\carbon_crest")
    border:SetWidth(40)
    border:SetHeight(40)
    border:SetPoint("CENTER",button,"CENTER",0,0)
    button:SetMovable(true)
    button:EnableMouse(true)
    button:SetClampedToScreen(true)
    button:RegisterForDrag("LeftButton")
    if SCORPIO.db.settings.scorpioIconPosition then
        SCORPIO.RestorePosition(button, "scorpioIconPosition")
    end
    button:SetScript("OnDragStart", function() button:StartMoving() end)
    button:SetScript("OnDragStop", function() SCORPIO.SavePosition(button, "scorpioIconPosition") end)
    button:SetScript("OnClick", function(_, mouseButton)
        if mouseButton == "RightButton" then
            SCORPIO.Settings:Toggle()
        else
            SCORPIO.UI:Toggle()
        end
    end)

    button:SetScript("OnEnter", function(b)
        GameTooltip:SetOwner(b, "ANCHOR_LEFT")
        GameTooltip:SetText("Scorpio Pathfinder", 0.71, 0.91, 0.24)
        GameTooltip:AddLine("Find your path. Play at your own pace.", 1, 1, 1)
        GameTooltip:AddLine("Left-click: Show / hide guide", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Right-click: Settings", 0.8, 0.8, 0.8)
        GameTooltip:AddLine("Drag: Move icon", 0.71, 0.91, 0.24)
        GameTooltip:Show()
    end)
    button:SetScript("OnLeave", function()
        GameTooltip:Hide()
    end)

    self:UnregisterEvent("PLAYER_ENTERING_WORLD")
end)
