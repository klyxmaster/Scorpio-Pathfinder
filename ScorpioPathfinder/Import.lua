-- In-game import: a Lua port of guide authoring tools's .guide parser and compiler (the original authoring tools's src/core/v2:
-- tokens.ts, conditions.ts, parser.ts, compile.ts), plus SCORPIO1: paste strings ("SCORPIO1:" .. base64(raw deflate(text))).
-- Imported guides are kept as text in the account saved variables and compiled again at login.
local SCORPIO = ScorpioPathfinder
SCORPIO.Import = {}
local Import = SCORPIO.Import

local function set(list)
  local s = {}
  for _, v in ipairs(list) do s[v] = true end
  return s
end

-- What the parser and compiler need from the verb table (the original authoring tools's src/core/v2/verbs.ts): the bare
-- words each verb takes as flags, and the verbs whose first argument is a zone. tests/import.lua checks this
-- against verbs.ts.
local VERB_FLAGS = {
  ["goto"] = set({ "optional", "low" }),
  waypoint = set({ "low" }),
  path = set({ "loop" }),
  hearth = set({ "set" }),
  enter = set({ "subzone" }),
  complete = set({ "skip-missing" }),
  accept = set({ "daily", "any" }),
  turnin = set({ "daily", "skip-missing", "any" }),
  kill = set({ "scan" }),
  gossip = set({ "option", "id" }),
}
local ZONE_VERBS = set({ "goto", "waypoint", "path", "enter", "leave", "tram" })
local STEP_FLAGS = set({ "optional", "sticky", "loop", "hide-window", "no-checkbox" })
local TEXT_PROPS = set({ "title", "note", "notes", "author", "group" })
local FLAG_WORDS = set({ "optional", "loop", "scan", "daily", "set", "low", "subzone" })
local SUBJECTS = set({ "race", "class", "faction", "level", "game", "season", "xprate", "locale", "zone", "subzone", "dungeon", "gender", "phase", "money", "tag" })
local TEST_SUBJECTS = set({ "quest", "item", "spell", "skill", "rep", "aura", "taxi" })
local COND_FLAGS = set({ "hardcore", "softcore", "grouped", "solo", "flying", "dead", "ssf" })
local CMP_WORDS = set({ "==", "!=", "<", "<=", ">", ">=" })
-- forked-from: and contributors: are for the site and the studio: the site's compiler leaves them out of props too
local KNOWN_GUIDE_PROPS = set({ "title", "group", "games", "seasons", "faction", "races", "classes", "when", "levels", "next", "version", "forked-from", "contributors" })
local NAME_KINDS = set({ "npc", "quest", "item", "spell", "zone" })
Import.VERB_FLAGS, Import.STEP_FLAGS = VERB_FLAGS, STEP_FLAGS

local function trim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end

-- ---- tokenizer (tokens.ts) -----------------------------------------------------------------------------

--- Tokens of one logical line: { t = "num"|"str"|"sym", v = value, quoted = bool }. Errors are raised as strings.
local function tokenize(src)
  local out, i, n = {}, 1, #src
  while i <= n do
    local c = src:sub(i, i)
    if c:match("%s") then
      i = i + 1
    else
      local op = src:match("^[<>=!]=", i) or src:match("^[<>]", i)
      if op then
        out[#out + 1] = { t = "str", v = op, quoted = false }
        i = i + #op
      elseif c == "(" or c == ")" or c == "," or c == "=" then
        out[#out + 1] = { t = "sym", v = c }
        i = i + 1
      elseif c == '"' then
        local j, buf = i + 1, {}
        while j <= n and src:sub(j, j) ~= '"' do
          local d = src:sub(j, j)
          if d == "\\" and j < n then
            buf[#buf + 1] = src:sub(j + 1, j + 1)
            j = j + 2
          else
            buf[#buf + 1] = d
            j = j + 1
          end
        end
        if j > n then error("Unterminated string", 0) end
        out[#out + 1] = { t = "str", v = table.concat(buf), quoted = true }
        i = j + 1
      else
        local raw = src:match('^[^%s()=,"]+', i)
        if raw:match("^%-?%d+$") or raw:match("^%-?%d+%.%d+$") then
          out[#out + 1] = { t = "num", v = tonumber(raw) }
        else
          out[#out + 1] = { t = "str", v = raw, quoted = false }
        end
        i = i + #raw
      end
    end
  end
  return out
end
Import.tokenize = tokenize

local function isSym(t, v) return t and t.t == "sym" and t.v == v end
local function isWord(t, w) return t and t.t == "str" and not t.quoted and t.v == w end
local function tokText(t) return t.t == "sym" and t.v or tostring(t.v) end

-- ---- conditions (conditions.ts), compiled straight to the addon's prefix form (compile.ts compileExpr) -----

local function parseCondition(src)
  local toks = tokenize(src)
  local i = 1
  local function peek() return toks[i] end
  local function nxt() i = i + 1; return toks[i - 1] end
  local function value()
    local t = nxt()
    if not t then error("Expected a value", 0) end
    if isSym(t, "(") then
      local list = {}
      while peek() and not isSym(peek(), ")") do
        list[#list + 1] = value()
        if isSym(peek(), ",") then nxt() end
      end
      if not nxt() then error("Expected )", 0) end
      return list
    end
    if t.t == "sym" then error('Unexpected "' .. t.v .. '"', 0) end
    return t.v
  end
  local function cmp()
    local t = nxt()
    if not t or t.t ~= "str" then error("Expected a comparison", 0) end
    if t.v == "is" then
      if isWord(peek(), "not") then nxt(); return "is not" end
      return "is"
    end
    if not CMP_WORDS[t.v] then error('Unknown comparison "' .. t.v .. '"', 0) end
    return t.v
  end
  local orExpr
  local function atom()
    local t = peek()
    if not t then error("Unexpected end of condition", 0) end
    if isSym(t, "(") then
      nxt()
      local e = orExpr()
      if not isSym(nxt(), ")") then error("Expected )", 0) end
      return e
    end
    if isWord(t, "not") then nxt(); return { "not", atom() } end
    if t.t ~= "str" then error('Unexpected "' .. tokText(t) .. '"', 0) end
    nxt()
    local word = t.v
    if COND_FLAGS[word] then return { "flag", word } end
    if TEST_SUBJECTS[word] then
      local key = value()
      local c = cmp()
      return { "test", word, key, c, value() }
    end
    if not SUBJECTS[word] then error('Unknown subject "' .. word .. '"', 0) end
    if isWord(peek(), "in") or (isWord(peek(), "not") and isWord(toks[i + 1], "in")) then
      local negate = false
      if isWord(peek(), "not") then nxt(); negate = true end
      nxt()
      local v = value()
      return { negate and "notin" or "in", word, type(v) == "table" and v or { v } }
    end
    local c = cmp()
    return { "cmp", word, c, value() }
  end
  local function andExpr()
    local items = { atom() }
    while isWord(peek(), "and") do nxt(); items[#items + 1] = atom() end
    if #items == 1 then return items[1] end
    table.insert(items, 1, "and")
    return items
  end
  orExpr = function()
    local items = { andExpr() }
    while isWord(peek(), "or") do nxt(); items[#items + 1] = andExpr() end
    if #items == 1 then return items[1] end
    table.insert(items, 1, "or")
    return items
  end
  local e = orExpr()
  if i <= #toks then error('Unexpected "' .. tokText(toks[i]) .. '"', 0) end
  return e
end
Import.parseCondition = parseCondition

-- ---- document parser (parser.ts) ----------------------------------------------------------------------------

--- Where the first ` when ` outside a double-quoted string starts (its leading whitespace) and where its
--- expression starts, or nil.
local function unquotedWhen(src)
  local quoted, i, n = false, 1, #src
  while i <= n do
    local c = src:sub(i, i)
    if quoted then
      if c == "\\" then i = i + 1
      elseif c == '"' then quoted = false end
    elseif c == '"' then
      quoted = true
    elseif c:find("%s") then
      local s, e = src:find("^%s+when%s+", i)
      if s and e < n then return s, e + 1 end
    end
    i = i + 1
  end
end

--- Split a trailing `when <expr>` off `src`. Outside free text the split is at the first `when` that is not
--- inside a quoted string; for free text only a parseable expression is split.
--- Returns body, when (compiled) and an error message.
local function splitWhen(src, freeText)
  if not freeText then
    local cond
    if src:sub(1, 5) == "when " then
      cond = src:sub(6)
      src = ""
    else
      local s, e = unquotedWhen(src)
      if not s then return src end
      cond = src:sub(e)
      src = src:sub(1, s - 1)
    end
    local ok, res = pcall(parseCondition, cond)
    if ok then return src, res end
    return src, nil, "Bad condition: " .. tostring(res)
  end
  if src:sub(1, 5) == "when " then
    local ok, res = pcall(parseCondition, src:sub(6))
    if ok then return "", res end
    return "", nil, "Bad condition: " .. tostring(res)
  end
  -- the last " when " whose remainder parses, trying only the last three as the site's parser does, so a long note
  -- splits the same way in game and in the studio
  local starts, init = {}, 1
  while true do
    local s = src:find(" when ", init, true)
    if not s then break end
    starts[#starts + 1] = s
    init = s + 1
  end
  for k = #starts, math.max(1, #starts - 2), -1 do
    local s = starts[k]
    local ok, res = pcall(parseCondition, src:sub(s + 6))
    if ok then return src:sub(1, s - 1), res end
  end
  return src
end

local function tokensToValues(toks, err, verb)
  local verbFlags = VERB_FLAGS[verb] or {}
  local args, opts, i = {}, {}, 1
  local function value()
    local t = toks[i]
    i = i + 1
    if not t then return nil end
    if isSym(t, "(") then
      local list = {}
      while toks[i] and not isSym(toks[i], ")") do
        local v = value()
        if v ~= nil then list[#list + 1] = v end
        if isSym(toks[i], ",") then i = i + 1 end
      end
      if not toks[i] then err("Expected )") end
      i = i + 1
      return list
    end
    if t.t == "sym" then err('Unexpected "' .. t.v .. '"'); return nil end
    return t.v
  end
  while i <= #toks do
    local t, nextT = toks[i], toks[i + 1]
    if t.t == "str" and not t.quoted and isSym(nextT, "=") then
      i = i + 2
      local v = value()
      if v == nil then err("Missing value for option " .. t.v) else opts[t.v] = v end
    elseif t.t == "str" and not t.quoted and t.v:match("^%l[%w_%-]*$") and (verbFlags[t.v] or (not nextT and #args > 0 and FLAG_WORDS[t.v])) then
      opts[t.v] = true
      i = i + 1
    else
      local v = value()
      if v ~= nil then args[#args + 1] = v end
    end
  end
  return args, opts
end

--- Parse .guide text. Returns { guides = { ast… }, names = { npc = {}, … }, errors = { { line, message } } }.
--- A `names` block (written by the studio into SCORPIO1 strings) carries display names and zone ids:
---   names
---     npc 823 "Deputy Willem"
---     zone 1429 "Elwynn Forest"
function Import.Parse(src)
  local doc = { guides = {}, errors = {}, names = { npc = {}, quest = {}, item = {}, spell = {}, zone = {} } }
  local guide, step, lastAction, inNames, inReadme
  local lineNo = 0
  local function err(message) doc.errors[#doc.errors + 1] = { line = lineNo, message = message } end
  for rawLine in (src .. "\n"):gmatch("([^\n]*)\n") do
    lineNo = lineNo + 1
    local trimmed = trim(rawLine:gsub("\r$", ""))
    -- a README block runs over every indented or blank line under it, until one starts at the margin
    if inReadme and trimmed ~= "" and not rawLine:match("^%s") then inReadme = false end
    if inReadme then
      -- markdown for the guide's page on the site: the game has no use for it
    elseif (trimmed == "readme" or trimmed == "chain-readme") and not rawLine:match("^%s") then
      if not guide then err(trimmed .. " before any guide")
      elseif step then err(trimmed .. " goes after the guide's header, before its steps")
      else inReadme = true end
    elseif trimmed == "" or trimmed:sub(1, 2) == "--" then
      -- blank or comment
    elseif trimmed:match("^format%s+%d+$") then
      inNames = false
    elseif trimmed == "names" then
      inNames, guide, step, lastAction = true, nil, nil, nil
    elseif trimmed:match("^guide%s+%S+$") then
      inNames = false
      guide = { id = trimmed:match("^guide%s+(%S+)$"), props = {}, steps = {}, line = lineNo }
      doc.guides[#doc.guides + 1] = guide
      step, lastAction = nil, nil
    elseif inNames then
      local ok, toks = pcall(tokenize, trimmed)
      local kind, id, name = ok and toks[1], ok and toks[2], ok and toks[3]
      if not (kind and id and name and #toks == 3 and NAME_KINDS[kind.v]) then
        err('Expected "<npc|quest|item|spell|zone> <id> <name>" in names')
      elseif kind.v == "zone" then
        doc.names.zone[name.v] = id.v
      else
        doc.names[kind.v][id.v] = name.v
      end
    elseif trimmed == "step" or trimmed:match("^step%s") then
      if not guide then
        err("step before any guide")
      else
        step = { lines = {}, line = lineNo }
        lastAction = nil
        local rest = trim(trimmed:sub(5))
        if rest ~= "" then
          -- the title is a quoted string, so a `when` inside it is part of the title
          local body, when, e = splitWhen(rest, false)
          if e then err(e) end
          step.when = when
          body = trim(body)
          if body ~= "" then
            local ok, t = pcall(tokenize, body)
            if not ok then err(t)
            elseif #t == 1 and t[1].t == "str" then step.title = t[1].v
            else err('Expected a quoted title after "step"') end
          end
        end
        guide.steps[#guide.steps + 1] = step
      end
    elseif not guide then
      err('Expected "guide <id>" before "' .. trimmed:sub(1, 30) .. '"')
    elseif trimmed:sub(1, 1) == ">" then
      -- text line attached to the previous action (or the step)
      local body, when = splitWhen(trim(trimmed:sub(2)), true)
      if lastAction and not when then
        lastAction.text = lastAction.text or {}
        lastAction.text[#lastAction.text + 1] = body
      elseif step then
        step.lines[#step.lines + 1] = { kind = "text", text = body, when = when }
        lastAction = nil
      else
        err("Text line outside a step")
      end
    else
      local key = trimmed:match("^(%l[%w_%-]*):")
      local after = key and trimmed:sub(#key + 2)
      if key and (after == "" or after:match("^%s")) then
        -- property `key: value`
        local rawValue = trim(after)
        if not step and key == "when" then
          local ok, e = pcall(parseCondition, rawValue)
          if not ok then err("when: " .. tostring(e)) end
          guide.props[#guide.props + 1] = { key = key, value = rawValue }
        else
          -- an `x-` property is another addon's text (a RestedXP tag), so a "when" in it is only a condition if one parses
          local body, when, e = splitWhen(rawValue, TEXT_PROPS[key] or key:sub(1, 2) == "x-")
          if e then err(e) end
          -- the label is the step's id (progress is kept by it), the same for every character
          if when and key == "label" then err("label: cannot have a when condition; put the when on the step instead") end
          local p = { kind = "prop", key = key, value = trim(body), when = when }
          if step then step.lines[#step.lines + 1] = p else guide.props[#guide.props + 1] = p end
        end
        lastAction = nil
      else
        -- flag or action
        local body, when, e = splitWhen(trimmed, false)
        if e then err(e) end
        local ok, toks = pcall(tokenize, body)
        if not ok then
          err(toks)
        elseif #toks == 0 or toks[1].t ~= "str" or toks[1].quoted then
          err('Expected a verb, property or flag: "' .. trimmed:sub(1, 40) .. '"')
        else
          local head = toks[1].v
          if #toks == 1 and (STEP_FLAGS[head] or not step) then
            if step then step.lines[#step.lines + 1] = { kind = "flag", key = head, when = when } end
            lastAction = nil
          elseif not step then
            err('"' .. head .. '" is not a guide property')
          else
            local rest = {}
            for k = 2, #toks do rest[#rest + 1] = toks[k] end
            local args, opts = tokensToValues(rest, err, head)
            local a = { kind = "action", verb = head, args = args, opts = opts, when = when }
            step.lines[#step.lines + 1] = a
            lastAction = a
          end
        end
      end
    end
  end
  return doc
end

-- ---- zones -------------------------------------------------------------------------------------------------

-- when several maps share a name, prefer zones, then continents, then the rest
local MAP_TYPE_RANK = { [3] = 1, [2] = 2, [5] = 3, [4] = 4, [6] = 5 }
local zoneIndex

--- uiMapID for a zone name: the studio's English names (Zones.lua, generated from its map data, aliases included),
--- then the client's own map list, which is in the client's language.
function Import.ResolveZone(name)
  if type(name) == "number" then return name end
  if name:match("^%d+$") then
    -- an id written as text counts only when the client knows that map
    local id = tonumber(name)
    return C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(id) and id or nil
  end
  local key = name:lower()
  local known = SCORPIO.ZONES and SCORPIO.ZONES[key]
  if known then return known end
  if not zoneIndex then
    zoneIndex = {}
    local rank = {}
    local maps = C_Map and C_Map.GetMapChildrenInfo and (C_Map.GetMapChildrenInfo(946, nil, true) or {}) or {}
    for _, info in ipairs(maps) do
      local k, r = info.name and info.name:lower(), MAP_TYPE_RANK[info.mapType] or 9
      if k and (not rank[k] or r < rank[k]) then zoneIndex[k], rank[k] = info.mapID, r end
    end
  end
  return zoneIndex[key]
end

-- ---- compiler (compile.ts) -----------------------------------------------------------------------------

local function list(v)
  if not v then return nil end
  local out = {}
  for w in v:gmatch("[^,%s]+") do out[#out + 1] = w:lower() end
  return #out > 0 and out or nil
end

--- Compile one parsed guide to the table guide authoring tools's compiler emits. `names` are the document's
--- names; zone arguments the names block does not cover are looked up with ResolveZone. Unknown zones are
--- added to `warnings`.
function Import.Compile(g, names, warnings)
  local zones = {}
  local props = {}
  for _, p in ipairs(g.props) do props[p.key] = p.value end
  local unlabeled = 0
  local steps = {}
  for _, s in ipairs(g.steps) do
    local actions, texts, flags, sprops = {}, {}, {}, {}
    local anyFlag, anyProp = false, false
    local propLines, gated = {}, {}
    for _, l in ipairs(s.lines) do
      if l.kind == "flag" then
        flags[l.key] = l.when or true
        anyFlag = true
      elseif l.kind == "prop" then
        propLines[l.key] = propLines[l.key] or {}
        local entries = propLines[l.key]
        entries[#entries + 1] = l.when and { value = l.value, when = l.when } or { value = l.value }
        if l.when then gated[l.key] = true end
        anyProp = true
      elseif l.kind == "text" then
        texts[#texts + 1] = l.when and { text = l.text, when = l.when } or { text = l.text }
      else
        if ZONE_VERBS[l.verb] and type(l.args[1]) == "string" then
          local z = l.args[1]
          local id = names.zone[z] or Import.ResolveZone(z)
          if id then zones[z] = id
          -- a dungeon has no map in the game: its gotos go without pins, as an import string's would
          elseif warnings and zones[z] == nil and not (SCORPIO.ZONES and SCORPIO.ZONES[z:lower()] == false) then
            zones[z] = false
            warnings[#warnings + 1] = string.format("%s: unknown zone \"%s\"", g.id, z)
          end
        end
        local a = { verb = l.verb, args = l.args }
        if next(l.opts) then a.opts = l.opts end
        if l.when then a.when = l.when end
        if l.text and #l.text > 0 then a.text = l.text end
        actions[#actions + 1] = a
      end
    end
    -- a property no line gates stays a plain value (the last line wins); otherwise its lines in order, the first
    -- that holds applies (Steps.Prop). The label never takes a condition.
    for key, entries in pairs(propLines) do
      sprops[key] = (gated[key] and key ~= "label") and entries or entries[#entries].value
    end
    local id = sprops.label
    if not id then unlabeled = unlabeled + 1; id = "s" .. unlabeled end
    local cs = { id = id, actions = actions }
    if s.title then cs.title = s.title end
    if s.when then cs.when = s.when end
    if anyFlag then cs.flags = flags end
    if anyProp then cs.props = sprops end
    if #texts > 0 then cs.texts = texts end
    steps[#steps + 1] = cs
  end
  for z, id in pairs(zones) do if not id then zones[z] = nil end end
  local out = {
    id = g.id, steps = steps,
    names = { npc = names.npc, quest = names.quest, item = names.item, spell = names.spell, zone = zones },
  }
  if props.title then out.title = props.title end
  if props.group then out.group = props.group end
  out.games, out.seasons, out.races, out.classes = list(props.games), list(props.seasons), list(props.races), list(props.classes)
  if props.faction then out.faction = props.faction:lower() end
  if props.when and trim(props.when) ~= "" then out.when = parseCondition(props.when) end
  local lo, hi = (props.levels or ""):match("^(%d+)%s*%-%s*(%d+)$")
  if lo then out.levels = { tonumber(lo), tonumber(hi) } end
  if props.next then out.next = props.next end
  if props.version and props.version:match("^%d+$") then out.version = tonumber(props.version) end
  local extra
  for k, v in pairs(props) do
    if not KNOWN_GUIDE_PROPS[k] then extra = extra or {}; extra[k] = v end
  end
  out.props = extra
  return out
end

-- ---- SCORPIO1: paste strings ------------------------------------------------------------------------------------

local B64 = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_VALUE = {}
for k = 1, 64 do B64_VALUE[B64:byte(k)] = k - 1 end
B64_VALUE[("-"):byte()], B64_VALUE[("_"):byte()] = 62, 63 -- url-safe variant

--- Standard base64 (whitespace ignored, padding optional) to bytes; nil on a bad character.
function Import.Base64Decode(s)
  s = s:gsub("[%s=]", "")
  local out, bits, nbits = {}, 0, 0
  for k = 1, #s do
    local v = B64_VALUE[s:byte(k)]
    if not v then return nil end
    bits = bits * 64 + v
    nbits = nbits + 6
    if nbits >= 8 then
      nbits = nbits - 8
      local byte = math.floor(bits / 2 ^ nbits)
      out[#out + 1] = string.char(byte)
      bits = bits - byte * 2 ^ nbits
    end
  end
  return table.concat(out)
end

--- The .guide text inside one SCORPIO1: string, or nil and an error.
function Import.DecodeSCORPIO1(s)
  local LibDeflate = LibStub and LibStub("LibDeflate", true)
  if not LibDeflate then return nil, "LibDeflate is missing" end
  local bytes = Import.Base64Decode((s:gsub("^%s*SCORPIO1:", "")))
  if not bytes then return nil, "not a valid SCORPIO1 string (bad characters)" end
  local text = LibDeflate:DecompressDeflate(bytes)
  if not text then return nil, "not a valid SCORPIO1 string (does not decompress; copied completely?)" end
  return text
end

--- Turn pasted text (raw .guide text, or one or more SCORPIO1: strings) into .guide text. Each SCORPIO1 string runs to
--- the next "SCORPIO1:" (a colon never occurs in base64, so the prefix is the only separator).
function Import.ToText(input)
  local starts, init = {}, 1
  while true do
    local s = input:find("SCORPIO1:", init, true)
    if not s then break end
    starts[#starts + 1] = s
    init = s + 4
  end
  if #starts == 0 then return input end
  local pieces = {}
  for k, s in ipairs(starts) do
    local text, e = Import.DecodeSCORPIO1(input:sub(s, (starts[k + 1] or #input + 1) - 1))
    if not text then return nil, e end
    pieces[#pieces + 1] = text
  end
  return table.concat(pieces, "\n")
end

-- ---- importing and saved guides ------------------------------------------------------------------------------

--- Parse and compile pasted text. Returns the compiled guides, or nil plus a list of error messages; warnings
--- (unknown zones) are returned either way.
function Import.Build(input)
  local text, e = Import.ToText(input)
  if not text then return nil, { e }, {} end
  local doc = Import.Parse(text)
  local errors, warnings = {}, {}
  for _, er in ipairs(doc.errors) do errors[#errors + 1] = string.format("line %d: %s", er.line, er.message) end
  if #doc.guides == 0 and #errors == 0 then errors[1] = 'No guides found: expected .guide text ("guide <id>") or a SCORPIO1: string' end
  if #errors > 0 then return nil, errors, warnings end
  -- pasted .guide text, or a string the studio exported before it had loaded the game data, has no names: the steps
  -- show bare ids (and pasted text has no zone ids either, which the unknown-zone warnings name)
  if next(doc.names.npc) == nil and next(doc.names.quest) == nil then
    warnings[1] = 'No NPC or quest names in this import, so the steps show ids. Include a names block in the guide source.'
  end
  local guides = {}
  for _, g in ipairs(doc.guides) do
    local ok, res = pcall(Import.Compile, g, doc.names, warnings)
    if not ok then return nil, { g.id .. ": " .. tostring(res) }, warnings end
    guides[#guides + 1] = res
  end
  return guides, nil, warnings
end

local function store()
  ScorpioPathfinderDB = ScorpioPathfinderDB or {}
  ScorpioPathfinderDB.imports = ScorpioPathfinderDB.imports or {}
  return ScorpioPathfinderDB.imports
end

--- Remove guide `id` from every saved import (an import with no guides left is dropped).
local function forget(id)
  local imports = store()
  for k = #imports, 1, -1 do
    local ids = imports[k].ids
    for j = #ids, 1, -1 do if ids[j] == id then table.remove(ids, j) end end
    if #ids == 0 then table.remove(imports, k) end
  end
end

--- Import pasted text: register its guides now and save it so they are back after a reload.
--- Returns the compiled guides, or nil and errors; plus warnings.
function Import.Add(input)
  local guides, errors, warnings = Import.Build(input)
  if not guides then return nil, errors, warnings end
  local ids = {}
  for _, g in ipairs(guides) do
    forget(g.id)
    ids[#ids + 1] = g.id
    SCORPIO.Register(g)
  end
  -- kept as pasted: a SCORPIO1 string is much smaller than the text it carries
  table.insert(store(), { text = input, ids = ids, at = time and time() or 0 })
  return guides, nil, warnings
end

--- Ids of imported guides.
function Import.List()
  local out = {}
  for _, imp in ipairs(store()) do for _, id in ipairs(imp.ids) do out[#out + 1] = id end end
  return out
end

--- Forget an imported guide. It stays loaded until the next reload.
function Import.Remove(id)
  for _, known in ipairs(Import.List()) do
    if known == id then forget(id); return true end
  end
  return false
end

--- Register the saved imports (at load). Imports that no longer compile are reported and kept.
function Import.LoadSaved()
  for _, imp in ipairs(store()) do
    local guides, errors = Import.Build(imp.text)
    if guides then
      local wanted = set(imp.ids)
      -- Guides/Live.lua has already registered the guide being edited in the studio: an older import of the same
      -- guide would replace it, and /sp live would open the import
      local live = SCORPIO.live and SCORPIO.live.id
      for _, g in ipairs(guides) do if wanted[g.id] and g.id ~= live then SCORPIO.Register(g) end end
    elseif SCORPIO.Print then
      SCORPIO.Print("could not load imported guide(s) %s: %s", table.concat(imp.ids, ", "), errors[1] or "?")
    end
  end
end

-- ---- dialog ------------------------------------------------------------------------------------------------

local dialog

local function buildDialog()
  dialog = CreateFrame("Frame", "ScorpioPathfinderImport", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
  dialog:SetSize(460, 360)
  dialog:SetPoint("CENTER")
  dialog:SetFrameStrata("DIALOG")
  dialog:SetClampedToScreen(true)
  dialog:SetMovable(true)
  dialog:EnableMouse(true)
  dialog:RegisterForDrag("LeftButton")
  dialog:SetScript("OnDragStart", dialog.StartMoving)
  dialog:SetScript("OnDragStop", dialog.StopMovingOrSizing)
  if dialog.SetBackdrop then
    dialog:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    dialog:SetBackdropColor(0, 0, 0, 0.9)
  end
  tinsert(UISpecialFrames, "ScorpioPathfinderImport") -- Escape closes it

  local title = dialog:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  title:SetPoint("TOPLEFT", 12, -10)
  title:SetText("Import guides")
  local hint = dialog:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
  hint:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -4)
  hint:SetText("Paste a SCORPIO1: string or .guide text, then press Import.")

  local scroll = CreateFrame("ScrollFrame", "ScorpioPathfinderImportScroll", dialog, "UIPanelScrollFrameTemplate")
  scroll:SetPoint("TOPLEFT", 12, -44)
  scroll:SetPoint("BOTTOMRIGHT", -32, 84)
  local edit = CreateFrame("EditBox", nil, scroll)
  edit:SetMultiLine(true)
  edit:SetMaxLetters(0)
  edit:SetAutoFocus(false)
  edit:SetFontObject(ChatFontSmall or GameFontHighlightSmall)
  edit:SetWidth(400)
  edit:SetScript("OnEscapePressed", function() dialog:Hide() end)
  -- keep the cursor in view while typing or pasting (Blizzard's helpers for scrolling edit boxes)
  if ScrollingEdit_OnCursorChanged then edit:SetScript("OnCursorChanged", ScrollingEdit_OnCursorChanged) end
  if ScrollingEdit_OnUpdate then edit:SetScript("OnUpdate", function(self, elapsed) ScrollingEdit_OnUpdate(self, elapsed, scroll) end) end
  scroll:SetScrollChild(edit)
  scroll:SetScript("OnMouseDown", function() edit:SetFocus() end)
  dialog.edit = edit

  dialog.status = dialog:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  dialog.status:SetPoint("TOPLEFT", scroll, "BOTTOMLEFT", 0, -8)
  dialog.status:SetPoint("RIGHT", -12, 0)
  dialog.status:SetJustifyH("LEFT")
  dialog.status:SetJustifyV("TOP")
  dialog.status:SetHeight(44)

  local import = CreateFrame("Button", nil, dialog, "UIPanelButtonTemplate")
  import:SetSize(90, 22)
  import:SetPoint("BOTTOMRIGHT", -108, 10)
  import:SetText("Import")
  import:SetScript("OnClick", function() Import:Submit(edit:GetText()) end)
  local close = CreateFrame("Button", nil, dialog, "UIPanelButtonTemplate")
  close:SetSize(90, 22)
  close:SetPoint("BOTTOMRIGHT", -12, 10)
  close:SetText("Close")
  close:SetScript("OnClick", function() dialog:Hide() end)
end

--- Import from the dialog (or any caller) and report the outcome in the dialog and chat.
function Import:Submit(input)
  local guides, errors, warnings = Import.Add(input or "")
  local msg
  if not guides then
    msg = "|cFFFF5555Not imported:|r " .. table.concat(errors, "; ", 1, math.min(#errors, 3)) .. (#errors > 3 and string.format(" (+%d more)", #errors - 3) or "")
  else
    local titles = {}
    for _, g in ipairs(guides) do titles[#titles + 1] = g.title or g.id end
    msg = string.format("|cFF4CAF50Imported %d guide(s):|r %s", #guides, table.concat(titles, ", "))
    if #warnings > 0 then msg = msg .. "\n|cFFFCDC00" .. table.concat(warnings, "; ", 1, math.min(#warnings, 3)) .. "|r" end
    if dialog then dialog.edit:SetText("") end
    if SCORPIO.Print then SCORPIO.Print("imported %s", table.concat(titles, ", ")) end
  end
  if dialog then dialog.status:SetText(msg) end
  return guides ~= nil
end

function Import:Show()
  if not dialog then buildDialog() end
  dialog.status:SetText("")
  dialog:Show()
  dialog.edit:SetFocus()
end

-- ---- wiring: saved imports at load, /sp import and /sp remove ---------------------------------------------

local loader = CreateFrame("Frame")
loader:RegisterEvent("ADDON_LOADED")
loader:SetScript("OnEvent", function(self, _, name)
  if name ~= "ScorpioPathfinder" then return end
  self:UnregisterEvent("ADDON_LOADED")
  Import.LoadSaved()
end)

local coreSlash = SlashCmdList and SlashCmdList.SCORPIOPATHFINDER
if coreSlash then
  SlashCmdList.SCORPIOPATHFINDER = function(msg)
    local cmd, rest = (msg or ""):match("^(%S*)%s*(.-)$")
    cmd = cmd:lower()
    if cmd == "import" then
      Import:Show()
    elseif cmd == "remove" and rest ~= "" then
      if Import.Remove(rest) then SCORPIO.Print("removed %s (gone after a /reload)", rest)
      else SCORPIO.Print("%s is not an imported guide. Imported: %s", rest, table.concat(Import.List(), ", ")) end
    else
      coreSlash(msg)
    end
  end
end
