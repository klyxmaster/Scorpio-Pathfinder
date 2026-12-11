-- Independent zone-level transport planner. Costs are relative, not minutes.
local SCORPIO=ScorpioPathfinder
local T={edges={}}; SCORPIO.SmartTravel=T
local function edge(a,b,cost,text,x,y,f,flight,source)
  T.edges[#T.edges+1]={from=a,to=b,cost=cost,text=text,x=x,y=y,faction=f,flight=flight,source=source}
end
local function road(a,b,ab,ba,ax,ay,bx,by)
  edge(a,b,12,ab,ax,ay); edge(b,a,12,ba,bx,by)
end
local function transport(a,b,kind,an,bn,ax,ay,bx,by,f)
  edge(a,b,5,kind.." to "..bn,ax,ay,f); edge(b,a,5,kind.." to "..an,bx,by,f)
end
-- Publicly documented Forever routes: Hearthproof travel and The Overcity map.
transport(1438,1439,"Take boat","Rut'theran Village","Auberdine",54.8,97.2,33.3,39.8,"alliance")
transport(1413,1434,"Take boat","Ratchet","Booty Bay",63.8,38.8,25.7,73.1)
transport(1437,1445,"Take boat","Menethil Harbor","Theramore",4.7,63.8,71.7,56.7,"alliance")
transport(1411,1420,"Take zeppelin","Orgrimmar","Undercity",51,13.9,60.6,58.9,"horde")
transport(1411,1434,"Take zeppelin","Orgrimmar","Grom'gol",50.5,12.7,31.2,30.4,"horde")
transport(1420,1434,"Take zeppelin","Undercity","Grom'gol",61.9,58.9,31.5,29.1,"horde")
transport(1453,1455,"Take Deeprun Tram","Stormwind","Ironforge",nil,nil,nil,nil,"alliance")
-- Walking directions without verified coordinates deliberately have no arrow.
road(1439,1440,"Follow main road south into Ashenvale","Follow main road north into Darkshore")
road(1440,1442,"Enter Talondeep Path tunnel to Stonetalon","Enter Talondeep Path tunnel to Ashenvale",43,71,78,42)
road(1440,1413,"Follow road via Mor'shan Rampart into the Barrens","Follow road north via Mor'shan Rampart")
road(1413,1411,"Follow road east across Southfury River","Follow road west across Southfury River")
road(1413,1412,"Follow road west into Mulgore","Follow road east into the Barrens")
road(1413,1445,"Follow road east into Dustwallow Marsh","Follow road west into the Barrens")
road(1413,1441,"Follow southern road via Great Lift into Thousand Needles","Use Great Lift toward the Barrens (check guards)")
road(1441,1446,"Follow road southeast into Tanaris","Follow road northwest into Thousand Needles")
road(1441,1444,"Follow road west into Feralas","Follow road east into Thousand Needles")
road(1442,1443,"Follow southern road into Desolace","Follow northern road into Stonetalon")
road(1443,1444,"Follow southern road into Feralas","Follow northern road into Desolace")
road(1440,1447,"Follow eastern road into Azshara","Follow western road into Ashenvale")
road(1440,1448,"Follow road north into Felwood","Follow road south into Ashenvale")
road(1429,1436,"Follow west road into Westfall","Follow east road into Elwynn")
road(1429,1433,"Follow east road into Redridge","Follow west road into Elwynn")
road(1433,1431,"Follow south road into Duskwood","Follow north road into Redridge")
road(1431,1434,"Follow south road into Stranglethorn","Follow north road into Duskwood")
road(1431,1430,"Follow east road into Deadwind Pass","Follow west road into Duskwood")
road(1430,1435,"Follow east road into Swamp of Sorrows","Follow west road into Deadwind Pass")
road(1435,1419,"Follow south road into Blasted Lands","Follow north road into Swamp of Sorrows")
road(1426,1432,"Follow eastern pass into Loch Modan","Follow western pass into Dun Morogh")
road(1432,1437,"Follow north road through tunnels into Wetlands","Follow south road through tunnels into Loch Modan")
road(1437,1417,"Cross Thandol Span into Arathi","Cross Thandol Span into Wetlands")
road(1417,1424,"Follow west road into Hillsbrad","Follow east road into Arathi")
road(1424,1421,"Follow west road into Silverpine","Follow south road into Hillsbrad")
road(1421,1420,"Follow north road into Tirisfal","Follow south road into Silverpine")
road(1424,1416,"Follow north road into Alterac Mountains","Follow south road into Hillsbrad")
road(1424,1425,"Follow road northeast into the Hinterlands","Follow road southwest into Hillsbrad")
road(1420,1422,"Follow east road into Western Plaguelands","Follow west road into Tirisfal")
road(1422,1423,"Follow east road into Eastern Plaguelands","Follow west road into Western Plaguelands")
road(1453,1429,"Exit Stormwind into Elwynn","Enter Stormwind through main gate")
road(1455,1426,"Exit Ironforge into Dun Morogh","Enter Ironforge through main gate")
road(1454,1411,"Exit Orgrimmar into Durotar","Enter Orgrimmar through main gate")
road(1458,1420,"Exit Undercity into Tirisfal","Enter Undercity through ruins")
road(1456,1412,"Use lift down into Mulgore","Use lift up into Thunder Bluff")
-- Portal is a zone transition, not a direct line over the island.
edge(1457,1438,3,"Use Darnassus portal to Rut'theran Village",nil,nil,"alliance")
edge(1438,1457,3,"Use Rut'theran portal to Darnassus",nil,nil,"alliance")
-- Flight routes are enabled only if both endpoints have been observed by this addon.
local function flight(a,b,an,bn,ax,ay,bx,by,f)
 edge(a,b,2,"Fly to "..bn,ax,ay,f,bn,an); edge(b,a,2,"Fly to "..an,bx,by,f,an,bn)
end
flight(1438,1439,"Rut'theran Village","Auberdine",58.4,93.9,36.4,45.6,"alliance")
flight(1439,1442,"Auberdine","Stonetalon Peak",36.4,45.6,36.5,7.2,"alliance")
flight(1439,1440,"Auberdine","Astranaar",36.4,45.6,34.5,48,"alliance")
flight(1440,1442,"Astranaar","Stonetalon Peak",34.5,48,36.5,7.2,"alliance")
local function known(name)
 for n,v in pairs(SCORPIO.db and SCORPIO.db.taxiNodes or {}) do if v and type(n)=="string" and n:lower():find(name:lower(),1,true) then return true end end
end
function T.Find(start,goal,faction)
 if start==goal then return {} end
 local dist,prev,used={[start]=0},{},{}
 while true do
  local u,best
  for n,d in pairs(dist) do if not used[n] and (not best or d<best) then u,best=n,d end end
  if not u then return nil end
  if u==goal then break end
  used[u]=true
  for _,e in ipairs(T.edges) do
   if e.from==u and (not e.faction or e.faction==faction) and (not e.flight or (known(e.flight) and known(e.source))) then
    local d=best+e.cost
    if not dist[e.to] or d<dist[e.to] then dist[e.to],prev[e.to]=d,e end
   end
  end
 end
 local path={}; local n=goal
 while n~=start do local e=prev[n]; if not e then return nil end; table.insert(path,1,e); n=e.from end
 return path
end
local function normalize(map)
 for i=1,6 do
  if not map or map==0 then return nil end
  for _,e in ipairs(T.edges) do if e.from==map or e.to==map then return map end end
  local info=C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(map)
  map=info and info.parentMapID
 end
end
function T.Plan(dest)
 if not dest or not C_Map or not C_Map.GetBestMapForUnit then return nil end
 local raw=C_Map.GetBestMapForUnit("player")
 if not raw or SCORPIO.Map.IsLocalDestination(dest.map) then return nil end
 local start,goal=normalize(raw),normalize(dest.map)
 local subzone = (GetSubZoneText() or ""):lower()
local atRuttheran = subzone:find("theran", 1, true) ~= nil

local toRuttheran = dest.map == 1438
  and dest.y and dest.y >= 88

if start == 1438 and goal == 1457 and not atRuttheran then
  return nil
end

if start == 1457 and goal == 1438 and not toRuttheran then
  return nil
end
 if start and goal and start==goal then return nil end
 local faction=(UnitFactionGroup("player") or ""):lower()
 local path=start and goal and T.Find(start,goal,faction)
 if not path or #path==0 then return {unknown=true} end
 return {path=path,leg=path[1]}
end
function T.Target(dest,plan)
 if not plan then return dest end
 local e=plan.leg
 if not e or not e.x or not e.y then return nil end
 return {map=e.from,x=e.x,y=e.y,label=e.text,travel=true}
end
