local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Logic.CardSound)
local v_u_3 = require(v1.Shared.Config.Cards)
local v_u_4 = require(v1.Shared.Logic.Cards)
require(v1.Shared.Types.Cards)
local v_u_5 = require(v1.Shared.Logic.DeckText)
local v6 = require(v1.Shared.Util.Log)
local v_u_7 = require(v1.Shared.Util.Sandbox)
local v_u_8 = require(v1.Client.Audio.Sfx)
local v_u_9 = require(v1.Client.UI.Toast)
local v_u_10 = require(script.Parent.CardsController)
local v_u_11 = require(script.Parent.OpeningController)
local v_u_12 = require(script.Parent.RoleController)
local v_u_13 = v6.scope("DeckController")
local v14 = {
	["Name"] = "DeckController",
	["Priority"] = 17
}
local v_u_15 = nil
local v_u_16 = nil
local function v_u_20(p17) -- name: needs
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v18 = {}
	for v19 in v_u_3.rarity do
		v18[v19] = v_u_4.need(v19, p17[v19] or 0)
	end
	return v18
end
local function v_u_32(p21) -- name: preset
	-- upvalues: (copy) v_u_3, (copy) v_u_20
	local v22 = v_u_3.products.first
	local v23 = v_u_3.products.again
	if p21 == "first" then
		local v24 = {
			["have"] = nil,
			["need"] = nil,
			["pending"] = nil,
			["crate"] = nil,
			["opened"] = 0,
			["crates"] = 0,
			["have"] = {},
			["need"] = v_u_20({}),
			["pending"] = {},
			["crate"] = {
				["robux"] = nil,
				["forSale"] = true,
				["robux"] = v22.robux
			}
		}
		return {}, v24
	elseif p21 == "ready" then
		local v25 = {
			["baker"] = 4
		}
		local v26 = v_u_20(v25)
		local v27 = {
			["have"] = nil,
			["need"] = nil,
			["pending"] = nil,
			["crate"] = nil,
			["opened"] = 3,
			["crates"] = 0,
			["have"] = {
				["baker"] = nil,
				["scavenger"] = 13,
				["fighter"] = 3,
				["hunter"] = 2,
				["baker"] = v26.baker + 1
			},
			["need"] = v26,
			["pending"] = {
				{
					["id"] = "m1",
					["tier"] = "iron",
					["source"] = "match",
					["at"] = 0
				}
			},
			["crate"] = {
				["robux"] = nil,
				["forSale"] = true,
				["robux"] = v22.robux
			}
		}
		return v25, v27
	elseif p21 == "rich" then
		local v28 = {
			["baker"] = 20,
			["scavenger"] = 8,
			["fighter"] = 4,
			["hunter"] = 2
		}
		local v29 = {
			["have"] = nil,
			["need"] = nil,
			["pending"] = nil,
			["crate"] = nil,
			["opened"] = 240,
			["crates"] = 3,
			["have"] = {
				["baker"] = 0,
				["scavenger"] = 120,
				["fighter"] = 30,
				["hunter"] = 3,
				["assassin"] = 4
			},
			["need"] = v_u_20(v28),
			["pending"] = {},
			["crate"] = {
				["robux"] = nil,
				["forSale"] = true,
				["robux"] = v23.robux
			}
		}
		return v28, v29
	else
		local v30 = {
			["baker"] = 4
		}
		local v31 = {
			["have"] = nil,
			["need"] = nil,
			["pending"] = nil,
			["crate"] = nil,
			["opened"] = 4,
			["crates"] = 0,
			["have"] = {
				["baker"] = 14,
				["scavenger"] = 13,
				["fighter"] = 3,
				["hunter"] = 2
			},
			["need"] = v_u_20(v30),
			["pending"] = {
				{
					["id"] = "m1",
					["tier"] = "iron",
					["source"] = "match",
					["at"] = 0
				},
				{
					["id"] = "m2",
					["tier"] = "worn",
					["source"] = "match",
					["at"] = 0
				}
			},
			["crate"] = {
				["robux"] = nil,
				["forSale"] = true,
				["robux"] = v22.robux
			}
		}
		return v30, v31
	end
end
function v14.devB(p33, p34) -- name: devB
	-- upvalues: (copy) v_u_7, (copy) v_u_12, (ref) v_u_15, (copy) v_u_32
	if not v_u_7.studio() then
		return nil
	end
	local v35 = v_u_12.devState()
	local v36
	if v35 then
		local v37 = v35.view
		v36 = type(v37) ~= "table" and {} or table.clone(v35.view)
	else
		v36 = {}
	end
	if v36.variant ~= "cards" then
		v_u_15 = table.clone(v36)
	end
	local v38, v39 = v_u_32(p33)
	v36.variant = "cards"
	v36.cards = v39
	v36.owned = v38
	v36.coins = 0
	v36.selected = v38.baker and "baker" or ""
	v36.prices = {}
	v36.locked = p33 == "ready"
	v36.busy = false
	v36.vet = nil
	v36.bought = nil
	v36.provided = nil
	v36.relevel = nil
	for v40, v41 in p34 or {} do
		if v40 == "cards" and type(v41) == "table" then
			for v42, v43 in v41 do
				v39[v42] = v43
			end
		else
			v36[v40] = v41
		end
	end
	return v_u_12.devView(v36)
end
function v14.devA() -- name: devA
	-- upvalues: (copy) v_u_7, (ref) v_u_15, (copy) v_u_12
	if not v_u_7.studio() then
		return nil
	end
	local v44 = v_u_15
	if v44 == nil then
		return nil
	end
	local v45 = table.clone(v44)
	v45.variant = nil
	v45.cards = nil
	return v_u_12.devView(v45)
end
function v14.devState() -- name: devState
	-- upvalues: (copy) v_u_7, (copy) v_u_10, (copy) v_u_12
	return v_u_7.studio() and {
		["variant"] = v_u_10.variant(),
		["wallet"] = v_u_10.wallet(),
		["onCards"] = v_u_12.onCards()
	} or nil
end
local function v_u_50(p46) -- name: say
	-- upvalues: (copy) v_u_5, (copy) v_u_9, (copy) v_u_2, (copy) v_u_8
	local v47, v48 = v_u_5.leveled(p46)
	if v47 then
		v_u_9.show({
			["text"] = nil,
			["sub"] = nil,
			["tone"] = "Neutral",
			["key"] = "cardsRules",
			["text"] = v47.text,
			["sub"] = v47.sub
		})
	end
	if v48 then
		v_u_9.show({
			["text"] = nil,
			["sub"] = nil,
			["tone"] = "Friendly",
			["key"] = "role",
			["onShown"] = nil,
			["text"] = v48.text,
			["sub"] = v48.sub,
			["onShown"] = function() -- name: onShown
				-- upvalues: (ref) v_u_2, (ref) v_u_8
				local v49 = v_u_2.levelUp(false)
				if v49 ~= "" then
					v_u_8.ui(v49)
				end
			end
		})
	end
end
local function v_u_55(p51) -- name: onLeveled
	-- upvalues: (copy) v_u_11, (copy) v_u_50, (ref) v_u_16
	if v_u_11.showing() then
		local v52 = v_u_16
		if v52 == nil then
			v_u_16 = {
				["reason"] = p51.reason,
				["gains"] = table.clone(p51.gains)
			}
		else
			if p51.reason == "rules" then
				v52.reason = "rules"
			end
			for _, v53 in p51.gains do
				local v54 = v52.gains
				table.insert(v54, v53)
			end
		end
	else
		v_u_50(p51)
		return
	end
end
local function v_u_57() -- name: onOpeningChanged
	-- upvalues: (ref) v_u_16, (copy) v_u_11, (copy) v_u_50
	local v56 = v_u_16
	if v56 and not v_u_11.showing() then
		v_u_16 = nil
		v_u_50(v56)
	end
end
function v14.devLeveled(p58, p59) -- name: devLeveled
	-- upvalues: (copy) v_u_7, (copy) v_u_10, (copy) v_u_4, (ref) v_u_16, (copy) v_u_11
	if not v_u_7.studio() then
		return nil
	end
	local v60 = {}
	for _, v61 in p59 or { "baker" } do
		local _, _, v62 = v_u_10.need(v61)
		local v63 = {
			["role"] = v61,
			["from"] = v62,
			["to"] = v62 + 1,
			["cost"] = v_u_4.need(v61, v62)
		}
		table.insert(v60, v63)
	end
	v_u_10.devLeveled({
		["reason"] = p58 == "rules" and "rules" or "cards",
		["gains"] = v60
	})
	return {
		["held"] = v_u_16,
		["showing"] = v_u_11.showing()
	}
end
function v14.init() -- name: init
	-- upvalues: (copy) v_u_12, (copy) v_u_10
	v_u_12.useDeck({
		["levelUp"] = v_u_10.levelUp,
		["buyCrate"] = v_u_10.buyCrate
	})
end
function v14.start() -- name: start
	-- upvalues: (copy) v_u_10, (copy) v_u_55, (copy) v_u_11, (copy) v_u_57, (copy) v_u_13
	local function v64()
		-- upvalues: (ref) v_u_10, (ref) v_u_55, (ref) v_u_11, (ref) v_u_57
		v_u_10.leveled:Connect(v_u_55)
		v_u_11.Changed:Connect(v_u_57)
	end
	local v65, v66 = pcall(v64)
	if not v65 then
		v_u_13.warn((("DeckController start failed: %*"):format(v66)))
	end
end
return v14