local v_u_131 = {
	["length"] = function(p1, p2, p3) -- name: length
		local v4 = p1 * p1 + p2 * p2 + p3 * p3
		return math.sqrt(v4)
	end,
	["distance"] = function(p5, p6, p7, p8, p9, p10) -- name: distance
		-- upvalues: (copy) v_u_131
		return v_u_131.length(p5 - p8, p6 - p9, p7 - p10)
	end,
	["angle"] = function(p11, p12, p13, p14, p15, p16) -- name: angle
		-- upvalues: (copy) v_u_131
		local v17 = v_u_131.length(p11, p12, p13)
		local v18 = v_u_131.length(p14, p15, p16)
		if v17 < 1e-9 or v18 < 1e-9 then
			return 0
		end
		local v19 = (p11 * p14 + p12 * p15 + p13 * p16) / (v17 * v18)
		local v20 = math.clamp(v19, -1, 1)
		local v21 = math.acos(v20)
		return math.deg(v21)
	end,
	["pointToRay"] = function(p22, p23, p24, p25, p26, p27, p28, p29, p30) -- name: pointToRay
		-- upvalues: (copy) v_u_131
		local v31 = v_u_131.length(p28, p29, p30)
		if v31 < 1e-9 then
			return v_u_131.distance(p22, p23, p24, p25, p26, p27), 0
		end
		local v32 = p28 / v31
		local v33 = p29 / v31
		local v34 = p30 / v31
		local v35 = p22 - p25
		local v36 = p23 - p26
		local v37 = p24 - p27
		local v38 = v35 * v32 + v36 * v33 + v37 * v34
		local v39 = math.max(0, v38)
		return v_u_131.distance(p22, p23, p24, p25 + v32 * v39, p26 + v33 * v39, p27 + v34 * v39), v39
	end,
	["pointToSegment"] = function(p40, p41, p42, p43, p44, p45, p46, p47, p48) -- name: pointToSegment
		-- upvalues: (copy) v_u_131
		local v49 = p46 - p43
		local v50 = p47 - p44
		local v51 = p48 - p45
		local v52 = v49 * v49 + v50 * v50 + v51 * v51
		if v52 < 1e-9 then
			return v_u_131.distance(p40, p41, p42, p43, p44, p45)
		end
		local v53 = p40 - p43
		local v54 = p41 - p44
		local v55 = p42 - p45
		local v56 = (v53 * v49 + v54 * v50 + v55 * v51) / v52
		local v57 = math.clamp(v56, 0, 1)
		return v_u_131.distance(p40, p41, p42, p43 + v49 * v57, p44 + v50 * v57, p45 + v51 * v57)
	end,
	["pathDistance"] = function(p58, p59, p60, p61) -- name: pathDistance
		-- upvalues: (copy) v_u_131
		local v62 = #p61 // 3
		if v62 == 0 then
			return (1 / 0)
		end
		if v62 == 1 then
			return v_u_131.distance(p58, p59, p60, p61[1], p61[2], p61[3])
		end
		local v63 = (1 / 0)
		for v64 = 1, v62 - 1 do
			local v65 = (v64 - 1) * 3
			local v66 = v_u_131.pointToSegment(p58, p59, p60, p61[v65 + 1], p61[v65 + 2], p61[v65 + 3], p61[v65 + 4], p61[v65 + 5], p61[v65 + 6])
			v63 = math.min(v63, v66)
		end
		return v63
	end,
	["nearestOnPath"] = function(p67, p68, p69, p70) -- name: nearestOnPath
		-- upvalues: (copy) v_u_131
		local v71 = #p70 // 3
		if v71 == 0 then
			return (1 / 0), p67, p68, p69
		end
		local v72 = v_u_131.distance(p67, p68, p69, p70[1], p70[2], p70[3])
		local v73 = p70[1]
		local v74 = p70[2]
		local v75 = p70[3]
		for v76 = 1, v71 - 1 do
			local v77 = (v76 - 1) * 3
			local v78 = p70[v77 + 1]
			local v79 = p70[v77 + 2]
			local v80 = p70[v77 + 3]
			local v81 = p70[v77 + 4] - v78
			local v82 = p70[v77 + 5] - v79
			local v83 = p70[v77 + 6] - v80
			local v84 = v81 * v81 + v82 * v82 + v83 * v83
			local v85
			if v84 < 1e-9 then
				v85 = 0
			else
				local v86 = p67 - v78
				local v87 = p68 - v79
				local v88 = p69 - v80
				local v89 = (v86 * v81 + v87 * v82 + v88 * v83) / v84
				v85 = math.clamp(v89, 0, 1)
			end
			local v90 = v78 + v81 * v85
			local v91 = v79 + v82 * v85
			local v92 = v80 + v83 * v85
			local v93 = v_u_131.distance(p67, p68, p69, v90, v91, v92)
			if v93 >= v72 then
				continue
			end
			v75 = v92
			v74 = v91
			v73 = v90
			v72 = v93
		end
		return v72, v73, v74, v75
	end,
	["clampToBox"] = function(p94, p95, p96, p97, p98, p99) -- name: clampToBox
		local v100 = -p97
		local v101 = math.clamp(p94, v100, p97)
		local v102 = -p98
		local v103 = math.clamp(p95, v102, p98)
		local v104 = -p99
		return v101, v103, math.clamp(p96, v104, p99)
	end,
	["toward"] = function(p105, p106, p107, p108, p109, p110, p111) -- name: toward
		-- upvalues: (copy) v_u_131
		local v112 = v_u_131.distance(p105, p106, p107, p108, p109, p110)
		if v112 <= p111 or v112 < 1e-9 then
			return p108, p109, p110
		end
		local v113 = p111 / v112
		return p105 + (p108 - p105) * v113, p106 + (p109 - p106) * v113, p107 + (p110 - p107) * v113
	end,
	["topSpeed"] = function(p114, p115, p116) -- name: topSpeed
		-- upvalues: (copy) v_u_131
		local v117 = #p114 // 3
		local v118 = #p115
		local v119 = 0
		local v120 = 0
		for v121 = 1, math.min(v117, v118) - 1 do
			local v122 = (v121 - 1) * 3
			local v123 = p114[v122 + 4] - p114[v122 + 1]
			local v124 = p114[v122 + 5] - p114[v122 + 2]
			local v125 = p114[v122 + 6] - p114[v122 + 3]
			local v126 = p115[v121 + 1] - p115[v121]
			local v127 = math.max(v126, p116, 1e-9)
			local v128 = v_u_131.length(v123, math.max(v124, 0), v125) / v127
			v119 = math.max(v119, v128)
			local v129 = -v124
			local v130 = math.max(v129, 0) / v127
			v120 = math.max(v120, v130)
		end
		return v119, v120
	end
}
local function v_u_153(p132, p133, p134, p135, p136, p137, p138, p139, p140) -- name: nearestOnSegment
	-- upvalues: (copy) v_u_131
	local v141 = p138 - p135
	local v142 = p139 - p136
	local v143 = p140 - p137
	local v144 = v141 * v141 + v142 * v142 + v143 * v143
	local v145
	if v144 < 1e-9 then
		v145 = 0
	else
		local v146 = p132 - p135
		local v147 = p133 - p136
		local v148 = p134 - p137
		local v149 = (v146 * v141 + v147 * v142 + v148 * v143) / v144
		v145 = math.clamp(v149, 0, 1)
	end
	local v150 = p135 + v141 * v145
	local v151 = p136 + v142 * v145
	local v152 = p137 + v143 * v145
	return v_u_131.distance(p132, p133, p134, v150, v151, v152), v150, v151, v152
end
function v_u_131.originNearest(p154, p155, p156, p157, p158, p159, p160, p161) -- name: originNearest
	-- upvalues: (copy) v_u_131, (copy) v_u_153
	local v162 = #p157
	local v163, v164, v165, v166 = v_u_131.nearestOnPath(p154, p155, p156, p157)
	if v162 < 3 then
		return v163, v164, v165, v166, false
	end
	local v167 = p157[v162 - 2]
	local v168 = p157[v162 - 1]
	local v169 = p157[v162]
	local v170 = false
	local v171, v172, v173, v174
	if p158 > 0 then
		v171, v172, v173, v174 = v_u_153(p154, p155, p156, v167, v168, v169, v167, v168 - p158, v169)
		if v171 < v163 then
			v170 = true
		else
			v174 = v166
			v173 = v165
			v172 = v164
			v171 = v163
		end
	else
		v174 = v166
		v173 = v165
		v172 = v164
		v171 = v163
	end
	local v175, v176, v177, v178
	if p159 == 0 and (p160 == 0 and p161 == 0) then
		v175 = v174
		v176 = v173
		v177 = v172
		v178 = v171
	else
		v178, v177, v176, v175 = v_u_153(p154, p155, p156, v167, v168, v169, v167 + p159, v168 + p160, v169 + p161)
		if v178 < v171 then
			v170 = true
		else
			v175 = v174
			v176 = v173
			v177 = v172
			v178 = v171
		end
	end
	return v178, v177, v176, v175, v170
end
function v_u_131.originGap(p179, p180, p181, p182, p183) -- name: originGap
	-- upvalues: (copy) v_u_131
	return v_u_131.originNearest(p179, p180, p181, p182, p183, 0, 0, 0)
end
function v_u_131.originVerdict(p184, p185, p186, p187) -- name: originVerdict
	return p184 <= p185 and "Accepted" or (p186 < p187 and "Waiting" or "Far")
end
function v_u_131.drop(p188, p189, p190) -- name: drop
	return p189 <= 0 and 0 or math.max(p188, 0) * p189 + p190 * p189 * p189 / 2
end
function v_u_131.lead(p191, p192, p193, p194, p195, p196) -- name: lead
	if p194 <= 0 then
		return 0, 0, 0
	end
	local v197 = p191 * p191 + p193 * p193
	local v198 = math.sqrt(v197)
	local v199 = p195 >= v198 and 1 or p195 / v198
	local v200
	if p192 >= 0 then
		v200 = math.min(p192, p195)
	else
		local v201 = -p196
		v200 = math.max(p192, v201)
	end
	return p191 * v199 * p194, v200 * p194, p193 * v199 * p194
end
function v_u_131.viewWindow(p202, p203, p204, p205, p206) -- name: viewWindow
	local v207 = p203 - p202
	local v208 = math.clamp(v207, 0, p204)
	local v209 = p203 - p204 - p205
	local v210 = p202 + p206
	local v211 = math.min(p203, v210)
	local v212 = p202 - v208 - p205
	local v213 = math.min(v209, v211)
	return math.clamp(v212, v213, v211), v211
end
function v_u_131.reach(p214) -- name: reach
	-- upvalues: (copy) v_u_131
	local v215 = p214.px - p214.ox
	local v216 = p214.py - p214.oy
	local v217 = p214.pz - p214.oz
	local v218 = v_u_131.length(v215, v216, v217)
	if v218 ~= v218 or p214.reach + p214.radius + p214.slack < v218 then
		return false, "Reach"
	end
	if p214.radius + 1 < v218 and v_u_131.angle(p214.lx, p214.ly, p214.lz, v215, v216, v217) > p214.arc / 2 + p214.aimDown + p214.arcSlack then
		local v219 = p214.lateral
		if v219 == nil or v219 <= 0 then
			return false, "Arc"
		end
		local v220, v221 = v_u_131.pointToRay(p214.px, p214.py, p214.pz, p214.ox, p214.oy, p214.oz, p214.lx, p214.ly, p214.lz)
		local v222 = p214.arc / 2 + p214.aimDown
		local v223 = math.min(v222, 80)
		local v224 = math.rad(v223)
		if v221 <= 0 or v219 + v221 * math.tan(v224) < v220 then
			return false, "Arc"
		end
	end
	return true, nil
end
function v_u_131.boxGap(p225, p226, p227, p228, p229, p230) -- name: boxGap
	-- upvalues: (copy) v_u_131
	local v231, v232, v233 = v_u_131.clampToBox(p225, p226, p227, p228, p229, p230)
	return v_u_131.distance(p225, p226, p227, v231, v232, v233)
end
local function v_u_271(p234, p235, p236, p237, p238, p239, p240, p241, p242, p243, p244) -- name: fitPose
	local v245 = math.cos(p240)
	local v246 = math.sin(p240)
	local v247 = p234 - p237
	local v248 = p235 - p238
	local v249 = p236 - p239
	local v250 = v247 * v245 - v249 * v246
	local v251 = v247 * v246 + v249 * v245
	local v252 = (1 / 0)
	local v253 = (1 / 0)
	local v254 = 0
	for v255, v256 in p241 do
		local v257 = v250 - v256.x
		local v258 = v248 - v256.y
		local v259 = v251 - v256.z
		local v260 = v256.hx
		local v261 = v256.hy
		local v262 = v256.hz
		local v263 = math.abs(v257) - v260
		local v264 = math.max(v263, 0)
		local v265 = math.abs(v258) - v261
		local v266 = math.max(v265, 0)
		local v267 = math.abs(v259) - v262
		local v268 = math.max(v267, 0)
		local v269 = v264 * v264 + v266 * v266 + v268 * v268
		local v270 = math.sqrt(v269)
		if v270 < v252 then
			v254 = v255
			v252 = v270
		end
		if v255 ~= p242 then
			continue
		end
		v253 = v270
	end
	if p242 ~= nil and (v253 <= p243.slack and v253 <= v252 + p243.tie) then
		return true, v253
	end
	if v252 < p244.gap then
		p244.gap = v252
		p244.index = v254
	end
	return false, (1 / 0)
end
function v_u_131.bodyPart(p272, p273, p274, p275, p276, p277, p278, p279) -- name: bodyPart
	-- upvalues: (copy) v_u_271, (copy) v_u_131
	if #p275 == 0 or #p276 == 0 then
		return nil, false, (1 / 0)
	else
		local v280 = {
			["gap"] = (1 / 0),
			["index"] = 0
		}
		local v281 = p275[1]
		local v282, v283 = v_u_271(p272, p273, p274, v281.x, v281.y, v281.z, v281.yaw, v281.prone and p279 and p279 or p276, p277, p278, v280)
		if v282 then
			return p277, true, v283
		else
			local v284 = p278.step
			local v285 = math.max(v284, 0.001)
			for v286 = 2, #p275 do
				local v287 = p275[v286 - 1]
				local v288 = p275[v286]
				local v289 = (v288.yaw - v287.yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
				local v290 = (v_u_131.distance(v287.x, v287.y, v287.z, v288.x, v288.y, v288.z) + math.abs(v289) * 2) / v285
				local v291 = math.ceil(v290)
				local v292 = math.clamp(v291, 1, 4)
				for v293 = 1, v292 do
					local v294 = v293 / v292
					local v295 = v_u_271
					local v296 = v287.x + (v288.x - v287.x) * v294
					local v297 = v287.y + (v288.y - v287.y) * v294
					local v298 = v287.z + (v288.z - v287.z) * v294
					local v299 = v287.yaw + v289 * v294
					local v300
					if v294 < 0.5 then
						v300 = v287.prone
					else
						v300 = v288.prone
					end
					local v301, v302 = v295(p272, p273, p274, v296, v297, v298, v299, v300 and p279 and p279 or p276, p277, p278, v280)
					if not v301 then
						continue
					end
					return p277, true, v302
				end
			end
			if v280.index == 0 then
				return nil, false, (1 / 0)
			else
				return v280.index, false, v280.gap
			end
		end
	end
end
function v_u_131.origin(p303) -- name: origin
	-- upvalues: (copy) v_u_131
	local v304 = p303.slack
	local v305 = p303.moving
	local v306 = math.max(0, v305)
	local v307 = p303.latency
	local v308 = v304 + v306 * math.max(0, v307)
	local v309 = p303.latency + p303.lag - p303.waited
	local v310 = math.max(0, v309)
	local v311, v312, v313 = v_u_131.lead(p303.vx, p303.vy, p303.vz, v310, p303.speedCap, p303.fallCap)
	local v314 = v_u_131.drop(p303.falling, v310, p303.gravity)
	local v315, v316, v317, v318, v319 = v_u_131.originNearest(p303.x, p303.y, p303.z, p303.path, v314, v311, v312, v313)
	return v_u_131.originVerdict(v315, v308, p303.waited, p303.lag), v315, v316, v317, v318, v319
end
function v_u_131.blink(p320, p321, p322, p323) -- name: blink
	-- upvalues: (copy) v_u_131
	local v324 = #p320
	local v325 = p320[1]
	local v326 = p320[v324]
	if v324 < 2 or (v325 == nil or v326 == nil) then
		return "Clear", 0
	else
		local v327 = v_u_131.distance(v325.x, v325.y, v325.z, v326.x, v326.y, v326.z)
		local v328 = false
		local v329 = 0
		local v330 = p322 or (-1 / 0)
		local v331 = p323 or (1 / 0)
		local v332 = 0
		for v333 = 2, v324 do
			local v334 = p320[v333]
			local v335 = v334.y - p320[v333 - 1].y
			local v336 = math.abs(v335)
			v329 = math.max(v329, v336)
			if v330 > v334.time or v334.time > v331 then
				continue
			end
			local v337 = v334.x - v325.x
			local v338 = v334.y - v325.y
			local v339 = v334.z - v325.z
			local v340 = v_u_131.length(v337, v338, v339)
			if p321 < v340 then
				v328 = v328 or (p321 < v_u_131.length(v337, 0, v339) and true or p321 / 2 < v329)
			end
			local v341 = (v340 + v_u_131.distance(v334.x, v334.y, v334.z, v326.x, v326.y, v326.z) - v327) / 2
			v332 = math.max(v332, v341)
		end
		if p321 < v332 then
			return "Blink", v332
		else
			return v328 and "Away" or "Clear", v332
		end
	end
end
function v_u_131.claim(p342) -- name: claim
	-- upvalues: (copy) v_u_131
	if v_u_131.distance(p342.px, p342.py, p342.pz, p342.ox, p342.oy, p342.oz) > p342.range + p342.raySlack then
		return false, "Range"
	elseif v_u_131.pointToRay(p342.px, p342.py, p342.pz, p342.ox, p342.oy, p342.oz, p342.dx, p342.dy, p342.dz) > p342.raySlack then
		return false, "Ray"
	elseif v_u_131.pathDistance(p342.px, p342.py, p342.pz, p342.path) > p342.claimSlack then
		return false, "Moved"
	else
		return true, nil
	end
end
function v_u_131.bearing(p343, p344) -- name: bearing
	local v345 = -p343
	local v346 = -p344
	return math.atan2(v345, v346)
end
function v_u_131.yawToArc(p347, p348, p349) -- name: yawToArc
	local v350 = (p349 - p348 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
	if v350 >= 0 then
		p349 = p348
	end
	local v351 = math.abs(v350)
	local v352 = (p347 - p349) % 6.283185307179586
	if v352 <= v351 + 1e-9 then
		return 0
	end
	local v353 = v352 - v351
	local v354 = 6.283185307179586 - v352
	return math.min(v353, v354)
end
function v_u_131.lookGap(p355, p356) -- name: lookGap
	local v357 = math.abs(p355)
	local v358 = math.clamp(v357, 0, 180)
	local v359 = math.abs(p356)
	local v360 = math.clamp(v359, 0, 90)
	if v358 >= 90 then
		return 90 - v360
	end
	local v361 = math.rad(v360)
	local v362 = math.cos(v361)
	local v363 = math.rad(v358)
	local v364 = v362 * math.sin(v363)
	local v365 = math.clamp(v364, 0, 1)
	local v366 = math.asin(v365)
	return math.deg(v366)
end
function v_u_131.facing(p367) -- name: facing
	-- upvalues: (copy) v_u_131
	local v368 = v_u_131.length(p367.dx, p367.dy, p367.dz)
	local v369
	if v368 > 1e-9 then
		local v370 = p367.beside / v368
		local v371 = math.min(1, v370)
		local v372 = math.asin(v371)
		v369 = math.deg(v372)
	else
		v369 = 90
	end
	local v373 = p367.shift or 0
	local v374
	if v373 > 0 then
		if v368 > 1e-9 then
			local v375 = v373 / v368
			local v376 = math.min(1, v375)
			local v377 = math.asin(v376)
			v374 = math.deg(v377)
		else
			v374 = 90
		end
	else
		v374 = 0
	end
	local v378 = p367.cone + v369 + v374 + p367.slack
	local v379 = p367.yaws
	local v380 = p367.dx * p367.dx + p367.dz * p367.dz
	local v381 = math.sqrt(v380)
	if #v379 == 0 or v381 < 1e-9 then
		return true, 0, 0, v378
	end
	local v382 = v_u_131.bearing(p367.dx, p367.dz)
	local v383 = v_u_131.yawToArc(v382, v379[1], v379[1])
	for v384 = 2, #v379 do
		local v385 = v_u_131.yawToArc
		local v386 = v379[v384 - 1]
		local v387 = v379[v384]
		v383 = math.min(v383, v385(v382, v386, v387))
	end
	local v388 = math.deg(v383)
	local v389 = p367.dy
	local v390 = math.atan2(v389, v381)
	local v391 = math.deg(v390)
	local v392 = v_u_131.lookGap
	local v393 = v388 - p367.yawSlack
	local v394 = v392(math.max(0, v393), v391)
	return v394 <= v378, v388, v394, v378
end
return v_u_131