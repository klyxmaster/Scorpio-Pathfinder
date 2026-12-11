-- The step window.
local SCORPIO = ScorpioPathfinder
SCORPIO.UI = {}
local UI = SCORPIO.UI
local Theme = SCORPIO.Themes
local MIN_W, MIN_H, MAX_W, MAX_H = 280, 200, 800, 900
local BODY_TOP, BODY_BOTTOM, BODY_LEFT = 75, 67, 17
local SCROLL_STEP = 28

local frame
local syncPanel
local coordinateMenu

-- Original Pathfinder artwork: anchored pieces retain their proportions as the guide is resized.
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

-- position and size are saved per character after every move or resize
local function savePlacement()
  frame:StopMovingOrSizing()
  frame:SetUserPlaced(false) -- we restore it ourselves; keep the client's layout cache out of it
  local point, _, relPoint, x, y = frame:GetPoint(1)
  local st = SCORPIO.db.settings
  st.position = { point, relPoint, math.floor(x + 0.5), math.floor(y + 0.5) }
  st.width, st.height = math.floor(frame:GetWidth() + 0.5), math.floor(frame:GetHeight() + 0.5)
end

-- Cosmetic helpers: use the same texture and font primitives as the original UI.
local function flatButton(parent, label)
  local b = CreateFrame("Button", nil, parent)
  local bg = b:CreateTexture(nil, "BACKGROUND")
  bg:SetAllPoints()
  Theme.Texture(bg,"button")
  local cap = art(b,"button","ARTWORK")
  cap:SetAllPoints(); cap:SetAlpha(0.88)
  local text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  text:SetPoint("CENTER", b, "CENTER", 0, 0)
  text:SetText(label)
  Theme.Bind(text,"SetTextColor","text")
  b.labelText = text
  b:SetScript("OnEnter", function() Theme.Texture(bg,"highlight",0.45); cap:SetVertexColor(1,0.90,0.68) end)
  b:SetScript("OnLeave", function() Theme.Texture(bg,"button"); cap:SetVertexColor(1,1,1) end)
  return b
end

-- A row with multiple coordinate pairs opens a small destination picker.
function UI:ChooseDestination(points)
  if coordinateMenu then coordinateMenu:Hide() end
  if #points==1 then SCORPIO.Map:SelectDestination(points[1]); return end
  if #points==0 then return end
  if not coordinateMenu then
    local f=CreateFrame("Frame",nil,UIParent,BackdropTemplateMixin and "BackdropTemplate" or nil)
    f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    local bg=f:CreateTexture(nil,"BACKGROUND")
    bg:SetAllPoints(); Theme.Texture(bg,"background",0.98)
    f.buttons={}
    f.title=f:CreateFontString(nil,"OVERLAY","GameFontHighlight")
    f.title:SetPoint("TOPLEFT",8,-8)
    f.title:SetText("Field waypoints"); Theme.Bind(f.title,"SetTextColor","progress")
    local close=flatButton(f,"X")
    close:SetSize(23,21); close:SetPoint("TOPRIGHT",-4,-4)
    close:SetScript("OnClick",function() f:Hide() end)
    coordinateMenu=f
  end
  local f=coordinateMenu
  for i,p in ipairs(points) do
    local b=f.buttons[i]
    if not b then b=flatButton(f,""); f.buttons[i]=b end
    b:SetSize(238,23)
    b:ClearAllPoints();b:SetPoint("TOPLEFT",6,-30-(i-1)*25)
    b.labelText:SetText(string.format("%s %.2f, %.2f",SCORPIO.Map.ZoneName(p.map),p.x,p.y))
    b:SetScript("OnClick",function() f:Hide(); SCORPIO.Map:SelectDestination(p) end)
    b:Show()
  end
  for i=#points+1,#f.buttons do f.buttons[i]:Hide() end
  f:SetSize(250,38+#points*25)
  local x,y=GetCursorPosition()
  local scale=UIParent:GetEffectiveScale()
  f:ClearAllPoints(); f:SetPoint("TOPLEFT",UIParent,"BOTTOMLEFT",x/scale,y/scale)
  f:Show()
end

local function layoutPlates()
  if not frame or not frame.progressTrack then return end
  local w = frame:GetWidth()
  if frame.plateWidth == w then return end
  frame.plateWidth = w
  local margin = 11 + math.ceil((w - 22) * 0.11)
  local track = frame.progressTrack
  track:ClearAllPoints()
  track:SetPoint("BOTTOMLEFT", frame, "BOTTOMLEFT", margin, 49)
  track:SetWidth(math.max(1, w - margin * 2))
  local right = math.max(40, 13 + math.ceil((w - 39) * 0.10))
  frame.sync:ClearAllPoints()
  frame.sync:SetPoint("TOPRIGHT", -right, -36)
end

local function updateProgress()
  if not frame or not frame.progress then return end
  layoutPlates()
  local fraction = frame.progressFraction or 0
  if fraction <= 0 then frame.progress:Hide(); return end
  frame.progress:SetWidth(math.max(1, frame.progressTrack:GetWidth() * fraction))
  frame.progress:Show()
end

local function build()
  frame = CreateFrame("Frame", "ScorpioPathfinderFrame", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
  frame:SetSize(math.max(MIN_W, SCORPIO.db.settings.width or 320), math.max(MIN_H, SCORPIO.db.settings.height or 220))
  local pos = SCORPIO.db.settings.position
  if pos then frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4])
  else frame:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -30, -200) end
  frame:SetMovable(true)
  frame:EnableMouse(true)
  frame:RegisterForDrag("LeftButton")
  frame:SetScript("OnDragStart", function(self) if not SCORPIO.db.settings.locked then self:StartMoving() end end)
  frame:SetScript("OnDragStop", savePlacement)
  frame:SetClampedToScreen(true)
  frame:SetResizable(true)
  if frame.SetResizeBounds then frame:SetResizeBounds(MIN_W, MIN_H, MAX_W, MAX_H)
  else frame:SetMinResize(MIN_W, MIN_H); frame:SetMaxResize(MAX_W, MAX_H) end
  local canvas = frame:CreateTexture(nil, "BACKGROUND", nil, -8)
  canvas:SetAllPoints()
  Theme.Texture(canvas,"background","background")

  decorate(frame)
  local head = art(frame,"plaque","ARTWORK",-1)
  head:SetPoint("TOPLEFT",26,-9)
  head:SetPoint("TOPRIGHT",-13,-9)
  head:SetHeight(56)
  local crest = art(frame,"crest","ARTWORK",2)
  crest:SetSize(66,66); crest:SetPoint("TOPLEFT",3,-3)
  local logo = frame:CreateTexture(nil,"OVERLAY")
  logo:SetSize(46,46)
  logo:SetPoint("CENTER",crest,"CENTER",0,0)
  logo:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\scorpio64")
  local brand = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  brand:SetPoint("TOPLEFT",73,-18)
  brand:SetPoint("TOPRIGHT",-82,-18)
  brand:SetJustifyH("LEFT"); brand:SetWordWrap(false)
  brand:SetText("SCORPIO PATHFINDER")
  Theme.Bind(brand,"SetTextColor","progress")

  frame.title = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  frame.title:SetPoint("TOPLEFT",73,-37)
  frame.title:SetPoint("TOPRIGHT",-75,-37)
  frame.title:SetJustifyH("LEFT")
  frame.title:SetWordWrap(false)
  Theme.Bind(frame.title,"SetTextColor","text")

  frame.counter = frame:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall")
  Theme.Bind(frame.counter,"SetTextColor","text")
  local sync = flatButton(frame,"Sync")
  sync:SetSize(44,18)
  sync:SetPoint("TOPRIGHT",-40,-36)
  frame.sync = sync
  frame.counter:SetPoint("BOTTOM",sync,"TOP",0,5)
  brand:ClearAllPoints()
  brand:SetPoint("TOPLEFT",73,-18)
  brand:SetPoint("TOPRIGHT",sync,"TOPLEFT",-8,18)
  frame.title:ClearAllPoints()
  frame.title:SetPoint("TOPLEFT",73,-37)
  frame.title:SetPoint("TOPRIGHT",sync,"TOPLEFT",-8,-1)
  sync:SetScript("OnClick",function() UI:ShowSmartSync() end)

  local footer = art(frame,"plaque","ARTWORK",-1)
  footer:SetPoint("BOTTOMLEFT",11,9)
  footer:SetPoint("BOTTOMRIGHT",-11,9)
  footer:SetHeight(53)
  local track = frame:CreateTexture(nil,"ARTWORK")
  track:SetHeight(3)
  Theme.Texture(track,"button")
  frame.progressTrack = track
  frame.progress = frame:CreateTexture(nil,"OVERLAY")
  frame.progress:SetPoint("LEFT", track, "LEFT", 0, 0)
  frame.progress:SetSize(1,3)
  Theme.Texture(frame.progress,"progress")
  frame.progress:Hide()
  layoutPlates()

  frame.prev = flatButton(frame, "Back")
  frame.prev:SetSize(41, 18)
  frame.prev:SetPoint("BOTTOMLEFT", track, "BOTTOMLEFT", 0, -32)
  frame.prev:SetScript("OnClick", function() SCORPIO.Steps:Advance(-1, true) end)

  frame.next = flatButton(frame, "Next")
  frame.next:SetSize(41, 18)
  frame.next:SetPoint("LEFT", frame.prev, "RIGHT", 2, 0)
  frame.next:SetScript("OnClick", function() SCORPIO.Steps:Advance(1, true) end)

  frame.guideBtn = flatButton(frame, "Guides")
  frame.guideBtn:SetSize(60, 18)
  frame.guideBtn:SetPoint("BOTTOMRIGHT", track, "BOTTOMRIGHT", 0, -32)
  frame.guideBtn:SetScript("OnClick", function() UI:ToggleGuideList() end)

  -- leveling pace, between the < > buttons and the gear
  frame.pace = frame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
  frame.pace:SetPoint("BOTTOMLEFT", 25, 36)
  frame.pace:SetPoint("BOTTOMRIGHT", -25, 36)
  frame.pace:SetJustifyH("CENTER")
  frame.pace:SetWordWrap(false)
  Theme.Bind(frame.pace,"SetTextColor","dim")

  frame.settingsBtn = CreateFrame("Button", nil, frame)
  frame.settingsBtn:SetSize(16, 16)
  frame.settingsBtn:SetPoint("RIGHT", frame.guideBtn, "LEFT", -4, 0)
  frame.settingsBtn:SetNormalTexture("Interface\\Icons\\INV_Misc_Gear_01")
  frame.settingsBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  frame.settingsBtn:SetScript("OnClick", function() SCORPIO.Settings:Toggle() end)
  frame.settingsBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:SetText("Settings")
    GameTooltip:Show()
  end)
  frame.settingsBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

  -- "this step is wrong": a note kept with the run report, for the guide's author
  frame.reportBtn = CreateFrame("Button", nil, frame)
  frame.reportBtn:SetSize(16, 16)
  frame.reportBtn:SetPoint("RIGHT", frame.settingsBtn, "LEFT", -4, 0)
  frame.reportBtn:SetNormalTexture("Interface\\GossipFrame\\AvailableQuestIcon")
  frame.reportBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
  frame.reportBtn:SetScript("OnClick", function() SCORPIO.Runs:Ask() end)
  frame.reportBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:SetText("This step is wrong")
    GameTooltip:AddLine("Write a note for the guide's author. It is kept with your run report (/sp runs) in your local saved variables.", 1, 1, 1, true)
    GameTooltip:Show()
  end)
  frame.reportBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

  -- the steps carried alongside the current one ("on the way"), pinned above the list so scrolling never hides
  -- them; laid out by UI:Pin, which moves the list down below them
  frame.pinned = CreateFrame("Frame", nil, frame)
  frame.pinned:SetPoint("TOPLEFT", BODY_LEFT, -BODY_TOP)
  frame.pinned:SetPoint("TOPRIGHT", -23, -BODY_TOP)
  frame.pinned:SetHeight(1)
  frame.pinned.bg = frame.pinned:CreateTexture(nil, "BACKGROUND")
  frame.pinned.bg:SetPoint("TOPLEFT", -4, 2)
  frame.pinned.bg:SetPoint("BOTTOMRIGHT", 4, -2)
  Theme.Texture(frame.pinned.bg,"highlight",0.07)
  frame.pinned.more = frame.pinned:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
  frame.pinned.more:SetJustifyH("LEFT")
  frame.pinned.entries = {}
  frame.pinned:Hide()

  -- step text: a scroll frame whose child holds wrapped font strings, laid out by UI:Layout
  frame.scroll = CreateFrame("ScrollFrame", nil, frame)
  frame.scroll:SetPoint("TOPLEFT", BODY_LEFT, -BODY_TOP)
  frame.scroll:SetPoint("BOTTOMRIGHT", -23, BODY_BOTTOM)
  frame.content = CreateFrame("Frame", nil, frame.scroll)
  frame.content:SetSize(1, 1)
  frame.scroll:SetScrollChild(frame.content)
  frame.lines = {}
  frame.curBg = frame.content:CreateTexture(nil, "BACKGROUND")
  Theme.Texture(frame.curBg,"highlight","highlight")
  frame.curRail = frame.content:CreateTexture(nil,"ARTWORK")
  Theme.Texture(frame.curRail,"progress")
  frame.curRail:Hide()

  -- click a step to jump to it; hovering shows which step that would be. One handler for the whole list
  -- (a long guide has hundreds of lines): the line under the cursor comes from the layout's offsets.
  frame.hoverBg = frame.content:CreateTexture(nil, "BACKGROUND", nil, 2)
  Theme.Texture(frame.hoverBg,"travel",0.18)
  frame.hoverBg:Hide()
  local content = frame.content
  content:EnableMouse(true)
  content:RegisterForDrag("LeftButton")
  -- dragging on the text still moves the window, and a drag never counts as a click
  content:SetScript("OnMouseDown", function() content.dragged = false end)
  content:SetScript("OnDragStart", function() content.dragged = true; frame:GetScript("OnDragStart")(frame) end)
  content:SetScript("OnDragStop", function() frame:GetScript("OnDragStop")(frame) end)
  content:EnableMouseWheel(true)
  content:SetScript("OnMouseWheel", function(_, delta) frame:GetScript("OnMouseWheel")(frame, delta) end)
  content:SetScript("OnMouseUp", function(_, button)
    if content.dragged then return end
    local i, line = UI:StepAtCursor()
    local carried = i and UI:CarriedStep(i)
    -- a step carried alongside is already being worked on: right-click ticks it off, a click leaves it be
    if button == "RightButton" then
      if carried then SCORPIO.Steps:Dismiss(carried) end
    elseif button == "LeftButton" and i then
      local points=UI:DestinationsAtLine(line)
      if #points>0 then UI:ChooseDestination(points)
      elseif i ~= SCORPIO.Steps.index and not carried then
        if coordinateMenu then coordinateMenu:Hide() end
        SCORPIO.Steps:JumpTo(i)
      end
    end
  end)
  content:SetScript("OnUpdate", function()
    local i,line
    if content:IsMouseOver() and frame.scroll:IsMouseOver() then i,line=UI:StepAtCursor() end
    if line == content.hovered then return end
    content.hovered = line
    local points=line and UI:DestinationsAtLine(line)
    local range=points and #points>0 and {line,line}
      or i and i ~= SCORPIO.Steps.index and not UI:CarriedStep(i) and frame.stepRange[i]
    if range then
      frame.hoverBg:ClearAllPoints()
      frame.hoverBg:SetPoint("TOPLEFT", frame.lines[range[1]], "TOPLEFT", -4, 2)
      frame.hoverBg:SetPoint("BOTTOMRIGHT", frame.lines[range[2]], "BOTTOMRIGHT", 0, -2)
      frame.hoverBg:Show()
    else
      frame.hoverBg:Hide()
    end
  end)

  -- slim scrollbar: a faint track with a gold thumb, hidden when everything fits
  local bar = CreateFrame("Slider", nil, frame)
  bar:SetOrientation("VERTICAL")
  bar:SetWidth(6)
  bar:SetPoint("TOPLEFT", frame.scroll, "TOPRIGHT", 7, 0)
  bar:SetPoint("BOTTOMLEFT", frame.scroll, "BOTTOMRIGHT", 7, 0)
  bar.track = bar:CreateTexture(nil, "BACKGROUND")
  bar.track:SetAllPoints()
  bar.track:SetColorTexture(1, 1, 1, 0.08)
  bar.thumb = bar:CreateTexture(nil, "ARTWORK")
  Theme.Texture(bar.thumb,"border",0.45)
  bar.thumb:SetSize(6, 24)
  bar:SetThumbTexture(bar.thumb)
  bar:SetMinMaxValues(0, 0)
  bar:SetValueStep(1)
  bar:SetValue(0)
  bar:SetScript("OnValueChanged", function(_, v) frame.scroll:SetVerticalScroll(v) end)
  bar:SetScript("OnEnter", function(self) Theme.Texture(self.thumb,"border",0.8) end)
  bar:SetScript("OnLeave", function(self) Theme.Texture(self.thumb,"border",0.45) end)
  frame.bar = bar
  frame:EnableMouseWheel(true)
  frame:SetScript("OnMouseWheel", function(_, delta)
    if bar:IsShown() then bar:SetValue(bar:GetValue() - delta * SCROLL_STEP) end
  end)

  -- resize grip in the bottom-right corner; the size is saved per character
  local grip = CreateFrame("Button", nil, frame)
  grip:SetSize(16, 16)
  grip:SetPoint("BOTTOMRIGHT", -3, 3)
  grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
  grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
  grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
  grip:SetScript("OnMouseDown", function() if not SCORPIO.db.settings.locked then frame:StartSizing("BOTTOMRIGHT") end end)
  grip:SetScript("OnMouseUp", savePlacement)
  frame:SetScript("OnSizeChanged", function()
    updateProgress()
    UI:Pin(SCORPIO.Steps:Carried())
    UI:Layout()
  end)

  frame:SetScale(SCORPIO.db.settings.scale or 1)
  return frame
end

local function checkMark() return Theme.Hex("completed") .. "v|r " end
local function todoMark() return Theme.Hex("dim") .. "-|r " end

-- Historical travel is a route record, not a fresh proximity check. Never
-- infer that a step was completed just because it precedes the current one.
local travelAction = { ["goto"]=true, waypoint=true, path=true, fly=true,
  taxi=true, tram=true, enter=true, leave=true, hearth=true }
local function travelHistory(step, working)
  if working then return nil end
  local steps = SCORPIO.Steps
  local current = steps:Current()
  if not current or step.index >= current.index then return nil end
  local tracked = false
  for _, a in ipairs(step.actions or {}) do
    if not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
      if not travelAction[a.verb] then return nil end
      if a.verb ~= "path" and a.verb ~= "waypoint" then tracked = true end
    end
  end
  if not tracked then return nil end
  local p = steps:Progress()
  if p.done and p.done[step.id] then
    return p.manual and p.manual[step.id] and "manual" or "done"
  end
  return "unrecorded"
end

-- The progression engine treats unavailable/skipped quests as satisfied so
-- testing can continue. Display that exception rather than a green quest tick.
local function questException(action)
  local v = action.verb
  if v ~= "accept" and v ~= "complete" and v ~= "turnin" then return nil end
  local steps, opts = SCORPIO.Steps, action.opts or {}
  local exceptions = {}
  for i, id in ipairs(action.args or {}) do
    if type(id) == "number" and (v ~= "complete" or i == 1) then
      local skipped, reason = steps:QuestSkipped(id)
      if skipped and steps:QuestState(id) == "NOT_ACCEPTED" then
        local why = "Skipped"
        exceptions[#exceptions+1] = why .. ": " .. SCORPIO.Text.Name(steps.guide, "quest", id)
      end
    end
  end
  if #exceptions == 0 then return nil end
  if opts.any then
    for _, id in ipairs(action.args or {}) do
      if type(id) == "number" and steps:QuestState(id) ~= "NOT_ACCEPTED"
        and steps:ActionDone({verb=v, args={id}, opts={}}) then return nil end
    end
  end
  return table.concat(exceptions, "; ")
end

--- Lines to display for a step: action texts (with progress) and free text lines.
function UI:StepLines(step, dim, isCarried)
  local g = SCORPIO.Steps.guide
  local out = {nav={}}
  local prefix = Theme.Hex(dim and "dim" or "text")
  local suffix = "|r"
  local current = SCORPIO.Steps:Current()
  -- StepLines is called with dim=false for the current and pinned steps.
  local working = not dim or step == current or isCarried
  local history = travelHistory(step, working)
  -- the step's quoted title, else its `title:` property
  local title = step.title or SCORPIO.Steps.Prop(step, "title")
  if title then
    local role = "title"
    local active = {}
    for _, a in ipairs(step.actions or {}) do
      if not (a.when and not SCORPIO.Conditions.Eval(a.when)) then active[a.verb] = true end
    end
    -- Some quest objectives use complete rather than collect/kill; title text
    -- classifies their display only. It never changes objective completion.
    local upper = title:upper():gsub("^%s*%d+%.%s*", "")
    if active.turnin then role = "turnin"
    elseif active.accept then role = "accept"
    elseif active.kill or upper:match("^KILL%s") then role = "kill"
    elseif active.collect or upper:match("^COLLECT%s") then role = "collect"
    elseif not active.complete and (upper:match("^GO TO%s") or upper:match("^TRAVEL%s") or upper:match("^FOLLOW%s") or upper:match("^EXIT%s") or active.fly or active.hearth or active.taxi) then role = "travel" end
    local color = Theme.Hex(role)
    if history == "done" then
      out[#out + 1] = checkMark() .. Theme.Hex("completed") .. SCORPIO.Text.Render(title, g) .. "|r"
      out.nav[#out] = {completed=true}
    elseif history then
      local status = history == "manual" and "Passed manually: " or "Travel not recorded: "
      out[#out + 1] = Theme.Hex("dim") .. status .. SCORPIO.Text.Render(title, g) .. "|r"
    else
      out[#out + 1] = color .. SCORPIO.Text.Render(title, g) .. "|r"
    end
  end
  local dest = SCORPIO.Map and SCORPIO.Map.StepDestination and SCORPIO.Map.StepDestination(step, g)
  if dest then
    local raw = dest.action and dest.action.args[1]
    local name = SCORPIO.Map.ZoneName(dest.map, type(raw) == "string" and raw or nil)
    local verb = history and "Location: " or (SCORPIO.Map.IsLocalDestination(dest.map) and "Go to " or "Travel to ")
    local role = history == "done" and "completed" or (history and "dim" or "travel")
    local coords = history and role or "coordinates"
    out[#out + 1] = Theme.Hex(role) .. verb .. name .. " " ..
      Theme.Hex(coords) .. string.format("(%.2f, %.2f)", dest.x, dest.y) .. "|r"
    out.nav[#out]={displayed=dest, completed=history == "done"}
    if step == SCORPIO.Steps:Current() and SCORPIO.SmartTravel then
      local plan = SCORPIO.SmartTravel.Plan(dest)
      if plan and plan.leg then
        out[#out + 1] = Theme.Hex("title") .. " SmartTravel: " .. #plan.path .. " leg(s) remaining|r"
        out[#out + 1] = Theme.Hex("travel") .. plan.leg.text .. "|r"
        if plan.leg.x then
          out[#out + 1] = Theme.Hex("coordinates") .. string.format("Travel waypoint: %.2f, %.2f", plan.leg.x, plan.leg.y) .. "|r"
          out.nav[#out]={displayed={map=plan.leg.from,x=plan.leg.x,y=plan.leg.y}}
        end
        for i=2,math.min(#plan.path,3) do out[#out + 1] = Theme.Hex("dim") .. "Then: " .. plan.path[i].text .. "|r" end
      elseif plan and plan.unknown then
        out[#out + 1] = Theme.Hex("title") .. " SmartTravel: route not mapped; navigate manually.|r"
      end
    end
  end
  for _, a in ipairs(step.actions or {}) do
    if not (a.when and not SCORPIO.Conditions.Eval(a.when)) then
      local done
      if history and travelAction[a.verb] then
        if a.verb ~= "waypoint" and a.verb ~= "path" then done = history == "done" end
      elseif not working and travelAction[a.verb] then
        -- Rendering another step must not mark its waypoint reached or its flight done.
        if a.verb ~= "waypoint" and a.verb ~= "path" then done = false end
      else
        done = SCORPIO.Steps:ActionDone(a)
      end
      -- An optional goto counts for nothing, but a working step can show its reached tick.
      if working and done == nil and (a.verb == "goto" or a.verb == "waypoint") and ((SCORPIO.Steps.reached and SCORPIO.Steps.reached[a]) or (SCORPIO.Steps.passed and SCORPIO.Steps.passed[a])) then done = true end
      local exception = questException(a)
      if exception then done = false end
      local mark = done == true and checkMark() or (done == false and todoMark()) or "  "
      -- `no-checkbox`: the step's lines go without their done / to-do marks
      if SCORPIO.Steps.FlagOn(step, "no-checkbox") then mark = "  " end
      local text = a.text and a.text[1] and SCORPIO.Text.Render(a.text[1], g) or SCORPIO.Text.ActionText(a, g, step)
      if exception then
        if (a.verb == "accept" or a.verb == "turnin") and #(a.args or {}) > 1 then
          text = text .. " (" .. exception .. ")"
        else
          text = exception
        end
        mark = "  "
      end
      if not exception and a.verb == "complete" and a.text and a.text[1] then
        local done2, need = SCORPIO.Text.Progress(a)
        if need and need > 0 then text = string.format("%s (%d/%d)", text, done2 or 0, need) end
      end
      -- gotos and paths live on the map and arrow, gossip picks happen by themselves, and raw RXP lines
      -- (.itemStat, ...) mean nothing to the player: they only show when the guide gave them their own text.
      -- Waypoints are arrow-only and never listed.
      local silent = a.verb == "goto" or a.verb == "rxp" or a.verb == "path" or a.verb == "gossip" or a.verb == "reward"
      local firstLine=#out+1
      if a.verb == "waypoint" then -- luacheck: ignore (nothing to show)
      elseif not silent then
        local color = exception and Theme.Hex("warn") or (done == true and Theme.Hex("completed") or (a.verb == "turnin" and Theme.Hex("turnin") or prefix))
        out[#out + 1] = prefix .. mark .. color .. text .. suffix
      elseif a.text and a.text[1] then
        out[#out + 1] = prefix .. mark .. (done == true and Theme.Hex("completed") or prefix) .. SCORPIO.Text.Render(a.text[1], g) .. suffix
      end
      if a.verb ~= "waypoint" then
        local color = done == true and Theme.Hex("completed") or prefix
        for k = 2, #(a.text or {}) do out[#out + 1] = color .. "   " .. SCORPIO.Text.Render(a.text[k], g) .. suffix end
      end
      for k=firstLine,#out do out.nav[k]={action=a, completed=done == true} end
    end
  end
  for _, t in ipairs(step.texts or {}) do
    if not (t.when and not SCORPIO.Conditions.Eval(t.when)) then out[#out + 1] = prefix .. SCORPIO.Text.Render(t.text, g) .. suffix end
  end
  local note = SCORPIO.Steps.Prop(step, "note")
  if note then out[#out + 1] = Theme.Hex("note") .. "Field note: " .. SCORPIO.Text.Render(note, g) .. "|r" end
  if #out == 0 then out[1] = prefix .. "(see map)" .. suffix end
  return out
end

--- Put `lines` into the font strings; marks the layout dirty only when some text changed.
local function setLines(lines)
  frame.texts = frame.texts or {}
  frame.completedBg = frame.completedBg or {}
  for i, text in ipairs(lines) do
    local fs = frame.lines[i]
    if not fs then
      fs = frame.content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
      fs:SetJustifyH("LEFT")
      fs:SetWordWrap(true)
      Theme.Bind(fs,"SetTextColor","text")
      fs:SetPoint("TOPLEFT", i == 1 and frame.content or frame.lines[i - 1], i == 1 and "TOPLEFT" or "BOTTOMLEFT", i == 1 and 12 or 0, i == 1 and 0 or -2)
      frame.lines[i] = fs
    end
    if frame.texts[i] ~= text or i > (frame.shownLines or 0) then
      frame.texts[i] = text
      fs:SetText(text == "" and " " or text)
      fs:Show()
      frame.dirty = true
    end
    local nav = frame.lineNav and frame.lineNav[i]
    local bg = frame.completedBg[i]

    if nav and nav.completed then
      if not bg then
        bg = frame.content:CreateTexture(nil, "BACKGROUND", nil, 1)
        bg:SetPoint("TOPLEFT", fs, "TOPLEFT", -2, 0)
        bg:SetPoint("BOTTOMRIGHT", fs, "BOTTOMRIGHT", 0, 0)
        Theme.Texture(bg, "completedBackground")
        frame.completedBg[i] = bg
      end
      bg:Show()
    elseif bg then
      bg:Hide()
    end
  end

  for i = #lines + 1, frame.shownLines or 0 do
    frame.lines[i]:Hide()
    frame.texts[i] = nil
    if frame.completedBg[i] then frame.completedBg[i]:Hide() end
    frame.dirty = true
  end

  frame.shownLines = #lines
end

local function pinLabel() return Theme.Hex("note") .. "(on the way)|r " end

--- A pinned entry: the step's live lines, right-click ticks it off as in the list.
local function pinnedEntry(i)
  local e = frame.pinned.entries[i]
  if e then return e end
  e = CreateFrame("Button", nil, frame.pinned)
  e:RegisterForClicks("RightButtonUp")
  e.text = e:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  e.text:SetPoint("TOPLEFT")
  e.text:SetJustifyH("LEFT")
  e.text:SetWordWrap(true)
  e:SetScript("OnClick", function(self, button)
    if button == "RightButton" and self.step then SCORPIO.Steps:Dismiss(self.step) end
  end)
  e:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:SetText("On the way")
    GameTooltip:AddLine("Done as you go, alongside the current step. Right-click to tick it off.", 1, 1, 1, true)
    GameTooltip:Show()
  end)
  e:SetScript("OnLeave", function() GameTooltip:Hide() end)
  frame.pinned.entries[i] = e
  return e
end

--- Pin the carried steps above the step list, with their progress, at most about half the window high (the rest
--- are counted, and stay in the list); the list starts below them.
function UI:Pin(carried)
  if not frame then return end
  local p = frame.pinned
  local width = frame.scroll:GetWidth()
  local available = frame:GetHeight() - BODY_TOP - BODY_BOTTOM
  local maxHeight = math.max(0, math.min(available - 48, frame:GetHeight() * 0.45))
  local y, shown = 0, 0
  for i, s in ipairs(carried) do
    local e = pinnedEntry(i)
    local lines = self:StepLines(s, false)
    lines[1] = string.format(Theme.Hex("dim") .. "%d.|r %s%s", s.index, pinLabel(), lines[1] or "")
    e.text:SetWidth(width)
    e.text:SetText(table.concat(lines, "\n"))
    local h = e.text:GetStringHeight()
    -- Leave enough room for the active route and the overflow line.
    if y + h + 4 > maxHeight then break end
    e.step = s
    e:ClearAllPoints()
    e:SetPoint("TOPLEFT", p, "TOPLEFT", 0, -y)
    e:SetSize(width, h)
    e:Show()
    y, shown = y + h + 4, shown + 1
  end
  for i = shown + 1, #p.entries do p.entries[i]:Hide(); p.entries[i].step = nil end
  local rest = #carried - shown
  if rest > 0 then
    p.more:ClearAllPoints()
    p.more:SetPoint("TOPLEFT", p, "TOPLEFT", 0, -y)
    p.more:SetText(string.format("+%d more on the way, in the list below", rest))
    p.more:Show()
    y = y + p.more:GetStringHeight() + 4
  else
    p.more:Hide()
  end
  local offset = 0
  if shown > 0 then
    p:SetHeight(y - 4)
    p:Show()
    offset = y + 4
  else
    p:Hide()
  end
  if offset ~= frame.pinOffset then
    frame.pinOffset = offset
    frame.scroll:SetPoint("TOPLEFT", BODY_LEFT, -BODY_TOP - offset)
    frame.dirty = true -- the list's height changed: resize the scrollbar
  end
end

--- Fit the text to the current width and size the scrollbar to the content. Skipped when neither the text
--- nor the width changed, since a long guide has hundreds of lines.
function UI:Layout()
  if not frame then return end
  local width = frame.scroll:GetWidth()
  local view = math.max(1, frame.scroll:GetHeight())
  if not frame.dirty and width == frame.laidOutWidth and view == frame.laidOutHeight then return end
  frame.dirty = false
  frame.laidOutWidth = width
  frame.laidOutHeight = view
  frame.lineTop = frame.lineTop or {}
  local height = 0
  for i = 1, frame.shownLines or 0 do
    local fs = frame.lines[i]
    fs:SetWidth(math.max(1,width-12))
    if i > 1 then height = height + 2 end
    frame.lineTop[i] = height
    height = height + fs:GetStringHeight()
  end
  local lastStep = frame.lineStep and frame.lineStep[frame.shownLines or 0]
  local lastRange = lastStep and frame.stepRange and frame.stepRange[lastStep]

  if lastRange then
    local lastTop = frame.lineTop[lastRange[1]] or 0
    height = math.max(height, view + math.max(0, lastTop - 4))
  end

  frame.content:SetSize(width, math.max(height, 1))
  local range = math.max(0, height - view)
  local bar = frame.bar
  bar:SetMinMaxValues(0, range)
  if range > 0 then
    bar.thumb:SetHeight(math.max(16, bar:GetHeight() * view / height))
    bar:Show()
  else
    bar:Hide()
  end
  bar:SetValue(math.min(bar:GetValue(), range))
  frame.scroll:SetVerticalScroll(bar:GetValue())
end

-- Lines of steps other than the current one, rendered once per step change (they are dimmed and rarely
-- change, and a long guide would otherwise re-render hundreds of steps on every bag or quest event).
local otherSteps = {}
local previousActive = {}
local previousExceptions
local function exceptionSignature()
  local keys = {}
  for id, value in pairs(ScorpioPathfinderDB and ScorpioPathfinderDB.unavailableQuests or {}) do
    if value then keys[#keys+1] = "u" .. tostring(id) end
  end
  for id, value in pairs(SCORPIO.db and SCORPIO.db.skippedQuests or {}) do
    if value then keys[#keys+1] = "s" .. tostring(id) end
  end
  table.sort(keys)
  return table.concat(keys, ",")
end


--- The whole guide: every step this character sees, past and future dimmed, the current one and the steps
--- carried alongside it highlighted. Returns the lines, the first and last line of the current step, the step
--- index of every line (nil for spacers) and each step's { first, last } line.
function UI:GuideLines(g, cur)
  local signature = exceptionSignature()
  if signature ~= previousExceptions then
    otherSteps = {}
    previousExceptions = signature
  end
  local lines, first, last = {}, 1, 1
  local lineStep, stepRange, lineNav = {}, {}, {}
  local carried = {}
  for _, s in ipairs(SCORPIO.Steps:Carried()) do carried[s] = true end
  local active = {}
  for _, q in ipairs(SCORPIO.API.QuestLog()) do active[q.id] = true end
  local function live(s)
    if math.abs(s.index-cur.index) <= 20 then return true end
    for _, a in ipairs(s.actions or {}) do
      if a.verb == "complete" or a.verb == "accept" or a.verb == "turnin" then
        local id = a.args and a.args[1]
        if active[id] or previousActive[id] then return true end
      end
    end
    return false
  end
  for _, s in ipairs(g.steps) do
    if s == cur or SCORPIO.Steps:Visible(s) then
      if #lines > 0 then lines[#lines + 1] = "" end
      local isCur = s == cur
      local sl
      if isCur then
        -- the current step is rendered every time: its progress changes
        sl = self:StepLines(s, false)
        if SCORPIO.Steps.FlagOn(s, "optional") then sl[1] = Theme.Hex("dim") .. "(optional)|r " .. (sl[1] or "") end
      else
        sl = otherSteps[s]
        if not sl or live(s) then
          sl = self:StepLines(s, true, carried[s])
          otherSteps[s] = sl
        end
        -- a carried step shows live in the pinned area; here it is only marked where it sits in the guide
        if carried[s] then
          sl = { nav=sl.nav, pinLabel() .. (sl[1] or ""), unpack(sl, 2) }
        end
      end
      local from = #lines + 1
      for k, l in ipairs(sl) do
        lines[#lines + 1] = k == 1 and string.format(Theme.Hex(isCur and "progress" or "dim") .. "%d.|r %s", s.index, l) or l
        lineStep[#lines] = s.index
        lineNav[#lines] = sl.nav and sl.nav[k]
      end
      stepRange[s.index] = { from, #lines }
      if isCur then first, last = from, #lines end
    end
  end
  previousActive = active
  return lines, first, last, lineStep, stepRange, lineNav
end

--- The index of the step under the mouse in the step list, or nil (spacer, past the end, no guide).
function UI:StepAtCursor()
  if not frame or not frame.lineStep or not frame.lineTop then return nil end
  local _, cy = GetCursorPosition()
  local top = frame.content:GetTop()
  if not cy or not top then return nil end
  local offset = top - cy / frame.content:GetEffectiveScale()
  if offset < 0 then return nil end
  local line
  for i = 1, frame.shownLines or 0 do
    if frame.lineTop[i] > offset then break end
    line = i
  end
  if line and offset > frame.lineTop[line] + frame.lines[line]:GetStringHeight() + 2 then return nil end
  return line and frame.lineStep[line], line
end

function UI:DestinationsAtLine(line)
  local g=SCORPIO.Steps.guide
  local s=line and g and frame.lineStep and g.steps[frame.lineStep[line] or 0]
  if not s then return {} end
  local nav=frame.lineNav and frame.lineNav[line] or {}
  return SCORPIO.Map.LineDestinations(s,g,frame.texts[line],nav.action,nav.displayed)
end

--- The carried step with this index, or nil.
function UI:CarriedStep(i)
  for _, s in ipairs(SCORPIO.Steps:Carried()) do
    if s.index == i then return s end
  end
  return nil
end

--- The leveling pace line (setting `showPace`).
function UI:UpdatePace()
  if not frame or not frame.pace then return end
  local g = SCORPIO.Steps.guide
  local category = g and SCORPIO.GuideCategories and SCORPIO.GuideCategories[g.id]
  local leveling = not category or category == "starting" or category == "leveling"
  frame.pace:SetText(leveling and SCORPIO.db.settings.showPace and SCORPIO.Pace and SCORPIO.Pace:Text() or "")
end

function UI:Refresh(forceAlign)
  if not frame or not frame:IsShown() then return end
  self:UpdatePace()
  local steps = SCORPIO.Steps
  local g = steps.guide
  local cur = steps:Current()
  if not g or not cur then
    self:Pin({})
    frame.title:SetText("Scorpio Pathfinder")
    frame.counter:SetText("")
    frame.progressFraction = 0
    updateProgress()
    frame.curBg:Hide()
    frame.curRail:Hide()
    for _, bg in ipairs(frame.carryBg or {}) do bg:Hide() end
    frame.lineStep, frame.stepRange, frame.lineNav = {}, {}, {}
    setLines({ "No guide loaded. /sp list" })
    self:Layout()
    return
  end
   frame.title:SetText(g.title or g.id)

  if steps:AtEnd() and #steps:Carried() == 0 then
    local _, nextGuide = SCORPIO:NextGuide(g)

    frame.counter:SetText("100%")
    frame.progressFraction = 1
    updateProgress()

    self:Pin({})
    frame.curBg:Hide()
    frame.curRail:Hide()
    frame.hoverBg:Hide()

    for _, bg in ipairs(frame.carryBg or {}) do
      bg:Hide()
    end

    frame.lineStep, frame.stepRange, frame.lineNav = {}, {}, {}
    frame.step = nil

    local lines = {
      Theme.Hex("completed") .. "GUIDE COMPLETED|r",
      "",
      Theme.Hex("title") .. (g.title or g.id) .. "|r",
      "",
      "You have reached the end of this guide.",
      ""
    }

    if nextGuide then
      lines[#lines + 1] = Theme.Hex("travel") .. "Next Guide:|r"
      lines[#lines + 1] = nextGuide.title or nextGuide.id
      lines[#lines + 1] = ""
    end

    lines[#lines + 1] = "Click Guides to continue your adventure."

    setLines(lines)
    self:Layout()
    frame.bar:SetValue(0)
    frame.scroll:SetVerticalScroll(0)
    return
  end

  frame.counter:SetText(string.format("%d/%d", cur.index, #g.steps))
  frame.progressFraction = math.min(1, math.max(0, (cur.index - 1) / math.max(1, #g.steps)))
  updateProgress()
  local newStep = forceAlign or frame.step ~= cur
local previousOffset = frame.currentStepOffset
  if newStep then frame.step = cur; otherSteps = {}; if coordinateMenu then coordinateMenu:Hide() end end
  local lines, first, last
  lines, first, last, frame.lineStep, frame.stepRange, frame.lineNav = self:GuideLines(g, cur)
  setLines(lines)
  -- a faint band behind the current step
  frame.curBg:ClearAllPoints()
  frame.curBg:SetPoint("TOPLEFT", frame.lines[first], "TOPLEFT", -4, 2)
  frame.curBg:SetPoint("BOTTOMRIGHT", frame.lines[last], "BOTTOMRIGHT", 0, -2)
  frame.curBg:Show()
  frame.curRail:ClearAllPoints()
  frame.curRail:SetPoint("TOPRIGHT",frame.lines[first],"TOPLEFT",-9,2)
  frame.curRail:SetPoint("BOTTOMRIGHT",frame.lines[last],"BOTTOMLEFT",-9,-2)
  frame.curRail:SetWidth(3)
  frame.curRail:Show()
  -- a fainter band behind each step carried alongside the current one
  frame.carryBg = frame.carryBg or {}
  local nb = 0
  for _, s in ipairs(steps:Carried()) do
    local range = frame.stepRange[s.index]
    if range then
      nb = nb + 1
      local bg = frame.carryBg[nb]
      if not bg then
        bg = frame.content:CreateTexture(nil, "BACKGROUND")
        Theme.Texture(bg,"highlight",0.04)
        frame.carryBg[nb] = bg
      end
      bg:ClearAllPoints()
      bg:SetPoint("TOPLEFT", frame.lines[range[1]], "TOPLEFT", -4, 2)
      bg:SetPoint("BOTTOMRIGHT", frame.lines[range[2]], "BOTTOMRIGHT", 0, -2)
      bg:Show()
    end
  end
  for k = nb + 1, #frame.carryBg do frame.carryBg[k]:Hide() end
  self:Pin(steps:Carried())
  self:Layout()
  frame.content.hovered = nil -- recompute the hover band against the new lines
  -- a new step scrolls to the top of the view; progress updates on the same step keep the scroll position
  local currentOffset = frame.lineTop[first] or 0
local _, maximum = frame.bar:GetMinMaxValues()

if newStep then
    local offset = math.min(maximum,
        math.max(0, currentOffset - 4))

    frame.bar:SetValue(offset)
    frame.scroll:SetVerticalScroll(offset)

elseif previousOffset and previousOffset ~= currentOffset then
    local offset = frame.bar:GetValue()
        + currentOffset - previousOffset

    offset = math.min(maximum, math.max(0, offset))

    frame.bar:SetValue(offset)
    frame.scroll:SetVerticalScroll(offset)
end

frame.currentStepOffset = currentOffset
end

-- Show/Hide are the user's choice and are remembered per character; startup goes through Restore.
function UI:Show()
  SCORPIO.db.settings.hidden = false
  if not frame then build() end
  frame:Show()
  self:Refresh()
end
function UI:Hide()
  SCORPIO.db.settings.hidden = true
  if frame then frame:Hide() end
  if coordinateMenu then coordinateMenu:Hide() end
end
function UI:Restore()
  if not SCORPIO.db.settings.hidden then self:Show() end
end
function UI:Toggle()
  if frame and frame:IsShown() then self:Hide() else self:Show() end
end

-- Categorized guide library. Only compatible guides are shown by default.
local LIST_ROWS = 12
local list
local function guideCategory(g)
  local category = SCORPIO.GuideCategories and SCORPIO.GuideCategories[g.id]
  if category then return category end
  local lo, hi = g.levels and g.levels[1], g.levels and g.levels[2]
  if (g.title or ""):lower():find("starter",1,true) or (lo == 1 and hi and hi <= 20) then return "starting" end
  return "leveling"
end
-- Only one auxiliary window may be open at a time.
function UI:CloseAuxiliary(except)
  if except ~= "library" and list then
    list.search:ClearFocus()
    list:Hide()
  end
  if except ~= "sync" and syncPanel then
    syncPanel:SetScript("OnUpdate", nil)
    syncPanel:Hide()
  end
  local settings = SCORPIO.Settings and SCORPIO.Settings.panel or _G.ScorpioPathfinderSettings
  if except ~= "settings" and settings then settings:Hide() end
end

local function solidPanel(panel)
  local bg = panel:CreateTexture(nil, "BACKGROUND", nil, -7)
  bg:SetPoint("TOPLEFT", 4, -4)
  bg:SetPoint("BOTTOMRIGHT", -4, 4)
  Theme.Texture(bg,"background")
  decorate(panel)
end

local function paintLibraryButton(b, selected, hover)
  b.selected = selected
  Theme.Texture(b.bg, selected and "highlight" or "button", selected and 1 or 0.9)
  for _, t in ipairs(b.caps) do
    t:SetAlpha(selected and 0.64 or 0.87)
    if selected or hover then t:SetVertexColor(1,0.93,0.78)
    else t:SetVertexColor(0.82,0.77,0.70) end
  end
end
local function libraryButtonSkin(b)
  b.bg=b:CreateTexture(nil,"BACKGROUND"); b.bg:SetAllPoints()
  local left=art(b,"button","ARTWORK"); left:SetPoint("TOPLEFT"); left:SetPoint("BOTTOMLEFT"); left:SetWidth(12); left:SetTexCoord(0,0.125,0,1)
  local right=art(b,"button","ARTWORK"); right:SetPoint("TOPRIGHT"); right:SetPoint("BOTTOMRIGHT"); right:SetWidth(12); right:SetTexCoord(0.875,1,0,1)
  local middle=art(b,"button","ARTWORK"); middle:SetPoint("TOPLEFT",left,"TOPRIGHT"); middle:SetPoint("BOTTOMRIGHT",right,"BOTTOMLEFT"); middle:SetTexCoord(0.125,0.875,0,1)
  b.caps={left,middle,right}
  paintLibraryButton(b,false,false)
  b:SetScript("OnEnter",function(self) paintLibraryButton(self,self.selected,true) end)
  b:SetScript("OnLeave",function(self) paintLibraryButton(self,self.selected,false) end)
end

local function bounds(g) return g.levels and g.levels[1] or 999, g.levels and g.levels[2] or 999 end
local function fillGuideList()
  local total = #list.ordered
  list.offset = math.max(0, math.min(list.offset, total - LIST_ROWS))
  for i = 1, LIST_ROWS do
    local b = list.buttons[i]
    local id = list.ordered[list.offset+i]
    if not id then b:Hide() else
      local g = SCORPIO.guides[id]
      local lo, hi = bounds(g)
      local ok, why = SCORPIO:GuideApplies(g)
      local color = Theme.Hex(id == SCORPIO.db.currentGuide and "title" or not ok and "dim" or "text")
      local range = lo == 999 and "" or (lo == hi and tostring(lo) or lo.."-"..hi)
      b.text:SetText(color..(g.title or id):gsub("%s*%(%d+%s*%-%s*%d+%)$", ""):gsub("%s*%(Level %d+%)$", "").."|r"..(not ok and " |cFF89919B("..tostring(why)..")|r" or ""))
      b.range:SetText(range)
      paintLibraryButton(b,id == SCORPIO.db.currentGuide,false)
      b:SetScript("OnClick", function() if ok then SCORPIO.Steps:Load(id,nil,true); UI:CloseAuxiliary() end end)
      b:Show()
    end
  end
  list.footer:SetText(total == 0 and "No matching guides" or string.format("%d-%d of %d   |   Mouse wheel to scroll", list.offset+1,math.min(total,list.offset+LIST_ROWS),total))
end
function UI:RefreshTheme()
  otherSteps = {}
  self:Refresh()
  if list and list:IsShown() then fillGuideList() end
end
local function refreshLibrary()
  local p = SCORPIO.Player.state
  for key, tab in pairs(list.tabs) do
    paintLibraryButton(tab,key == list.category,false)
  end
  local q = (list.search:GetText() or ""):lower()
  list.ordered = {}
  for _, id in ipairs(SCORPIO.guideOrder) do
    local g = SCORPIO.guides[id]
    local lo,hi = bounds(g)
    local kind = guideCategory(g)
    local ok = SCORPIO:GuideApplies(g)
    local cat = list.category
    if (ok or cat == "all") and (cat == "all" or cat == kind or cat == "recommended" and (kind == "starting" or kind == "leveling") and p.level >= lo and p.level <= hi) and (q == "" or (g.title or id):lower():find(q,1,true)) then
      table.insert(list.ordered,id)
    end
  end
  table.sort(list.ordered,function(a,b)
    local ga,gb=SCORPIO.guides[a],SCORPIO.guides[b]
    local ac = a:match("^[ah]%-%d%d[a-z]?%-")
    local bc = b:match("^[ah]%-%d%d[a-z]?%-")
    if ac and bc then
      if ac ~= bc then return ac < bc end
      return a < b
    end
    if ac ~= bc then return ac ~= nil end
    local al,ah=bounds(ga); local bl,bh=bounds(gb)
    if al ~= bl then return al < bl end
    if ah ~= bh then return ah < bh end
    return a < b
  end)
  list.offset=0
  list.subtitle:SetText((p.faction or ""):upper().."  |  Level "..tostring(p.level).."  |  "..#list.ordered.." guides")
  fillGuideList()
end
function UI:ToggleGuideList()
  if list and list:IsShown() then list.search:ClearFocus(); list:Hide(); return end
  self:CloseAuxiliary("library")
  if not list then
    list=CreateFrame("Frame","ScorpioPathfinderGuideList",UIParent,BackdropTemplateMixin and "BackdropTemplate" or nil)
    list:SetSize(490,475); list:SetPoint("CENTER",UIParent,"CENTER",0,0); list:SetClampedToScreen(true); list:SetFrameStrata("DIALOG")
    list:EnableMouse(true); list:SetMovable(true); list:RegisterForDrag("LeftButton")
    list:SetScript("OnDragStart",function(self) self:StartMoving() end); list:SetScript("OnDragStop",function(self) self:StopMovingOrSizing() end)
    if list.SetBackdrop then
      list:SetBackdrop({bgFile="Interface\\Tooltips\\UI-Tooltip-Background",edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",tile=true,tileSize=16,edgeSize=12,insets={left=3,right=3,top=3,bottom=3}})
      Theme.Backdrop(list)
    end
    solidPanel(list)
    local header=list:CreateTexture(nil,"ARTWORK");header:SetPoint("TOPLEFT",5,-5);header:SetPoint("TOPRIGHT",-5,-5);header:SetHeight(48);Theme.Texture(header,"header")
    local logo=list:CreateTexture(nil,"OVERLAY");logo:SetSize(38,38);logo:SetPoint("TOPLEFT",11,-10);logo:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\scorpio64")
    local title=list:CreateFontString(nil,"OVERLAY","GameFontHighlight");title:SetPoint("TOPLEFT",58,-12);title:SetText("SCORPIO / ROUTE ATLAS");Theme.Bind(title,"SetTextColor","progress")
    list.subtitle=list:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall");list.subtitle:SetPoint("TOPLEFT",58,-31)
    local close=flatButton(list,"X");close:SetSize(25,23);close:SetPoint("TOPRIGHT",-10,-10);close:SetScript("OnClick",function() list:Hide() end)
    local tabs={{"Recommended","recommended"},{"Starting","starting"},{"Leveling","leveling"},{"All Guides","all"}}
    local extras = {dungeons="Dungeons",prof="Professions",reputation="Reputation",farming="Gold & Farm |cFFFFAA00[Beta]|r",achievements="Achievements",collectibles="Collectibles",shared="Shared"}
    local present = {}
    for _,id in ipairs(SCORPIO.guideOrder) do local k=guideCategory(SCORPIO.guides[id]); if k~="starting" and k~="leveling" then present[k]=true end end
    local keys={}; for k in pairs(present) do keys[#keys+1]=k end; table.sort(keys)
    for _,k in ipairs(keys) do tabs[#tabs+1]={extras[k] or (k:sub(1,1):upper()..k:sub(2)),k} end
    local extraHeight=math.max(0,math.ceil(#tabs/4)-1)*30
    list:SetHeight(475+extraHeight)
    list.tabs={}
    for i,t in ipairs(tabs) do
      local key=t[2]
      local b=CreateFrame("Button",nil,list)
      b:SetSize(113,25);b:SetPoint("TOPLEFT",12+((i-1)%4)*117,-60-math.floor((i-1)/4)*30)
      libraryButtonSkin(b)
      local txt=b:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall");txt:SetPoint("CENTER",b,"CENTER",0,0);txt:SetText(t[1]);Theme.Bind(txt,"SetTextColor","text")
      b:SetScript("OnClick",function() list.category=key;refreshLibrary() end)
      list.tabs[key]=b
    end
    local label=list:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall");label:SetPoint("TOPLEFT",13,-95-extraHeight);label:SetText("Search:")
    list.search=CreateFrame("EditBox",nil,list,"InputBoxTemplate");list.search:SetSize(390,23);list.search:SetPoint("TOPLEFT",75,-89-extraHeight);list.search:SetAutoFocus(false)
    list.search:SetScript("OnEscapePressed",function(self) self:ClearFocus() end)
    list.search:SetScript("OnEnterPressed",function(self) self:ClearFocus() end)
    list.buttons={};list.ordered={};list.offset=0;list.category="recommended"
    for i=1,LIST_ROWS do
      local b=CreateFrame("Button",nil,list);b:SetSize(464,25);b:SetPoint("TOPLEFT",13,-119-extraHeight-(i-1)*27)
      libraryButtonSkin(b)
      b.text=b:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall");b.text:SetPoint("LEFT",16,0);b.text:SetWidth(382);b.text:SetJustifyH("LEFT");b.text:SetWordWrap(false)
      b.range=b:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall");b.range:SetPoint("RIGHT",-16,0);Theme.Bind(b.range,"SetTextColor","progress")
      b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight","ADD");list.buttons[i]=b
    end
    list.footer=list:CreateFontString(nil,"OVERLAY","GameFontHighlightSmall");list.footer:SetPoint("BOTTOMLEFT",13,12)
    list:EnableMouseWheel(true);list:SetScript("OnMouseWheel",function(_,delta) list.offset=list.offset-delta*3;fillGuideList() end)
    list.search:SetScript("OnTextChanged",function() refreshLibrary() end)
  end
  SCORPIO.Player:Refresh(true)
  list.category="recommended";list.search:SetText("");refreshLibrary();list:Show()
end

-- Smart Sync uses existing frame/texture methods; never applies a suggestion automatically.
function UI:ShowSmartSync(mode)
  self:CloseAuxiliary("sync")
  if mode==true then mode="catchup" elseif mode==false then mode="local" end
  if not syncPanel then
    local f = CreateFrame("Frame", "ScorpioPathfinderSync", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    syncPanel = f
    f:SetSize(500,485); f:SetPoint("CENTER",UIParent,"CENTER",0,0); f:SetFrameStrata("DIALOG")
    f:SetClampedToScreen(true); f:SetMovable(true); f:EnableMouse(true); f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart",function(self) self:StartMoving() end)
    f:SetScript("OnDragStop",function(self) self:StopMovingOrSizing() end)
    if f.SetBackdrop then
      f:SetBackdrop({bgFile="Interface\\Tooltips\\UI-Tooltip-Background",edgeFile="Interface\\Tooltips\\UI-Tooltip-Border",tile=true,tileSize=16,edgeSize=12,insets={left=3,right=3,top=3,bottom=3}})
      Theme.Backdrop(f)
    end
    solidPanel(f)
    local head=f:CreateTexture(nil,"ARTWORK");head:SetPoint("TOPLEFT",5,-5);head:SetPoint("TOPRIGHT",-5,-5);head:SetHeight(48);Theme.Texture(head,"header")
    local logo=f:CreateTexture(nil,"OVERLAY");logo:SetSize(38,38);logo:SetPoint("TOPLEFT",11,-10);logo:SetTexture("Interface\\AddOns\\ScorpioPathfinder\\textures\\scorpio64")
    local function text(parent,font,x,y,width)
      local t=parent:CreateFontString(nil,"OVERLAY",font);t:SetPoint("TOPLEFT",x,y);t:SetWidth(width);t:SetJustifyH("LEFT");t:SetWordWrap(true);return t
    end
    local title=text(f,"GameFontHighlight",58,-12,360); title:SetText("SCORPIO / ROUTE FINDER"); Theme.Bind(title,"SetTextColor","progress")
    f.context=text(f,"GameFontHighlightSmall",58,-32,390)
    local close=flatButton(f,"X");close:SetSize(25,23);close:SetPoint("TOPRIGHT",-10,-10);close:SetScript("OnClick",function() f:SetScript("OnUpdate",nil);f:Hide() end)
    f.message=text(f,"GameFontHighlightSmall",14,-94,470)
    f.scanTrack=f:CreateTexture(nil,"ARTWORK");f.scanTrack:SetPoint("TOPLEFT",14,-114);f.scanTrack:SetSize(472,5);f.scanTrack:SetColorTexture(0.25,0.29,0.34,1)
    f.scanFill=f:CreateTexture(nil,"OVERLAY");f.scanFill:SetPoint("TOPLEFT",f.scanTrack,"TOPLEFT",0,0);f.scanFill:SetSize(1,5);Theme.Texture(f.scanFill,"progress")
    f.rows={}
    for i=1,3 do
      local b=CreateFrame("Button",nil,f);b:SetSize(472,99);b:SetPoint("TOPLEFT",14,-130-(i-1)*104)
      local bg=b:CreateTexture(nil,"BACKGROUND");bg:SetAllPoints();Theme.Texture(bg,"header")
      b.rank=text(b,"GameFontHighlightSmall",9,-6,454)
      b.title=text(b,"GameFontHighlight",9,-21,454)
      b.detail=text(b,"GameFontHighlightSmall",9,-40,454)
      b.reason=text(b,"GameFontHighlightSmall",9,-65,454)
      b.stats=text(b,"GameFontHighlightSmall",9,-81,454)
      b:SetScript("OnEnter",function() Theme.Texture(bg,"highlight",0.45) end)
      b:SetScript("OnLeave",function() Theme.Texture(bg,"header") end)
      f.rows[i]=b
    end
    local scan=flatButton(f,"Scan again");scan:SetSize(100,24);scan:SetPoint("BOTTOMLEFT",14,10);scan:SetScript("OnClick",function() UI:ShowSmartSync(f.mode) end)
    f.resume=flatButton(f,"Resume Guide");f.resume:SetSize(120,24);f.resume:SetPoint("BOTTOMRIGHT",-14,10)
    f.resume:SetScript("OnClick",function()
      local c=f.results and f.results[1]
      if c then
        if SCORPIO.SmartSync:Choose(c) then UI:CloseAuxiliary() else UI:ShowSmartSync(f.mode) end
      end
    end)
    f.alternatives=flatButton(f,"Show alternatives");f.alternatives:SetSize(164,24);f.alternatives:SetPoint("BOTTOM",0,10)
    f.alternatives:SetScript("OnClick",function()
      f.expanded=not f.expanded
      if f.render then f.render(f.results or {}) end
    end)
    f.resume:Hide();f.alternatives:Hide()
    f.modeButtons={}
    for i,entry in ipairs({{"local","Local Questing"},{"explorer","Explorer"},{"catchup","Smart Catch-Up"}}) do
      local key=entry[1]
      local b=flatButton(f,entry[2]);b:SetSize(150,24);b:SetPoint("TOPLEFT",14+(i-1)*161,-61)
      b:SetScript("OnClick",function() UI:ShowSmartSync(key) end)
      f.modeButtons[key]=b
    end
  end
  local f=syncPanel
  f.mode=mode or "catchup"
  f.expanded=false;f.results=nil;f.render=nil
  f.resume:Hide();f.alternatives:Hide()
  f:SetHeight(f.mode=="catchup" and 290 or 485)
  for key,b in pairs(f.modeButtons) do b.labelText:SetTextColor(key==f.mode and 1 or 0.72,key==f.mode and 0.82 or 0.76,key==f.mode and 0.45 or 0.82) end
  f:SetScript("OnUpdate",nil)
  for _,b in ipairs(f.rows) do b:Hide() end
  f.message:SetText("Scanning compatible guides and quest history...")
  f.scanFill:SetWidth(1)
  f:Show()
  local worker=coroutine.create(function()
    return SCORPIO.SmartSync:Find(f.mode,function(n,total)
      f.scanFill:SetWidth(math.max(1,472*n/math.max(1,total)))
      f.message:SetText("Scanning guide library: "..n.." / "..total)
      if n%4==0 then coroutine.yield() end
    end)
  end)
  local function render(results)
  f.results=results
  local catchup=f.mode=="catchup"
  local showAll=not catchup or f.expanded
  f:SetHeight(showAll and 485 or 290)
  if catchup and #results>0 then f.resume:Show() else f.resume:Hide() end
  if catchup and #results>1 then
    f.alternatives.labelText:SetText(f.expanded and "Hide alternatives" or "Show alternatives")
    f.alternatives:Show()
  else f.alternatives:Hide() end
  local p=SCORPIO.Player.state
  local count, source = SCORPIO.API.QuestHistoryStatus()
  f.context:SetText((p.faction or ""):upper().." | Level "..p.level.." | "..(p.zone or "").." | History: "..((source == "full quest history" or source == "legacy quest history") and tostring(count) or "individual checks"))
  f.message:SetText(#results>0 and (f.mode=="catchup" and "Catch-up: best route match from current quest progress." or (f.mode=="explorer" and "Explorer: missed quests in this zone." or "Local questing: nearby matches.")) or (f.mode=="catchup" and "No reliable quest match found." or "No local match found. Try Smart Catch-Up or browse guides."))
  for i,b in ipairs(f.rows) do
    local c=results[i]
    if c and (i==1 or showAll) then
      b.rank:SetText((i==1 and "|cFF9BE3A9" or "|cFFD9B371")..c.rank.."|r")
      b.stats:SetText(string.format("Guide: %d done | %d active | %d not recorded",c.stats.done,c.stats.active,c.stats.remaining)..(catchup and c.cluster and (" | Route: "..c.cluster) or ""))
      b.title:SetText("|cFFE3BC78"..c.title.." |r - Step "..c.index)
      b.detail:SetText(c.objective)
      b.reason:SetText((c.active and "|cFF9BE3A9" or "|cFFFFD78B")..c.reason.."|r"..(c.zone and " | "..c.zone or ""))
      b:SetScript("OnClick",function() if SCORPIO.SmartSync:Choose(c) then UI:CloseAuxiliary() else UI:ShowSmartSync(f.mode) end end)
      b:Show()
    else b:Hide() end
  end
  f.scanFill:SetWidth(472)
  end
  f.render=render
  f:SetScript("OnUpdate",function()
    if not f:IsShown() then f:SetScript("OnUpdate",nil);return end
    local ok,results=coroutine.resume(worker)
    if not ok then
      f:SetScript("OnUpdate",nil)
      f.message:SetText("Scan failed: "..tostring(results))
    elseif coroutine.status(worker)=="dead" then
      f:SetScript("OnUpdate",nil)
      render(results)
    end
  end)
end

-- Settings.lua loads after UI.lua. Install the hook after addon initialization.
local auxiliaryHook = CreateFrame("Frame")
auxiliaryHook:RegisterEvent("ADDON_LOADED")
auxiliaryHook:SetScript("OnEvent", function(self, _, name)
  if name ~= "ScorpioPathfinder" then return end
  self:UnregisterEvent("ADDON_LOADED")
  if SCORPIO.Settings and SCORPIO.Settings.Show then
    hooksecurefunc(SCORPIO.Settings, "Show", function() UI:CloseAuxiliary("settings") end)
  end
end)
