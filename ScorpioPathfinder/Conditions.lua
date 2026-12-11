-- Evaluator for compiled `when` expressions (prefix trees produced by guide authoring tools).
local LF = ScorpioPathfinder
LF.Conditions = {}
local C = LF.Conditions
local ops = {}

local function lower(v) return type(v) == "string" and v:lower() or v end

local function compare(actual, cmp, expected)
  if cmp == "is" or cmp == "==" then return lower(actual) == lower(expected) end
  if cmp == "is not" or cmp == "!=" then return lower(actual) ~= lower(expected) end
  local a, b = tonumber(actual), tonumber(expected)
  if a == nil or b == nil then return false end
  if cmp == "<" then return a < b elseif cmp == "<=" then return a <= b
  elseif cmp == ">" then return a > b elseif cmp == ">=" then return a >= b end
  return false
end

local subjects = {}
function subjects.race(p) return p.race end
function subjects.class(p) return p.class end
function subjects.faction(p) return p.faction end
function subjects.level(p) return p.level end
function subjects.game(p) return p.game end
function subjects.season(p) return p.season end
function subjects.xprate(p) return p.xprate end
function subjects.locale(p) return p.locale end
function subjects.zone(p) return p.zone end
function subjects.subzone(p) return p.subzone end
function subjects.gender(p) return p.gender end
function subjects.phase(p) return p.phase end
function subjects.money(p) return p.money end
function subjects.tag() return nil end

-- `dungeon is X` / `dungeon is not X`: is the option named X enabled?
local function dungeonTest(cmp, value)
  local on = LF.Player:DungeonEnabled(value)
  if cmp == "is" or cmp == "==" then return on end
  if cmp == "is not" or cmp == "!=" then return not on end
  return false
end

ops["and"] = function(e)
  for i = 2, #e do if not C.Eval(e[i]) then return false end end
  return true
end
ops["or"] = function(e)
  for i = 2, #e do if C.Eval(e[i]) then return true end end
  return false
end
ops["not"] = function(e) return not C.Eval(e[2]) end
function ops.cmp(e)
  local subject, cmp, value = e[2], e[3], e[4]
  if subject == "dungeon" then return dungeonTest(cmp, value) end
  local get = subjects[subject]
  if not get then return false end
  return compare(get(LF.Player.state), cmp, value)
end
ops["in"] = function(e)
  -- `dungeon in (RFC, WC)`: is any of the options named enabled?
  if e[2] == "dungeon" then
    for _, v in ipairs(e[3]) do if dungeonTest("is", v) then return true end end
    return false
  end
  local get = subjects[e[2]]
  local actual = get and lower(get(LF.Player.state))
  for _, v in ipairs(e[3]) do if lower(v) == actual then return true end end
  return false
end
function ops.notin(e) return not ops["in"](e) end
function ops.flag(e)
  local p = LF.Player.state
  local name = e[2]
  if name == "hardcore" then return p.hardcore
  elseif name == "softcore" then return not p.hardcore
  elseif name == "grouped" then return p.grouped
  elseif name == "solo" then return not p.grouped
  elseif name == "flying" then return p.flying
  elseif name == "dead" then return p.dead
  elseif name == "ssf" then return p.ssf end
  return false
end

-- ---- tests against game state ----------------------------------------------

local function questState(id)
  if LF.API.QuestCompleted(id) then return "completed" end
  if LF.API.QuestOnLog(id) then
    local ready = LF.API.QuestReady(id)
    if ready == true or ready == 1 then return "complete" end
    return "active"
  end
  return "available"
end

local function skillRank(name)
  name = name:lower()
  for _, s in ipairs(LF.API.SkillLines()) do
    if not s.header and s.name and s.name:lower() == name then return s.rank or 0 end
  end
  return 0
end

local STANDING = { hated = 1, hostile = 2, unfriendly = 3, neutral = 4, friendly = 5, honored = 6, revered = 7, exalted = 8 }
-- by name, or by faction id (as RestedXP guides give them: `.reputation 932,friendly`)
local function repStanding(key)
  local id, name = tonumber(key), key:lower()
  for _, f in ipairs(LF.API.Factions()) do
    if (id and f.id == id) or (not id and f.name and f.name:lower() == name) then return f.standing or 0 end
  end
  return 0
end

local tests = {}

function tests.taxi(key, cmp, value)
  if value ~= "known" then return false end
  local known = LF.Automation and LF.Automation:KnowsTaxi(key)
  return compare(known == true, cmp, true)
end
function tests.quest(key, cmp, value)
  local state = questState(key)
  if value == "active" then return compare(state == "active" or state == "complete", cmp, true) end
  return compare(state == value, cmp, true)
end
function tests.item(key, cmp, value) return compare(LF.API.GetItemCount(key, true), cmp, value) end
function tests.spell(key, cmp, value)
  local known = LF.API.IsSpellKnown(key)
  if value == "known" then return compare(known, cmp, true) end
  return false
end
function tests.aura(key, cmp, value)
  local found = LF.API.HasAura(key)
  if value == "active" then return compare(found, cmp, true) end
  return false
end
function tests.skill(key, cmp, value) return compare(skillRank(tostring(key)), cmp, value) end
function tests.rep(key, cmp, value)
  local want = STANDING[lower(value)] or tonumber(value) or 0
  return compare(repStanding(tostring(key)), cmp, want)
end

function ops.test(e)
  local fn = tests[e[2]]
  if not fn then return false end
  local ok, res = pcall(fn, e[3], e[4], e[5])
  return ok and res or false
end

--- Evaluate a compiled expression; nil/empty expressions are true.
function C.Eval(e)
  if e == nil then return true end
  local op = ops[e[1]]
  if not op then return false end
  return op(e) and true or false
end

--- Like Eval, but quest-state tests count as "could hold". Sync uses it to ask whether a step is for this
--- character at all (race, class, level gates…), independent of quests: guides hide a quest's steps once it
--- is accepted or turned in, and those hidden steps are exactly the evidence of how far the route got.
local function static(e)
  if e == nil then return true end
  local op = e[1]
  if op == "test" and e[2] == "quest" then return nil end
  if op == "and" then
    local unknown = false
    for i = 2, #e do
      local v = static(e[i])
      if v == false then return false elseif v == nil then unknown = true end
    end
    if unknown then return nil end
    return true
  elseif op == "or" then
    local unknown = false
    for i = 2, #e do
      local v = static(e[i])
      if v == true then return true elseif v == nil then unknown = true end
    end
    if unknown then return nil end
    return false
  elseif op == "not" then
    local v = static(e[2])
    if v == nil then return nil end
    return not v
  end
  return C.Eval(e)
end
function C.EvalStatic(e)
  return static(e) ~= false
end

--- Human-readable form of an expression (for `/sp why`).
function C.Describe(e)
  if e == nil then return "always" end
  local op = e[1]
  if op == "and" or op == "or" then
    local parts = {}
    for i = 2, #e do parts[#parts + 1] = C.Describe(e[i]) end
    return "(" .. table.concat(parts, " " .. op .. " ") .. ")"
  elseif op == "not" then return "not " .. C.Describe(e[2])
  elseif op == "cmp" then return string.format("%s %s %s", e[2], e[3], tostring(e[4]))
  elseif op == "in" or op == "notin" then return string.format("%s %s (%s)", e[2], op == "in" and "in" or "not in", table.concat(e[3], ", "))
  elseif op == "test" then return string.format("%s %s %s %s", e[2], tostring(e[3]), e[4], tostring(e[5]))
  elseif op == "flag" then return e[2] end
  return "?"
end

--- First failing leaf of an expression, or nil when it holds.
function C.FirstFailure(e)
  if e == nil then return nil end
  local op = e[1]
  if op == "and" then
    for i = 2, #e do local f = C.FirstFailure(e[i]); if f then return f end end
    return nil
  elseif op == "or" then
    if C.Eval(e) then return nil end
    return e
  end
  if C.Eval(e) then return nil end
  return e
end
