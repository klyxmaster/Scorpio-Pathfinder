-- Theme palettes and display-only helpers. Loaded before Core through embeds.xml.
ScorpioPathfinder = ScorpioPathfinder or {}
local SCORPIO = ScorpioPathfinder
local T = {}
SCORPIO.Themes = T

T.order = {{"carbon", "Carbon Edition"}}
local original = {
  accept="53E2F2",turnin="B5E83E",kill="FF9B43",collect="FFD54D",travel="82B4FF",note="F5F5F5",train="C6A5FF",complete="F5F5F5",
  completed="B5E83E",completedBackground="141B10",coordinates="ADB5BD",text="F5F5F5",title="F5F5F5",
  background="111315",header="202326",highlight="3D4648",border="858B8F",button="1D2022",progress="B5E83E",
  dim="A5ABB0",enemy="E8A184",friendly="F5F5F5",loot="F5F5F5",warn="FFDE43",pick="F5F5F5",buy="F5F5F5",active="FFE535"
}
T.presets = {carbon=original}
T.palettes = {carbon={original.accept,original.turnin,original.kill,original.collect,original.travel,original.note}}
T.roles = {}
function T.ValidHex(value)
  if type(value) ~= "string" then return nil end
  return value:match("^#?(%x%x%x%x%x%x)$") and value:gsub("^#",""):upper() or nil
end
local function settings() return SCORPIO.db and SCORPIO.db.settings end
function T.Current() return "carbon" end
function T.Value(role) return original[role] or original.text end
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
    alpha = s and tonumber(s.themeOpacity) or 1; alpha = math.max(0.65,math.min(1,alpha))
    
  elseif alpha == "highlight" then alpha = s and tonumber(s.themeHighlight) or 0.18; alpha = math.max(0.10,math.min(0.45,alpha)) end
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
  -- the guide itself a solid color layer so bright terrain cannot muddy the text.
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
  if ScorpioPathfinderFrame and ScorpioPathfinderFrame.carbonGrain then
    ScorpioPathfinderFrame.carbonGrain:SetAlpha(.88*((settings() and settings().themeOpacity) or 1))
  end
  if SCORPIO.UI and SCORPIO.UI.RefreshTheme then SCORPIO.UI:RefreshTheme() end
  if SCORPIO.Settings and SCORPIO.Settings.panel and SCORPIO.Settings.panel:IsShown() then SCORPIO.Settings:Fill() end
end
function T.Select(key) return key=="carbon" end
function T.SetColor() return false end
function T.Reset()
  local s=settings(); if not s then return end
  s.theme,s.customTheme,s.themeOpacity,s.themeHighlight="carbon",nil,nil,nil
  T.Apply()
end
function T.Command() SCORPIO.Print("Carbon Edition is the built-in appearance.") end
local ART="Interface\\AddOns\\ScorpioPathfinder\\textures\\carbon_"
function T.Icon(name, size)
  return "|T"..ART..name..":"..(size or 12)..":"..(size or 12).."|t"
end
function T.ButtonArt(button,tab,selected)
  local name=tab and "tab" or "button"
  local parts=button.carbonArt
  if not parts then
    parts={}; for i=1,3 do parts[i]=button:CreateTexture(nil,"ARTWORK",nil,1) end
    local l,m,r=parts[1],parts[2],parts[3]
    local cut=tab and 0.125 or 0.0625
    local cap=tab and 12 or 6
    l:SetPoint("TOPLEFT");l:SetPoint("BOTTOMLEFT");l:SetWidth(cap);l:SetTexCoord(0,cut,0,1)
    r:SetPoint("TOPRIGHT");r:SetPoint("BOTTOMRIGHT");r:SetWidth(cap);r:SetTexCoord(1-cut,1,0,1)
    m:SetPoint("TOPLEFT",l,"TOPRIGHT");m:SetPoint("BOTTOMRIGHT",r,"BOTTOMLEFT");m:SetTexCoord(cut,1-cut,0,1)
    button.carbonArt=parts
  end
  for _,tex in ipairs(parts) do tex:SetTexture(ART..name..(selected and "_active" or "")) end
end
function T.Checkbox(cb)
  cb:SetNormalTexture(ART.."empty"); cb:SetCheckedTexture(ART.."check")
  cb:SetPushedTexture(ART.."active"); cb:SetHighlightTexture(ART.."active")
end
