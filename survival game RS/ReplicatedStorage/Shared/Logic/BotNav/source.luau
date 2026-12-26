local v_u_78 = {
	["config"] = require("../Config/Bots").nav,
	["yaw"] = function(p1, p2) -- name: yaw
		return math.atan2(p2, p1)
	end,
	["wrap"] = function(p3) -- name: wrap
		if p3 ~= p3 then
			return 0
		end
		local v4 = p3 % 6.283185307179586
		if v4 > 3.141592653589793 then
			v4 = v4 - 6.283185307179586
		end
		return v4
	end,
	["strokeS"] = function(p5, p6, p7, p8) -- name: strokeS
		local v9 = math.abs(p5)
		local v10 = math.max(v9, 0) / 90
		local v11 = p8.jitter[1] + (p8.jitter[2] - p8.jitter[1]) * math.clamp(p6, 0, 1)
		local v12 = (p8.baseS + p8.perS * v10 ^ p8.power) * v11 * (not p7 and 1 or p8.calmMult)
		local v13 = math.abs(p5) * 2.18
		local v14 = p8.peakDegS
		local v15 = v13 / math.max(v14, 1)
		return math.max(v12, v15)
	end,
	["ease"] = function(p16) -- name: ease
		local v17 = 1 - (1 - math.clamp(p16, 0, 1)) ^ 1.4
		return v17 * v17 * v17 * (v17 * (v17 * 6 + -15) + 10)
	end,
	["look"] = function(p18, p19, p20, p21, p22, p23, p24) -- name: look
		-- upvalues: (copy) v_u_78
		local v25 = v_u_78.wrap(p19 - p18)
		local v26 = math.abs(v25)
		local v27 = math.deg(v26)
		local v28 = v25 < 0 and -1 or 1
		local v29 = p22[3]
		local v30 = (math.clamp(v29, 0, 1) * 2 - 1) * p24.aimDeg
		if p21 > 0 then
			v30 = v28 * p21
		elseif v27 < p24.bigDeg then
			local v31 = v28 * v27
			local v32 = p24.short[1]
			local v33 = p24.short[2] - p24.short[1]
			local v34 = p22[2]
			v30 = v30 - v31 * (v32 + v33 * math.clamp(v34, 0, 1))
		end
		local v35 = v_u_78.wrap(p19 + math.rad(v30))
		local v36 = v_u_78.strokeS
		local v37 = v_u_78.wrap(v35 - p18)
		local v38 = math.abs(v37)
		local v39 = v36(math.deg(v38), p22[1], p23, p24)
		local v40 = {
			["from"] = nil,
			["at"] = nil,
			["to"] = nil,
			["d1"] = nil,
			["pause"] = 0,
			["final"] = nil,
			["d2"] = 0,
			["from"] = v_u_78.wrap(p18),
			["at"] = p20,
			["to"] = v35,
			["d1"] = v39,
			["final"] = v35
		}
		if math.abs(v30) >= p24.settleDeg then
			local v41 = p22[4]
			local v42 = math.clamp(v41, 0, 1)
			local v43 = p22[5]
			local v44 = math.clamp(v43, 0, 1)
			local v45 = p22[6]
			local v46 = math.clamp(v45, 0, 1)
			v40.pause = p24.pauseS[1] + (p24.pauseS[2] - p24.pauseS[1]) * v42
			v40.d2 = (p24.correctS[1] + (p24.correctS[2] - p24.correctS[1]) * v44) * (not p23 and 1 or p24.calmMult)
			local v47 = v_u_78.wrap
			local v48 = (v46 * 2 - 1) * p24.restDeg
			v40.final = v47(p19 + math.rad(v48))
		end
		return v40
	end,
	["lookAt"] = function(p49, p50) -- name: lookAt
		-- upvalues: (copy) v_u_78
		local v51 = p50 - p49.at
		if v51 <= 0 then
			return p49.from
		elseif v51 < p49.d1 then
			return v_u_78.wrap(p49.from + v_u_78.wrap(p49.to - p49.from) * v_u_78.ease(v51 / p49.d1))
		else
			local v52 = v51 - (p49.d1 + p49.pause)
			if v52 <= 0 or p49.d2 <= 0 then
				if p49.d2 <= 0 then
					return p49.final
				else
					return p49.to
				end
			elseif v52 < p49.d2 then
				return v_u_78.wrap(p49.to + v_u_78.wrap(p49.final - p49.to) * v_u_78.ease(v52 / p49.d2))
			else
				return p49.final
			end
		end
	end,
	["ends"] = function(p53) -- name: ends
		return p53.at + p53.d1 + (p53.d2 <= 0 and 0 or p53.pause + p53.d2)
	end,
	["restyle"] = function(p54, p55, p56) -- name: restyle
		-- upvalues: (copy) v_u_78
		p54.to = v_u_78.within(p55, p54.to, p56)
		p54.final = v_u_78.within(p55, p54.final, p56)
		return p54
	end,
	["within"] = function(p57, p58, p59) -- name: within
		-- upvalues: (copy) v_u_78
		local v60 = v_u_78.wrap(p58 - p57)
		local v61 = math.max(p59, 0)
		local v62 = math.rad(v61)
		local v63 = v_u_78.wrap
		local v64 = -v62
		return v63(p57 + math.clamp(v60, v64, v62))
	end,
	["reached"] = function(p65, p66, p67, p68, p69) -- name: reached
		local v70
		if p65.tight then
			v70 = p69.tightStuds
		else
			v70 = p69.reachStuds
		end
		local v71 = p65.x
		local v72 = p65.z
		local v73 = v71 - p66
		local v74 = v72 - p68
		local v75 = v73 * v73 + v74 * v74
		local v76
		if math.sqrt(v75) <= v70 then
			local v77 = p67 - p65.y
			v76 = math.abs(v77) <= p69.reachRise
		else
			v76 = false
		end
		return v76
	end
}
local function v_u_98(p79, p80, p81, p82) -- name: toLeg
	local v83 = p80.x - p79.x
	local v84 = p80.z - p79.z
	local v85 = v83 * v83 + v84 * v84
	if v85 < 1e-6 then
		local v86 = p79.x
		local v87 = p79.z
		local v88 = v86 - p81
		local v89 = v87 - p82
		local v90 = v88 * v88 + v89 * v89
		return math.sqrt(v90), 1
	end
	local v91 = ((p81 - p79.x) * v83 + (p82 - p79.z) * v84) / v85
	local v92 = math.clamp(v91, 0, 1)
	local v93 = p79.x + v83 * v92
	local v94 = p79.z + v84 * v92
	local v95 = v93 - p81
	local v96 = v94 - p82
	local v97 = v95 * v95 + v96 * v96
	return math.sqrt(v97), v91
end
function v_u_78.advance(p99, p100, p101, p102, p103, p104) -- name: advance
	-- upvalues: (copy) v_u_78, (copy) v_u_98
	local v105 = #p99
	local v106 = math.max(p100, 1)
	local v107 = 0
	while v106 <= v105 and v107 < p104.skipMax do
		local v108 = p99[v106]
		local v109 = p99[v106 + 1]
		local v110 = false
		if v_u_78.reached(v108, p101, p102, p103, p104) then
			v110 = true
		elseif v109 and not v108.tight then
			local v111 = p99[v106 - 1]
			local v112
			if v111 then
				v112 = v_u_98(v111, v108, p101, p103)
			else
				local v113 = v108.x
				local v114 = v108.z
				local v115 = v113 - p101
				local v116 = v114 - p103
				local v117 = v115 * v115 + v116 * v116
				v112 = math.sqrt(v117)
			end
			local v118, v119 = v_u_98(v108, v109, p101, p103)
			local v120 = v108.jump and 0.5 or 0
			local v121 = p102 - v108.y
			local v122 = math.abs(v121) <= p104.reachRise + 2
			v110 = v122 and v108.y + (v109.y - v108.y) * math.clamp(v119, 0, 1) - p102 <= 2
			if v110 then
				if v120 < v119 and v118 < v112 then
					v110 = v118 <= p104.reachStuds * 1.5
				else
					v110 = false
				end
			end
			if not v110 and (v122 and (v111 and not v108.jump)) then
				local _, v123 = v_u_98(v111, v108, p101, p103)
				if v123 > 0.95 then
					local v124 = v108.x
					local v125 = v108.z
					local v126 = v124 - p101
					local v127 = v125 - p103
					local v128 = v126 * v126 + v127 * v127
					if math.sqrt(v128) <= p104.reachStuds * 2.5 then
						local v129 = v109.x
						local v130 = v109.z
						local v131 = v129 - p101
						local v132 = v130 - p103
						local v133 = v131 * v131 + v132 * v132
						local v134 = math.sqrt(v133)
						local v135 = v108.x
						local v136 = v108.z
						local v137 = v109.x
						local v138 = v109.z
						local v139 = v137 - v135
						local v140 = v138 - v136
						local v141 = v139 * v139 + v140 * v140
						v110 = v134 < math.sqrt(v141)
					else
						v110 = false
					end
				else
					v110 = false
				end
			end
		end
		if not v110 then
			break
		end
		v106 = v106 + 1
		v107 = v107 + 1
	end
	return v106
end
function v_u_78.start(p142, p143, p144, p145, p146, p147, p148) -- name: start
	-- upvalues: (copy) v_u_98
	local v149 = #p142
	local v150 = 1
	local v151 = (1 / 0)
	local v152 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = p143,
		["z"] = p144
	}
	for v153 = 1, math.min(v149, p147) do
		local v154
		if v153 == 1 then
			v154 = v152
		else
			v154 = p142[v153 - 1]
		end
		local v155, v156 = v_u_98(v154, p142[v153], p145, p146)
		if p148 and v153 > 1 then
			local v157 = p148 - (v154.y + (p142[v153].y - v154.y) * math.clamp(v156, 0, 1))
			local v158 = math.abs(v157) - 2
			v155 = v155 + math.max(v158, 0) * 2
		end
		if v155 <= v151 then
			v150 = v153
		else
			v155 = v151
		end
		if p142[v153].tight then
			break
		end
		v151 = v155
	end
	return v150
end
function v_u_78.carrot(p159, p160, p161, p162, p163) -- name: carrot
	local v164 = p159[p160]
	local v165 = p159[p160 + 1]
	if v164 ~= nil and (v165 ~= nil and not (v164.jump or (v165.jump or v164.tight))) then
		local v166 = v164.x
		local v167 = v164.z
		local v168 = v166 - p161
		local v169 = v167 - p162
		local v170 = v168 * v168 + v169 * v169
		if math.sqrt(v170) <= p163.carrotStuds then
			local v171 = v164.x - p161
			local v172 = v164.z - p162
			local v173 = v165.x - v164.x
			local v174 = v165.z - v164.z
			local v175 = v171 * v171 + v172 * v172
			local v176 = math.sqrt(v175)
			local v177 = v173 * v173 + v174 * v174
			local v178 = math.sqrt(v177)
			if v176 < 0.001 or v178 < 0.001 then
				return p160 + 1
			else
				local v179 = (v171 * v173 + v172 * v174) / (v176 * v178)
				local v180 = p163.carrotDeg
				local v181 = math.rad(v180)
				if math.cos(v181) <= v179 then
					return p160 + 1
				else
					return p160
				end
			end
		end
	end
	return p160
end
function v_u_78.fair(p182, p183, p184, p185, p186, p187, p188) -- name: fair
	local v189 = p185
	local v190 = p183
	local v191 = 0
	for _, v192 in p182 do
		if v192.y < p184 - p188.dropMax then
			return false
		end
		local v193 = (v192.x - p183) ^ 2 + (v192.z - p185) ^ 2
		v191 = v191 + math.sqrt(v193)
		p183 = v192.x
		p184 = v192.y
		p185 = v192.z
	end
	local v194 = p186 - v190
	local v195 = p187 - v189
	local v196 = v194 * v194 + v195 * v195
	local v197 = math.sqrt(v196)
	local v198 = v197 * p188.detourMult
	local v199 = v197 + p188.detourStuds
	return v191 <= math.max(v198, v199)
end
function v_u_78.ladder(p200, p201, p202) -- name: ladder
	if p202.dropS <= p200 and p201 < 3 then
		return "drop", 3
	elseif p202.backS <= p200 and p201 < 2 then
		return "back", 2
	elseif p202.jumpS <= p200 and p201 < 1 then
		return "jump", 1
	else
		return nil, p201
	end
end
function v_u_78.reuse(p203, p204, p205) -- name: reuse
	local v206 = p205.reuseStuds
	local v207 = p204 * p205.reuseShare
	return p203 < math.max(v206, v207)
end
function v_u_78.switch(p208, p209, p210, p211) -- name: switch
	if p208 == nil or p208 ~= p208 then
		return true
	elseif p209 < p211.minS then
		return false
	else
		return p210 < p208 * (1 - p211.shareNearer) - p211.studsNearer
	end
end
function v_u_78.behind(p212, p213, p214, p215, p216) -- name: behind
	local v217 = p212 * p212 + p213 * p213
	local v218 = math.sqrt(v217)
	local v219 = p214 * p214 + p215 * p215
	local v220 = math.sqrt(v219)
	if v218 < 1e-6 or v220 < 1e-6 then
		return 0
	end
	local v221 = (p212 * p214 + p213 * p215) / (v218 * v220)
	return p216 * (1 - math.clamp(v221, -1, 1)) / 2
end
function v_u_78.bucket(p222, p223, p224) -- name: bucket
	return {
		["tokens"] = p223,
		["at"] = p224,
		["perSecond"] = p222,
		["burst"] = p223
	}
end
function v_u_78.take(p225, p226) -- name: take
	local v227 = p226 - p225.at
	local v228 = math.max(v227, 0)
	p225.at = p226
	local v229 = p225.burst
	local v230 = p225.tokens + v228 * p225.perSecond
	p225.tokens = math.min(v229, v230)
	if p225.tokens < 1 then
		return false
	end
	p225.tokens = p225.tokens - 1
	return true
end
function v_u_78.straight(p231, p232, p233, p234, p235) -- name: straight
	local v236 = p231[p232]
	if v236 == nil then
		return 0
	end
	local v237 = v236.x - p233
	local v238 = v236.z - p234
	local v239 = v237 * v237 + v238 * v238
	local v240 = math.sqrt(v239)
	if v240 < 0.001 then
		return 0
	end
	local v241 = v237 / v240
	local v242 = v238 / v240
	local v243 = math.rad(p235)
	local v244 = math.cos(v243)
	for v245 = p232 + 1, #p231 do
		local v246 = p231[v245 - 1]
		local v247 = p231[v245]
		if v246.jump or v247.jump then
			break
		end
		local v248 = v247.x - v246.x
		local v249 = v247.z - v246.z
		local v250 = v248 * v248 + v249 * v249
		local v251 = math.sqrt(v250)
		if v251 < 0.001 then
			continue
		end
		if (v248 * v241 + v249 * v242) / v251 < v244 then
			break
		end
		v240 = v240 + v251
	end
	return v240
end
function v_u_78.heading(p252, p253, p254, p255, p256) -- name: heading
	local v257 = math.max(p253, 1)
	local v258 = p255
	local v259 = p254
	local v260 = nil
	while v257 <= #p252 do
		v260 = p252[v257]
		local v261 = v260.x - p254
		local v262 = v260.z - p255
		local v263 = v261 * v261 + v262 * v262
		local v264 = math.sqrt(v263)
		if p256 <= v264 and v264 > 1e-6 then
			local v265 = p256 / v264
			return p254 + v261 * v265 - v259, p255 + v262 * v265 - v258
		end
		p256 = p256 - v264
		p254 = v260.x
		p255 = v260.z
		v257 = v257 + 1
	end
	if v260 == nil then
		return nil, nil
	else
		local v266 = v260.x - v259
		local v267 = v260.z - v258
		if v266 * v266 + v267 * v267 < 1e-6 then
			return nil, nil
		else
			return v266, v267
		end
	end
end
function v_u_78.off(p268, p269, p270, p271) -- name: off
	local v272 = p268 * p268 + p269 * p269
	local v273 = math.sqrt(v272)
	local v274 = p270 * p270 + p271 * p271
	local v275 = math.sqrt(v274)
	if v273 < 1e-6 or v275 < 1e-6 then
		return 0
	end
	local v276 = (p268 * p270 + p269 * p271) / (v273 * v275)
	local v277 = math.clamp(v276, -1, 1)
	local v278 = math.acos(v277)
	return math.deg(v278)
end
function v_u_78.around(p279, p280, p281, p282, p283, p284) -- name: around
	local v285 = p279 * p279 + p280 * p280
	local v286 = math.sqrt(v285)
	if v286 < 1e-6 then
		return nil, nil, "walled"
	end
	local v287 = p279 / v286
	local v288 = p280 / v286
	local v289, v290, v291 = p282(v287, v288)
	if v289 == nil or p281 <= v289 then
		return v287, v288, "clear"
	end
	if v290 and v291 then
		local v292 = v290 * v290 + v291 * v291
		local v293 = math.sqrt(v292)
		if v293 > 1e-6 then
			local v294 = v290 / v293
			local v295 = v291 / v293
			local v296 = v287 * v294 + v288 * v295
			local v297 = v287 - v294 * v296
			local v298 = v288 - v295 * v296
			local v299 = v297 * v297 + v298 * v298
			local v300 = math.sqrt(v299)
			if v300 >= 0.25881904510252074 then
				local v301 = v297 / v300
				local v302 = v298 / v300
				local v303 = p282(v301, v302)
				if v303 == nil and true or p281 <= v303 then
					return v301, v302, "slide"
				end
			end
		end
	end
	local v304 = p284 < 0 and -1 or 1
	for _, v305 in p283 do
		for _, v306 in { v304, -v304 } do
			local v307 = v305 * v306
			local v308 = math.rad(v307)
			local v309 = math.cos(v308)
			local v310 = math.sin(v308)
			local v311 = v287 * v309 - v288 * v310
			local v312 = v287 * v310 + v288 * v309
			local v313 = p282(v311, v312)
			if v313 ~= nil and p281 > v313 then
				continue
			end
			return v311, v312, "turn"
		end
	end
	return nil, nil, "walled"
end
function v_u_78.drift(p314, p315, p316, p317) -- name: drift
	local v318 = p317.drift
	if p314 <= 0 or p316 < v318.minStuds then
		return 0
	end
	local v319 = p314 * v318.share
	local v320 = v318.maxStuds
	local v321 = v318.maxDeg
	local v322 = math.rad(v321)
	local v323 = p316 * math.tan(v322)
	local v324 = math.min(v319, v320, v323)
	local v325 = p316 - v318.minStuds
	local v326 = v318.minStuds
	local v327 = v325 / math.max(v326, 0.001)
	return v324 * math.clamp(v327, 0, 1) * math.sin(p315)
end
return v_u_78