-- Theme palettes and display-only helpers. Loaded before Core through embeds.xml.
ScorpioPathfinder = ScorpioPathfinder or {}
local SCORPIO = ScorpioPathfinder
local T = {}
SCORPIO.Themes = T

-- Single Scorpio Obsidian appearance. Old palette preferences are ignored.
local palette = {
  stepHeader="292929",stepAccept="438CF0",stepKill="E05252",stepDo="E8C547",
  stepTurnin="35975B",stepTravel="70C5D9",
  accept="F4F4F4",turnin="F4F4F4",kill="F4F4F4",collect="F4F4F4",
  travel="91C9FF",note="D1D1D1",completed="B6FF00",completedBackground="192019",
  coordinates="A9AFB8",text="F4F4F4",title="F4F4F4",background="101112",
  header="191A1B",highlight="303234",border="57595C",button="202122",
  progress="D6AE60",dim="A6A6A6",enemy="F0A28B",friendly="88DBC1",loot="F1DFB1",
  warn="E8BC6E",pick="F1DFB1",buy="88DBC1",
}
local function settings() return SCORPIO.db and SCORPIO.db.settings end
function T.Current() return "carbon" end
function T.Value(role) return palette[role] or palette.text end
function T.Hex(role) return "|cFF" .. T.Value(role) end
function T.RGB(role)
  local hex=T.Value(role)
  return tonumber(hex:sub(1,2),16)/255,tonumber(hex:sub(3,4),16)/255,tonumber(hex:sub(5,6),16)/255
end
function T.GuideOpacity()
  local s=settings()
  return math.max(0.2,math.min(1,s and tonumber(s.guideOpacity) or 0.60))
end
local bindings = setmetatable({}, {__mode="k"})
local function paint(object, method, role, alpha)
  local r,g,b = T.RGB(role)
  if alpha == "guideBackground" then alpha=T.GuideOpacity()
  elseif alpha == "background" or alpha == "solidGuideBackground" then alpha=1
  elseif alpha == "highlight" then alpha=0.40 end
  object[method](object,r,g,b,alpha or 1)
end
function T.Bind(object, method, role, alpha)
  if not object or not object[method] then return end
  local entry = bindings[object] or {}; bindings[object]=entry
  entry[method] = {role,alpha}
  paint(object,method,role,alpha)
end
function T.Texture(object,role,alpha) T.Bind(object,"SetColorTexture",role,alpha) end
-- Flat edges are independent of background alpha, with no bevel or glow.
function T.Border(panel)
  for _,edge in ipairs({"TOP","BOTTOM","LEFT","RIGHT"}) do
    local t=panel:CreateTexture(nil,"ARTWORK",nil,1)
    if edge=="TOP" or edge=="BOTTOM" then
      t:SetPoint(edge.."LEFT"); t:SetPoint(edge.."RIGHT"); t:SetHeight(1)
    else
      t:SetPoint("TOP"..edge); t:SetPoint("BOTTOM"..edge); t:SetWidth(1)
    end
    T.Texture(t,"border")
  end
end
function T.Panel(panel,guide)
  local bg=panel:CreateTexture(nil,"BACKGROUND",nil,-8)
  bg:SetAllPoints(); T.Texture(bg,"background",guide and "guideBackground" or 1)
  T.Border(panel)
end
function T.FlatButton(parent,label,font)
  local b=CreateFrame("Button",nil,parent)
  b.bg=b:CreateTexture(nil,"BACKGROUND"); b.bg:SetAllPoints()
  local text=b:CreateFontString(nil,"OVERLAY",font or "GameFontHighlightSmall")
  text:SetPoint("CENTER"); text:SetText(label); T.Bind(text,"SetTextColor","text")
  b.labelText=text
  T.Texture(b.bg,"button")
  b:SetScript("OnEnter",function() T.Texture(b.bg,"highlight") end)
  b:SetScript("OnLeave",function() T.Texture(b.bg,"button") end)
  return b
end
function T.EditBox(parent)
  local e=CreateFrame("EditBox",nil,parent)
  e:SetFontObject(GameFontHighlightSmall)
  e:SetTextInsets(6,6,0,0)
  local bg=e:CreateTexture(nil,"BACKGROUND"); bg:SetAllPoints(); T.Texture(bg,"background")
  T.Border(e)
  return e
end
function T.Backdrop(panel) T.Panel(panel,false) end
function T.Apply(appearanceOnly)
  for object,entry in pairs(bindings) do
    for method,args in pairs(entry) do paint(object,method,args[1],args[2]) end
  end
  if not appearanceOnly and SCORPIO.UI and SCORPIO.UI.RefreshTheme then SCORPIO.UI:RefreshTheme() end
  if SCORPIO.Settings and SCORPIO.Settings.panel and SCORPIO.Settings.panel:IsShown() then SCORPIO.Settings:Fill() end
end
function T.Reset()
  local s=settings(); if not s then return end
  s.guideOpacity=0.60
  T.Apply(true)
end
function T.Command(rest)
  if rest:lower():match("^%s*reset%s*$") then T.Reset() end
  SCORPIO.Print("Scorpio Obsidian. Guide opacity: %d%%. Change under Settings > Appearance.",math.floor(T.GuideOpacity()*100+0.5))
end
