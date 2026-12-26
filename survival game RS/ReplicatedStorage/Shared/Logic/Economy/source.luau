local v_u_1 = require("../Config/Economy")
require("../Types/Roles")
local v_u_4 = {
	["roundHalfUp"] = function(p2) -- name: roundHalfUp
		local v3 = p2 + 0.5
		return math.floor(v3)
	end
}
local v_u_5 = v_u_4.roundHalfUp
function v_u_4.killPay(p6, p7, p8) -- name: killPay
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v9 = (p6 ~= p6 or (p6 == (1 / 0) or p6 == (-1 / 0))) and 1 or p6
	local v10 = math.floor(v9)
	local v11 = math.max(1, v10)
	local v12 = (p7 ~= p7 or (p7 == (1 / 0) or p7 == (-1 / 0))) and 0 or p7
	local v13 = math.max(0, v12)
	local v14 = v_u_1.kill.min
	local v15 = v_u_5
	local v16 = 0
	local v17 = p8 or v_u_1.scale
	local v18 = v_u_1.scale
	if v17 ~= v17 or (v17 == (1 / 0) or v17 == (-1 / 0)) then
		v17 = v18
	end
	local v19 = math.max(v16, v17)
	local v20 = v_u_1.kill
	local v21 = v20.start
	local v22 = v20.full - v20.start
	local v23 = v13 / v20.rampS
	local v24 = v19 * (v21 + v22 * math.clamp(v23, 0, 1))
	local v25 = v_u_1.kill
	local v26
	if v11 <= v25.fullKills then
		v26 = 1
	else
		local v27 = v25.floorShare
		local v28 = v25.decay ^ (v11 - v25.fullKills)
		v26 = math.max(v27, v28)
	end
	local v29 = v24 * v26
	return math.max(v14, v15(v29))
end
function v_u_4.killCoins(p30, p31, p32, p33) -- name: killCoins
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	local v34 = v_u_4.killPay(p30, p31, p33)
	if p32 == true then
		return v34 * v_u_1.trapKillMult
	else
		return v34
	end
end
function v_u_4.surviveCoins(p35, p36) -- name: surviveCoins
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v37 = v_u_1.survive
	local v38 = v37.cap
	local v39 = (p35 ~= p35 or (p35 == (1 / 0) or p35 == (-1 / 0))) and 0 or p35
	local v40 = math.max(0, v39) * v37.perS
	local v41 = math.floor(v40)
	local v42 = math.min(v38, v41)
	local v43 = v_u_5
	local v44 = 0
	local v45 = p36 or v_u_1.scale
	local v46 = v_u_1.scale
	if v45 == v45 and (v45 ~= (1 / 0) and v45 ~= (-1 / 0)) then
		v46 = v45
	end
	return v43(math.max(v44, v46) * v42)
end
function v_u_4.isActive(p47, p48) -- name: isActive
	-- upvalues: (copy) v_u_1
	return p47 - p48 <= v_u_1.survive.idleS
end
function v_u_4.moved(p49) -- name: moved
	-- upvalues: (copy) v_u_1
	return v_u_1.survive.moveStuds <= p49
end
function v_u_4.placeCoins(p50, p51, p52) -- name: placeCoins
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v53 = v_u_1.place
	local v54 = (p51 ~= p51 or (p51 == (1 / 0) or p51 == (-1 / 0))) and 1 or p51
	local v55 = math.floor(v54)
	local v56 = math.max(1, v55)
	if p50 ~= p50 or (p50 == (1 / 0) or p50 == (-1 / 0)) then
		p50 = v56
	end
	local v57 = math.floor(p50)
	local v58
	if v57 < 1 then
		v58 = v56
	else
		v58 = math.min(v57, v56)
	end
	if v58 == 1 then
		local v59 = v_u_5
		local v60 = 0
		local v61 = p52 or v_u_1.scale
		local v62 = v_u_1.scale
		if v61 ~= v61 or (v61 == (1 / 0) or v61 == (-1 / 0)) then
			v61 = v62
		end
		return v59(math.max(v60, v61) * v53.victor)
	end
	local v63 = (v56 - v58) / (v56 - 1)
	local v64 = v_u_5
	local v65 = 0
	local v66 = p52 or v_u_1.scale
	local v67 = v_u_1.scale
	if v66 ~= v66 or (v66 == (1 / 0) or v66 == (-1 / 0)) then
		v66 = v67
	end
	return v64(math.max(v65, v66) * (v53.base + v53.span * v63 ^ v53.power))
end
function v_u_4.payout(p68, p69) -- name: payout
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	local v70 = p68.killTrap
	local v71 = {}
	for v72, v73 in p68.killAt do
		local v74 = {}
		local v75 = (v73 ~= v73 or (v73 == (1 / 0) or v73 == (-1 / 0))) and 0 or v73
		v74.at = math.max(0, v75)
		local v76
		if v70 == nil then
			v76 = false
		else
			v76 = v70[v72] == true
		end
		v74.trap = v76
		v74.i = v72
		table.insert(v71, v74)
	end
	table.sort(v71, function(p77, p78)
		if p77.at == p78.at then
			return p77.i < p78.i
		else
			return p77.at < p78.at
		end
	end)
	local v79 = 0
	for v80, v81 in v71 do
		v79 = v79 + v_u_4.killCoins(v80, v81.at, v81.trap, p69)
	end
	local v82 = p68.aliveS
	local v83 = (v82 ~= v82 or (v82 == (1 / 0) or v82 == (-1 / 0))) and 0 or v82
	local v84 = math.max(0, v83)
	local v85 = p68.activeS
	local v86 = (v85 ~= v85 or (v85 == (1 / 0) or v85 == (-1 / 0))) and 0 or v85
	local v87 = math.clamp(v86, 0, v84)
	local v88 = p68.of
	local v89 = (v88 ~= v88 or (v88 == (1 / 0) or v88 == (-1 / 0))) and 1 or v88
	local v90 = math.floor(v89)
	local v91 = math.max(1, v90)
	local v92 = p68.left
	local v93 = 0
	local v94 = 0
	local v95 = 0
	if v92 then
		local v96 = v79 * v_u_1.forfeitKillShare
		v79 = math.floor(v96)
	else
		local v97 = p68.place
		if v97 ~= v97 or (v97 == (1 / 0) or v97 == (-1 / 0)) then
			v97 = v91
		end
		local v98 = math.floor(v97)
		if v98 < 1 then
			v93 = v91
		else
			v93 = math.min(v98, v91)
		end
		v94 = v_u_4.surviveCoins(v87, p69)
		v95 = v_u_4.placeCoins(v93, v91, p69)
	end
	local v99 = {
		["kills"] = #v71,
		["killCoins"] = v79,
		["aliveS"] = v84,
		["activeS"] = v87,
		["surviveCoins"] = v94,
		["place"] = v93,
		["of"] = v91,
		["placeCoins"] = v95
	}
	local v100 = p68.won
	if v100 then
		v100 = not v92
	end
	v99.won = v100
	v99.forfeit = v92
	local v101 = v_u_1.maxPerMatch
	local v102 = v79 + v94 + v95
	v99.total = math.min(v101, v102)
	return v99
end
function v_u_4.holdS(p103) -- name: holdS
	-- upvalues: (copy) v_u_1
	local v104 = (p103 ~= p103 or (p103 == (1 / 0) or p103 == (-1 / 0))) and 0 or p103
	local v105 = v_u_1.holdMaxS
	return math.clamp(v104, 0, v105)
end
function v_u_4.levelCost(p106) -- name: levelCost
	-- upvalues: (copy) v_u_1
	local v107 = v_u_1.level
	local v108 = (p106 ~= p106 or (p106 == (1 / 0) or p106 == (-1 / 0))) and 1 or p106
	local v109 = math.floor(v108)
	return v109 < 2 and 0 or (v107.max < v109 and (1 / 0) or (v107.costs[v109] or (1 / 0)))
end
function v_u_4.totalTo(p110) -- name: totalTo
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	local v111 = v_u_1.level.max
	local v112 = (p110 ~= p110 or (p110 == (1 / 0) or p110 == (-1 / 0))) and 1 or p110
	local v113 = math.floor(v112)
	local v114 = 0
	for v115 = 2, math.min(v111, v113) do
		v114 = v114 + v_u_4.levelCost(v115)
	end
	return v114
end
function v_u_4.pack(p116) -- name: pack
	-- upvalues: (copy) v_u_1
	if type(p116) ~= "string" then
		return nil, nil
	end
	for v117, v118 in v_u_1.coinPacks do
		if v118.id ~= p116 then
			continue
		end
		return v118, v117
	end
	return nil, nil
end
function v_u_4.packByProduct(p119) -- name: packByProduct
	-- upvalues: (copy) v_u_1
	if type(p119) ~= "number" or p119 == 0 then
		return nil, nil
	end
	for v120, v121 in v_u_1.coinPacks do
		if v121.productId ~= p119 then
			continue
		end
		return v121, v120
	end
	return nil, nil
end
function v_u_4.packBonus(p122) -- name: packBonus
	-- upvalues: (copy) v_u_1
	local v123 = v_u_1.coinPacks[1]
	return p122.coins / (p122.robux * v123.coins / v123.robux) - 1
end
function v_u_4.bonusPercent(p124) -- name: bonusPercent
	-- upvalues: (copy) v_u_4
	local v125 = v_u_4.roundHalfUp
	local v126 = v_u_4.packBonus(p124) * 100
	return math.max(0, v125(v126))
end
return v_u_4