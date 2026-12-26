local v_u_1 = {}
local v_u_2 = require("../Config/Map/Mechanics").zip
local v_u_3 = v_u_2.speed
local v_u_4 = v_u_2.check
local v_u_5 = v_u_2.rules
function v_u_1.line(p6, p7, p8, p9, p10, p11, p12) -- name: line
	-- upvalues: (copy) v_u_2
	local v13 = p9 - p6
	local v14 = p10 - p7
	local v15 = p11 - p8
	local v16 = v13 * v13 + v15 * v15
	local v17 = math.sqrt(v16)
	local v18 = v13 * v13 + v14 * v14 + v15 * v15
	local v19 = math.sqrt(v18)
	local v20 = (p12 or v_u_2.sag) * v19
	local v21 = v14 - 4 * v20
	local v22 = 8 * v20
	local v23 = {
		["ax"] = p6,
		["ay"] = p7,
		["az"] = p8,
		["bx"] = p9,
		["by"] = p10,
		["bz"] = p11,
		["sag"] = v20,
		["run"] = v17,
		["chord"] = v19
	}
	local v24
	if v17 < 1e-9 then
		v24 = v19 * 1
	elseif v22 < 1e-9 then
		local v25 = v17 * v17 + v21 * v21
		v24 = math.sqrt(v25) * 1
	else
		local v26 = v21 + v22 * 1
		local v27 = v17 * v17
		local v28 = v27 + v26 * v26
		local v29 = v26 * math.sqrt(v28)
		local v30 = v26 / v17
		local v31 = math.abs(v30)
		local v32 = v31 * v31 + 1
		local v33 = v31 + math.sqrt(v32)
		local v34 = math.log(v33)
		if v30 < 0 then
			v34 = -v34
		end
		local v35 = (v29 + v27 * v34) * 0.5
		local v36 = v17 * v17
		local v37 = v36 + v21 * v21
		local v38 = v21 * math.sqrt(v37)
		local v39 = v21 / v17
		local v40 = math.abs(v39)
		local v41 = v40 * v40 + 1
		local v42 = v40 + math.sqrt(v41)
		local v43 = math.log(v42)
		if v39 < 0 then
			v43 = -v43
		end
		v24 = (v35 - (v38 + v36 * v43) * 0.5) / v22
	end
	v23.length = v24
	v23.drop = p7 - p10
	local v44 = p7 - p10
	local v45 = math.atan2(v44, v17)
	v23.slope = math.deg(v45)
	v23.c = v21
	v23.k = v22
	return v23
end
function v_u_1.decks(p46, p47, p48, p49, p50, p51, p52) -- name: decks
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	return v_u_1.line(p46, p47 + v_u_2.anchor, p48, p49, p50 + v_u_2.anchor, p51, p52)
end
function v_u_1.rules(p53) -- name: rules
	-- upvalues: (copy) v_u_5
	local v54 = {}
	if p53.chord < v_u_5.lengthMin - 1e-6 then
		table.insert(v54, "Short")
	end
	if p53.chord > v_u_5.lengthMax + 1e-6 then
		table.insert(v54, "Long")
	end
	if p53.drop < v_u_5.dropMin - 1e-6 then
		table.insert(v54, "Drop")
	end
	if p53.slope < v_u_5.slopeMin - 1e-6 then
		table.insert(v54, "Flat")
	end
	if p53.slope > v_u_5.slopeMax + 1e-6 then
		table.insert(v54, "Steep")
	end
	return v54
end
function v_u_1.point(p55, p56) -- name: point
	return p55.ax + (p55.bx - p55.ax) * p56, p55.ay + (p55.by - p55.ay) * p56 - p55.sag * 4 * p56 * (1 - p56), p55.az + (p55.bz - p55.az) * p56
end
function v_u_1.arc(p57, p58) -- name: arc
	local v59 = p57.run
	local v60 = p57.c
	local v61 = p57.k
	local v62 = p57.chord
	if v59 < 1e-9 then
		return v62 * p58
	end
	if v61 < 1e-9 then
		local v63 = v59 * v59 + v60 * v60
		return p58 * math.sqrt(v63)
	end
	local v64 = v60 + v61 * p58
	local v65 = v59 * v59
	local v66 = v65 + v64 * v64
	local v67 = v64 * math.sqrt(v66)
	local v68 = v64 / v59
	local v69 = math.abs(v68)
	local v70 = v69 * v69 + 1
	local v71 = v69 + math.sqrt(v70)
	local v72 = math.log(v71)
	if v68 < 0 then
		v72 = -v72
	end
	local v73 = (v67 + v65 * v72) * 0.5
	local v74 = v59 * v59
	local v75 = v74 + v60 * v60
	local v76 = v60 * math.sqrt(v75)
	local v77 = v60 / v59
	local v78 = math.abs(v77)
	local v79 = v78 * v78 + 1
	local v80 = v78 + math.sqrt(v79)
	local v81 = math.log(v80)
	if v77 < 0 then
		v81 = -v81
	end
	return (v73 - (v76 + v74 * v81) * 0.5) / v61
end
function v_u_1.tAt(p82, p83) -- name: tAt
	-- upvalues: (copy) v_u_1
	local v84 = p82.length
	if p83 <= 0 or v84 < 1e-9 then
		return 0
	end
	if v84 <= p83 then
		return 1
	end
	local v85 = p83 / v84
	local v86 = p82.run * p82.run
	for _ = 1, 4 do
		local v87 = p82.c + p82.k * v85
		local v88 = v86 + v87 * v87
		local v89 = math.sqrt(v88)
		if v89 < 1e-9 then
			break
		end
		local v90 = v85 - (v_u_1.arc(p82, v85) - p83) / v89
		v85 = math.clamp(v90, 0, 1)
	end
	return v85
end
function v_u_1.at(p91, p92) -- name: at
	-- upvalues: (copy) v_u_1
	local v93 = v_u_1.tAt(p91, p92)
	local v94, v95, v96 = v_u_1.point(p91, v93)
	local v97 = p91.bx - p91.ax
	local v98 = p91.c + p91.k * v93
	local v99 = p91.bz - p91.az
	local v100 = v97 * v97 + v98 * v98 + v99 * v99
	local v101 = math.sqrt(v100)
	if v101 < 1e-9 then
		return v94, v95, v96, 0, -1, 0
	else
		return v94, v95, v96, v97 / v101, v98 / v101, v99 / v101
	end
end
local function v_u_107(p102, p103, p104) -- name: unit
	local v105 = p102 * p102 + p103 * p103 + p104 * p104
	local v106 = math.sqrt(v105)
	if v106 < 1e-9 then
		return {
			["x"] = 0,
			["y"] = -1,
			["z"] = 0
		}, 0
	else
		return {
			["x"] = p102 / v106,
			["y"] = p103 / v106,
			["z"] = p104 / v106
		}, v106
	end
end
function v_u_1.beam(p108) -- name: beam
	-- upvalues: (copy) v_u_107
	local v109 = (p108.ax + p108.bx) / 2
	local v110 = (p108.ay + p108.by) / 2 - p108.sag * 2
	local v111 = (p108.az + p108.bz) / 2
	local v112, v113 = v_u_107(v109 - p108.ax, v110 - p108.ay, v111 - p108.az)
	local v114, v115 = v_u_107(p108.bx - v109, p108.by - v110, p108.bz - v111)
	return {
		["axis0"] = v112,
		["axis1"] = v114,
		["curve0"] = v113 * 2 / 3,
		["curve1"] = v115 * 2 / 3
	}
end
function v_u_1.bezier(p116, p117, p118) -- name: bezier
	local v119 = p116.ax + p117.axis0.x * p117.curve0
	local v120 = p116.ay + p117.axis0.y * p117.curve0
	local v121 = p116.az + p117.axis0.z * p117.curve0
	local v122 = p116.bx - p117.axis1.x * p117.curve1
	local v123 = p116.by - p117.axis1.y * p117.curve1
	local v124 = p116.bz - p117.axis1.z * p117.curve1
	local v125 = 1 - p118
	local v126 = v125 * v125 * v125
	local v127 = v125 * 3 * v125 * p118
	local v128 = v125 * 3 * p118 * p118
	local v129 = p118 * p118 * p118
	return v126 * p116.ax + v127 * v119 + v128 * v122 + v129 * p116.bx, v126 * p116.ay + v127 * v120 + v128 * v123 + v129 * p116.by, v126 * p116.az + v127 * v121 + v128 * v124 + v129 * p116.bz
end
function v_u_1.profile(p130) -- name: profile
	-- upvalues: (copy) v_u_3
	if type(p130) ~= "number" then
		p130 = p130.length
	end
	local v131 = math.max(p130, 0)
	local v132 = v_u_3.start
	local v133 = v_u_3.accel
	local v134 = v_u_3.max
	local v135 = v_u_3.finish
	local v136 = v_u_3.brakeStuds
	local v137 = math.min(v136, v131)
	local v138 = v131 - v137
	local v139 = v133 <= 0 and 0 or (v134 * v134 - v132 * v132) / (2 * v133)
	local v140, v141
	if v133 <= 0 or v138 <= v139 then
		if v133 > 0 then
			local v142 = v132 * v132 + 2 * v133 * v138
			v134 = math.sqrt(v142)
		else
			v134 = v132
		end
		if v133 > 0 then
			v140 = (v134 - v132) / v133
		else
			v140 = v138 / v132
		end
		v139 = v138
		v141 = v140
	else
		v141 = (v134 - v132) / v133
		v140 = v141 + (v138 - v139) / v134
	end
	local v143, v144
	if v137 < 1e-9 then
		v143 = 0
		v144 = 0
	else
		local v145 = v134 - v135
		if math.abs(v145) < 1e-9 then
			v143 = v137 / v135
			v144 = 0
		else
			v144 = (v134 - v135) / v137
			local v146 = v134 / v135
			v143 = math.log(v146) / v144
		end
	end
	return {
		["length"] = v131,
		["duration"] = v140 + v143,
		["t1"] = v141,
		["s1"] = v139,
		["t2"] = v140,
		["s2"] = v138,
		["v2"] = v134,
		["kb"] = v144
	}
end
function v_u_1.sAt(p147, p148) -- name: sAt
	-- upvalues: (copy) v_u_3
	if p148 <= 0 then
		return 0, v_u_3.start
	end
	if p147.duration <= p148 then
		return p147.length, v_u_3.finish
	end
	if p148 < p147.t1 then
		return v_u_3.start * p148 + 0.5 * v_u_3.accel * p148 * p148, v_u_3.start + v_u_3.accel * p148
	end
	if p148 < p147.t2 then
		return p147.s1 + v_u_3.max * (p148 - p147.t1), v_u_3.max
	end
	local v149 = p148 - p147.t2
	local v150 = p147.kb
	if math.abs(v150) < 1e-9 then
		local v151 = p147.s2 + p147.v2 * v149
		local v152 = p147.length
		return math.min(v151, v152), p147.v2
	end
	local v153 = p147.v2
	local v154 = -v150 * v149
	local v155 = v153 * math.exp(v154)
	local v156 = (v155 - v_u_3.finish) / v150
	local v157 = p147.length - v156
	local v158 = p147.length
	return math.clamp(v157, 0, v158), v155
end
function v_u_1.ride(p159, p160, p161) -- name: ride
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v162, v163 = v_u_1.sAt(p160, p161)
	local v164, v165, v166, v167, v168, v169 = v_u_1.at(p159, v162)
	return v164, v165 - v_u_2.hang, v166, v167, v168, v169, v163, v162
end
function v_u_1.landing(p170) -- name: landing
	-- upvalues: (copy) v_u_2
	return p170.bx, p170.by - v_u_2.hang, p170.bz
end
function v_u_1.release(p171) -- name: release
	-- upvalues: (copy) v_u_3
	local v172 = p171.bx - p171.ax
	local v173 = p171.c + p171.k * 1
	local v174 = p171.bz - p171.az
	local v175 = v172 * v172 + v173 * v173 + v174 * v174
	local v176 = math.sqrt(v175)
	local v177, v178
	if v176 < 1e-9 then
		v177 = 0
		v178 = 0
	else
		v177 = v172 / v176
		local _ = v173 / v176
		v178 = v174 / v176
	end
	return v177 * v_u_3.finish, 0, v178 * v_u_3.finish
end
local function v_u_198(p179, p180, p181, p182, p183, p184, p185, p186, p187) -- name: segmentDistance
	local v188 = p185 - p182
	local v189 = p186 - p183
	local v190 = p187 - p184
	local v191 = v188 * v188 + v189 * v189 + v190 * v190
	local v192
	if v191 < 1e-9 then
		v192 = 0
	else
		local v193 = ((p179 - p182) * v188 + (p180 - p183) * v189 + (p181 - p184) * v190) / v191
		v192 = math.clamp(v193, 0, 1)
	end
	local v194 = p182 + v188 * v192 - p179
	local v195 = p183 + v189 * v192 - p180
	local v196 = p184 + v190 * v192 - p181
	local v197 = v194 * v194 + v195 * v195 + v196 * v196
	return math.sqrt(v197)
end
function v_u_1.off(p199, p200, p201, p202, p203, p204) -- name: off
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_198
	local v205 = v_u_1.ride
	local v206 = p201 - v_u_4.lagS
	local v207, v208, v209 = v205(p199, p200, (math.max(v206, 0)))
	local v210, v211, v212 = v_u_1.ride(p199, p200, p201)
	return v_u_198(p202, p203, p204, v207, v208, v209, v210, v211, v212)
end
function v_u_1.watch() -- name: watch
	return {
		["missFrom"] = nil
	}
end
function v_u_1.judge(p213, p214, p215, p216, p217, p218, p219) -- name: judge
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	if p215.duration <= p216 then
		p213.missFrom = nil
		return "arrive"
	end
	if v_u_1.off(p214, p215, p216, p217, p218, p219) <= v_u_4.tolerance then
		p213.missFrom = nil
		return "on"
	end
	local v220 = p213.missFrom or p216
	p213.missFrom = v220
	return p216 - v220 + 1 / v_u_4.hz >= v_u_4.missS - 1e-6 and "land" or "resync"
end
function v_u_1.arrival(p221, p222, p223, p224) -- name: arrival
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	local v225, v226, v227 = v_u_1.landing(p221)
	local v228 = p222 - v225
	local v229 = p223 - v226
	local v230 = p224 - v227
	return v228 * v228 + v229 * v229 + v230 * v230 > v_u_4.landSnap * v_u_4.landSnap
end
function v_u_1.drop(p231, p232, p233, p234, p235, p236) -- name: drop
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_4
	if p233 < v_u_2.earlyS then
		return false, "TooEarly", 0, 0, 0
	end
	if v_u_1.off(p231, p232, p233, p234, p235, p236) > v_u_4.tolerance then
		return false, "Off", 0, 0, 0
	end
	local _, _, _, v237, v238, v239, v240 = v_u_1.ride(p231, p232, p233)
	local v241 = v240 * v_u_2.dropShare
	return true, nil, v237 * v241, v238 * v241 + v_u_2.dropUp, v239 * v241
end
function v_u_1.refuse(p242) -- name: refuse
	-- upvalues: (copy) v_u_2
	if p242.dead then
		return "Dead"
	end
	if p242.frozen then
		return "Frozen"
	end
	if p242.tooFar then
		return "TooFar"
	end
	if p242.rooted then
		return "Rooted"
	end
	if p242.climbing then
		return "Climbing"
	end
	if p242.bot then
		return "Bot"
	end
	if p242.riding then
		return "Riding"
	end
	if p242.prone then
		return "Prone"
	end
	local v243 = p242.rideEnded
	if v243 ~= nil and p242.now - v243 < v_u_2.cooldownS - 1e-6 then
		return "Cooldown"
	end
	local v244 = p242.lineStarted
	return v244 ~= nil and p242.now - v244 < v_u_2.spacingS - 1e-6 and "Busy" or nil
end
local function v_u_261(p245, p246, p247) -- name: footprintDistance
	local v248 = p245.yaw
	local v249 = math.rad(v248)
	local v250 = math.cos(v249)
	local v251 = math.sin(v249)
	local v252 = p246 - p245.x
	local v253 = p247 - p245.z
	local v254 = v252 * v250 - v253 * v251
	local v255 = v252 * v251 + v253 * v250
	local v256 = math.abs(v254) - p245.hx
	local v257 = math.max(0, v256)
	local v258 = math.abs(v255) - p245.hz
	local v259 = math.max(0, v258)
	local v260 = v257 * v257 + v259 * v259
	return math.sqrt(v260)
end
function v_u_1.clearance(p262, p263, p264, p265) -- name: clearance
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_261
	local v266 = p265 and p265.step or v_u_2.step
	local v267
	if p265 == nil then
		v267 = false
	else
		v267 = p265.sides == true
	end
	local v268 = v_u_2.bodyWidth / 2
	local v269 = v268 + v_u_2.clear
	local v270 = v_u_2.hang + v_u_2.rootOverFeet
	local v271 = v_u_2.ends
	local v272 = p262.ax
	local v273 = p262.bx
	local v274 = math.min(v272, v273) - v269
	local v275 = p262.ax
	local v276 = p262.bx
	local v277 = math.max(v275, v276) + v269
	local v278 = p262.az
	local v279 = p262.bz
	local v280 = math.min(v278, v279) - v269
	local v281 = p262.az
	local v282 = p262.bz
	local v283 = math.max(v281, v282) + v269
	local v284 = {}
	local v285 = {
		["least"] = (1 / 0),
		["x"] = 0,
		["z"] = 0,
		["what"] = -1,
		["samples"] = 0
	}
	for v286, v287 in p264 do
		local v288 = v287.hx + v287.hz
		if v274 > v287.x + v288 or (v287.x - v288 > v277 or (v280 > v287.z + v288 or v287.z - v288 > v283)) then
			continue
		end
		table.insert(v284, v286)
	end
	local v289 = p262.run
	local v290, v291
	if v289 > 1e-9 then
		v290 = -(p262.bz - p262.az) / v289
		v291 = (p262.bx - p262.ax) / v289
	else
		v290 = 0
		v291 = 0
	end
	local v292 = v289 / v266
	local v293 = math.floor(v292)
	local v294 = math.max(1, v293)
	for v295 = 0, v294 do
		local v296 = v295 / v294
		local v297 = v_u_1.arc(p262, v296)
		if v297 < v271 - 1e-9 or p262.length - v271 + 1e-9 < v297 then
			continue
		end
		v285.samples = v285.samples + 1
		local v298, v299, v300 = v_u_1.point(p262, v296)
		local v301 = v299 - v270
		local v302 = p263(v298, v300)
		if v267 then
			local v303 = p263(v298 + v290 * v268, v300 + v291 * v268)
			local v304 = v298 - v290 * v268
			local v305 = v300 - v291 * v268
			v302 = math.max(v302, v303, p263(v304, v305))
		end
		local v306 = v301 - v302
		if v306 < v285.least then
			v285.least = v306
			v285.x = v298
			v285.z = v300
			v285.what = 0
		end
		for _, v307 in v284 do
			local v308 = p264[v307]
			local v309 = v_u_261(v308, v298, v300)
			if v269 < v309 then
				continue
			end
			local v310 = v301 - v308.top
			local v311 = v308.bottom
			if v311 ~= nil then
				local v312 = v311 - v299
				v310 = math.max(v310, v312)
			end
			if v308.pass then
				if v309 > 0 then
					continue
				end
				local v313 = v285.passLo or (1 / 0)
				v285.passLo = math.min(v313, v310)
				local v314 = v285.passHi or (-1 / 0)
				v285.passHi = math.max(v314, v310)
			else
				if v310 >= v285.least then
					continue
				end
				v285.least = v310
				v285.x = v298
				v285.z = v300
				v285.what = v307
			end
		end
	end
	return v285
end
return v_u_1