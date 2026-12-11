-- Scorpio Pathfinder timed quests. Display only; reads the live game timer.
-- Load after UI.lua in ScorpioPathfinder.toc.
local SCORPIO = ScorpioPathfinder
local Timers = {}
SCORPIO.QuestTimers = Timers

-- Private and older clients may lack one or more of these functions.
local function call(fn, ...)
  if type(fn) ~= "function" then return nil end
  local ok, a, b = pcall(fn, ...)
  if ok then return a, b end
end

local function remaining(total, elapsed)
  if type(total) ~= "number" or type(elapsed) ~= "number" then return nil end
  local ok, result = pcall(function()
    if total <= 0 or elapsed < 0 or elapsed >= total then return nil end
    return math.ceil(total - elapsed)
  end)
  if ok then return result end
end

function Timers.Format(seconds)
  local n = math.max(0, math.ceil(seconds))
  return string.format("%02d:%02d", math.floor(n / 60), n % 60)
end

-- Read the real quest timers, including active quests outside the current guide.
-- Do not change quest log selection, expand headers, or touch the Blizzard tracker.
function Timers:ReadTimers()
  local q = C_QuestLog or {}
  local out, seen = {}, {}
  local function add(id, title, seconds)
    if not id or not title or not seconds or seconds <= 0 or seen[id] then return end
    local failed = type(id) == "number" and call(q.IsFailed, id)
    if failed == true or failed == 1 then return end
    seen[id] = true
    out[#out + 1] = {id = id, title = title, seconds = seconds}
  end

  if type(q.GetTimeAllowed) == "function" and SCORPIO.API and SCORPIO.API.QuestLog then
    local log = call(SCORPIO.API.QuestLog)
    if type(log) == "table" then
      for _, entry in ipairs(log) do
        local total, elapsed = call(q.GetTimeAllowed, entry.id)
        add(entry.id, entry.title, remaining(total, elapsed))
      end
    end
  end

  -- Legacy clients expose the remaining seconds and the matching log index.
  -- This is also a fallback when a client's newer API is incomplete.
  if type(GetQuestTimers) == "function" and type(GetQuestIndexForTimer) == "function" then
    local ok, active = pcall(function() return {GetQuestTimers()} end)
    if ok then
      for i, seconds in ipairs(active) do
        local index = call(GetQuestIndexForTimer, i)
        if type(index) == "number" and index > 0 and type(seconds) == "number" and seconds > 0 then
          local info = call(q.GetInfo, index)
          if type(info) == "table" and not info.isHeader then
            add(info.questID, info.title, math.ceil(seconds))
          elseif type(GetQuestLogTitle) == "function" then
            local success, title, _, _, header, _, status, _, id = pcall(GetQuestLogTitle, index)
            if success and not header and status ~= -1 then
              add(type(id) == "number" and id > 0 and id or ("log:" .. index), title, math.ceil(seconds))
            end
          end
        end
      end
    end
  end

  table.sort(out, function(a, b)
    if a.seconds == b.seconds then return tostring(a.id) < tostring(b.id) end
    return a.seconds < b.seconds
  end)
  return out
end

local panel, guide
local function themeTexture(tex, role, r, g, b, alpha)
  local theme = SCORPIO.Themes
  if theme and theme.Texture then theme.Texture(tex, role, alpha)
  else tex:SetColorTexture(r, g, b, alpha or 1) end
end

local function build(parent)
  guide = parent
  panel = CreateFrame("Frame", "ScorpioPathfinderQuestTimers", parent)
  panel:SetFrameLevel(parent:GetFrameLevel() + 5)
  panel:EnableMouse(false)
  local border = panel:CreateTexture(nil, "BACKGROUND", nil, -2)
  border:SetAllPoints()
  themeTexture(border, "border", 0.76, 0.57, 0.31, 1)
  local bg = panel:CreateTexture(nil, "BACKGROUND", nil, -1)
  bg:SetPoint("TOPLEFT", 1, -1)
  bg:SetPoint("BOTTOMRIGHT", -1, 1)
  themeTexture(bg, "background", 0.13, 0.09, 0.06, 1)
  panel.rows = {}
  panel:Hide()
end

local function getRow(index)
  if panel.rows[index] then return panel.rows[index] end
  local row = CreateFrame("Frame", nil, panel)
  row:SetPoint("TOPLEFT", panel, "TOPLEFT", 8, -5 - (index - 1) * 20)
  row:SetPoint("TOPRIGHT", panel, "TOPRIGHT", -8, -5 - (index - 1) * 20)
  row:SetHeight(20)
  row.timer = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
  row.timer:SetPoint("RIGHT", row, "RIGHT", 0, 0)
  row.timer:SetWidth(70)
  row.timer:SetJustifyH("RIGHT")
  row.title = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  row.title:SetPoint("LEFT", row, "LEFT", 0, 0)
  row.title:SetPoint("RIGHT", row.timer, "LEFT", -6, 0)
  row.title:SetJustifyH("LEFT")
  row.title:SetWordWrap(false)
  local theme = SCORPIO.Themes
  if theme and theme.Bind then theme.Bind(row.title, "SetTextColor", "text") end
  panel.rows[index] = row
  return row
end

local function place(count)
  local height = 10 + count * 20
  panel:SetHeight(height)
  -- Prefer the top edge. Flip below the guide when it is near the top of the screen.
  local top = guide:GetTop()
  local above = top and (UIParent:GetHeight() - top) or height + 4
  local below = guide:GetBottom() or 0
  local side = (above < height + 4 and below > above) and "below" or "above"
  if panel.side ~= side then
    panel:ClearAllPoints()
    if side == "above" then
      panel:SetPoint("BOTTOMLEFT", guide, "TOPLEFT", 5, 3)
      panel:SetPoint("BOTTOMRIGHT", guide, "TOPRIGHT", -5, 3)
    else
      panel:SetPoint("TOPLEFT", guide, "BOTTOMLEFT", 5, -3)
      panel:SetPoint("TOPRIGHT", guide, "BOTTOMRIGHT", -5, -3)
    end
    panel.side = side
  end
end

function Timers:Refresh()
  local parent = ScorpioPathfinderFrame
  if not parent or not parent:IsVisible() then
    if panel then panel:Hide() end
    return
  end
  local active = self:ReadTimers()
  if #active == 0 then
    if panel then panel:Hide() end
    return
  end
  if not panel then build(parent) end
  place(#active)
  for i, entry in ipairs(active) do
    local row = getRow(i)
    row.title:SetText(entry.title .. ":")
    row.timer:SetText(self.Format(entry.seconds))
    if entry.seconds <= 60 then
      row.timer:SetTextColor(1, 0.27, 0.24)
    elseif entry.seconds <= 300 then
      row.timer:SetTextColor(1, 0.82, 0.18)
    else
      local theme = SCORPIO.Themes
      if theme and theme.RGB then row.timer:SetTextColor(theme.RGB("progress"))
      else row.timer:SetTextColor(0.65, 0.95, 0.55) end
    end
    row:Show()
  end
  for i = #active + 1, #panel.rows do panel.rows[i]:Hide() end
  panel:Show()
end

-- Throttled polling also picks up timers restored after /reload or relog.
-- The driver is separate from the guide's scrolling and quest advancement.
local driver = CreateFrame("Frame")
local elapsed = 0
driver:SetScript("OnUpdate", function(_, dt)
  elapsed = elapsed + dt
  if elapsed < 1 then return end
  elapsed = 0
  if SCORPIO.db then Timers:Refresh() end
end)
