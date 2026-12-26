local v1 = require("../Config/Combat")
local v_u_2 = require("./Damage")
local v3 = require("../Config/Economy")
local v_u_4 = require("./Execute")
local v5 = require("../Config/Execute")
local v_u_6 = require("./Falcon")
local v_u_7 = require("../Config/Falcon")
local v8 = require("../Config/Arbiter")
local v9 = require("../Config/Items")
local v10 = require("../Config/Match")
local v11 = require("../Config/Relics")
require("../Types/Roles")
require("../Types/Combat")
local v_u_12 = require("./Roles")
local v_u_13 = {}
local v_u_14 = v3.level.max
local v_u_15 = v1.health.tickS
local v_u_16 = v5.kinds
v_u_13.REACH = table.freeze({
	["drift"] = 64,
	["slack"] = 6,
	["step"] = 0.05
})
v_u_13.FRAME_S = 0.15
local v17
if v_u_7.retargetS + v_u_13.FRAME_S <= v_u_7.gapS then
	v17 = v_u_7.gapS * v_u_7.catchUp + v_u_13.FRAME_S <= v_u_7.gapS
else
	v17 = false
end
v_u_13.BOUND = v17
local v18 = (1 / 0)
for _, v19 in v9.list do
	local v20 = v19.food
	if type(v20) ~= "table" then
		continue
	end
	for _, v21 in { "guard", "shield", "cleanse" } do
		local v22 = v20[v21]
		if type(v22) ~= "table" then
			continue
		end
		local v23 = v22.seconds
		if type(v23) ~= "number" or v22.seconds <= 0 then
			continue
		end
		local v24 = v22.seconds
		v18 = math.min(v18, v24)
	end
end
v_u_13.WARD_S = v18 >= (1 / 0) and 0 or v18
local v_u_25 = {}
for v26 = 1, v_u_14 do
	local v27 = v_u_12.perks("baker", v26).foodMult
	v_u_25[v26] = (type(v27) ~= "number" or v27 <= 0) and 1 or v27
end
v_u_13.MULTS = table.freeze(v_u_25)
function v_u_13.healExtra(p28, p29, p30, p31) -- name: healExtra
	local v32
	if type(p28) == "number" and (p28 == p28 and p28 > (-1 / 0)) then
		v32 = p28 < (1 / 0)
	else
		v32 = false
	end
	if v32 then
		local v33
		if type(p29) == "number" and (p29 == p29 and p29 > (-1 / 0)) then
			v33 = p29 < (1 / 0)
		else
			v33 = false
		end
		if v33 then
			local v34
			if type(p30) == "number" and (p30 == p30 and p30 > (-1 / 0)) then
				v34 = p30 < (1 / 0)
			else
				v34 = false
			end
			if v34 then
				local v35
				if type(p31) == "number" and (p31 == p31 and p31 > (-1 / 0)) then
					v35 = p31 < (1 / 0)
				else
					v35 = false
				end
				if v35 and (p31 > 1 and p29 > 0) then
					local v36 = p28 + p29
					local v37 = math.min(p30, v36)
					local v38 = p28 + p29 / p31
					local v39 = v37 - math.min(p30, v38)
					return math.max(0, v39)
				end
			end
		end
	end
	return 0
end
function v_u_13.newOffsets() -- name: newOffsets
	-- upvalues: (copy) v_u_14
	local v40 = {}
	for v41 = 0, v_u_14 do
		v40[v41] = 0
	end
	return v40
end
function v_u_13.healStep(p42, p43, p44, p45, p46, p47, p48) -- name: healStep
	-- upvalues: (copy) v_u_14, (copy) v_u_25
	local v49
	if type(p43) == "number" and (p43 == p43 and p43 > (-1 / 0)) then
		v49 = p43 < (1 / 0)
	else
		v49 = false
	end
	if v49 then
		local v50
		if type(p44) == "number" and (p44 == p44 and p44 > (-1 / 0)) then
			v50 = p44 < (1 / 0)
		else
			v50 = false
		end
		if v50 then
			local v51
			if type(p45) == "number" and (p45 == p45 and p45 > (-1 / 0)) then
				v51 = p45 < (1 / 0)
			else
				v51 = false
			end
			if v51 then
				local v52
				if type(p46) == "number" and (p46 == p46 and p46 > (-1 / 0)) then
					v52 = p46 < (1 / 0)
				else
					v52 = false
				end
				if v52 then
					local v53
					if type(p48) == "number" and (p48 == p48 and p48 > (-1 / 0)) then
						v53 = p48 < (1 / 0)
					else
						v53 = false
					end
					local v54 = (not v53 or p48 <= 0) and 1 or p48
					for v55 = 0, v_u_14 do
						local v56 = v55 == 0 and 1 or v_u_25[v55]
						local v57
						if p47 then
							v57 = p44 * v56 / v54
						else
							v57 = p44
						end
						local v58 = p43 + (p42[v55] or 0) + v57
						p42[v55] = math.min(p46, v58) - p45
					end
					return
				end
			end
		end
	end
end
local function v_u_61(p59, p60) -- name: perksOf
	-- upvalues: (copy) v_u_12
	return v_u_12.perks(p59, p60)
end
local function v_u_68(p62, p63, p64) -- name: recompute
	-- upvalues: (copy) v_u_2
	local v65 = {
		["kind"] = p62.kind,
		["class"] = p62.class,
		["perks"] = p63,
		["sharp"] = p64,
		["behindDeg"] = p62.behindDeg,
		["reachShare"] = p62.reachShare,
		["drop"] = p62.drop,
		["vy"] = p62.vy,
		["below"] = p62.below,
		["distance"] = p62.distance
	}
	local v66, _, v67 = v_u_2.bonus(v65)
	return v_u_2.guard(p62.base, v66, v67)
end
local function v_u_75(p69) -- name: fightStart
	local v70 = nil
	for _, v71 in p69.onVictim do
		if v71.by ~= p69.killer then
			continue
		end
		local v72 = v71.t
		v70 = math.min(v70 or (1 / 0), v72)
	end
	for _, v73 in p69.onKiller do
		if v73.by ~= p69.victim then
			continue
		end
		local v74 = v73.t
		return math.min(v70 or (1 / 0), v74)
	end
	return v70
end
function v_u_13.edge(p76) -- name: edge
	-- upvalues: (copy) v_u_75, (copy) v_u_2
	if p76.bot or p76.killer < 0 then
		return 0
	end
	if p76.role == "baker" then
		local v77 = v_u_75(p76)
		if v77 == nil then
			return 0
		end
		local v78 = 0
		for _, v79 in p76.killerHeals do
			if v79.t < v77 - 1e-6 then
				continue
			end
			local v80 = 0
			local v81 = v79.extra
			local v82
			if type(v81) == "number" and (v81 == v81 and v81 > (-1 / 0)) then
				v82 = v81 < (1 / 0)
			else
				v82 = false
			end
			v78 = v78 + math.max(v80, not v82 and 0 or v81)
		end
		return v78
	end
	local v83 = 0
	for _, v84 in p76.onVictim do
		if v84.by ~= p76.killer then
			continue
		end
		local v85 = v84.setup
		if v84.kind == "falcon" then
			local v86 = 0
			local v87 = v84.applied
			local v88
			if type(v87) == "number" and (v87 == v87 and v87 > (-1 / 0)) then
				v88 = v87 < (1 / 0)
			else
				v88 = false
			end
			v83 = v83 + math.max(v86, not v88 and 0 or v87)
		else
			if not v85 then
				continue
			end
			local v89, v90, v91
			if v84.kind == "execute" then
				local v92 = v84.reduce
				local v93
				if type(v92) == "number" and (v92 == v92 and v92 > (-1 / 0)) then
					v93 = v92 < (1 / 0)
				else
					v93 = false
				end
				if v93 then
					v89 = (1 - v_u_2.reduce(v84.reduce)) * v_u_2.takenMult(v85.kind)
				else
					v90 = v84.factor
					if type(v90) == "number" and (v90 == v90 and v90 > (-1 / 0)) then
						v91 = v90 < (1 / 0)
					else
						v91 = false
					end
					v89 = not v91 and 0 or v90
				end
			else
				v90 = v84.factor
				if type(v90) == "number" and (v90 == v90 and v90 > (-1 / 0)) then
					v91 = v90 < (1 / 0)
				else
					v91 = false
				end
				v89 = not v91 and 0 or v90
			end
			local v94 = v85.plain
			local v95 = math.max(0, v94) * v89
			local v96 = v84.cap
			local v97
			if type(v96) == "number" and (v96 == v96 and v96 > (-1 / 0)) then
				v97 = v96 < (1 / 0)
			else
				v97 = false
			end
			local v98 = math.min(v95, not v97 and 0 or v96)
			local v99 = 0
			local v100 = v84.applied
			local v101
			if type(v100) == "number" and (v100 == v100 and v100 > (-1 / 0)) then
				v101 = v100 < (1 / 0)
			else
				v101 = false
			end
			local v102 = (not v101 and 0 or v100) - v98
			v83 = v83 + math.max(v99, v102)
		end
	end
	local v103 = 0
	local v104 = p76.bleed
	local v105
	if type(v104) == "number" and (v104 == v104 and v104 > (-1 / 0)) then
		v105 = v104 < (1 / 0)
	else
		v105 = false
	end
	return v83 + math.max(v103, not v105 and 0 or v104)
end
function v_u_13.bleedLost(p106) -- name: bleedLost
	-- upvalues: (copy) v_u_12
	local v107 = 0
	local v108 = p106.ownBleed
	local v109
	if type(v108) == "number" and (v108 == v108 and v108 > (-1 / 0)) then
		v109 = v108 < (1 / 0)
	else
		v109 = false
	end
	local v110 = math.max(v107, not v109 and 0 or v108)
	if v110 <= 0 or (p106.role == "baker" or p106.role == "scavenger") then
		return 0
	end
	local v111 = p106.role
	local v112 = v_u_12.level(p106.level)
	local v113 = v_u_12.perks(v111, v112).bleed
	local v114 = p106.victimRole
	local v115
	if v114 and v114 ~= "" then
		v115 = v_u_12.perks(v114, p106.victimLevel).bleed
	else
		v115 = nil
	end
	if v113 and v115 then
		local v116 = v113.perS
		local v117
		if type(v116) == "number" and (v116 == v116 and v116 > (-1 / 0)) then
			v117 = v116 < (1 / 0)
		else
			v117 = false
		end
		local v118 = not v117 and 0 or v116
		local v119 = v115.perS
		local v120
		if type(v119) == "number" and (v119 == v119 and v119 > (-1 / 0)) then
			v120 = v119 < (1 / 0)
		else
			v120 = false
		end
		if (not v120 and 0 or v119) <= v118 then
			local v121 = v113.seconds
			local v122
			if type(v121) == "number" and (v121 == v121 and v121 > (-1 / 0)) then
				v122 = v121 < (1 / 0)
			else
				v122 = false
			end
			local v123 = not v122 and 0 or v121
			local v124 = v115.seconds
			local v125
			if type(v124) == "number" and (v124 == v124 and v124 > (-1 / 0)) then
				v125 = v124 < (1 / 0)
			else
				v125 = false
			end
			if (not v125 and 0 or v124) <= v123 then
				return 0
			end
		end
	end
	return v110
end
v_u_13.FREEZE_S = v10.rules.pitFreezeS
v_u_13.ARBITER_S = v8.ascendS + v8.descendS + v8.graceS
local function v_u_131(p126, p127, p128, p129) -- name: seenThrough
	table.sort(p126)
	for _, v130 in p126 do
		if p128 <= p127 then
			break
		end
		if p127 + p129 + 1e-6 < v130 then
			return false
		end
		p127 = math.max(p127, v130)
	end
	return p128 - 1e-6 <= p127
end
local function v_u_145(p132, p133, p134) -- name: wardFree
	-- upvalues: (copy) v_u_13, (copy) v_u_131
	local v135 = p132.at
	if p132.warded ~= true and p132.held ~= true then
		local v136
		if type(v135) == "number" and (v135 == v135 and v135 > (-1 / 0)) then
			v136 = v135 < (1 / 0)
		else
			v136 = false
		end
		if v136 then
			local v137
			if type(p133) == "number" and (p133 == p133 and p133 > (-1 / 0)) then
				v137 = p133 < (1 / 0)
			else
				v137 = false
			end
			if v137 then
				local v138 = { v135 }
				for _, v139 in p132.onKiller do
					if v139.t < p133 - 1e-6 or v139.t > v135 + 1e-6 then
						continue
					end
					if v139.warded == true then
						return false
					end
					local v140 = v139.t
					table.insert(v138, v140)
				end
				local v141 = v_u_13.WARD_S
				local v142 = v_u_13.FREEZE_S
				local v143 = math.min(v141, v142)
				if p132.killer > 0 then
					local v144 = v_u_13.ARBITER_S
					v143 = math.min(v143, v144)
				end
				return v_u_131(v138, p133, p134, v143)
			end
		end
	end
	return false
end
local v_u_146 = {
	["melee"] = true,
	["arrow"] = true,
	["dart"] = true,
	["spear"] = true,
	["execute"] = true,
	["falcon"] = true
}
local function v_u_164(p147, p148, p149) -- name: shooterFree
	-- upvalues: (copy) v_u_146, (copy) v_u_131, (copy) v_u_13
	local v150 = p147.at
	local v151
	if type(v150) == "number" and (v150 == v150 and v150 > (-1 / 0)) then
		v151 = v150 < (1 / 0)
	else
		v151 = false
	end
	if v151 then
		local v152
		if type(p148) == "number" and (p148 == p148 and p148 > (-1 / 0)) then
			v152 = p148 < (1 / 0)
		else
			v152 = false
		end
		if v152 then
			local v153 = { v150 }
			for _, v154 in p147.onVictim do
				local v155 = v154.t
				local v156
				if type(v155) == "number" and (v155 == v155 and v155 > (-1 / 0)) then
					v156 = v155 < (1 / 0)
				else
					v156 = false
				end
				if not v156 or (p148 - 1e-6 > v155 or v155 > v150 + 1e-6) then
					continue
				end
				table.insert(v153, v155)
			end
			for _, v157 in p147.onKiller do
				if v157.by ~= p147.victim or v157.kind == "falcon" then
					continue
				end
				local v158
				if v_u_146[v157.kind] == true then
					v158 = v157.quake ~= true
				else
					v158 = false
				end
				if not v158 then
					continue
				end
				local v159 = v157.t
				local v160
				if type(v159) == "number" and (v159 == v159 and v159 > (-1 / 0)) then
					v160 = v159 < (1 / 0)
				else
					v160 = false
				end
				if not v160 or (p148 - 1e-6 > v159 or v159 > v150 + 1e-6) then
					continue
				end
				table.insert(v153, v159)
			end
			for _, v161 in p147.shots or {} do
				local v162 = v161.t
				local v163
				if type(v162) == "number" and (v162 == v162 and v162 > (-1 / 0)) then
					v163 = v162 < (1 / 0)
				else
					v163 = false
				end
				if not v163 or (p148 - 1e-6 > v162 or v162 > v150 + 1e-6) then
					continue
				end
				table.insert(v153, v162)
			end
			return v_u_131(v153, p148, p149, v_u_13.ARBITER_S)
		end
	end
	return false
end
local function v_u_179(p165, p166) -- name: bleedRuns
	-- upvalues: (copy) v_u_2
	local v167 = {}
	local v168 = 0
	local v169 = p165.standAt
	local v170
	if type(v169) == "number" and (v169 == v169 and v169 > (-1 / 0)) then
		v170 = v169 < (1 / 0)
	else
		v170 = false
	end
	local v171 = not v170 and (-1 / 0) or v169
	for _, v172 in p165.onKiller do
		local v173 = v172.setup
		if v172.by ~= p165.victim or (not v173 or (v172.kind == "execute" or v171 >= v172.t)) then
			continue
		end
		local v174 = v_u_2.bleedOf(p166, v173.kind, v173.class)
		if not v174 then
			continue
		end
		v168 = v174.perS
		local v175 = v172.t
		local v176 = v172.t + v174.seconds
		local v177 = v167[#v167]
		if v177 and v175 <= v177[2] then
			local v178 = v177[2]
			v177[2] = math.max(v178, v176)
		else
			table.insert(v167, { v175, v176 })
		end
	end
	return v167, v168
end
function v_u_13.bleedGain(p180, p181) -- name: bleedGain
	-- upvalues: (copy) v_u_179, (copy) v_u_61, (copy) v_u_12, (copy) v_u_15, (copy) v_u_145, (copy) v_u_2
	local v182 = p180.at
	local v183
	if type(v182) == "number" and (v182 == v182 and v182 > (-1 / 0)) then
		v183 = v182 < (1 / 0)
	else
		v183 = false
	end
	if not v183 or (p180.role == "baker" or p180.role == "scavenger") then
		return 0
	end
	local v184 = p180.otherBleed
	local v185
	if type(v184) == "number" and (v184 == v184 and v184 > (-1 / 0)) then
		v185 = v184 < (1 / 0)
	else
		v185 = false
	end
	if (not v185 and 0 or v184) > 0 then
		return 0
	end
	local v186
	if type(p181) == "number" and (p181 == p181 and p181 > (-1 / 0)) then
		v186 = p181 < (1 / 0)
	else
		v186 = false
	end
	if not v186 then
		p181 = v182
	end
	local v187 = math.min(v182, p181)
	local v188, v189 = v_u_179(p180, v_u_61(p180.role, v_u_12.level(p180.level)))
	local v190 = 0
	for _, v191 in v188 do
		local v192 = v191[1]
		local v193 = p180.fullAt
		local v194 = math.max(v192, v193)
		local v195 = v191[2]
		local v196 = math.min(v195, v187)
		if v_u_15 >= v196 - v194 or not v_u_145(p180, v191[1], v196) then
			continue
		end
		v190 = v190 + v_u_2.taken(v189 * (v196 - v194 - v_u_15), "bleed")
	end
	return v190
end
function v_u_13.falconOwn(p197) -- name: falconOwn
	local v198 = 0
	for _, v199 in p197.onKiller do
		if v199.by ~= p197.victim or (v199.kind ~= "falcon" or v199.t <= p197.fullAt) then
			continue
		end
		local v200 = 0
		local v201 = v199.applied
		local v202
		if type(v201) == "number" and (v201 == v201 and v201 > (-1 / 0)) then
			v202 = v201 < (1 / 0)
		else
			v202 = false
		end
		v198 = v198 + math.max(v200, not v202 and 0 or v201)
	end
	return v198
end
local function v_u_219(p203) -- name: samples
	-- upvalues: (copy) v_u_146
	local v204 = {}
	for _, v205 in p203.onKiller do
		local v206
		if v205.by == p203.victim then
			local v207
			if v_u_146[v205.kind] == true then
				v207 = v205.quake ~= true
			else
				v207 = false
			end
			if v207 then
				v206 = v205.distance
				local v208
				if type(v206) == "number" and (v206 == v206 and v206 > (-1 / 0)) then
					v208 = v206 < (1 / 0)
				else
					v208 = false
				end
				if not v208 then
					local v209 = v205.setup
					if v209 then
						v206 = v209.distance
					else
						v206 = nil
					end
				end
				local v210
				if type(v206) == "number" and (v206 == v206 and v206 > (-1 / 0)) then
					v210 = v206 < (1 / 0)
				else
					v210 = false
				end
				if not v210 or v206 < 0 then
					v206 = nil
				end
			else
				v206 = nil
			end
		else
			v206 = nil
		end
		if not v206 then
			continue
		end
		local v211 = { v205.t, v206 }
		table.insert(v204, v211)
	end
	for _, v212 in p203.onVictim do
		local v213
		if v212.by == p203.killer then
			local v214
			if v_u_146[v212.kind] == true then
				v214 = v212.quake ~= true
			else
				v214 = false
			end
			if v214 then
				v213 = v212.distance
				local v215
				if type(v213) == "number" and (v213 == v213 and v213 > (-1 / 0)) then
					v215 = v213 < (1 / 0)
				else
					v215 = false
				end
				if not v215 then
					local v216 = v212.setup
					if v216 then
						v213 = v216.distance
					else
						v213 = nil
					end
				end
				local v217
				if type(v213) == "number" and (v213 == v213 and v213 > (-1 / 0)) then
					v217 = v213 < (1 / 0)
				else
					v217 = false
				end
				if not v217 or v213 < 0 then
					v213 = nil
				end
			else
				v213 = nil
			end
		else
			v213 = nil
		end
		if not v213 then
			continue
		end
		local v218 = { v212.t, v213 }
		table.insert(v204, v218)
	end
	return v204
end
local function v_u_232(p220, p221, p222) -- name: inReach
	-- upvalues: (copy) v_u_13, (copy) v_u_7
	local v223 = v_u_13.REACH
	local v224 = v_u_7.rangeStuds - v223.slack - v223.drift * v223.step / 2
	if #p220 == 0 then
		return false
	else
		while true do
			local v225 = (1 / 0)
			for _, v226 in p220 do
				local v227 = v226[2]
				local v228 = v223.drift
				local v229 = p221 - v226[1]
				local v230 = v227 + v228 * math.abs(v229)
				if v230 >= v225 then
					continue
				end
				v225 = v230
			end
			if v224 < v225 then
				return false
			end
			if p222 <= p221 then
				return true
			end
			local v231 = p221 + v223.step
			p221 = math.min(p222, v231)
		end
	end
end
v_u_13.STAY_S = (v_u_7.strikes - 1) * v_u_7.gapS - v_u_13.FRAME_S
v_u_13.UNDYING_S = v11.heart.undyingS
function v_u_13.strikeBy(p233, p234) -- name: strikeBy
	-- upvalues: (copy) v_u_7, (copy) v_u_13
	local v235 = v_u_7.gapS
	return v_u_7.fly.maxS + p234 * v235 + (p233 - 1) * (p234 + 1) * v235 + v_u_13.FRAME_S
end
function v_u_13.falconGain(p236) -- name: falconGain
	-- upvalues: (copy) v_u_13, (copy) v_u_12, (copy) v_u_7, (copy) v_u_68, (copy) v_u_6, (copy) v_u_219, (copy) v_u_232, (copy) v_u_145, (copy) v_u_164
	local v237 = p236.at
	local v238
	if type(v237) == "number" and (v237 == v237 and v237 > (-1 / 0)) then
		v238 = v237 < (1 / 0)
	else
		v238 = false
	end
	if not v238 or (p236.role == "baker" or (p236.role == "scavenger" or (p236.lost == true or not v_u_13.BOUND))) then
		return 0
	end
	local v239 = p236.role
	local v240 = v_u_12.level(p236.level)
	local v241 = v_u_12.perks(v239, v240)
	local v242 = v241.falcon
	if type(v242) ~= "number" or v242 <= 0 then
		return 0
	end
	local v243 = v_u_7.strikes
	local v244 = math.floor(v243)
	local v245 = math.max(1, v244)
	local v246 = p236.fullAt
	local v247 = p236.standAt
	local v248
	if type(v247) == "number" and (v247 == v247 and v247 > (-1 / 0)) then
		v248 = v247 < (1 / 0)
	else
		v248 = false
	end
	local v249 = (not v248 and (-1 / 0) or v247) + v_u_13.UNDYING_S
	local v250 = math.max(v246, v249)
	local v251 = v_u_7.rangeStuds - v_u_13.REACH.slack
	local v252 = {}
	for _, v253 in p236.onKiller do
		if v253.by ~= p236.victim or v253.kind ~= "arrow" then
			continue
		end
		local v254 = v253.t
		local v255
		if type(v254) == "number" and (v254 == v254 and v254 > (-1 / 0)) then
			v255 = v254 < (1 / 0)
		else
			v255 = false
		end
		if not v255 then
			continue
		end
		local v256 = v253.setup
		local v257
		if v256 then
			local v258 = v_u_68
			local v259 = v241.sharp
			local v260
			if v259 == nil then
				v260 = nil
			else
				local v261 = v259.start
				local v262 = v256.kills
				local v263
				if type(v262) == "number" and (v262 == v262 and v262 > (-1 / 0)) then
					v263 = v262 < (1 / 0)
				else
					v263 = false
				end
				local v264 = v261 + math.floor(not v263 and 0 or v262)
				local v265 = v259.max
				local v266 = math.max(0, v265)
				v260 = math.clamp(v264, 0, v266)
			end
			local v267 = v258(v256, v241, v260)
			local v268 = v253.factor
			local v269
			if type(v268) == "number" and (v268 == v268 and v268 > (-1 / 0)) then
				v269 = v268 < (1 / 0)
			else
				v269 = false
			end
			local v270 = v267 * (not v269 and 0 or v268)
			local v271 = v253.cap
			local v272
			if type(v271) == "number" and (v271 == v271 and v271 > (-1 / 0)) then
				v272 = v271 < (1 / 0)
			else
				v272 = false
			end
			local v273 = math.min(v270, not v272 and 0 or v271)
			v257 = v_u_6.owed(v273, v242)
		else
			v257 = nil
		end
		if v257 ~= nil and v257 <= 0 then
			continue
		end
		local v274 = v253.distance
		local v275
		if type(v274) == "number" and (v274 == v274 and v274 > (-1 / 0)) then
			v275 = v274 < (1 / 0)
		else
			v275 = false
		end
		if not v275 then
			local v276 = v253.setup
			if v276 then
				v274 = v276.distance
			else
				v274 = nil
			end
		end
		local v277
		if type(v274) == "number" and (v274 == v274 and v274 > (-1 / 0)) then
			v277 = v274 < (1 / 0)
		else
			v277 = false
		end
		if not v277 or v274 < 0 then
			v274 = nil
		end
		local v278 = {
			["t"] = nil,
			["on"] = nil,
			["owed"] = nil,
			["sure"] = nil,
			["n"] = nil,
			["studs"] = nil,
			["place"] = 0,
			["t"] = v253.t,
			["on"] = p236.killer,
			["owed"] = v257
		}
		local v279
		if v257 == nil or v274 == nil then
			v279 = false
		else
			v279 = v274 <= v251
		end
		v278.sure = v279
		v278.n = #v252 + 1
		v278.studs = v274
		table.insert(v252, v278)
	end
	for _, v280 in p236.shots or {} do
		if v280.on == p236.killer then
			continue
		end
		local v281 = v280.t
		local v282
		if type(v281) == "number" and (v281 == v281 and v281 > (-1 / 0)) then
			v282 = v281 < (1 / 0)
		else
			v282 = false
		end
		if not v282 then
			continue
		end
		local v283 = v280.studs
		local v284
		if type(v283) == "number" and (v283 == v283 and v283 > (-1 / 0)) then
			v284 = v283 < (1 / 0)
		else
			v284 = false
		end
		local v285
		if v284 then
			v285 = v280.studs
		else
			v285 = nil
		end
		local v286 = {
			["t"] = nil,
			["on"] = nil,
			["owed"] = nil,
			["sure"] = false,
			["n"] = nil,
			["studs"] = nil,
			["place"] = 0,
			["t"] = v280.t,
			["on"] = v280.on,
			["n"] = #v252 + 1,
			["studs"] = v285
		}
		table.insert(v252, v286)
	end
	table.sort(v252, function(p287, p288)
		if p287.t == p288.t then
			return p287.n < p288.n
		else
			return p287.t < p288.t
		end
	end)
	local v289 = v_u_13.REACH
	local v290 = {}
	for v291, v292 in v252 do
		v292.place = v291
		local v293 = v290[v292.on]
		local v294
		if v293 then
			v294 = v293.studs
		else
			v294 = v293
		end
		local v295 = v292.studs
		if v292.on ~= p236.killer and (v293 and (v294 and (v295 and (v292.t - v293.t < v_u_13.STAY_S and (v294 + v295 + v289.drift * (v292.t - v293.t)) / 2 + v289.slack <= v_u_7.rangeStuds)))) then
			v292.place = v293.place
		end
		v290[v292.on] = v292
	end
	local v296 = #v252
	local v297 = table.create(v296, 0)
	local v298 = true
	while v298 do
		v298 = false
		for v299, v300 in v252 do
			local v301 = v300.t + v_u_13.strikeBy(v245, v297[v299])
			local v302 = {}
			local v303 = 0
			for v304, v305 in v252 do
				if v305.on == v300.on or (v302[v305.place] or (v305.t > v301 or v305.t + v_u_13.strikeBy(v245, v297[v304]) < v300.t)) then
					continue
				end
				v302[v305.place] = true
				v303 = v303 + 1
			end
			if v297[v299] >= v303 then
				break
			end
			v297[v299] = v303
			v298 = true
		end
	end
	local v306 = nil
	local v307 = {}
	for v308, v309 in v252 do
		if v309.on ~= p236.killer then
			continue
		end
		if v306 == nil or v309.t > v252[v306].t + v_u_13.strikeBy(v245, v297[v306]) then
			table.insert(v307, { v308 })
		else
			local v310 = v307[#v307]
			table.insert(v310, v308)
		end
		v306 = v308
	end
	local v311 = v_u_219(p236)
	local v312 = 0
	for _, v313 in v307 do
		local v314 = v313[#v313]
		local v315 = 0
		while v315 < v245 and v252[v314].t + v_u_13.strikeBy(v315 + 1, v297[v314]) <= v237 do
			v315 = v315 + 1
		end
		if v315 <= 0 then
			break
		end
		local v316 = v252[v314].t + v_u_13.strikeBy(v315, v297[v314])
		for v317, v318 in v313 do
			local v319 = v252[v318]
			if not v319.sure or (v250 >= v319.t or not (v_u_232(v311, v319.t, v316) and (v_u_145(p236, v319.t, v316) and v_u_164(p236, v319.t, v316)))) then
				continue
			end
			local v320 = 0
			for v321 = v317, #v313 do
				local v322 = v252[v313[v321]]
				if not v322.sure or v250 >= v322.t then
					continue
				end
				v320 = v320 + v322.owed
			end
			v312 = v312 + v320 * v315 / v245
		end
	end
	return v312
end
local function v_u_333(p323) -- name: bleedTerm
	-- upvalues: (copy) v_u_13, (copy) v_u_12
	local v324 = v_u_13.bleedLost(p323)
	local v325 = p323.role
	local v326 = v_u_12.level(p323.level)
	if v_u_12.perks(v325, v326).bleed == nil then
		return -v324
	end
	local v327 = v_u_13.bleedGain(p323)
	local v328 = 0
	local v329 = p323.ownBleed
	local v330
	if type(v329) == "number" and (v329 == v329 and v329 > (-1 / 0)) then
		v330 = v329 < (1 / 0)
	else
		v330 = false
	end
	local v331 = v327 - math.max(v328, not v330 and 0 or v329)
	if v324 <= 0 then
		return math.max(0, v331)
	end
	local v332 = -v324
	return math.max(v331, v332)
end
function v_u_13.counter(p334) -- name: counter
	-- upvalues: (copy) v_u_12, (copy) v_u_4, (copy) v_u_13, (copy) v_u_16, (copy) v_u_68, (copy) v_u_333
	local v335 = p334.role
	if v335 == "scavenger" then
		return 0, 0, nil
	end
	local v336 = v_u_12.level(p334.level)
	if v335 == "baker" then
		local v337 = p334.offsets
		local v338
		if v337 then
			local v339 = v337[v336]
			local v340
			if type(v339) == "number" and (v339 == v339 and v339 > (-1 / 0)) then
				v340 = v339 < (1 / 0)
			else
				v340 = false
			end
			v338 = not v340 and 0 or v339
		else
			v338 = 0
		end
		return math.max(0, v338), 0, nil
	end
	local v341 = v_u_12.perks(v335, v336)
	local v342 = v_u_4.threshold(v341)
	local v343 = 0
	local v344 = p334.ownBleed
	local v345
	if type(v344) == "number" and (v344 == v344 and v344 > (-1 / 0)) then
		v345 = v344 < (1 / 0)
	else
		v345 = false
	end
	local v346 = math.max(v343, not v345 and 0 or v344) + v_u_13.falconOwn(p334)
	local v347 = p334.at
	local v348
	if type(v347) == "number" and (v347 == v347 and v347 > (-1 / 0)) then
		v348 = v347 < (1 / 0)
	else
		v348 = false
	end
	local v349 = nil
	local v350 = 0
	local v351 = 0
	for _, v352 in p334.onKiller do
		local v353 = v352.setup
		if v352.by ~= p334.victim or (not v353 or (v352.t <= p334.fullAt or v352.kind == "execute")) then
			continue
		end
		local v354 = v352.health
		if v349 == nil then
			local v355
			if type(v354) == "number" and (v354 == v354 and v354 > (-1 / 0)) then
				v355 = v354 < (1 / 0)
			else
				v355 = false
			end
			if v355 then
				local v356 = not v348 and 0 or v_u_13.bleedGain(p334, v352.t)
				local v357 = v354 - v351 - v356 + v346
				v349 = v357 <= 1e-6 and "fall" or (v342 > 0 and (v_u_16[v352.kind] == true and (v352.quake ~= true and v_u_4.marked(v342, v357))) and "execute" or v349)
			end
		end
		local v358 = v_u_68
		local v359 = v341.sharp
		local v360
		if v359 == nil then
			v360 = nil
		else
			local v361 = v359.start
			local v362 = v353.kills
			local v363
			if type(v362) == "number" and (v362 == v362 and v362 > (-1 / 0)) then
				v363 = v362 < (1 / 0)
			else
				v363 = false
			end
			local v364 = v361 + math.floor(not v363 and 0 or v362)
			local v365 = v359.max
			local v366 = math.max(0, v365)
			v360 = math.clamp(v364, 0, v366)
		end
		local v367 = v358(v353, v341, v360)
		local v368 = v352.raw
		local v369
		if type(v368) == "number" and (v368 == v368 and v368 > (-1 / 0)) then
			v369 = v368 < (1 / 0)
		else
			v369 = false
		end
		local v370 = not v369 and 0 or v368
		local v371 = v367 - v370
		if math.abs(v371) > 1e-6 then
			v350 = v350 + 1
		end
		local v372 = v367 - v370
		local v373 = v352.factor
		local v374
		if type(v373) == "number" and (v373 == v373 and v373 > (-1 / 0)) then
			v374 = v373 < (1 / 0)
		else
			v374 = false
		end
		local v375 = v372 * (not v374 and 0 or v373)
		if v375 > 0 then
			local v376 = 0
			local v377 = 0
			local v378 = v352.shield
			local v379
			if type(v378) == "number" and (v378 == v378 and v378 > (-1 / 0)) then
				v379 = v378 < (1 / 0)
			else
				v379 = false
			end
			local v380 = v375 - math.max(v377, not v379 and 0 or v378)
			v375 = math.max(v376, v380)
		end
		v351 = v351 + v375
	end
	local v381 = v351 + v_u_333(p334) + (v_u_13.falconGain(p334) - v_u_13.falconOwn(p334))
	return math.max(0, v381), v350, v349
end
local function v_u_392(p382) -- name: ownLoss
	-- upvalues: (copy) v_u_12
	local v383 = p382.role ~= "baker" and p382.offsets
	if v383 then
		local v384 = v383[0]
		local v385
		if type(v384) == "number" and (v384 == v384 and v384 > (-1 / 0)) then
			v385 = v384 < (1 / 0)
		else
			v385 = false
		end
		if (not v385 and 0 or v384) < -0.5 then
			return true
		end
	end
	local v386 = p382.victimRole
	if v386 ~= nil and v386 ~= "" then
		local v387 = p382.victimKills
		local v388
		if type(v387) == "number" and (v387 == v387 and v387 > (-1 / 0)) then
			v388 = v387 < (1 / 0)
		else
			v388 = false
		end
		if (not v388 and 0 or v387) >= 1 then
			local v389 = v_u_12.perks(v386, p382.victimLevel).killHeal or 0
			local v390 = p382.role
			local v391 = v_u_12.level(p382.level)
			return (v_u_12.perks(v390, v391).killHeal or 0) < v389
		end
	end
	return false
end
function v_u_13.facts(p393) -- name: facts
	-- upvalues: (copy) v_u_12, (copy) v_u_13, (copy) v_u_392
	local v394 = v_u_12.level(p393.level)
	local v395 = v_u_13.edge(p393) + 1e-6
	local v396 = math.floor(v395)
	if p393.dead == true then
		return {
			["role"] = nil,
			["level"] = nil,
			["hp"] = 0,
			["bot"] = nil,
			["edge"] = nil,
			["extra"] = 0,
			["hits"] = 0,
			["over"] = 0,
			["won"] = false,
			["dead"] = true,
			["role"] = p393.role,
			["level"] = v394,
			["bot"] = p393.bot,
			["edge"] = math.max(0, v396)
		}
	end
	local v397 = 0
	local v398 = p393.hp
	local v399
	if type(v398) == "number" and (v398 == v398 and v398 > (-1 / 0)) then
		v399 = v398 < (1 / 0)
	else
		v399 = false
	end
	local v400 = math.max(v397, not v399 and 0 or v398)
	local v401 = v400 + 0.5
	local v402 = math.floor(v401)
	local v403 = math.max(1, v402)
	local v404, v405, v406 = v_u_13.counter(p393)
	local v407 = v_u_392(p393)
	local v408 = 0
	local v409 = p393.over
	local v410
	if type(v409) == "number" and (v409 == v409 and v409 > (-1 / 0)) then
		v410 = v409 < (1 / 0)
	else
		v410 = false
	end
	local v411 = math.max(v408, not v410 and 0 or v409)
	local v412 = v411 + 0.5
	local v413 = math.floor(v412)
	local v414 = false
	local v415 = v404 + 0.5
	local v416 = math.floor(v415)
	local v417
	if p393.lost == true then
		v417 = 0
		v405 = 0
	elseif p393.role == "baker" then
		v414 = not v407
		if v414 then
			if v411 + 1e-6 < v404 then
				v414 = v404 > 0
			else
				v414 = false
			end
		end
		if v414 then
			local v418 = v413 + 1
			v417 = math.max(v416, v418)
		else
			v417 = math.min(v416, v413)
		end
	elseif p393.role == "scavenger" then
		v417 = 0
	else
		v414 = not v407
		if v414 then
			if p393.heart == true then
				v414 = false
			elseif v406 == nil then
				if v404 > 0 then
					v414 = v400 - 1e-6 <= v404
				else
					v414 = false
				end
			else
				v414 = true
			end
		end
		if v414 then
			v417 = math.max(v416, v403)
		else
			local v419 = v403 - 1
			v417 = math.min(v416, v419)
		end
	end
	return {
		["role"] = p393.role,
		["level"] = v394,
		["hp"] = v403,
		["bot"] = p393.bot,
		["edge"] = math.max(0, v396),
		["extra"] = math.max(0, v417),
		["hits"] = v405,
		["over"] = p393.role ~= "baker" and 0 or math.max(0, v413),
		["won"] = v414,
		["executed"] = v414 and v406 == "execute" and true or nil
	}
end
function v_u_13.bare(p420, p421, p422, p423) -- name: bare
	-- upvalues: (copy) v_u_12
	local v424
	if type(p423) == "number" and (p423 == p423 and p423 > (-1 / 0)) then
		v424 = p423 < (1 / 0)
	else
		v424 = false
	end
	local v425 = not v424 and 0 or p423
	local v426 = v425 > 0
	local v427 = {
		["role"] = nil,
		["level"] = nil,
		["hp"] = nil,
		["bot"] = nil,
		["edge"] = 0,
		["extra"] = 0,
		["hits"] = 0,
		["over"] = 0,
		["won"] = false,
		["dead"] = nil,
		["role"] = p420,
		["level"] = v_u_12.level(p421)
	}
	local v428
	if v426 then
		local v429 = v425 + 0.5
		local v430 = math.floor(v429)
		v428 = math.max(1, v430)
	else
		v428 = 0
	end
	v427.hp = v428
	v427.bot = p422
	v427.dead = not v426 and true or nil
	return v427
end
function v_u_13.line(p431, p432) -- name: line
	return p431.won and "win" or ((p431.bot or p431.edge < 1) and ((p431.dead == true or p431.hp > p432) and "plain" or "near") or "edge")
end
return table.freeze(v_u_13)