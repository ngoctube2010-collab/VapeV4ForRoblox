local v_u_1 = require("./LobbyGarden")
local v_u_2 = require("./LobbyLayout")
local v_u_3 = require("./Projectile")
require("./Rng")
local v_u_26 = {
	["yawOf"] = function(p4, p5) -- name: yawOf
		local v6 = -p4
		local v7 = -p5
		return math.atan2(v6, v7)
	end,
	["inside"] = function(p8, p9, p10) -- name: inside
		for _, v11 in p8.rects do
			local v12
			if v11.x0 - 1e-6 <= p9 and (p9 <= v11.x1 + 1e-6 and v11.z0 - 1e-6 <= p10) then
				v12 = p10 <= v11.z1 + 1e-6
			else
				v12 = false
			end
			if not v12 then
				continue
			end
			return true
		end
		return false
	end,
	["legInside"] = function(p13, p14, p15, p16, p17) -- name: legInside
		-- upvalues: (copy) v_u_26
		local v18 = p16 - p14
		local v19 = p17 - p15
		local v20 = v18 * v18 + v19 * v19
		local v21 = math.sqrt(v20) / 2
		local v22 = math.ceil(v21)
		local v23 = math.max(1, v22)
		for v24 = 0, v23 do
			local v25 = v24 / v23
			if v_u_26.inside(p13, p14 + v18 * v25, p15 + v19 * v25) then
				continue
			end
			return false
		end
		return true
	end
}
local function v_u_43(p27, p28, p29, p30, p31) -- name: crosses
	local v32 = { p30 - p28, p31 - p29 }
	local v33 = { p27.x0, p27.z0 }
	local v34 = { p27.x1, p27.z1 }
	local v35 = { p28, p29 }
	local v36 = 0
	local v37 = 1
	for v38 = 1, 2 do
		local v39 = v32[v38]
		if math.abs(v39) < 1e-12 then
			if v35[v38] >= v33[v38] and v35[v38] <= v34[v38] then
				continue
			end
			return false
		end
		local v40 = (v33[v38] - v35[v38]) / v32[v38]
		local v41 = (v34[v38] - v35[v38]) / v32[v38]
		if v41 >= v40 then
			local v42 = v40
			v40 = v41
			v41 = v42
		end
		v36 = math.max(v36, v41)
		v37 = math.min(v37, v40)
		if v37 >= v36 then
			continue
		end
		return false
	end
	return true
end
function v_u_26.clear(p44, p45, p46, p47, p48) -- name: clear
	-- upvalues: (copy) v_u_43
	if v_u_43(p44.fence, p45, p46, p47, p48) then
		return false
	end
	for _, v49 in p44.blocks do
		if not v_u_43(v49, p45, p46, p47, p48) then
			continue
		end
		return false
	end
	for _, v50 in p44.circles do
		local v51 = v50.x
		local v52 = v50.z
		local v53 = p47 - p45
		local v54 = p48 - p46
		local v55 = v53 * v53 + v54 * v54
		local v56
		if v55 > 0 then
			local v57 = ((v51 - p45) * v53 + (v52 - p46) * v54) / v55
			v56 = math.clamp(v57, 0, 1)
		else
			v56 = 0
		end
		local v58 = p45 + v53 * v56 - v51
		local v59 = p46 + v54 * v56 - v52
		local v60 = v58 * v58 + v59 * v59
		if math.sqrt(v60) >= v50.r then
			continue
		end
		return false
	end
	return true
end
function v_u_26.worldOf(p61, p62) -- name: worldOf
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v63 = p61.fence
	local v64 = p62.fenceGap
	local v65 = v_u_1.compute(p61, "High")
	local v66 = {}
	for _, v67 in v65.trees do
		local v68 = {
			["x"] = v67.x,
			["z"] = v67.z,
			["r"] = p62.treeGap
		}
		table.insert(v66, v68)
	end
	for _, v69 in v65.outcrops do
		local v70 = {
			["x"] = v69.x,
			["z"] = v69.z,
			["r"] = p62.outcropGap
		}
		table.insert(v66, v70)
	end
	local v71 = v_u_2.compute(p61)
	local v72 = v_u_2.structures(v71)
	local v73 = {}
	for _, v74 in v71.billboards do
		for _, v75 in v74.supports do
			table.insert(v72, v75)
		end
	end
	local v76 = p62.blockGap
	for _, v77 in v72 do
		local v78 = v77.at.x - v77.size.x / 2
		local v79 = v77.at.x + v77.size.x / 2
		local v80 = v77.at.z - v77.size.z / 2
		local v81 = v77.at.z + v77.size.z / 2
		if v63.x >= v79 and (v78 >= -v63.x and (v63.z >= v81 and v80 >= -v63.z)) then
			continue
		end
		local v82 = {
			["x0"] = v78 - v76,
			["x1"] = v79 + v76,
			["z0"] = v80 - v76,
			["z1"] = v81 + v76
		}
		table.insert(v73, v82)
	end
	local v83 = {
		["fence"] = {
			["x0"] = -v63.x - v64,
			["x1"] = v63.x + v64,
			["z0"] = -v63.z - v64,
			["z1"] = v63.z + v64
		},
		["circles"] = v66,
		["blocks"] = v73
	}
	return v83
end
function v_u_26.legEnd(p84) -- name: legEnd
	local v85 = p84.tx - p84.fx
	local v86 = p84.tz - p84.fz
	local v87 = v85 * v85 + v86 * v86
	local v88 = math.sqrt(v87)
	if p84.speed <= 0 or v88 < 1e-6 then
		return p84.t0
	else
		return p84.t0 + v88 / p84.speed
	end
end
function v_u_26.positionAt(p89, p90) -- name: positionAt
	local v91 = p89.leg
	local v92 = v91.tx - v91.fx
	local v93 = v91.tz - v91.fz
	local v94 = v92 * v92 + v93 * v93
	local v95 = math.sqrt(v94)
	if v91.speed <= 0 or v95 < 1e-6 then
		return v91.tx, v91.tz, false
	end
	local v96 = (p90 - v91.t0) * v91.speed
	if v96 <= 0 then
		return v91.fx, v91.fz, false
	end
	if v95 <= v96 then
		return v91.tx, v91.tz, false
	end
	local v97 = v96 / v95
	return v91.fx + v92 * v97, v91.fz + v93 * v97, true
end
local function v_u_107(p98, p99) -- name: pickRect
	local v100 = {}
	for _, v101 in p99.rects do
		local v102 = v101.x1 - v101.x0
		local v103 = math.max(0, v102)
		local v104 = v101.z1 - v101.z0
		local v105 = v103 * math.max(0, v104)
		local v106 = math.max(v105, 1e-6)
		table.insert(v100, v106)
	end
	return p99.rects[p98:weighted(v100)]
end
local function v_u_115(p108, p109, p110, p111) -- name: freePoint
	-- upvalues: (copy) v_u_107, (copy) v_u_26
	for _ = 1, p111 do
		local v112 = v_u_107(p108, p109)
		local v113 = p108:range(v112.x0, v112.x1)
		local v114 = p108:range(v112.z0, v112.z1)
		if not v_u_26.clear(p110, v113, v114, v113, v114) then
			continue
		end
		return v113, v114
	end
	return nil, nil
end
local function v_u_131(p116, p117, p118, p119, p120, p121) -- name: wander
	-- upvalues: (copy) v_u_107, (copy) v_u_26
	local v122 = p116.tries
	for v123 = 1, v122 do
		local v124, v125
		if v123 <= v122 / 2 then
			local v126 = p117:range(0, 6.283185307179586)
			local v127 = p117:range(p116.leg[1], p116.leg[2])
			v124 = p120 + math.cos(v126) * v127
			v125 = p121 + math.sin(v126) * v127
		else
			local v128 = v_u_107(p117, p118)
			v124 = p117:range(v128.x0, v128.x1)
			v125 = p117:range(v128.z0, v128.z1)
			local v129 = v124 - p120
			local v130 = v125 - p121
			if v129 * v129 + v130 * v130 < (p116.leg[1] / 2) ^ 2 then
				continue
			end
		end
		if not (v_u_26.inside(p118, v124, v125) and (v_u_26.legInside(p118, p120, p121, v124, v125) and v_u_26.clear(p119, p120, p121, v124, v125))) then
			continue
		end
		return v124, v125
	end
	return nil, nil
end
local function v_u_142(p132, p133, p134, p135) -- name: nearest
	local v136 = p135 * p135
	local v137 = nil
	for _, v138 in p132 do
		local v139 = v138.x - p133
		local v140 = v138.z - p134
		local v141 = v139 * v139 + v140 * v140
		if v141 > v136 then
			continue
		end
		v137 = v138
		v136 = v141
	end
	return v137
end
local function v_u_165(p143, p144, p145, p146, p147, p148, p149, p150) -- name: fleeLeg
	-- upvalues: (copy) v_u_26
	local v151 = p143.startle
	local v152 = p147 - p149.x
	local v153 = p148 - p149.z
	local v154 = v152 * v152 + v153 * v153
	local v155 = math.sqrt(v154)
	if v155 < 1e-6 then
		v152 = 1
		v155 = 1
		v153 = 0
	end
	local v156 = v152 / v155
	local v157 = v153 / v155
	local v158 = p144:range(v151.distance[1], v151.distance[2])
	for _, v159 in v151.turns do
		local v160 = math.rad(v159)
		local v161 = v156 * math.cos(v160) - v157 * math.sin(v160)
		local v162 = v156 * math.sin(v160) + v157 * math.cos(v160)
		local v163 = p147 + v161 * v158
		local v164 = p148 + v162 * v158
		if not (v_u_26.inside(p145, v163, v164) and (v_u_26.legInside(p145, p147, p148, v163, v164) and v_u_26.clear(p146, p147, p148, v163, v164))) then
			continue
		end
		return {
			["fx"] = p147,
			["fz"] = p148,
			["tx"] = v163,
			["tz"] = v164,
			["t0"] = p150,
			["speed"] = v151.speed
		}
	end
	return nil
end
function v_u_26.new(p166, p167, p168, p169, p170) -- name: new
	-- upvalues: (copy) v_u_115
	local v171 = p166.ranges[p167]
	local v172, v173 = v_u_115(p168, v171, p170, 40)
	local v174 = v171.rects[1]
	local v175 = v172 or (v174.x0 + v174.x1) / 2
	local v176 = v173 or (v174.z0 + v174.z1) / 2
	return {
		["index"] = nil,
		["serial"] = 1,
		["mode"] = "graze",
		["leg"] = nil,
		["yaw"] = nil,
		["untilT"] = nil,
		["startledT"] = (-1 / 0),
		["threatX"] = nil,
		["threatZ"] = nil,
		["deadT"] = 0,
		["fall"] = -1,
		["enteredT"] = nil,
		["index"] = p167,
		["leg"] = {
			["fx"] = nil,
			["fz"] = nil,
			["tx"] = nil,
			["tz"] = nil,
			["t0"] = nil,
			["speed"] = 0,
			["fx"] = v175,
			["fz"] = v176,
			["tx"] = v175,
			["tz"] = v176,
			["t0"] = p169
		},
		["yaw"] = p168:range(-3.141592653589793, 3.141592653589793),
		["untilT"] = p169 + p168:range(0.5, p166.graze[2]),
		["threatX"] = v175,
		["threatZ"] = v176,
		["enteredT"] = p169
	}
end
local function v_u_182(p177, p178) -- name: farEdge
	local v179 = {
		{
			p178.z0 - p177.z1,
			p177.x0,
			p177.z0,
			p177.x1,
			p177.z0
		},
		{
			p177.z0 - p178.z1,
			p177.x0,
			p177.z1,
			p177.x1,
			p177.z1
		},
		{
			p178.x0 - p177.x1,
			p177.x0,
			p177.z0,
			p177.x0,
			p177.z1
		},
		{
			p177.x0 - p178.x1,
			p177.x1,
			p177.z0,
			p177.x1,
			p177.z1
		}
	}
	local v180 = v179[1]
	for _, v181 in v179 do
		if v181[1] <= v180[1] then
			continue
		end
		v180 = v181
	end
	return v180[2], v180[3], v180[4], v180[5]
end
local function v_u_209(p183, p184, p185, p186, p187, p188) -- name: respawn
	-- upvalues: (copy) v_u_107, (copy) v_u_182, (copy) v_u_26, (copy) v_u_115
	p183.serial = p183.serial + 1
	p183.enteredT = p185
	p183.startledT = (-1 / 0)
	local v189 = p184.death.enterInset
	for _ = 1, 30 do
		local v190 = v_u_107(p186, p187)
		local v191, v192, v193, v194 = v_u_182(v190, p188.fence)
		local v195 = p186:next()
		local v196 = v191 + (v193 - v191) * v195
		local v197 = v192 + (v194 - v192) * v195
		local v198 = p186:range(v190.x0, v190.x1)
		local v199 = p186:range(v190.z0, v190.z1)
		local v200 = v192 - v194
		local v201
		if math.abs(v200) < 1e-6 then
			local v202 = v199 - v192
			v201 = math.abs(v202)
		else
			local v203 = v198 - v191
			v201 = math.abs(v203)
		end
		if v201 < v189 or not (v_u_26.legInside(p187, v196, v197, v198, v199) and v_u_26.clear(p188, v196, v197, v198, v199)) then
			continue
		end
		p183.mode = "walk"
		p183.leg = {
			["fx"] = v196,
			["fz"] = v197,
			["tx"] = v198,
			["tz"] = v199,
			["t0"] = p185,
			["speed"] = p184.walk
		}
		p183.yaw = v_u_26.yawOf(v198 - v196, v199 - v197)
		return
	end
	local v204, v205 = v_u_115(p186, p187, p188, 40)
	local v206 = p187.rects[1]
	p183.mode = "graze"
	local v207 = v204 or (v206.x0 + v206.x1) / 2
	local v208 = v205 or (v206.z0 + v206.z1) / 2
	p183.leg = {
		["fx"] = nil,
		["fz"] = nil,
		["tx"] = nil,
		["tz"] = nil,
		["t0"] = nil,
		["speed"] = 0,
		["fx"] = v207,
		["fz"] = v208,
		["tx"] = v207,
		["tz"] = v208,
		["t0"] = p185
	}
	p183.untilT = p185 + p186:range(p184.graze[1], p184.graze[2])
end
function v_u_26.step(p210, p211, p212, p213, p214, p215) -- name: step
	-- upvalues: (copy) v_u_209, (copy) v_u_26, (copy) v_u_142, (copy) v_u_165, (copy) v_u_131
	local v216 = p211.ranges[p210.index]
	if p210.mode == "dead" then
		if p210.deadT + p211.death.respawnS > p212 then
			return false
		end
		v_u_209(p210, p211, p212, p213, v216, p214)
		return true
	end
	local v217, v218 = v_u_26.positionAt(p210, p212)
	if p210.mode ~= "trot" and p210.startledT + p211.startle.cooldownS <= p212 then
		local v219 = v_u_142(p215, v217, v218, p211.startle.radius)
		local v220 = v219 and v_u_165(p211, p213, v216, p214, v217, v218, v219, p212)
		if v220 then
			p210.mode = "trot"
			p210.leg = v220
			p210.yaw = v_u_26.yawOf(v220.tx - v220.fx, v220.tz - v220.fz)
			p210.startledT = p212
			local v221 = v219.x
			local v222 = v219.z
			p210.threatX = v221
			p210.threatZ = v222
			return true
		end
	end
	if p210.mode ~= "walk" and p210.mode ~= "trot" then
		if p212 < p210.untilT then
			return false
		end
		local v223, v224 = v_u_131(p211, p213, v216, p214, v217, v218)
		if v223 == nil or v224 == nil then
			p210.untilT = p212 + p213:range(p211.look[1], p211.look[2])
			return false
		end
		p210.mode = "walk"
		p210.leg = {
			["fx"] = v217,
			["fz"] = v218,
			["tx"] = v223,
			["tz"] = v224,
			["t0"] = p212,
			["speed"] = p211.walk
		}
		p210.yaw = v_u_26.yawOf(v223 - v217, v224 - v218)
		return true
	end
	local v225 = p210.leg
	local v226 = v225.tx - v225.fx
	local v227 = v225.tz - v225.fz
	local v228 = v226 * v226 + v227 * v227
	local v229 = math.sqrt(v228)
	local v230
	if v225.speed <= 0 or v229 < 1e-6 then
		v230 = v225.t0
	else
		v230 = v225.t0 + v229 / v225.speed
	end
	if p212 < v230 then
		return false
	end
	if p210.mode == "trot" then
		p210.mode = "look"
		p210.untilT = p212 + p213:range(p211.startle.alert[1], p211.startle.alert[2])
		local v231 = p210.threatX - v217
		local v232 = p210.threatZ - v218
		if v231 * v231 + v232 * v232 > 1e-6 then
			p210.yaw = v_u_26.yawOf(v231, v232)
		end
	elseif p213:next() < p211.grazeShare then
		p210.mode = "graze"
		p210.untilT = p212 + p213:range(p211.graze[1], p211.graze[2])
	else
		p210.mode = "look"
		p210.untilT = p212 + p213:range(p211.look[1], p211.look[2])
	end
	p210.leg = {
		["fx"] = nil,
		["fz"] = nil,
		["tx"] = nil,
		["tz"] = nil,
		["t0"] = nil,
		["speed"] = 0,
		["fx"] = v217,
		["fz"] = v218,
		["tx"] = v217,
		["tz"] = v218,
		["t0"] = p212
	}
	return true
end
function v_u_26.kill(p233, _, p234, p235, p236) -- name: kill
	-- upvalues: (copy) v_u_26
	if p233.mode == "dead" then
		return false
	end
	local v237, v238 = v_u_26.positionAt(p233, p234)
	p233.leg = {
		["fx"] = nil,
		["fz"] = nil,
		["tx"] = nil,
		["tz"] = nil,
		["t0"] = nil,
		["speed"] = 0,
		["fx"] = v237,
		["fz"] = v238,
		["tx"] = v237,
		["tz"] = v238,
		["t0"] = p234
	}
	p233.mode = "dead"
	p233.deadT = p234
	local v239 = p233.yaw
	local v240 = math.cos(v239)
	local v241 = p233.yaw
	local v242 = -math.sin(v241)
	p233.fall = p235 * v240 + p236 * v242 > 0 and 1 or -1
	return true
end
function v_u_26.goneAt(p243, p244) -- name: goneAt
	return p243.deadT + p244.death.fallS + p244.death.stayS + p244.death.fadeS
end
function v_u_26.counts(p245, p246, p247, p248) -- name: counts
	local v249
	if p245.x0 - p246 <= p247 and (p247 <= p245.x1 + p246 and p245.z0 - p246 <= p248) then
		v249 = p248 <= p245.z1 + p246
	else
		v249 = false
	end
	return v249
end
local function v_u_274(p250, p251, p252, p253) -- name: segmentSegment
	local v254 = {
		["x"] = p251.x - p250.x,
		["y"] = p251.y - p250.y,
		["z"] = p251.z - p250.z
	}
	local v255 = {
		["x"] = p253.x - p252.x,
		["y"] = p253.y - p252.y,
		["z"] = p253.z - p252.z
	}
	local v256 = {
		["x"] = p250.x - p252.x,
		["y"] = p250.y - p252.y,
		["z"] = p250.z - p252.z
	}
	local v257 = v254.x * v254.x + v254.y * v254.y + v254.z * v254.z
	local v258 = v255.x * v255.x + v255.y * v255.y + v255.z * v255.z
	local v259 = v255.x * v256.x + v255.y * v256.y + v255.z * v256.z
	local v260, v261
	if v257 <= 1e-6 and v258 <= 1e-6 then
		v260 = 0
		v261 = 0
	elseif v257 <= 1e-6 then
		local v262 = v259 / v258
		v261 = math.clamp(v262, 0, 1)
		v260 = 0
	else
		local v263 = v254.x * v256.x + v254.y * v256.y + v254.z * v256.z
		if v258 <= 1e-6 then
			local v264 = -v263 / v257
			v260 = math.clamp(v264, 0, 1)
			v261 = 0
		else
			local v265 = v254.x * v255.x + v254.y * v255.y + v254.z * v255.z
			local v266 = v257 * v258 - v265 * v265
			if v266 > 1e-6 then
				local v267 = (v265 * v259 - v263 * v258) / v266
				v260 = math.clamp(v267, 0, 1)
			else
				v260 = 0
			end
			v261 = (v265 * v260 + v259) / v258
			if v261 < 0 then
				local v268 = -v263 / v257
				v260 = math.clamp(v268, 0, 1)
				v261 = 0
			elseif v261 > 1 then
				local v269 = (v265 - v263) / v257
				v260 = math.clamp(v269, 0, 1)
				v261 = 1
			end
		end
	end
	local v270 = {
		["x"] = p250.x + v254.x * v260,
		["y"] = p250.y + v254.y * v260,
		["z"] = p250.z + v254.z * v260
	}
	local v271 = {
		["x"] = p252.x + v255.x * v261,
		["y"] = p252.y + v255.y * v261,
		["z"] = p252.z + v255.z * v261
	}
	local v272 = {
		["x"] = v270.x - v271.x,
		["y"] = v270.y - v271.y,
		["z"] = v270.z - v271.z
	}
	local v273 = v272.x * v272.x + v272.y * v272.y + v272.z * v272.z
	return math.sqrt(v273), v260
end
local function v_u_290(p275, p276, p277, p278) -- name: segmentBox
	local v279 = { p275.x, p275.y, p275.z }
	local v280 = { p276.x - p275.x, p276.y - p275.y, p276.z - p275.z }
	local v281 = { p277.x - p278.x, p277.y - p278.y, p277.z - p278.z }
	local v282 = { p277.x + p278.x, p277.y + p278.y, p277.z + p278.z }
	local v283 = 0
	local v284 = 1
	for v285 = 1, 3 do
		local v286 = v280[v285]
		if math.abs(v286) < 1e-12 then
			if v279[v285] >= v281[v285] and v279[v285] <= v282[v285] then
				continue
			end
			return nil
		end
		local v287 = (v281[v285] - v279[v285]) / v280[v285]
		local v288 = (v282[v285] - v279[v285]) / v280[v285]
		if v288 >= v287 then
			local v289 = v287
			v287 = v288
			v288 = v289
		end
		v283 = math.max(v283, v288)
		v284 = math.min(v284, v287)
		if v284 >= v283 then
			continue
		end
		return nil
	end
	return v283
end
function v_u_26.hit(p291, p292, p293, p294, p295, p296) -- name: hit
	-- upvalues: (copy) v_u_26, (copy) v_u_274, (copy) v_u_290
	if p291.mode == "dead" then
		return nil
	end
	local v297, v298 = v_u_26.positionAt(p291, p293)
	local v299 = p291.yaw
	local v300 = math.cos(v299)
	local v301 = p291.yaw
	local v302 = math.sin(v301)
	local v303 = p295.x - v297
	local v304 = p295.y - p294
	local v305 = p295.z - v298
	local v306 = {
		["x"] = v300 * v303 - v302 * v305,
		["y"] = v304,
		["z"] = v302 * v303 + v300 * v305
	}
	local v307 = p296.x - v297
	local v308 = p296.y - p294
	local v309 = p296.z - v298
	local v310 = {
		["x"] = v300 * v307 - v302 * v309,
		["y"] = v308,
		["z"] = v302 * v307 + v300 * v309
	}
	local v311 = p292.hit
	local v312, v313 = v_u_274(v306, v310, {
		["x"] = v311.capsuleA[1],
		["y"] = v311.capsuleA[2],
		["z"] = v311.capsuleA[3]
	}, {
		["x"] = v311.capsuleB[1],
		["y"] = v311.capsuleB[2],
		["z"] = v311.capsuleB[3]
	})
	if v312 > v311.radius + v311.slack then
		v313 = nil
	end
	local v314 = v311.legs.centre
	local v315 = v311.legs.size
	local v316 = v_u_290(v306, v310, {
		["x"] = v314[1],
		["y"] = v314[2],
		["z"] = v314[3]
	}, {
		["x"] = v315[1] / 2 + v311.slack,
		["y"] = v315[2] / 2 + v311.slack,
		["z"] = v315[3] / 2 + v311.slack
	})
	if not v316 or v313 ~= nil and v316 >= v313 then
		v316 = v313
	end
	return v316
end
function v_u_26.sweep(p317, p318, p319, p320, p321, p322, p323, p324, p325) -- name: sweep
	-- upvalues: (copy) v_u_3, (copy) v_u_26
	if p325 <= 0 then
		return nil, nil, nil
	end
	local v326 = p318.hit
	local v327 = p325 / v326.chordS
	local v328 = math.ceil(v327)
	local v329 = math.max(1, v328)
	local v330 = p325 / v329
	local v331 = {
		["x"] = p320.x,
		["y"] = p320.y,
		["z"] = p320.z
	}
	local v332 = 0
	for v333 = 1, v329 do
		local v334 = v330 * v333
		local v335, v336, v337 = v_u_3.position(p320.x, p320.y, p320.z, p321.x, p321.y, p321.z, p322, p323, v334)
		local v338 = (v331.x + v335) / 2
		local v339 = (v331.z + v337) / 2
		local v340 = (v335 - v331.x) ^ 2 + (v336 - v331.y) ^ 2 + (v337 - v331.z) ^ 2
		local v341 = math.sqrt(v340)
		local v342 = p324 + (v332 + v334) / 2
		local v343 = nil
		local v344 = {
			["x"] = v335,
			["y"] = v336,
			["z"] = v337
		}
		local v345 = nil
		for v346, v347 in p317 do
			if v347.mode == "dead" then
				continue
			end
			local v348, v349 = v_u_26.positionAt(v347, v342)
			local v350 = (v348 - v338) ^ 2 + (v349 - v339) ^ 2
			if math.sqrt(v350) > v326.reach + v341 then
				continue
			end
			local v351 = v_u_26.hit(v347, p318, v342, p319(v348, v349), v331, v344)
			if not v351 or v343 ~= nil and v351 >= v343 then
				continue
			end
			v345 = v346
			v343 = v351
		end
		if v345 and v343 then
			local v352 = {
				["x"] = v331.x + (v335 - v331.x) * v343,
				["y"] = v331.y + (v336 - v331.y) * v343,
				["z"] = v331.z + (v337 - v331.z) * v343
			}
			return v345, v332 + (v334 - v332) * v343, v352
		end
		v331 = v344
		v332 = v334
	end
	return nil, nil, nil
end
return v_u_26