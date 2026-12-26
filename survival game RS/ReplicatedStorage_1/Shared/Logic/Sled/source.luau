local v1 = require("../Config/Map/Mechanics")
require("./Zipline")
local v_u_2 = {}
local v_u_3 = v1.sled
local v_u_4 = v_u_3.speed
local v_u_5 = v_u_3.check
local v_u_6 = v_u_3.rules
function v_u_2.isRun(p7) -- name: isRun
	-- upvalues: (copy) v_u_3
	local v8
	if type(p7) == "string" then
		local v9 = #v_u_3.prefix
		v8 = string.sub(p7, 1, v9) == v_u_3.prefix
	else
		v8 = false
	end
	return v8
end
function v_u_2.fromPoints(p10) -- name: fromPoints
	local v11 = #p10
	local v12 = v11 >= 2
	assert(v12, "Sled.fromPoints: a path needs two samples")
	local v13 = table.create(v11)
	local v14 = table.create(v11)
	local v15 = table.create(v11)
	local v16 = table.create(v11)
	local v17 = 0
	for v18, v19 in p10 do
		local v20 = v19[1]
		local v21 = v19[2]
		local v22 = v19[3]
		v13[v18] = v20
		v14[v18] = v21
		v15[v18] = v22
		if v18 > 1 then
			local v23 = v13[v18 - 1]
			local v24 = v14[v18 - 1]
			local v25 = v15[v18 - 1]
			local v26 = v13[v18]
			local v27 = v14[v18]
			local v28 = v15[v18]
			local v29 = v26 - v23
			local v30 = v27 - v24
			local v31 = v28 - v25
			local v32 = v29 * v29 + v30 * v30 + v31 * v31
			v17 = v17 + math.sqrt(v32)
		end
		v16[v18] = v17
	end
	local v33 = table.create(v11)
	local v34 = table.create(v11)
	local v35 = table.create(v11)
	for v36 = 1, v11 do
		local v37 = v36 - 1
		local v38 = math.max(v37, 1)
		local v39 = v36 + 1
		local v40 = math.min(v39, v11)
		local v41 = v13[v40] - v13[v38]
		local v42 = v14[v40] - v14[v38]
		local v43 = v15[v40] - v15[v38]
		local v44 = v41 * v41 + v42 * v42 + v43 * v43
		local v45 = math.sqrt(v44)
		if v45 < 1e-9 then
			v33[v36] = 0
			v34[v36] = 0
			v35[v36] = -1
		else
			local v46 = v41 / v45
			local v47 = v42 / v45
			local v48 = v43 / v45
			v33[v36] = v46
			v34[v36] = v47
			v35[v36] = v48
		end
	end
	return {
		["xs"] = v13,
		["ys"] = v14,
		["zs"] = v15,
		["s"] = v16,
		["txs"] = v33,
		["tys"] = v34,
		["tzs"] = v35,
		["length"] = v17,
		["drop"] = v14[1] - v14[v11]
	}
end
local function v_u_56(p49, p50, p51, p52, p53) -- name: lerp3
	local v54 = (p52 - p53) / (p52 - p51)
	local v55 = (p53 - p51) / (p52 - p51)
	return { p49[1] * v54 + p50[1] * v55, p49[2] * v54 + p50[2] * v55, p49[3] * v54 + p50[3] * v55 }
end
local function v_u_105(p57, p58, p59, p60, p61) -- name: curvePoint
	-- upvalues: (copy) v_u_56
	local v62 = p57[1]
	local v63 = p57[2]
	local v64 = p57[3]
	local v65 = p58[1]
	local v66 = p58[2]
	local v67 = p58[3]
	local v68 = v65 - v62
	local v69 = v66 - v63
	local v70 = v67 - v64
	local v71 = v68 * v68 + v69 * v69 + v70 * v70
	local v72 = math.sqrt(v71)
	local v73 = math.sqrt(v72)
	local v74 = math.max(v73, 0.0001) + 0
	local v75 = p58[1]
	local v76 = p58[2]
	local v77 = p58[3]
	local v78 = p59[1]
	local v79 = p59[2]
	local v80 = p59[3]
	local v81 = v78 - v75
	local v82 = v79 - v76
	local v83 = v80 - v77
	local v84 = v81 * v81 + v82 * v82 + v83 * v83
	local v85 = math.sqrt(v84)
	local v86 = math.sqrt(v85)
	local v87 = v74 + math.max(v86, 0.0001)
	local v88 = p59[1]
	local v89 = p59[2]
	local v90 = p59[3]
	local v91 = p60[1]
	local v92 = p60[2]
	local v93 = p60[3]
	local v94 = v91 - v88
	local v95 = v92 - v89
	local v96 = v93 - v90
	local v97 = v94 * v94 + v95 * v95 + v96 * v96
	local v98 = math.sqrt(v97)
	local v99 = math.sqrt(v98)
	local v100 = v87 + math.max(v99, 0.0001)
	local v101 = v74 + (v87 - v74) * p61
	local v102 = v_u_56(p57, p58, 0, v74, v101)
	local v103 = v_u_56(p58, p59, v74, v87, v101)
	local v104 = v_u_56(p59, p60, v87, v100, v101)
	return v_u_56(v_u_56(v102, v103, 0, v87, v101), v_u_56(v103, v104, v74, v100, v101), v74, v87, v101)
end
function v_u_2.resolve(p106, p107, p108, p109, p110) -- name: resolve
	-- upvalues: (copy) v_u_105, (copy) v_u_3, (copy) v_u_2
	local v111 = p106.points
	local v112 = #v111 >= 2
	local v113 = ("Sled.resolve: run %* needs two points"):format(p106.id)
	assert(v112, v113)
	local v_u_114 = {}
	local v115 = false
	for _, v116 in v111 do
		if #v116 >= 3 then
			local v117 = { v116[1], v116[2], v116[3] }
			table.insert(v_u_114, v117)
		else
			local v118 = { v116[1], 0, v116[2] }
			table.insert(v_u_114, v118)
			v115 = true
		end
	end
	if v115 then
		for _, v119 in v_u_114 do
			v119[2] = 0
		end
	end
	local v_u_120 = #v_u_114
	local v121 = { v_u_114[1] }
	local function v127(p122) -- name: control
		-- upvalues: (copy) v_u_114, (copy) v_u_120
		if p122 < 1 then
			local v123 = v_u_114[1]
			local v124 = v_u_114[2]
			return { v123[1] * 2 - v124[1], v123[2] * 2 - v124[2], v123[3] * 2 - v124[3] }
		end
		if v_u_120 >= p122 then
			return v_u_114[p122]
		end
		local v125 = v_u_114[v_u_120]
		local v126 = v_u_114[v_u_120 - 1]
		return { v125[1] * 2 - v126[1], v125[2] * 2 - v126[2], v125[3] * 2 - v126[3] }
	end
	for v128 = 1, v_u_120 - 1 do
		local v129 = v127(v128 - 1)
		local v130 = v_u_114[v128]
		local v131 = v_u_114[v128 + 1]
		local v132 = v127(v128 + 2)
		local v133 = v130[1]
		local v134 = v130[2]
		local v135 = v130[3]
		local v136 = v131[1]
		local v137 = v131[2]
		local v138 = v131[3]
		local v139 = v136 - v133
		local v140 = v137 - v134
		local v141 = v138 - v135
		local v142 = v139 * v139 + v140 * v140 + v141 * v141
		local v143 = math.sqrt(v142) / 0.5
		local v144 = math.ceil(v143)
		local v145 = math.max(4, v144)
		for v146 = 1, v145 do
			local v147
			if v146 == v145 then
				v147 = v131
			else
				v147 = v_u_105(v129, v130, v131, v132, v146 / v145)
			end
			table.insert(v121, v147)
		end
	end
	local v148 = v_u_3.step
	local v149 = { v121[1] }
	local v150 = v148
	local v151 = 0
	for v152 = 2, #v121 do
		local v153 = v121[v152 - 1]
		local v154 = v121[v152]
		local v155 = v153[1]
		local v156 = v153[2]
		local v157 = v153[3]
		local v158 = v154[1]
		local v159 = v154[2]
		local v160 = v154[3]
		local v161 = v158 - v155
		local v162 = v159 - v156
		local v163 = v160 - v157
		local v164 = v161 * v161 + v162 * v162 + v163 * v163
		local v165 = math.sqrt(v164)
		while v165 > 1e-9 and v151 + v165 >= v148 - 1e-9 do
			local v166 = (v148 - v151) / v165
			local v167 = { v153[1] + (v154[1] - v153[1]) * v166, v153[2] + (v154[2] - v153[2]) * v166, v153[3] + (v154[3] - v153[3]) * v166 }
			table.insert(v149, v167)
			v148 = v148 + v150
		end
		v151 = v151 + v165
	end
	local v168 = v121[#v121]
	local v169 = v149[#v149]
	local v170 = v169[1]
	local v171 = v169[2]
	local v172 = v169[3]
	local v173 = v168[1]
	local v174 = v168[2]
	local v175 = v168[3]
	local v176 = v173 - v170
	local v177 = v174 - v171
	local v178 = v175 - v172
	local v179 = v176 * v176 + v177 * v177 + v178 * v178
	if math.sqrt(v179) > v150 * 0.25 then
		table.insert(v149, v168)
	else
		v149[#v149] = v168
	end
	local v180 = #v149
	local v181 = table.create(v180)
	local v182 = p108 or 0
	local v183 = p109 or 0
	local v184 = p110 or 0
	for v185, v186 in v149 do
		local v187 = v186[2]
		if v115 then
			v187 = not p107 and 0 or p107(v186[1], v186[3])
		end
		v181[v185] = { v186[1] + v182, v187 + v183, v186[3] + v184 }
	end
	return v_u_2.fromPoints(v181)
end
function v_u_2.encode(p188) -- name: encode
	local v189 = #p188.xs
	local v190 = table.create(v189)
	for v191 = 1, #p188.xs do
		local v192 = string.format
		local v193 = p188.xs[v191] * 100 + 0.5
		local v194 = math.floor(v193) / 100
		local v195 = p188.ys[v191] * 100 + 0.5
		local v196 = math.floor(v195) / 100
		local v197 = p188.zs[v191] * 100 + 0.5
		v190[v191] = v192("%.2f,%.2f,%.2f", v194, v196, math.floor(v197) / 100)
	end
	return table.concat(v190, ";")
end
function v_u_2.decode(p198) -- name: decode
	-- upvalues: (copy) v_u_2
	if type(p198) == "string" and p198 ~= "" then
		local v199 = {}
		for _, v200 in string.split(p198, ";") do
			local v201 = string.split(v200, ",")
			local v202 = v201[1]
			local v203 = tonumber(v202)
			local v204 = v201[2]
			local v205 = tonumber(v204)
			local v206 = v201[3]
			local v207 = tonumber(v206)
			if v203 == nil or (v205 == nil or (v207 == nil or #v201 ~= 3)) then
				return nil
			end
			table.insert(v199, { v203, v205, v207 })
		end
		if #v199 < 2 then
			return nil
		else
			return v_u_2.fromPoints(v199)
		end
	else
		return nil
	end
end
local function v_u_214(p208, p209) -- name: segmentAt
	local v210 = p208.s
	local v211 = #v210 - 1
	local v212 = 1
	while v212 < v211 do
		local v213 = (v212 + v211 + 1) // 2
		if v210[v213] <= p209 then
			v212 = v213
		else
			v211 = v213 - 1
		end
	end
	return v212
end
function v_u_2.at(p215, p216) -- name: at
	-- upvalues: (copy) v_u_214
	local v217 = #p215.xs
	local v218 = p215.length
	local v219 = math.clamp(p216, 0, v218)
	local v220 = v_u_214(p215, v219)
	local v221 = v220 + 1
	local v222 = math.min(v221, v217)
	local v223 = p215.s[v222] - p215.s[v220]
	local v224 = v223 <= 1e-9 and 0 or (v219 - p215.s[v220]) / v223
	local v225 = p215.xs[v220] + (p215.xs[v222] - p215.xs[v220]) * v224
	local v226 = p215.ys[v220] + (p215.ys[v222] - p215.ys[v220]) * v224
	local v227 = p215.zs[v220] + (p215.zs[v222] - p215.zs[v220]) * v224
	local v228 = p215.txs[v220] + (p215.txs[v222] - p215.txs[v220]) * v224
	local v229 = p215.tys[v220] + (p215.tys[v222] - p215.tys[v220]) * v224
	local v230 = p215.tzs[v220] + (p215.tzs[v222] - p215.tzs[v220]) * v224
	local v231 = v228 * v228 + v229 * v229 + v230 * v230
	local v232 = math.sqrt(v231)
	if v232 < 1e-9 then
		return v225, v226, v227, 0, 0, -1
	else
		return v225, v226, v227, v228 / v232, v229 / v232, v230 / v232
	end
end
local function v_u_252(p233, p234, p235, p236, p237, p238, p239, p240, p241) -- name: toSegment
	local v242 = p239 - p236
	local v243 = p240 - p237
	local v244 = p241 - p238
	local v245 = v242 * v242 + v243 * v243 + v244 * v244
	local v246
	if v245 < 1e-9 then
		v246 = 0
	else
		local v247 = ((p233 - p236) * v242 + (p234 - p237) * v243 + (p235 - p238) * v244) / v245
		v246 = math.clamp(v247, 0, 1)
	end
	local v248 = p236 + v242 * v246 - p233
	local v249 = p237 + v243 * v246 - p234
	local v250 = p238 + v244 * v246 - p235
	local v251 = v248 * v248 + v249 * v249 + v250 * v250
	return math.sqrt(v251), v246
end
local function v_u_295(p253, p254, p255, p256, p257, p258) -- name: stretchDistance
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_214, (copy) v_u_252
	local v259 = v_u_3.lift
	local v260 = math.min(p254, p255)
	local v261 = p253.length
	local v262 = math.clamp(v260, 0, v261)
	local v263 = math.max(p254, p255)
	local v264 = p253.length
	local v265 = math.clamp(v263, 0, v264)
	local v266, v267, v268 = v_u_2.at(p253, v262)
	local v269 = (1 / 0)
	local v270 = v262
	local v271 = v266
	local v272 = v267 + v259
	local v273 = v268
	local v274 = v262
	local v275 = v_u_214(p253, v262) + 1
	local v276 = #p253.xs
	local v277 = v270
	local v278 = v269
	local v279 = v273
	local v280 = v272
	local v281 = v274
	local v282 = v271
	while v275 <= v276 and p253.s[v275] < v265 do
		local v283 = p253.xs[v275]
		local v284 = p253.ys[v275] + v259
		local v285 = p253.zs[v275]
		local v286 = p253.s[v275]
		local v287, v288 = v_u_252(p256, p257, p258, v282, v280, v279, v283, v284, v285)
		if v287 < v278 then
			v269 = v287
			v270 = v281 + (v286 - v281) * v288
			v277 = v270
			v278 = v269
		end
		v271 = v283
		v272 = v284
		v273 = v285
		v274 = v286
		v275 = v275 + 1
		v279 = v273
		v280 = v272
		v281 = v274
		v282 = v271
	end
	local v289, v290, v291 = v_u_2.at(p253, v265)
	local v292 = v290 + v259
	local v293, v294 = v_u_252(p256, p257, p258, v282, v280, v279, v289, v292, v291)
	if v293 < v278 then
		v269 = v293
		v270 = v281 + (v265 - v281) * v294
		v277 = v270
		v278 = v269
	end
	v271 = v289
	v272 = v292
	v273 = v291
	v274 = v265
	return v278, v277
end
function v_u_2.nearest(p296, p297, p298, p299, p300, p301) -- name: nearest
	-- upvalues: (copy) v_u_295
	local _, v302 = v_u_295(p296, p300 or 0, p301 or p296.length, p297, p298, p299)
	return v302
end
function v_u_2.rules(p303) -- name: rules
	-- upvalues: (copy) v_u_6, (copy) v_u_2
	local v304 = {}
	if p303.length < v_u_6.lengthMin - 1e-6 and not table.find(v304, "Short") then
		table.insert(v304, "Short")
	end
	if p303.length > v_u_6.lengthMax + 1e-6 and not table.find(v304, "Long") then
		table.insert(v304, "Long")
	end
	if p303.drop < v_u_6.dropMin - 1e-6 and not table.find(v304, "Drop") then
		table.insert(v304, "Drop")
	end
	local v305 = #p303.xs
	local v306 = p303.ys[1]
	for v307 = 2, v305 do
		local v308 = p303.ys[v307]
		if v308 - v306 > v_u_6.climbMax + 1e-6 and not table.find(v304, "Climb") then
			table.insert(v304, "Climb")
		end
		v306 = math.min(v306, v308)
	end
	for v309 = 1, v305 do
		local v310 = v_u_6.window
		local v311 = p303.s
		for v313 = v309 + 1, #v311 do
			if v311[v313] - v311[v309] < v310 - 1e-6 then
				continue
			end
		end
		local v313 = nil
		if v313 == nil then
			break
		end
		local v314 = p303.xs[v313] - p303.xs[v309]
		local v315 = p303.zs[v313] - p303.zs[v309]
		local v316 = v314 * v314 + v315 * v315
		local v317 = math.sqrt(v316)
		local v318 = p303.ys[v309] - p303.ys[v313]
		local v319 = math.max(v317, 1e-9)
		local v320 = math.atan2(v318, v319)
		if math.deg(v320) > v_u_6.slopeMax + 1e-6 and not table.find(v304, "Steep") then
			table.insert(v304, "Steep")
		end
		local v321 = p303.txs[v309]
		local v322 = p303.tzs[v309]
		local v323
		if v321 * v321 + v322 * v322 < 1e-6 then
			v323 = nil
		else
			local v324 = -v322
			v323 = math.atan2(v321, v324)
		end
		local v325 = p303.txs[v313]
		local v326 = p303.tzs[v313]
		local v327
		if v325 * v325 + v326 * v326 < 1e-6 then
			v327 = nil
		else
			local v328 = -v326
			v327 = math.atan2(v325, v328)
		end
		if not (v323 and v327) then
			break
		end
		local v329 = (v327 - v323 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
		local v330 = math.abs(v329)
		if math.deg(v330) <= v_u_6.turnMax + 1e-6 or table.find(v304, "Sharp") then
			break
		end
		table.insert(v304, "Sharp")
	end
	local v331 = p303.length - v_u_6.flatEnd
	if v331 > 0 then
		local v332, v333, v334 = v_u_2.at(p303, v331)
		local v335 = p303.xs[v305]
		local v336 = p303.ys[v305]
		local v337 = p303.zs[v305]
		local v338 = (v335 - v332) ^ 2 + (v337 - v334) ^ 2
		local v339 = math.sqrt(v338)
		local v340 = v333 - v336
		local v341 = math.max(v339, 1e-9)
		local v342 = math.atan2(v340, v341)
		if math.deg(v342) > v_u_6.flatSlope + 1e-6 and not table.find(v304, "Stop") then
			table.insert(v304, "Stop")
		end
	end
	return v304
end
function v_u_2.apart(p343, p344) -- name: apart
	local v345 = (1 / 0)
	for v346 = 1, #p343.xs do
		local v347 = p343.xs[v346]
		local v348 = p343.zs[v346]
		for v349 = 1, #p344.xs do
			local v350 = p344.xs[v349] - v347
			local v351 = p344.zs[v349] - v348
			local v352 = v350 * v350 + v351 * v351
			if v352 >= v345 then
				continue
			end
			v345 = v352
		end
	end
	return math.sqrt(v345)
end
function v_u_2.profile(p353) -- name: profile
	-- upvalues: (copy) v_u_4
	if type(p353) ~= "number" then
		p353 = p353.length
	end
	local v354 = math.max(p353, 0)
	local v355 = v_u_4.start
	local v356 = v_u_4.accel
	local v357 = v_u_4.max
	local v358 = v_u_4.finish
	local v359 = v_u_4.brakeStuds
	local v360 = math.min(v359, v354)
	local v361 = v354 - v360
	local v362 = v356 <= 0 and 0 or (v357 * v357 - v355 * v355) / (2 * v356)
	local v363, v364
	if v356 <= 0 or v361 <= v362 then
		if v356 > 0 then
			local v365 = v355 * v355 + 2 * v356 * v361
			v357 = math.sqrt(v365)
		else
			v357 = v355
		end
		if v356 > 0 then
			v363 = (v357 - v355) / v356
		else
			v363 = v361 / v355
		end
		v362 = v361
		v364 = v363
	else
		v364 = (v357 - v355) / v356
		v363 = v364 + (v361 - v362) / v357
	end
	local v366, v367
	if v360 < 1e-9 then
		v366 = 0
		v367 = 0
	else
		local v368 = v357 - v358
		if math.abs(v368) < 1e-9 then
			v366 = v360 / v358
			v367 = 0
		else
			v367 = (v357 - v358) / v360
			local v369 = v357 / v358
			v366 = math.log(v369) / v367
		end
	end
	return {
		["length"] = v354,
		["duration"] = v363 + v366,
		["t1"] = v364,
		["s1"] = v362,
		["t2"] = v363,
		["s2"] = v361,
		["v2"] = v357,
		["kb"] = v367
	}
end
function v_u_2.sAt(p370, p371) -- name: sAt
	-- upvalues: (copy) v_u_4
	if p371 <= 0 then
		return 0, v_u_4.start
	end
	if p370.duration <= p371 then
		return p370.length, v_u_4.finish
	end
	if p371 < p370.t1 then
		return v_u_4.start * p371 + 0.5 * v_u_4.accel * p371 * p371, v_u_4.start + v_u_4.accel * p371
	end
	if p371 < p370.t2 then
		return p370.s1 + v_u_4.max * (p371 - p370.t1), v_u_4.max
	end
	local v372 = p371 - p370.t2
	local v373 = p370.kb
	if math.abs(v373) < 1e-9 then
		local v374 = p370.s2 + p370.v2 * v372
		local v375 = p370.length
		return math.min(v374, v375), p370.v2
	end
	local v376 = p370.v2
	local v377 = -v373 * v372
	local v378 = v376 * math.exp(v377)
	local v379 = (v378 - v_u_4.finish) / v373
	local v380 = p370.length - v379
	local v381 = p370.length
	return math.clamp(v380, 0, v381), v378
end
function v_u_2.ride(p382, p383, p384) -- name: ride
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v385, v386 = v_u_2.sAt(p383, p384)
	local v387, v388, v389, v390, v391, v392 = v_u_2.at(p382, v385)
	return v387, v388 + v_u_3.lift, v389, v390, v391, v392, v386, v385
end
function v_u_2.landing(p393) -- name: landing
	-- upvalues: (copy) v_u_3
	local v394 = #p393.xs
	return p393.xs[v394], p393.ys[v394] + v_u_3.lift, p393.zs[v394]
end
function v_u_2.release(p395) -- name: release
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v396 = #p395.xs
	local v397 = p395.txs[v396]
	local v398 = p395.tzs[v396]
	local v399 = v397 * v397 + v398 * v398
	local v400 = math.sqrt(v399)
	if v400 < 1e-9 then
		return 0, v_u_3.launchUp, 0
	else
		return v397 / v400 * v_u_4.finish, v_u_3.launchUp, v398 / v400 * v_u_4.finish
	end
end
function v_u_2.off(p401, p402, p403, p404, p405, p406) -- name: off
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_295
	local v407 = v_u_2.sAt
	local v408 = p403 - v_u_5.lagS
	return v_u_295(p401, v407(p402, (math.max(v408, 0))), v_u_2.sAt(p402, p403), p404, p405, p406)
end
function v_u_2.watch() -- name: watch
	return {
		["missFrom"] = nil
	}
end
function v_u_2.judge(p409, p410, p411, p412, p413, p414, p415) -- name: judge
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	if p411.duration <= p412 then
		p409.missFrom = nil
		return "arrive"
	end
	if v_u_2.off(p410, p411, p412, p413, p414, p415) <= v_u_5.tolerance then
		p409.missFrom = nil
		return "on"
	end
	local v416 = p409.missFrom or p412
	p409.missFrom = v416
	return p412 - v416 + 1 / v_u_5.hz >= v_u_5.missS - 1e-6 and "land" or "resync"
end
function v_u_2.arrival(p417, p418, p419, p420, p421) -- name: arrival
	-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_4
	if v_u_2.off(p417, p418, p418.duration, p419, p420, p421) <= v_u_5.landSnap then
		return false
	end
	local v422, v423, v424 = v_u_2.landing(p417)
	local v425, _, v426 = v_u_2.release(p417)
	local v427 = v425 * v425 + v426 * v426
	local v428 = math.sqrt(v427)
	local v429 = math.max(v428, 1e-9)
	local v430 = v425 / v429
	local v431 = v426 / v429
	local v432 = (p419 - v422) * v430 + (p421 - v424) * v431
	local v433 = v_u_4.finish * v_u_5.lagS
	local v434 = math.clamp(v432, 0, v433)
	local v435 = p419 - v422 - v430 * v434
	local v436 = p420 - v423
	local v437 = p421 - v424 - v431 * v434
	return v435 * v435 + v436 * v436 + v437 * v437 > v_u_5.landSnap * v_u_5.landSnap
end
function v_u_2.drop(p438, p439, p440, p441, p442, p443) -- name: drop
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_5
	if p440 < v_u_3.earlyS then
		return false, "TooEarly", 0, 0, 0
	end
	if v_u_2.off(p438, p439, p440, p441, p442, p443) > v_u_5.tolerance then
		return false, "Off", 0, 0, 0
	end
	local _, _, _, v444, v445, v446, v447 = v_u_2.ride(p438, p439, p440)
	local v448 = v447 * v_u_3.dropShare
	return true, nil, v444 * v448, v445 * v448 + v_u_3.dropUp, v446 * v448
end
function v_u_2.refuse(p449) -- name: refuse
	-- upvalues: (copy) v_u_3
	if p449.dead then
		return "Dead"
	end
	if p449.frozen then
		return "Frozen"
	end
	if p449.tooFar then
		return "TooFar"
	end
	if p449.rooted then
		return "Rooted"
	end
	if p449.climbing then
		return "Climbing"
	end
	if p449.bot then
		return "Bot"
	end
	if p449.riding then
		return "Riding"
	end
	if p449.prone then
		return "Prone"
	end
	local v450 = p449.rideEnded
	if v450 ~= nil and p449.now - v450 < v_u_3.cooldownS - 1e-6 then
		return "Cooldown"
	end
	local v451 = p449.lineStarted
	return v451 ~= nil and p449.now - v451 < v_u_3.spacingS - 1e-6 and "Busy" or nil
end
return v_u_2