-- Vendor, trainer and innkeeper automation for the current step, as RestedXP does it. Hold Shift to skip once.
--   vendor     sell gray items (setting autoSell), repair (autoRepair), buy what a `buy item count=n` line
--              names up to n in the bags (autoBuy)
--   trainer    learn the spells the step's `train` lines name (autoTrain)
--   innkeeper  `hearth set=Place`: pick the innkeeper's "make this inn your home" and confirm it (autoHearth);
--              the line is done once the hearthstone is bound there
local SCORPIO = ScorpioPathfinder
SCORPIO.Services = {}
local Sv = SCORPIO.Services
local API = SCORPIO.API

local BINDER_ICON = 132052 -- the innkeeper's gossip icon
local SELL_INTERVAL = 0.2  -- one sale at a time, so the vendor keeps up
-- Buying is automatic and a guide can come from anyone (an import string), so a `buy` line may only spend so
-- much: at most this many items (a hunter's ammo for a few levels), and at most this share of your gold per
-- purchase. More is left to you. the original authoring tools's server/publish.ts MAX_BUY_COUNT holds guides to the same.
local MAX_BUY_ITEMS = 1000
local MAX_BUY_SHARE = 0.25

local function settings() return SCORPIO.db and SCORPIO.db.settings or {} end

-- applicable actions with this verb of the steps worked on (the current one, then the carried ones)
local function current(verb)
  local out = {}
  if not SCORPIO.Steps.guide then return out end
  for _, step in ipairs(SCORPIO.Steps:Working()) do
    for _, a in ipairs(step.actions or {}) do
      if a.verb == verb and not (a.when and not SCORPIO.Conditions.Eval(a.when)) then out[#out + 1] = a end
    end
  end
  return out
end

-- ---- vendor ---------------------------------------------------------------------------------------------------

--- Gray items worth selling, as bag/slot entries.
function Sv:Junk()
  local out = {}
  for _, it in ipairs(API.BagItems()) do
    if it.quality == 0 and not it.noValue then out[#out + 1] = it end
  end
  return out
end

--- Sell the junk one item at a time.
function Sv:SellJunk()
  local junk = self:Junk()
  local i = 0
  local function nextSale()
    i = i + 1
    local it = junk[i]
    if not it or not (MerchantFrame and MerchantFrame:IsShown()) then return end
    API.UseContainerItem(it.bag, it.slot)
    if C_Timer then C_Timer.After(SELL_INTERVAL, nextSale) else nextSale() end
  end
  nextSale()
  return #junk
end

function Sv:Repair()
  if not (CanMerchantRepair and CanMerchantRepair()) then return false end
  local cost, need = GetRepairAllCost()
  if need and cost and cost > 0 and cost <= (GetMoney() or 0) then
    RepairAllItems()
    return true
  end
  return false
end

local function coins(copper)
  local g, s, c = math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100
  local out = {}
  if g > 0 then out[#out + 1] = g .. "g" end
  if s > 0 then out[#out + 1] = s .. "s" end
  if c > 0 or #out == 0 then out[#out + 1] = c .. "c" end
  return table.concat(out, " ")
end

--- Buy what the step's `buy` lines still need, within MAX_BUY_ITEMS and MAX_BUY_SHARE of your gold, saying
--- in chat what it bought and what it left to you. Returns how many purchases it made.
function Sv:Buy()
  local bought = 0
  local wares = API.MerchantItems()
  local names = SCORPIO.Steps.guide and SCORPIO.Steps.guide.names and SCORPIO.Steps.guide.names.item or {}
  for _, a in ipairs(current("buy")) do
    local id = (a.args or {})[1]
    local want = tonumber(a.opts and a.opts.count) or 1
    local missing = want - API.GetItemCount(id)
    if type(id) == "number" and missing > 0 then
      local name = names[id] or names[tostring(id)]
      for _, w in ipairs(wares) do
        if w.id == id or (not w.id and name and w.name == name) then
          -- some items come in stacks per purchase (arrows): then the quantity counts purchases
          local stack = math.max(1, w.stack or 1)
          local n = stack > 1 and math.ceil(missing / stack) or missing
          local cost = (w.price or 0) * n
          local label = w.name or name or ("item " .. id)
          if missing > MAX_BUY_ITEMS then
            SCORPIO.Print("Not buying %d %s: a guide may only buy %d of an item. Buy them yourself if you want them.", missing, label, MAX_BUY_ITEMS)
          elseif cost > (GetMoney() or 0) * MAX_BUY_SHARE then
            SCORPIO.Print("Not buying %d %s for %s: more than a quarter of your gold. Buy them yourself if you want them.", missing, label, coins(cost))
          else
            -- one call buys at most a merchant stack (arrows: one bundle), so a large count takes several
            local perCall = stack > 1 and 1 or math.max(1, (GetMerchantItemMaxStack and GetMerchantItemMaxStack(w.index)) or n)
            local left = n
            while left > 0 do
              BuyMerchantItem(w.index, math.min(perCall, left))
              left = left - perCall
            end
            SCORPIO.Print("Bought %d %s for %s.", missing, label, coins(cost))
            bought = bought + 1
          end
          break
        end
      end
    end
  end
  return bought
end

function Sv:MerchantShow()
  local s = settings()
  if s.autoSell then self:SellJunk() end
  if s.autoRepair then self:Repair() end
  if s.autoBuy then self:Buy() end
end

-- ---- trainer -------------------------------------------------------------------------------------------------

--- The trainer's first available service named like a spell the step trains, or nil.
function Sv:TrainerService()
  local names = SCORPIO.Steps.guide and SCORPIO.Steps.guide.names and SCORPIO.Steps.guide.names.spell or {}
  local want = {}
  for _, a in ipairs(current("train")) do
    for _, id in ipairs(a.args or {}) do
      if not API.IsSpellKnown(id) then
        local n = names[id] or names[tostring(id)] or (API.GetSpellName and API.GetSpellName(id))
        if n then want[n:lower()] = true end
      end
    end
  end
  if not next(want) or not GetNumTrainerServices then return nil end
  for i = 1, GetNumTrainerServices() or 0 do
    local name, _, category = GetTrainerServiceInfo(i)
    if category == "available" and name and want[name:lower()] then return i end
  end
  return nil
end

--- Learn one wanted spell; the trainer list updates afterwards and this runs again for the next one.
function Sv:Train()
  local i = self:TrainerService()
  if i then BuyTrainerService(i) end
  return i ~= nil
end

-- ---- innkeeper -------------------------------------------------------------------------------------------------

-- `hearth set` lines without a place ("this inn"): the inn they were confirmed at, per character and kept
-- across reloads, keyed by guide and step: homes["guide/id:s10"] = "Tarren Mill"
local function homes()
  SCORPIO.db.homes = SCORPIO.db.homes or {}
  return SCORPIO.db.homes
end

--- The saved-variables key of a `hearth` line: its guide and step.
local function homeKey(a)
  local guide = SCORPIO.Steps.guide
  for _, step in ipairs(guide and guide.steps or {}) do
    for _, b in ipairs(step.actions or {}) do
      if b == a then return guide.id .. ":" .. tostring(step.id) end
    end
  end
  return nil
end

--- Remember that this `hearth set` line was confirmed at `place` (the inn CONFIRM_BINDER names).
function Sv:SetHome(a, place)
  local key = homeKey(a)
  if key then homes()[key] = place or (GetBindLocation and GetBindLocation()) or true end
end

--- The place a `hearth set=…` line names: a name, an area id (RestedXP), or true for "this inn".
local function placeName(place)
  local area = tonumber(place)
  if area and C_Map and C_Map.GetAreaInfo then return C_Map.GetAreaInfo(area) end
  return place
end

--- Is the hearthstone bound where this `hearth` line wants it?
function Sv:HomeDone(a)
  local place = placeName(a.opts and a.opts.set)
  if place == true then
    -- done while the hearthstone is still bound at the inn it was confirmed at
    local key = homeKey(a)
    local at = key and homes()[key]
    if at == true then return true end
    return type(at) == "string" and self:HomeIs(at)
  end
  return type(place) == "string" and self:HomeIs(place)
end

--- The step's `hearth set` line that still needs doing, if any.
function Sv:WantedHome()
  for _, a in ipairs(current("hearth")) do
    if a.opts and a.opts.set and not self:HomeDone(a) then return a end
  end
  return nil
end

function Sv:HomeIs(place)
  local home = GetBindLocation and GetBindLocation()
  return home ~= nil and home:lower():find(tostring(place):lower(), 1, true) ~= nil
end

--- At an innkeeper's gossip, pick "make this inn your home" when the step sets the hearthstone. True when it did.
--- Picked like a click (not pre-confirmed), so the server asks CONFIRM_BINDER and the line is recorded there.
function Sv:Binder()
  if not settings().autoHearth or not self:WantedHome() or not (C_GossipInfo and C_GossipInfo.GetOptions) then return false end
  for _, o in ipairs(C_GossipInfo.GetOptions() or {}) do
    if o.icon == BINDER_ICON or o.type == "binder" then
      if o.gossipOptionID then C_GossipInfo.SelectOption(o.gossipOptionID)
      else C_GossipInfo.SelectOptionByIndex(o.orderIndex) end
      return true
    end
  end
  return false
end

-- The bind a CONFIRM_BINDER asked for, until the game binds the stone: a token, so a later dialog starts afresh
local pendingBind

--- The hearthstone was bound, whoever picked the innkeeper's option (ScorpioPathfinder, or the player by hand, with Shift
--- held or automation off): the step's `hearth set` lines without a place count as set at this inn. Lines naming
--- a place are judged by GetBindLocation as always; this only re-evaluates the step for them.
function Sv:Bound()
  pendingBind = nil
  local place = GetBindLocation and GetBindLocation()
  for _, a in ipairs(current("hearth")) do
    if a.opts and a.opts.set == true and not self:HomeDone(a) then self:SetHome(a, place) end
  end
  SCORPIO.Steps:Queue()
end

--- After a CONFIRM_BINDER, for clients without HEARTHSTONE_BOUND: the bind location changing is the bind. Being
--- bound there already (confirming the inn you are bound at) changes nothing, so the dialog's inn counts then.
local function watchBind(before, place)
  if not C_Timer then return end
  local token = {}
  pendingBind = token
  local tries = 0
  local function poll()
    if pendingBind ~= token then return end -- HEARTHSTONE_BOUND came first, or another dialog took over
    tries = tries + 1
    local now = GetBindLocation and GetBindLocation()
    if now ~= before then return Sv:Bound() end
    if tries < 20 then return C_Timer.After(0.5, poll) end
    pendingBind = nil
    if type(place) == "string" and Sv:HomeIs(place) then Sv:Bound() end
  end
  C_Timer.After(0.5, poll)
end

function Sv.OnEvent(event, ...)
  if not SCORPIO.db or not SCORPIO.Steps.guide then return end
  if event == "HEARTHSTONE_BOUND" then
    Sv:Bound()
  elseif event == "CONFIRM_BINDER" then
    -- (areaName): the inn about to be bound. Confirmed for the player when the step wants it (Shift skips that),
    -- and watched either way, so a bind the player confirms by hand completes the step too.
    local place = ...
    local before = GetBindLocation and GetBindLocation()
    if settings().autoHearth and not IsShiftKeyDown() and Sv:WantedHome() then API.ConfirmBinder() end
    watchBind(before, place)
  elseif IsShiftKeyDown() then
    return
  elseif event == "MERCHANT_SHOW" then
    Sv:MerchantShow()
  elseif event == "TRAINER_SHOW" or event == "TRAINER_UPDATE" then
    if settings().autoTrain then Sv:Train() end
  end
end

local frame = CreateFrame("Frame")
for _, e in ipairs({ "MERCHANT_SHOW", "TRAINER_SHOW", "TRAINER_UPDATE", "CONFIRM_BINDER", "HEARTHSTONE_BOUND" }) do pcall(frame.RegisterEvent, frame, e) end
frame:SetScript("OnEvent", function(_, ...) Sv.OnEvent(...) end)

do
    local frame = CreateFrame("Frame")
    local button

    frame:RegisterEvent("MERCHANT_SHOW")

    frame:SetScript("OnEvent", function()
        if not MerchantFrame then return end

        if not C_MerchantFrame or
           not C_MerchantFrame.SellAllJunkItems then
            return
        end

        if not button then
            button = CreateFrame(
                "Button",
                "ScorpioSellGreys",
                MerchantFrame,
                "UIPanelButtonTemplate"
            )

            button:SetSize(100, 24)
            button:SetPoint(
                "TOPLEFT",
                MerchantFrame,
                "TOPRIGHT",
                5, -30
            )

            button:SetText("Sell Greys")

            button:SetScript("OnClick", function()
                if MerchantFrame:IsVisible() then
                    C_MerchantFrame.SellAllJunkItems()
                end
            end)
        end

        button:Show()
    end)
end

