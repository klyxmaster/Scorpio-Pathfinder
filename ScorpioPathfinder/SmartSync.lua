-- Read-only guide matching. A suggestion never changes progress until explicitly selected.
local SCORPIO = ScorpioPathfinder
local Sync = {}
SCORPIO.SmartSync = Sync
local C = SCORPIO.Conditions
local function allowed(expr) return C.Eval(expr) end
local function query(fn, id)
  if not fn then return nil end
  local ok, value = pcall(fn, id)
  if ok then return value end
end
local function place(g, s, map, x, y, p)
  local best, zone, dist = 0, nil, nil
  for _, a in ipairs(s.actions or {}) do
    if (a.verb == "goto" or a.verb == "waypoint") and allowed(a.when) then
      local z, tx, ty = a.args[1], a.args[2], a.args[3]
      local mid = type(z) == "number" and z or (g.names and g.names.zone and g.names.zone[z])
      local name = type(z) == "string" and z or tostring(z)
      if type(z) == "string" and not mid then mid = SCORPIO.ZONES and SCORPIO.ZONES[z:lower()] end
      if type(z) == "number" and C_Map and C_Map.GetMapInfo then
        local info = C_Map.GetMapInfo(z)
        if info then name = info.name end
      end
      local same = mid and map and mid == map or name:lower() == (p.zone or ""):lower()
      local d = nil
      if same and x and y and mid == map and type(tx) == "number" and type(ty) == "number" then
        d = math.sqrt((x-tx)^2 + (y-ty)^2)
      end
      local value = same and (45 + (d and math.max(0, 20-d) or 0)) or 0
      if not zone or value > best then best, zone, dist = value, name, d end
    end
  end
  return best, zone, dist
end
--- Smart Catch-Up: one candidate per guide, at the guide's route position (Steps:RoutePosition), the guides
--- ranked by the quests in the log they hold, how much of them is proven done, and the level range.
--- The step is never picked by which single quest scores best: a long quest picked up early, or a ready
--- hand-in far down the guide, no longer pulls the guide past everything in between.
function Sync:CatchUp(progress)
  local p = SCORPIO.Player:Refresh(true)
  SCORPIO.API.RefreshQuestHistory()
  local Steps = SCORPIO.Steps
  local current = Steps.guide and Steps.guide.id
  local log = {}
  for _, q in ipairs(SCORPIO.API.QuestLog()) do log[q.id] = true end
  local list, finished = {}, {}
  for gi, gid in ipairs(SCORPIO.guideOrder) do
    if progress then progress(gi - 1, #SCORPIO.guideOrder) end
    local g = SCORPIO.guides[gid]
    if SCORPIO:IsLevelingGuide(g) and SCORPIO:GuideApplies(g) and g.steps and #g.steps > 0 then
      local saved = SCORPIO.db.progress[gid] or { done = {} }
      local r = Steps:RoutePosition(g, saved)
      if r.finished then finished[gid] = true end
      -- quests in the log that this guide works on; ones it also hands out count most (a guide that only
      -- turns in quests carried from earlier zones is not where the player is questing now)
      local inLog, own, acceptedHere, counted = 0, 0, {}, {}
      for _, s in ipairs(g.steps) do
        if C.EvalStatic(s.when) then
          for _, a in ipairs(s.actions or {}) do
            local q = a.args and a.args[1]
            if a.verb == "accept" and type(q) == "number" then acceptedHere[q] = true end
          end
        end
      end
      for _, s in ipairs(g.steps) do
        if C.EvalStatic(s.when) then
          for _, a in ipairs(s.actions or {}) do
            local q = a.args and a.args[1]
            if (a.verb == "complete" or a.verb == "turnin") and type(q) == "number" and log[q] and not counted[q] then
              counted[q] = true
              inLog = inLog + 1
              if acceptedHere[q] then own = own + 1 end
            end
          end
        end
      end
      local lo, hi = g.levels and g.levels[1], g.levels and g.levels[2]
      local gap = lo and math.max(lo - p.level, p.level - (hi or lo), 0) or 0
      local levelScore = lo and math.max(-35, 20 - gap * 8) or 0
      local doneShare = r.questSteps > 0 and r.done / r.questSteps or 0
      local score = 22 * math.min(own, 6) + 6 * math.min(inLog - own, 4) + 60 * doneShare + levelScore + (gid == current and 12 or 0)
      if r.finished then score = score - 150 end
      if r.done == 0 and inLog == 0 then score = score - 25 end
      list[#list + 1] = { g = g, r = r, score = score, inLog = inLog, gap = gap, levelScore = levelScore }
    end
  end
  -- a finished guide hands over to the next one in its chain; a guide whose next chapter already has
  -- proven progress is behind the player (what is left in it was skipped or not offered)
  local byId = {}
  for _, e in ipairs(list) do byId[e.g.id] = e end
  for _, e in ipairs(list) do
    for prev in pairs(finished) do
      if SCORPIO.guides[prev].next == e.g.id and not e.r.finished then e.score = e.score + 20 end
    end
    local nxt = e.g.next and byId[e.g.next]
    if nxt and nxt.r.done >= 3 and not e.r.finished then e.score = e.score - 60 end
  end
  if progress then progress(#SCORPIO.guideOrder, #SCORPIO.guideOrder) end
  table.sort(list, function(a, b)
    if a.score ~= b.score then return a.score > b.score end
    return a.g.id < b.g.id
  end)
  local out = {}
  for _, e in ipairs(list) do
    if #out == 3 then break end
    local g, r = e.g, e.r
    local s = g.steps[r.target]
    local reason
    if r.finished then reason = "Every quest in this guide is done"
    elseif r.frontier == 0 then reason = e.inLog > 0 and string.format("%d quest(s) in your log; no earlier steps proven done", e.inLog) or "No quest progress yet: start of the guide"
    else reason = string.format("After the last proven step (%d)", r.frontier) .. (e.inLog > 0 and string.format(", %d quest(s) in your log", e.inLog) or "") end
    local behind = {}
    for _, row in ipairs(r.behind) do behind[row.id] = true end
    local nBehind = 0
    for _ in pairs(behind) do nBehind = nBehind + 1 end
    if nBehind > 0 then reason = reason .. string.format("; %d earlier quest(s) still in log", nBehind) end
    local seenMissing, nMissing = {}, 0
    for _, row in ipairs(r.missing) do if not seenMissing[row.id] then seenMissing[row.id] = true; nMissing = nMissing + 1 end end
    out[#out + 1] = {
      guide = g.id, index = r.target, step = s and s.id, title = g.title or g.id,
      objective = s and (s.title or s.id) or "", zone = nil, reason = reason,
      active = e.inLog > 0, worldwide = true, mode = "catchup", gap = e.gap,
      stats = { done = r.done, active = e.inLog, remaining = math.max(0, r.questSteps - r.done) },
      route = r, score = e.score, missing = nMissing,
    }
  end
  for i, c in ipairs(out) do
    if i == 1 then c.rank = c.active and "RECOMMENDED - matches your quest log" or "BEST ESTIMATE - from quest history"
    elseif c.active then c.rank = "ALTERNATIVE - also has quests in your log"
    elseif c.gap > 0 then c.rank = "EXPLORATION - other level range"
    else c.rank = "ALTERNATIVE" end
  end
  return out
end

function Sync:Find(mode, progress)
  if mode == true then mode="catchup" elseif mode == false or not mode then mode="local" end
  if mode == "catchup" then return self:CatchUp(progress) end
  local worldwide = mode == "catchup"
  local p = SCORPIO.Player:Refresh(true)
  SCORPIO.API.RefreshQuestHistory()
  local map,x,y = SCORPIO.API.PlayerPosition()
  map = map or p.mapId
  local log, history, ready = {}, {}, {}
  for _, q in ipairs(SCORPIO.API.QuestLog()) do log[q.id] = q end
  local function completed(id)
    if history[id] == nil then history[id] = SCORPIO.API.QuestCompleted(id) end
    return history[id]
  end
  local function isReady(id)
    if ready[id] == nil then ready[id] = SCORPIO.API.QuestReady(id) end
    return ready[id]
  end
  local needed = mode=="catchup" and SCORPIO.QuestChains.Index(p.level,function(g) return SCORPIO:IsLevelingGuide(g) and SCORPIO:GuideApplies(g) end,allowed,completed,log) or {}
  local candidates, activeByGuide = {}, {}
  for gi, gid in ipairs(SCORPIO.guideOrder) do
    if progress then progress(gi-1, #SCORPIO.guideOrder) end
    local g = SCORPIO.guides[gid]
    if SCORPIO:IsLevelingGuide(g) and SCORPIO:GuideApplies(g) then
      local prior, last = 0, 0
      -- Count unique quest IDs, not repeated accept/objective/turn-in steps.
      local ids, stats = {}, {done=0, active=0, remaining=0}
      for _, step in ipairs(g.steps or {}) do
        if allowed(step.when) then
          for _, a in ipairs(step.actions or {}) do
            if (a.verb=="accept" or a.verb=="complete" or a.verb=="turnin") and allowed(a.when) then
              for j,id in ipairs(a.args or {}) do
                if type(id)=="number" and (a.verb~="complete" or j==1) then ids[id]=true end
              end
            end
          end
        end
      end
      for id in pairs(ids) do
        if completed(id) then stats.done=stats.done+1
        elseif log[id] then stats.active=stats.active+1
        else stats.remaining=stats.remaining+1 end
      end
      stats.total=stats.done+stats.active+stats.remaining
      -- Modest guide-level evidence; never outrank confirmed active quest status.
      local evidence=math.min(12,stats.active*4)+(stats.total>0 and 10*stats.done/stats.total or 0)
      local lo, hi = g.levels and g.levels[1], g.levels and g.levels[2]
      local gap = lo and math.max(lo-p.level,p.level-(hi or lo),0) or 0
      local levelScore = lo and math.max(-35, 20-gap*8) or 0
      local saved = SCORPIO.db.progress[gid]
      for i,s in ipairs(g.steps or {}) do
        if allowed(s.when) then
          local req = SCORPIO.Steps.Prop(s,"requires")
          local eligible = not req or req == "next" or (saved and saved.done and saved.done[req])
          local localScore, zone, distance = place(g,s,map,x,y,p)
          local matched, weight, reason = nil, 0, nil
          local stepActive = {}
          for _,a in ipairs(s.actions or {}) do
            if allowed(a.when) then
              for j,id in ipairs(a.args or {}) do
              if type(id) == "number" and (a.verb == "accept" or a.verb == "complete" or a.verb == "turnin") and (a.verb ~= "complete" or j==1) and not (a.opts and a.opts.any and SCORPIO.Steps:ActionDone(a)) then
                local done = completed(id)
                local active = log[id] ~= nil
                local w, r = 0, nil
                if not done and active and a.verb == "complete" and not isReady(id) then
                  local n,need = SCORPIO.Text.Progress(a)
                  if not SCORPIO.Steps:ActionDone(a) then
                    w = 100 + (n and need and need > 0 and math.min(15,15*n/need) or 0)
                    r = "Active quest objective" .. (need and need > 0 and string.format(" (%d/%d)",n or 0,need) or "")
                  end
                elseif not done and active and a.verb == "turnin" and isReady(id) then w,r = 120,"Quest ready to turn in"
                elseif not done and not active and a.verb == "accept" and (localScore > 0 or needed[id]) and (needed[id] or (mode=="explorer" and p.level >= (lo or 1)) or gap <= 3 or (prior > 0 and p.level >= (lo or 1))) then
                  w,r = 15,"Nearby quest; availability unverified"
                  if needed[id] then w,r=65,"Possible prerequisite for quest "..needed[id].."; availability unverified" end
                end
                if w >= 100 then stepActive[id] = true end
                if w > weight then matched,weight,reason = id,w,r end
              end
              end
            end
          end
          if worldwide and eligible and next(stepActive) then
            activeByGuide[gid] = activeByGuide[gid] or {}
            activeByGuide[gid][#activeByGuide[gid]+1] = {index=i,ids=stepActive,zone=zone}
          end
          if eligible and matched and (worldwide or localScore > 0) then
            candidates[#candidates+1] = {guide=gid,index=i,step=s.id,quest=matched, title=g.title or gid, objective=s.title or tostring(matched),zone=zone,distance=distance,nearby=localScore>0,reason=reason,prerequisite=needed[matched],active=weight>=100,stats=stats,gap=gap,localScore=localScore,weight=weight,guideEvidence=evidence+levelScore,anchor=last,score=weight+localScore+levelScore+evidence+(last>0 and i>last and math.max(0,18-(i-last)/2) or 0)}
          end
          -- Completed turn-ins are evidence, not permission to mark intervening steps done.
          for _,a in ipairs(s.actions or {}) do
            if a.verb=="turnin" and allowed(a.when) then
              for _,id in ipairs(a.args or {}) do
                if type(id)=="number" and completed(id) then prior=prior+1;last=i end
              end
            end
          end
        end
      end
    end
  end
  if progress then progress(#SCORPIO.guideOrder,#SCORPIO.guideOrder) end
  -- Catch-up uses a forward route window, not just the closest/highest-value quest.
  -- Count distinct active quest IDs in the next 16 steps; repeated actions never
  -- inflate the cluster. Proximity and readiness are secondary tie-breakers.
  if worldwide then
    for _, c in ipairs(candidates) do
      if c.active then
        local seen, count = {}, 0
        for _, row in ipairs(activeByGuide[c.guide] or {}) do
          if row.index >= c.index and row.index <= c.index + 16 and
             (not c.zone or not row.zone or c.zone:lower() == row.zone:lower()) then
            for id in pairs(row.ids) do
              if not seen[id] then seen[id]=true;count=count+1 end
            end
          end
        end
        c.cluster = math.max(1,count)
        local anchorBonus = c.anchor>0 and math.max(0,8-(c.index-c.anchor)/2) or 0
        c.routeScore = 100 + c.guideEvidence + 24*(c.cluster-1) + c.localScore*0.15 + (c.weight-100)*0.15 + anchorBonus
      end
    end
  end
  table.sort(candidates,function(a,b)
    if a.active~=b.active then return a.active end
    if worldwide and a.active and b.active then
      if a.routeScore~=b.routeScore then return a.routeScore>b.routeScore end
      if a.guide==b.guide and a.index~=b.index then return a.index<b.index end
    end
    if (a.prerequisite~=nil)~=(b.prerequisite~=nil) then return a.prerequisite~=nil end
    if a.score~=b.score then return a.score>b.score end
    if a.guide~=b.guide then return a.guide<b.guide end
    return a.index<b.index
  end)
  local out, seen = {}, {}
  for _,c in ipairs(candidates) do
    if not seen[c.quest] then c.worldwide=worldwide;c.mode=mode;out[#out+1]=c;seen[c.quest]=true end
    if #out==3 then break end
  end
  for i,c in ipairs(out) do
    if i==1 then c.rank=c.active and "RECOMMENDED - quest in log" or "BEST ESTIMATE - availability unverified"
    elseif c.prerequisite then c.rank="CATCH-UP - prerequisite candidate"
    elseif c.active then c.rank="ALTERNATIVE - quest in log"
    elseif c.gap>0 then c.rank="EXPLORATION - other level range"
    else c.rank="ALTERNATIVE - nearby quest" end
  end
  return out
end
function Sync:Choose(c)
  -- Recheck the proposal before moving; no completion history is rewritten.
  for _,fresh in ipairs(self:Find(c.mode or c.worldwide)) do
    if fresh.guide==c.guide and fresh.step==c.step then
      local ok = SCORPIO.Steps:SyncTo(fresh.guide,fresh.index)
      if ok and fresh.route then SCORPIO.Steps:ReportBehind(fresh.route) end
      return ok
    end
  end
  SCORPIO.Print("Quest state changed. Run Smart Sync again.")
  return false
end
