-- Leveling pace: XP per hour over the last half hour of play, time to the next level at that rate, and how far
-- ahead of or behind the guide's level range the player is at the current step. Shown in the step window.
local SCORPIO = ScorpioPathfinder
SCORPIO.Pace = {}
local Pace = SCORPIO.Pace

local WINDOW = 30 * 60   -- seconds of history the rate is measured over
local MIN_SPAN = 120     -- need this much history before showing a rate

-- samples of { t = time, xp = total XP gained this session }
local samples = {}
local gained = 0
local lastLevel, lastXP, lastMax

--- Record the player's XP now (call on XP and level events); total gained carries across level-ups.
function Pace:Sample(now)
  now = now or GetTime()
  local level, xp, max = UnitLevel("player"), UnitXP("player"), UnitXPMax("player")
  if lastLevel then
    if level > lastLevel then
      gained = gained + (lastMax - lastXP) + xp -- finished the old level, then into the new one
    elseif xp > lastXP then
      gained = gained + (xp - lastXP)
    end
  end
  lastLevel, lastXP, lastMax = level, xp, max
  samples[#samples + 1] = { t = now, xp = gained }
  while #samples > 2 and now - samples[2].t > WINDOW do table.remove(samples, 1) end
end

--- XP per hour, or nil without enough history.
function Pace:Rate(now)
  now = now or GetTime()
  local first = samples[1]
  if not first or now - first.t < MIN_SPAN then return nil end
  local xp = gained - first.xp
  if xp <= 0 then return 0 end
  return xp / (now - first.t) * 3600
end

--- Seconds to the next level at the current rate, or nil.
function Pace:TimeToLevel(now)
  local rate = self:Rate(now)
  local max = UnitXPMax("player") or 0
  if not rate or rate <= 0 or max <= 0 then return nil end
  return (max - (UnitXP("player") or 0)) / rate * 3600
end

--- Levels ahead (+) or behind (-) of where the guide's `levels:` range puts the current step, or nil.
function Pace:Ahead()
  local g, steps = SCORPIO.Steps.guide, SCORPIO.Steps
  if not g or not g.levels or not steps.index or #g.steps < 2 then return nil end
  local lo, hi = g.levels[1], g.levels[2]
  local expected = lo + (hi - lo) * (steps.index - 1) / (#g.steps - 1)
  local max = UnitXPMax("player") or 0
  local actual = (UnitLevel("player") or 1) + (max > 0 and (UnitXP("player") or 0) / max or 0)
  return actual - expected
end

local function short(n)
  if n >= 1000000 then return string.format("%.1fm", n / 1000000) end
  if n >= 1000 then return string.format("%.1fk", n / 1000) end
  return tostring(math.floor(n + 0.5))
end

local function duration(s)
  if s >= 3600 then return string.format("%dh %02dm", s / 3600, (s % 3600) / 60) end
  return string.format("%dm", math.max(1, s / 60))
end

--- The pace line for the step window ("" when there is nothing to say, or at max level).
function Pace:Text(now)
  if (UnitXPMax("player") or 0) <= 0 then return "" end
  local parts = {}
  local rate = self:Rate(now)
  if rate then parts[#parts + 1] = short(rate) .. " xp/h" end
  local ttl = self:TimeToLevel(now)
  if ttl then parts[#parts + 1] = string.format("%d in %s", (UnitLevel("player") or 1) + 1, duration(ttl)) end
  local ahead = self:Ahead()
  if ahead and math.abs(ahead) >= 0.1 then
    parts[#parts + 1] = string.format("%s%.1f lvl %s|r", ahead > 0 and "|cFFB5E83E" or "|cFFE57373", math.abs(ahead), ahead > 0 and "ahead" or "behind")
  end
  return table.concat(parts, " · ")
end

--- For tests: forget the history.
function Pace:Reset()
  samples, gained, lastLevel, lastXP, lastMax = {}, 0, nil, nil, nil
end

local frame = CreateFrame("Frame")
for _, e in ipairs({ "PLAYER_XP_UPDATE", "PLAYER_LEVEL_UP", "PLAYER_ENTERING_WORLD" }) do pcall(frame.RegisterEvent, frame, e) end
frame:SetScript("OnEvent", function()
  Pace:Sample()
  if SCORPIO.UI and SCORPIO.UI.UpdatePace then SCORPIO.UI:UpdatePace() end
end)
-- the rate decays while nothing happens, so refresh the line now and then
if C_Timer and C_Timer.NewTicker then
  C_Timer.NewTicker(30, function() if SCORPIO.UI and SCORPIO.UI.UpdatePace then SCORPIO.UI:UpdatePace() end end)
end
