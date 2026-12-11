-- Rendering of `{code text}` markup and objective progress text.
local SCORPIO = ScorpioPathfinder
SCORPIO.Text = {}
local T = SCORPIO.Text

local themeMarkup = { friendly=true, enemy=true, loot=true, warn=true, pick=true, buy=true }
T.colors = setmetatable({}, { __index = function(_, key)
  if themeMarkup[key] then return SCORPIO.Themes.Hex(key) end
end })

local function nameOf(guide, kind, id)
  local names = guide and guide.names and guide.names[kind]
  local n = names and (names[tonumber(id) or id] or names[tostring(id)])
  return n
end

--- Render markup for display. Entity braces use the guide's embedded names.
function T.Render(text, guide)
  if not text or text == "" then return "" end
  local out = {}
  local i, n = 1, #text
  while i <= n do
    local c = text:sub(i, i)
    if c == "\\" and i < n then
      out[#out + 1] = text:sub(i + 1, i + 1)
      i = i + 2
    elseif c == "{" then
      -- find the matching brace
      local depth, j = 0, i
      while j <= n do
        local d = text:sub(j, j)
        if d == "\\" then j = j + 1
        elseif d == "{" then depth = depth + 1
        elseif d == "}" then depth = depth - 1; if depth == 0 then break end end
        j = j + 1
      end
      local inner = text:sub(i + 1, j - 1)
      local code, rest = inner:match("^(%S+)%s*(.*)$")
      if not code then out[#out + 1] = inner
      elseif T.colors[code] then out[#out + 1] = T.colors[code] .. T.Render(rest, guide) .. "|r"
      elseif code == "color" then
        local hex, body = rest:match("^#?(%x%x%x%x%x%x)%s*(.*)$")
        out[#out + 1] = hex and ("|cFF" .. hex .. T.Render(body, guide) .. "|r") or T.Render(rest, guide)
      elseif code == "npc" or code == "quest" or code == "item" or code == "spell" or code == "zone" then
        local id, extra = rest:match("^(%S+)%s*(.*)$")
        local name = nameOf(guide, code, id) or (extra ~= "" and extra) or id
        if code == "npc" then out[#out + 1] = T.colors.friendly .. name .. "|r"
        elseif code == "item" then out[#out + 1] = T.colors.loot .. "[" .. name .. "]|r"
        else out[#out + 1] = name end
      else out[#out + 1] = T.Render(rest, guide) end
      i = j + 1
    else
      out[#out + 1] = c
      i = i + 1
    end
  end
  return table.concat(out)
end

--- Name of an entity referenced by an action argument, falling back to the id.
function T.Name(guide, kind, id)
  return nameOf(guide, kind, id) or tostring(id)
end

--- Objective progress for a quest: returns text, fulfilled, required, finished (nil when unknown).
function T.Objective(questId, objective)
  if not C_QuestLog or not C_QuestLog.GetQuestObjectives then return nil end
  local objectives = C_QuestLog.GetQuestObjectives(questId)
  if not objectives then return nil end
  local o
  if type(objective) == "number" then o = objectives[objective]
  elseif type(objective) == "string" then
    for _, x in ipairs(objectives) do if x.text and x.text:lower():find(objective:lower(), 1, true) then o = x; break end end
  else o = objectives[1] end
  if not o then return nil end
  -- the game's text already carries the count ("Kobold Vermin slain: 2/10"); callers add their own
  local text = o.text and o.text:gsub(":?%s*%d+%s*/%s*%d+%s*$", "")
  return text, o.numFulfilled or 0, o.numRequired or 0, o.finished
end

--- Progress of a `complete` action as done, need. `count=` (RXP's objMax, also filled in by the studio from
--- the quest text) is the target: it can be lower than the game's for a partial objective, and it gives
--- 0/N before the quest is in the log. Without it, the quest log's numbers (nil when unknown).
function T.Progress(action)
  local o = action.opts or {}
  local id = action.args[1]
  local _, done, need, finished = T.Objective(id, o.objective)
  local count = tonumber(o.count)

  if SCORPIO.API.QuestCompleted(id)
    or SCORPIO.API.QuestReady(id)
    or finished then
    local total = count or need
    if not total or total < 1 then total = 1 end
    return total, total
  end

  if count then return math.min(done or 0, count), count end
  return done, need
end

--- Default text for an action when the guide gives none.
function T.ActionText(action, guide, step)
  local v, a, o = action.verb, action.args or {}, action.opts or {}
  local function q(id) return T.Name(guide, "quest", id) end
  if v == "accept" then return "Accept " .. q(a[1])
  elseif v == "turnin" then
    -- the pick is only taken for the player when "Pick the guide's quest rewards" is on
    local on = SCORPIO.db and SCORPIO.db.settings and SCORPIO.db.settings.autoReward
    local item = on and step and #a == 1 and SCORPIO.Steps:RewardFor(step, a[1])
    if item then
      local name = nameOf(guide, "item", item) or (GetItemInfo and GetItemInfo(item)) or ("item " .. item)
      return "Turn in " .. q(a[1]) .. " (take " .. name .. ")"
    end
    return "Turn in " .. q(a[1])
  elseif v == "complete" then
    local text = T.Objective(a[1], o.objective)
    local done, need = T.Progress(action)
    local progress = need and need > 0 and string.format(" (%d/%d)", done or 0, need) or ""
    return (text or ("Complete " .. q(a[1]))) .. progress
  elseif v == "collect" then
    local have = SCORPIO.API.GetItemCount(a[1], true)
    local need = tonumber(o.count) or 1
    return string.format("Collect %s[%s]|r (%d/%d)", T.colors.loot, T.Name(guide, "item", a[1]), math.min(have, need), need)
  elseif v == "talk" then return "Talk to " .. T.colors.friendly .. T.Name(guide, "npc", a[1]) .. "|r"
  elseif v == "kill" then
    local names = {}
    for _, x in ipairs(a) do names[#names + 1] = T.colors.enemy .. tostring(x) .. "|r" end
    return "Kill " .. table.concat(names, ", ")
  elseif v == "target" or v == "scan" then
    local names = {}
    for _, x in ipairs(a) do names[#names + 1] = T.colors.enemy .. tostring(x) .. "|r" end
    return (v == "target" and "Target " or "Watch for ") .. table.concat(names, ", ")
  elseif v == "train" then return "Train " .. T.Name(guide, "spell", a[1])
  elseif v == "cast" then return "Cast " .. T.Name(guide, "spell", a[1])
  elseif v == "use" then return "Use " .. T.colors.loot .. "[" .. T.Name(guide, "item", a[1]) .. "]|r"
  elseif v == "buy" then return "Buy " .. (o.count and (tostring(o.count) .. "x ") or "") .. T.colors.loot .. "[" .. T.Name(guide, "item", a[1]) .. "]|r"
  elseif v == "grind" then return "Grind to level " .. tostring(a[1])
  elseif v == "goto" then return "Go to " .. tostring(a[1]) .. string.format(" %.1f, %.1f", tonumber(a[2]) or 0, tonumber(a[3]) or 0)
  elseif v == "enter" then return "Enter " .. tostring(a[1])
  elseif v == "leave" then return "Leave " .. tostring(a[1])
  elseif v == "fly" then return "Fly to " .. tostring(a[1])
  elseif v == "tram" then return "Take the Deeprun Tram to " .. tostring(a[1])
  elseif v == "taxi" then return "Get the flight path at " .. tostring(a[1])
  elseif v == "hearth" then return o.set and ("Set your hearthstone" .. (o.set ~= true and (" to " .. tostring(o.set)) or "")) or "Use your hearthstone"
  elseif v == "sell" then return "Sell junk"
  elseif v == "equip" then return "Equip " .. T.colors.loot .. "[" .. T.Name(guide, "item", a[1]) .. "]|r"
  elseif v == "destroy" then return "Destroy " .. T.colors.loot .. "[" .. T.Name(guide, "item", a[1]) .. "]|r"
  elseif v == "deposit" or v == "withdraw" then
    local names = {}
    for _, x in ipairs(a) do names[#names + 1] = T.colors.loot .. "[" .. T.Name(guide, "item", x) .. "]|r" end
    return (v == "deposit" and "Put in the bank: " or "Take from the bank: ") .. table.concat(names, ", ")
  elseif v == "stable" then return "Visit the stable master"
  elseif v == "abandon" then return "Abandon " .. q(a[1])
  elseif v == "link" then return tostring(a[1])
  elseif v == "wait" then return "Wait" .. (a[1] and (" " .. tostring(a[1]) .. "s") or "")
  elseif v == "deathskip" then return "Die to skip ahead"
  elseif v == "rxp" then return tostring(a[1]) end
  return v
end
