require("../Types/Cards")
local v_u_1 = require("../Config/Cards")
local v2 = require("../Config/Economy")
local v_u_3 = require("./Hash")
local v4 = require("../Config/Roles")
require("./Rng")
local v_u_5 = {
	["VERSION"] = 3,
	["OWNED"] = v_u_1.owned,
	["MAX_LEVEL"] = v2.level.max
}
local v_u_6 = {
	"worn",
	"iron",
	"gilded",
	"construct"
}
v_u_5.TIERS = table.freeze(v_u_6)
v_u_5.RARITIES = table.freeze({
	"COMMON",
	"RARE",
	"EPIC",
	"LEGENDARY",
	"LIMITED"
})
local v_u_7 = v4.startLevel
local v_u_8 = v_u_5.MAX_LEVEL
local v_u_9 = v4.ids
local v_u_10 = {}
local v_u_11 = {
	["COMMON"] = 1,
	["RARE"] = 2,
	["EPIC"] = 3,
	["LEGENDARY"] = 4,
	["LIMITED"] = 5
}
for v12, v13 in v_u_9 do
	v_u_10[v13] = v12
end
local v_u_14 = v_u_1.rarity
local v_u_15 = v_u_1.chests
local v_u_16 = {
	["chance"] = 0,
	["count"] = 0
}
for _, v17 in v_u_9 do
	local v18 = v_u_14[v17] ~= nil
	local v19 = ("Logic/Cards: %* has no rarity in Config/Cards.rarity"):format(v17)
	assert(v18, v19)
end
local v_u_20 = {}
local v21 = {}
local v_u_22 = {}
local v_u_23 = {}
for _, v24 in v_u_9 do
	if v_u_14[v24] == "LEGENDARY" then
		table.insert(v_u_23, v24)
	elseif v_u_14[v24] == "EPIC" then
		table.insert(v_u_22, v24)
	elseif v_u_14[v24] == "LIMITED" then
		table.insert(v21, v24)
	else
		table.insert(v_u_20, v24)
	end
end
v_u_5.LIMITED = table.freeze(table.clone(v21))
local function v_u_28(p25) -- name: ofRarity
	-- upvalues: (copy) v_u_22, (copy) v_u_23, (copy) v_u_20, (copy) v_u_14
	if p25 == "EPIC" then
		return v_u_22
	end
	if p25 == "LEGENDARY" then
		return v_u_23
	end
	local v26 = {}
	for _, v27 in v_u_20 do
		if v_u_14[v27] ~= p25 then
			continue
		end
		table.insert(v26, v27)
	end
	return v26
end
function v_u_5.unit(p29, p30) -- name: unit
	-- upvalues: (copy) v_u_3
	local v31 = v_u_3.root(p29, 1)
	local v32 = v_u_3.fork
	local v33 = "ab"
	local v34
	if type(p30) == "number" and (p30 == p30 and p30 ~= (1 / 0)) then
		v34 = p30 ~= (-1 / 0)
	else
		v34 = false
	end
	return v32(v31, v33, not v34 and 0 or math.floor(p30)) / 9007199254740992
end
function v_u_5.assign(p35, p36) -- name: assign
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v37 = p36 or v_u_1.ab
	if v37.enabled then
		local v38
		if type(p35) == "number" and (p35 == p35 and p35 ~= (1 / 0)) then
			v38 = p35 ~= (-1 / 0)
		else
			v38 = false
		end
		if v38 and p35 > 0 then
			return v_u_5.unit(v37.salt, p35) < v37.share and "cards" or "coins"
		end
	end
	return "coins"
end
function v_u_5.assignNew(p39, p40, p41) -- name: assignNew
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v42 = p41 or v_u_1.ab
	if v42.enabled then
		local v43
		if type(p39) == "number" and (p39 == p39 and p39 ~= (1 / 0)) then
			v43 = p39 ~= (-1 / 0)
		else
			v43 = false
		end
		if v43 and (p39 > 0 and p40 ~= true) then
			return v42.mode ~= "policy" and v_u_5.assign(p39, v42) == "coins" and "coins" or (p40 ~= nil and "cards" or nil)
		end
	end
	return "coins"
end
function v_u_5.pristine(p44) -- name: pristine
	if type(p44) ~= "table" then
		return false
	end
	if p44.games ~= 0 or (p44.coins ~= 0 or (p44.earned ~= 0 or p44.lastAt ~= 0)) then
		return false
	end
	if p44.starter ~= false then
		return false
	end
	local v45 = p44.roles
	local v46
	if type(v45) == "table" then
		v46 = next(v45) == nil
	else
		v46 = false
	end
	return v46
end
function v_u_5.rarity(p47) -- name: rarity
	-- upvalues: (copy) v_u_14
	if type(p47) == "string" then
		return v_u_14[p47]
	else
		return nil
	end
end
function v_u_5.unlockOf(p48) -- name: unlockOf
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	local v49 = v_u_5.rarity(p48)
	return v49 == nil and 0 or (v_u_1.unlock[v49] or 0)
end
function v_u_5.cost(p50, p51) -- name: cost
	-- upvalues: (copy) v_u_5, (copy) v_u_8, (copy) v_u_1
	local v52 = v_u_5.rarity(p50)
	if v52 ~= nil then
		local v53
		if type(p51) == "number" and (p51 == p51 and p51 ~= (1 / 0)) then
			v53 = p51 ~= (-1 / 0)
		else
			v53 = false
		end
		if v53 and p51 == math.floor(p51) then
			if p51 < 2 or v_u_8 < p51 then
				return 0
			end
			local v54 = v_u_1.levels[v52]
			return v54 and (v54[p51 - 1] or 0) or 0
		end
	end
	return 0
end
function v_u_5.toLevel(p55, p56) -- name: toLevel
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	if v_u_5.rarity(p55) ~= nil then
		local v57
		if type(p56) == "number" and (p56 == p56 and p56 ~= (1 / 0)) then
			v57 = p56 ~= (-1 / 0)
		else
			v57 = false
		end
		if v57 then
			local v58 = math.floor(p56)
			local v59 = v_u_8
			local v60 = math.min(v58, v59)
			if v60 < 1 then
				return 0
			end
			local v61 = v_u_5.unlockOf(p55)
			for v62 = 2, v60 do
				v61 = v61 + v_u_5.cost(p55, v62)
			end
			return v61
		end
	end
	return 0
end
function v_u_5.need(p63, p64) -- name: need
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v65
	if type(p64) == "number" and (p64 == p64 and p64 ~= (1 / 0)) then
		v65 = p64 ~= (-1 / 0)
	else
		v65 = false
	end
	local v66 = not v65 and 0 or math.floor(p64)
	if v66 <= 0 then
		return v_u_5.unlockOf(p63)
	else
		return v_u_8 <= v66 and 0 or v_u_5.cost(p63, v66 + 1)
	end
end
function v_u_5.rank(p67) -- name: rank
	-- upvalues: (copy) v_u_15
	local v68
	if type(p67) == "string" then
		v68 = v_u_15[p67]
	else
		v68 = nil
	end
	return not v68 and 0 or v68.order
end
function v_u_5.above(p69) -- name: above
	-- upvalues: (copy) v_u_6
	local v70 = table.find(v_u_6, p69)
	if v70 == nil or #v_u_6 <= v70 then
		return nil
	else
		return v_u_6[v70 + 1]
	end
end
local function v_u_82(p71, p72) -- name: placePoints
	-- upvalues: (copy) v_u_1
	if p71 ~= nil then
		local v73
		if type(p71) == "number" and (p71 == p71 and p71 ~= (1 / 0)) then
			v73 = p71 ~= (-1 / 0)
		else
			v73 = false
		end
		if v73 and p71 >= 1 then
			local v74 = 1
			local v75
			if type(p72) == "number" and (p72 == p72 and p72 ~= (1 / 0)) then
				v75 = p72 ~= (-1 / 0)
			else
				v75 = false
			end
			local v76
			if v75 then
				local v77 = math.floor(p72)
				v76 = math.max(1, v77)
			else
				v76 = 1
			end
			local v78 = math.max(v74, v76)
			local v79 = 0
			for _, v80 in v_u_1.rise.places do
				local v81 = v78 * v80.top
				if p71 > math.ceil(v81) then
					continue
				end
				v79 = v79 + v80.points
			end
			return v79
		end
	end
	return 0
end
function v_u_5.points(p83, p84, p85, p86) -- name: points
	-- upvalues: (copy) v_u_1, (copy) v_u_82
	local v87
	if type(p83) == "number" and (p83 == p83 and p83 ~= (1 / 0)) then
		v87 = p83 ~= (-1 / 0)
	else
		v87 = false
	end
	local v88
	if v87 then
		local v89 = math.floor(p83)
		v88 = math.max(0, v89)
	else
		v88 = 0
	end
	local v90 = v88 * v_u_1.rise.kill + v_u_82(p84, p85)
	if p86 then
		v90 = v90 + v_u_1.rise.win
	end
	return v90
end
function v_u_5.tierFor(p91) -- name: tierFor
	-- upvalues: (copy) v_u_6, (copy) v_u_15
	local v92 = "worn"
	for _, v93 in v_u_6 do
		if v_u_15[v93].points > p91 then
			continue
		end
		v92 = v93
	end
	return v92
end
function v_u_5.tierOf(p94, p95, p96, p97, p98) -- name: tierOf
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	if p98 then
		return v_u_1.rise.forfeit
	else
		return v_u_5.tierFor(v_u_5.points(p94, p95, p96, p97))
	end
end
local function v_u_125(p99, p100, p101, p102) -- name: hint
	-- upvalues: (copy) v_u_5, (copy) v_u_15, (copy) v_u_1
	local v103 = v_u_5.points(p99, p100, p101, p102)
	local v104 = v_u_5.tierFor(v103)
	local v105 = v_u_5.above(v104)
	if v105 == nil then
		return nil
	end
	local v106 = v_u_15[v105].points
	local v107 = v_u_1.rise.kill
	local v108 = math.max(1, v107)
	local v109 = (v106 - v103) / v108
	local v110 = math.ceil(v109)
	local v111 = math.max(0, v110)
	local v112 = v111 == 1 and "1 KILL" or ("%* KILLS"):format(v111)
	local v113 = 1
	local v114
	if type(p101) == "number" and (p101 == p101 and p101 ~= (1 / 0)) then
		v114 = p101 ~= (-1 / 0)
	else
		v114 = false
	end
	local v115
	if v114 then
		local v116 = math.floor(p101)
		v115 = math.max(1, v116)
	else
		v115 = 1
	end
	local v117 = math.max(v113, v115)
	local v118 = v_u_1.rise.places
	local v119 = p100 or v117
	local v120 = 0
	for v121 = 1, #v118 do
		local v122 = v118[v121]
		local v123 = v117 * v122.top
		local v124 = math.ceil(v123)
		if v124 >= v119 then
			continue
		end
		v120 = v120 + v122.points
		if v106 > v103 + v120 then
			continue
		end
		return ("%* \194\183 TOP %*"):format(v112, v124)
	end
	return v112
end
function v_u_5.progress(p126, p127, p128, p129, p130, p131) -- name: progress
	-- upvalues: (copy) v_u_5, (copy) v_u_125
	local v132 = v_u_5.tierOf(p126, p127, p128, p129, p130)
	local v133
	if p130 then
		v133 = nil
	else
		v133 = v_u_5.above(v132)
	end
	local v134 = {
		["tier"] = v132,
		["reason"] = p131
	}
	local v135
	if type(p126) == "number" and (p126 == p126 and p126 ~= (1 / 0)) then
		v135 = p126 ~= (-1 / 0)
	else
		v135 = false
	end
	local v136
	if v135 then
		local v137 = math.floor(p126)
		v136 = math.max(0, v137)
	else
		v136 = 0
	end
	v134.kills = v136
	v134.place = p127
	v134.next = v133
	local v138
	if p130 or p131 == "final" then
		v138 = nil
	else
		v138 = v_u_125(p126, p127, p128, p129)
	end
	v134.toNext = v138
	return v134
end
function v_u_5.seed(p139, p140, p141) -- name: seed
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	local v142
	if type(p139) == "number" and (p139 == p139 and p139 ~= (1 / 0)) then
		v142 = p139 ~= (-1 / 0)
	else
		v142 = false
	end
	local v143 = not v142 and 0 or math.floor(p139)
	return v_u_3.fork(v_u_3.root(("cards:%*:%*"):format(v143, p141), v_u_5.VERSION), p140)
end
function v_u_5.sorted(p144) -- name: sorted
	-- upvalues: (copy) v_u_9, (copy) v_u_11, (copy) v_u_14, (copy) v_u_10
	local v145 = {}
	for _, v146 in v_u_9 do
		local v147 = p144[v146]
		if not v147 or v147 <= 0 then
			continue
		end
		table.insert(v145, {
			["role"] = v146,
			["count"] = v147
		})
	end
	table.sort(v145, function(p148, p149)
		-- upvalues: (ref) v_u_11, (ref) v_u_14, (ref) v_u_10
		local v150 = v_u_11[v_u_14[p148.role]]
		local v151 = v_u_11[v_u_14[p149.role]]
		if v150 == v151 then
			if p148.count == p149.count then
				return v_u_10[p148.role] < v_u_10[p149.role]
			else
				return p148.count < p149.count
			end
		else
			return v150 < v151
		end
	end)
	return v145
end
function v_u_5.legendaryIn(p152) -- name: legendaryIn
	-- upvalues: (copy) v_u_14
	local v153 = 0
	for _, v154 in p152 do
		if v_u_14[v154.role] ~= "LEGENDARY" then
			continue
		end
		v153 = v153 + v154.count
	end
	return v153
end
local function v_u_171(p155, p156, p157, p158, p159) -- name: draw
	if p156 <= 0 or #p157 == 0 then
		return
	else
		local v160 = 0
		local v161 = {}
		for v162, v163 in p157 do
			v160 = v160 + math.max(0, p158(v163))
			v161[v162] = v160
		end
		if v160 > 0 then
			local v164 = #p157
			local v165 = table.create(v164, 0)
			for _ = 1, p156 do
				local v166 = p155:next() * v160
				local v167 = v164
				for v168 = 1, v164 do
					if v166 >= v161[v168] then
						continue
					end
					v164 = v168
				end
				v165[v164] = v165[v164] + 1
				v164 = v167
			end
			for v169, v170 in p157 do
				if v165[v169] <= 0 then
					continue
				end
				p159[v170] = (p159[v170] or 0) + v165[v169]
			end
		end
	end
end
function v_u_5.weightOf(p172, p173, p174) -- name: weightOf
	-- upvalues: (copy) v_u_8, (copy) v_u_5
	local v175 = p172[p173]
	if v175 == nil and true or v175 < v_u_8 then
		local v176
		if type(p174) == "number" and (p174 == p174 and p174 ~= (1 / 0)) then
			v176 = p174 ~= (-1 / 0)
		else
			v176 = false
		end
		if v176 and p174 > 0 then
			if p172[p173] == nil then
				return p174
			else
				return p174 * v_u_5.OWNED
			end
		end
	end
	return 0
end
local function v_u_190(p177, p178, p179, p180) -- name: pickOne
	-- upvalues: (copy) v_u_5
	local v181 = {}
	local v182 = 0
	for v183, v184 in p177 do
		local v185 = v_u_5.weightOf(p178, v184, not p180 and 1 or p180(v184))
		v181[v183] = v185
		v182 = v182 + v185
	end
	if v182 <= 0 then
		return nil
	end
	local v186 = p179 * v182
	local v187 = nil
	for v188, v189 in p177 do
		if v181[v188] <= 0 then
			continue
		end
		v186 = v186 - v181[v188]
		if v186 < 0 then
			return v189
		end
		v187 = v189
	end
	return v187
end
function v_u_5.pickOdds(p191, p192, p193) -- name: pickOdds
	-- upvalues: (copy) v_u_5
	local v194 = 0
	local v195 = {}
	for _, v196 in p191 do
		v194 = v194 + v_u_5.weightOf(p192, v196, not p193 and 1 or p193(v196))
	end
	for _, v197 in p191 do
		local v198 = v_u_5.weightOf(p192, v197, not p193 and 1 or p193(v197))
		v195[v197] = v194 <= 0 and 0 or v198 / v194
	end
	return v195
end
function v_u_5.share(p199, p200) -- name: share
	-- upvalues: (copy) v_u_15, (copy) v_u_14, (copy) v_u_8
	local v201 = v_u_15[p199] or v_u_15.worn
	local v202 = p200.levels
	local v203 = p200.played
	if v203 and (v_u_14[v203] ~= nil and (v_u_14[v203] ~= "LIMITED" and v202[v203] ~= nil)) then
		local v204 = v202[v203]
		if v204 == nil and true or v204 < v_u_8 then
			local v205 = v201.played[v_u_14[v203]]
			local v206
			if type(v205) == "number" and (v205 == v205 and v205 ~= (1 / 0)) then
				v206 = v205 ~= (-1 / 0)
			else
				v206 = false
			end
			local v207
			if v206 then
				local v208 = math.floor(v205)
				v207 = math.max(0, v208)
			else
				v207 = 0
			end
			if v207 > 0 then
				return v203, v207
			end
		end
	end
	return nil, 0
end
function v_u_5.theirs(p209, p210, p211) -- name: theirs
	if p209[p211] ~= nil then
		return true
	end
	local v212
	if p210 then
		v212 = p210[p211]
	else
		v212 = nil
	end
	local v213
	if type(v212) == "number" then
		v213 = v212 > 0
	else
		v213 = false
	end
	return v213
end
function v_u_5.owns(p214, p215, p216) -- name: owns
	-- upvalues: (copy) v_u_28, (copy) v_u_5, (copy) v_u_8
	local v217 = {}
	local v218 = {}
	for _, v219 in v_u_28(p214) do
		if v_u_5.theirs(p215, p216, v219) then
			local v220 = p215[v219]
			if v220 ~= nil and v220 >= v_u_8 then
				continue
			end
			table.insert(v217, v219)
		else
			table.insert(v218, v219)
		end
	end
	return v217, v218
end
local function v_u_242(p221, p222, p223, p224, p225, p226) -- name: legendaryFinds
	-- upvalues: (copy) v_u_5
	local v227 = p221:next()
	local v228 = p221:next()
	local v229 = p221:next()
	local v230 = p221:next()
	local v231, v232 = v_u_5.owns("LEGENDARY", p224, p225)
	local v233 = 0
	local v234
	if v227 < p222.chance and p222.count > 0 then
		local v235 = #v231
		if v235 == 0 then
			v234 = nil
		else
			local v236 = v228 * v235
			local v237 = math.floor(v236) + 1
			v234 = v231[math.clamp(v237, 1, v235)]
		end
	else
		v234 = nil
	end
	if v234 then
		p226[v234] = (p226[v234] or 0) + p222.count
		v233 = v233 + p222.count
	end
	local v238
	if v229 < p223.chance and p223.count > 0 then
		local v239 = #v232
		if v239 == 0 then
			v238 = nil
		else
			local v240 = v230 * v239
			local v241 = math.floor(v240) + 1
			v238 = v232[math.clamp(v241, 1, v239)]
		end
	else
		v238 = nil
	end
	if v238 then
		p226[v238] = (p226[v238] or 0) + p223.count
		v233 = v233 + p223.count
	end
	return v233
end
function v_u_5.rollMatch(p243, p244, p245) -- name: rollMatch
	-- upvalues: (copy) v_u_15, (copy) v_u_5, (copy) v_u_22, (copy) v_u_190, (copy) v_u_242, (copy) v_u_16, (copy) v_u_171, (copy) v_u_20, (copy) v_u_1, (copy) v_u_14
	local v246 = v_u_15[p244] or v_u_15.worn
	local v_u_247 = p245.levels
	local v248 = {}
	local v249, v250 = v_u_5.share(p244, p245)
	if v249 then
		v248[v249] = v250
	end
	local v251 = v_u_22
	local v252 = v246.epic.chance
	local v253 = v246.epic.count
	local v254 = p243:next()
	local v255 = p243:next()
	if v252 <= v254 or v253 <= 0 then
		v253 = 0
	else
		local v256 = v_u_190(v251, v_u_247, v255)
		if v256 == nil then
			v253 = 0
		else
			v248[v256] = (v248[v256] or 0) + v253
		end
	end
	local v257 = v_u_242(p243, v246.legendary, v246.newLegendary or v_u_16, v_u_247, p245.held, v248)
	local v258 = v_u_171
	local v259 = v246.cards - v250 - v253 - v257
	local v260 = v_u_20
	local v_u_261 = v_u_1.split.weights
	v258(p243, v259, v260, function(p262)
		-- upvalues: (ref) v_u_5, (copy) v_u_247, (copy) v_u_261, (ref) v_u_14
		return v_u_5.weightOf(v_u_247, p262, v_u_261[v_u_14[p262]] or 0)
	end, v248)
	return v_u_5.sorted(v248)
end
function v_u_5.rollLegendary(p263, p264, p265, p266, p267) -- name: rollLegendary
	-- upvalues: (copy) v_u_15, (copy) v_u_242, (copy) v_u_16
	local v268 = v_u_15[p264] or v_u_15.worn
	v_u_242(p263, v268.legendary, v268.newLegendary or v_u_16, p265, p267, p266)
end
function v_u_5.firstPool(p269, p270) -- name: firstPool
	-- upvalues: (copy) v_u_1, (copy) v_u_9, (copy) v_u_14, (copy) v_u_5
	local v271 = v_u_1.firstChest
	local v272 = v271.role
	local v273 = {}
	local v_u_274 = p269 or {}
	for _, v275 in v_u_9 do
		if v275 == v272 or v_u_14[v275] == "LIMITED" then
			continue
		end
		table.insert(v273, v275)
	end
	local v_u_276 = v271.weights
	local function v278(p277) -- name: today
		-- upvalues: (ref) v_u_5, (copy) v_u_274, (copy) v_u_276, (ref) v_u_14
		return v_u_5.weightOf(v_u_274, p277, v_u_276[v_u_14[p277]] or 0)
	end
	if p270 == true then
		local v279 = {}
		local v280 = 0
		for _, v281 in v273 do
			if v_u_14[v281] ~= "COMMON" then
				continue
			end
			table.insert(v279, v281)
			v280 = v280 + v_u_5.weightOf(v_u_274, v281, 1)
		end
		if v280 > 0 then
			return v279, function(p282)
				-- upvalues: (ref) v_u_5, (copy) v_u_274
				return v_u_5.weightOf(v_u_274, p282, 1)
			end
		end
	end
	return v273, v278
end
function v_u_5.rollFirst(p283, p284, p285) -- name: rollFirst
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_7, (copy) v_u_171
	local v286 = v_u_1.firstChest
	local v287 = v286.role
	local v288 = {
		[v287] = v_u_5.toLevel(v287, v_u_7)
	}
	local v289, v290 = v_u_5.firstPool(p284, p285)
	v_u_171(p283, v286.extra, v289, v290, v288)
	return v_u_5.sorted(v288)
end
local v_u_291 = v_u_1.crate.stacks
function v_u_5.stackMean(p292) -- name: stackMean
	local v293 = p292.most
	if v293 == nil or v293 <= p292.count then
		return p292.count
	else
		return (p292.count + v293) / 2
	end
end
function v_u_5.rollCrate(p294, p295) -- name: rollCrate
	-- upvalues: (copy) v_u_291, (copy) v_u_5, (copy) v_u_190, (copy) v_u_28, (copy) v_u_1, (copy) v_u_23, (copy) v_u_7
	local v296 = p295.levels
	local v297 = {}
	local v298 = {}
	for _, v299 in v_u_291 do
		local v300 = p294:next()
		local v301 = p294:next()
		local v302 = v299.most == nil and 0 or p294:next()
		if v300 >= v299.chance or v299.count <= 0 then
			continue
		end
		local v303
		if v299.pool == "owned" or v299.pool == "new" then
			local v304 = v298[v299.rarity]
			if v304 == nil then
				local v305, v306 = v_u_5.owns(v299.rarity, v296, p295.have)
				v304 = {
					["owned"] = v305,
					["new"] = v306
				}
				v298[v299.rarity] = v304
			end
			local v307
			if v299.pool == "owned" then
				v307 = v304.owned
			else
				v307 = v304.new
			end
			local v308 = #v307
			if v308 == 0 then
				v303 = nil
			else
				local v309 = v301 * v308
				local v310 = math.floor(v309) + 1
				v303 = v307[math.clamp(v310, 1, v308)]
			end
		else
			v303 = v_u_190(v_u_28(v299.rarity), v296, v301)
		end
		if not v303 then
			continue
		end
		local v311 = v297[v303] or 0
		local v312 = v299.most
		local v313
		if v312 == nil or v312 <= v299.count then
			v313 = v299.count
		else
			local v314 = v299.count
			local v315 = v302 * (v312 - v299.count + 1)
			local v316 = v314 + math.floor(v315)
			local v317 = v299.count
			v313 = math.clamp(v316, v317, v312)
		end
		v297[v303] = v311 + v313
	end
	local v318 = p295.crates
	local v319
	if type(v318) == "number" and (v318 == v318 and v318 ~= (1 / 0)) then
		v319 = v318 ~= (-1 / 0)
	else
		v319 = false
	end
	local v320
	if v319 then
		local v321 = math.floor(v318)
		v320 = math.max(0, v321)
	else
		v320 = 0
	end
	if v320 + 1 >= v_u_1.pity.crate then
		local v322 = false
		for _, v323 in v_u_23 do
			if v_u_5.toLevel(v323, v296[v323] or 0) + (p295.have[v323] or 0) + (v297[v323] or 0) < v_u_5.toLevel(v323, v_u_7) then
				continue
			end
			v322 = true
		end
		if not v322 and #v_u_23 > 0 then
			local v324 = v_u_23[1]
			for _, v325 in v_u_23 do
				if v_u_5.toLevel(v325, v296[v325] or 0) + (p295.have[v325] or 0) + (v297[v325] or 0) <= v_u_5.toLevel(v324, v296[v324] or 0) + (p295.have[v324] or 0) + (v297[v324] or 0) then
					continue
				end
				v324 = v325
			end
			local v326 = v297[v324] or 0
			local v327 = v_u_5.toLevel(v324, v_u_7) - (v_u_5.toLevel(v324, v296[v324] or 0) + (p295.have[v324] or 0) + (v297[v324] or 0))
			v297[v324] = v326 + math.max(0, v327)
		end
	end
	return v_u_5.sorted(v297)
end
function v_u_5.autoLevel(p328, p329, p330, p331) -- name: autoLevel
	-- upvalues: (copy) v_u_14, (copy) v_u_9, (copy) v_u_8, (copy) v_u_5
	local v332 = {}
	local v333 = {}
	for _, v334 in p330 or {} do
		if v_u_14[v334] == nil or table.find(v332, v334) then
			continue
		end
		table.insert(v332, v334)
	end
	if not p331 then
		for _, v335 in v_u_9 do
			if table.find(v332, v335) then
				continue
			end
			table.insert(v332, v335)
		end
	end
	for _, v336 in v332 do
		while (p329[v336] or 0) < v_u_8 do
			local v337 = p329[v336] or 0
			local v338 = v_u_5.need(v336, v337)
			if v338 <= 0 or (p328[v336] or 0) < v338 then
				break
			end
			p328[v336] = (p328[v336] or 0) - v338
			p329[v336] = v337 + 1
			local v339 = {
				["role"] = v336,
				["from"] = v337,
				["to"] = v337 + 1,
				["cost"] = v338
			}
			table.insert(v333, v339)
		end
	end
	return v333
end
function v_u_5.apply(p340, p341, p342) -- name: apply
	-- upvalues: (copy) v_u_14, (copy) v_u_5
	local v343 = {}
	local v344 = {}
	local v345 = {}
	for _, v346 in p342 do
		local v347 = v346.role
		if v_u_14[v347] == nil then
			continue
		end
		local v348 = v346.count
		local v349
		if type(v348) == "number" and (v348 == v348 and v348 ~= (1 / 0)) then
			v349 = v348 ~= (-1 / 0)
		else
			v349 = false
		end
		if not v349 or v346.count <= 0 then
			continue
		end
		local v350 = p340[v347] or 0
		local v351 = v346.count
		p340[v347] = v350 + math.floor(v351)
		table.insert(v343, v347)
	end
	local v352 = v_u_5.autoLevel(p340, p341, v343, true)
	for _, v353 in v352 do
		if v353.from ~= 0 then
			continue
		end
		local v354 = v353.role
		table.insert(v344, v354)
	end
	for _, v355 in p342 do
		local v356 = v355.role
		if v_u_14[v356] == nil then
			continue
		end
		local v357 = p341[v356] or 0
		v345[v356] = {
			["have"] = p340[v356] or 0,
			["need"] = v_u_5.need(v356, v357),
			["level"] = v357
		}
	end
	return v344, v345, v352
end
function v_u_5.levelUp(p358, p359, p360, p361) -- name: levelUp
	-- upvalues: (copy) v_u_14, (copy) v_u_8, (copy) v_u_5
	if v_u_14[p360] ~= nil then
		local v362
		if type(p361) == "number" and (p361 == p361 and p361 ~= (1 / 0)) then
			v362 = p361 ~= (-1 / 0)
		else
			v362 = false
		end
		if v362 then
			local v363 = p359[p360]
			if v363 == nil then
				return false, "NotOwned"
			end
			if v_u_8 <= v363 then
				return false, "Max"
			end
			if p361 ~= v363 + 1 then
				return false, "BadRequest"
			end
			local v364 = v_u_5.cost(p360, p361)
			if v364 <= 0 then
				return false, "Max"
			end
			if (p358[p360] or 0) < v364 then
				return false, "NotEnough"
			end
			p358[p360] = (p358[p360] or 0) - v364
			p359[p360] = p361
			return true, nil
		end
	end
	return false, "BadRequest"
end
function v_u_5.owned(p365) -- name: owned
	-- upvalues: (copy) v_u_14, (copy) v_u_8
	local v366 = {}
	for v367, v368 in p365 do
		if v_u_14[v367] == nil then
			continue
		end
		local v369 = math.floor(v368)
		local v370 = v_u_8
		v366[v367] = math.clamp(v369, 1, v370)
	end
	return v366
end
function v_u_5.chestOdds(p371) -- name: chestOdds
	-- upvalues: (copy) v_u_15, (copy) v_u_23, (copy) v_u_1
	local v372 = v_u_15[p371] or v_u_15.worn
	local v373 = #v_u_23 <= 0 and 0 or v372.legendary.chance / #v_u_23
	return {
		["cards"] = v372.cards,
		["share"] = table.clone(v372.played),
		["weights"] = table.clone(v_u_1.split.weights),
		["epic"] = {
			["chance"] = v372.epic.chance,
			["count"] = v372.epic.count
		},
		["legendary"] = {
			["chance"] = v372.legendary.chance,
			["count"] = v372.legendary.count,
			["each"] = v373
		}
	}
end
function v_u_5.epicOdds(p374) -- name: epicOdds
	-- upvalues: (copy) v_u_15, (copy) v_u_22
	local v375 = v_u_15[p374]
	return (v375 == nil or #v_u_22 == 0) and 0 or v375.epic.chance / #v_u_22
end
function v_u_5.legendaryOdds(p376, p377) -- name: legendaryOdds
	-- upvalues: (copy) v_u_15, (copy) v_u_23
	local v378 = v_u_15[p376]
	local v379
	if p377 == nil then
		v379 = #v_u_23
	else
		local v380 = math.floor(p377)
		local v381 = #v_u_23
		v379 = math.min(v380, v381)
	end
	return (v378 == nil or v379 <= 0) and 0 or v378.legendary.chance / v379
end
function v_u_5.newFind(p382) -- name: newFind
	-- upvalues: (copy) v_u_15
	local v383 = v_u_15[p382]
	local v384
	if v383 then
		v384 = v383.newLegendary
	else
		v384 = nil
	end
	return v384 == nil and {
		["chance"] = 0,
		["count"] = 0
	} or {
		["chance"] = v384.chance,
		["count"] = v384.count
	}
end
function v_u_5.newLegendaryOdds(p385, p386) -- name: newLegendaryOdds
	-- upvalues: (copy) v_u_23, (copy) v_u_5
	local v387
	if p386 == nil then
		v387 = #v_u_23
	else
		local v388 = math.floor(p386)
		local v389 = #v_u_23
		v387 = math.min(v388, v389)
	end
	return v387 <= 0 and 0 or v_u_5.newFind(p385).chance / v387
end
function v_u_5.crateOdds() -- name: crateOdds
	-- upvalues: (copy) v_u_291, (copy) v_u_1, (copy) v_u_5
	local v390 = {}
	for _, v391 in v_u_291 do
		local v392 = {
			["rarity"] = v391.rarity,
			["count"] = v391.count,
			["chance"] = v391.chance,
			["most"] = v391.most,
			["pool"] = v391.pool
		}
		table.insert(v390, v392)
	end
	return {
		["cards"] = v_u_1.crate.cards,
		["stacks"] = v390,
		["pity"] = v_u_1.pity.crate,
		["owned"] = v_u_5.OWNED
	}
end
function v_u_5.crateMean() -- name: crateMean
	-- upvalues: (copy) v_u_291, (copy) v_u_5
	local v393 = 0
	for _, v394 in v_u_291 do
		local v395 = v394.chance
		v393 = v393 + math.clamp(v395, 0, 1) * v_u_5.stackMean(v394)
	end
	return v393
end
function v_u_5.poolOf(p396) -- name: poolOf
	-- upvalues: (copy) v_u_28
	return table.clone((v_u_28(p396)))
end
function v_u_5.isLimited(p397) -- name: isLimited
	-- upvalues: (copy) v_u_14
	local v398
	if type(p397) == "string" then
		v398 = v_u_14[p397] == "LIMITED"
	else
		v398 = false
	end
	return v398
end
function v_u_5.limitedRow(p399) -- name: limitedRow
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	if v_u_5.isLimited(p399) then
		return v_u_1.limited[p399]
	else
		return nil
	end
end
function v_u_5.limitedOpen(p400, p401) -- name: limitedOpen
	-- upvalues: (copy) v_u_5
	local v402 = v_u_5.limitedRow(p400)
	local v403
	if v402 == nil then
		v403 = false
	else
		if type(p401) == "number" and (p401 == p401 and p401 ~= (1 / 0)) then
			v403 = p401 ~= (-1 / 0)
		else
			v403 = false
		end
		if v403 then
			v403 = p401 < v402.endsAt
		end
	end
	return v403
end
function v_u_5.limitedFinds(p404, p405, p406) -- name: limitedFinds
	local v407
	if type(p405) == "number" and (p405 == p405 and p405 ~= (1 / 0)) then
		v407 = p405 ~= (-1 / 0)
	else
		v407 = false
	end
	local v408
	if v407 then
		local v409 = math.floor(p405)
		v408 = math.max(0, v409)
	else
		v408 = 0
	end
	if v408 + 1 >= p406.guarantee then
		return true
	end
	local v410
	if type(p404) == "number" and (p404 == p404 and p404 ~= (1 / 0)) then
		v410 = p404 ~= (-1 / 0)
	else
		v410 = false
	end
	if v410 then
		v410 = p404 < p406.p
	end
	return v410
end
function v_u_5.limitedCount(p411) -- name: limitedCount
	-- upvalues: (copy) v_u_5
	return not v_u_5.isLimited(p411) and 0 or v_u_5.unlockOf(p411)
end
function v_u_5.limitedAgain(p412, p413) -- name: limitedAgain
	local v414
	if type(p412) == "number" and (p412 == p412 and p412 ~= (1 / 0)) then
		v414 = p412 ~= (-1 / 0)
	else
		v414 = false
	end
	if v414 then
		local v415 = p413.again
		if type(v415) == "number" and (v415 == v415 and v415 ~= (1 / 0)) then
			v414 = v415 ~= (-1 / 0)
		else
			v414 = false
		end
		if v414 then
			v414 = p412 < p413.again
		end
	end
	return v414
end
function v_u_5.limitedChance(p416, p417, p418) -- name: limitedChance
	local v419 = 1
	local v420 = 1
	local v421
	if type(p417) == "number" and (p417 == p417 and p417 ~= (1 / 0)) then
		v421 = p417 ~= (-1 / 0)
	else
		v421 = false
	end
	local v422
	if v421 then
		local v423 = math.floor(p417)
		v422 = math.max(0, v423)
	else
		v422 = 0
	end
	for v424 = v420, v422 do
		local v425
		if type(p416) == "number" and (p416 == p416 and p416 ~= (1 / 0)) then
			v425 = p416 ~= (-1 / 0)
		else
			v425 = false
		end
		local v426
		if v425 then
			local v427 = math.floor(p416)
			v426 = math.max(0, v427)
		else
			v426 = 0
		end
		if v426 + v424 >= p418.guarantee then
			return 1
		end
		v419 = v419 * (1 - p418.p)
	end
	return 1 - v419
end
function v_u_5.limitedMean(p428) -- name: limitedMean
	local v429 = 0
	local v430 = 1
	for _ = 1, p428.guarantee do
		v429 = v429 + v430
		v430 = v430 * (1 - p428.p)
	end
	return v429
end
return v_u_5