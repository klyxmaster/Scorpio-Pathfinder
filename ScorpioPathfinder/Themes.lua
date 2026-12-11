-- Theme palettes and display-only helpers. Loaded before Core through embeds.xml.
ScorpioPathfinder = ScorpioPathfinder or {}
local SCORPIO = ScorpioPathfinder
local T = {}
SCORPIO.Themes = T

T.order = {
  {"default", "Adventurer's Log"}, {"legacy", "Classic Colors"}, {"carbon", "Carbon"}, {"cobalt", "Cobalt"},
  {"ember", "Ember"}, {"neon", "Neon"}, {"arctic", "Arctic"},
  {"custom", "Custom"},
}
-- Preview order is accept, turn in, kill, collect, travel, notes.
T.palettes = {
  carbon = {"00E5FF","B6FF00","FF941F","FFE000","79AAFF","F5F5F5"},
  cobalt = {"45DFFF","9DFF42","FF8574","FFD447","A4C9FF","E4A9FF"},
  ember  = {"5FE8FF","B5FF51","FF8C3A","FFDF54","82B7FF","FFB3DF"},
  neon   = {"63BFFF","B8FF00","FF8C45","FFF044","53F9EB","F5A2FF"},
  arctic = {"D5ADFF","A7FF44","FF9681","FFE44D","61DCFF","FFB9DE"},
}
T.roles = {
  {"accept","Accept"}, {"turnin","Turn in"}, {"kill","Kill"}, {"collect","Collect"},
  {"travel","Travel"}, {"note","Notes"}, {"completed","Completed"}, {"completedBackground","Completed background"}, {"coordinates","Coordinates"},
  {"text","Body text"}, {"title","Other steps"}, {"background","Background"}, {"header","Header"},
  {"highlight","Active step"}, {"border","Border"}, {"button","Buttons"}, {"progress","Progress bar"},
  {"dim","Inactive text"}, {"enemy","Enemy"}, {"friendly","Friendly"}, {"loot","Items"},
}
local legacy = {
  accept="9BE3A9",turnin="FFD700",kill="FFD78B",collect="FFD78B",
  travel="91C9FF",note="FFAA55",completed="4CAF50",coordinates="C3CBD6",
  text="E6EAF0",title="FFD78B",background="0F141F",header="293647",
  highlight="D98C26",border="D9A659",button="2E3B4D",progress="EBB359",
  dim="AAB3BE",enemy="FF5722",friendly="00FF25",loot="00BCD4",
  warn="FCDC00",pick="DB2EEF",buy="0E8312",
}
local original = {
  accept="88DBC1",turnin="F8D187",kill="F0A28B",collect="F1DFB1",
  travel="95CDD8",note="D7BA8E",completed="B6FF00",completedBackground="101809",coordinates="BDDADE",
  text="FAEDD5",title="F1DFB1",background="211610",header="39271B",
  highlight="76512B",border="C29050",button="38251A",progress="DBAA62",
  dim="C4B4A0",enemy="F0A28B",friendly="88DBC1",loot="F1DFB1",
  warn="F8D187",pick="F1DFB1",buy="88DBC1",
}
local function copy(src)
  local dst = {}; for k,v in pairs(src) do dst[k] = v end; return dst
end
local function make(overrides)
  local p = copy(original); for k,v in pairs(overrides) do p[k] = v end
  p.friendly,p.enemy,p.loot = p.accept,p.kill,p.collect
  p.warn,p.pick,p.buy = p.note,p.collect,p.accept
  return p
end
-- High-contrast presets keep task colors visually distinct. Lime is
-- reserved for the quest payoff and completed checkmarks.
T.presets = {
  default=original, legacy=legacy,
  carbon=make{accept="00E5FF",turnin="B6FF00",kill="FF941F",collect="FFE000",travel="79AAFF",note="F5F5F5",completed="B6FF00",coordinates="A9AFB8",text="F5F5F5",title="F5F5F5",background="08090A",header="202327",highlight="D7DCE0",border="747A82",button="282C30",progress="B6FF00",dim="B9BFC7"},
  cobalt=make{accept="45DFFF",turnin="9DFF42",kill="FF8574",collect="FFD447",travel="A4C9FF",note="E4A9FF",completed="9DFF42",coordinates="BBD1E8",text="F6FAFF",title="F6FAFF",background="071323",header="142E52",highlight="5EA1F7",border="4285F4",button="213D62",progress="45DFFF",dim="B5C5DC"},
  ember=make{accept="5FE8FF",turnin="B5FF51",kill="FF8C3A",collect="FFDF54",travel="82B7FF",note="FFB3DF",completed="B5FF51",coordinates="D2B8B0",text="FFF6EF",title="FFF6EF",background="1A0C09",header="482018",highlight="E96B41",border="F27B3B",button="40231D",progress="FF941F",dim="D0BCB5"},
  neon=make{accept="63BFFF",turnin="B8FF00",kill="FF8C45",collect="FFF044",travel="53F9EB",note="F5A2FF",completed="B8FF00",coordinates="CDC0E6",text="F8F2FF",title="F8F2FF",background="100B20",header="301C55",highlight="A17CFF",border="AB72FF",button="39285F",progress="F5A2FF",dim="C6B8DF"},
  arctic=make{accept="D5ADFF",turnin="A7FF44",kill="FF9681",collect="FFE44D",travel="61DCFF",note="FFB9DE",completed="A7FF44",coordinates="B5D5DF",text="F5FCFF",title="F5FCFF",background="06191F",header="123A48",highlight="6FCFE2",border="63C6EC",button="214653",progress="61DCFF",dim="B9D3DC"},
}
function T.ValidHex(value)
  if type(value) ~= "string" then return nil end
  return value:match("^#?(%x%x%x%x%x%x)$") and value:gsub("^#",""):upper() or nil
end
local function settings() return SCORPIO.db and SCORPIO.db.settings end
function T.Current()
  local s = settings(); local key = s and s.theme
  if key == "custom" or T.presets[key] then return key end
  return "default"
end
function T.Value(role)
  local key = T.Current()
  local s = settings()
  if key == "custom" then
    return T.ValidHex(type(s.customTheme) == "table" and s.customTheme[role]) or original[role] or original.text
  end
  return T.presets[key][role] or original[role] or original.text
end
function T.Hex(role) return "|cFF" .. T.Value(role) end
function T.RGB(role)
  local hex = T.Value(role)
  return tonumber(hex:sub(1,2),16)/255, tonumber(hex:sub(3,4),16)/255, tonumber(hex:sub(5,6),16)/255
end
local bindings = setmetatable({}, {__mode="k"})
local function paint(object, method, role, alpha)
  local r,g,b = T.RGB(role)
  local s = settings()
  if alpha == "background" or alpha == "solidGuideBackground" then
    local isSolid = alpha == "solidGuideBackground"
    alpha = s and tonumber(s.themeOpacity) or 1; alpha = math.max(0.65,math.min(1,alpha))
    if isSolid and T.Current()=="legacy" then alpha=0 end
  elseif alpha == "highlight" then alpha = s and tonumber(s.themeHighlight) or (T.Current()=="default" and 0.35 or 0.20); alpha = math.max(0.10,math.min(0.45,alpha)) end
  object[method](object,r,g,b,alpha or 1)
end
function T.Bind(object, method, role, alpha)
  if not object or not object[method] then return end
  local entry = bindings[object] or {}; bindings[object]=entry
  entry[method] = {role,alpha}
  paint(object,method,role,alpha)
end
function T.Texture(object,role,alpha) T.Bind(object,"SetColorTexture",role,alpha) end
function T.Backdrop(object)
  T.Bind(object,"SetBackdropColor","background","background")
  T.Bind(object,"SetBackdropBorderColor","border",1)
  -- The stock tooltip background is translucent even at 100% alpha. Give
  -- the guide itself a solid color layer for new themes, so bright terrain
  -- and the game's quest tracker cannot muddy the text. Classic Colors retains its previous transparency.
  if object.GetName and object:GetName()=="ScorpioPathfinderFrame" and object.CreateTexture then
    if not object.spThemeSolidBackground then
      local bg=object:CreateTexture(nil,"BACKGROUND",nil,-7)
      bg:SetPoint("TOPLEFT",4,-4)
      bg:SetPoint("BOTTOMRIGHT",-4,4)
      object.spThemeSolidBackground=bg
    end
    T.Texture(object.spThemeSolidBackground,"background","solidGuideBackground")
  end
end
function T.Apply()
  for object,entry in pairs(bindings) do
    for method,args in pairs(entry) do paint(object,method,args[1],args[2]) end
  end
  if SCORPIO.UI and SCORPIO.UI.RefreshTheme then SCORPIO.UI:RefreshTheme() end
  if SCORPIO.Settings and SCORPIO.Settings.panel and SCORPIO.Settings.panel:IsShown() then SCORPIO.Settings:Fill() end
end
local function seedCustom(s)
  if type(s.customTheme) ~= "table" then s.customTheme = copy(T.presets[T.Current()] or original) end
end
function T.Select(key)
  local s = settings(); if not s then return false end
  if key ~= "custom" and not T.presets[key] then return false end
  if key == "custom" then seedCustom(s) end
  s.theme = key
  T.Apply()
  return true
end
function T.SetColor(role,hex)
  local s = settings(); hex = T.ValidHex(hex)
  if not s or not original[role] or not hex then return false end
  if T.Current() ~= "custom" then s.customTheme = copy(T.presets[T.Current()] or original) end
  seedCustom(s)
  s.customTheme[role] = hex
  s.theme = "custom"
  T.Apply()
  return true
end
function T.Reset()
  local s = settings(); if not s then return end
  s.theme,s.customTheme,s.themeOpacity,s.themeHighlight = "default",nil,nil,nil
  T.Apply()
end
function T.Command(rest)
  local key = rest:lower():gsub("^%s+",""):gsub("%s+$","")
  if key == "reset" then T.Reset(); SCORPIO.Print("Appearance reset."); return end
  if key == "" then
    SCORPIO.Print("Theme: %s. Available: default (Adventurer's Log), legacy, carbon, cobalt, ember, neon, arctic, custom.",T.Current())
    return
  end
  for _,v in ipairs(T.order) do if key == v[2]:lower() then key=v[1]; break end end
  if T.Select(key) then SCORPIO.Print("Theme: %s",key) else SCORPIO.Print("Unknown theme. Use /sp theme to list available themes.") end
end
