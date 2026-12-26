local v_u_1 = require("./Clan")
local v_u_2 = require("../Config/Clan")
local v_u_3 = require("./Grants")
require("../Types/Clan")
local v_u_4 = {}
local v_u_5 = v_u_2.battle
local v_u_6 = v_u_2.points
local v_u_7 = v_u_2.rewards
local v_u_8 = v_u_2.levels
local v_u_9 = v_u_2.medals
local v_u_10 = v_u_2.colours
function v_u_4.days(p11, p12, p13) -- name: days
	if p12 <= 2 then
		p11 = p11 - 1
	end
	local v14
	if p11 >= 0 then
		v14 = p11
	else
		v14 = p11 - 399
	end
	local v15 = v14 // 400
	local v16 = p11 - v15 * 400
	local v17 = ((p12 + 9) % 12 * 153 + 2) // 5 + p13 - 1
	local v18 = v16 * 365 + v16 // 4 - v16 // 100 + v17
	return v15 * 146097 + v18 - 719468
end
function v_u_4.civil(p19) -- name: civil
	local v20 = p19 + 719468
	local v21
	if v20 >= 0 then
		v21 = v20
	else
		v21 = v20 - 146096
	end
	local v22 = v21 // 146097
	local v23 = v20 - v22 * 146097
	local v24 = (v23 - v23 // 1460 + v23 // 36524 - v23 // 146096) // 365
	local v25 = v24 + v22 * 400
	local v26 = v23 - (v24 * 365 + v24 // 4 - v24 // 100)
	local v27 = (v26 * 5 + 2) // 153
	local v28 = v26 - (v27 * 153 + 2) // 5 + 1
	local v29
	if v27 < 10 then
		v29 = v27 + 3
	else
		v29 = v27 - 9
	end
	if v29 <= 2 then
		v25 = v25 + 1
	end
	return v25, v29, v28
end
function v_u_4.dst(p30) -- name: dst
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v31 = v_u_4.civil(p30 // 86400)
	local v32 = v_u_4.days(v31, 3, 1)
	local v33 = (v32 + (7 - (v32 + 4) % 7) % 7 + 7) * 86400 + v_u_5.switchHour * 3600 - v_u_5.standardOffset
	local v34 = v_u_4.days(v31, 11, 1)
	local v35 = (v34 + (7 - (v34 + 4) % 7) % 7 + 0) * 86400 + v_u_5.switchHour * 3600 - v_u_5.daylightOffset
	local v36
	if v33 <= p30 then
		v36 = p30 < v35
	else
		v36 = false
	end
	return v36
end
function v_u_4.offset(p37) -- name: offset
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	if v_u_4.dst(p37) then
		return v_u_5.daylightOffset
	else
		return v_u_5.standardOffset
	end
end
function v_u_4.toUnix(p38, p39, p40, p41) -- name: toUnix
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v42 = v_u_4.days(p38, p39, p40) * 86400 + p41 * 3600
	local v43 = v42 - v_u_5.standardOffset
	if v_u_4.dst(v43) then
		return v42 - v_u_5.daylightOffset
	else
		return v43
	end
end
function v_u_4.idOf(p44, p45, p46) -- name: idOf
	return string.format("%04d-%02d-%02d", p44, p45, p46)
end
local function v_u_59(p47, p48) -- name: windowOf
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local v49, v50, v51 = v_u_4.civil(p47)
	local v52, v53, v54 = v_u_4.civil(p47 + v_u_5.closeDays)
	local v55 = v_u_4.toUnix(v49, v50, v51, v_u_5.openHour)
	local v56 = v_u_4.toUnix(v52, v53, v54, v_u_5.closeHour)
	local v57 = {}
	local v58
	if v55 <= p48 then
		v58 = p48 < v56
	else
		v58 = false
	end
	v57.open = v58
	v57.weekId = v_u_4.idOf(v49, v50, v51)
	v57.startsAt = v55
	v57.endsAt = v56
	return v57
end
function v_u_4.window(p60) -- name: window
	-- upvalues: (copy) v_u_4, (copy) v_u_59
	local v61 = (p60 + v_u_4.offset(p60)) // 86400
	local v62 = v61 - ((v61 + 4) % 7 - 5) % 7
	local v63 = v_u_59(v62, p60)
	if v63.endsAt <= p60 then
		return v_u_59(v62 + 7, p60)
	else
		return v63
	end
end
function v_u_4.lastClosed(p64) -- name: lastClosed
	-- upvalues: (copy) v_u_4, (copy) v_u_59
	local v65 = (p64 + v_u_4.offset(p64)) // 86400
	local v66 = v65 - ((v65 + 4) % 7 - 5) % 7
	local v67 = v_u_59(v66, p64)
	if v67.endsAt <= p64 then
		return v67
	else
		return v_u_59(v66 - 7, p64)
	end
end
local function v_u_79(p68) -- name: fridayById
	-- upvalues: (copy) v_u_4
	local v69, v70, v71
	if type(p68) == "string" then
		local v72, v73, v74 = string.match(p68, "^(%d%d%d%d)%-(%d%d)%-(%d%d)$")
		if v72 == nil then
			v69 = nil
			v70 = nil
			v71 = nil
		else
			v69 = tonumber(v72)
			v70 = tonumber(v73)
			v71 = tonumber(v74)
		end
	else
		v69 = nil
		v70 = nil
		v71 = nil
	end
	if v69 == nil or (v70 == nil or (v71 == nil or (v70 < 1 or (v70 > 12 or (v71 < 1 or v71 > 31))))) then
		return nil
	else
		local v75 = v_u_4.days(v69, v70, v71)
		local v76, v77, v78 = v_u_4.civil(v75)
		if v76 == v69 and (v77 == v70 and (v78 == v71 and (v75 + 4) % 7 == 5)) then
			return v75
		else
			return nil
		end
	end
end
function v_u_4.bounds(p80) -- name: bounds
	-- upvalues: (copy) v_u_79, (copy) v_u_59
	local v81 = v_u_79(p80)
	if v81 == nil then
		return nil, nil
	end
	local v82 = v_u_59(v81, 0)
	return v82.startsAt, v82.endsAt
end
function v_u_4.next(p83) -- name: next
	-- upvalues: (copy) v_u_79, (copy) v_u_4
	local v84 = v_u_79(p83)
	if v84 == nil then
		return nil
	else
		return v_u_4.idOf(v_u_4.civil(v84 + 7))
	end
end
function v_u_4.writable(p85, p86) -- name: writable
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local _, v87 = v_u_4.bounds(p85)
	local v88
	if v87 == nil then
		v88 = false
	else
		v88 = p86 < v87 + v_u_5.writeGraceS
	end
	return v88
end
function v_u_4.raisable(p89, p90) -- name: raisable
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local _, v91 = v_u_4.bounds(p89)
	local v92
	if v91 == nil then
		v92 = false
	else
		v92 = p90 < v91 + v_u_5.raiseGraceS
	end
	return v92
end
function v_u_4.payable(p93, p94) -- name: payable
	-- upvalues: (copy) v_u_4, (copy) v_u_5
	local _, v95 = v_u_4.bounds(p93)
	local v96
	if v95 == nil then
		v96 = false
	else
		v96 = v95 + v_u_5.payGraceS <= p94
	end
	return v96
end
function v_u_4.points(p97, p98) -- name: points
	-- upvalues: (copy) v_u_6
	local v99 = v_u_6.place
	local v100
	if type(p98) == "number" and (p98 == p98 and (p98 ~= (1 / 0) and p98 ~= (-1 / 0))) then
		local v101 = math.floor(p98)
		v100 = math.max(0, v101)
	else
		v100 = 0
	end
	local v102 = v99[v100] or 0
	local v103
	if type(p97) == "number" and (p97 == p97 and (p97 ~= (1 / 0) and p97 ~= (-1 / 0))) then
		local v104 = math.floor(p97)
		v103 = math.max(0, v104)
	else
		v103 = 0
	end
	return v103 * v_u_6.kill + v102
end
function v_u_4.keep(p105, p106) -- name: keep
	-- upvalues: (copy) v_u_6
	local v107 = 0
	local v108 = v_u_6.cap
	local v109
	if type(p105) == "number" and (p105 == p105 and (p105 ~= (1 / 0) and p105 ~= (-1 / 0))) then
		local v110 = math.floor(p105)
		v109 = math.max(0, v110)
	else
		v109 = 0
	end
	local v111 = v108 - v109
	local v112 = math.max(v107, v111)
	local v113
	if type(p106) == "number" and (p106 == p106 and (p106 ~= (1 / 0) and p106 ~= (-1 / 0))) then
		local v114 = math.floor(p106)
		v113 = math.max(0, v114)
	else
		v113 = 0
	end
	return math.min(v112, v113)
end
function v_u_4.reward(p115, p116) -- name: reward
	-- upvalues: (copy) v_u_7, (copy) v_u_2
	local v117
	if type(p115) == "number" and (p115 == p115 and (p115 ~= (1 / 0) and p115 ~= (-1 / 0))) then
		local v118 = math.floor(p115)
		v117 = math.max(0, v118)
	else
		v117 = 0
	end
	local v119 = nil
	for v120, v121 in v_u_7 do
		if v121.total > v117 then
			continue
		end
		v119 = v120
	end
	if type(p116) == "number" and (p116 >= 1 and p116 <= v_u_2.topRanks) then
		v119 = v117 > 0 and #v_u_7 or v119
	end
	if v119 == nil then
		return nil
	end
	local v122 = v_u_7[v119]
	return {
		["tier"] = v122.tier,
		["count"] = v122.count,
		["row"] = v119
	}
end
function v_u_4.rewardKeys(p123, p124) -- name: rewardKeys
	local v125 = math.floor(p124)
	local v126 = {}
	for v127 = 1, math.max(0, v125) do
		local v128
		if v127 == 1 then
			v128 = p123
		else
			v128 = ("%*-%*"):format(p123, v127)
		end
		table.insert(v126, v128)
	end
	return v126
end
function v_u_4.coins(p129) -- name: coins
	-- upvalues: (copy) v_u_3
	return p129 == nil and 0 or v_u_3.coinValue(p129.tier) * p129.count
end
function v_u_4.price(p130, p131) -- name: price
	-- upvalues: (copy) v_u_2, (copy) v_u_8
	local v132 = 1
	local v133
	if type(p130) == "number" and (p130 == p130 and (p130 ~= (1 / 0) and p130 ~= (-1 / 0))) then
		local v134 = math.floor(p130)
		v133 = math.max(0, v134)
	else
		v133 = 0
	end
	local v135 = math.max(v132, v133)
	if type(p131) == "number" and p131 == math.floor(p131) then
		if v_u_2.maxLevel <= v135 then
			return nil, "Max"
		elseif p131 == v135 + 1 then
			local v136 = v_u_8[p131]
			if v136 == nil then
				return nil, "BadRequest"
			else
				return v136.price, nil
			end
		else
			local v137 = nil
			if p131 <= v135 then
				return v137, "Owned"
			else
				return v137, "NotNext"
			end
		end
	else
		return nil, "BadRequest"
	end
end
function v_u_4.colour(p138, p139) -- name: colour
	-- upvalues: (copy) v_u_9, (copy) v_u_2, (copy) v_u_8
	if type(p139) == "number" and v_u_9[p139] then
		return v_u_9[p139]
	end
	local v140 = v_u_2.defaultColour
	local v141
	if type(p138) == "number" and (p138 == p138 and (p138 ~= (1 / 0) and p138 ~= (-1 / 0))) then
		local v142 = math.floor(p138)
		v141 = math.max(0, v142)
	else
		v141 = 0
	end
	local v143 = v_u_2.maxLevel
	for v144 = 2, math.min(v141, v143) do
		local v145 = v_u_8[v144]
		if not v145 then
			continue
		end
		v140 = v145.colour
	end
	return v140
end
function v_u_4.colourOf(p146, p147, p148, p149) -- name: colourOf
	-- upvalues: (copy) v_u_4
	if type(p147) ~= "string" or p147 ~= v_u_4.lastClosed(p149).weekId then
		p148 = nil
	end
	return v_u_4.colour(p146, p148)
end
function v_u_4.validColour(p150) -- name: validColour
	-- upvalues: (copy) v_u_10
	local v151
	if type(p150) == "string" then
		v151 = v_u_10[p150] ~= nil
	else
		v151 = false
	end
	return v151
end
local function v_u_160(p152) -- name: counts
	local v153 = {}
	if type(p152) == "table" then
		for v154, v155 in p152 do
			if type(v154) ~= "string" then
				continue
			end
			local v156
			if type(v155) == "number" and (v155 == v155 and (v155 ~= (1 / 0) and v155 ~= (-1 / 0))) then
				local v157 = math.floor(v155)
				v156 = math.max(0, v157)
			else
				v156 = 0
			end
			if v156 <= 0 then
				continue
			end
			local v158
			if type(v155) == "number" and (v155 == v155 and (v155 ~= (1 / 0) and v155 ~= (-1 / 0))) then
				local v159 = math.floor(v155)
				v158 = math.max(0, v159)
			else
				v158 = 0
			end
			v153[v154] = v158
		end
	end
	return v153
end
function v_u_4.asWeek(p161) -- name: asWeek
	-- upvalues: (copy) v_u_160
	local v162 = type(p161) ~= "table" and {} or p161
	local v163 = {}
	local v164 = v162.p
	local v165
	if type(v164) == "number" and (v164 == v164 and (v164 ~= (1 / 0) and v164 ~= (-1 / 0))) then
		local v166 = math.floor(v164)
		v165 = math.max(0, v166)
	else
		v165 = 0
	end
	v163.p = v165
	v163.c = v_u_160(v162.c)
	v163.r = v162.r == true and true or nil
	return v163
end
function v_u_4.earn(p167, p168, p169) -- name: earn
	-- upvalues: (copy) v_u_4
	local v170 = v_u_4.keep(p167.p, p169)
	if v170 > 0 then
		p167.p = p167.p + v170
		p167.c[p168] = (p167.c[p168] or 0) + v170
	end
	return v170
end
function v_u_4.recordWeek(p171, p172, p173) -- name: recordWeek
	-- upvalues: (copy) v_u_4
	local v174 = v_u_4.asWeek(p171)
	local v175 = v_u_4.earn(v174, p172, p173)
	local v176
	if v175 > 0 then
		v176 = v174
	else
		v176 = nil
	end
	return v176, v175, v174.c[p172] or 0
end
function v_u_4.bestClan(p177) -- name: bestClan
	local v178 = 0
	local v179 = nil
	for v180, v181 in p177.c do
		if v178 >= v181 and (v181 ~= v178 or (v179 == nil or v180 >= v179)) then
			continue
		end
		v179 = v180
		v178 = v181
	end
	return v179, v178
end
function v_u_4.markRewarded(p182) -- name: markRewarded
	if p182.r == true then
		return false
	end
	p182.r = true
	return true
end
function v_u_4.asTally(p183) -- name: asTally
	-- upvalues: (copy) v_u_160
	return {
		["m"] = v_u_160((type(p183) ~= "table" and {} or p183).m)
	}
end
function v_u_4.credit(p184, p185, p186) -- name: credit
	local v187
	if type(p186) == "number" and (p186 == p186 and (p186 ~= (1 / 0) and p186 ~= (-1 / 0))) then
		local v188 = math.floor(p186)
		v187 = math.max(0, v188)
	else
		v187 = 0
	end
	if v187 > 0 then
		local v189 = tostring(p185)
		p184.m[v189] = (p184.m[v189] or 0) + v187
	end
end
function v_u_4.reach(p190, p191, p192) -- name: reach
	local v193
	if type(p192) == "number" and (p192 == p192 and (p192 ~= (1 / 0) and p192 ~= (-1 / 0))) then
		local v194 = math.floor(p192)
		v193 = math.max(0, v194)
	else
		v193 = 0
	end
	local v195 = tostring(p191)
	if v193 <= (p190.m[v195] or 0) then
		return false
	end
	p190.m[v195] = v193
	return true
end
function v_u_4.sum(p196) -- name: sum
	local v197 = 0
	for _, v198 in p196.m do
		v197 = v197 + v198
	end
	return v197
end
function v_u_4.recordTally(p199, p200, p201) -- name: recordTally
	-- upvalues: (copy) v_u_4
	local v202 = v_u_4.asTally(p199)
	local v203
	if v_u_4.reach(v202, p200, p201) then
		v203 = v202
	else
		v203 = nil
	end
	return v203, v_u_4.sum(v202)
end
function v_u_4.raised(p204, p205) -- name: raised
	local v206
	if type(p205) == "number" and (p205 == p205 and (p205 ~= (1 / 0) and p205 ~= (-1 / 0))) then
		local v207 = math.floor(p205)
		v206 = math.max(0, v207)
	else
		v206 = 0
	end
	local v208
	if type(p204) == "number" and (p204 == p204 and (p204 ~= (1 / 0) and p204 ~= (-1 / 0))) then
		local v209 = math.floor(p204)
		v208 = math.max(0, v209)
	else
		v208 = 0
	end
	if v206 <= v208 then
		return nil
	else
		return v206
	end
end
function v_u_4.pay(p210, p211, p212, p213) -- name: pay
	-- upvalues: (copy) v_u_9
	if p210 == nil then
		return false, "Gone"
	end
	local v214 = p210.paid
	if type(v214) == "string" and p211 <= v214 then
		return false, "Paid"
	end
	local v215 = p210.points
	local v216
	if type(v215) == "number" and (v215 == v215 and (v215 ~= (1 / 0) and v215 ~= (-1 / 0))) then
		local v217 = math.floor(v215)
		v216 = math.max(0, v217)
	else
		v216 = 0
	end
	local v218
	if type(p212) == "number" and (p212 == p212 and (p212 ~= (1 / 0) and p212 ~= (-1 / 0))) then
		local v219 = math.floor(p212)
		v218 = math.max(0, v219)
	else
		v218 = 0
	end
	p210.points = v216 + v218
	p210.paid = p211
	if p213 ~= nil and v_u_9[p213] ~= nil then
		local v220
		if type(p212) == "number" and (p212 == p212 and (p212 ~= (1 / 0) and p212 ~= (-1 / 0))) then
			local v221 = math.floor(p212)
			v220 = math.max(0, v221)
		else
			v220 = 0
		end
		if v220 > 0 then
			p210.medalWeek = p211
			p210.medalRank = p213
		end
	end
	return true, nil
end
function v_u_4.buy(p222, p223, p224) -- name: buy
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	if p222 == nil then
		return false, "Gone", nil
	end
	local v225, v226 = v_u_1.can(p222, p223, "spend")
	if not v225 then
		return false, v226 or "NotAllowed", nil
	end
	local v227, v228 = v_u_4.price(p222.level, p224)
	if v227 == nil then
		return false, v228, nil
	end
	local v229 = p222.points
	local v230
	if type(v229) == "number" and (v229 == v229 and (v229 ~= (1 / 0) and v229 ~= (-1 / 0))) then
		local v231 = math.floor(v229)
		v230 = math.max(0, v231)
	else
		v230 = 0
	end
	if v230 < v227 then
		return false, "NoPoints", v227
	end
	p222.points = v230 - v227
	p222.level = p224
	return true, nil, v227
end
return table.freeze(v_u_4)