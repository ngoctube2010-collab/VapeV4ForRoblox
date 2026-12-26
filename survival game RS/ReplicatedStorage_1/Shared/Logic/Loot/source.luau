require("../Types/Chest")
local v_u_1 = require("../Config/Items")
require("../Types/Items")
local v_u_2 = require("../Config/Loot")
require("./Rng")
local v_u_3 = require("../Config/Weapons")
local v4 = v_u_2.entries
local v_u_5 = #v4
local v_u_6 = table.clone(v4)
local v7 = {}
local v_u_8 = {}
local v_u_9 = {}
local v_u_10 = {}
local v_u_11 = {}
local v_u_12 = {}
for v13 in v_u_2.roleEntries do
	table.insert(v7, v13)
end
table.sort(v7)
for _, v14 in v7 do
	local v15 = {}
	for _, v16 in v_u_2.roleEntries[v14] do
		table.insert(v_u_6, v16)
		v_u_8[#v_u_6] = v14
		v_u_9[#v_u_6] = v16.minLevel
		v_u_10[#v_u_6] = v16.maxLevel or (1 / 0)
		local v17 = #v_u_6
		table.insert(v15, v17)
	end
	if #v15 <= 0 then
		break
	end
	v_u_11[v14] = v15
end
local v_u_18 = {}
local v_u_19 = {
	["RARE"] = true,
	["EPIC"] = true
}
local v_u_20 = {}
local v_u_21 = {}
local function v_u_29(p22, p23) -- name: ownOf
	-- upvalues: (copy) v_u_11, (copy) v_u_9, (copy) v_u_10
	local v24
	if p22 then
		v24 = v_u_11[p22]
	else
		v24 = nil
	end
	if v24 then
		local v25
		if type(p23) == "number" and p23 == p23 then
			local v26 = math.floor(p23)
			v25 = math.max(1, v26)
		else
			v25 = 1
		end
		local v27 = {}
		for _, v28 in v24 do
			if v_u_9[v28] > v25 or v25 > v_u_10[v28] then
				continue
			end
			table.insert(v27, v28)
		end
		if #v27 == 0 then
			return nil, ""
		else
			return v27, ("%*:%*"):format(p22, (table.concat(v27, ",")))
		end
	else
		return nil, ""
	end
end
for v30, v31 in v_u_6 do
	local v32 = v31.target
	local v33 = 1
	for v34, v35 in v_u_2.tiers do
		if v35.from > v32 then
			continue
		end
		v33 = v34
	end
	v_u_18[v30] = v33
	local v36
	if v_u_5 < v30 then
		v36 = v_u_1.def(v31.item)
	else
		v36 = nil
	end
	if not v36 then
		break
	end
	for v37, v38 in v_u_2.tiers do
		if v38.tier ~= v36.tier then
			continue
		end
		v_u_18[v30] = v37
	end
end
local v_u_39 = {}
for v40, v41 in v_u_2.tiers do
	v_u_39[v40] = v41.luckPower or v40 - 1
end
local function v_u_50(p42, p43, p44, p45) -- name: liftsOf
	-- upvalues: (copy) v_u_2, (copy) v_u_19, (copy) v_u_39
	for v46, v47 in v_u_2.tiers do
		local v48
		if p43 then
			v48 = p43[v47.tier]
		else
			v48 = nil
		end
		local v49
		if p45 and v_u_19[v47.tier] then
			v49 = p42 * p45
		else
			v49 = p42
		end
		if v48 then
			v49 = math.min(v49, v48)
		end
		p44[v46] = v49 ^ v_u_39[v46]
	end
	return p44
end
local function v_u_60(p51, p52, p53, p54) -- name: slotChances
	-- upvalues: (copy) v_u_5, (copy) v_u_18
	local v55 = 0
	for v56 = 1, v_u_5 do
		local v57 = v_u_18[v56]
		local v58 = p53 > v57 and 0 or p51[v56] * p52[v57]
		p54[v56] = v58
		v55 = v55 + v58
	end
	if v55 > 0 then
		for v59 = 1, v_u_5 do
			p54[v59] = p54[v59] / v55
		end
	end
	return p54
end
local v_u_61 = table.create(v_u_5, 0)
local v_u_62 = table.create(v_u_5, 0)
local v63 = #v_u_2.tiers
local v_u_64 = table.create(v63, 1)
local function v_u_79(p65, p66, p67, p68, p69) -- name: addChest
	-- upvalues: (copy) v_u_50, (copy) v_u_64, (copy) v_u_60, (copy) v_u_1, (copy) v_u_61, (copy) v_u_62, (copy) v_u_5
	local v70 = (p66.slots[1] + p66.slots[2]) / 2
	local v71 = p66.minTier
	local v72 = v71 and v70 > 0 and 1 or 0
	local v73 = p66.floorTier
	local v74 = v_u_50(p67, p66.luckCap, v_u_64)
	local v75 = v_u_60(p65, v74, not v73 and 1 or v_u_1.tierIndex(v73), v_u_61)
	local v76
	if v71 and v72 > 0 then
		v76 = v_u_60(p65, v74, v_u_1.tierIndex(v71), v_u_62)
	else
		v76 = nil
	end
	for v77 = 1, v_u_5 do
		local v78 = (v70 - v72) * v75[v77]
		if v76 then
			v78 = v78 + v72 * v76[v77]
		end
		p69[v77] = p69[v77] + p68 * v78
	end
end
local v80 = 0
local function v88(p81) -- name: mixFrequency
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_79
	local v82 = v_u_5
	local v83 = table.create(v82, 0)
	local v84 = 0
	for _, v85 in v_u_2.mix do
		local v86 = v_u_2.kinds[v85.kind]
		if not v86 then
			continue
		end
		v_u_79(p81, v86, v85.luck or v86.luck, v85.count, v83)
		v84 = v84 + v85.count * ((v86.slots[1] + v86.slots[2]) / 2)
	end
	if v84 > 0 then
		for v87 = 1, v_u_5 do
			v83[v87] = v83[v87] / v84
		end
	end
	return v83
end
for v89 = 1, v_u_5 do
	v80 = v80 + 1 / v4[v89].target
	v_u_20[v89] = 1000000 / v4[v89].target
end
for _ = 1, v_u_2.solver.rounds do
	local v90 = v88(v_u_20)
	for v91 = 1, v_u_5 do
		if v90[v91] <= 0 then
			continue
		end
		v_u_20[v91] = v_u_20[v91] * (1 / v4[v91].target / v80 / v90[v91])
	end
end
local v_u_92 = v88(v_u_20)
local v_u_93 = 0
for v94 = 1, v_u_5 do
	v_u_93 = v_u_93 + v_u_20[v94]
	v_u_21[v94] = v_u_92[v94] <= 0 and (1 / 0) or 1 / v_u_92[v94]
end
for v95 = v_u_5 + 1, #v_u_6 do
	v_u_21[v95] = v_u_6[v95].target
	v_u_20[v95] = v_u_93 / v_u_6[v95].target
end
function v_u_12.expected(p96, p97) -- name: expected
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_79, (copy) v_u_20
	local v98 = v_u_5
	local v99 = table.create(v98, 0)
	local v100 = v_u_2.kinds[p96]
	if not v100 or (v100.slots[1] + v100.slots[2]) / 2 <= 0 then
		return v99
	end
	v_u_79(v_u_20, v100, p97 or v100.luck, 1 / ((v100.slots[1] + v100.slots[2]) / 2), v99)
	return v99
end
function v_u_12.mixExpected() -- name: mixExpected
	-- upvalues: (copy) v_u_92
	return table.clone(v_u_92)
end
function v_u_12.totalWeight() -- name: totalWeight
	-- upvalues: (ref) v_u_93
	return v_u_93
end
function v_u_12.weight(p101) -- name: weight
	-- upvalues: (copy) v_u_20
	return v_u_20[p101] or 0
end
function v_u_12.oneIn(p102) -- name: oneIn
	-- upvalues: (copy) v_u_21
	return v_u_21[p102] or 1
end
function v_u_12.entry(p103) -- name: entry
	-- upvalues: (copy) v_u_6
	return v_u_6[p103]
end
function v_u_12.roleOf(p104) -- name: roleOf
	-- upvalues: (copy) v_u_8, (copy) v_u_9
	return v_u_8[p104], v_u_9[p104]
end
function v_u_12.tierOf(p105) -- name: tierOf
	-- upvalues: (copy) v_u_2
	local v106 = v_u_2.tiers
	local v107 = 1
	for v108, v109 in v_u_2.tiers do
		if v109.from > p105 then
			continue
		end
		v107 = v108
	end
	return v106[v107].tier
end
function v_u_12.tierRow(p110) -- name: tierRow
	-- upvalues: (copy) v_u_2
	for _, v111 in v_u_2.tiers do
		if v111.tier ~= p110 then
			continue
		end
		return v111
	end
	return v_u_2.tiers[1]
end
function v_u_12.formatOdds(p112) -- name: formatOdds
	local v113 = math.max(p112, 1)
	if v113 < 9.95 then
		local v114 = string.format
		local v115 = v113 * 10 + 0.5
		local v116 = v114("%.1f", math.floor(v115) / 10)
		return string.gsub(v116, "%.0$", "")
	end
	if v113 < 999.5 then
		local v117 = v113 + 0.5
		local v118 = math.floor(v117)
		return tostring(v118)
	end
	if v113 < 99950 then
		local v119 = v113 / 1000
		local v120 = string.format
		local v121 = v119 * 10 + 0.5
		local v122 = v120("%.1f", math.floor(v121) / 10)
		return string.gsub(v122, "%.0$", "") .. "K"
	end
	if v113 < 999500 then
		local v123 = v113 / 1000 + 0.5
		local v124 = math.floor(v123)
		return tostring(v124) .. "K"
	end
	local v125 = v113 / 1000000
	local v126 = string.format
	local v127 = v125 * 10 + 0.5
	local v128 = v126("%.1f", math.floor(v127) / 10)
	return string.gsub(v128, "%.0$", "") .. "M"
end
function v_u_12.formatOneIn(p129) -- name: formatOneIn
	-- upvalues: (copy) v_u_12
	return "1 IN " .. v_u_12.formatOdds(p129)
end
function v_u_12.formatClimb(p130) -- name: formatClimb
	-- upvalues: (copy) v_u_12
	if p130 < 9.95 then
		return v_u_12.formatCount(p130)
	else
		return v_u_12.formatOdds(p130)
	end
end
function v_u_12.formatCount(p131) -- name: formatCount
	local v132 = math.floor(p131)
	local v133 = math.max(0, v132)
	local v134 = tostring(v133)
	local v135 = ""
	local v136 = 0
	for v137 = #v134, 1, -1 do
		v135 = string.sub(v134, v137, v137) .. v135
		v136 = v136 + 1
		if v136 % 3 ~= 0 or v137 <= 1 then
			continue
		end
		v135 = "," .. v135
	end
	return v135
end
function v_u_12.entryOf(p138, p139) -- name: entryOf
	-- upvalues: (copy) v_u_6, (copy) v_u_21
	local v140 = nil
	for v141, v142 in v_u_6 do
		if v142.item ~= p138 then
			continue
		end
		if p139 ~= nil and v142.count == p139 then
			return v141
		end
		if v140 ~= nil and v_u_21[v141] >= v_u_21[v140] then
			continue
		end
		v140 = v141
	end
	return v140
end
function v_u_12.cardFor(p143, p144) -- name: cardFor
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_21, (copy) v_u_2, (copy) v_u_18, (copy) v_u_1
	local v145 = v_u_12.entryOf(p143, p144)
	if v145 then
		local v146 = v_u_6[v145]
		return {
			["item"] = nil,
			["count"] = nil,
			["oneIn"] = nil,
			["tier"] = nil,
			["bonus"] = nil,
			["item"] = v146.item,
			["count"] = v146.count,
			["oneIn"] = v_u_21[v145],
			["tier"] = v_u_2.tiers[v_u_18[v145]].tier,
			["count"] = p144
		}
	end
	local v147 = v_u_1.def(p143)
	local v148 = not v147 and "COMMON" or v147.tier
	return {
		["item"] = p143,
		["count"] = p144,
		["oneIn"] = v_u_12.tierRow(v148).from,
		["tier"] = v148
	}
end
function v_u_12.weights(p149, p150, p151, p152) -- name: weights
	-- upvalues: (copy) v_u_1, (copy) v_u_29, (copy) v_u_5, (copy) v_u_2, (copy) v_u_50, (copy) v_u_18, (copy) v_u_20
	local v153 = not p150 and 1 or v_u_1.tierIndex(p150)
	local v154
	if p151 then
		v154 = v_u_29(p151.role, p151.level)
	else
		v154 = nil
	end
	local v155
	if v154 then
		v155 = v154[#v154]
	else
		v155 = v_u_5
	end
	local v156 = table.create(v155, 0)
	local v157
	if p152 then
		v157 = v_u_2.kinds[p152]
	else
		v157 = nil
	end
	local v158
	if p151 then
		v158 = p151.luckMult
		if type(v158) ~= "number" or (v158 <= 1 or v158 >= (1 / 0)) then
			v158 = nil
		end
	else
		v158 = nil
	end
	local v159 = v_u_50
	local v160
	if v157 then
		v160 = v157.luckCap
	else
		v160 = nil
	end
	local v161 = #v_u_2.tiers
	local v162 = v159(p149, v160, table.create(v161, 1), v158)
	for v163 = 1, v_u_5 do
		local v164 = v_u_18[v163]
		v156[v163] = v153 > v164 and 0 or v_u_20[v163] * v162[v164]
	end
	if v154 then
		for _, v165 in v154 do
			local v166 = v_u_18[v165]
			v156[v165] = v153 > v166 and 0 or v_u_20[v165] * v162[v166]
		end
	end
	return v156
end
local v_u_167 = {}
local v_u_168 = 0
local function v_u_183(p169, p170, p171, p172) -- name: weightsFor
	-- upvalues: (copy) v_u_29, (copy) v_u_2, (copy) v_u_167, (ref) v_u_168, (copy) v_u_12
	local v173 = v_u_29
	local v174
	if p171 then
		v174 = p171.role
	else
		v174 = nil
	end
	local v175
	if p171 then
		v175 = p171.level
	else
		v175 = nil
	end
	local _, v176 = v173(v174, v175)
	local v177
	if p171 then
		v177 = p171.luckMult
		if type(v177) ~= "number" or (v177 <= 1 or v177 >= (1 / 0)) then
			v177 = nil
		end
	else
		v177 = nil
	end
	local v178 = v_u_2.kinds[p172]
	if not (v178 and v178.luckCap) then
		p172 = nil
	end
	local v179 = ("%*|%*|%*|%*|%*"):format(p169, p170 or "", v176, v177 or "", p172 or "")
	local v180 = v_u_167[v179]
	if v180 then
		return v180
	end
	if v_u_168 >= 64 then
		local v181 = v_u_167
		table.clear(v181)
		v_u_168 = 0
	end
	local v182 = v_u_12.weights(p169, p170, p171, p172)
	v_u_167[v179] = v182
	v_u_168 = v_u_168 + 1
	return v182
end
local function v_u_193(p184) -- name: order
	local v185 = {}
	for v186, v187 in p184 do
		table.insert(v185, {
			["card"] = v187,
			["at"] = v186
		})
	end
	table.sort(v185, function(p188, p189)
		if p188.card.oneIn == p189.card.oneIn then
			return p188.at < p189.at
		else
			return p188.card.oneIn < p189.card.oneIn
		end
	end)
	local v190 = {}
	for _, v191 in v185 do
		local v192 = v191.card
		table.insert(v190, v192)
	end
	return v190
end
v_u_12.order = v_u_193
local function v_u_211(p194, p195, p196, p197) -- name: rollSlot
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_2, (copy) v_u_21, (copy) v_u_18, (copy) v_u_12
	local v198 = p194:weighted(p195)
	local v199 = v_u_6[v198]
	local v200
	if v199 then
		v200 = v_u_1.def(v199.item)
	else
		v200 = nil
	end
	local v201
	if v200 and v200.weapon then
		v201 = v200.weapon.class
	else
		v201 = nil
	end
	local v202 = 0
	while v201 ~= nil and (p196[v201] and v202 < v_u_2.duplicateClassRerolls) do
		v198 = p194:weighted(p195)
		local v203 = v_u_6[v198]
		local v204
		if v203 then
			v204 = v_u_1.def(v203.item)
		else
			v204 = nil
		end
		if v204 and v204.weapon then
			v201 = v204.weapon.class
		else
			v201 = nil
		end
		v202 = v202 + 1
	end
	local v205 = v_u_6[v198]
	local v206 = {
		["item"] = nil,
		["count"] = nil,
		["oneIn"] = nil,
		["tier"] = nil,
		["bonus"] = nil,
		["item"] = v205.item,
		["count"] = v205.count,
		["oneIn"] = v_u_21[v198],
		["tier"] = v_u_2.tiers[v_u_18[v198]].tier
	}
	table.insert(p197, v206)
	if v201 ~= nil then
		p196[v201] = true
		local v207 = v_u_1.bonusAmmo[v201]
		local v208
		if v207 then
			local v209 = v_u_12.entryOf(v207.item, v207.count)
			if v209 then
				local v210 = v_u_6[v209]
				v208 = {
					["item"] = nil,
					["count"] = nil,
					["oneIn"] = nil,
					["tier"] = nil,
					["bonus"] = true,
					["item"] = v210.item,
					["count"] = v210.count,
					["oneIn"] = v_u_21[v209],
					["tier"] = v_u_2.tiers[v_u_18[v209]].tier,
					["count"] = v207.count
				}
			else
				v208 = nil
			end
		else
			v208 = nil
		end
		if v208 then
			table.insert(p197, v208)
		end
	end
end
function v_u_12.roll(p212, p213, p214) -- name: roll
	-- upvalues: (copy) v_u_2, (copy) v_u_183, (copy) v_u_211, (copy) v_u_193
	local v215 = v_u_2.kinds[p213]
	if not v215 then
		return {}
	end
	local v216 = p214 or {}
	local v217 = v216.luck or v215.luck
	local v218 = v216.minTier or v215.minTier
	local v219 = v216.slots or p212:int(v215.slots[1], v215.slots[2])
	if v219 <= 0 then
		return {}
	end
	local v220 = (v216.role ~= nil or v216.luckMult ~= nil) and {
		["role"] = v216.role,
		["level"] = v216.level,
		["luckMult"] = v216.luckMult
	} or nil
	local v221 = v_u_183(v217, v215.floorTier, v220, p213)
	local v222
	if v218 then
		v222 = v_u_183(v217, v218, v220, p213)
	else
		v222 = nil
	end
	local v223 = not v222 and 0 or p212:int(1, v219)
	local v224 = {}
	local v225 = {}
	for v226 = 1, v219 do
		v_u_211(p212, v226 == v223 and v222 and v222 or v221, v224, v225)
	end
	local v227 = v216.extraCard
	if type(v227) == "number" and v227 > 0 then
		local v228 = v216.extraRng or p212
		if v228:next() < v227 then
			v_u_211(v228, v221, v224, v225)
		end
	end
	local v229 = v216.role
	local v230 = v216.level
	local v231
	if v229 then
		v231 = v_u_2.roleCounts[v229]
	else
		v231 = nil
	end
	local v232
	if v231 == nil then
		v232 = nil
	else
		local v233
		if type(v230) == "number" and v230 == v230 then
			local v234 = math.floor(v230)
			v233 = math.max(1, v234)
		else
			v233 = 1
		end
		if v233 < v231.minLevel then
			v232 = nil
		else
			v232 = v231.counts
		end
	end
	if v232 then
		for _, v235 in v225 do
			local v236 = v232[v235.item]
			if not v236 then
				continue
			end
			local v237 = v235.count * v236
			local v238 = math.floor(v237)
			v235.count = math.max(1, v238)
		end
	end
	return v_u_193(v225)
end
function v_u_12.rollOne(p239, p240, p241) -- name: rollOne
	-- upvalues: (copy) v_u_2, (copy) v_u_167, (ref) v_u_168, (copy) v_u_12, (copy) v_u_6, (copy) v_u_21, (copy) v_u_18
	local v242 = v_u_2.kinds[p240]
	if not v242 then
		return nil
	end
	local v243 = p241 or v242.luck
	local v244 = ""
	local v245 = v_u_2.kinds[p240]
	if not (v245 and v245.luckCap) then
		p240 = nil
	end
	local v246 = ("%*||%*||%*"):format(v243, v244, p240 or "")
	local v247 = v_u_167[v246]
	if not v247 then
		if v_u_168 >= 64 then
			local v248 = v_u_167
			table.clear(v248)
			v_u_168 = 0
		end
		v247 = v_u_12.weights(v243, nil, nil, p240)
		v_u_167[v246] = v247
		v_u_168 = v_u_168 + 1
	end
	local v249, v250 = p239:weighted(v247)
	local v251 = v_u_6[v249]
	return {
		["item"] = v251.item,
		["count"] = v251.count,
		["oneIn"] = v_u_21[v249],
		["tier"] = v_u_2.tiers[v_u_18[v249]].tier,
		["bonus"] = v250
	}
end
local function v_u_259(p252) -- name: weaponDamage
	-- upvalues: (copy) v_u_3
	local v253 = v_u_3.rows[p252]
	if not v253 then
		return nil
	end
	if v253.bow then
		local v254 = (v253.bow.baseDamage + v253.bow.drawDamage) * 10 + 0.5
		local v255 = math.floor(v254) / 10
		return tostring(v255)
	end
	if v253.blowgun then
		local v256 = v253.blowgun.damage
		return tostring(v256)
	end
	if v253.melee and v253.thrown then
		return ("%* / %*"):format(v253.melee.damage, v253.thrown.damage)
	end
	if v253.melee then
		local v257 = v253.melee.damage
		return tostring(v257)
	end
	if not v253.throw then
		return nil
	end
	local v258 = v253.throw.damage
	return tostring(v258)
end
function v_u_12.stat(p260, _) -- name: stat
	-- upvalues: (copy) v_u_1, (copy) v_u_259, (copy) v_u_3
	local v261 = v_u_1.def(p260)
	if not v261 then
		return {
			["text"] = ""
		}
	end
	if v261.weapon then
		local v262 = v_u_259(v261.id)
		return {
			["text"] = not v262 and "" or "DMG " .. v262
		}
	end
	if v261.armour then
		local v263 = {}
		local v264 = v261.armour.reduce * 100 + 0.5
		v263.text = ("ARMOUR %*%%"):format((math.floor(v264)))
		return v263
	end
	if v261.food then
		local v265 = v261.food
		return v265.stat and {
			["text"] = v265.stat
		} or {
			["text"] = ("HEALS %*"):format(v265.heal + (not v265.regen and 0 or v265.regen.perS * v265.regen.seconds))
		}
	end
	if not v261.ammo then
		return v261.tool and {
			["text"] = v261.tool.stat
		} or {
			["text"] = ""
		}
	end
	local v266 = {}
	local v267 = v261.ammo.kind
	local v268 = v261.ammo.class
	local v269 = v_u_3.ammo[v267]
	local v270
	if v269 and v269.poison then
		v270 = "POISON"
	elseif v269 and v269.burn then
		v270 = "BURNS"
	elseif v269 and (v269.damageMult and v269.damageMult > 1) then
		local v271 = (v269.damageMult - 1) * 100 + 0.5
		v270 = ("+%*%% DMG"):format((math.floor(v271)))
	else
		v270 = v268 == "bow" and "FOR BOWS" or "FOR BLOWGUN"
	end
	v266.text = v270
	return v266
end
return v_u_12