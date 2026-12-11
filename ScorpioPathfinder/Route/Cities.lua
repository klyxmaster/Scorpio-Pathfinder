-- Scorpio Pathfinder: built-in walked trails for places the height grid can't see (capital cities first).
-- One string per map (instance id). Each entry is "<cell in base 36><directions>;" where every direction letter is a
-- one-way link to a neighbouring 4-yard cell: a=N b=NE c=E d=SE e=S f=SW g=W h=NW (north = +north, east = -west).
-- Made by tools/route-test/bake_trails.py from recorded walks; Steer.lua merges it with the player's own trails.
ScorpioPathfinderRouteSeed = ScorpioPathfinderRouteSeed or {}
local S = ScorpioPathfinderRouteSeed
-- S[0] = "..."  -- Eastern Kingdoms (Stormwind, Ironforge, Undercity)
-- S[1] = "..."  -- Kalimdor (Orgrimmar, Thunder Bluff, Darnassus)
