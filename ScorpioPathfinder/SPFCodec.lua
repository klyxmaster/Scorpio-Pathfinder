local SCORPIO = ScorpioPathfinder
local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local key = "ScorpioPathfinder:SPF01"
local lookup = {}
for i=1,#alphabet do lookup[alphabet:sub(i,i)] = i-1 end
local function xor(a,b)
  local n,p=0,1
  while a>0 or b>0 do
    if a%2 ~= b%2 then n=n+p end
    a=math.floor(a/2); b=math.floor(b/2); p=p*2
  end
  return n
end
function SCORPIO.DecodeSPF(text)
  if text:sub(1,5) ~= "SPF01" then return text end
  local s=text:match("^SPF01\r?\n(.*)$")
  if not s then return nil,"Invalid SPF header" end
  s=s:gsub("%s", "")
  if #s%4~=0 or s:find("[^A-Za-z0-9+/=]") then return nil,"Invalid SPF Base64" end
  local body,pad=s:match("^([A-Za-z0-9+/]*)(=*)$")
  if not body or #pad>2 then return nil,"Invalid SPF padding" end
  local out,acc,bits={},0,0
  for i=1,#body do
    acc=acc*64+lookup[body:sub(i,i)]; bits=bits+6
    if bits>=8 then
      bits=bits-8; local div=2^bits; local v=math.floor(acc/div); acc=acc%div
      out[#out+1]=string.char(xor(v,key:byte((#out%#key)+1)))
    end
  end
  if acc~=0 or bits>=6 then return nil,"Invalid SPF trailing bits" end
  return table.concat(out)
end
