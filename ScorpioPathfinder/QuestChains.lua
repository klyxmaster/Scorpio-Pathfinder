local SP = ScorpioPathfinder
local Q = {}
SP.QuestChains = Q
-- Return missing quest requirements only when the expression can be satisfied
-- by changing quest state alone. Other failed gates (class, item, etc.) veto it.
function Q.Missing(expr, target, evaluate)
  if evaluate(expr) then return {} end
  if type(expr) ~= "table" then return nil end
  local op = expr[1]
  if op == "test" and expr[2] == "quest" and (expr[4] == "is" or expr[4] == "==") and (expr[5] == "completed" or expr[5] == "active") then
    if type(expr[3]) ~= "number" or expr[3] == target then return nil end
    return {[expr[3]]=true}
  end
  if op ~= "and" and op ~= "or" then return nil end
  local result, possible = {}, false
  for i=2,#expr do
    local m = Q.Missing(expr[i],target,evaluate)
    if not m and op == "and" then return nil end
    if m then
      possible = true
      for id in pairs(m) do result[id]=true end
    end
  end
  -- For OR, these are alternative candidates, not all required.
  if possible then return result end
end
function Q.Index(level, eligible, evaluate, completed, active)
  local gates, roots = {}, {}
  for _,gid in ipairs(SP.guideOrder) do
    local g=SP.guides[gid]
    if eligible(g) then
      local lo,hi = g.levels and g.levels[1],g.levels and g.levels[2]
      local near = lo and hi and level>=lo and level<=hi
      for _,s in ipairs(g.steps or {}) do
        for _,a in ipairs(s.actions or {}) do
          local id=a.args and a.args[1]
          if a.verb=="accept" and type(id)=="number" and not completed(id) and not active[id] then
            local missing=Q.Missing({"and",s.when or {"and"},a.when or {"and"}},id,evaluate)
            -- A quest offered via another already eligible step does not need catch-up.
            if missing then
              if next(missing)==nil then gates[id]=false
              elseif gates[id]~=false then
                gates[id]=gates[id] or {}
                for q in pairs(missing) do gates[id][q]=true end
              end
              if near then roots[id]=true end
            end
          end
        end
      end
    end
  end
  local needed, visited = {}, {}
  local function visit(id,root,depth)
    if depth>30 then return end
    visited[root]=visited[root] or {}
    if visited[root][id] then return end
    visited[root][id]=true
    for q in pairs(gates[id] or {}) do
      if q~=root and not completed(q) then
        needed[q]=needed[q] or root
        visit(q,root,depth+1)
      end
    end
  end
  for root in pairs(roots) do visit(root,root,0) end
  return needed
end
