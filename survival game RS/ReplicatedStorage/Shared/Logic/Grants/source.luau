local v1 = require("../Config/Cards")
local v2 = require("../Config/Economy")
local v_u_3 = require("./Hash")
local v4 = require("../Config/Profile")
local v_u_5 = {}
local v_u_6 = v1.grants
local v_u_7 = table.clone(v_u_6.sources)
v_u_5.SOURCES = table.freeze(v_u_7)
local v_u_8 = v_u_6.keyMax
local v_u_9 = {
	["worn"] = true,
	["iron"] = true,
	["gilded"] = true,
	["construct"] = true
}
local v_u_10 = v1.chests
local v_u_11 = v4.maxCount
local v_u_12 = v2.receiptsKept
function v_u_5.validSource(p13) -- name: validSource
	-- upvalues: (copy) v_u_7
	local v14
	if type(p13) == "string" then
		v14 = table.find(v_u_7, p13) ~= nil
	else
		v14 = false
	end
	return v14
end
function v_u_5.validKey(p15) -- name: validKey
	-- upvalues: (copy) v_u_8
	local v16
	if type(p15) == "string" and (#p15 >= 1 and #p15 <= v_u_8) then
		v16 = string.match(p15, "^[%w%-_]+$") ~= nil
	else
		v16 = false
	end
	return v16
end
function v_u_5.isTier(p17) -- name: isTier
	-- upvalues: (copy) v_u_9
	local v18
	if type(p17) == "string" then
		v18 = v_u_9[p17] == true
	else
		v18 = false
	end
	return v18
end
function v_u_5.receipt(p19, p20) -- name: receipt
	-- upvalues: (copy) v_u_5
	if v_u_5.validSource(p19) and v_u_5.validKey(p20) then
		return ("g_%*_%*"):format(p19, p20)
	else
		return nil
	end
end
function v_u_5.chestId(p21, p22) -- name: chestId
	-- upvalues: (copy) v_u_3
	local v23 = v_u_3.digest()
	v_u_3.str(v23, p22)
	return ("g.%*.%*"):format(p21, (v_u_3.hex(v23)))
end
function v_u_5.sourceOf(p24) -- name: sourceOf
	-- upvalues: (copy) v_u_5
	if type(p24) == "string" then
		local v25 = string.match(p24, "^g%.(%a+)%.%x+$")
		if v25 == nil or not v_u_5.validSource(v25) then
			return nil
		else
			return v25
		end
	else
		return nil
	end
end
function v_u_5.expectedCards(p26) -- name: expectedCards
	-- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_10
	if p26 == "chest" then
		return v_u_6.chestCards
	end
	local v27
	if type(p26) == "string" and v_u_9[p26] then
		v27 = v_u_10[p26]
	else
		v27 = nil
	end
	return not v27 and 0 or v27.cards
end
function v_u_5.coinValue(p28) -- name: coinValue
	-- upvalues: (copy) v_u_5, (copy) v_u_6
	local v29 = v_u_5.expectedCards(p28) * v_u_6.coinsPerCard
	local v30 = v_u_6.round
	local v31 = math.max(1, v30)
	local v32 = v29 / v31 + 0.5
	return math.floor(v32) * v31
end
function v_u_5.once(p33) -- name: once
	-- upvalues: (copy) v_u_6
	local v34 = v_u_6.once
	local v35
	if type(p33) == "string" and type(v34) == "table" then
		v35 = v34[p33] == true
	else
		v35 = false
	end
	return v35
end
function v_u_5.markKnown(p36, p37) -- name: markKnown
	local v38
	if p36 == nil then
		v38 = false
	else
		v38 = table.find(p36, p37) ~= nil
	end
	return v38
end
function v_u_5.coinsKnown(p39, p40) -- name: coinsKnown
	return table.find(p39, p40) ~= nil
end
function v_u_5.coinChange(p_u_41, p42) -- name: coinChange
	-- upvalues: (copy) v_u_11, (copy) v_u_12
	local v43 = math.floor(p42)
	local v_u_44 = math.max(0, v43)
	return function(p45)
		-- upvalues: (copy) v_u_44, (copy) p_u_41, (ref) v_u_11, (ref) v_u_12
		if v_u_44 > 0 and table.find(p45.receipts, p_u_41) == nil then
			local v46 = p45.coins + v_u_44
			local v47 = v_u_11
			p45.coins = math.min(v46, v47)
			local v48 = p45.receipts
			local v49 = p_u_41
			table.insert(v48, v49)
			while v_u_12 < #p45.receipts do
				table.remove(p45.receipts, 1)
			end
		end
	end
end
return v_u_5