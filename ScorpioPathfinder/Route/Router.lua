-- Scorpio Pathfinder: terrain router.
-- Finds a walkable line from one world position to another over the height grid the addon already ships
-- (Terrain/HeightGrid.lua, one 64x64 tile of heights per 533 1/3 yard map block, about 8.3 yards a cell).
-- No extra data: a cell is walkable ground, water (below sea level), a hole (a building or cave sits there) or
-- outside the grid. A step up steeper than MAX_UP is a cliff and blocked; a step down is fine unless it is a long
-- drop. The search is an A* over the cells, run a slice at a time so it never stalls a frame, then the zigzag the
-- grid leaves is pulled tight into a few straight legs the arrow can follow.
--
-- World positions here are (north, west) yards, the order UnitPosition gives them in; HereBeDragons calls them (y, x).

local R = {}
ScorpioPathfinderRouter = R

local floor, abs, sqrt, max, min = math.floor, math.abs, math.sqrt, math.max, math.min
local byte, char, concat = string.byte, string.char, table.concat

local SIZE = 1600 / 3          -- yards per grid tile
local STEP = SIZE / 64         -- yards per cell
local ORIGIN = 2048            -- cell index of world 0 (32 tiles of 64 cells)
local ROW = 8192               -- id = row * ROW + col
local DIAG = sqrt(2)
R.STEP = STEP

-- tuning; all in yards unless said otherwise
R.MAX_UP = 0.60       -- steepest climb a step may have (rise / run, 1.0 is 45 degrees over a cell)
R.MAX_DROP = 10       -- the longest fall between two cells that is still a path down
R.SEA = -1e9          -- ground below this height counts as water (off: dry basins such as Thousand Needles lie
                      -- below sea level, so height alone cannot tell water)
R.WATER_COST = 2.0    -- swimming is slow and risky
R.HOLE_COST = 1.5     -- unknown ground under a building or cave mouth: allowed, but not preferred
R.CLIMB_COST = 1.5    -- extra cost per yard climbed
R.WEIGHT = 1.25       -- heuristic weight: a little greedy, much faster, routes stay close to the best
R.MAX_NODES = 45000   -- cells one search may settle before it gives up
R.MAX_RANGE = 6000    -- no routing beyond this straight distance
R.CACHE = 64          -- decoded tiles kept (8 KB of heights or 4 KB of walk masks each)

local NODATA, HOLE = "n", "h"

R.clock = (debugprofilestop and function() return debugprofilestop() end) or function() return os.clock() * 1000 end

------------------------------------------------------------------------------------------------------------------
-- height grid access
------------------------------------------------------------------------------------------------------------------
local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local digits = {}
for i = 1, #alphabet do digits[alphabet:byte(i)] = i - 1 end

local function decode(s)
  local out = {}
  for i = 1, #s, 4 do
    local a, b, c, d = byte(s, i, i + 3)
    a, b, c, d = digits[a], digits[b], c and digits[c], d and digits[d]
    if not (a and b) then return end
    local n = a * 4 + floor(b / 16)
    if not c then out[#out + 1] = char(n)
    elseif not d then out[#out + 1] = char(n, (b % 16) * 16 + floor(c / 4))
    else out[#out + 1] = char(n, (b % 16) * 16 + floor(c / 4), (c % 4) * 64 + d) end
  end
  return concat(out)
end

local tiles, used, clock = {}, {}, 0

-- a tile of the height grid (kind "h", 8192 bytes) or of the walk masks (kind "w", 4096 bytes), decoded and cached
local function tile(map, tx, ty, kind)
  local id = map .. ":" .. tx .. ":" .. ty
  local k = (kind or "h") .. id
  clock = clock + 1
  local raw = tiles[k]
  if raw ~= nil then used[k] = clock; return raw end
  local text, size
  if kind == "w" then
    text, size = ScorpioPathfinderWalk and ScorpioPathfinderWalk[id], 4096
  else
    local grid = ScorpioPathfinderTerrain and ScorpioPathfinderTerrain.tiles
    local t = grid and grid[id]
    text, size = t and t[3], 8192
  end
  raw = false
  if text then
    local lib = LibStub and LibStub:GetLibrary("LibDeflate", true)
    local packed = lib and decode(text)
    if packed then
      local ok, out = pcall(lib.DecompressDeflate, lib, packed)
      if ok and type(out) == "string" and #out == size then raw = out end
    end
  end
  local n, oldest, when = 0, nil, math.huge
  for key, u in pairs(used) do
    n = n + 1
    if u < when then oldest, when = key, u end
  end
  if n >= R.CACHE and oldest then tiles[oldest], used[oldest] = nil, nil end
  tiles[k], used[k] = raw, clock
  return raw
end

--- Height of a grid cell: a number, HOLE, or NODATA.
local function cell(map, r, c)
  if r < 0 or c < 0 or r >= 4096 or c >= 4096 then return NODATA end
  local tx, ty = floor(c / 64), floor(r / 64)
  local raw = tile(map, tx, ty)
  if not raw then return NODATA end
  local i = ((r - ty * 64) * 64 + (c - tx * 64)) * 2 + 1
  local a, b = byte(raw, i, i + 1)
  local q = a + b * 256
  if q == 0 then return HOLE end
  return (q - 32768) / 4
end

--- The walk mask of a grid cell (Walk.lua, baked from the server's navigation mesh): a byte whose bit k says the
--- cell's neighbour in direction MASKDIRS[k + 1] can be walked to. false where there is no mask data.
local function walkMask(map, r, c)
  if not ScorpioPathfinderWalk or r < 0 or c < 0 or r >= 4096 or c >= 4096 then return false end
  local tx, ty = floor(c / 64), floor(r / 64)
  local raw = tile(map, tx, ty, "w")
  if not raw then return false end
  return byte(raw, (r - ty * 64) * 64 + (c - tx * 64) + 1)
end
-- bit for a step (dr, dc): rows run south, columns east; the order N, NE, E, SE, S, SW, W, NW
local BIT = { [-1] = { [0] = 1, [1] = 2, [-1] = 128 }, [0] = { [1] = 4, [-1] = 64 }, [1] = { [1] = 8, [0] = 16, [-1] = 32 } }
local function maskAllows(m, dr, dc) return floor(m / BIT[dr][dc]) % 2 == 1 end

local function toCell(north, west) return floor(ORIGIN - north / STEP), floor(ORIGIN - west / STEP) end
local function center(r, c) return (ORIGIN - r - 0.5) * STEP, (ORIGIN - c - 0.5) * STEP end
R.toCell, R.center = toCell, center

--- Whether the grid covers a world position at all.
function R.Covers(map, north, west)
  local r, c = toCell(north, west)
  return cell(map, r, c) ~= NODATA
end

function R.Height(map, north, west)
  local r, c = toCell(north, west)
  local z = cell(map, r, c)
  return type(z) == "number" and z or nil
end

------------------------------------------------------------------------------------------------------------------
-- moving between neighbouring cells
------------------------------------------------------------------------------------------------------------------
--- Cost of one step from height za to zb over `run` yards; nil when it can't be walked.
local function stepCost(za, zb, run)
  if zb == NODATA or za == NODATA then return nil end
  if za == HOLE or zb == HOLE then return run * R.HOLE_COST end
  local wa, wb = za < R.SEA, zb < R.SEA
  if wb then
    -- in the water: no slope limits, only coming down into it from high above is a drop
    if not wa and za > R.MAX_DROP then return nil end
    return run * R.WATER_COST
  end
  local from = wa and 0 or za -- swimming happens at the surface
  local rise = zb - from
  if rise > 0 then
    if rise > run * R.MAX_UP then return nil end
    return run + rise * R.CLIMB_COST
  end
  if -rise > R.MAX_DROP and -rise > run * R.MAX_UP then return nil end
  return run
end
R.stepCost = stepCost

local DIRS = { { -1, 0 }, { 1, 0 }, { 0, -1 }, { 0, 1 }, { -1, -1 }, { -1, 1 }, { 1, -1 }, { 1, 1 } }

local corner
--- Cost of one step between neighbouring cells, or nil. Where the walk masks cover the cell they decide (the server's
--- own walkable map: cliffs, walls, fences, trees and rocks); elsewhere the height rules above guess.
local function move(H, M, r, c, z, nr, nc, nz, run)
  local m = M(r, c)
  if m then
    if not maskAllows(m, nr - r, nc - c) then return nil end
    if type(z) == "number" and type(nz) == "number" and nz > z then return run + (nz - z) * R.CLIMB_COST end
    return run
  end
  local k = stepCost(z, nz, run)
  if not k then return nil end
  if nr ~= r and nc ~= c and not corner(H, r, c, z, nr, nc, nz) then return nil end
  return k
end

------------------------------------------------------------------------------------------------------------------
-- the search
------------------------------------------------------------------------------------------------------------------
-- binary heap of ids keyed by f
local function push(heap, keys, id, f)
  local n = #heap + 1
  heap[n], keys[n] = id, f
  while n > 1 do
    local p = floor(n / 2)
    if keys[p] <= f then break end
    heap[n], keys[n], heap[p], keys[p] = heap[p], keys[p], id, f
    n = p
  end
end

local function pop(heap, keys)
  local n = #heap
  local top, topf = heap[1], keys[1]
  local id, f = heap[n], keys[n]
  heap[n], keys[n] = nil, nil
  n = n - 1
  if n > 0 then
    local i = 1
    while true do
      local l = i * 2
      if l > n then break end
      local r = l + 1
      if r <= n and keys[r] < keys[l] then l = r end
      if keys[l] >= f then break end
      heap[i], keys[i] = heap[l], keys[l]
      i = l
    end
    heap[i], keys[i] = id, f
  end
  return top, topf
end

-- A diagonal step may not squeeze between two corners that are both off the grid or both sheer: at least one
-- corner cell must be reachable at a diagonal's slope. (A stricter test closes the narrow ramps the coarse grid
-- draws as a staircase of diagonal cells.)
function corner(H, r, c, z, nr, nc, nz)
  local run = STEP * DIAG
  local a = H(r, nc)
  if stepCost(z, a, run) or stepCost(a, nz, run) then return true end
  local b = H(nr, c)
  return (stepCost(z, b, run) or stepCost(b, nz, run)) and true or false
end

-- Can one walk the straight line between two world points? Checks every cell the line enters.
local function clear(H, M, an, aw, bn, bw)
  local dn, dw = bn - an, bw - aw
  local len = sqrt(dn * dn + dw * dw)
  local n = max(1, floor(len / (STEP * 0.25)))
  local pr, pc = toCell(an, aw)
  local pz = H(pr, pc)
  for i = 1, n do
    local t = i / n
    local r, c = toCell(an + dn * t, aw + dw * t)
    if r ~= pr or c ~= pc then
      local z = H(r, c)
      local run = (r ~= pr and c ~= pc) and STEP * DIAG or STEP
      if not move(H, M, pr, pc, pz, r, c, z, run) then return false end
      pr, pc, pz = r, c, z
    end
  end
  return true
end

--- Pull a cell path tight: keep only the corners the straight legs need.
local function tighten(H, M, pts, tick)
  if #pts <= 2 then return pts end
  local out = { pts[1] }
  local i = 1
  while i < #pts do
    local j = i + 1
    -- reach as far ahead as a straight leg allows (legs are kept under 600 yards so turns stay close)
    while j < #pts do
      local a, b = pts[i], pts[j + 1]
      local dn, dw = b[1] - a[1], b[2] - a[2]
      if dn * dn + dw * dw > 360000 or not clear(H, M, a[1], a[2], b[1], b[2]) then break end
      j = j + 1
      if tick then tick() end
    end
    out[#out + 1] = pts[j]
    i = j
  end
  return out
end

local function length(pts)
  local L = 0
  for i = 2, #pts do
    local a, b = pts[i - 1], pts[i]
    L = L + sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2)
  end
  return L
end
R.Length = length

--- Search a path. Runs to completion unless `yield` is given, which is called with no arguments now and then and may
--- yield a coroutine. Returns a route { map, pts = {{north, west}, ...}, length, partial, nodes, stride } or nil, why.
local function search(map, sn, sw, gn, gw, yield, noMask)
  local dist = sqrt((gn - sn) ^ 2 + (gw - sw) ^ 2)
  if dist > R.MAX_RANGE then return nil, "too far" end
  local memo = {}
  local function H(r, c)
    local id = r * ROW + c
    local z = memo[id]
    if z == nil then z = cell(map, r, c); memo[id] = z end
    return z
  end
  local masks = {}
  local function M(r, c)
    local id = r * ROW + c
    local m = masks[id]
    if m == nil then m = not noMask and walkMask(map, r, c) or false; masks[id] = m end
    return m
  end
  -- coarser steps for longer trips keep the work about the same; each coarse step still checks every cell it crosses
  local s = dist < 900 and 1 or dist < 2200 and 2 or dist < 4000 and 3 or 4
  if not noMask and ScorpioPathfinderWalk then s = dist < 1500 and 1 or dist < 4000 and 2 or 3 end -- narrow gaps
  local sr, sc = toCell(sn, sw)
  local tr, tc = toCell(gn, gw)
  -- start and goal may sit on a hole edge or a cell just off the grid: use the nearest cell with ground
  -- (a cell with a walk mask counts only if one can walk out of it: not the middle of a tree or a wall)
  local function usable(r, c)
    local m = M(r, c)
    if m then return m > 0 end
    return H(r, c) ~= NODATA
  end
  local function snap(r, c)
    if usable(r, c) then return r, c end
    for d = 1, 3 do
      for dr = -d, d do
        for dc = -d, d do
          if usable(r + dr, c + dc) then return r + dr, c + dc end
        end
      end
    end
  end
  sr, sc = snap(sr, sc)
  if not sr then return nil, "start outside the height grid" end
  local rtr, rtc = snap(tr, tc)
  if not rtr then return nil, "goal outside the height grid" end
  -- the goal on the start's lattice
  local gr = sr + floor((rtr - sr) / s + 0.5) * s
  local gc = sc + floor((rtc - sc) / s + 0.5) * s
  local span = max(abs(gr - sr), abs(gc - sc))
  local pad = max(120, floor(span * 0.6))
  local r0, r1 = min(sr, gr) - pad, max(sr, gr) + pad
  local c0, c1 = min(sc, gc) - pad, max(sc, gc) + pad

  local function h(r, c)
    local dr, dc = abs(r - gr), abs(c - gc)
    local lo, hi = min(dr, dc), max(dr, dc)
    return (hi - lo + lo * DIAG) * STEP * R.WEIGHT
  end
  -- cost of a coarse step: walk its cells one by one
  local function edge(r, c, dr, dc)
    local run = (dr ~= 0 and dc ~= 0) and STEP * DIAG or STEP
    local total, z = 0, H(r, c)
    for _ = 1, s do
      local nr, nc = r + dr, c + dc
      local nz = H(nr, nc)
      local k = move(H, M, r, c, z, nr, nc, nz, run)
      if not k then return nil end
      total, r, c, z = total + k, nr, nc, nz
    end
    return total
  end

  local start, goal = sr * ROW + sc, gr * ROW + gc
  local g, prev, closed = { [start] = 0 }, {}, {}
  local heap, keys = {}, {}
  push(heap, keys, start, h(sr, sc))
  local nodes, found = 0, false
  local best, bestH = start, h(sr, sc)
  while #heap > 0 do
    local id = pop(heap, keys)
    if not closed[id] then
      closed[id] = true
      local r, c = floor(id / ROW), id % ROW
      -- arrived: the goal's own lattice node, or any node within a coarse step of the goal cell (the lattice node
      -- itself may be a tree or a wall)
      if id == goal or (abs(r - rtr) < s and abs(c - rtc) < s) then found = true; goal = id; break end
      nodes = nodes + 1
      if nodes > R.MAX_NODES then break end
      if yield and nodes % 150 == 0 then yield() end
      local hr = h(r, c)
      if hr < bestH then best, bestH = id, hr end
      local gi = g[id]
      for k = 1, 8 do
        local d = DIRS[k]
        local nr, nc = r + d[1] * s, c + d[2] * s
        if nr >= r0 and nr <= r1 and nc >= c0 and nc <= c1 then
          local nid = nr * ROW + nc
          if not closed[nid] then
            local cost = edge(r, c, d[1], d[2])
            if cost then
              local ng = gi + cost
              local old = g[nid]
              if not old or ng < old then
                g[nid], prev[nid] = ng, id
                push(heap, keys, nid, ng + h(nr, nc))
              end
            end
          end
        end
      end
    end
  end
  local last = found and goal or best
  -- a partial route only helps when it gets meaningfully closer than where the player stands
  if not found and (last == start or bestH > h(sr, sc) * 0.7) then return nil, "no walkable route found", nodes end
  local cells = {}
  local id = last
  while id do
    cells[#cells + 1] = id
    id = prev[id]
  end
  local pts = {}
  for i = #cells, 1, -1 do
    local r, c = floor(cells[i] / ROW), cells[i] % ROW
    local n, w = center(r, c)
    pts[#pts + 1] = { n, w }
  end
  pts[1] = { sn, sw }
  if found then pts[#pts + 1] = { gn, gw } end
  pts = tighten(H, M, pts, yield and function() nodes = nodes + 1; if nodes % 150 == 0 then yield() end end)
  return { map = map, pts = pts, length = length(pts), partial = not found, nodes = nodes, stride = s,
           direct = dist }
end

--- Search a path: on the walk masks where they exist (definitive), and if that finds nothing (the masks are
--- missing a ledge, or the player stands somewhere the server's map has no floor), on the height rules alone.
function R.Search(map, sn, sw, gn, gw, yield)
  local route, why, n = search(map, sn, sw, gn, gw, yield)
  if false then
    local guess, why2, n2 = search(map, sn, sw, gn, gw, yield, true)
    if guess and (not route or not guess.partial) then guess.guess = true; return guess end
    if not route then return nil, why2 or why, n2 end
  end
  return route, why, n
end

------------------------------------------------------------------------------------------------------------------
-- background jobs: one search at a time, a few milliseconds a frame
------------------------------------------------------------------------------------------------------------------
--- Start a search in the background. Returns a job; call job:Run(ms) each frame until it returns true, then read
--- job.route (nil when there is none) and job.why.
--- `trail`, when given, is a learned trail graph (see R.TrailSearch) to search instead of the terrain.
function R.Job(map, sn, sw, gn, gw, trail)
  local job = { map = map, from = { sn, sw }, to = { gn, gw } }
  local deadline = 0
  local co = coroutine.create(function()
    local search = R.Search
    if trail and trail.city then
      search = function(m, a, b, c, d, y)
        local route, why, nodes = R.CitySearch(trail.city, m, a, b, c, d, y, trail.indoors)
        if route then return route, why, nodes end
        -- off the street map (or a piece of it that leads nowhere): the terrain router still knows the way
        return R.Search(m, a, b, c, d, y)
      end
    elseif trail then
      search = function(...) return R.TrailSearch(trail, ...) end
    end
    return search(map, sn, sw, gn, gw, function()
      if R.clock() > deadline then coroutine.yield() end
    end)
  end)
  function job:Run(ms)
    if self.done then return true end
    deadline = R.clock() + (ms or 4)
    local ok, route, why = coroutine.resume(co)
    if not ok then self.done, self.why = true, "error: " .. tostring(route); return true end
    if coroutine.status(co) == "dead" then
      self.done, self.route, self.why = true, route, why
      return true
    end
    return false
  end
  return job
end

--- Forget decoded tiles (memory goes back to the game at the next collection).
function R.Flush()
  for k in pairs(tiles) do tiles[k] = nil end
  for k in pairs(used) do used[k] = nil end
end

------------------------------------------------------------------------------------------------------------------
-- learned trails: where the height grid can't see (cities, caves, buildings, bridges)
------------------------------------------------------------------------------------------------------------------
-- The height grid has no walls: a city such as Stormwind sits on a flat basin, so terrain routing would happily
-- walk through its buildings. There the router only trusts ground the player has actually walked. Steer.lua
-- records each move as directed links between 4-yard cells (a drop off a ledge links down only), and this search
-- follows those links. A trail graph is { adj = { [key] = { [key2] = true, ... } }, n = cells }.
local TCELL = 4
local function tkey(n, w) return (floor(n / TCELL) + 20000) * 50000 + (floor(w / TCELL) + 20000) end
local function tpos(k)
  local cw = k % 50000
  return (floor(k / 50000) - 20000 + 0.5) * TCELL, (cw - 20000 + 0.5) * TCELL
end
R.TrailKey, R.TrailPos, R.TCELL = tkey, tpos, TCELL

--- The trail cell nearest a world point within `radius` yards, and its distance.
function R.TrailNear(trail, n, w, radius)
  local adj = trail and trail.adj
  if not adj then return end
  local reach = math.ceil(radius / TCELL)
  local cn, cw = floor(n / TCELL), floor(w / TCELL)
  local best, bestD
  for dn = -reach, reach do
    for dw = -reach, reach do
      local k = (cn + dn + 20000) * 50000 + (cw + dw + 20000)
      if adj[k] then
        local kn, kw = tpos(k)
        local d = sqrt((kn - n) ^ 2 + (kw - w) ^ 2)
        if d <= radius and (not bestD or d < bestD) then best, bestD = k, d end
      end
    end
  end
  return best, bestD
end

-- drop points that lie within `tol` yards of the line through their neighbours (the route stays on the trail)
local function simplify(pts, tol)
  if #pts <= 2 then return pts end
  local keep = { [1] = true, [#pts] = true }
  local function walk(i, j)
    local a, b = pts[i], pts[j]
    local dn, dw = b[1] - a[1], b[2] - a[2]
    local L = sqrt(dn * dn + dw * dw)
    local far, at = 0, nil
    for k = i + 1, j - 1 do
      local p = pts[k]
      local d = L > 0 and abs((p[1] - a[1]) * dw - (p[2] - a[2]) * dn) / L or sqrt((p[1] - a[1]) ^ 2 + (p[2] - a[2]) ^ 2)
      if d > far then far, at = d, k end
    end
    if at and far > tol then keep[at] = true; walk(i, at); walk(at, j) end
  end
  walk(1, #pts)
  local out = {}
  for i = 1, #pts do if keep[i] then out[#out + 1] = pts[i] end end
  return out
end

function R.TrailSearch(trail, map, sn, sw, gn, gw, yield)
  local adj = trail and trail.adj
  if not adj then return nil, "no walked trail here yet" end
  local start = R.TrailNear(trail, sn, sw, 16)
  if not start then return nil, "no walked trail near you yet" end
  local function d2goal(k) local n, w = tpos(k); return sqrt((n - gn) ^ 2 + (w - gw) ^ 2) end
  local g, prev, closed = { [start] = 0 }, {}, {}
  local heap, keys = {}, {}
  push(heap, keys, start, d2goal(start))
  local nodes, found = 0, nil
  local best, bestD = start, d2goal(start)
  while #heap > 0 do
    local k = pop(heap, keys)
    if not closed[k] then
      closed[k] = true
      local dk = d2goal(k)
      if dk < bestD then best, bestD = k, dk end
      if dk <= TCELL then found = k; break end
      nodes = nodes + 1
      if nodes > R.MAX_NODES then break end
      if yield and nodes % 150 == 0 then yield() end
      local kn, kw = tpos(k)
      for k2 in pairs(adj[k] or {}) do
        if not closed[k2] then
          local n2, w2 = tpos(k2)
          local ng = g[k] + sqrt((n2 - kn) ^ 2 + (w2 - kw) ^ 2)
          if not g[k2] or ng < g[k2] then
            g[k2], prev[k2] = ng, k
            push(heap, keys, k2, ng + d2goal(k2))
          end
        end
      end
    end
  end
  local last = found or best
  local direct = sqrt((gn - sn) ^ 2 + (gw - sw) ^ 2)
  if not found and (last == start or bestD > direct - 15) then return nil, "the walked trail doesn't lead closer yet", nodes end
  local cells = {}
  local k = last
  while k do cells[#cells + 1] = k; k = prev[k] end
  local pts = { { sn, sw } }
  for i = #cells, 1, -1 do local n, w = tpos(cells[i]); pts[#pts + 1] = { n, w } end
  if found then pts[#pts + 1] = { gn, gw } end
  pts = simplify(pts, 1.5)
  return { map = map, pts = pts, length = length(pts), partial = not found, nodes = nodes, stride = 0,
           direct = direct, trail = true }
end

------------------------------------------------------------------------------------------------------------------
-- built-in city street maps (Cities.lua), baked from the server's walkable navigation mesh
------------------------------------------------------------------------------------------------------------------
local decoded = {}
local function num36(s)
  if s:sub(1, 1) == "-" then return -tonumber(s:sub(2), 36) end
  return tonumber(s, 36)
end

--- The city whose street map covers a world point on `map`, if any: its entry and name.
function R.CityAt(map, n, w, margin)
  local list = ScorpioPathfinderCities
  if not list then return end
  local best, bestName, bestD
  for name, c in pairs(list) do
    if c[1] == map then
      local r = c[4] + (margin or 0)
      local d = (n - c[2]) ^ 2 + (w - c[3]) ^ 2
      -- where two maps overlap, the one whose centre is nearer
      if d <= r * r and (not bestD or d < bestD) then best, bestName, bestD = c, name, d end
    end
  end
  return best, bestName
end

-- the street map as arrays, built the first time a city is used; only the city in use is kept
local function city(c)
  local g = decoded[c]
  if g then return g end
  for k in pairs(decoded) do decoded[k] = nil end
  local N, W, Z, E, buckets = {}, {}, {}, {}, {}
  local i = 0
  for a, b, z, links in c[5]:gmatch("([%-%w]+),([%-%w]+),([%-%w]+)([:%-%w]*);") do
    i = i + 1
    N[i], W[i], Z[i] = c[2] + num36(a), c[3] + num36(b), num36(z)
    E[i] = E[i] or {}
    for d in links:gmatch(":([%-%w]+)") do
      local j = i + num36(d)
      E[i][#E[i] + 1] = j
      E[j] = E[j] or {}
      E[j][#E[j] + 1] = i
    end
    local bk = floor(N[i] / 16) * 4096 + floor(W[i] / 16)
    local list = buckets[bk]
    if not list then list = {}; buckets[bk] = list end
    list[#list + 1] = i
  end
  g = { N = N, W = W, Z = Z, E = E, buckets = buckets, n = i }
  decoded[c] = g
  return g
end

-- the node for a world point: the nearest in 2D; where streets cross over each other (bridges, Undercity under
-- the ruins) and the height is unknown, the upper level outdoors and the lower one indoors
local function snap(g, n, w, radius, indoors)
  local best, bestD
  local bn, bw = floor(n / 16), floor(w / 16)
  local reach = math.ceil(radius / 16)
  local cands = {}
  for dn = -reach, reach do
    for dw = -reach, reach do
      local list = g.buckets[(bn + dn) * 4096 + bw + dw]
      if list then
        for _, i in ipairs(list) do
          local d = sqrt((g.N[i] - n) ^ 2 + (g.W[i] - w) ^ 2)
          if d <= radius then
            cands[#cands + 1] = i
            if not bestD or d < bestD then best, bestD = i, d end
          end
        end
      end
    end
  end
  if not best then return end
  local pick = best
  for _, i in ipairs(cands) do
    local d = sqrt((g.N[i] - n) ^ 2 + (g.W[i] - w) ^ 2)
    if d <= bestD + 3 and abs(g.Z[i] - g.Z[pick]) > 6 then
      if (indoors and g.Z[i] < g.Z[pick]) or (not indoors and g.Z[i] > g.Z[pick]) then pick = i end
    end
  end
  return pick, bestD
end

--- Search a city's street map. `indoors` says which level to start on where streets cross over each other.
function R.CitySearch(c, map, sn, sw, gn, gw, yield, indoors)
  local g = city(c)
  local start = snap(g, sn, sw, 25, indoors)
  if not start then return nil, "not on the city's streets" end
  local N, W, Z, E = g.N, g.W, g.Z, g.E
  -- a goal beyond the map's edge: lead out of town by the streets (to the first node near the edge), and let the
  -- terrain take over from there
  local cn, cw, rad = c[2], c[3], c[4]
  local leaving = (gn - cn) ^ 2 + (gw - cw) ^ 2 > (rad - 10) ^ 2
  local goal = not leaving and snap(g, gn, gw, 30, false) or nil
  local edge2 = (rad - 25) ^ 2
  local function d(i, j) return sqrt((N[i] - N[j]) ^ 2 + (W[i] - W[j]) ^ 2 + (Z[i] - Z[j]) ^ 2) end
  local function h(i) return sqrt((N[i] - gn) ^ 2 + (W[i] - gw) ^ 2) end
  local gs, prev, closed = { [start] = 0 }, {}, {}
  local heap, keys = {}, {}
  push(heap, keys, start, h(start))
  local nodes, found = 0, false
  local best, bestH = start, h(start)
  while #heap > 0 do
    local i = pop(heap, keys)
    if not closed[i] then
      closed[i] = true
      if i == goal then found = true; break end
      if leaving and i ~= start and (N[i] - cn) ^ 2 + (W[i] - cw) ^ 2 >= edge2 then goal = i; found = true; break end
      local hi = h(i)
      if hi < bestH then best, bestH = i, hi end
      nodes = nodes + 1
      if yield and nodes % 200 == 0 then yield() end
      for _, j in ipairs(E[i]) do
        if not closed[j] then
          local ng = gs[i] + d(i, j)
          if not gs[j] or ng < gs[j] then
            gs[j], prev[j] = ng, i
            push(heap, keys, j, ng + h(j))
          end
        end
      end
    end
  end
  local last = found and goal or best
  local direct = sqrt((gn - sn) ^ 2 + (gw - sw) ^ 2)
  if not found and (last == start or bestH > direct - 15) then return nil, "no street leads there", nodes end
  local chain = {}
  local i = last
  while i do chain[#chain + 1] = i; i = prev[i] end
  local pts = { { sn, sw } }
  for k = #chain, 1, -1 do pts[#pts + 1] = { N[chain[k]], W[chain[k]] } end
  if found and not leaving then pts[#pts + 1] = { gn, gw } end
  pts = simplify(pts, 1.5)
  return { map = map, pts = pts, length = length(pts), partial = not found, nodes = nodes, stride = 0,
           direct = direct, trail = true, city = true, leaving = leaving or nil }
end

--- Forget the decoded city (it is rebuilt from Cities.lua when needed again).
function R.FlushCity() for k in pairs(decoded) do decoded[k] = nil end end

return R
