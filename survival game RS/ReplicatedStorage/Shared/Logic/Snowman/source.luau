local v_u_1 = require("../Config/Snowman")
local v_u_2 = require("./Projectile")
local v_u_3 = {}
local v_u_4 = v_u_1.grow
local v_u_5 = v_u_1.throw
local v_u_6 = v_u_1.follow
local v_u_7 = v_u_1.volley
function v_u_3.scaleAt(p8) -- name: scaleAt
	-- upvalues: (copy) v_u_4
	local v9
	if type(p8) == "number" then
		local v10
		if p8 == p8 and p8 > (-1 / 0) then
			v10 = p8 < (1 / 0)
		else
			v10 = false
		end
		v9 = not v10 and 0 or math.floor(p8)
	else
		v9 = 0
	end
	local v11 = v_u_4.capKills
	local v12 = math.clamp(v9, 0, v11)
	if v12 <= 0 then
		return 1
	end
	local v13 = v_u_4.scales
	local v14 = #v_u_4.scales
	return v13[math.min(v12, v14)] or 1
end
function v_u_3.stacked(p15) -- name: stacked
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	local v16
	if type(p15) == "number" then
		local v17
		if p15 == p15 and p15 > (-1 / 0) then
			v17 = p15 < (1 / 0)
		else
			v17 = false
		end
		v16 = not v17 and 0 or math.floor(p15)
	else
		v16 = 0
	end
	local v18 = v_u_4.capKills
	return math.clamp(v16, 0, v18) >= v_u_1.stackFrom
end
function v_u_3.pieces(p19) -- name: pieces
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	local v20
	if type(p19) == "number" then
		local v21
		if p19 == p19 and p19 > (-1 / 0) then
			v21 = p19 < (1 / 0)
		else
			v21 = false
		end
		v20 = not v21 and 0 or math.floor(p19)
	else
		v20 = 0
	end
	local v22 = v_u_4.capKills
	local v23 = math.clamp(v20, 0, v22)
	local v24 = {}
	for v25, v26 in v_u_1.pieces do
		local v27
		if v26.from <= v23 then
			v27 = v26.to == nil and true or v23 <= v26.to
		else
			v27 = false
		end
		v24[v25] = v27
	end
	return v24
end
function v_u_3.stats(p28, p29, p30) -- name: stats
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_5, (copy) v_u_3
	local v31
	if type(p28) == "number" then
		local v32
		if p28 == p28 and p28 > (-1 / 0) then
			v32 = p28 < (1 / 0)
		else
			v32 = false
		end
		v31 = not v32 and 0 or math.floor(p28)
	else
		v31 = 0
	end
	local v33 = v_u_4.capKills
	local v34 = math.clamp(v31, 0, v33)
	if type(p29) == "number" then
		local v35
		if p29 == p29 and p29 > (-1 / 0) then
			v35 = p29 < (1 / 0)
		else
			v35 = false
		end
		if v35 and p29 > 0 then
			if type(p30) ~= "number" then
				p30 = v_u_5.damage
				return {
					["kills"] = v34,
					["maxHealth"] = p29 + v_u_4.hp * v34,
					["damage"] = p30 + v_u_4.damage * v34,
					["scale"] = v_u_3.scaleAt(v34),
					["stacked"] = v_u_3.stacked(v34)
				}
			end
		else
			p29 = v_u_1.health
			if type(p30) ~= "number" then
				p30 = v_u_5.damage
				return {
					["kills"] = v34,
					["maxHealth"] = p29 + v_u_4.hp * v34,
					["damage"] = p30 + v_u_4.damage * v34,
					["scale"] = v_u_3.scaleAt(v34),
					["stacked"] = v_u_3.stacked(v34)
				}
			end
		end
	else
		p29 = v_u_1.health
		if type(p30) ~= "number" then
			p30 = v_u_5.damage
			return {
				["kills"] = v34,
				["maxHealth"] = p29 + v_u_4.hp * v34,
				["damage"] = p30 + v_u_4.damage * v34,
				["scale"] = v_u_3.scaleAt(v34),
				["stacked"] = v_u_3.stacked(v34)
			}
		end
	end
	local v36
	if p30 == p30 and p30 > (-1 / 0) then
		v36 = p30 < (1 / 0)
	else
		v36 = false
	end
	if v36 and p30 >= 0 then
		return {
			["kills"] = v34,
			["maxHealth"] = p29 + v_u_4.hp * v34,
			["damage"] = p30 + v_u_4.damage * v34,
			["scale"] = v_u_3.scaleAt(v34),
			["stacked"] = v_u_3.stacked(v34)
		}
	end
	p30 = v_u_5.damage
	return {
		["kills"] = v34,
		["maxHealth"] = p29 + v_u_4.hp * v34,
		["damage"] = p30 + v_u_4.damage * v34,
		["scale"] = v_u_3.scaleAt(v34),
		["stacked"] = v_u_3.stacked(v34)
	}
end
function v_u_3.hurt(p37, p38) -- name: hurt
	local v39
	if p37 == p37 and p37 > (-1 / 0) then
		v39 = p37 < (1 / 0)
	else
		v39 = false
	end
	if not v39 or p37 <= 0 then
		return 0, 0, false
	end
	if type(p38) == "number" then
		local v40
		if p38 == p38 and p38 > (-1 / 0) then
			v40 = p38 < (1 / 0)
		else
			v40 = false
		end
		if v40 and p38 > 0 then
			local v41 = math.min(p37, p38)
			local v42 = p37 - v41
			if v42 <= 1e-6 then
				return 0, v41, true
			else
				return v42, v41, false
			end
		end
	end
	return p37, 0, false
end
function v_u_3.followPoint(p43, p44, p45, p46) -- name: followPoint
	-- upvalues: (copy) v_u_6
	local v47 = p45 * p45 + p46 * p46
	local v48 = math.sqrt(v47)
	local v49 = 0
	local v50 = -1
	local v51
	if v48 == v48 and v48 > (-1 / 0) then
		v51 = v48 < (1 / 0)
	else
		v51 = false
	end
	if v51 and v48 > 1e-6 then
		v49 = p45 / v48
		v50 = p46 / v48
	end
	local v52 = -v50
	return p43 - v49 * v_u_6.back - v52 * v_u_6.left, p44 - v50 * v_u_6.back - v49 * v_u_6.left
end
function v_u_3.follow(p53, p54, p55, p56, p57, p58, p59, p60) -- name: follow
	-- upvalues: (copy) v_u_6
	local v61 = p59 - p54
	local v62 = p60 - p55
	local v63 = v61 * v61 + v62 * v62
	local v64 = math.sqrt(v63)
	local v65
	if p56 == p56 and p56 > (-1 / 0) then
		v65 = p56 < (1 / 0)
	else
		v65 = false
	end
	if v65 then
		v65 = v_u_6.movingSpeed < p56
	end
	if not p53.walking then
		if v_u_6.tooNearStuds <= v64 and v64 <= v_u_6.slackStuds then
			return p59, p60
		end
		p53.walking = true
	end
	local v66, v67
	if v64 > 1e-6 then
		v66 = v61 / v64
		v67 = v62 / v64
	else
		local v68 = p57 * p57 + p58 * p58
		local v69 = math.sqrt(v68)
		local v70
		if v69 == v69 and v69 > (-1 / 0) then
			v70 = v69 < (1 / 0)
		else
			v70 = false
		end
		if v70 and v69 > 1e-6 then
			v66 = -p57 / v69
			v67 = -p58 / v69
		else
			v66 = 0
			v67 = 1
		end
	end
	local v71, v72
	if v64 < v_u_6.tooNearStuds then
		local v73 = p57 * p57 + p58 * p58
		local v74 = math.sqrt(v73)
		if v65 then
			local v75
			if v74 == v74 and v74 > (-1 / 0) then
				v75 = v74 < (1 / 0)
			else
				v75 = false
			end
			if v75 and v74 > 1e-6 then
				v71 = p57 / v74
				local v76 = p58 / v74
				if v66 * v71 + v67 * v76 > 0.3 then
					v72 = -v76
					if v66 * v72 + v67 * v71 < 0 then
						v72 = -v72
						v71 = -v71
					end
				else
					v71 = v67
					v72 = v66
				end
			else
				v71 = v67
				v72 = v66
			end
		else
			v71 = v67
			v72 = v66
		end
	else
		v71 = v67
		v72 = v66
	end
	local v77 = p54 + v72 * v_u_6.restStuds
	local v78 = p55 + v71 * v_u_6.restStuds
	local v79 = v77 - p59
	local v80 = v78 - p60
	local v81 = v79 * v79 + v80 * v80
	if math.sqrt(v81) > v_u_6.arriveStuds or v65 then
		return v77, v78
	end
	p53.walking = false
	return p59, p60
end
function v_u_3.around(p82, p83, p84, p85, p86, p87) -- name: around
	-- upvalues: (copy) v_u_6
	local v88 = p84 - p82
	local v89 = p85 - p83
	local v90 = v88 * v88 + v89 * v89
	if v90 <= 1e-6 then
		return p84, p85
	end
	local v91 = ((p86 - p82) * v88 + (p87 - p83) * v89) / v90
	local v92 = math.clamp(v91, 0, 1)
	local v93 = p82 + v88 * v92
	local v94 = p83 + v89 * v92
	local v95 = v93 - p86
	local v96 = v94 - p87
	local v97 = v95 * v95 + v96 * v96
	local v98 = math.sqrt(v97)
	if v_u_6.clearStuds <= v98 or (v92 <= 0 or v92 >= 1) then
		return p84, p85
	end
	local v99, v100
	if v98 > 1e-6 then
		v99 = v95 / v98
		v100 = v96 / v98
	else
		local v101 = math.sqrt(v90)
		v99 = -v89 / v101
		v100 = v88 / v101
	end
	local v102 = v_u_6.clearStuds + 1
	local v103 = v_u_6.tooNearStuds
	local v104 = math.max(v102, v103)
	return p86 + v99 * v104, p87 + v100 * v104
end
function v_u_3.toward(p105, p106, p107, p108, p109) -- name: toward
	local v110 = p107 - p105
	local v111 = p108 - p106
	local v112 = v110 * v110 + v111 * v111
	local v113 = math.sqrt(v112)
	if v113 <= p109 or v113 <= 1e-6 then
		return p107, p108, v113
	end
	local v114 = p109 / v113
	return p105 + v110 * v114, p106 + v111 * v114, v113
end
function v_u_3.pick(p115, p116) -- name: pick
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v117 = (1 / 0)
	local v118 = nil
	for _, v119 in p115 do
		if not (v119.fair and v119.sight) then
			continue
		end
		local v120 = v119.hurtAt
		local v121
		if v120 == v120 and v120 > (-1 / 0) then
			v121 = v120 < (1 / 0)
		else
			v121 = false
		end
		if not v121 or (p116 - v119.hurtAt > v_u_1.memoryS or v119.hurtAt > p116 + 1e-6) then
			continue
		end
		local v122 = v119.studs
		local v123
		if v122 == v122 and v122 > (-1 / 0) then
			v123 = v122 < (1 / 0)
		else
			v123 = false
		end
		if not v123 or (v119.studs > v_u_5.range or v119.studs >= v117 and (v119.studs ~= v117 or (v118 == nil or v119.ref >= v118))) then
			continue
		end
		v118 = v119.ref
		v117 = v119.studs
	end
	return v118
end
function v_u_3.hold(p124, p125, p126) -- name: hold
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	if not p125.fair then
		return false
	end
	local v127 = v_u_1.lock.leashStuds
	local v128 = p125.ownerStuds
	local v129
	if v128 == v128 and v128 > (-1 / 0) then
		v129 = v128 < (1 / 0)
	else
		v129 = false
	end
	if not v129 or v127 < p125.ownerStuds then
		return false
	end
	local v130 = p125.buddyStuds
	local v131
	if v130 == v130 and v130 > (-1 / 0) then
		v131 = v130 < (1 / 0)
	else
		v131 = false
	end
	if not v131 or v127 < p125.buddyStuds then
		return false
	end
	if p125.sight then
		local v132 = p125.studs
		local v133
		if v132 == v132 and v132 > (-1 / 0) then
			v133 = v132 < (1 / 0)
		else
			v133 = false
		end
		if v133 and p125.studs <= v_u_5.range then
			p124.seenAt = p126
			return true
		end
	end
	return p126 - p124.seenAt < v_u_1.lock.loseS
end
function v_u_3.releaseAt(p134, p135) -- name: releaseAt
	-- upvalues: (copy) v_u_5
	local v136 = p134 + v_u_5.firstS
	if p135 ~= nil then
		local v137 = p135 + v_u_5.everyS
		v136 = math.max(v136, v137)
	end
	return v136
end
function v_u_3.launch(p138, p139, p140, p141, p142, p143, p144, p145) -- name: launch
	-- upvalues: (copy) v_u_2
	local v146 = p141 - p138
	local v147 = p143 - p140
	local v148 = v146 * v146 + v147 * v147
	local v149 = math.sqrt(v148)
	local v150 = p142 - p139
	if v149 <= 1e-6 then
		return 0, v150 >= 0 and 1 or -1, 0, math.abs(v150) / math.max(p144, 1e-6)
	end
	local v151 = v146 / v149
	local v152 = v147 / v149
	local v153 = v_u_2.pitchFor(v149, v150, p144, p145) or 0.7853981633974483
	local v154 = math.cos(v153)
	local v155 = math.sin(v153)
	local v156 = p144 * v154
	local v157 = v149 / math.max(v156, 1e-6)
	return v151 * v154, v155, v152 * v154, v157
end
function v_u_3.lead(p158, p159, p160, p161, p162, p163, p164, p165, p166, p167, p168) -- name: lead
	-- upvalues: (copy) v_u_3, (copy) v_u_5
	local v169
	if p164 == p164 and p164 > (-1 / 0) then
		v169 = p164 < (1 / 0)
	else
		v169 = false
	end
	local v170 = not v169 and 0 or p164
	local v171
	if p165 == p165 and p165 > (-1 / 0) then
		v171 = p165 < (1 / 0)
	else
		v171 = false
	end
	local v172 = p161
	local v173 = p163
	local v174 = not v171 and 0 or p165
	for _ = 1, 3 do
		local _, _, _, v175 = v_u_3.launch(p158, p159, p160, p161, p162, p163, p167, p168)
		local v176 = p166 + v175
		local v177 = v_u_5.maxFlightS + p166
		local v178 = math.clamp(v176, 0, v177)
		p161 = v172 + v170 * v178
		p163 = v173 + v174 * v178
	end
	return p161, p162, p163
end
function v_u_3.balls(p179) -- name: balls
	-- upvalues: (copy) v_u_4, (copy) v_u_7
	local v180
	if type(p179) == "number" then
		local v181
		if p179 == p179 and p179 > (-1 / 0) then
			v181 = p179 < (1 / 0)
		else
			v181 = false
		end
		v180 = not v181 and 0 or math.floor(p179)
	else
		v180 = 0
	end
	local v182 = v_u_4.capKills
	local v183 = math.clamp(v180, 0, v182)
	local v184 = 1
	for _, v185 in v_u_7.steps do
		if v185.kills > v183 or v184 >= v185.balls then
			continue
		end
		v184 = v185.balls
	end
	return v184
end
function v_u_3.volley(p186) -- name: volley
	local v187
	if type(p186) == "number" then
		local v188
		if p186 == p186 and p186 > (-1 / 0) then
			v188 = p186 < (1 / 0)
		else
			v188 = false
		end
		if v188 then
			local v189 = math.floor(p186)
			v187 = math.clamp(v189, 1, 3)
		else
			v187 = 1
		end
	else
		v187 = 1
	end
	return v187 == 1 and {
		{
			["slot"] = 0,
			["hand"] = 1
		}
	} or (v187 == 2 and {
		{
			["slot"] = -1,
			["hand"] = -1
		},
		{
			["slot"] = 1,
			["hand"] = 1
		}
	} or {
		{
			["slot"] = 0,
			["hand"] = 0
		},
		{
			["slot"] = -1,
			["hand"] = -1
		},
		{
			["slot"] = 1,
			["hand"] = 1
		}
	})
end
function v_u_3.fanAim(p190, p191, p192, p193, p194, p195, p196) -- name: fanAim
	local v197 = p192 - p190
	local v198 = p194 - p191
	local v199 = v197 * v197 + v198 * v198
	local v200 = math.sqrt(v199)
	if p195 ~= 0 then
		local v201
		if p195 == p195 and p195 > (-1 / 0) then
			v201 = p195 < (1 / 0)
		else
			v201 = false
		end
		if v201 then
			local v202
			if p196 == p196 and p196 > (-1 / 0) then
				v202 = p196 < (1 / 0)
			else
				v202 = false
			end
			if v202 then
				local v203
				if v200 == v200 and v200 > (-1 / 0) then
					v203 = v200 < (1 / 0)
				else
					v203 = false
				end
				if v203 and v200 > 1e-6 then
					local v204 = v197 / v200
					return p192 - v198 / v200 * p196 * p195, p193, p194 + v204 * p196 * p195
				end
			end
		end
	end
	return p192, p193, p194
end
function v_u_3.fanHalf(p205) -- name: fanHalf
	-- upvalues: (copy) v_u_7
	local v206
	if type(p205) == "number" then
		local v207
		if p205 == p205 and p205 > (-1 / 0) then
			v207 = p205 < (1 / 0)
		else
			v207 = false
		end
		if v207 then
			local v208 = math.floor(p205)
			v206 = math.clamp(v208, 1, 3)
		else
			v206 = 1
		end
	else
		v206 = 1
	end
	return v_u_7.fanStuds[v206] or 0
end
function v_u_3.teleport(p209, p210, p211, p212) -- name: teleport
	-- upvalues: (copy) v_u_6
	if p212 then
		return "ride"
	end
	local v213
	if p209 == p209 and p209 > (-1 / 0) then
		v213 = p209 < (1 / 0)
	else
		v213 = false
	end
	return (not v213 or v_u_6.teleportStuds < p209) and "far" or (v_u_6.blockedS <= p211 and "blocked" or (v_u_6.stuckS <= p210 and "stuck" or nil))
end
function v_u_3.progress(p214, p215, p216) -- name: progress
	-- upvalues: (copy) v_u_6
	if p215 <= v_u_6.nearStuds then
		p214.best = p215
		p214.since = p216
		return 0
	elseif p215 < p214.best - v_u_6.stuckStuds then
		p214.best = p215
		p214.since = p216
		return 0
	else
		if p215 < p214.best then
			p214.best = p215
		end
		local v217 = p216 - p214.since
		return math.max(0, v217)
	end
end
function v_u_3.mend(p218, p219, p220, p221, p222, p223) -- name: mend
	-- upvalues: (copy) v_u_1
	local v224
	if p218 == p218 and p218 > (-1 / 0) then
		v224 = p218 < (1 / 0)
	else
		v224 = false
	end
	if v224 and p218 > 0 then
		local v225
		if p219 == p219 and p219 > (-1 / 0) then
			v225 = p219 < (1 / 0)
		else
			v225 = false
		end
		if v225 then
			local v226
			if p220 == p220 and p220 > (-1 / 0) then
				v226 = p220 < (1 / 0)
			else
				v226 = false
			end
			if v226 and p220 > 0 then
				local v227
				if p223 == p223 and p223 > (-1 / 0) then
					v227 = p223 < (1 / 0)
				else
					v227 = false
				end
				if v227 and (p223 > 0 and p222 - p221 >= v_u_1.mend.afterS) then
					local v228 = p218 + p220 * p223
					return math.min(p219, v228)
				end
			end
			return p218
		end
	end
	local v229
	if p218 == p218 and p218 > (-1 / 0) then
		v229 = p218 < (1 / 0)
	else
		v229 = false
	end
	return not v229 and 0 or p218
end
function v_u_3.shardAt(p230, p231, p232, p233, p234, p235, p236) -- name: shardAt
	-- upvalues: (copy) v_u_1
	local v237
	if p236 == p236 and p236 > (-1 / 0) then
		v237 = p236 < (1 / 0)
	else
		v237 = false
	end
	local v238 = math.clamp(not v237 and 1 or p236, 0, 1)
	local v239 = v_u_1.shardLook.arc * 4 * v238 * (1 - v238)
	return p230 + (p233 - p230) * v238, p231 + (p234 - p231) * v238 + v239, p232 + (p235 - p232) * v238
end
return v_u_3