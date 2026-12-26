local v_u_1 = require("../Config/Cards")
local v_u_2 = require("../Config/Roles")
local v_u_3 = require("./Economy")
local v4 = require("../Config/Economy")
local v_u_5 = require("./Hash")
require("../Types/Roles")
local v_u_6 = require("./Rng")
local v_u_7 = v4.level.max
local v_u_8 = v_u_2.startLevel
local v_u_9 = {}
local v_u_10 = {}
local v_u_11 = {}
for _, v12 in v_u_2.list do
	local v13 = v12.id
	table.insert(v_u_9, v13)
	v_u_10[v12.id] = v12
	local v14 = #v12.levels == v_u_7
	local v15 = ("Logic/Roles: %* has %* levels, not %*"):format(v12.id, #v12.levels, v_u_7)
	assert(v14, v15)
end
local v_u_16 = v_u_2.base
local v17
if v_u_10[v_u_16] == nil then
	v17 = false
else
	v17 = v_u_10[v_u_16].robux == nil
end
local v18 = ("Logic/Roles: the base class %* is no coin class"):format(v_u_16)
assert(v17, v18)
local function v_u_23(p19) -- name: frozenCopy
	-- upvalues: (copy) v_u_23
	if type(p19) ~= "table" then
		return p19
	end
	local v20 = {}
	for v21, v22 in p19 do
		v20[v21] = v_u_23(v22)
	end
	return table.freeze(v20)
end
local v_u_24 = table.freeze({})
local v_u_25 = {}
for _, v26 in v_u_2.list do
	local v27 = {}
	for v28, v29 in v26.levels do
		v27[v28] = v_u_23(v29.perks)
	end
	v_u_25[v26.id] = v27
end
function v_u_11.level(p30) -- name: level
	-- upvalues: (copy) v_u_7
	if type(p30) ~= "number" or p30 ~= p30 then
		return 1
	end
	local v31 = math.floor(p30)
	local v32 = v_u_7
	return math.clamp(v31, 1, v32)
end
function v_u_11.perks(p33, p34) -- name: perks
	-- upvalues: (copy) v_u_10, (copy) v_u_24, (copy) v_u_25, (copy) v_u_11
	local v35
	if type(p33) == "string" then
		v35 = v_u_10[p33]
	else
		v35 = nil
	end
	if v35 == nil then
		return v_u_24
	else
		return v_u_25[v35.id][v_u_11.level(p34)]
	end
end
function v_u_11.start(p36, p37) -- name: start
	-- upvalues: (copy) v_u_10, (copy) v_u_11
	local v38
	if type(p36) == "string" then
		v38 = v_u_10[p36]
	else
		v38 = nil
	end
	local v39 = {}
	if v38 == nil then
		return v39
	end
	for _, v40 in v38.levels[v_u_11.level(p37)].start do
		local v41 = {
			["item"] = v40.item,
			["count"] = v40.count
		}
		table.insert(v39, v41)
	end
	return v39
end
function v_u_11.base() -- name: base
	-- upvalues: (copy) v_u_16
	return v_u_16
end
function v_u_11.owns(p42, p43, p44) -- name: owns
	-- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_16, (copy) v_u_8
	local v45
	if type(p43) == "string" then
		v45 = v_u_10[p43]
	else
		v45 = nil
	end
	if v45 == nil then
		return nil
	else
		local v46
		if p42 then
			local v47 = p42[v45.id]
			if type(v47) == "number" then
				v46 = v_u_11.level(v47)
			elseif type(v47) == "table" then
				local v48 = v47.level
				if type(v48) == "number" then
					v46 = v_u_11.level(v48)
				else
					v46 = nil
				end
			else
				v46 = nil
			end
		else
			v46 = nil
		end
		if v46 == nil and (v45.id == v_u_16 and p44 ~= true) then
			return v_u_8
		else
			return v46
		end
	end
end
function v_u_11.choose(p49, p50, p51, p52) -- name: choose
	-- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_8, (copy) v_u_9, (copy) v_u_16
	local v53
	if p52 then
		v53 = p52.stale == true and true or p52.loaded == false
	else
		v53 = p52
	end
	local v_u_54 = not v53
	if p52 then
		p52 = p52.passOwned
	end
	local v_u_55 = {}
	if v_u_54 and p49 then
		for v56, v57 in p49 do
			local v58
			if type(v57) == "number" then
				v58 = v_u_11.level(v57)
			elseif type(v57) == "table" then
				local v59 = v57.level
				if type(v59) == "number" then
					v58 = v_u_11.level(v59)
				else
					v58 = nil
				end
			else
				v58 = nil
			end
			if v_u_10[v56] == nil or v58 == nil then
				continue
			end
			v_u_55[v56] = v58
		end
	end
	if p52 then
		for v60, v61 in p52 do
			local v62 = v_u_10[v60]
			if v61 ~= true or (v62 == nil or (v62.robux == nil or v_u_55[v60] ~= nil)) then
				continue
			end
			v_u_55[v60] = v_u_8
		end
	end
	local v63 = nil
	for _, v64 in v_u_9 do
		local v65 = v_u_55[v64]
		if v65 == nil or v63 ~= nil and v_u_55[v63] >= v65 then
			continue
		end
		v63 = v64
	end
	if v_u_55[v_u_16] == nil then
		v_u_55[v_u_16] = v_u_8
	end
	local function v68(p66) -- name: answer
		-- upvalues: (copy) v_u_55, (copy) v_u_54, (ref) v_u_16
		local v67 = v_u_55[p66]
		if v_u_54 or p66 ~= v_u_16 then
			return p66, v67, "owned"
		else
			return p66, v67, "fallback"
		end
	end
	local v69
	if type(p51) == "string" then
		v69 = v_u_10[p51]
	else
		v69 = nil
	end
	local v70
	if v69 == nil or v_u_55[v69.id] == nil then
		v70 = nil
	else
		v70 = v69.id
	end
	if v70 then
		return v68(v70)
	end
	if v_u_54 then
		local v71
		if type(p50) == "string" then
			v71 = v_u_10[p50]
		else
			v71 = nil
		end
		local v72
		if v71 == nil or v_u_55[v71.id] == nil then
			v72 = nil
		else
			v72 = v71.id
		end
		if v72 then
			return v68(v72)
		end
		if (p50 == nil or p50 == "") and v63 then
			return v68(v63)
		end
	end
	return v68(v_u_16)
end
function v_u_11.chooseCards(p73, p74, p75) -- name: chooseCards
	-- upvalues: (copy) v_u_11, (copy) v_u_10, (copy) v_u_9
	local v76 = {}
	if p73 then
		for v77, v78 in p73 do
			local v79
			if type(v78) == "number" then
				v79 = v_u_11.level(v78)
			elseif type(v78) == "table" then
				local v80 = v78.level
				if type(v80) == "number" then
					v79 = v_u_11.level(v80)
				else
					v79 = nil
				end
			else
				v79 = nil
			end
			if v_u_10[v77] == nil or v79 == nil then
				continue
			end
			v76[v77] = v79
		end
	end
	local v81
	if type(p75) == "string" then
		v81 = v_u_10[p75]
	else
		v81 = nil
	end
	local v82
	if v81 == nil or v76[v81.id] == nil then
		v82 = nil
	else
		v82 = v81.id
	end
	if not v82 then
		local v83
		if type(p74) == "string" then
			v83 = v_u_10[p74]
		else
			v83 = nil
		end
		if v83 == nil or v76[v83.id] == nil then
			v82 = nil
		else
			v82 = v83.id
		end
	end
	if v82 == nil then
		for _, v84 in v_u_9 do
			local v85 = v76[v84]
			if v85 == nil or v82 ~= nil and v76[v82] >= v85 then
				continue
			end
			v82 = v84
		end
	end
	if v82 == nil then
		return nil, 1
	else
		return v82, v76[v82]
	end
end
function v_u_11.botCap(p86) -- name: botCap
	-- upvalues: (copy) v_u_2, (copy) v_u_7, (copy) v_u_3
	local v87 = v_u_2.bots
	local v88 = p86.launchedAt
	if v88 == nil then
		v88 = v_u_2.launchedAt
	end
	if type(v88) ~= "number" or ((v88 ~= v88 or (v88 == (1 / 0) or v88 == (-1 / 0))) and 0 or v88) <= 0 then
		return v87.rookieMax
	end
	local v89 = p86.unix
	if v89 ~= v89 or (v89 == (1 / 0) or v89 == (-1 / 0)) then
		v89 = v88
	end
	local v90 = (v89 - v88) / 86400
	local v91 = v87.minLevel
	for v92 = v87.minLevel + 1, v_u_7 do
		if v_u_3.totalTo(v92) > v87.coinsPerDay * v90 then
			continue
		end
		v91 = v92
	end
	if p86.rookie then
		local v93 = v87.rookieMax
		v91 = math.min(v91, v93)
	end
	return v91
end
function v_u_11.botDraw(p94, p95) -- name: botDraw
	-- upvalues: (copy) v_u_2, (copy) v_u_6, (copy) v_u_5, (copy) v_u_9, (copy) v_u_10, (copy) v_u_16, (copy) v_u_11
	local v96 = v_u_2.bots
	local v97 = v_u_6.new(v_u_5.fork(v_u_5.root(tostring(p94), 1), "role"))
	local v98 = {}
	for v99, v100 in v_u_9 do
		local v101 = v_u_10[v100].botWeight
		local v102
		if v101 == nil then
			if v100 == v_u_16 then
				v102 = v96.baseWeight
			elseif v_u_10[v100].premium == true then
				v102 = v96.robuxWeight
			else
				v102 = v96.weight
			end
		else
			v102 = math.max(0, v101)
		end
		v98[v99] = v102
	end
	local v103 = v_u_9[v97:weighted(v98)]
	local v104 = v96.minLevel
	local v105 = v_u_11.botCap
	local v106 = {}
	for v107 = v104, math.max(v104, v105(p95)) do
		v106[v107 - v104 + 1] = v96.levelDecay ^ (v107 - v104)
	end
	return v103, v104 - 1 + v97:weighted(v106)
end
local v_u_108 = v_u_1.limited
function v_u_11.limitedOffered(p109, p110) -- name: limitedOffered
	-- upvalues: (copy) v_u_10, (copy) v_u_1, (copy) v_u_108
	local v111
	if type(p109) == "string" then
		v111 = v_u_10[p109]
	else
		v111 = nil
	end
	local v112
	if v111 then
		v112 = v111.robux
	else
		v112 = nil
	end
	if v111 ~= nil and v112 ~= nil then
		local v113 = v111.id
		if v_u_1.rarity[v113] == "LIMITED" then
			local v114 = v112.id
			if type(v114) ~= "number" or v112.id <= 0 then
				return false
			end
			local v115 = p110.held
			if v115 and v115[v111.id] then
				return false
			end
			local v116 = v_u_108[v111.id]
			local v117 = p110.now
			if v116 == nil or (type(v117) ~= "number" or (v117 ~= v117 or v116.endsAt <= v117)) then
				return false
			end
			if p110.variant == "coins" then
				return true
			end
			local v118
			if p110.variant == "cards" then
				v118 = p110.restricted == true
			else
				v118 = false
			end
			return v118
		end
	end
	return false
end
function v_u_11.checkSelect(p119, p120) -- name: checkSelect
	-- upvalues: (copy) v_u_10, (copy) v_u_11
	if type(p120) == "string" and (#p120 >= 1 and (#p120 <= 24 and v_u_10[p120] ~= nil)) then
		local v121 = v_u_10[p120]
		if p119.loaded then
			local v122 = v121.id
			if v_u_11.owns(p119.owned, v122, p119.cards) == nil then
				return false, "NotOwned"
			elseif p119.locked then
				return false, "Locked"
			else
				return true, nil
			end
		else
			return false, "NotReady"
		end
	else
		return false, "BadRequest"
	end
end
function v_u_11.checkBuy(p123, p124, p125) -- name: checkBuy
	-- upvalues: (copy) v_u_10, (copy) v_u_11, (copy) v_u_1
	local v126
	if type(p124) == "string" then
		v126 = v_u_10[p124]
	else
		v126 = nil
	end
	if v126 == nil or p125 ~= "coins" and p125 ~= "robux" then
		return false, "BadRequest"
	elseif p123.loaded then
		if p123.fresh then
			if p123.busy then
				return false, "Busy"
			else
				local v127 = v126.id
				if v_u_11.owns(p123.owned, v127, p123.cards) == nil then
					local v128 = v126.id
					if v_u_1.rarity[v128] == "LIMITED" and not v_u_11.limitedOffered(v126.id, {
						["variant"] = p123.variant,
						["restricted"] = p123.restricted,
						["now"] = p123.now,
						["held"] = p123.held
					}) then
						return false, "NotForSale"
					elseif v126.coins == nil and v126.robux == nil then
						return false, "NotForSale"
					elseif p125 == "coins" then
						local v129 = v126.coins
						if v129 == nil then
							return false, "RobuxOnly"
						elseif p123.coins < v129 then
							return false, "NoCoins"
						else
							return true, nil
						end
					else
						local v130 = v126.robux
						if v130 == nil then
							return false, "CoinsOnly"
						elseif v130.id == 0 then
							return false, "NotForSale"
						else
							return true, "Prompted"
						end
					end
				else
					return false, "Owned"
				end
			end
		else
			return false, "Offline"
		end
	else
		return false, "NotReady"
	end
end
function v_u_11.checkCoinBuy(p131, p132) -- name: checkCoinBuy
	-- upvalues: (copy) v_u_3
	local v133 = v_u_3.pack(p132)
	if v133 == nil then
		return false, "BadRequest"
	elseif p131.loaded then
		if p131.fresh then
			if p131.busy then
				return false, "Busy"
			elseif v133.productId == 0 then
				return false, "NotForSale"
			else
				return true, "Prompted"
			end
		else
			return false, "Offline"
		end
	else
		return false, "NotReady"
	end
end
function v_u_11.checkLevelUp(p134, p135, p136) -- name: checkLevelUp
	-- upvalues: (copy) v_u_10, (copy) v_u_7, (copy) v_u_11, (copy) v_u_3
	local v137
	if type(p135) == "string" then
		v137 = v_u_10[p135]
	else
		v137 = nil
	end
	if v137 == nil or (type(p136) ~= "number" or (p136 ~= math.floor(p136) or (p136 < 2 or v_u_7 < p136))) then
		return false, "BadRequest"
	elseif p134.loaded then
		if p134.fresh then
			local v138 = v137.id
			local v139 = v_u_11.owns(p134.owned, v138, p134.cards)
			if v139 == nil then
				return false, "NotOwned"
			elseif p136 <= v139 then
				return false, "Done"
			elseif p136 == v139 + 1 then
				if p134.coins < v_u_3.levelCost(p136) then
					return false, "NoCoins"
				else
					return true, nil
				end
			else
				return false, "BadRequest"
			end
		else
			return false, "Offline"
		end
	else
		return false, "NotReady"
	end
end
return v_u_11