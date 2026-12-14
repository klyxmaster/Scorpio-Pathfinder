local _, C = ...
local S = ScorpioPathfinder
local T, A = S.Steps, S.API
local active, saved, progress, offered, turned, last, announced
local offers={}
local menu, page, rows = nil, 1, {}
local fields = {"guide","index","hold","carried","reached","passed","reachedStep","seeded"}
local function say(msg) S.Print("%s",msg) end
local function options()
  ScorpioClassOptions = ScorpioClassOptions or {}
  return ScorpioClassOptions
end
local function player()
  local p = S.Player.state
  if S.started and S.db and p.game == "forever" then return p end
end
local function race(p)
  if p.race=="skyborne" or p.race=="skyborn" then
    return p.faction=="alliance" and "skyborneA" or "skyborneH"
  end
  return p.race
end
local function contains(list,id)
  for _,v in ipairs(list or {}) do if v==id then return true end end
end
local function location(q,p)
  if q.alternate and q.alternate.faction==p.faction then return q.alternate end
  return q
end
local function status(q,p,log)
  if not q or q.class~=p.class then return end
  if turned==q.id then return end
  if log[q.id] or A.QuestOnLog(q.id) then return 1 end
  if A.QuestCompleted(q.id) then return end
  if q.group then return end
  if offered==q.id or offers[q.id] then return 2 end
  if q.live or q.level>p.level or not q.races:find(" "..race(p).." ",1,true) then return end
  if T:QuestSkipped(q.id) then return end
  if q.prev>0 and q.prev~=turned and not A.QuestCompleted(q.prev) then return end
  for _,id in ipairs(q.others) do
    if log[id] or id==turned or A.QuestCompleted(id) then return end
  end
  if last and contains(last.links,q.id) then return 3 end
  return 4
end
local function logIds()
  local log={}
  for _,q in ipairs(A.QuestLog()) do if q.id then log[q.id]=true end end
  return log
end
local function list()
  local p=player()
  local out={}
  if not p then return out end
  local log=logIds()
  local map=A.PlayerPosition()
  for id,q in pairs(C.quests) do
    if q.class==p.class then
      local rank=status(q,p,log)
      if rank then
        local nearby=map and S.ZONES[location(q,p).zone:lower()]==map
        out[#out+1]={q=q,rank=rank,nearby=nearby or false}
      end
    end
  end
  table.sort(out,function(a,b)
    if a.rank~=b.rank then return a.rank<b.rank end
    if a.nearby~=b.nearby then return a.nearby end
    if a.q.level~=b.q.level then return a.q.level>b.q.level end
    return a.q.id<b.q.id
  end)
  return out
end
C.List=list
local updateButton
local function refresh()
  if updateButton then updateButton() end
  for _,part in ipairs({"UI","Map","Target","ItemButton"}) do
    if S[part] and S[part].Refresh then S[part]:Refresh(true) end
  end
end
local show, attach
local lastEvent="none"
local function back(finished)
  if not active then return end
  local old=active
  for _,key in ipairs(fields) do T[key]=saved[key] end
  active,saved,progress=nil,nil,nil
  if menu then menu:Hide() end
  if finished then last=old end
  refresh()
  say("Returned to "..(T.guide.title or T.guide.id)..", step "..T.index..".")
  if finished then
    for _,entry in ipairs(list()) do
      if contains(old.links,entry.q.id) then
        say("Check for "..entry.q.name.." (#"..entry.q.id.."). Choose it under Class Quests to continue.")
        break
      end
    end
  end
end
local function liveObjectives(id)
  if not C_QuestLog or not C_QuestLog.GetQuestObjectives then return end
  local live=C_QuestLog.GetQuestObjectives(id)
  if type(live)~="table" or #live==0 or progress.count==#live then return end
  local step=T.guide.steps[2]
  local actions={}
  for _,a in ipairs(step.actions) do
    if a.verb~="complete" then actions[#actions+1]=a end
  end
  for i=1,#live do
    actions[#actions+1]={verb="complete",args={id},opts={objective=i}}
  end
  step.actions=actions
  progress.count=#live
end
local function update()
  local id=active.id
  if A.QuestCompleted(id) then back(true) return end
  if A.QuestOnLog(id) then
    progress.accepted=true
    liveObjectives(id)
    T.index=A.QuestReady(id) and 3 or 2
  elseif progress.accepted then
    say("Quest left your log. Check the NPC for a follow-up.")
    back(false)
    return
  else T.index=1 end
  progress.index=T.index
  refresh()
end
local function open(id)
  local p=player()
  local q=C.quests[id]
  if not p or not T.guide or not T:Current() then say("Load a Forever route first.") return end
  local log=logIds()
  if q and A.QuestOnLog(id) then log[id]=true end
  if not status(q,p,log) then say("No matching class quest. Check the NPC or your log.") return end
  if S.db.settings.hidden then say("Show the Pathfinder window first with /sp show.") return end
  local g,errors=S.Import.Build(location(q,p).source)
  if not g or not g[1] or #g[1].steps~=3 then say(errors and errors[1] or "Cannot open this branch.") return end
  -- Match the runtime fields set by Core.Register without registering a route.
  g[1].stepsById={}
  for index,step in ipairs(g[1].steps) do
    step.index=index
    g[1].stepsById[step.id]=step
  end
  if menu then menu:Hide() end
  if not active then
    saved={}
    for _,key in ipairs(fields) do saved[key]=T[key] end
  end
  for _,key in ipairs(fields) do T[key]=nil end
  active,progress=q,{index=1,done={}}
  T.guide,T.index=g[1],1
  say("Following "..q.name..". Click Main Guide to return early.")
  update()
end
C.Open=open
C.Back=back
local function guard(t,key,handler)
  if not t or type(t[key])~="function" then return end
  local original=t[key]
  t[key]=function(...)
    if active then
      if handler then return handler(...) end
      return
    end
    return original(...)
  end
end
guard(T,"Progress",function() return progress end)
guard(T,"Update",update)
guard(T,"Active",function() return {} end)
guard(T,"Carried",function() return {} end)
guard(T,"Upcoming",function() return {} end)
for _,key in ipairs({"Load","Reset","SyncTo","CatchUp","Resync","Advance","JumpTo","Dismiss","Unavailable","SkipPickups","MarkDone","Carry","RecoverSkyborneIntro"}) do
  guard(T,key,function() say("Class quest open. Click Main Guide to return.") end)
end
for _,key in ipairs({"Gossip","CheckNotOffered","GossipQuests","GreetingQuests","QuestFrame","TaxiMapOpened","NewTaxiPath","TookOff","Revived"}) do
  guard(S.Automation,key)
end
guard(S.Runs,"Current")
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

local function skin(b,font,role)
  local bg=b:CreateTexture(nil,"BACKGROUND")
  bg:SetAllPoints()
  S.Themes.Texture(bg,"button")
  local pieces={}
  for i=1,3 do pieces[i]=art(b,"button"); pieces[i]:SetAlpha(0.88) end
  local l,m,r=pieces[1],pieces[2],pieces[3]
  l:SetPoint("TOPLEFT"); l:SetPoint("BOTTOMLEFT"); l:SetWidth(12); l:SetTexCoord(0,0.125,0,1)
  r:SetPoint("TOPRIGHT"); r:SetPoint("BOTTOMRIGHT"); r:SetWidth(12); r:SetTexCoord(0.875,1,0,1)
  m:SetPoint("TOPLEFT",l,"TOPRIGHT"); m:SetPoint("BOTTOMRIGHT",r,"BOTTOMLEFT"); m:SetTexCoord(0.125,0.875,0,1)
  b:SetScript("OnEnter",function()
    S.Themes.Texture(bg,"highlight",0.45)
    for _,piece in ipairs(pieces) do piece:SetVertexColor(1,0.90,0.68) end
  end)
  b:SetScript("OnLeave",function()
    S.Themes.Texture(bg,"button")
    for _,piece in ipairs(pieces) do piece:SetVertexColor(1,1,1) end
  end)
  local text=b:CreateFontString(nil,"OVERLAY",font)
  text:SetPoint("CENTER")
  S.Themes.Bind(text,"SetTextColor",role)
  b:SetFontString(text)
  return text
end
local function button(parent,w,h,x,y,label,fn)
  local b=CreateFrame("Button",nil,parent)
  skin(b,"GameFontHighlightSmall","text")
  b:SetSize(w,h)
  b:SetPoint("TOPLEFT",x,y)
  b:SetText(label)
  b:SetScript("OnClick",fn)
  return b
end
local function line(y,font)
  local t=menu:CreateFontString(nil,"OVERLAY",font)
  t:SetPoint("TOPLEFT",18,y)
  t:SetWidth(434)
  t:SetJustifyH("LEFT")
  S.Themes.Bind(t,"SetTextColor",font=="GameFontNormalLarge" and "title" or "text")
  return t
end
local function init()
  menu=CreateFrame("Frame","ScorpioClassMenu",UIParent)
  menu:SetSize(470,394)
  menu:SetPoint("CENTER")
  menu:SetFrameStrata("DIALOG")
  menu:SetMovable(true)
  menu:SetClampedToScreen(true)
  menu:EnableMouse(true)
  menu:RegisterForDrag("LeftButton")
  menu:SetScript("OnDragStart",function(f) f:StartMoving() end)
  menu:SetScript("OnDragStop",function(f) f:StopMovingOrSizing() end)
  local bg=menu:CreateTexture(nil,"BACKGROUND")
  bg:SetAllPoints()
  S.Themes.Texture(bg,"background")
  decorate(menu)
  line(-16,"GameFontNormalLarge"):SetText("Scorpio Pathfinder   /   Class quests")
  menu.status=line(-45,"GameFontHighlightSmall")
  menu.hint=line(-68,"GameFontNormalSmall")
  for i=1,7 do
    rows[i]=button(menu,438,34,16,-91-(i-1)*36,"",function(b) open(b.quest) end)
    rows[i]:HookScript("OnEnter",function(b)
      local q=C.quests[b.quest]
      if not q then return end
      GameTooltip:SetOwner(b,"ANCHOR_RIGHT")
      GameTooltip:SetText(q.name.."  #"..q.id)
      local at=location(q,S.Player.state)
      GameTooltip:AddLine(at.npc.."  "..at.zone,1,1,1,true)
      if q.group then GameTooltip:AddLine("Elite, group or instance quest",1,0.6,0.2) end
      if q.prev>0 then GameTooltip:AddLine("Previous quest #"..q.prev) end
      if #q.others>0 then GameTooltip:AddLine("May lock other choices.",1,0.6,0.2,true) end
      GameTooltip:Show()
    end)
    rows[i]:HookScript("OnLeave",function() GameTooltip:Hide() end)
  end
  button(menu,72,25,16,-352,"Prev",function() page=page-1 show() end)
  button(menu,72,25,92,-352,"Next",function() page=page+1 show() end)
  menu.main=button(menu,176,25,176,-352,"Return to main guide",function() menu:Hide() back(false) end)
  button(menu,94,25,360,-352,"Close",function() menu:Hide() end)
  if UISpecialFrames then table.insert(UISpecialFrames,"ScorpioClassMenu") end
end
local tags={"In log","Offered","Follow-up","Check"}
show=function()
  if not menu then init() end
  menu.main:SetText(active and "Return to main guide" or "Continue main guide")
  local entries=list()
  local pages=math.max(1,math.ceil(#entries/7))
  page=math.max(1,math.min(page,pages))
  menu.status:SetText((active and "Main route paused at step "..saved.index or "Select a quest to pause your main route").."    "..page.." / "..pages)
  menu.hint:SetText(#entries==0 and "No matches yet. Check your trainer or open a class quest." or "Check = possible pickup. Confirm with the NPC. Hover for details.")
  for i,b in ipairs(rows) do
    local e=entries[(page-1)*7+i]
    if e then
      local q=e.q
      b.quest=q.id
      b:SetText((q.group and "Group" or tags[e.rank]).."  "..(q.level>0 and "L"..q.level.."  " or "")..q.name.."  #"..q.id)
      b:Show()
    else b:Hide() end
  end
  menu:Show()
end
SLASH_SCORPIOCLASS1="/spclass"
SlashCmdList.SCORPIOCLASS=function(msg)
  msg=(msg or ""):lower():match("^%s*(.-)%s*$")
  if not player() then say("Class branches require WoW Forever.") return end
  if msg=="check" then
    say("Class v7 / "..S.Player.state.class.." / guide "..tostring(T.guide and T.guide.id).." / #3100 in log "..tostring(A.QuestOnLog(3100)).." / listed "..tostring(logIds()[3100] or false).." / last accept "..lastEvent.." / hidden "..tostring(S.db.settings.hidden or false))
    return
  end
  if msg=="back" then
    if menu then menu:Hide() end
    back(false)
  elseif msg=="off" or msg=="on" then options().quiet=msg=="off" say("Class reminders "..msg..".")
  elseif tonumber(msg) then open(tonumber(msg))
  else page=1 show() end
end
-- Fit the action between Next and Settings, leaving the resize grip free.
local toggle
updateButton=function()
  if not toggle then return end
  local compact=toggle:GetWidth()<100
  toggle.classLabel:SetText(active and (compact and "Return" or "Main Guide") or (compact and "Class" or "Class Quests"))
end
attach=function()
  local host=ScorpioPathfinderFrame
  if not player() or not host or toggle then return end
  toggle=CreateFrame("Button","ScorpioPathfinderClassButton",host)
  toggle:EnableMouse(true)
  toggle:RegisterForClicks("LeftButtonUp")
  toggle:SetFrameLevel(host:GetFrameLevel()+10)
  toggle:SetHeight(21)
  toggle:SetWidth(122)
  toggle:SetPoint("TOP",host,"BOTTOM",0,0)
  toggle.classLabel=skin(toggle,"GameFontHighlight","title")
  updateButton()
  toggle:Show()
  local function position()
    local w=host:GetWidth()
    toggle:ClearAllPoints()
    if host.reportBtn then host.reportBtn:Hide() end
    if host.prev and host.next and host.guideBtn then
      local margin=math.max(18,math.min(11+math.ceil((w-22)*0.11),math.floor((w-296)/2)))
      host.prev:ClearAllPoints()
      host.prev:SetPoint("BOTTOMLEFT",host,"BOTTOMLEFT",margin,17)
      host.guideBtn:ClearAllPoints()
      host.guideBtn:SetPoint("BOTTOMRIGHT",host,"BOTTOMRIGHT",-margin,17)
      toggle:SetWidth(math.min(122,math.max(68,w-2*margin-174)))
      toggle:SetPoint("LEFT",host.next,"RIGHT",5,-1)
    else
      toggle:SetWidth(122)
      toggle:SetPoint("TOP",host,"BOTTOM",0,0)
    end
    updateButton()
  end
  toggle:SetScript("OnClick",function()
    if menu and menu:IsShown() then menu:Hide() if not active then return end end
    if active then back(false) else page=1 show() end
  end)
  toggle:HookScript("OnEnter",function(b)
    GameTooltip:SetOwner(b,"ANCHOR_TOP")
    GameTooltip:SetText(active and "Return to main guide" or "Class Quests")
    GameTooltip:AddLine(active and "Keep the quest and resume your saved step." or "Choose an optional class quest. Your route stays active until you choose one.",1,1,1,true)
    GameTooltip:Show()
  end)
  toggle:HookScript("OnLeave",function()
    GameTooltip:Hide()
  end)
  position()
  host:HookScript("OnSizeChanged",position)
  host:HookScript("OnHide",function() if menu then menu:Hide() end end)
  say("Class Quests v7 loaded. Look beside Next.")
end
if S.UI and hooksecurefunc then
  if S.UI.Show then hooksecurefunc(S.UI,"Show",attach) end
  if S.UI.Refresh then hooksecurefunc(S.UI,"Refresh",attach) end
end
local f=CreateFrame("Frame")
local function remind(levelChange)
  if not player() or active or options().quiet or S.db.settings.hidden then return end
  local nearby={}
  local notice
  for _,e in ipairs(list()) do
    if e.rank==2 then
      if not announced["offer"..e.q.id] then
        nearby[#nearby+1]=e.q.name.." (#"..e.q.id..")"
        announced["offer"..e.q.id]=true
      end
    elseif not e.q.group and (e.rank==1 or e.nearby or e.rank==3 or (levelChange and e.q.level==S.Player.state.level)) then
      local key=e.q.id..":"..e.rank
      if not notice and not announced[key] then
        notice={key,tags[e.rank].." "..e.q.name.." (#"..e.q.id.."). Select Class Quests to follow it."}
      end
    end
  end
  if #nearby>0 then
    say("Optional class quest: "..table.concat(nearby,", ")..". Select Class Quests to follow it, or SKIP it on the main route.")
  elseif notice then
    announced[notice[1]]=true
    say(notice[2])
  end
end
announced={}
for _,ev in ipairs({"QUEST_LOG_UPDATE","UNIT_QUEST_LOG_CHANGED","PLAYER_ENTERING_WORLD","PLAYER_LEVEL_UP","ZONE_CHANGED_NEW_AREA","QUEST_DETAIL","QUEST_FINISHED","QUEST_TURNED_IN","QUEST_ACCEPTED","QUEST_REMOVED","GOSSIP_SHOW","GOSSIP_CLOSED"}) do
  pcall(f.RegisterEvent,f,ev)
end
f:SetScript("OnEvent",function(_,ev,id,second)
  if ev=="PLAYER_ENTERING_WORLD" then
    C_Timer.After(1,attach)
  end
  if not player() then return end
  if ev=="PLAYER_ENTERING_WORLD" then
    options().resume=nil
    options().paused=nil
    attach()
  elseif ev=="QUEST_LOG_UPDATE" or ev=="UNIT_QUEST_LOG_CHANGED" then
    if menu and menu:IsShown() and not C.menuQueued then
      C.menuQueued=true
      C_Timer.After(0.2,function()
        C.menuQueued=nil
        if menu:IsShown() then show() end
      end)
    end
    return
  elseif ev=="QUEST_ACCEPTED" then
    lastEvent=tostring(id).."/"..tostring(second)
  end
  if ev=="PLAYER_LEVEL_UP" then S.Player:Refresh() end
  if ev=="GOSSIP_CLOSED" then offers={} return
  elseif ev=="GOSSIP_SHOW" then
    offers={}
    if C_GossipInfo and C_GossipInfo.GetAvailableQuests then
      for _,entry in ipairs(C_GossipInfo.GetAvailableQuests() or {}) do
        if entry.questID and C.quests[entry.questID] then offers[entry.questID]=true end
      end
    end
    if not next(offers) then return end
    remind()
  elseif ev=="QUEST_DETAIL" then
    offered=GetQuestID and GetQuestID()
    if not C.quests[offered] then offered=nil return end
    remind()
  elseif ev=="QUEST_FINISHED" then offered=nil return
  elseif ev=="QUEST_TURNED_IN" then
    turned=id
    offers[id]=nil
    C_Timer.After(3,function() if turned==id then turned=nil end end)
    if active and active.id==id then back(true) end
  end
  C_Timer.After(0.45,function()
    if menu and menu:IsShown() then show() end
    attach()
    remind(ev=="PLAYER_LEVEL_UP")
  end)
end)
