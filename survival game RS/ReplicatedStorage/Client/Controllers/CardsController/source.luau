local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Logic.Cards)
require(v1.Shared.Types.Cards)
local v_u_3 = require(v1.Shared.Logic.ChestOdds)
local v_u_4 = require(v1.Shared.Net.Remotes)
local v_u_5 = require(v1.Shared.Util.Sandbox)
local v6 = require(v1.Shared.Util.Signal)
local v_u_7 = require(script.Parent.RoleController)
local v_u_8 = {
	["Name"] = "CardsController",
	["Priority"] = 15,
	["progressed"] = nil,
	["opened"] = nil,
	["leveled"] = nil,
	["bracketChanged"] = nil,
	["progressed"] = v6.new(),
	["opened"] = v6.new(),
	["leveled"] = v6.new(),
	["bracketChanged"] = v6.new()
}
local v_u_9 = nil
local v_u_10 = nil
local v_u_11 = nil
local v_u_12 = nil
function v_u_8.variant() -- name: variant
	-- upvalues: (copy) v_u_7
	local v13 = v_u_7.view()
	return (v13 == nil or v13.variant ~= "cards") and "coins" or "cards"
end
function v_u_8.wallet() -- name: wallet
	-- upvalues: (copy) v_u_7
	local v14 = v_u_7.view()
	if v14 == nil then
		return nil
	else
		return v14.cards
	end
end
function v_u_8.progress() -- name: progress
	-- upvalues: (ref) v_u_9
	return v_u_9
end
function v_u_8.pending() -- name: pending
	-- upvalues: (copy) v_u_8
	local v15 = v_u_8.wallet()
	return not v15 and {} or v15.pending
end
function v_u_8.lastOpening() -- name: lastOpening
	-- upvalues: (ref) v_u_11
	return v_u_11
end
function v_u_8.lastLeveled() -- name: lastLeveled
	-- upvalues: (ref) v_u_12
	return v_u_12
end
function v_u_8.rarity(p16) -- name: rarity
	-- upvalues: (copy) v_u_2
	return v_u_2.rarity(p16)
end
function v_u_8.need(p17) -- name: need
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_2
	local v18 = v_u_8.wallet()
	if v18 == nil then
		return 0, 0, 0
	end
	local v19 = v_u_7.view()
	local v20
	if v19 then
		v20 = v19.owned
	else
		v20 = nil
	end
	local v21
	if type(v20) == "table" then
		local v22 = v20[p17]
		v21 = type(v22) ~= "number" and 0 or v20[p17]
	else
		v21 = 0
	end
	return v18.have[p17] or 0, v18.need[p17] or v_u_2.need(p17, v21), v21
end
function v_u_8.odds(p23, p24) -- name: odds
	-- upvalues: (copy) v_u_7, (copy) v_u_3, (copy) v_u_8
	local v25 = v_u_7.view()
	local v26 = v_u_3.context
	local v27 = v_u_8.wallet()
	local v28
	if v25 then
		v28 = v25.owned
	else
		v28 = nil
	end
	local v29 = v26(v27, v28, p24)
	return v_u_3.sheet(p23, v29), v29
end
function v_u_8.bracket() -- name: bracket
	-- upvalues: (ref) v_u_10
	return v_u_10
end
function v_u_8.open(p30) -- name: open
	-- upvalues: (copy) v_u_4
	return v_u_4.invoke("CardsOpen", p30)
end
function v_u_8.levelUp(p31) -- name: levelUp
	-- upvalues: (copy) v_u_4
	return v_u_4.invoke("CardsLevelUp", p31)
end
function v_u_8.buyCrate() -- name: buyCrate
	-- upvalues: (copy) v_u_4
	return v_u_4.invoke("CrateBuy")
end
local function v_u_33(p32) -- name: onProgress
	-- upvalues: (ref) v_u_9, (copy) v_u_8
	v_u_9 = p32
	v_u_8.progressed:Fire(p32)
end
local function v_u_35(p34) -- name: onOpened
	-- upvalues: (ref) v_u_11, (copy) v_u_8
	v_u_11 = p34
	v_u_8.opened:Fire(p34)
end
local function v_u_38(p36) -- name: onLeveled
	-- upvalues: (ref) v_u_12, (copy) v_u_8
	if type(p36) == "table" then
		local v37 = p36.gains
		if type(v37) == "table" then
			if p36.reason == "rules" or p36.reason == "cards" then
				v_u_12 = p36
				v_u_8.leveled:Fire(p36)
			end
		end
	end
end
local function v_u_40(p39) -- name: onBracket
	-- upvalues: (ref) v_u_10, (copy) v_u_8
	v_u_10 = p39
	v_u_8.bracketChanged:Fire(p39)
end
function v_u_8.devProgress(p41) -- name: devProgress
	-- upvalues: (copy) v_u_5, (ref) v_u_9, (copy) v_u_8
	if v_u_5.studio() then
		v_u_9 = p41
		v_u_8.progressed:Fire(p41)
	end
end
function v_u_8.devOpening(p42) -- name: devOpening
	-- upvalues: (copy) v_u_5, (ref) v_u_11, (copy) v_u_8
	if v_u_5.studio() then
		v_u_11 = p42
		v_u_8.opened:Fire(p42)
	end
end
function v_u_8.devLeveled(p43) -- name: devLeveled
	-- upvalues: (copy) v_u_5, (ref) v_u_12, (copy) v_u_8
	if v_u_5.studio() and type(p43) == "table" then
		local v44 = p43.gains
		if type(v44) ~= "table" then
			return
		end
		if p43.reason ~= "rules" and p43.reason ~= "cards" then
			return
		end
		v_u_12 = p43
		v_u_8.leveled:Fire(p43)
	end
end
function v_u_8.devBracket(p45) -- name: devBracket
	-- upvalues: (copy) v_u_5, (ref) v_u_10, (copy) v_u_8
	if v_u_5.studio() then
		v_u_10 = p45
		v_u_8.bracketChanged:Fire(p45)
	end
end
function v_u_8.init() -- name: init end
function v_u_8.start() -- name: start
	-- upvalues: (copy) v_u_4, (copy) v_u_35, (copy) v_u_38, (copy) v_u_40, (copy) v_u_33
	v_u_4.onClient("CardsOpened", v_u_35)
	v_u_4.onClient("CardsLeveled", v_u_38)
	v_u_4.onClient("BracketState", v_u_40)
	v_u_4.onClient("CardsChest", v_u_33)
end
return v_u_8