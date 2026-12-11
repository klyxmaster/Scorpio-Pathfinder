-- Player state snapshot used by conditions.
local SCORPIO = ScorpioPathfinder
SCORPIO.Player = { state = {} }
local Player = SCORPIO.Player

local RACE_SLUG = {
  Human = "human", Dwarf = "dwarf", NightElf = "nightelf", Gnome = "gnome", Orc = "orc", Scourge = "undead",
  Tauren = "tauren", Troll = "troll", BloodElf = "bloodelf", Draenei = "draenei", Worgen = "worgen", Goblin = "goblin",
  Pandaren = "pandaren",
}
-- Game flavor from the client's interface version (11509 -> classic, 16001 -> forever, 20506 -> tbc,
-- 30405 and Titan-Reforged 38002 -> wotlk, 40402 -> cata, 50504 -> mop; ScorpioPathfinder.toc declares each of them).
-- The WOW_PROJECT_* constants are not a safe key: several of them exist on every client and some share values.
local GAME_BY_EXPANSION = { "classic", "tbc", "wotlk", "cata", "mop" }
local function game()
  local _, _, _, toc = GetBuildInfo()
  toc = tonumber(toc) or 11500
  -- WoW Forever runs a 1.60 client (interface 16001); RestedXP draws the line at 16000
  if toc >= 16000 and toc < 20000 then return "forever" end
  local expansion = math.floor(toc / 10000)
  return GAME_BY_EXPANSION[expansion] or "retail"
end

local function season()
  local s = SCORPIO.db and SCORPIO.db.settings.season
  if s == nil and C_Seasons and C_Seasons.GetActiveSeason then s = C_Seasons.GetActiveSeason() end
  if s == 1 then return "som" elseif s == 2 then return "sod" end
  return "era"
end

local function hardcore()
  local h = SCORPIO.db and SCORPIO.db.settings.hardcore
  if h ~= nil then return h end
  if C_GameRules and C_GameRules.IsHardcoreActive then return C_GameRules.IsHardcoreActive() end
  if C_Seasons and C_Seasons.GetActiveSeason then return C_Seasons.GetActiveSeason() == 3 end
  return false
end

--- Refresh the snapshot. `full` also refreshes the slow-changing identity fields.
function Player:Refresh(full)
  local s = self.state
  if full or not s.race then
    local _, race = UnitRace("player")
    local _, class = UnitClass("player")
    s.race = RACE_SLUG[race] or (race or ""):lower()
    s.class = (class or ""):lower()
    s.faction = (UnitFactionGroup("player") or ""):lower()
    s.game = game()
    s.locale = GetLocale()
    local sex = UnitSex("player")
    s.gender = sex == 2 and "male" or sex == 3 and "female" or nil
  end
  s.level = UnitLevel("player") or 1
  s.season = season()
  s.hardcore = hardcore()
  s.ssf = SCORPIO.db and SCORPIO.db.settings.ssf or false
  s.phase = SCORPIO.db and SCORPIO.db.settings.phase or 99
  s.grouped = IsInGroup and IsInGroup() or false
  s.dead = UnitIsDeadOrGhost("player") or false
  s.flying = IsFlying and IsFlying() or false
  s.money = (GetMoney() or 0) / 10000
  local mapId = C_Map.GetBestMapForUnit("player")
  s.mapId = mapId
  local info = mapId and C_Map.GetMapInfo(mapId)
  s.zone = info and info.name or GetZoneText() or ""
  s.subzone = GetSubZoneText() or ""
  s.xprate = SCORPIO.db and SCORPIO.db.settings.xprate or self:DefaultXpRate(s)
  return s
end

--- Mirrors RestedXP's rate selection: SoD below 40 is 2.5x, SoM/SoD otherwise 1.5x.
function Player:DefaultXpRate(s)
  if s.game ~= "classic" then return 1 end
  if s.season == "som" then return 1.5 end
  if s.season == "sod" then return (s.level or 1) < 40 and 2.5 or 1.5 end
  return 1
end

--- Is the dungeon option `name` enabled (for `dungeon is X` conditions)? Keys are upper case, as in RestedXP.
function Player:DungeonEnabled(name)
  local d = SCORPIO.db and SCORPIO.db.settings.dungeons
  return d and type(name) == "string" and d[name:upper()] or false
end
