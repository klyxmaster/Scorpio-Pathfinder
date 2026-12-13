-- Settings panel: character overrides that feed conditions, dungeon choices, automation and display.
-- Opened with /sp settings, the gear on the step window, or the game's AddOns options.
local SCORPIO = ScorpioPathfinder
SCORPIO.Settings = {}
local Settings = SCORPIO.Settings
local Theme = SCORPIO.Themes

-- names for RestedXP's dungeon keys; anything else shows its key
local DUNGEON_NAMES = {
  RFC = "Ragefire Chasm", WC = "Wailing Caverns", DM = "The Deadmines", SFK = "Shadowfang Keep",
  BFD = "Blackfathom Deeps", STOCKADES = "The Stockade", GNOMER = "Gnomeregan", RFK = "Razorfen Kraul",
  SM = "Scarlet Monastery", RFD = "Razorfen Downs", ULDA = "Uldaman", ZF = "Zul'Farrak", MARA = "Maraudon",
  ST = "Sunken Temple", BRD = "Blackrock Depths", LBRS = "Lower Blackrock Spire", UBRS = "Upper Blackrock Spire",
  DIREMAUL = "Dire Maul", SCHOLO = "Scholomance", STRAT = "Stratholme",
  -- WoW Forever's own
  HOT = "The Hall of Thanes", ROL = "Ruins of Lordaeron",
}

-- choice lists for the stepper rows: { value, label }; nil means "Auto" (detected from the game)
local CHOICES = {
  season = { { nil, "Auto" }, { 0, "Era" }, { 1, "Season of Mastery" }, { 2, "Season of Discovery" } },
  hardcore = { { nil, "Auto" }, { true, "On" }, { false, "Off" } },
  xprate = { { nil, "Auto" }, { 1, "1x" }, { 1.5, "1.5x" }, { 2, "2x" }, { 2.5, "2.5x" }, { 3, "3x" } },
  phase = { { 99, "All" }, { 1, "1" }, { 2, "2" }, { 3, "3" }, { 4, "4" }, { 5, "5" }, { 6, "6" } },
}
Settings.CHOICES = CHOICES

--- Dungeon keys referenced by `dungeon` conditions in the installed guides, sorted by display name.
function Settings:Dungeons()
  local seen, out = {}, {}
  local function add(v)
    if type(v) ~= "string" then return end
    local key = v:upper()
    if not seen[key] then seen[key] = true; out[#out + 1] = key end
  end
  local function walk(e)
    if type(e) ~= "table" then return end
    if e[1] == "cmp" and e[2] == "dungeon" then add(e[4])
    elseif (e[1] == "in" or e[1] == "notin") and e[2] == "dungeon" then for _, v in ipairs(e[3]) do add(v) end
    else for i = 2, #e do walk(e[i]) end end
  end
  for _, id in ipairs(SCORPIO.guideOrder) do
    local g = SCORPIO.guides[id]
    walk(g.when)
    for _, s in ipairs(g.steps or {}) do
      walk(s.when)
      for _, a in ipairs(s.actions or {}) do walk(a.when) end
      for _, t in ipairs(s.texts or {}) do walk(t.when) end
      for _, f in pairs(s.flags or {}) do walk(f) end
    end
  end
  table.sort(out, function(a, b) return (DUNGEON_NAMES[a] or a) < (DUNGEON_NAMES[b] or b) end)
  return out
end

function Settings:DungeonName(key) return DUNGEON_NAMES[key] or key end

--- Change a setting and refresh whatever depends on it.
function Settings:Set(key, value)
  local st = SCORPIO.db.settings
  st[key] = value
  if key == "scale" then
    if ScorpioPathfinderFrame then ScorpioPathfinderFrame:SetScale(value) end
  elseif key == "showArrow" or key == "tomtom" then
    if SCORPIO.Map then SCORPIO.Map:Refresh() end
  elseif key == "targetButton" then
    if SCORPIO.Target then SCORPIO.Target:Refresh() end
  elseif key == "showPace" then
    if SCORPIO.UI and SCORPIO.UI.UpdatePace then SCORPIO.UI:UpdatePace() end
  elseif key == "itemButton" then
    if SCORPIO.ItemButton then SCORPIO.ItemButton:Refresh() end
  elseif key == "season" or key == "hardcore" or key == "xprate" or key == "phase" or key == "ssf" then
    -- these change which guides and steps apply
    SCORPIO.Player:Refresh(true)
    SCORPIO.Steps:Update()
  end
  if self.panel and self.panel:IsShown() then self:Fill() end
end

function Settings:SetDungeon(key, on)
  local st = SCORPIO.db.settings
  st.dungeons = st.dungeons or {}
  st.dungeons[key] = on or nil
  SCORPIO.Steps:Update()
end

local function labelFor(key)
  local v = SCORPIO.db.settings[key]
  for _, c in ipairs(CHOICES[key]) do if c[1] == v then return c[2] end end
  return tostring(v)
end

--- Step a choice setting forwards (dir = 1) or backwards (dir = -1), wrapping around.
function Settings:Cycle(key, dir)
  local list, v = CHOICES[key], SCORPIO.db.settings[key]
  local i = 1
  for n, c in ipairs(list) do if c[1] == v then i = n; break end end
  i = (i - 1 + dir) % #list + 1
  self:Set(key, list[i][1])
end

-- ---- panel ------------------------------------------------------------------

local WIDTH = 450
local panel

local function paintButton(b,selected,hover)
  b.selected=selected
  Theme.Texture(b.bg,(selected or hover) and "highlight" or "button")
end
local function flatButton(parent,label)
  local b=Theme.FlatButton(parent,label,"GameFontHighlight")
  b:SetScript("OnEnter",function(self) paintButton(self,self.selected,true) end)
  b:SetScript("OnLeave",function(self) paintButton(self,self.selected,false) end)
  return b
end

local function header(parent, text, y)
  local strip = CreateFrame("Frame", nil, parent)
  strip:SetPoint("TOPLEFT", parent, "TOPLEFT", 16, y)
  strip:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -16, y)
  strip:SetHeight(25)
  strip.bg = strip:CreateTexture(nil,"BACKGROUND"); strip.bg:SetAllPoints()
  Theme.Texture(strip.bg,"header")
  local fs = strip:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  fs:SetPoint("LEFT", 12, 0)
  fs:SetText(text)
  Theme.Bind(fs,"SetTextColor","title")
  return y - 34
end

-- "Label        < value >" with a hint shown on hover
local function stepper(parent, key, label, hint, y)
  local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  fs:SetPoint("TOPLEFT", 20, y - 3)
  fs:SetText(label)
  Theme.Bind(fs,"SetTextColor","text")
  local nextBtn = flatButton(parent, ">")
  nextBtn:SetSize(26, 22)
  nextBtn:SetPoint("TOPRIGHT", -20, y)
  local value = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  Theme.Bind(value,"SetTextColor","text")
  value:SetSize(160, 22)
  value:SetPoint("RIGHT", nextBtn, "LEFT", -2, 0)
  local prevBtn = flatButton(parent, "<")
  prevBtn:SetSize(26, 22)
  prevBtn:SetPoint("RIGHT", value, "LEFT", -2, 0)
  prevBtn:SetScript("OnClick", function() Settings:Cycle(key, -1) end)
  nextBtn:SetScript("OnClick", function() Settings:Cycle(key, 1) end)
  for _, b in ipairs({ prevBtn, nextBtn }) do
    b:SetScript("OnEnter", function(self)
      paintButton(self,self.selected,true)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetText(label, 1, 1, 1)
      GameTooltip:AddLine(hint, nil, nil, nil, true)
      GameTooltip:Show()
    end)
    b:SetScript("OnLeave", function(self) paintButton(self,self.selected,false); GameTooltip:Hide() end)
  end
  panel.fills[#panel.fills + 1] = function() value:SetText(labelFor(key)) end
  return y - 28
end

local function checkbox(parent, label, x, y, get, set, hint)
  local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
  cb:SetSize(22, 22)
  local bg=cb:CreateTexture(nil,"BACKGROUND"); bg:SetAllPoints(); Theme.Texture(bg,"button")
  cb:SetNormalTexture(""); cb:SetPushedTexture(""); cb:SetHighlightTexture("")
  Theme.Border(cb)
  cb:SetPoint("TOPLEFT", x, y + 2)
  local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  fs:SetPoint("LEFT", cb, "RIGHT", 2, 0)
  fs:SetText(label)
  Theme.Bind(fs,"SetTextColor","text")
  cb:SetScript("OnClick", function(self) set(self:GetChecked() and true or false) end)
  if hint then
    cb:SetScript("OnEnter", function(self)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetText(label, 1, 1, 1)
      GameTooltip:AddLine(hint, nil, nil, nil, true)
      GameTooltip:Show()
    end)
    cb:SetScript("OnLeave", function() GameTooltip:Hide() end)
  end
  panel.fills[#panel.fills + 1] = function() cb:SetChecked(get() and true or false) end
  return cb
end

local function setting(key) return function() return SCORPIO.db.settings[key] end, function(v) Settings:Set(key, v) end end

local function build()
  panel = CreateFrame("Frame", "ScorpioPathfinderSettings", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
  panel.fills = {}
  panel:SetFrameStrata("DIALOG")
  panel:SetPoint("CENTER")
  panel:SetMovable(true)
  panel:EnableMouse(true)
  panel:SetClampedToScreen(true)
  panel:RegisterForDrag("LeftButton")
  panel:SetScript("OnDragStart", panel.StartMoving)
  panel:SetScript("OnDragStop", panel.StopMovingOrSizing)
  Theme.Panel(panel,false)
  -- Escape closes it like other dialogs
  if UISpecialFrames then table.insert(UISpecialFrames, "ScorpioPathfinderSettings") end

  local logo = panel:CreateTexture(nil,"OVERLAY")
  logo:SetSize(38,38)
  logo:SetPoint("TOPLEFT",15,-12)
  logo:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\scorpio64")
  local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  title:SetPoint("TOPLEFT", 65, -18)
  title:SetText("Scorpio Pathfinder")
  Theme.Bind(title,"SetTextColor","progress")
  local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  subtitle:SetPoint("TOPLEFT", 65, -41)
  subtitle:SetText("Find your path. Play at your own pace.")
  Theme.Bind(subtitle,"SetTextColor","text")
  local close = flatButton(panel, "X")
  close:SetSize(26, 24)
  close:SetPoint("TOPRIGHT", -15, -15)
  close:SetScript("OnClick", function() panel:Hide() end)

  local pages, tabs, heights = {}, {}, {}
  local function selectPage(index)
    for i, page in ipairs(pages) do
      if i == index then page:Show() else page:Hide() end
      paintButton(tabs[i],i == index,false)
    end
    panel:SetSize(WIDTH, heights[index])
  end
  for i, name in ipairs({"Character", "Automation", "Display", "Data", "Appearance"}) do
    local index = i
    local page = CreateFrame("Frame", nil, panel)
    page:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, -110)
    page:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", 0, 32)
    pages[i] = page
    local tab = flatButton(panel, name)
    tab:SetSize(81, 26)
    tab:SetPoint("TOPLEFT", 16 + (i - 1) * 84, -76)
    tab:SetScript("OnClick", function() selectPage(index) end)
    tabs[i] = tab
  end
  local footer = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  footer:SetPoint("BOTTOMLEFT", 45, 17)
  footer:SetText("Changes are saved automatically.")
  Theme.Bind(footer,"SetTextColor","dim")
  local credit = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  credit:SetPoint("BOTTOMRIGHT", -45, 17)
  credit:SetText("Scorpio Pathfinder")
  Theme.Bind(credit,"SetTextColor","dim")
  local y = -4
  do
  local page = pages[1]
  y = -4
  y = header(page, "Character & progression", y)
  y = stepper(page, "season", "Season", "Which season's steps to show. Auto asks the game.", y)
  y = stepper(page, "hardcore", "Hardcore", "Hardcore-only and softcore-only steps. Auto asks the game.", y)
  y = stepper(page, "xprate", "XP rate", "Steps that depend on the experience rate. Auto: 1x on Era, 1.5x on SoM, 2.5x below 40 on SoD, else 1.5x.", y)
  y = stepper(page, "phase", "Content phase", "Hide steps for content from later phases.", y)
  local getSsf, setSsf = setting("ssf")
  checkbox(page, "Self-found", 16, y, getSsf, setSsf, "For guides with steps that differ for self-found characters (the ssf condition).")
  y = y - 28

  heights[1] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[2]
  y = -4
  y = header(page, "Quest & dialogue automation", y)
  local getN, setN = setting("autoNextGuide")
  checkbox(page, "Move on to the next guide", 16, y, getN, setN, "Loads the next guide when you finish one, or when your quest history shows you are already past it. Off: you pick the next guide yourself. A guide you pick from the list stays loaded either way.")
  y = y - 27
  local getA, setA = setting("autoAccept")
  checkbox(page, "Accept the step's quests", 16, y, getA, setA, "Hold Shift while talking to the NPC to skip it once.")
  y = y - 27
  local getT, setT = setting("autoTurnIn")
  checkbox(page, "Turn in the step's quests", 16, y, getT, setT, "Rewards are picked as the setting below says. Hold Shift to skip once.")
  y = y - 27
  local getR, setR = setting("autoReward")
  checkbox(page, "Pick the guide's quest rewards", 16, y, getR, setR, "When the guide names a reward for your class or race. Off: you always choose. A single reward is always taken.")
  y = y - 27
  local getG, setG = setting("autoGossip")
  checkbox(page, "Pick the step's gossip options", 16, y, getG, setG, "Chooses the dialog option a step names (gossip lines). Hold Shift to skip once.")
  y = y - 27
  y = y - 7
  y = header(page, "Vendors & travel", y)
  local getSell, setSell = setting("autoSell")
  checkbox(page, "Sell junk at vendors", 16, y, getSell, setSell, "Sells gray items when a vendor opens. Hold Shift to skip once.")
  y = y - 27
  local getRep, setRep = setting("autoRepair")
  checkbox(page, "Repair at vendors", 16, y, getRep, setRep, "Repairs everything when the vendor can and you can afford it.")
  y = y - 27
  local getBuy, setBuy = setting("autoBuy")
  checkbox(page, "Buy the step's items", 16, y, getBuy, setBuy, "Buys what the step's buy lines name, up to the count, from the vendor that sells it.")
  y = y - 27
  local getTr, setTr = setting("autoTrain")
  checkbox(page, "Learn the step's spells at trainers", 16, y, getTr, setTr, "Learns the spells the step's train lines name when a trainer opens.")
  y = y - 27
  local getHs, setHs = setting("autoHearth")
  checkbox(page, "Set the step's hearthstone at innkeepers", 16, y, getHs, setHs, "Makes the inn your home when the step says so (hearth set=…).")
  y = y - 27
  local getF, setF = setting("autoTaxi")
  checkbox(page, "Use flight masters", 16, y, getF, setF, "Opens the flight map on steps that get a flight path or fly, and takes the flight a step names. Hold Shift to skip once.")
  y = y - 28

  heights[2] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[3]
  y = -4
  y = header(page, "Navigation & display", y)
  local getArrow, setArrow = setting("showArrow")
  checkbox(page, "Show the waypoint arrow", 16, y, getArrow, setArrow)
  y = y - 27
  local getRoute, setRoute = setting("routeArrow")
  checkbox(page, "Route the arrow around terrain", 16, y, getRoute, setRoute, "The arrow follows a walkable way over hills and around cliffs (tinted blue) instead of the straight line, using the addon's own height data. In cities, buildings and caves it follows trails you have walked (below); with none yet it points straight. /sp route shows the last route.")
  y = y - 27
  local getDots, setDots = setting("routeDots")
  checkbox(page, "Show the route on the minimap and map", 16, y, getDots, setDots, "Blue dots along the terrain route the arrow is following.")
  y = y - 27
  local getLearn, setLearn = setting("routeLearn")
  checkbox(page, "Learn city and cave trails as you walk", 16, y, getLearn, setLearn, "The height data has no walls, so in cities, buildings and caves the arrow only follows ground you have walked before. Turn off to stop recording (/sp route forget clears this continent's trails).")
  y = y - 27
  local getTT, setTT = setting("tomtom")
  checkbox(page, "Set TomTom waypoints", 16, y, getTT, setTT, "With TomTom installed, its arrow points where Pathfinder's does: one waypoint at the step's next place, moved on with the guide. Turn off the waypoint arrow above to use TomTom's alone.")
  y = y - 27
  local getTB, setTB = setting("targetButton")
  checkbox(page, "Show the target button", 16, y, getTB, setTB, "A button (and key binding) that targets the step's NPC or mob. Shift-drag to move it.")
  y = y - 27
  local getIB, setIB = setting("itemButton")
  checkbox(page, "Show the quest item button", 16, y, getIB, setIB, "A button (and key binding) that uses the step's quest item when it's in your bags. Shift-drag to move it.")
  y = y - 27
  local getPace, setPace = setting("showPace")
  checkbox(page, "Show leveling pace", 16, y, getPace, setPace, "XP per hour, time to the next level, and how far ahead of or behind the guide's level range you are.")
  y = y - 27
  local getLock, setLock = setting("locked")
  checkbox(page, "Lock the window and arrow", 16, y, getLock, setLock)
  y = y - 26
  local scaleLabel = page:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  scaleLabel:SetPoint("TOPLEFT", 20, y - 3)
  scaleLabel:SetText("Window scale")
  Theme.Bind(scaleLabel,"SetTextColor","text")
  local plus = flatButton(page, "+")
  plus:SetSize(22, 18)
  plus:SetPoint("TOPRIGHT", -20, y)
  local scaleValue = page:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  Theme.Bind(scaleValue,"SetTextColor","text")
  scaleValue:SetSize(50, 18)
  scaleValue:SetPoint("RIGHT", plus, "LEFT", -2, 0)
  local minus = flatButton(page, "-")
  minus:SetSize(22, 18)
  minus:SetPoint("RIGHT", scaleValue, "LEFT", -2, 0)
  minus:SetScript("OnClick", function() Settings:Nudge(-0.1) end)
  plus:SetScript("OnClick", function() Settings:Nudge(0.1) end)
  panel.fills[#panel.fills + 1] = function() scaleValue:SetText(string.format("%d%%", math.floor((SCORPIO.db.settings.scale or 1) * 100 + 0.5))) end
  y = y - 30

  heights[3] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[4]
  y = -4
  y = header(page, "Local quest data & run reports", y)
  local getRec, setRec = setting("record")
  checkbox(page, "Record quest data", 16, y, getRec, setRec, "Notes each quest's real giver, turn-in NPC, level and objectives as you play (/sp record). Stored in saved variables.")
  y = y - 28
  local getRuns, setRuns = setting("runs")
  checkbox(page, "Keep run reports", 16, y, getRuns, setRuns, "Notes the time per step, deaths and your level as you play a guide, and your /sp report notes (/sp runs). Nothing is sent automatically.")
  y = y - 28

  y = y - 6
  y = header(page, "Dungeons", y)
  local dungeons = Settings:Dungeons()
  if #dungeons == 0 then
    local fs = page:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("TOPLEFT", 20, y)
    fs:SetText("The installed guides have no dungeon steps.")
    y = y - 18
  else
    -- two columns of checkboxes; guides show a dungeon's steps only when it is ticked
    for i, key in ipairs(dungeons) do
      local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
      checkbox(page, Settings:DungeonName(key), 16 + col * 210, y - row * 27,
        function() return SCORPIO.Player:DungeonEnabled(key) end,
        function(v) Settings:SetDungeon(key, v) end)
    end
    y = y - math.ceil(#dungeons / 2) * 27 - 6
  end

  heights[4] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[5]
  y = -4
  y = header(page,"Guide appearance",y)
  local label=page:CreateFontString(nil,"OVERLAY","GameFontHighlight")
  label:SetPoint("TOPLEFT",20,y-3); label:SetText("Guide background opacity")
  Theme.Bind(label,"SetTextColor","text")
  local value=page:CreateFontString(nil,"OVERLAY","GameFontHighlight")
  value:SetPoint("TOPRIGHT",-20,y-3); Theme.Bind(value,"SetTextColor","text")
  local slider=CreateFrame("Slider",nil,page)
  slider:SetOrientation("HORIZONTAL"); slider:SetSize(400,16)
  slider:SetPoint("TOPLEFT",20,y-30)
  slider:SetMinMaxValues(20,100); slider:SetValueStep(5)
  if slider.SetObeyStepOnDrag then slider:SetObeyStepOnDrag(true) end
  local track=slider:CreateTexture(nil,"BACKGROUND"); track:SetPoint("LEFT"); track:SetPoint("RIGHT"); track:SetHeight(4); Theme.Texture(track,"button")
  local thumb=slider:CreateTexture(nil,"ARTWORK"); thumb:SetSize(12,16); Theme.Texture(thumb,"progress"); slider:SetThumbTexture(thumb)
  local filling=false
  slider:SetScript("OnValueChanged",function(_,v)
    value:SetText(string.format("%d%%",math.floor(v+0.5)))
    if filling then return end
    SCORPIO.db.settings.guideOpacity=v/100
    Theme.Apply(true)
  end)
  panel.fills[#panel.fills+1]=function()
    filling=true; slider:SetValue(Theme.GuideOpacity()*100); value:SetText(string.format("%d%%",math.floor(Theme.GuideOpacity()*100+0.5))); filling=false
  end
  local hint=page:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
  hint:SetPoint("TOPLEFT",20,y-57); hint:SetText("Only the guide background changes. Text stays fully visible.")
  Theme.Bind(hint,"SetTextColor","dim")
  local reset=flatButton(page,"Reset opacity"); reset:SetSize(130,24); reset:SetPoint("TOPLEFT",20,y-82)
  reset:SetScript("OnClick",function() Theme.Reset() end)
  y=y-112
  heights[5]=math.max(340,110-y+40)
  end

  selectPage(1)
  panel:Hide()
end

--- Window scale in 10% steps between 50% and 200%.
function Settings:Nudge(delta)
  local v = (SCORPIO.db.settings.scale or 1) + delta
  v = math.floor(math.max(0.5, math.min(2, v)) * 10 + 0.5) / 10
  self:Set("scale", v)
end

--- Sync every control with the saved settings.
function Settings:Fill()
  for _, f in ipairs(panel.fills) do f() end
end

function Settings:Show()
  if not panel then build(); self.panel = panel end
  self:Fill()
  panel:Show()
end

function Settings:Toggle()
  if panel and panel:IsShown() then panel:Hide() else self:Show() end
end

-- An entry under the game's AddOns options that opens the panel (the panel itself stays a free window).
function Settings:RegisterOptionsEntry()
  local entry = CreateFrame("Frame")
  entry.name = "Scorpio Pathfinder"
  local text = entry:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  text:SetPoint("TOPLEFT", 16, -16)
  text:SetText("Scorpio Pathfinder")
  local open = CreateFrame("Button", nil, entry, "UIPanelButtonTemplate")
  open:SetSize(160, 22)
  open:SetPoint("TOPLEFT", text, "BOTTOMLEFT", 0, -12)
  open:SetText("Open settings")
  open:SetScript("OnClick", function()
    if SettingsPanel and SettingsPanel:IsShown() then HideUIPanel(SettingsPanel) end
    if InterfaceOptionsFrame and InterfaceOptionsFrame:IsShown() then HideUIPanel(InterfaceOptionsFrame) end
    Settings:Show()
  end)
  if _G.Settings and _G.Settings.RegisterCanvasLayoutCategory then
    local category = _G.Settings.RegisterCanvasLayoutCategory(entry, "Scorpio Pathfinder")
    _G.Settings.RegisterAddOnCategory(category)
  elseif InterfaceOptions_AddCategory then
    InterfaceOptions_AddCategory(entry)
  end
end
