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
  if key == "scale" then st.scale=1; return end
  st[key] = value
  if key == "questFontSize" then
    SCORPIO.UI:SetQuestFontSize(value)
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

local ART = "Interface\\AddOns\\ScorpioPathfinder\\textures\\carbon_"
local function art(parent, name, layer, sub)
  local tex = parent:CreateTexture(nil, layer or "ARTWORK", nil, sub or 0)
  tex:SetTexture(ART .. name)
  return tex
end
local function decorate(panel)
  local grain = art(panel,"grain","BACKGROUND",-1)
  grain:SetPoint("TOPLEFT",8,-8); grain:SetPoint("BOTTOMRIGHT",-8,8)
  grain:SetAlpha(0.88)
  local edges = {
    {"TOPLEFT","TOPRIGHT", "horizontal", 26,-2,-26,-2, 0,1,0,1},
    {"BOTTOMLEFT","BOTTOMRIGHT", "horizontal", 26,2,-26,2, 0,1,1,0},
    {"TOPLEFT","BOTTOMLEFT", "vertical", 2,-26,2,26, 0,1,0,1},
    {"TOPRIGHT","BOTTOMRIGHT", "vertical", -2,-26,-2,26, 1,0,0,1},
  }
  for i,e in ipairs(edges) do
    local t=art(panel,e[3],"ARTWORK",-2)
    t:SetPoint(e[1],panel,e[1],e[4],e[5])
    t:SetPoint(e[2],panel,e[2],e[6],e[7])
    if i<=2 then t:SetHeight(8) else t:SetWidth(8) end
    t:SetTexCoord(e[8],e[9],e[10],e[11])
  end
  for _,c in ipairs({
    {"TOPLEFT",0,1,0,1},{"TOPRIGHT",1,0,0,1},
    {"BOTTOMLEFT",0,1,1,0},{"BOTTOMRIGHT",1,0,1,0}
  }) do
    local t=art(panel,"corner","ARTWORK",1)
    t:SetSize(28,28); t:SetPoint(c[1],panel,c[1],0,0)
    t:SetTexCoord(c[2],c[3],c[4],c[5])
  end
end

-- Cosmetic helpers shared in spirit with the working guide window.
local function paintButton(b, selected, hover)
  b.selected = selected
  Theme.Texture(b.bg, (selected or hover) and "highlight" or "button", selected and 1 or 0.9)
  for _, t in ipairs(b.caps) do
    t:SetAlpha(1)
    if selected or hover then t:SetVertexColor(0.82,1,0.48)
    else t:SetVertexColor(1,1,1) end
  end
end

local function bevel(parent, layer)
  local left=art(parent,"button",layer or "ARTWORK")
  left:SetPoint("TOPLEFT"); left:SetPoint("BOTTOMLEFT"); left:SetWidth(8); left:SetTexCoord(0,0.125,0,1)
  local right=art(parent,"button",layer or "ARTWORK")
  right:SetPoint("TOPRIGHT"); right:SetPoint("BOTTOMRIGHT"); right:SetWidth(8); right:SetTexCoord(0.875,1,0,1)
  local middle=art(parent,"button",layer or "ARTWORK")
  middle:SetPoint("TOPLEFT",left,"TOPRIGHT"); middle:SetPoint("BOTTOMRIGHT",right,"BOTTOMLEFT"); middle:SetTexCoord(0.125,0.875,0,1)
  return {left,middle,right}
end

local function flatButton(parent, label)
  local b = CreateFrame("Button", nil, parent)
  b.bg = b:CreateTexture(nil, "BACKGROUND")
  b.bg:SetAllPoints(); b.bg:Hide()
  b.caps = bevel(b)
  local text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  text:SetPoint("CENTER", b, "CENTER", 0, 0)
  text:SetText(label)
  Theme.Bind(text,"SetTextColor","text")
  b.labelText = text
  paintButton(b,false,false)
  b:SetScript("OnEnter", function(self) paintButton(self,self.selected,true) end)
  b:SetScript("OnLeave", function(self) paintButton(self,self.selected,false) end)
  return b
end

local function header(parent, text, y)
  local strip = CreateFrame("Frame", nil, parent)
  strip:SetPoint("TOPLEFT", parent, "TOPLEFT", 16, y)
  strip:SetPoint("TOPRIGHT", parent, "TOPRIGHT", -16, y)
  strip:SetHeight(25)
  strip.bg = strip:CreateTexture(nil,"BACKGROUND"); strip.bg:SetAllPoints()
  Theme.Texture(strip.bg,"header")
  for _, tex in ipairs(bevel(strip)) do tex:SetAlpha(0.67) end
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
  nextBtn:SetPoint("TOPRIGHT", -20, y-23)
  local value = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  Theme.Bind(value,"SetTextColor","text")
  value:SetSize(196, 24)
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
  return y - 53
end

local function checkbox(parent, label, x, y, get, set, hint)
  local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
  cb:SetSize(18, 18); Theme.Checkbox(cb)
  cb:SetPoint("TOPLEFT", x, y + 2)
  local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  fs:SetPoint("TOPLEFT", cb, "TOPRIGHT", 4, -1)
  fs:SetPoint("TOPRIGHT",parent,"TOPRIGHT",-14,y+1);fs:SetJustifyH("LEFT");fs:SetWordWrap(true)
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
  local pages, tabs, heights = {}, {}, {}
  local selectedPage=1
  local function selectPage(index)
    selectedPage=index
    for i, page in ipairs(pages) do
      if i == index then page:Show() else page:Hide() end
      paintButton(tabs[i],i == index,false)
    end
    panel:SetHeight(math.max(160,heights[index]+16)); if SCORPIO.UI:IsMounted(panel) then SCORPIO.UI:LayoutMounted(true) end
  end
  for i, name in ipairs({"Character", "Automation", "Display", "Data"}) do
    local index = i
    local page = CreateFrame("Frame", nil, panel)
    page:SetPoint("TOPLEFT", panel, "TOPLEFT", 0, -76)
    page:SetPoint("BOTTOMRIGHT", panel, "BOTTOMRIGHT", 0, 48)
    pages[i] = page
    local tab = flatButton(panel, name)
    tab:SetSize(101, 26)
    tab:SetPoint("TOPLEFT", 16 + (i - 1) * 104, -10)
    tab:SetScript("OnClick", function() selectPage(index) end)
    tabs[i] = tab
  end
  local footer = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  footer:SetPoint("BOTTOMLEFT", 16, 29)
  footer:SetText("Changes are saved automatically.")
  Theme.Bind(footer,"SetTextColor","dim")
  local credit = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  credit:SetPoint("BOTTOMLEFT", 16, 9)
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
  y = y - 42

  heights[1] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[2]
  y = -4
  y = header(page, "Quest & dialogue automation", y)
  local getN, setN = setting("autoNextGuide")
  checkbox(page, "Move on to the next guide", 16, y, getN, setN, "Loads the next guide when you finish one, or when your quest history shows you are already past it. Off: you pick the next guide yourself. A guide you pick from the list stays loaded either way.")
  y = y - 42
  local getA, setA = setting("autoAccept")
  checkbox(page, "Accept the step's quests", 16, y, getA, setA, "Hold Shift while talking to the NPC to skip it once.")
  y = y - 42
  local getT, setT = setting("autoTurnIn")
  checkbox(page, "Turn in the step's quests", 16, y, getT, setT, "Rewards are picked as the setting below says. Hold Shift to skip once.")
  y = y - 42
  local getR, setR = setting("autoReward")
  checkbox(page, "Pick the guide's quest rewards", 16, y, getR, setR, "When the guide names a reward for your class or race. Off: you always choose. A single reward is always taken.")
  y = y - 42
  local getG, setG = setting("autoGossip")
  checkbox(page, "Pick the step's gossip options", 16, y, getG, setG, "Chooses the dialog option a step names (gossip lines). Hold Shift to skip once.")
  y = y - 42
  y = y - 7
  y = header(page, "Vendors & travel", y)
  local getSell, setSell = setting("autoSell")
  checkbox(page, "Sell junk at vendors", 16, y, getSell, setSell, "Sells gray items when a vendor opens. Hold Shift to skip once.")
  y = y - 42
  local getRep, setRep = setting("autoRepair")
  checkbox(page, "Repair at vendors", 16, y, getRep, setRep, "Repairs everything when the vendor can and you can afford it.")
  y = y - 42
  local getBuy, setBuy = setting("autoBuy")
  checkbox(page, "Buy the step's items", 16, y, getBuy, setBuy, "Buys what the step's buy lines name, up to the count, from the vendor that sells it.")
  y = y - 42
  local getTr, setTr = setting("autoTrain")
  checkbox(page, "Learn the step's spells at trainers", 16, y, getTr, setTr, "Learns the spells the step's train lines name when a trainer opens.")
  y = y - 42
  local getHs, setHs = setting("autoHearth")
  checkbox(page, "Set the step's hearthstone at innkeepers", 16, y, getHs, setHs, "Makes the inn your home when the step says so (hearth set=…).")
  y = y - 42
  local getF, setF = setting("autoTaxi")
  checkbox(page, "Use flight masters", 16, y, getF, setF, "Opens the flight map on steps that get a flight path or fly, and takes the flight a step names. Hold Shift to skip once.")
  y = y - 42

  heights[2] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[3]
  y = -4
  y = header(page, "Navigation & display", y)
  local getArrow, setArrow = setting("showArrow")
  checkbox(page, "Show the waypoint arrow", 16, y, getArrow, setArrow)
  y = y - 42
  local getRoute, setRoute = setting("routeArrow")
  checkbox(page, "Route the arrow around terrain", 16, y, getRoute, setRoute, "The arrow follows a walkable way over hills and around cliffs (tinted blue) instead of the straight line, using the addon's own height data. In cities, buildings and caves it follows trails you have walked (below); with none yet it points straight. /sp route shows the last route.")
  y = y - 42
  local getDots, setDots = setting("routeDots")
  checkbox(page, "Show the route on the minimap and map", 16, y, getDots, setDots, "Blue dots along the terrain route the arrow is following.")
  y = y - 42
  local getLearn, setLearn = setting("routeLearn")
  checkbox(page, "Learn city and cave trails as you walk", 16, y, getLearn, setLearn, "The height data has no walls, so in cities, buildings and caves the arrow only follows ground you have walked before. Turn off to stop recording (/sp route forget clears this continent's trails).")
  y = y - 42
  local getTT, setTT = setting("tomtom")
  checkbox(page, "Set TomTom waypoints", 16, y, getTT, setTT, "With TomTom installed, its arrow points where Pathfinder's does: one waypoint at the step's next place, moved on with the guide. Turn off the waypoint arrow above to use TomTom's alone.")
  y = y - 42
  local getTB, setTB = setting("targetButton")
  checkbox(page, "Show the target button", 16, y, getTB, setTB, "A button (and key binding) that targets the step's NPC or mob. Shift-drag to move it.")
  y = y - 42
  local getIB, setIB = setting("itemButton")
  checkbox(page, "Show the quest item button", 16, y, getIB, setIB, "A button (and key binding) that uses the step's quest item when it's in your bags. Shift-drag to move it.")
  y = y - 42
  local getPace, setPace = setting("showPace")
  checkbox(page, "Show leveling pace", 16, y, getPace, setPace, "XP per hour, time to the next level, and how far ahead of or behind the guide's level range you are.")
  y = y - 42
  local getLock, setLock = setting("locked")
  checkbox(page, "Lock the window and arrow", 16, y, getLock, setLock)
  y = y - 42
  local fontLabel=page:CreateFontString(nil,"OVERLAY","GameFontHighlight");fontLabel:SetPoint("TOPLEFT",20,y-3);fontLabel:SetText("Global text size");Theme.Bind(fontLabel,"SetTextColor","text")
  local font16=flatButton(page,"16");font16:SetSize(40,24);font16:SetPoint("TOPRIGHT",-20,y)
  local font14=flatButton(page,"14");font14:SetSize(40,24);font14:SetPoint("RIGHT",font16,"LEFT",-5,0)
  font14:SetScript("OnClick",function() SCORPIO.UI:SetQuestFontSize(14) end)
  font16:SetScript("OnClick",function() SCORPIO.UI:SetQuestFontSize(16) end)
  panel.fills[#panel.fills+1]=function() paintButton(font14,SCORPIO.UI:FontSize()==14,false);paintButton(font16,SCORPIO.UI:FontSize()==16,false) end
  y=y-36

  local opacityLabel=page:CreateFontString(nil,"OVERLAY","GameFontHighlight");opacityLabel:SetPoint("TOPLEFT",20,y-4);opacityLabel:SetText("Background opacity")
  local opValue=page:CreateFontString(nil,"OVERLAY","GameFontHighlight");opValue:SetPoint("TOPRIGHT",-48,y-4)
  local opPlus=flatButton(page,"+");opPlus:SetSize(22,20);opPlus:SetPoint("TOPRIGHT",-20,y)
  local opMinus=flatButton(page,"-");opMinus:SetSize(22,20);opMinus:SetPoint("RIGHT",opValue,"LEFT",-8,0)
  local function opacity(delta)
    local st=SCORPIO.db.settings;st.themeOpacity=math.max(.65,math.min(1,(st.themeOpacity or 1)+delta));Theme.Apply()
  end
  opPlus:SetScript("OnClick",function() opacity(.05) end);opMinus:SetScript("OnClick",function() opacity(-.05) end)
  panel.fills[#panel.fills+1]=function() opValue:SetText(string.format("%d%%",math.floor((SCORPIO.db.settings.themeOpacity or 1)*100+.5))) end
  y=y-30
  heights[3] = math.max(340, 110 - y + 40)
  end
  do
  local page = pages[4]
  y = -4
  y = header(page, "Local quest data & run reports", y)
  local getRec, setRec = setting("record")
  checkbox(page, "Record quest data", 16, y, getRec, setRec, "Notes each quest's real giver, turn-in NPC, level and objectives as you play (/sp record). Stored in saved variables.")
  y = y - 42
  local getRuns, setRuns = setting("runs")
  checkbox(page, "Keep run reports", 16, y, getRuns, setRuns, "Notes the time per step, deaths and your level as you play a guide, and your /sp report notes (/sp runs). Nothing is sent automatically.")
  y = y - 42

  y = y - 6
  y = header(page, "Dungeons", y)
  local dungeons = Settings:Dungeons()
  if #dungeons == 0 then
    local fs = page:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("TOPLEFT", 20, y)
    fs:SetText("The installed guides have no dungeon steps.");fs:SetPoint("TOPRIGHT",page,"TOPRIGHT",-14,y);fs:SetWordWrap(true);fs:SetJustifyH("LEFT")
    y = y - 44
  else
    -- two columns of checkboxes; guides show a dungeon's steps only when it is ticked
    for i, key in ipairs(dungeons) do
      local row=i-1
      checkbox(page, Settings:DungeonName(key), 16, y - row * 42,
        function() return SCORPIO.Player:DungeonEnabled(key) end,
        function(v) Settings:SetDungeon(key, v) end)
    end
    y = y -  #dungeons * 42 - 6
  end

  heights[4] = math.max(340, 110 - y + 40)
  end
  panel:SetWidth(WIDTH)
  panel.carbonLayout=function(self,w)
    local bw=(w-38)/2
    for i,b in ipairs(tabs) do b:ClearAllPoints();b:SetSize(bw,28);b:SetPoint("TOPLEFT",16+((i-1)%2)*(bw+6),-10-math.floor((i-1)/2)*31) end
    footer:SetWidth(w-32);footer:SetJustifyH("LEFT");credit:SetWidth(w-32);credit:SetJustifyH("LEFT")
    self:SetHeight(math.max(160,heights[selectedPage]+16))
  end
  selectPage(1)
  panel:Hide()
end

--- Sync every control with the saved settings.
function Settings:Fill()
  for _, f in ipairs(panel.fills) do f() end
end

function Settings:Show()
  if not panel then build(); self.panel = panel end
  self:Fill()
  SCORPIO.UI:MountPanel(panel,"settings")
end

function Settings:Toggle()
  if panel and SCORPIO.UI:IsMounted(panel) then SCORPIO.UI:ShowMainRoute() else self:Show() end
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
