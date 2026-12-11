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

local ART = "Interface\\AddOns\\ScorpioPathfinder\\textures\\journal_"
local function art(parent, name, layer, sub)
  local tex = parent:CreateTexture(nil, layer or "ARTWORK", nil, sub or 0)
  tex:SetTexture(ART .. name)
  return tex
end
local function decorate(panel)
  local grain = art(panel,"grain","BACKGROUND",-1)
  grain:SetPoint("TOPLEFT",8,-8); grain:SetPoint("BOTTOMRIGHT",-8,8)
  grain:SetAlpha(0.65)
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
    t:SetAlpha(selected and 0.64 or 0.87)
    if selected or hover then t:SetVertexColor(1,0.93,0.78)
    else t:SetVertexColor(0.90,0.84,0.76) end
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
  b.bg:SetAllPoints()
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
  cb:SetNormalTexture(ART .. "button")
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
  local canvas = panel:CreateTexture(nil,"BACKGROUND",nil,-8)
  canvas:SetAllPoints()
  Theme.Texture(canvas,"background","background")
  decorate(panel)
  -- Escape closes it like other dialogs
  if UISpecialFrames then table.insert(UISpecialFrames, "ScorpioPathfinderSettings") end

  local banner = art(panel,"plaque","ARTWORK",-1)
  banner:SetPoint("TOPLEFT",26,-9)
  banner:SetPoint("TOPRIGHT",-13,-9)
  banner:SetHeight(58)
  local crest = art(panel,"crest","ARTWORK",2)
  crest:SetSize(66,66); crest:SetPoint("TOPLEFT",3,-3)
  local logo = panel:CreateTexture(nil,"OVERLAY")
  logo:SetSize(46,46)
  logo:SetPoint("CENTER",crest,"CENTER",0,0)
  logo:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\scorpio64")
  local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
  title:SetPoint("TOPLEFT", 75, -18)
  title:SetText("Scorpio Pathfinder")
  Theme.Bind(title,"SetTextColor","progress")
  local subtitle = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  subtitle:SetPoint("TOPLEFT", 75, -41)
  subtitle:SetText("Find your path. Play at your own pace.")
  Theme.Bind(subtitle,"SetTextColor","text")
  local close = flatButton(panel, "X")
  close:SetSize(26, 24)
  close:SetPoint("TOPRIGHT", -37, -23)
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
  local base = art(panel,"plaque","ARTWORK",-1)
  base:SetPoint("BOTTOMLEFT",11,9)
  base:SetPoint("BOTTOMRIGHT",-11,9)
  base:SetHeight(27)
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
  y = header(page, "Guide theme", y)
  local name = page:CreateFontString(nil,"OVERLAY","GameFontHighlight")
  name:SetPoint("TOPLEFT",20,y-4)
  name:SetText("Palette")
  Theme.Bind(name,"SetTextColor","text")
  local nextBtn = flatButton(page,">")
  nextBtn:SetSize(24,22); nextBtn:SetPoint("TOPRIGHT",-20,y)
  local value = page:CreateFontString(nil,"OVERLAY","GameFontHighlight")
  Theme.Bind(value,"SetTextColor","text")
  value:SetSize(175,22); value:SetPoint("RIGHT",nextBtn,"LEFT",-3,0)
  local prevBtn = flatButton(page,"<")
  prevBtn:SetSize(24,22); prevBtn:SetPoint("RIGHT",value,"LEFT",-3,0)
  local function cycle(dir)
    local i = 1
    for n,p in ipairs(Theme.order) do if p[1]==Theme.Current() then i=n; break end end
    Theme.Select(Theme.order[(i-1+dir)%#Theme.order+1][1])
  end
  prevBtn:SetScript("OnClick",function() cycle(-1) end)
  nextBtn:SetScript("OnClick",function() cycle(1) end)
  local preview = {}
  for i=1,6 do
    local t=page:CreateTexture(nil,"ARTWORK")
    t:SetSize(66,12); t:SetPoint("TOPLEFT",20+(i-1)*68,y-30)
    preview[i]=t
  end
  panel.fills[#panel.fills+1] = function()
    for _,p in ipairs(Theme.order) do if p[1]==Theme.Current() then value:SetText(p[2]); break end end
    local palette=Theme.palettes[Theme.Current()]
    for i,t in ipairs(preview) do
      local hex=palette and palette[i] or Theme.Value(({"accept","turnin","kill","collect","travel","note"})[i])
      t:SetColorTexture(tonumber(hex:sub(1,2),16)/255,tonumber(hex:sub(3,4),16)/255,tonumber(hex:sub(5,6),16)/255,1)
    end
  end
  y=y-50
  local function alphaRow(label,key,default,lo,hi)
    local fs=page:CreateFontString(nil,"OVERLAY","GameFontHighlight")
    fs:SetPoint("TOPLEFT",20,y-4); fs:SetText(label)
    Theme.Bind(fs,"SetTextColor","text")
    local plus=flatButton(page,"+"); plus:SetSize(24,20); plus:SetPoint("TOPRIGHT",-20,y)
    local val=page:CreateFontString(nil,"OVERLAY","GameFontHighlight")
    Theme.Bind(val,"SetTextColor","text")
    val:SetSize(70,20); val:SetPoint("RIGHT",plus,"LEFT",-2,0)
    local minus=flatButton(page,"-"); minus:SetSize(24,20); minus:SetPoint("RIGHT",val,"LEFT",-2,0)
    local function get() return SCORPIO.db.settings[key] or default() end
    local function adjust(dir)
      SCORPIO.db.settings[key] = math.max(lo,math.min(hi,math.floor((get()+dir*0.05)*100+0.5)/100))
      Theme.Apply()
    end
    plus:SetScript("OnClick",function() adjust(1) end)
    minus:SetScript("OnClick",function() adjust(-1) end)
    panel.fills[#panel.fills+1]=function() val:SetText(string.format("%d%%",math.floor(get()*100+0.5))) end
    y=y-25
  end
  alphaRow("Background opacity","themeOpacity",function() return 1 end,0.65,1)
  alphaRow("Active step intensity","themeHighlight",function() return Theme.Current()=="default" and 0.35 or 0.20 end,0.10,0.45)
  y=y-8
  y=header(page,"Custom colors",y)
  local hint=page:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
  hint:SetPoint("TOPLEFT",20,y); hint:SetText("Click a swatch or type a hex color and press Enter.")
  y=y-20
  local function openPicker(role)
    local picker=ColorPickerFrame
    if not picker then return end
    local r,g,b=Theme.RGB(role)
    local st=SCORPIO.db.settings
    local oldTheme=st.theme
    local oldCustom
    if type(st.customTheme)=="table" then
      oldCustom={}; for k,v in pairs(st.customTheme) do oldCustom[k]=v end
    end
    local function changed()
      local nr,ng,nb=picker:GetColorRGB()
      Theme.SetColor(role,string.format("%02X%02X%02X",math.floor(nr*255+0.5),math.floor(ng*255+0.5),math.floor(nb*255+0.5)))
    end
    local function cancel()
      st.theme,st.customTheme=oldTheme,oldCustom
      Theme.Apply()
    end
    if picker.SetupColorPickerAndShow then
      picker:SetupColorPickerAndShow({r=r,g=g,b=b,hasOpacity=false,swatchFunc=changed,cancelFunc=cancel})
    elseif picker.SetColorRGB then
      picker:Hide()
      picker.func=nil; picker.swatchFunc=nil; picker.cancelFunc=nil
      picker.hasOpacity=false
      picker:SetColorRGB(r,g,b)
      picker.func=changed; picker.swatchFunc=changed; picker.cancelFunc=cancel
      picker:Show()
    end
  end
  for i,entry in ipairs(Theme.roles) do
    local role,label=entry[1],entry[2]
    local col,row=(i-1)%2,math.floor((i-1)/2)
    local x,dy=16+col*215,y-row*25
    local fs=page:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
    fs:SetPoint("TOPLEFT",x,dy-4); fs:SetText(label)
    Theme.Bind(fs,"SetTextColor","text")
    local swatch=CreateFrame("Button",nil,page)
    swatch:SetSize(19,19); swatch:SetPoint("TOPLEFT",x+100,dy)
    local fill=swatch:CreateTexture(nil,"ARTWORK"); fill:SetAllPoints()
    swatch:SetScript("OnClick",function() openPicker(role) end)
    local edit=CreateFrame("EditBox",nil,page,"InputBoxTemplate")
    edit:SetSize(65,20); edit:SetPoint("LEFT",swatch,"RIGHT",7,0)
    edit:SetAutoFocus(false); edit:SetMaxLetters(7)
    edit:SetScript("OnEnterPressed",function(self)
      if not Theme.SetColor(role,self:GetText()) then self:SetText(Theme.Value(role)) end
      self:ClearFocus()
    end)
    edit:SetScript("OnEscapePressed",function(self) self:SetText(Theme.Value(role)); self:ClearFocus() end)
    edit:SetScript("OnEditFocusLost",function(self) self:SetText(Theme.Value(role)) end)
    panel.fills[#panel.fills+1]=function()
      local r,g,b=Theme.RGB(role); fill:SetColorTexture(r,g,b,1)
      if not edit:HasFocus() then edit:SetText(Theme.Value(role)) end
    end
  end
  y=y-math.ceil(#Theme.roles/2)*25-8
  local reset=flatButton(page,"Reset appearance")
  reset:SetSize(160,24); reset:SetPoint("TOPLEFT",16,y)
  reset:SetScript("OnClick",function() Theme.Reset() end)
  y=y-30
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
