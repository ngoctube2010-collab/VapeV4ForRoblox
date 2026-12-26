local v1 = require("../Config/Cards")
local v_u_2 = require("./Cards")
require("../Types/Cards")
local v_u_3 = require("../Config/Roles")
local v_u_4 = {}
local v_u_5 = v1.ui.chest.reveal
local v_u_6 = v_u_2.MAX_LEVEL
local v_u_7 = v1.ui.chest.sounds
local v_u_8 = v1.rarity
function v_u_4.motion(p9, p10) -- name: motion
	return p10 and "plain" or (p9 and "light" or "full")
end
function v_u_4.countS(p11, p12) -- name: countS
	-- upvalues: (copy) v_u_5
	if p12 == "plain" or p11 <= 0 then
		return 0
	end
	local v13 = v_u_5.pour
	if v13.min >= p11 then
		local v14 = v_u_5.count
		local v15 = v14.baseS + v14.perCardS * p11
		local v16 = v14.minS
		local v17 = v14.maxS
		return math.clamp(v15, v16, v17)
	end
	local v18 = v13.baseS
	local v19 = v13.perDoubleS
	local v20 = p11 / v13.min
	local v21 = v18 + v19 * math.log(v20, 2)
	local v22 = v13.baseS
	local v23 = v13.maxS
	return math.clamp(v21, v22, v23)
end
function v_u_4.pour(p24, p25) -- name: pour
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v26 = v_u_5.pour
	if p25 == "plain" or p24 <= v26.min then
		return nil
	end
	local v27 = v_u_4.countS(p24, p25)
	local v28 = p25 == "light"
	local v29
	if v28 then
		v29 = v_u_5.light.perS
	else
		v29 = v26.perS
	end
	local v30 = v27 * v29 + 0.5
	local v31 = math.floor(v30)
	local v32 = v26.most
	local v33 = math.min(p24, v31, v32)
	local v34 = math.max(1, v33)
	local v35 = {}
	local v36 = {}
	local v37 = {}
	for v43 = 1, v34 do
		v36[v43] = v27 * (v43 / v34) ^ (1 / v26.ease)
		local v39 = p24 * v43 / v34 + 0.5
		v35[v43] = math.floor(v39)
		local v40 = v43
		local v41 = 0.5
		local v42 = 0
		while v43 > 0 do
			if v43 % 2 == 1 then
				v42 = v42 + v41
			end
			local v43 = v43 // 2
			v41 = v41 / 2
		end
		v37[v40] = v42 * 2 - 1
	end
	v35[v34] = p24
	local v44 = {
		["T"] = v27,
		["land"] = v36,
		["worth"] = v35,
		["lane"] = v37
	}
	local v45
	if v28 then
		v45 = v_u_5.light.live
	else
		v45 = v26.live
	end
	v44.live = v45
	v44.flightS = v26.flightS
	return v44
end
local function v_u_52(p46, p47) -- name: smallLandings
	-- upvalues: (copy) v_u_5
	local v48 = v_u_5.count.ease
	local v49 = {}
	local v50 = {}
	for v51 = 1, p46 do
		v49[v51] = p47 <= 0 and 0 or p47 * ((v51 - 0.5) / p46) ^ (1 / v48)
		v50[v51] = v51
	end
	return v49, v50
end
local function v_u_93(p53, p54, p55, p56, p57) -- name: stepsOf
	-- upvalues: (copy) v_u_6, (copy) v_u_3, (copy) v_u_2, (copy) v_u_5
	local v58 = {}
	local v59 = p55.have
	local v60
	if type(v59) == "number" and (v59 == v59 and v59 ~= (1 / 0)) then
		v60 = v59 ~= (-1 / 0)
	else
		v60 = false
	end
	local v61
	if v60 then
		local v62 = math.floor(v59)
		v61 = math.max(0, v62)
	else
		v61 = 0
	end
	local v63 = 0
	local v64 = 0
	for _, v65 in p56 do
		if v65.role ~= p53 then
			continue
		end
		local v66 = v65.cost
		local v67
		if type(v66) == "number" and (v66 == v66 and v66 ~= (1 / 0)) then
			v67 = v66 ~= (-1 / 0)
		else
			v67 = false
		end
		local v68
		if v67 then
			local v69 = math.floor(v66)
			v68 = math.max(0, v69)
		else
			v68 = 0
		end
		v63 = v63 + v68
		local v70 = v65.from
		local v71
		if type(v70) == "number" and (v70 == v70 and v70 ~= (1 / 0)) then
			v71 = v70 ~= (-1 / 0)
		else
			v71 = false
		end
		local v72
		if v71 then
			local v73 = math.floor(v70)
			v72 = math.max(0, v73)
		else
			v72 = 0
		end
		local v74 = 1
		local v75 = v65.to
		local v76
		if type(v75) == "number" and (v75 == v75 and v75 ~= (1 / 0)) then
			v76 = v75 ~= (-1 / 0)
		else
			v76 = false
		end
		local v77
		if v76 then
			local v78 = math.floor(v75)
			v77 = math.max(0, v78)
		else
			v77 = 0
		end
		local v79 = math.max(v74, v77)
		local v80 = v72 == 0 and "unlock" or "level"
		local v81 = v_u_6 <= v79
		if v80 == "level" then
			v64 = v64 + 1
		end
		local v82 = v63 - v61
		local v83 = math.max(0, v82)
		local v84 = math.clamp(v83, 0, p54)
		local v85 = {
			["role"] = nil,
			["kind"] = nil,
			["from"] = nil,
			["level"] = nil,
			["cost"] = nil,
			["at"] = nil,
			["max"] = nil,
			["special"] = nil,
			["have"] = nil,
			["need"] = nil,
			["fold"] = 0,
			["lenS"] = nil,
			["stopU"] = 0,
			["startW"] = 0,
			["role"] = p53,
			["kind"] = v80,
			["from"] = v72,
			["level"] = v79,
			["cost"] = v68,
			["at"] = v84,
			["max"] = v81
		}
		local v86
		if v80 == "level" then
			local v87 = v_u_3.def(p53)
			local v88
			if v87 then
				v88 = v87.levels[v79]
			else
				v88 = nil
			end
			if v88 == nil then
				v86 = false
			else
				v86 = v88.unlock ~= nil
			end
		else
			v86 = false
		end
		v85.special = v86
		local v89 = v61 + v84 - v63
		v85.have = math.max(0, v89)
		v85.need = v_u_2.need(p53, v79)
		local v90 = v64 == 1
		local v91
		if p57 == "plain" then
			v91 = v_u_5.plain.momentS
		else
			local v92 = v_u_5.moment
			if v80 == "unlock" then
				v91 = v92.unlockS
			elseif v81 then
				v91 = v92.maxS
			elseif v90 then
				v91 = v92.levelS
			else
				v91 = v92.nextS
			end
		end
		v85.lenS = v91
		table.insert(v58, v85)
	end
	return v58
end
local function v_u_108(p94, p95) -- name: fold
	-- upvalues: (copy) v_u_5
	local v96 = v_u_5.moment.most
	local v97
	if type(v96) == "number" and (v96 == v96 and v96 ~= (1 / 0)) then
		v97 = v96 ~= (-1 / 0)
	else
		v97 = false
	end
	local v98
	if v97 then
		local v99 = math.floor(v96)
		v98 = math.max(2, v99)
	else
		v98 = (1 / 0)
	end
	if #p94 <= v98 then
		return p94
	end
	local v100 = table.move(p94, 1, v98 - 1, 1, {})
	local v101 = p94[#p94]
	local v102 = table.clone(v101)
	v102.from = p94[v98].from
	v102.cost = 0
	v102.special = false
	v102.fold = #p94 - v98 + 1
	for v103 = v98, #p94 do
		v102.cost = v102.cost + p94[v103].cost
		v102.special = v102.special or p94[v103].special
	end
	local v104 = v101.kind
	local v105 = v101.max
	local v106
	if p95 == "plain" then
		v106 = v_u_5.plain.momentS
	else
		local v107 = v_u_5.moment
		if v104 == "unlock" then
			v106 = v107.unlockS
		elseif v105 then
			v106 = v107.maxS
		else
			v106 = v107.nextS
		end
	end
	v102.lenS = v106
	table.insert(v100, v102)
	return v100
end
local function v_u_117(p109, p110) -- name: capped
	-- upvalues: (copy) v_u_5
	local v111 = v_u_5.moment.capS
	if p110 ~= "plain" then
		local v112
		if type(v111) == "number" and (v111 == v111 and v111 ~= (1 / 0)) then
			v112 = v111 ~= (-1 / 0)
		else
			v112 = false
		end
		if v112 and v111 > 0 then
			local v113 = 0
			for _, v114 in p109 do
				v113 = v113 + v114.lenS
			end
			if v113 <= v111 then
				return p109
			end
			local v115 = v111 / v113
			for _, v116 in p109 do
				v116.lenS = v116.lenS * v115
			end
			return p109
		end
	end
	return p109
end
local function v_u_159(p118, p119, p120) -- name: beforeOf
	-- upvalues: (copy) v_u_2
	local v121 = p118.before
	local v122
	if v121 then
		v122 = v121[p119]
	else
		v122 = nil
	end
	if v122 then
		local v123 = {}
		local v124 = v122.have
		local v125
		if type(v124) == "number" and (v124 == v124 and v124 ~= (1 / 0)) then
			v125 = v124 ~= (-1 / 0)
		else
			v125 = false
		end
		local v126
		if v125 then
			local v127 = math.floor(v124)
			v126 = math.max(0, v127)
		else
			v126 = 0
		end
		v123.have = v126
		local v128 = v122.need
		local v129
		if type(v128) == "number" and (v128 == v128 and v128 ~= (1 / 0)) then
			v129 = v128 ~= (-1 / 0)
		else
			v129 = false
		end
		local v130
		if v129 then
			local v131 = math.floor(v128)
			v130 = math.max(0, v131)
		else
			v130 = 0
		end
		v123.need = v130
		local v132 = v122.level
		local v133
		if type(v132) == "number" and (v132 == v132 and v132 ~= (1 / 0)) then
			v133 = v132 ~= (-1 / 0)
		else
			v133 = false
		end
		local v134
		if v133 then
			local v135 = math.floor(v132)
			v134 = math.max(0, v135)
		else
			v134 = 0
		end
		v123.level = v134
		return v123
	end
	local v136 = p118.after[p119]
	if table.find(p118.unlocked, p119) then
		local v137 = v_u_2.unlockOf(p119)
		local v138
		if v136 then
			local v139 = v136.have
			local v140
			if type(v139) == "number" and (v139 == v139 and v139 ~= (1 / 0)) then
				v140 = v139 ~= (-1 / 0)
			else
				v140 = false
			end
			if v140 then
				local v141 = math.floor(v139)
				v138 = math.max(0, v141)
			else
				v138 = 0
			end
		else
			v138 = 0
		end
		local v142 = {
			["have"] = nil,
			["need"] = nil,
			["level"] = 0
		}
		local v143 = v138 + v137 - p120
		v142.have = math.max(0, v143)
		v142.need = v137
		return v142
	end
	if not v136 then
		return {
			["have"] = 0,
			["need"] = nil,
			["level"] = 0,
			["need"] = v_u_2.need(p119, 0)
		}
	end
	local v144 = {}
	local v145 = 0
	local v146 = v136.have
	local v147
	if type(v146) == "number" and (v146 == v146 and v146 ~= (1 / 0)) then
		v147 = v146 ~= (-1 / 0)
	else
		v147 = false
	end
	local v148
	if v147 then
		local v149 = math.floor(v146)
		v148 = math.max(0, v149)
	else
		v148 = 0
	end
	local v150 = v148 - p120
	v144.have = math.max(v145, v150)
	local v151 = v136.need
	local v152
	if type(v151) == "number" and (v151 == v151 and v151 ~= (1 / 0)) then
		v152 = v151 ~= (-1 / 0)
	else
		v152 = false
	end
	local v153
	if v152 then
		local v154 = math.floor(v151)
		v153 = math.max(0, v154)
	else
		v153 = 0
	end
	v144.need = v153
	local v155 = v136.level
	local v156
	if type(v155) == "number" and (v155 == v155 and v155 ~= (1 / 0)) then
		v156 = v155 ~= (-1 / 0)
	else
		v156 = false
	end
	local v157
	if v156 then
		local v158 = math.floor(v155)
		v157 = math.max(0, v158)
	else
		v157 = 0
	end
	v144.level = v157
	return v144
end
local function v_u_171(p160, p161) -- name: gainsOf
	-- upvalues: (copy) v_u_2
	local v162 = p160.gains
	if v162 then
		return v162
	end
	if p160.before then
		local v163 = {}
		local v164 = {}
		for v165, v166 in p161 do
			v163[v165] = v166.have
			if v166.level <= 0 then
				continue
			end
			v164[v165] = v166.level
		end
		local v167 = table.pack(v_u_2.apply(v163, v164, p160.cards))[3]
		if type(v167) == "table" then
			return v167
		end
	end
	local v168 = {}
	for _, v169 in p160.unlocked do
		local v170 = {
			["role"] = nil,
			["from"] = 0,
			["to"] = 1,
			["cost"] = nil,
			["role"] = v169,
			["cost"] = v_u_2.unlockOf(v169)
		}
		table.insert(v168, v170)
	end
	return v168
end
function v_u_4.plan(p172, p173) -- name: plan
	-- upvalues: (copy) v_u_5, (copy) v_u_159, (copy) v_u_171, (copy) v_u_8, (copy) v_u_117, (copy) v_u_108, (copy) v_u_93, (copy) v_u_4, (copy) v_u_52
	local v174 = p173 == "plain"
	local v175 = p173 == "light"
	local v176 = v_u_5.emerge
	local v177 = {}
	local v178 = {}
	for _, v179 in p172.cards do
		if v177[v179.role] ~= nil then
			continue
		end
		local v180 = v179.role
		local v181 = v_u_159
		local v182 = v179.role
		local v183 = v179.count
		local v184
		if type(v183) == "number" and (v183 == v183 and v183 ~= (1 / 0)) then
			v184 = v183 ~= (-1 / 0)
		else
			v184 = false
		end
		local v185
		if v184 then
			local v186 = math.floor(v183)
			v185 = math.max(0, v186)
		else
			v185 = 0
		end
		v177[v180] = v181(p172, v182, v185)
	end
	local v187 = v_u_171(p172, v177)
	local v188 = 0
	for _, v189 in p172.cards do
		local v190 = v189.role
		local v191 = v189.count
		local v192
		if type(v191) == "number" and (v191 == v191 and v191 ~= (1 / 0)) then
			v192 = v191 ~= (-1 / 0)
		else
			v192 = false
		end
		local v193
		if v192 then
			local v194 = math.floor(v191)
			v193 = math.max(0, v194)
		else
			v193 = 0
		end
		v188 = v188 + v193
		local v195 = v_u_8[v190] or "COMMON"
		local v196 = v177[v190]
		local v197 = v_u_117(v_u_108(v_u_93(v190, v193, v196, v187, p173), p173), p173)
		local v198 = p172.after[v190]
		local v199 = v197[#v197]
		local v200
		if v198 then
			v200 = {}
			local v201 = v198.have
			local v202
			if type(v201) == "number" and (v201 == v201 and v201 ~= (1 / 0)) then
				v202 = v201 ~= (-1 / 0)
			else
				v202 = false
			end
			local v203
			if v202 then
				local v204 = math.floor(v201)
				v203 = math.max(0, v204)
			else
				v203 = 0
			end
			v200.have = v203
			local v205 = v198.need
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
			v200.need = v207
			local v209 = v198.level
			local v210
			if type(v209) == "number" and (v209 == v209 and v209 ~= (1 / 0)) then
				v210 = v209 ~= (-1 / 0)
			else
				v210 = false
			end
			local v211
			if v210 then
				local v212 = math.floor(v209)
				v211 = math.max(0, v212)
			else
				v211 = 0
			end
			v200.level = v211
		elseif v199 then
			v200 = {
				["have"] = v199.have + (v193 - v199.at),
				["need"] = v199.need,
				["level"] = v199.level
			}
		else
			v200 = {
				["have"] = v196.have + v193,
				["need"] = v196.need,
				["level"] = v196.level
			}
		end
		local v213 = v174 and 0 or v176.riseS
		local v214 = v174 and 0 or (v176.hold[v195] or 0) * (not v175 and 1 or v_u_5.light.holdScale)
		local v215 = v174 and 0 or v_u_5.flipS
		local v216 = v_u_4.countS(v193, p173)
		local v217 = v_u_4.pour(v193, p173)
		local v218, v219
		if v217 then
			v218 = v217.land
			v219 = v217.worth
		else
			v218, v219 = v_u_52(v193, v216)
		end
		local v220 = 0
		for _, v221 in v197 do
			local v222 = v221.at
			local v223
			if v222 <= 0 then
				v223 = v216
				v216 = 0
			else
				for v224, v225 in v219 do
					if v222 > v225 then
						continue
					end
					local v226 = v218[v224]
					v223 = v216
					v216 = v226
				end
				v223 = v216
			end
			v221.stopU = v216
			v221.startW = v221.stopU + v220
			v220 = v220 + v221.lenS
			v216 = v223
		end
		local v227 = v213 + v214
		local v228 = {
			["role"] = v190,
			["rarity"] = v195,
			["count"] = v193,
			["from"] = v196,
			["to"] = v200,
			["steps"] = v197,
			["riseS"] = v213,
			["holdS"] = v214,
			["emergeS"] = v227,
			["flipS"] = v215,
			["countS"] = v216,
			["land"] = v218,
			["worth"] = v219,
			["pour"] = v217,
			["momentsS"] = v220,
			["endS"] = v174 and 0 or v227 + v215 + v216 + v220,
			["big"] = v217 ~= nil
		}
		table.insert(v178, v228)
	end
	local v229 = v_u_5.wind
	local v230 = p172.source == "crate" and "crate" or p172.tier
	return {
		["id"] = p172.id,
		["tier"] = p172.tier,
		["source"] = p172.source,
		["motion"] = p173,
		["total"] = v188,
		["dropS"] = v174 and 0 or v_u_5.dropS,
		["wind"] = v174 and 0 or (v229[v230] or v229.worn),
		["burstS"] = v174 and 0 or v_u_5.burstS,
		["summaryS"] = v174 and 0 or v_u_5.summaryS,
		["stacks"] = v178
	}
end
local function v_u_237(p231, p232) -- name: worthAt
	local v233 = 0
	local v234 = 0
	for v235, v236 in p231.land do
		if v236 > p232 + 1e-9 then
			break
		end
		v233 = p231.worth[v235]
		v234 = v235
	end
	return v233, v234
end
local function v_u_246(p238, p239, p240) -- name: barAfter
	local v241 = 0
	for v242 = 1, p239 do
		v241 = v241 + p238.steps[v242].cost
	end
	local v243
	if p239 > 0 then
		v243 = p238.steps[p239].need
	else
		v243 = p238.from.need
	end
	local v244 = p238.from.have + p240 - v241
	local v245
	if v243 > 0 then
		v245 = math.clamp(v244, 0, v243)
	else
		v245 = math.max(0, v244)
	end
	return v245, v243
end
function v_u_4.beat(p247, p248) -- name: beat
	-- upvalues: (copy) v_u_237, (copy) v_u_5, (copy) v_u_246
	local v249 = {
		["beat"] = "emerge",
		["u"] = 0,
		["holding"] = false,
		["since"] = nil,
		["count"] = 0,
		["have"] = 0,
		["need"] = 0,
		["full"] = false,
		["share"] = 0,
		["level"] = nil,
		["locked"] = nil,
		["started"] = 0,
		["step"] = nil,
		["clock"] = 0,
		["landed"] = 0,
		["cut"] = -1,
		["tickShare"] = 0,
		["since"] = math.max(0, p248),
		["level"] = p247.from.level,
		["locked"] = p247.from.level <= 0
	}
	if p247.endS <= p248 then
		local v250 = p247.steps[#p247.steps]
		v249.beat = "rest"
		v249.since = p248 - p247.endS
		v249.count = p247.count
		v249.level = p247.to.level
		v249.locked = p247.to.level <= 0
		v249.started = #p247.steps
		v249.step = v250
		v249.clock = p247.countS
		v249.landed = #p247.land
		v249.u = 1
		local v251 = p247.to.have
		local v252 = p247.to.need
		v249.have = v251
		v249.need = v252
		local v253
		if v252 > 0 then
			local v254 = v251 / v252
			v253 = math.clamp(v254, 0, 1)
		else
			v253 = 1
		end
		v249.share = v253
		v249.tickShare = v249.share
		return v249
	end
	local v255 = p247.from.need
	local v256 = p247.from.have + 0 - 0
	local v257
	if v255 > 0 then
		v257 = math.clamp(v256, 0, v255)
	else
		v257 = math.max(0, v256)
	end
	if p248 < p247.emergeS then
		v249.beat = "emerge"
		v249.holding = p247.riseS <= p248
		local v258
		if p247.emergeS > 0 then
			local v259 = p248 / p247.emergeS
			v258 = math.clamp(v259, 0, 1)
		else
			v258 = 1
		end
		v249.u = v258
		v249.have = v257
		v249.need = v255
		local v260
		if v255 > 0 then
			local v261 = v257 / v255
			v260 = math.clamp(v261, 0, 1)
		else
			v260 = 1
		end
		v249.share = v260
		v249.tickShare = v249.share
		return v249
	end
	if p248 < p247.emergeS + p247.flipS then
		v249.beat = "flip"
		v249.since = p248 - p247.emergeS
		local v262 = v249.since
		local v263 = p247.flipS
		local v264 = v262 / math.max(v263, 1e-6)
		v249.u = math.clamp(v264, 0, 1)
		v249.have = v257
		v249.need = v255
		local v265
		if v255 > 0 then
			local v266 = v257 / v255
			v265 = math.clamp(v266, 0, 1)
		else
			v265 = 1
		end
		v249.share = v265
		v249.tickShare = v249.share
		return v249
	end
	local v267 = p248 - p247.emergeS - p247.flipS
	local v268 = v267
	local v269 = nil
	local v270 = 0
	local v271 = 0
	for v272, v273 in p247.steps do
		if v273.startW - 1e-9 > v267 then
			continue
		end
		if v267 < v273.startW + v273.lenS then
			v268 = v273.stopU
			v270 = v272
			v269 = v270
			local v274 = v270
			v270 = v269
			v274 = v269
		else
			v271 = v273.startW + v273.lenS - v273.stopU
			v270 = v272
		end
	end
	if v269 == nil then
		v268 = v267 - v271
	end
	local v275 = p247.countS
	local v276 = math.clamp(v268, 0, v275)
	v249.clock = v276
	v249.started = v270
	local v277
	if v270 > 0 then
		v277 = p247.steps[v270].level
	else
		v277 = p247.from.level
	end
	v249.level = v277
	v249.locked = v249.level <= 0
	local v278
	if v270 > 0 then
		v278 = p247.steps[v270]
	else
		v278 = nil
	end
	v249.step = v278
	if v270 > 0 then
		v249.cut = p247.steps[v270].stopU
	end
	local v279, v280 = v_u_237(p247, v276)
	v249.landed = v280
	if not v269 then
		v249.count = v279
		v249.beat = "count"
		v249.since = v276
		local v281
		if p247.countS > 0 then
			local v282 = v276 / p247.countS
			v281 = math.clamp(v282, 0, 1)
		else
			v281 = 1
		end
		v249.u = v281
		local v283, v284 = v_u_246(p247, v270, v279)
		v249.have = v283
		v249.need = v284
		local v285
		if v284 > 0 then
			local v286 = v283 / v284
			v285 = math.clamp(v286, 0, 1)
		else
			v285 = 1
		end
		v249.share = v285
		v249.tickShare = v249.share
		return v249
	end
	local v287 = p247.steps[v269]
	local v288 = v267 - v287.startW
	v249.beat = "moment"
	v249.since = v288
	local v289 = v287.lenS
	local v290 = v288 / math.max(v289, 1e-6)
	v249.u = math.clamp(v290, 0, 1)
	v249.count = v287.at
	if v288 >= v_u_5.moment.emptyAt * v287.lenS then
		local v291, v292 = v_u_246(p247, v269, v287.at)
		v249.have = v291
		v249.need = v292
		local v293
		if v292 > 0 then
			local v294 = v291 / v292
			v293 = math.clamp(v294, 0, 1)
		else
			v293 = 1
		end
		v249.share = v293
		v249.tickShare = v249.share
		return v249
	end
	local _, v295 = v_u_246(p247, v269 - 1, v287.at)
	v249.full = true
	local v296 = v295 <= 0 and 1 or v295
	local v297 = v295 <= 0 and 1 or v295
	v249.have = v296
	v249.need = v297
	local v298
	if v297 > 0 then
		local v299 = v296 / v297
		v298 = math.clamp(v299, 0, 1)
	else
		v298 = 1
	end
	v249.share = v298
	v249.tickShare = v249.share
	v249.tickShare = 0
	return v249
end
function v_u_4.inAir(p300, p301, p302) -- name: inAir
	local v303 = {}
	local v304 = p300.pour
	if v304 == nil then
		return v303
	end
	local v305 = p302 or -1
	for v306, v307 in v304.land do
		local v308 = v307 - v304.flightS
		local v309 = math.max(0, v308)
		if v309 > p301 or (p301 >= v307 or v305 >= 0 and (v309 <= v305 and v305 < v307)) then
			continue
		end
		local v310 = {
			["j"] = v306,
			["s"] = v309 >= v307 and 1 or (p301 - v309) / (v307 - v309),
			["lane"] = v304.lane[v306]
		}
		table.insert(v303, v310)
		if #v303 < v304.live then
			continue
		end
	end
	return v303
end
function v_u_4.arc(p311, p312, p313, p314) -- name: arc
	-- upvalues: (copy) v_u_5
	local v315 = v_u_5.pour
	local v316 = p312.x - p311.x
	local v317 = p312.y - p311.y
	local v318 = v316 * v316 + v317 * v317
	local v319 = math.sqrt(v318)
	local v320 = math.max(1e-6, v319)
	local v321 = -v317 / v320
	local v322 = v316 / v320
	local v323 = (p311.x + p312.x) / 2 + v321 * p314 * v315.spread
	local v324 = (p311.y + p312.y) / 2 - v315.arc + v322 * p314 * v315.spread
	local v325 = (1 - p313) * (1 - p313)
	local v326 = (1 - p313) * 2 * p313
	local v327 = p313 * p313
	return v325 * p311.x + v326 * v323 + v327 * p312.x, v325 * p311.y + v326 * v324 + v327 * p312.y
end
function v_u_4.shake(p328, p329) -- name: shake
	-- upvalues: (copy) v_u_5
	local v330 = v_u_5.shake
	local v331
	if p329 > 0 then
		local v332 = p328 / p329
		v331 = math.clamp(v332, 0, 1)
	else
		v331 = 1
	end
	local v333 = p328 * v330.hz * 2 * 3.141592653589793
	local v334 = math.sin(v333) * v330.degrees * (v331 * 0.7 + 0.3)
	local v335 = v330.studs * v331
	local v336 = math.max(0, p328) / v330.pulseS
	local v337 = math.floor(v336) + 1
	local v338 = p328 * 47
	local v339 = math.cos(v338) * v335
	local v340 = p328 * 59
	return v334, v339, math.sin(v340) * v335, v331, v337
end
function v_u_4.left(p341, p342, p343) -- name: left
	local v344 = p341.total
	local v345 = p342 - 1
	local v346 = #p341.stacks
	for v347 = 1, math.min(v345, v346) do
		v344 = v344 - p341.stacks[v347].count
	end
	local v348 = v344 - math.max(0, p343)
	return math.max(0, v348)
end
function v_u_4.levelPitch(p349) -- name: levelPitch
	-- upvalues: (copy) v_u_7
	local v350 = v_u_7.levelStep
	local v351
	if type(v350) == "number" and (v350 == v350 and v350 ~= (1 / 0)) then
		v351 = v350 ~= (-1 / 0)
	else
		v351 = false
	end
	local v352 = (not v351 or v350 <= 0) and 1 or v350
	local v353 = p349 - 1
	return v352 ^ math.max(0, v353)
end
function v_u_4.levelIndex(p354, p355) -- name: levelIndex
	local v356 = #p354.steps
	local v357 = 0
	for v358 = 1, math.min(p355, v356) do
		if p354.steps[v358].kind ~= "level" then
			continue
		end
		v357 = v357 + 1
	end
	return v357
end
function v_u_4.momentLock(p359) -- name: momentLock
	-- upvalues: (copy) v_u_5
	if p359 == nil then
		return 0
	end
	local v360 = v_u_5.moment.lockS
	local v361
	if type(v360) == "table" then
		v361 = v360[p359.kind]
	else
		v361 = nil
	end
	local v362
	if type(v361) == "number" and (v361 == v361 and v361 ~= (1 / 0)) then
		v362 = v361 ~= (-1 / 0)
	else
		v362 = false
	end
	if not v362 then
		return 0
	end
	local v363 = p359.lenS
	local v364 = math.max(0, v363)
	return math.clamp(v361, 0, v364)
end
function v_u_4.tap(p365, p366, p367, p368) -- name: tap
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	if p365 == "ready" then
		return "open"
	end
	if p365 == "asking" then
		return v_u_5.closeLockS <= p367 and "close" or "none"
	end
	if p365 == "burst" then
		return "hurry"
	end
	if p365 ~= "reveal" then
		return p365 == "summary" and (v_u_5.closeLockS <= p367 and "close" or "none") or "none"
	end
	if p366 ~= "rest" then
		return p366 == "moment" and p367 < v_u_4.momentLock(p368) and "none" or "finish"
	end
	local v369 = v_u_5.restLockS
	local v370 = v_u_4.momentLock
	return math.max(v369, v370(p368)) <= p367 and "next" or "none"
end
local function v_u_374(p371) -- name: soundOf
	local v372 = nil
	for _, v373 in p371 do
		if v373.max then
			return "max"
		end
		if v373.kind == "level" then
			v372 = "level"
		else
			if v372 ~= nil then
				continue
			end
			v372 = "unlock"
		end
	end
	return v372
end
local function v_u_386(p375, p376, p377) -- name: rest
	-- upvalues: (copy) v_u_4, (copy) v_u_374
	local v378 = {}
	for v379 = math.max(0, p376) + 1, #p375.steps do
		local v380 = p375.steps[v379]
		table.insert(v378, v380)
	end
	local v381 = false
	local v382 = 0
	local v383 = nil
	for _, v384 in v378 do
		v381 = v381 or v384.special
		local v385 = v384.fold
		v382 = v382 + math.max(1, v385)
		if v_u_4.momentLock(v384) <= v_u_4.momentLock(v383) then
			continue
		end
		v383 = v384
	end
	return #v378 == 0 and {
		["stamp"] = nil,
		["more"] = 0,
		["sound"] = nil,
		["special"] = false,
		["hold"] = nil,
		["stamp"] = p377
	} or {
		["stamp"] = v378[#v378],
		["more"] = v382 < 2 and 0 or v382,
		["sound"] = v_u_374(v378),
		["special"] = v381,
		["hold"] = v383
	}
end
function v_u_4.finish(p387, p388) -- name: finish
	-- upvalues: (copy) v_u_4, (copy) v_u_386
	local v389 = v_u_4.beat(p387, p388)
	local v390
	if v389.beat == "rest" then
		v390 = #p387.steps
	else
		v390 = v389.started
	end
	return v_u_386(p387, v390, v389.step)
end
function v_u_4.unheard(p391, p392) -- name: unheard
	-- upvalues: (copy) v_u_386
	local v393 = v_u_386
	local v394 = p391.steps
	local v395 = #p391.steps
	local v396 = math.max(1, v395)
	return v393(p391, p392, v394[math.clamp(p392, 1, v396)])
end
function v_u_4.skipped(p397, p398, p399, p400) -- name: skipped
	-- upvalues: (copy) v_u_4
	local v401 = {
		["unlock"] = false,
		["level"] = false,
		["max"] = false,
		["special"] = false
	}
	for v402 = math.max(1, p398), #p397.stacks do
		local v403 = p397.stacks[v402]
		local v404 = 0
		if v402 == p398 and p400 ~= nil then
			v404 = p400
		elseif v402 == p398 and p399 > 0 then
			local v405 = v_u_4.beat(v403, p399)
			if v405.beat == "rest" then
				v404 = #v403.steps
			else
				v404 = v405.started
			end
		end
		for v406 = v404 + 1, #v403.steps do
			local v407 = v403.steps[v406]
			v401.max = v401.max or v407.max
			v401.level = v401.level or v407.kind == "level"
			v401.unlock = v401.unlock or v407.kind == "unlock"
			v401.special = v401.special or v407.special
		end
	end
	return v401
end
function v_u_4.ribbon(p408) -- name: ribbon
	local v409 = 0
	local v410 = false
	for _, v411 in p408.steps do
		if v411.kind == "unlock" then
			v410 = true
		else
			local v412 = v411.fold
			v409 = v409 + math.max(1, v412)
		end
	end
	if v410 then
		return "new", v409
	elseif v409 > 0 then
		return "up", v409
	else
		return nil, 0
	end
end
function v_u_4.total(p413, p414) -- name: total
	-- upvalues: (copy) v_u_5
	local v415 = p413.dropS + p413.wind + p413.burstS + p413.summaryS
	for _, v416 in p413.stacks do
		v415 = v415 + (v416.endS + v_u_5.restLockS + p414)
	end
	return v415
end
return v_u_4