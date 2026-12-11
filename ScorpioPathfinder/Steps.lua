-- Step engine: visibility, completion detection, auto-advance, progress.
local LF = ScorpioPathfinder
LF.Steps = { guide = nil, index = 1 }
local Steps = LF.Steps
local C = LF.Conditions
local HBD = LibStub and LibStub("HereBeDragons-2.0", true)

local COMPLETABLE = { accept = true, turnin = true, complete = true, collect = true, grind = true, train = true, enter = true, ["goto"] = true, abandon = true, taxi = true, fly = true, hearth = true, tram = true, leave = true, deathskip = true }

--- A step property for this character: its value, or, when its lines have conditions (a list of {value, when}),
--- the value of the first whose condition holds; nil when none does.
function Steps.Prop(step, key)
  local v = step.props and step.props[key]
  if type(v) ~= "table" then return v end
  for _, e in ipairs(v) do
    if C.Eval(e.when) then return e.value end
  end
  return nil
end
local prop = Steps.Prop

function Steps:Progress()
  local db = LF.db
  if not self.guide or not db then return { index = 1, done = {} } end
  db.progress[self.guide.id] = db.progress[self.guide.id] or { index = 1, done = {} }
  return db.progress[self.guide.id]
end

--- `picked`: the player chose this guide (the guide list, `/sp guide`), so catching up never moves on from it to
--- the next guide in its chain, now or on later logins, until it is finished or `/sp resync` is asked for.
function Steps:Load(id, resync, picked)
  local db = LF.db
  local state = LF.Player and LF.Player.state
  if not picked and not self.guide and db and state and state.game == "forever" and state.race == "skyborne"
    and db.currentGuide == "scorpio-original-shared-skyborne-1-13" then
    local replacement = state.faction == "alliance" and "a-00-skyborne" or state.faction == "horde" and "h-00-skyborne"
    if replacement and LF.guides[replacement] and LF:GuideApplies(LF.guides[replacement]) then
      id = replacement
      resync = true
    end
  end
  id = LF.ResolveGuideID(id)
  local g = LF.guides[id]
  if not g then return end
  self.guide = g
  self.hold = nil
  self.carried = nil
  if LF.db then LF.db.currentGuide = id end
  local p = self:Progress()
  if ((LF.GuideCategories and LF.GuideCategories[id] == "prof") or id:match("^scorpio%-forever%-[a-z]+%-.+%-1%-300$")) and g.steps[1] and g.steps[1].id == "prof_start"
    and p.guideVersion ~= g.version and not (p.stepId and p.stepId:match("^prof_")) then
    p.index, p.stepId = 1, "prof_start"
  end
  if picked then p.picked = true end
  self.index = math.max(1, math.min(p.index or 1, #g.steps))
  -- Keep stable labels across guide revisions instead of reusing an obsolete ordinal.
  if p.stepId and p.guideVersion ~= g.version then
    for i, step in ipairs(g.steps) do
      if step.id == p.stepId then self.index = i; break end
    end
  end
  if LF.Print then LF.Print("guide: %s", g.title or g.id) end
  local recovered = self:RecoverSkyborneIntro()
  if not recovered and (resync or (LF:IsLevelingGuide(g) and (picked or not p.stepId or p.guideVersion ~= g.version))) then
    self:CatchUp(resync or not p.stepId or p.guideVersion ~= g.version)
  end
  self:Update(picked)
end

-- Recovery for existing Skyborne field-test saves: the village introduction
-- unlocks every subsequent Shen'dar pickup. Do not restore a position beyond
-- its turn-in while the introduction is still in the live quest log.
function Steps:RecoverSkyborneIntro()
  local g = self.guide
  if not g then return false end
  local faction = (LF.Player.state.faction or ""):lower()
  if faction ~= "alliance" and faction ~= "horde" then return false end
  if g.id ~= (faction == "alliance" and "a-00-skyborne" or "h-00-skyborne") and g.id ~= "scorpio-original-" .. faction .. "-skyborne-1-13" then return false end
  local alliance = faction == "alliance"
  local id = alliance and 93461 or 92514
  if not LF.API.QuestOnLog(id) then return false end
  local gate, intro
  for i, step in ipairs(g.steps) do
    if step.id == "skyborne053" then gate = i end
    if step.id == (alliance and "skyborne277" or "skyborne278") then intro = i end
  end
  if not gate or self.index < gate then return false end
  local ready = LF.API.QuestReady(id)
  local target = (ready == true or ready == 1) and gate or (intro or gate)
  local p = self:Progress()
  for i = target, math.min(self.index, #g.steps) do
    p.done[g.steps[i].id] = nil
    if p.manual then p.manual[g.steps[i].id] = nil end
  end
  self.index, self.hold = target, nil
  if LF.Print then LF.Print("Shen'dar recovery: return to step %d; village introduction is still in your quest log.", target) end
  return true
end

local function questDone(id)
  return LF.API.QuestCompleted(id) or false
end

--- Proof from the character's quest history that the route got past a step: it turns in a quest, and every
--- quest it turns in is already turned in. Accepts and objectives prove nothing (quests get picked up and
--- worked on ahead of the guide), and neither does a level (an overleveled character can still have the
--- quests before it to do).
local function passed(step)
  if not C.Eval(step.when) then return false end
  local any = false
  for _, a in ipairs(step.actions or {}) do
    if a.verb == "turnin" and not (a.when and not C.Eval(a.when)) then
      -- every quest the turn-in names, or one of them under `any` (the day's dailies)
      local one = false
      for _, q in ipairs(a.args or {}) do
        if type(q) == "number" then
          if questDone(q) then one = true elseif not (a.opts and a.opts.any) then return false end
        end
      end
      if not one then return false end
      any = true
    end
  end
  return any
end

-- Only live quest evidence is used to infer a route position. Saved checkmarks
-- are never proof that a quest was handed in.
local function questAction(a)
  return a.verb == "accept" or a.verb == "complete" or a.verb == "turnin"
end
local function questStep(s)
  for _, a in ipairs(s.actions or {}) do
    if questAction(a) then return true end
  end
  return false
end

--- Quests the player cannot take here. Account-wide: quests this server never offers (`/sp unavailable`).
--- Per character: pickups skipped with `>` or `/sp skipquest`. A skipped quest counts as done only while
--- it is not accepted, so picking it up later brings its steps back.
function Steps:QuestSkipped(id)
  local acct = ScorpioPathfinderDB and ScorpioPathfinderDB.unavailableQuests
  if acct and acct[id] then return true, "unavailable" end
  local mine = LF.db and LF.db.skippedQuests
  if mine and mine[id] then return true, "skipped" end
  return false
end

local function questIds(a)
  local out = {}
  for j, id in ipairs(a.args or {}) do
    if type(id) == "number" and (a.verb ~= "complete" or j == 1) then out[#out + 1] = id end
  end
  return out
end

local function visibleFor(s, saved)
  if not C.Eval(s.when) then return false end
  local req = prop(s, "requires")
  return not req or req == "next" or (saved and saved.done and saved.done[req]) and true or false
end
Steps.VisibleFor = visibleFor

--- What a step's quests say about the route, from live quest state only:
---   "done"   every quest in it is past this point (accepted, objectives finished or turned in),
---   "active" a quest in the log still needs work here (objective not finished, or ready to hand in),
---   "open"   still to do and shown now (a pickup not taken yet, a hand-in of a quest not ready),
---   nil      no quest evidence: travel, training, a step for another class, skipped quests.
--- Steps are judged by their static gates (race, class...) not their quest gates, because guides hide a
--- quest's steps once it is accepted or handed in: those hidden steps are the proof of progress.
--- `seen` (optional, filled in route order) makes a quest count as evidence once per verb: a quest a guide
--- names again later (a recap, a hand-in repeated in a later chapter) is not proof of reaching that later step.
function Steps:SyncStatus(s, saved, seen)
  if not C.EvalStatic(s.when) then return nil end
  if saved and saved.manual and saved.manual[s.id] and saved.done and saved.done[s.id] then return nil end
  local stepActive, stepOpen, stepReal = false, false, false
  local active, open = {}, {}
  for _, a in ipairs(s.actions or {}) do
    if questAction(a) and C.EvalStatic(a.when) then
      local any = a.opts and a.opts.any
      local real, act, opn, skip = false, false, false, false
      local actIds, openIds = {}, {}
      for _, id in ipairs(questIds(a)) do
        local st = self:QuestState(id)
        local first = true
        if seen then
          first = not seen[a.verb .. id] and not (a.verb ~= "turnin" and seen["turnin" .. id])
          seen[a.verb .. id] = true
        end
        if not first and (st == "TURNED_IN" or (st ~= "NOT_ACCEPTED" and a.verb ~= "turnin")) then
          -- repeated mention of a quest already counted: no new evidence (still-open work stays open below)
          if st == "ACTIVE" and a.verb == "complete" and not self:ActionDone({ verb = "complete", args = { id }, opts = a.opts }) then
            act = true; actIds[#actIds + 1] = id
          end
        elseif st == "TURNED_IN" then real = true
        elseif st == "READY" then
          if a.verb == "turnin" then act = true; actIds[#actIds + 1] = id else real = true end
        elseif st == "ACTIVE" then
          if a.verb == "accept" then real = true
          elseif a.verb == "complete" then
            if self:ActionDone({ verb = "complete", args = { id }, opts = a.opts }) then real = true
            else act = true; actIds[#actIds + 1] = id end
          else opn = true end -- hand-in of a quest still being worked on: its objective step carries the weight
        elseif st == "NOT_ACCEPTED" then
          if (a.opts and a.opts["skip-missing"]) or self:QuestSkipped(id) then skip = true
          else opn = true; openIds[#openIds + 1] = id end
        end
      end
      if any and real then act, opn = false, false end
      if act then
        stepActive = true
        for _, id in ipairs(actIds) do active[#active + 1] = { id = id, verb = a.verb } end
      elseif opn then
        stepOpen = true
        for _, id in ipairs(openIds) do open[#open + 1] = { id = id, verb = a.verb } end
      elseif real then stepReal = true end
    end
  end
  if stepActive then return "active", active, open end
  if stepOpen then
    -- an unmet quest gate (follow-up of a quest not done yet) is not a step the player can do now
    if visibleFor(s, saved) then return "open", active, open end
    return nil, active, open
  end
  if stepReal then return "done", active, open end
  return nil, active, open
end

local WEIGHT = { done = 1, open = -0.9, active = -2 }

--- For each quest action ("accept93747", "turnin93747"...), the first leveling guide for this character that
--- names it. Later chapters repeat earlier quests as fallbacks; a quest done in the earlier chapter is no
--- proof of having reached the later one. Rebuilt when guides are added or the character changes.
local owners, ownersKey
function Steps:EvidenceOwners()
  local p = LF.Player.state
  local key = #LF.guideOrder .. ":" .. tostring(p.faction) .. ":" .. tostring(p.race) .. ":" .. tostring(p.class)
  if owners and ownersKey == key then return owners end
  owners, ownersKey = {}, key
  for _, gid in ipairs(LF.guideOrder) do
    local g = LF.guides[gid]
    if g and LF:IsLevelingGuide(g) and LF:GuideApplies(g) then
      for _, s in ipairs(g.steps or {}) do
        for _, a in ipairs(s.actions or {}) do
          if questAction(a) then
            for _, id in ipairs(questIds(a)) do
              local k = a.verb .. id
              if not owners[k] then owners[k] = gid end
            end
          end
        end
      end
    end
  end
  return owners
end

-- Is the player standing at one of this step's goto points (same map, within ~4% of the map)?
local function standingAt(g, s, map, x, y)
  if not (map and x and y) then return false end
  for _, a in ipairs(s.actions or {}) do
    if (a.verb == "goto" or a.verb == "waypoint") and a.args and C.Eval(a.when) then
      local z, tx, ty = a.args[1], a.args[2], a.args[3]
      local mid = type(z) == "number" and z or (g.names and g.names.zone and g.names.zone[z])
      if not mid and type(z) == "string" and LF.ZONES then mid = LF.ZONES[z:lower()] end
      if mid == map and type(tx) == "number" and type(ty) == "number" and math.sqrt((x - tx) ^ 2 + (y - ty) ^ 2) <= 4 then
        return true
      end
    end
  end
  return false
end

--- Where the player stands in guide `g`: the cut that puts the most proven steps before it and the fewest
--- unfinished ones. One quest done out of order, or one long-running quest picked up early, cannot drag the
--- position forward; pickups the server never offers stop holding it back once later quests are done; a
--- quest still in the log behind the cut pulls it back unless clearly more of the route after it is done.
--- Returns { target, frontier, done, open, active, behind = {rows}, missing = {rows}, finished, questSteps }.
function Steps:RoutePosition(g, saved)
  saved = saved or { done = {} }
  local n = #g.steps
  local status, sum, best, frontier = {}, 0, 0, 0
  local r = { done = 0, open = 0, active = 0, questSteps = 0, behind = {}, missing = {}, activeRows = {}, activeIds = {} }
  local info, seen = {}, {}
  -- quests an earlier chapter already names count as seen here
  local own = self:EvidenceOwners()
  setmetatable(seen, { __index = function(_, k)
    local o = own[k]
    return o ~= nil and o ~= g.id or nil
  end })
  for i, s in ipairs(g.steps) do
    local st, act, opn = self:SyncStatus(s, saved, seen)
    status[i], info[i] = st, { active = act or {}, open = opn or {} }
    if st then r.questSteps = r.questSteps + 1 end
    if st == "done" then r.done = r.done + 1 end
    for _, row in ipairs(act or {}) do r.activeIds[row.id] = true end
    local w = WEIGHT[st] or 0
    -- an optional pickup not taken (often one the server does not offer) barely holds the position back
    if st == "open" and Steps.FlagOn and Steps.FlagOn(s, "optional") then w = -0.3 end
    sum = sum + w
    if sum > best + 1e-6 then best, frontier = sum, i end
  end
  -- land on the first step after the cut that still asks something of the player
  local target = frontier + 1
  while target <= n do
    local s = g.steps[target]
    local st = status[target]
    local skippable = not visibleFor(s, saved) or st == "done" or (st == nil and questStep(s) and C.EvalStatic(s.when))
    if not skippable then break end
    target = target + 1
  end
  -- travel and errands between the last proven step and the next quest step cannot be proven from quest
  -- state; if the player already stands at a later point of that stretch, start there instead
  if target <= n and LF.API.PlayerPosition then
    local map, x, y = LF.API.PlayerPosition()
    if map then
      local stop = target
      while stop <= n and status[stop] ~= "open" and status[stop] ~= "active" do stop = stop + 1 end
      -- earliest match: a town's flight master, inn and quest givers share coordinates
      for k = target + 1, math.min(stop, n) do
        if visibleFor(g.steps[k], saved) and standingAt(g, g.steps[k], map, x, y) then target = k; break end
      end
    end
  end
  r.finished = target > n
  for i = 1, n do
    local st = status[i]
    if i > frontier and (st == "open" or st == "active") then r.open = r.open + 1 end
    if st == "active" then
      r.active = r.active + 1
      for _, row in ipairs(info[i].active) do
        local x = { index = i, id = row.id, verb = row.verb, state = self:QuestState(row.id), eligible = true }
        r.activeRows[#r.activeRows + 1] = x
        if i < target then r.behind[#r.behind + 1] = x end
      end
    end
    if i < target and st == "open" then
      for _, row in ipairs(info[i].open) do
        if row.verb == "accept" then r.missing[#r.missing + 1] = { index = i, id = row.id, verb = row.verb, state = "NOT_ACCEPTED", eligible = true } end
      end
    end
  end
  r.frontier, r.status = frontier, status
  r.target = math.min(target, n)
  return r
end

function Steps:RouteEvidence()
  local g, p = self.guide, self:Progress()
  if not g then return { frontier = 0, active = {}, missing = {}, target = 1, reason = "no guide" } end
  local r = self:RoutePosition(g, p)
  r.active = r.activeRows
  if r.finished then r.reason = "every quest in this guide is done"
  elseif r.frontier == 0 then r.reason = "no confirmed quest progress in this guide"
  else r.reason = string.format("%d quest steps proven done, route cut after step %d", r.done, r.frontier) end
  return r
end

function Steps:CatchUp(resync)
  local g = self.guide
  if not g or #g.steps == 0 then return false end
  local p = self:Progress()
  LF.Player:Refresh(true)
  LF.API.RefreshQuestHistory()
  if resync then
    p.syncPicked = nil
    p.manual = p.manual or {}
    -- Recheck quest steps only; retain completed travel/training and other manual history.
    for _, s in ipairs(g.steps) do
      if questStep(s) then p.done[s.id], p.manual[s.id] = nil, nil end
    end
  end
  -- Rebuild verified completion records before evaluating label prerequisites.
  for _, s in ipairs(g.steps) do
    if questStep(s) and C.Eval(s.when) then
      if self:StepDone(s) then self:MarkDone(s) else p.done[s.id] = nil end
    end
  end
  local r = self:RouteEvidence()
  local old = self.index
  self.index, self.hold = r.target, nil
  self.reachedStep, self.reached, self.passed, self.seeded = nil, nil, nil, nil
  LF.Print("SmartPath: step %d (was %d): %s", r.target, old, r.reason)
  self:ReportBehind(r)
  return false
end

--- Tell the player what Sync left behind: quests still in the log before the new position, and pickups
--- passed by (quests the server may not offer). Nothing is marked done for them.
function Steps:ReportBehind(r)
  local seen, names = {}, {}
  for _, row in ipairs(r.behind or {}) do
    if not seen[row.id] then
      seen[row.id] = true
      names[#names + 1] = LF.Text and LF.Text.Name and LF.Text.Name(self.guide, "quest", row.id) or tostring(row.id)
    end
  end
  if #names > 0 then LF.Print("Still in your log from earlier in this guide: %s (steps kept; /sp syncdebug)", table.concat(names, ", ")) end
  local missed = {}
  for _, row in ipairs(r.missing or {}) do
    if not seen[row.id] then seen[row.id] = true; missed[#missed + 1] = row.id end
  end
  if #missed > 0 then LF.Print("%d earlier pickup(s) passed by, never accepted. /sp syncmissed to go back, or /sp unavailable <questID> if this server lacks one.", #missed) end
end

function Steps:Resync()
  if not self.guide then return end
  self:CatchUp(true)
  self:Update(true)
end

function Steps:SyncDebug()
  if not self.guide then return end
  LF.Player:Refresh(true)
  local count, source = LF.API.RefreshQuestHistory()
  local r = self:RouteEvidence()
  LF.Print("Quest history: %d IDs (%s); active log: %d", count or 0, source or "unknown", #LF.API.QuestLog())
  LF.Print("Current %d; suggested %d; evidence through %d: %s", self.index, r.target, r.frontier, r.reason)
  for _, row in ipairs(r.active) do LF.Print("Step %d: %s %d [%s]%s", row.index, row.verb, row.id, row.state, row.index < r.target and " (behind)" or "") end
  local seen = {}
  for _, row in ipairs(r.missing) do
    if row.index < r.target and not seen[row.id] then
      LF.Print("Earlier pickup step %d: quest %d (availability unverified)", row.index, row.id)
      seen[row.id] = true
    end
  end
  local acct = ScorpioPathfinderDB and ScorpioPathfinderDB.unavailableQuests
  local list = {}
  for id in pairs(acct or {}) do list[#list + 1] = tostring(id) end
  if #list > 0 then table.sort(list); LF.Print("Marked unavailable on this server: %s", table.concat(list, ", ")) end
end

function Steps:SyncMissed()
  if not self.guide then return end
  LF.API.RefreshQuestHistory()
  local r = self:RouteEvidence()
  for _, row in ipairs(r.missing) do
    if row.eligible and row.index < self.index then
      local p = self:Progress()
      p.syncPicked = true
      if LF.db.skippedQuests then LF.db.skippedQuests[row.id] = nil end
      p.done[self.guide.steps[row.index].id] = nil
      if p.manual then p.manual[self.guide.steps[row.index].id] = nil end
      self:JumpTo(row.index)
      LF.Print("Earlier pickup: quest %d; availability unverified", row.id)
      return
    end
  end
  LF.Print("No earlier eligible unaccepted pickup found.")
end

-- Explicit Smart Sync selection: keep recorded history and do not run CatchUp.
function Steps:SyncTo(id, index)
  local g = LF.guides[id]
  if not g or not g.steps[index] or not LF:GuideApplies(g) then return false end
  self.guide, self.index, self.hold, self.carried = g, index, nil, nil
  self.reachedStep, self.reached, self.passed, self.seeded = nil, nil, nil, nil
  LF.db.currentGuide = id
  local p = self:Progress()
  p.index, p.picked, p.syncPicked = index, true, true
  -- Reopen only the chosen step if it was manually skipped; preserve all other records.
  p.done[g.steps[index].id] = nil
  if p.manual then p.manual[g.steps[index].id] = nil end
  self:Update()

	if LF.UI and LF.UI.Refresh then
		LF.UI:Refresh(true)
	end

	LF.Print("Smart Sync: %s, step %d", g.title or id, self.index)
  return true
end

function Steps:Reset()
  if not self.guide or not LF.db then return end
  LF.db.progress[self.guide.id] = { index = 1, done = {} }
  self.index = 1
  self:Update()
end

--- Is a step shown to this character right now?
function Steps:Visible(step)
  if not C.Eval(step.when) then return false end
  local p = self:Progress()
  local req = prop(step, "requires")
  if req and req ~= "next" and not p.done[req] then return false end
  if step.flags then
    for flag, cond in pairs(step.flags) do
      if cond ~= true and not C.Eval(cond) then step._inactiveFlag = flag end
    end
  end
  return true
end

local function flagOn(step, flag)
  local v = step.flags and step.flags[flag]
  if v == nil then return false end
  if v == true then return true end
  return C.Eval(v)
end
Steps.FlagOn = flagOn

--- Does a step run alongside the steps after it instead of holding the guide? `complete-with` steps do (until
--- their own actions or the step they are completed with are done) and so do `sticky` ones (until their own
--- actions are done): killing boars on the way while the route goes on, as RestedXP's #completewith and
--- Zygor's sticky steps.
function Steps:Carries(step)
  return prop(step, "complete-with") ~= nil or flagOn(step, "sticky")
end

--- The step a `complete-with` step ends with: the labeled one (or the next visible step for `next`). When
--- the labeled step is not for this character, the next visible step after it stands in.
function Steps:WithStep(step)
  local cw = prop(step, "complete-with")
  if not cw or not self.guide then return nil end
  local steps = self.guide.steps
  local from
  if cw == "next" then
    from = step.index + 1
  else
    for _, s in ipairs(steps) do
      if s.id == cw then
        if self:Visible(s) then return s end
        from = from or s.index
      end
    end
  end
  for i = from or #steps + 1, #steps do
    if steps[i] ~= step and self:Visible(steps[i]) then return steps[i] end
  end
  return nil
end

--- Steps behind the current one that still run alongside it, in guide order (worked out by Update).
function Steps:Carried()
  return self.carried or {}
end

--- What the player works on right now: the current step first (it wins where steps compete, e.g. for a
--- gossip option or the arrow), then the carried ones.
function Steps:Working()
  if self:AtEnd() then return {} end
  local out = { self:Current() }
  for _, s in ipairs(self:Carried()) do out[#out + 1] = s end
  return out
end

local function zoneId(guide, zone)
  if type(zone) == "number" then return zone end
  local z = guide.names and guide.names.zone and guide.names.zone[zone]
  return z
end

--- Whether the player stands in the zone with map id `target`: on its map or a micro map inside it (a cave, a
--- city's inner map), climbing micro maps to their parent; a dungeon below the zone is not the zone.
--- nil when the player's map is unknown.
local function inZoneMap(target)
  local m, guard = LF.Player.state.mapId, 0
  if not m then return nil end
  while m and guard < 10 do
    if m == target then return true end
    local info = C_Map.GetMapInfo and C_Map.GetMapInfo(m)
    if not info or info.mapType ~= 5 then break end -- Enum.UIMapType.Micro
    m, guard = info.parentMapID, guard + 1
  end
  return false
end

--- Distance in yards from the player to a goto action, or nil when unknown.
function Steps:GotoDistance(action)
  if not HBD or not self.guide then return nil end
  local a = action.args
  local map = zoneId(self.guide, a[1])
  if not map or type(a[2]) ~= "number" or type(a[3]) ~= "number" then return nil end
  local px, py, pinst = HBD:GetPlayerWorldPosition()
  if not px then return nil end
  local tx, ty, tinst = HBD:GetWorldCoordinatesFromZone(a[2] / 100, a[3] / 100, map)
  if not tx or tinst ~= pinst then return nil end
  return HBD:GetWorldDistance(pinst, px, py, tx, ty)
end

--- gotos and waypoints of the current step reached so far (action table -> true). The arrow marks them
--- when the player gets within their radius; a new current step starts with none.
function Steps:Reached()
  local cur = self:Current()
  if self.reachedStep ~= cur then
    -- the carried steps go on, and so do the places they reached or went past
    local keep, keepPassed, keepSeeded = {}, {}, {}
    for _, s in ipairs(self:Carried()) do
      if self.seeded and self.seeded[s] then keepSeeded[s] = true end
      for _, a in ipairs(s.actions or {}) do
        if self.reached and self.reached[a] then keep[a] = true end
        if self.passed and self.passed[a] then keepPassed[a] = true end
      end
    end
    self.reachedStep = cur
    self.reached, self.passed, self.seeded = keep, keepPassed, keepSeeded
  end
  return self.reached
end

--- Points of the current step's route the player has gone beyond without reaching them (action table -> true):
--- the arrow skips them, but unlike Reached() they never complete a goto. Map.lua fills it; it resets with Reached().
function Steps:Passed()
  self:Reached()
  return self.passed
end

--- Steps whose route Map.lua has already started from where the player stood when the step came up (step -> true).
function Steps:Seeded()
  self:Reached()
  return self.seeded
end

--- true = done, false = not yet, nil = manual (no automatic completion).
function Steps:QuestState(id)
    if not id then return "UNKNOWN" end

    if LF.API.QuestCompleted(id) then
        return "TURNED_IN"
    end

    if C_QuestLog or GetNumQuestLogEntries then
        if LF.API.QuestOnLog(id) then
            local ready = LF.API.QuestReady(id)
            if ready == true or ready == 1 then
                return "READY"
            end

            return "ACTIVE"
        end

        return "NOT_ACCEPTED"
    end

    return "UNKNOWN"
end

function Steps:ActionDone(action)
  if action.when and not C.Eval(action.when) then return true end -- not applicable counts as done
  local v, a, o = action.verb, action.args or {}, action.opts or {}
  local id = a[1]
  if (v == "accept" or v == "turnin") and o.any then
    -- `any`: one of them is enough (the day's dailies are some of the quests listed)
    for _, q in ipairs(a) do
      if self:ActionDone({ verb = v, args = { q }, opts = {} }) then return true end
    end
    return false
  elseif (v == "accept" or v == "turnin") and #a > 1 then
    -- several quests (RestedXP's acceptmultiple/turninmultiple): the step needs every one of them
    for _, q in ipairs(a) do
      if type(q) == "number" and not self:ActionDone({ verb = v, args = { q }, opts = o }) then return false end
    end
    return true
  elseif v == "accept" then
    local state = self:QuestState(id)

    return state == "TURNED_IN"
        or state == "ACTIVE"
        or state == "READY"
        or (state == "NOT_ACCEPTED" and self:QuestSkipped(id))
  elseif v == "turnin" then
    local state = self:QuestState(id)

    if state == "TURNED_IN" then return true end

    if state == "NOT_ACCEPTED"
        and (o["skip-missing"] or self:QuestSkipped(id)) then
        return true
    end

    return false
  elseif v == "abandon" then
    return not (C_QuestLog.IsOnQuest and C_QuestLog.IsOnQuest(id))
  elseif v == "complete" then
    local state = self:QuestState(id)

    if state == "TURNED_IN"
        or state == "READY" then
        return true
    end

    if state == "NOT_ACCEPTED"
        and (o["skip-missing"] or self:QuestSkipped(id)) then
        return true
    end
    if state ~= "ACTIVE" then return false end
    if not o.objective and not o.count then
      return LF.API.QuestObjectivesDone(id)
    end
    local _, done, need, finished = LF.Text.Objective(id, o.objective)
    -- `count=` below the game's number is a partial objective (RXP's objMax)
    local count = tonumber(o.count)
    if count and done then return done >= count end
    if finished ~= nil then return finished end
    if done and need and need > 0 then return done >= need end
    return LF.API.QuestReady(id)
  elseif v == "collect" then
    -- the item is no longer needed once the quest it is for is turned in
    if o["for"] and questDone(o["for"]) then return true end
    return LF.API.GetItemCount(id, true) >= (tonumber(o.count) or 1)
  elseif v == "grind" then
    -- `grind 5 xp=1850`: 1850 XP into level 5
    local level, want = UnitLevel("player") or 1, tonumber(id) or 0
    if level ~= want or not o.xp then return level >= want end
    return (UnitXP and UnitXP("player") or 0) >= (tonumber(o.xp) or 0)
  elseif v == "train" then
    for _, s in ipairs(a) do
      if not LF.API.IsSpellKnown(s) then return false end
    end
    return true
  elseif v == "enter" or v == "tram" then
    -- in the zone (for tram, the city the Deeprun Tram goes to): by map id when the import resolved the name,
    -- so a German client and the studio's aliases work, else by the zone's name (a dungeon has no map id).
    -- `subzone` compares the subzone's text, as subzones have no map of their own.
    local p = LF.Player.state
    local name = tostring(id):lower()
    if o.subzone and (p.subzone or ""):lower() == name then return true end
    local target = zoneId(self.guide, id)
    local inside = target and inZoneMap(target)
    if inside ~= nil then return inside end
    return (p.zone or ""):lower() == name
  elseif v == "leave" then
    -- done once the player is no longer in the zone, by map id as for enter
    local p = LF.Player.state
    local target = zoneId(self.guide, id)
    local inside = target and inZoneMap(target)
    if inside ~= nil then return not inside end
    if not p.zone or p.zone == "" then return nil end
    return p.zone:lower() ~= tostring(id):lower()
  elseif v == "hearth" then
    -- `hearth set=Place` is done once the hearthstone is bound there; using the hearthstone is manual
    if o.set and LF.Services then return LF.Services:HomeDone(action) end
return LF.Automation and LF.Automation.hearted
    and LF.Automation.hearted[action] or false
  elseif v == "taxi" then
    return LF.Automation and LF.Automation:KnowsTaxi(id)
  elseif v == "fly" then
    if not LF.Automation then return nil end
    return LF.Automation.flown[action] or false
  elseif v == "deathskip" then
    -- done once the player is alive again after dying on this step (the Spirit Healer, as RestedXP's, or the corpse)
    return LF.Automation and LF.Automation.revived[action] or false
  elseif v == "goto" then
    -- RestedXP's rule: only `radius=` above 0 makes arriving a requirement. Without a radius the goto is
    -- just the arrow target, radius 0 is a map pin, and `optional` gotos never hold the step back.
    -- Once reached a goto stays reached (until the step changes), even after walking away.
    local r = tonumber(o.radius)
    if not r or r <= 0 or o.optional then return nil end
    local reached = self:Reached()
    if reached[action] then return true end
    local d = self:GotoDistance(action)
    if d == nil then return nil end
    if d <= r then reached[action] = true end
    return d <= r
  end
  return nil
end

--- A step is done when all its completable actions are done (and there is at least one),
--- or when the step it is completed with is done (a sticky one outlasts that step: only its own actions end it).
function Steps:StepDone(step)
  local p = self:Progress()
  if p.done[step.id] and (not questStep(step) or (p.manual and p.manual[step.id])) then return true end
  local with = not flagOn(step, "sticky") and self:WithStep(step)
  if with then
    -- a step further on is judged as it stands; one before this (a label pointing back) only by its record
    if with.index > step.index then
      if self:StepDone(with) then return true end
    elseif p.done[with.id] then
      return true
    end
  end
  local any, all = false, true
  local hasQuest, questsDone = false, true
  for _, a in ipairs(step.actions or {}) do
    if questAction(a) and C.Eval(a.when) then
      hasQuest = true
      if not self:ActionDone(a) then questsDone = false end
    end
  end
  local used, accepted
  for _, action in ipairs(step.actions or {}) do
    if action.verb == "use" and action.args then
      used = used or {}
      used[action.args[1]] = true
    end
  end
  for _, action in ipairs(step.actions or {}) do
    if COMPLETABLE[action.verb] and not (action.when and not C.Eval(action.when)) then
      local d
      if action.verb == "goto" and hasQuest and questsDone then
        d = true -- no need to visit an NPC for a quest already handled
      else
        d = self:ActionDone(action)
      end
      -- collect + use + accept: the item starts the quest and is gone once it has
      if d == false and action.verb == "collect" and used and used[action.args[1]] then
        if accepted == nil then
          accepted = false
          for _, a in ipairs(step.actions) do
            if a.verb == "accept" then
              accepted = self:ActionDone(a)
              if not accepted then break end
            end
          end
        end
        d = accepted
      end
      if d ~= nil then
        any = true
        if not d then all = false end
      end
    end
  end
  return any and all
end

-- Steps completed together with this one find out in StepDone, and Update records them.
function Steps:MarkDone(step, manual)
  local p = self:Progress()
  p.done[step.id] = true
  if manual then p.manual = p.manual or {}; p.manual[step.id] = true end
end

local queued = false
function Steps:Queue()
  if queued or not C_Timer then return end
  queued = true
  C_Timer.After(0.2, function()
    queued = false
    Steps:Update()
  end)
end

--- Re-evaluate the current position: skip hidden steps and auto-advance over finished ones.
function Steps:TravelAlreadyDone(step, nextStep)
    if not nextStep or not self:Visible(nextStep) then
        return false
    end

    local travel = false

    for _, a in ipairs(step.actions or {}) do
        if a.verb == "goto" then
            travel = true
        else
            return false
        end
    end

    return travel and passed(nextStep) and self:StepDone(nextStep)
end

function Steps:Update(picked)
  local g = self.guide
  if not g then return end
  LF.Player:Refresh()
  local p = self:Progress()
  local steps = g.steps
  local guard = 0
  while self.index <= #steps and guard < #steps + 2 do
    guard = guard + 1
    local step = steps[self.index]
    if step == self.hold then
      break
    elseif not self:Visible(step) then
      self.index = self.index + 1
    elseif self:StepDone(step) or
    (self:TravelAlreadyDone(step, steps[self.index + 1])) then
      self:MarkDone(step)
      self.index = self.index + 1
    elseif self:Carries(step) then
      -- it goes on alongside the steps after it (Carried) instead of holding the guide
      self.index = self.index + 1
    else
      break
    end
  end
  if LF.Runs then LF.Runs:Observe() end
  if self.index > #steps then
    -- past the end: stay on the last step this character sees, never on a hidden one (a guide ending on a step
    -- for one class held every other class there, unable to finish it, so the next guide never loaded)
    self.index = self:LastVisible() or #steps
    -- the next guide in the chain that applies to this character (chapters for another game are passed over)
    local nextId, nextGuide = LF:NextGuide(g)
    if nextId and self:StepDone(steps[self.index]) then
      if picked then
        self.hold = steps[self.index]
      elseif LF:AutoNextGuide() then
        LF.Print("guide finished, continuing with %s", nextGuide.title or nextId)
        self:Load(nextId)
        return
      elseif not p.finishedNoted then
        p.finishedNoted = true
        LF.Print("guide finished, next: %s (/sp guide %s, or pick it from the guide list)", nextGuide.title or nextId, nextId)
      end
    end
  end
  p.index = self.index
  p.stepId = steps[self.index] and steps[self.index].id
  p.guideVersion = g.version
  self:Carry()
  if LF.UI and LF.UI.Refresh then LF.UI:Refresh() end
  if LF.Map and LF.Map.Refresh then LF.Map:Refresh() end
  if LF.Target then LF.Target:Refresh() end
  if LF.ItemButton then LF.ItemButton:Refresh() end
end

--- Work out the carried steps: those before the current one that run alongside the route and are not done
--- yet. The ones that got done are recorded.
function Steps:Carry()
  local g = self.guide
  local p = self:Progress()
  local carried = {}
  for i = 1, math.min(self.index, #g.steps + 1) - 1 do
    local s = g.steps[i]
    if self:Carries(s) and self:Visible(s) then
      if self:StepDone(s) then self:MarkDone(s) else carried[#carried + 1] = s end
    end
  end
  self.carried = carried
end

--- Tick a carried step off by hand (right-click in the step window), as `>` does for the current step.
function Steps:Dismiss(step)
  self:MarkDone(step, true)
  self:Update()
end

--- Manual navigation; moving forward marks the current step done.
function Steps:Advance(delta, manual)
  local g = self.guide
  if not g then return end
  if delta > 0 and manual then
    self:MarkDone(g.steps[self.index], true)
    -- skipping a pickup that is not in the log: remember the quest, so Sync and its later steps let it go
    self:SkipPickups(g.steps[self.index])
  end
  local i = self.index + delta
  while i >= 1 and i <= #g.steps and not self:Visible(g.steps[i]) do i = i + delta end
  if i < 1 or i > #g.steps then return end
  self:JumpTo(i)
if delta > 0 then
    self.hold = nil
    self:Update()
end
end

--- Record (or with `undo`, forget) this character's skipped pickups: accepts in `step` not in the log or done.
function Steps:SkipPickups(step, undo)
  if not step or not LF.db then return end
  LF.db.skippedQuests = LF.db.skippedQuests or {}
  for _, a in ipairs(step.actions or {}) do
    if a.verb == "accept" and C.Eval(a.when) then
      for _, id in ipairs(a.args or {}) do
        if type(id) == "number" then
          if undo then LF.db.skippedQuests[id] = nil
          elseif self:QuestState(id) == "NOT_ACCEPTED" then LF.db.skippedQuests[id] = true end
        end
      end
    end
  end
end

--- `/sp unavailable [questID | list | clear | remove <id>]`: quests this server never offers, for every
--- character. Without an id it marks the current step's pickups. Sync and the steps then pass them by.
function Steps:Unavailable(rest)
  ScorpioPathfinderDB = ScorpioPathfinderDB or {}
  ScorpioPathfinderDB.unavailableQuests = ScorpioPathfinderDB.unavailableQuests or {}
  local set = ScorpioPathfinderDB.unavailableQuests
  rest = (rest or ""):lower()
  local function name(id) return LF.Text and LF.Text.Name and self.guide and LF.Text.Name(self.guide, "quest", id) or tostring(id) end
  if rest == "list" then
    local list = {}
    for id in pairs(set) do list[#list + 1] = id end
    table.sort(list)
    for i, id in ipairs(list) do list[i] = id .. " " .. name(id) end
    LF.Print(#list > 0 and ("Unavailable on this server: " .. table.concat(list, ", ")) or "No quests marked unavailable.")
    return
  elseif rest == "clear" then
    ScorpioPathfinderDB.unavailableQuests = {}
    LF.Print("Unavailable quest list cleared.")
  elseif rest:match("^remove%s+%d+$") then
    local id = tonumber(rest:match("%d+"))
    set[id] = nil
    LF.Print("Quest %d is no longer marked unavailable.", id)
  elseif tonumber(rest) then
    local id = tonumber(rest)
    set[id] = true
    LF.Print("Quest %d (%s) marked unavailable on this server.", id, name(id))
  else
    local step = self.guide and self:Current()
    local marked = {}
    for _, a in ipairs(step and step.actions or {}) do
      if questAction(a) and C.Eval(a.when) then
        for _, id in ipairs(questIds(a)) do
          if self:QuestState(id) == "NOT_ACCEPTED" then set[id] = true; marked[#marked + 1] = id .. " " .. name(id) end
        end
      end
    end
    if #marked == 0 then LF.Print("Usage: /sp unavailable <questID> | list | clear | remove <questID> (no id: the current step's quests that are not in your log)"); return end
    LF.Print("Marked unavailable on this server: %s", table.concat(marked, ", "))
  end
  self.hold = nil
  self:Update()
end

--- Manual jump to step i (the step window's click, and the < > buttons). Going back un-does the steps in
--- between so they can be redone. Landing on a step that is already complete holds it there instead of
--- auto-advancing straight off it again, until the player navigates.
function Steps:JumpTo(i)
  local g = self.guide
  if not g or not g.steps[i] then return end
  local p = self:Progress()
  if i < self.index then
    for j = i, self.index do
      p.done[g.steps[j].id] = nil
      if p.manual then p.manual[g.steps[j].id] = nil end
      self:SkipPickups(g.steps[j], true)
    end
  end
  self.index = i
  p.index = i
  p.stepId, p.guideVersion = g.steps[i].id, g.version
  self.hold = self:StepDone(g.steps[i]) and g.steps[i] or nil
  self:Carry()
  if LF.Runs then LF.Runs:Observe() end
  if LF.UI and LF.UI.Refresh then LF.UI:Refresh() end
  if LF.Map and LF.Map.Refresh then LF.Map:Refresh() end
  if LF.Target then LF.Target:Refresh() end
  if LF.ItemButton then LF.ItemButton:Refresh() end
end

--- Index of the guide's last step this character sees, or nil when it sees none.
function Steps:LastVisible()
  local g = self.guide
  if not g then return nil end
  for i = #g.steps, 1, -1 do
    if self:Visible(g.steps[i]) then return i end
  end
  return nil
end

--- Has the character played the guide to its end: past its last step, or on the last one it sees with it done?
function Steps:AtEnd()
  local g = self.guide
  if not g then return false end
  if self.index > #g.steps then return true end
  local last = self:LastVisible()
  return last ~= nil and self.index >= last and self:StepDone(g.steps[last])
end

function Steps:Current()
  return self.guide and self.guide.steps[self.index]
end

--- The steps quest automation acts for: the carried steps and the current step, plus following visible steps
--- while the ones before them are already done (the engine advances a moment after events, and the same NPC often hands in one
--- step's quest and gives the next step's). At most a few steps.
function Steps:Active()
  local out = {}
  if not self.guide then return out end
  for _, s in ipairs(self:Carried()) do out[#out + 1] = s end
  for i = self.index, math.min(#self.guide.steps, self.index + 5) do
    local s = self.guide.steps[i]
    if i == self.index or self:Visible(s) then
      out[#out + 1] = s
      if not self:StepDone(s) then break end
    end
  end
  -- the same quest giver's other pickups a few steps on: at one NPC every quest the guide wants is taken in
  -- one visit, whatever order the steps list them (and an optional pickup the server lacks holds none back)
  local here = self:PickupSpot(self:Current())
  if here then
    local have = {}
    for _, s in ipairs(out) do have[s] = true end
    for i = self.index + 1, math.min(#self.guide.steps, self.index + 8) do
      local s = self.guide.steps[i]
      if self:Visible(s) and not have[s] then
        local spot = self:PickupSpot(s)
        if spot and spot.map == here.map and math.abs(spot.x - here.x) <= 1.5 and math.abs(spot.y - here.y) <= 1.5 then
          out[#out + 1] = s
        elseif self:SpotOf(s) then
          break -- the route moves somewhere else
        end
      end
    end
  end
  return out
end

--- A step's first goto point as { map, x, y }, or nil.
function Steps:SpotOf(step)
  for _, a in ipairs(step and step.actions or {}) do
    if (a.verb == "goto" or a.verb == "waypoint") and a.args and type(a.args[2]) == "number" and type(a.args[3]) == "number" then
      local z = a.args[1]
      local map = type(z) == "number" and z or (self.guide.names and self.guide.names.zone and self.guide.names.zone[z]) or z
      return { map = map, x = a.args[2], y = a.args[3] }
    end
  end
  return nil
end

--- The spot of a step that accepts a quest, or nil.
function Steps:PickupSpot(step)
  if not step then return nil end
  for _, a in ipairs(step.actions or {}) do
    if a.verb == "accept" then return self:SpotOf(step) end
  end
  return nil
end

--- The item a step's `reward` lines name for a quest: the first line for that quest whose `when` holds
--- (a line without `when` is the default, written last). nil when the step names none.
function Steps:RewardFor(step, questId)
  for _, a in ipairs(step.actions or {}) do
    if a.verb == "reward" and a.args and a.args[1] == questId and not (a.when and not LF.Conditions.Eval(a.when)) then
      return a.args[2]
    end
  end
  return nil
end

--- Next visible, not-done steps after the current one.
function Steps:Upcoming(n)
  local out = {}
  if not self.guide then return out end
  for i = self.index + 1, #self.guide.steps do
    local s = self.guide.steps[i]
    if self:Visible(s) and not self:StepDone(s) then
      out[#out + 1] = s
      if #out >= n then break end
    end
  end
  return out
end

--- `/sp why`: explain why the current step shows and why the hidden steps around it don't.
function Steps:Explain()
  local g = self.guide
  if not g then return end
  local cur = g.steps[self.index]
  LF.Print("step %d shown; condition: %s", self.index, C.Describe(cur.when))
  for i = math.max(1, self.index - 3), math.min(#g.steps, self.index + 3) do
    local s = g.steps[i]
    if i ~= self.index and not self:Visible(s) then
      local f = C.FirstFailure(s.when)
      LF.Print("step %d hidden: %s", i, f and ("fails " .. C.Describe(f)) or (prop(s, "requires") and ("requires " .. prop(s, "requires"))) or "condition")
    end
  end
end
