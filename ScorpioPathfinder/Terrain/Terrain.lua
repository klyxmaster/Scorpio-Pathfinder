local A={tiles={},apiVersion=1,build="70938",embedded=true}
ScorpioPathfinderTerrain=A
local alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local digits={}
for i=1,#alphabet do digits[alphabet:byte(i)]=i-1 end
local floor=math.floor
local size=1600/3
local step=size/64
local function number(v)
 return not (issecretvalue and issecretvalue(v)) and type(v)=="number" and v==v and math.abs(v)<math.huge
end
local function decode(s)
 local out={}
 for i=1,#s,4 do
  local a,b,c,d=s:byte(i,i+3)
  a,b,c,d=digits[a],digits[b],digits[c],digits[d]
  if not (a and b) then return end
  local n=a*4+floor(b/16)
  if not c then out[#out+1]=string.char(n)
  elseif not d then out[#out+1]=string.char(n,(b%16)*16+floor(c/4))
  else out[#out+1]=string.char(n,(b%16)*16+floor(c/4),(c%4)*64+d) end
 end
 return table.concat(out)
end
local cache,clock={},0
local function rawTile(k,tile)
 clock=clock+1
 local e=cache[k]
 if e then e.used=clock;return e.raw end
 local lib=LibStub and LibStub:GetLibrary("LibDeflate",true)
 if not lib then return nil,"LibDeflate unavailable" end
 local packed=decode(tile[3])
 if not packed then return nil,"corrupt terrain encoding" end
 local ok,raw=pcall(lib.DecompressDeflate,lib,packed)
 if not ok or type(raw)~="string" or #raw~=8192 then return nil,"corrupt terrain tile" end
 local n,old,used=0,nil,math.huge
 for k,v in pairs(cache) do n=n+1;if v.used<used then old,used=k,v.used end end
 if n>=12 then cache[old]=nil end
 cache[k]={raw=raw,used=clock};return raw
end
local function height(raw,r,c)
 if r<0 or r>=64 or c<0 or c>=64 then return end
 local a,b=raw:byte((r*64+c)*2+1,(r*64+c)*2+2)
 local q=a+b*256
 if q~=0 then return (q-32768)/4 end
end
function A.Sample(north,west,map)
 if not (number(north) and number(west) and number(map)) then return nil,"coordinates unavailable" end
 local tx,ty=floor(32-west/size),floor(32-north/size)
 local tile,key
 for dy=-1,1 do
  for dx=-1,1 do
   local k=map..":"..(tx+dx)..":"..(ty+dy)
   local t=A.tiles[k]
   if t and north<=t[1] and north>t[1]-size and west<=t[2] and west>t[2]-size then tile,key=t,k;break end
  end
  if tile then break end
 end
 if not tile then return nil,"outside embedded coverage" end
 local r,c=(tile[1]-north)/step,(tile[2]-west)/step
 local raw,reason=rawTile(key,tile)
 if not raw then return nil,reason end
 local own=height(raw,floor(r),floor(c))
 if not own then return nil,"terrain hole or missing cell" end
 local rr,cc=r-.5,c-.5
 local a,b=floor(rr),floor(cc)
 local v,u=rr-a,cc-b
 local tl,tr,bl,br=height(raw,a,b),height(raw,a,b+1),height(raw,a+1,b),height(raw,a+1,b+1)
 if tl and tr and bl and br then
  return (tl*(1-u)+tr*u)*(1-v)+(bl*(1-u)+br*u)*v
 end
 return own
end
