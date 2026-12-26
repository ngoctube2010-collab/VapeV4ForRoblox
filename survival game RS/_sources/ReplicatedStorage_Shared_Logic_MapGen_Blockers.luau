local v_u_1 = require("./Geo")
local v_u_2 = require("../Hash")
local v_u_3 = require("./Height")
local v_u_4 = require("../Rng")
require("./Types")
local v_u_5 = require("./Zones")
local v_u_25 = {
	["reach"] = function(p6) -- name: reach
		if p6.shape ~= "box" then
			return p6.r
		end
		local v7 = (p6.l / 2) ^ 2 + (p6.t / 2) ^ 2
		return math.sqrt(v7)
	end,
	["clearOf"] = function(p8) -- name: clearOf
		-- upvalues: (copy) v_u_25
		return p8.clearR or v_u_25.reach(p8)
	end,
	["points"] = function(p9, p10, p11, p12, p13) -- name: points
		-- upvalues: (copy) v_u_1
		local v14 = {
			{ p10, p11 }
		}
		if p9.shape ~= "box" then
			local v15 = p9.r + p13
			for v16 = 0, 5 do
				local v17 = p12 + v16 * 60
				local v18 = math.rad(v17)
				local v19 = { p10 + math.cos(v18) * v15, p11 + math.sin(v18) * v15 }
				table.insert(v14, v19)
			end
			return v14
		end
		local v20 = p9.l / 2 + p13
		local v21 = p9.t / 2 + p13
		for _, v22 in {
			{ -v20, -v21 },
			{ v20, -v21 },
			{ v20, v21 },
			{ -v20, v21 },
			{ 0, -v21 },
			{ 0, v21 }
		} do
			local v23, v24 = v_u_1.toWorld(p10, p11, p12, v22[1], v22[2])
			table.insert(v14, { v23, v24 })
		end
		return v14
	end
}
local function v_u_39(p26, p27, p28, p29) -- name: cut
	local v30 = #p26
	local v31 = {}
	for v32 = 1, v30 do
		local v33 = p26[v32]
		local v34 = p26[v32 % v30 + 1]
		local v35 = p27 + p28 * v33[1] + p29 * v33[2]
		local v36 = p27 + p28 * v34[1] + p29 * v34[2]
		if v35 <= 0 then
			table.insert(v31, v33)
		end
		if v35 <= 0 == (v36 <= 0) then
			continue
		end
		local v37 = v35 / (v35 - v36)
		local v38 = { v33[1] + (v34[1] - v33[1]) * v37, v33[2] + (v34[2] - v33[2]) * v37 }
		table.insert(v31, v38)
	end
	return v31
end
local function v_u_67(p40, p41, p42, p_u_43) -- name: discCut
	local v44 = (1 / 0)
	local v45 = (-1 / 0)
	local v46 = v45
	local v47 = v44
	local function v53(p48, p49, p50) -- name: keep
		-- upvalues: (copy) p_u_43
		for v51, v52 in p_u_43 do
			if v51 == p50 or v52[1] + v52[2] * p48 + v52[3] * p49 <= 1e-9 then
				continue
			end
			return false
		end
		return true
	end
	for _, v54 in { p41 - p42, p41 + p42 } do
		if not v53(p40, v54) then
			continue
		end
		v44 = math.min(v47, v54)
		v45 = math.max(v46, v54)
		v46 = v45
		v47 = v44
	end
	for v55, v56 in p_u_43 do
		local v57 = v56[2] * v56[2] + v56[3] * v56[3]
		local v58 = (v56[1] + v56[2] * p40 + v56[3] * p41) / v57
		local v59 = p40 - v56[2] * v58
		local v60 = p41 - v56[3] * v58
		local v61 = p42 * p42 - v58 * v58 * v57
		if v61 < 0 then
			continue
		end
		local v62 = v61 / v57
		local v63 = math.sqrt(v62)
		for _, v64 in { -1, 1 } do
			local v65 = v59 - v56[3] * v63 * v64
			local v66 = v60 + v56[2] * v63 * v64
			if not v53(v65, v66, v55) then
				continue
			end
			v44 = math.min(v47, v66)
			v45 = math.max(v46, v66)
			v46 = v45
			v47 = v44
		end
	end
	return v47, v46
end
local function v_u_72(p68, p69) -- name: unit
	local v70 = p68 * p68 + p69 * p69
	local v71 = math.sqrt(v70)
	if v71 < 1e-9 then
		return 0, 0
	else
		return p68 / v71, p69 / v71
	end
end
local v_u_73 = setmetatable({}, {
	["__mode"] = "k"
})
local function v_u_112(p74) -- name: streetsOf
	-- upvalues: (copy) v_u_73
	local v75 = v_u_73[p74]
	if v75 then
		return v75
	end
	local v76 = {
		["street"] = {},
		["sign"] = {},
		["first"] = {},
		["last"] = {}
	}
	local v77 = {}
	for v78, v79 in p74 do
		local v80 = v76.first
		local v81 = v76.last
		v80[v78] = {}
		v81[v78] = {}
		v77[v78] = {}
		for _, v82 in { 1, #v79.xs } do
			local v83 = v79.xs[v82]
			local v84 = v79.zs[v82]
			for v85, v86 in p74 do
				local v87 = #v86.xs
				for _, v88 in { 1, v87 } do
					local v89 = v86.xs[v88] - v83
					local v90 = v86.zs[v88] - v84
					if v85 == v78 and v88 == v82 or v89 * v89 + v90 * v90 > 1 then
						continue
					end
					local v91 = v88 == 1 and 2 or v87 - 1
					local v92 = v86.xs[v91] - v86.xs[v88]
					local v93 = v86.zs[v91] - v86.zs[v88]
					local v94 = v92 * v92 + v93 * v93
					local v95 = math.sqrt(v94)
					local v96, v97
					if v95 < 1e-9 then
						v96 = 0
						v97 = 0
					else
						v96 = v92 / v95
						v97 = v93 / v95
					end
					if v96 ~= 0 or v97 ~= 0 then
						local v98
						if v82 == 1 then
							v98 = v76.first[v78]
						else
							v98 = v76.last[v78]
						end
						table.insert(v98, { v96, v97 })
					end
					local v99 = v77[v78]
					local v100 = { v85, v82 == 1 == (v88 == 1) and -1 or 1 }
					table.insert(v99, v100)
				end
			end
		end
	end
	for v101 in p74 do
		if v76.street[v101] ~= nil then
			continue
		end
		local v102 = v76.street
		local v103 = v76.sign
		v102[v101] = v101
		v103[v101] = 1
		local v104 = { v101 }
		local v105 = 1
		while v105 <= #v104 do
			local v106 = v104[v105]
			v105 = v105 + 1
			for _, v107 in v77[v106] do
				local v108 = v107[1]
				if v76.street[v108] ~= nil then
					continue
				end
				local v109 = v76.street
				local v110 = v76.sign
				local v111 = v76.sign[v106] * v107[2]
				v109[v108] = v101
				v110[v108] = v111
				table.insert(v104, v108)
			end
		end
	end
	v_u_73[p74] = v76
	return v76
end
local function v_u_159(p113, p114, p115, p116, p117, p118, p119, p120) -- name: wedge
	-- upvalues: (copy) v_u_39
	local v_u_121 = {
		{ p118 * p117, -p118, 0 },
		{ -p119 * p117, p119, p120 }
	}
	local v122 = (1 / 0)
	local v123 = (-1 / 0)
	local function v127(p124, p125) -- name: inside
		-- upvalues: (copy) v_u_121
		for _, v126 in v_u_121 do
			if v126[1] + v126[2] * p124 + v126[3] * p125 <= 1e-9 then
				continue
			end
			return false
		end
		return true
	end
	if p113 then
		local v128 = v_u_39(v_u_39(p113, v_u_121[1][1], v_u_121[1][2], v_u_121[1][3]), v_u_121[2][1], v_u_121[2][2], v_u_121[2][3])
		for v129 = 1, #v128 do
			local v130 = v128[v129]
			local v131 = v128[v129 % #v128 + 1]
			local v132 = (v130[1] - p117) ^ 2 + v130[2] ^ 2
			local v133 = math.sqrt(v132)
			v123 = math.max(v123, v133)
			local v134 = v131[1] - v130[1]
			local v135 = v131[2] - v130[2]
			local v136 = v134 * v134 + v135 * v135
			local v137
			if v136 > 0 then
				local v138 = ((p117 - v130[1]) * v134 - v130[2] * v135) / v136
				v137 = math.clamp(v138, 0, 1)
			else
				v137 = 0
			end
			local v139 = (v130[1] + v134 * v137 - p117) ^ 2 + (v130[2] + v135 * v137) ^ 2
			local v140 = math.sqrt(v139)
			v122 = math.min(v122, v140)
		end
		return v122, v123
	end
	local v141 = p114 - p117
	local v142 = v141 * v141 + p115 * p115
	local v143 = math.sqrt(v142)
	if v143 > 1e-9 then
		for _, v144 in { v143 - p116, v143 + p116 } do
			if v144 < 0 or not v127(p117 + v141 / v143 * v144, p115 / v143 * v144) then
				continue
			end
			v122 = math.min(v122, v144)
			v123 = math.max(v123, v144)
		end
	end
	for v145, v146 in v_u_121 do
		local v147 = -v146[3]
		local v148 = v146[2]
		local v149 = v_u_121[3 - v145]
		if v149[2] * v147 + v149[3] * v148 > 0 then
			v147 = -v147
			v148 = -v148
		end
		local v150 = v147 * v147 + v148 * v148
		local v151 = math.sqrt(v150)
		local v152 = v147 / v151
		local v153 = v148 / v151
		local v154 = v141 * v152 + p115 * v153
		local v155 = v154 * v154 - (v143 * v143 - p116 * p116)
		if v155 < 0 then
			continue
		end
		local v156 = v154 - math.sqrt(v155)
		local v157 = v154 + math.sqrt(v155)
		if v157 < 0 then
			continue
		end
		local v158 = math.max(v156, 0)
		v122 = math.min(v122, v158)
		v123 = math.max(v123, v157)
	end
	return v122, v123
end
function v_u_25.lane(p160, p161, p162, p163, p164) -- name: lane
	-- upvalues: (copy) v_u_25, (copy) v_u_1, (copy) v_u_112, (copy) v_u_39, (copy) v_u_67, (copy) v_u_72, (copy) v_u_159
	local v165 = v_u_25.reach(p161)
	local v166 = p161.shape == "box"
	local v167 = {}
	if v166 then
		local v168 = p161.l / 2
		local v169 = p161.t / 2
		for _, v170 in {
			{ -v168, -v169 },
			{ v168, -v169 },
			{ v168, v169 },
			{ -v168, v169 }
		} do
			local v171, v172 = v_u_1.toWorld(p162, p163, p164, v170[1], v170[2])
			table.insert(v167, { v171, v172 })
		end
	end
	local v173 = v_u_112(p160.paths)
	local v174 = {}
	local v175 = {}
	for v176, v177 in p160.paths do
		local v178 = p160.pathHalf[v176]
		local v179 = v178 + v165 - v177.reach
		if p162 < v177.minX - v179 or (v177.maxX + v179 < p162 or (p163 < v177.minZ - v179 or v177.maxZ + v179 < p163)) then
			continue
		end
		local v180 = v177.xs
		local v181 = v177.zs
		local v182 = #v180
		for v183 = 1, v182 - 1 do
			local v184 = v180[v183]
			local v185 = v181[v183]
			local v186 = v180[v183 + 1] - v184
			local v187 = v181[v183 + 1] - v185
			local v188 = v186 * v186 + v187 * v187
			local v189 = math.sqrt(v188)
			if v189 < 1e-6 then
				continue
			end
			local v190 = v186 / v189
			local v191 = v187 / v189
			local v192 = -v190
			local v193 = (p162 - v184) * v190 + (p163 - v185) * v191
			local v194 = (p162 - v184) * v191 + (p163 - v185) * v192
			local v195
			if v193 < 0 then
				v195 = -v193
			else
				v195 = v189 >= v193 and 0 or v193 - v189
			end
			if v195 * v195 + v194 * v194 >= (v178 + v165) ^ 2 then
				continue
			end
			local v196 = {}
			local v197 = v193 - v165
			local v198 = v193 + v165
			local v199
			if v166 then
				v199 = v191
				v197 = (1 / 0)
				v198 = (-1 / 0)
				for _, v200 in v167 do
					local v201 = v200[1] - v184
					local v202 = v200[2] - v185
					local v203 = v201 * v190 + v202 * v191
					local v204 = { v203, v201 * v199 + v202 * v192 }
					table.insert(v196, v204)
					v197 = math.min(v197, v203)
					v198 = math.max(v198, v203)
				end
			else
				v199 = v191
			end
			local v205 = {}
			if v197 < 0 then
				table.insert(v205, { 0, -1, 0 })
			end
			if v189 < v198 then
				local v206 = { -v189, 1, 0 }
				table.insert(v205, v206)
			end
			local v207 = (1 / 0)
			local v208 = (-1 / 0)
			local v209
			if v166 then
				v209 = v196
				for _, v210 in v205 do
					v196 = v_u_39(v196, v210[1], v210[2], v210[3])
				end
				for _, v211 in v196 do
					local v212 = v211[2]
					v207 = math.min(v207, v212)
					local v213 = v211[2]
					v208 = math.max(v208, v213)
				end
			else
				v207, v208 = v_u_67(v193, v194, v165, v205)
				v209 = v196
			end
			for _, v214 in { -1, 1 } do
				if v214 < 0 and v197 >= 0 or v214 > 0 and v198 <= v189 then
					continue
				end
				local v215 = v214 < 0 and 0 or v189
				local v216
				if v214 < 0 then
					if v183 == 1 then
						v216 = v173.first[v176]
					else
						v216 = {
							{ v_u_72(v180[v183 - 1] - v184, v181[v183 - 1] - v185) }
						}
					end
				elseif v183 == v182 - 1 then
					v216 = v173.last[v176]
				else
					v216 = {
						{ v_u_72(v180[v183 + 2] - v180[v183 + 1], v181[v183 + 2] - v181[v183 + 1]) }
					}
				end
				for _, v217 in v216 do
					local v218 = v217[1] * v190 + v217[2] * v191
					local v219 = v217[1] * v199 + v217[2] * v192
					if math.abs(v219) < 1e-9 then
						continue
					end
					local v220 = v_u_159
					local v221
					if v166 then
						v221 = v209
					else
						v221 = nil
					end
					local v222, v223 = v220(v221, v193, v194, v165, v215, v214, v218, v219)
					if v222 > v223 then
						continue
					end
					if v219 > 0 then
						local v224 = -v223
						v207 = math.min(v207, v224)
						local v225 = -v222
						v208 = math.max(v208, v225)
					else
						v207 = math.min(v207, v222)
						v208 = math.max(v208, v223)
					end
				end
			end
			if v207 >= v178 or -v178 >= v208 then
				break
			end
			local v226 = v173.street[v176]
			local v227 = v207 + v178
			local v228 = v178 - v208
			if v173.sign[v176] >= 0 then
				local v229 = v227
				v227 = v228
				v228 = v229
			end
			local v230 = v175[v226] or (1 / 0)
			v175[v226] = math.min(v230, v228)
			local v231 = v174[v226] or (1 / 0)
			v174[v226] = math.min(v231, v227)
		end
	end
	local v232 = (1 / 0)
	for v233, v234 in v175 do
		local v235 = v174[v233]
		local v236 = math.max(v234, v235)
		v232 = math.min(v232, v236)
	end
	return v232
end
function v_u_25.ground(p237, p238, p239, p240, p241, p242) -- name: ground
	-- upvalues: (copy) v_u_25, (copy) v_u_3
	local v243 = (1 / 0)
	local v244 = (-1 / 0)
	local v245 = false
	for _, v246 in v_u_25.points(p238, p239, p240, p241, p242.grow) do
		local v247, v248, v249, v250 = v_u_3.column(p237, v246[1], v246[2])
		if v248 or (v250 == "lake" or (v250 == "stream" or (v250 == "creek" or v250 == "ice"))) then
			return false, 0
		end
		if v249 > 0 then
			if not p238.streets then
				return false, 0
			end
			v245 = true
		end
		local v251 = v_u_3.plateau(p237, v246[1], v246[2])
		if v251 > 0.05 and v251 < 0.97 then
			return false, 0
		end
		v243 = math.min(v243, v247)
		v244 = math.max(v244, v247)
		if v244 - v243 <= p242.maxRise then
			continue
		end
		return false, 0
	end
	if v245 and v_u_25.lane(p237, p238, p239, p240, p241) < (p242.streetLane or 6) then
		return false, 0
	else
		return true, v243
	end
end
local function v_u_259(p252, p253) -- name: pathTracks
	-- upvalues: (copy) v_u_1
	local v254 = {}
	for _, v255 in p252.cfg.paths do
		local v256 = v_u_1.track
		local v257 = v255.xs
		local v258 = v255.zs
		table.insert(v254, v256(v257, v258, p253))
	end
	return v254
end
function v_u_25.pathDistance(p260, p261, p262) -- name: pathDistance
	-- upvalues: (copy) v_u_25
	return v_u_25.pathNearest(p260, p261, p262)
end
function v_u_25.pathNearest(p263, p264, p265) -- name: pathNearest
	-- upvalues: (copy) v_u_1
	local v266 = p265
	local v267 = p264
	local v268 = (1 / 0)
	for _, v269 in p263 do
		local v270, v271, v272 = v_u_1.distance(v269, p264, p265)
		if v270 >= v268 then
			continue
		end
		local v273 = v269.xs[v271]
		local v274 = v269.zs[v271]
		v267 = v273 + (v269.xs[v271 + 1] - v273) * v272
		v266 = v274 + (v269.zs[v271 + 1] - v274) * v272
		v268 = v270
	end
	return v268, v267, v266
end
function v_u_25.place(p_u_275, p_u_276, p_u_277, p_u_278, p279) -- name: place
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_25, (copy) v_u_259, (copy) v_u_1, (copy) v_u_5, (copy) v_u_3
	local v280 = v_u_4.new(v_u_2.fork(p279, "blockers"))
	local v_u_281 = p_u_277.clear
	local v_u_282 = v_u_281.edge
	local v_u_283 = 0
	local v_u_284 = {}
	local v285 = {}
	local v286 = {}
	local v287 = {}
	for _, v288 in p_u_277.kinds do
		local v289 = v_u_25.clearOf
		v_u_283 = math.max(v_u_283, v289(v288))
	end
	local v290 = p_u_277.climb.pathTo
	local v291 = p_u_277.hide.pathTo
	local v292 = v_u_259(p_u_275, math.max(v290, v291) + 1)
	local v_u_293 = {}
	for _, v294 in p_u_278.corridors do
		local v295 = {
			["track"] = v_u_1.track(v294.xs, v294.zs, v294.r + v_u_283 + 1),
			["r"] = v294.r
		}
		table.insert(v_u_293, v295)
	end
	local function v_u_306(p296, p297, p298) -- name: add
		-- upvalues: (ref) v_u_25, (copy) v_u_284
		local v299 = {
			["piece"] = p296,
			["clearR"] = v_u_25.clearOf(p297),
			["fixed"] = p298
		}
		local v300 = p296.x / 64
		local v301 = math.floor(v300)
		local v302 = p296.z / 64
		local v303 = math.floor(v302)
		local v304 = (v301 + 64) * 256 + (v303 + 64)
		local v305 = v_u_284[v304]
		if v305 == nil then
			v305 = {}
			v_u_284[v304] = v305
		end
		table.insert(v305, v299)
	end
	local function v_u_320(p307, p308, p309) -- name: clearOfWorld
		-- upvalues: (copy) p_u_278, (copy) v_u_281, (ref) v_u_1, (copy) v_u_293
		for _, v310 in p_u_278.landmarks do
			local v311 = p307 - v310.x
			local v312 = p308 - v310.z
			local v313 = v310.r + v_u_281.landmark + p309
			if v311 * v311 + v312 * v312 < v313 * v313 then
				return false
			end
			local v314 = v310.footprint
			if not v314 or v_u_1.boxDistance(p307, p308, v314.x, v314.z, v314.hx, v314.hz, v314.yaw) - v314.grow >= v_u_281.landmark + p309 then
				continue
			end
			return false
		end
		local v315 = v_u_281.chest + p309
		for _, v316 in p_u_278.chests do
			local v317 = p307 - v316.x
			local v318 = p308 - v316.z
			if v317 * v317 + v318 * v318 >= v315 * v315 then
				continue
			end
			return false
		end
		for _, v319 in v_u_293 do
			if v_u_1.distance(v319.track, p307, p308) >= v319.r + p309 then
				continue
			end
			return false
		end
		return true
	end
	local function v_u_329(p321, p322, p323, p324, p325, p326, p327, p328) -- name: placed
		-- upvalues: (ref) v_u_5, (copy) p_u_276
		return {
			["kind"] = nil,
			["role"] = nil,
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["scale"] = 1,
			["zone"] = nil,
			["id"] = nil,
			["kind"] = p321,
			["role"] = p323,
			["x"] = p324,
			["y"] = p327 - p322.sink,
			["z"] = p325,
			["yaw"] = p326,
			["zone"] = v_u_5.ground(p_u_276, p324, p325),
			["id"] = ("%*:%*"):format(p323, p328)
		}
	end
	local function v_u_336(p330, p331, p332) -- name: open
		-- upvalues: (copy) v_u_282, (copy) v_u_281, (copy) p_u_277
		if v_u_282 < math.abs(p330) + p332 or v_u_282 < math.abs(p331) + p332 then
			return false
		end
		if p330 * p330 + p331 * p331 < v_u_281.minR * v_u_281.minR then
			return false
		end
		for _, v333 in p_u_277.exclude do
			local v334 = p330 - v333.x
			local v335 = p331 - v333.z
			if v334 * v334 + v335 * v335 >= v333.r * v333.r then
				continue
			end
			return false
		end
		return true
	end
	local function v_u_357(p337, p338, p339, p340) -- name: anyNear
		-- upvalues: (copy) v_u_284
		local v341 = (p337 - p339) / 64
		local v342 = math.floor(v341)
		local v343 = (p337 + p339) / 64
		local v344 = math.floor(v343)
		local v345 = (p338 - p339) / 64
		local v346 = math.floor(v345)
		local v347 = (p338 + p339) / 64
		local v348 = math.floor(v347)
		for v349 = v342, v344 do
			for v350 = v346, v348 do
				local v351 = v_u_284[(v349 + 64) * 256 + (v350 + 64)]
				if not v351 then
					continue
				end
				for _, v352 in v351 do
					local v353 = v352.piece.x - p337
					local v354 = v352.piece.z - p338
					local v355 = v353 * v353 + v354 * v354
					local v356 = math.sqrt(v355)
					if v356 >= p339 or not p340(v352, v356) then
						continue
					end
					return true
				end
			end
		end
		return false
	end
	for _, v358 in p_u_277.fixed do
		local v359 = p_u_277.kinds[v358.kind]
		local v360 = ("Blockers: unknown kind %*"):format(v358.kind)
		local v361 = assert(v359, v360)
		local v362 = (1 / 0)
		for _, v363 in v_u_25.points(v361, v358.x, v358.z, v358.yaw, v_u_281.grow) do
			local v364 = v_u_3.at
			local v365 = v363[1]
			local v366 = v363[2]
			v362 = math.min(v362, v364(p_u_275, v365, v366))
		end
		local v367 = v_u_329(v358.kind, v361, "blocker", v358.x, v358.z, v358.yaw, v362, #v285 + 1)
		table.insert(v285, v367)
		v_u_306(v367, v361, true)
	end
	local function v_u_375(p368) -- name: quotas
		-- upvalues: (ref) v_u_1
		local v369 = {}
		local v370 = {}
		for _, v371 in p368.quota do
			local v372 = v371.within
			if v372 then
				local v373 = {
					["zone"] = v371.zone,
					["left"] = v371.count,
					["strip"] = v_u_1.track(v372.xs, v372.zs, v372.half)
				}
				table.insert(v369, v373)
			else
				local v374 = {
					["zone"] = v371.zone,
					["left"] = v371.count
				}
				table.insert(v370, v374)
			end
		end
		table.move(v370, 1, #v370, #v369 + 1, v369)
		return v369
	end
	local function v_u_382(p376, p377, p378, p379) -- name: claim
		-- upvalues: (ref) v_u_1
		for _, v380 in p376 do
			if v380.left <= 0 or v380.zone ~= p377 then
				continue
			end
			local v381 = v380.strip
			if v381 ~= nil and v_u_1.distance(v381, p378, p379) > v381.reach then
				continue
			end
			return v380
		end
		return nil
	end
	local function v_u_412(p_u_383, p384, p_u_385, p386, p387, p388, p389, p390, p391) -- name: tryRole
		-- upvalues: (copy) p_u_277, (ref) v_u_25, (copy) v_u_336, (ref) v_u_5, (copy) p_u_276, (copy) v_u_382, (ref) v_u_1, (copy) v_u_357, (ref) v_u_283, (copy) v_u_281, (copy) v_u_320, (copy) p_u_275, (copy) v_u_329, (copy) v_u_306
		local v392 = p_u_277.kinds[p384]
		local v393 = v_u_25.reach(v392)
		local v_u_394 = v_u_25.clearOf(v392)
		if not v_u_336(p388, p389, v393) then
			return false
		end
		local v395 = p_u_385.edge
		if v395 ~= nil and (v395 < math.abs(p388) or v395 < math.abs(p389)) then
			return false
		end
		local v396 = v_u_382(p387, v_u_5.ground(p_u_276, p388, p389), p388, p389)
		if v396 == nil then
			return false
		end
		local v397, v398, v399 = v_u_25.pathNearest(p391, p388, p389)
		if v397 < p_u_385.pathFrom or p_u_385.pathTo ~= nil and p_u_385.pathTo < v397 then
			return false
		end
		if p_u_383 == "climb" then
			local v400 = p_u_385.faceWithin
			if v400 ~= nil and v400 < v397 then
				v398 = 0
				v399 = 0
			end
			local v401 = v_u_1.yawToward(p388, p389, v398, v399) + 0.5
			p390 = math.floor(v401) % 360
		end
		local v402 = v_u_357
		local v403 = p_u_385.spacing
		local v404 = v_u_394 + v_u_283 + v_u_281.crossRole
		if v402(p388, p389, math.max(v403, v404), function(p405, p406)
			-- upvalues: (copy) p_u_383, (copy) p_u_385, (ref) v_u_281, (copy) v_u_394
			local v407 = p405.piece.role
			if v407 == p_u_383 then
				return p406 < p_u_385.spacing
			end
			local v408
			if p_u_383 == "climb" or v407 == "climb" then
				v408 = v_u_281.crossRole
			else
				v408 = v_u_281.hideFromBlocker
			end
			return p406 - v_u_394 - p405.clearR < v408
		end) or not v_u_320(p388, p389, v_u_394) then
			return false
		end
		local v409, v410 = v_u_25.ground(p_u_275, v392, p388, p389, p390, v_u_281)
		if not v409 then
			return false
		end
		local v411 = v_u_329(p384, v392, p_u_383, p388, p389, p390, v410, #p386 + 1)
		table.insert(p386, v411)
		v_u_306(v411, v392, false)
		v396.left = v396.left - 1
		return true
	end
	local v413 = v_u_4.new(v_u_2.fork(p279, "blockers:topUp"))
	local function v476(p414, p415, p416, p417, p418, p419, p420) -- name: rolePass
		-- upvalues: (copy) p_u_277, (copy) v_u_375, (copy) v_u_282, (copy) v_u_412, (copy) p_u_275
		local v421 = p_u_277.kinds[p415]
		local v422 = ("Blockers: unknown kind %*"):format(p415)
		assert(v421, v422)
		local v423 = v_u_375(p416)
		local v424 = 0
		for _, v425 in v423 do
			v424 = v424 + v425.left
		end
		for _ = 1, p416.draws do
			local v426 = p418:next()
			local v427 = p418:next()
			p418:next()
			local v428 = p418:next()
			if v424 <= 0 then
				continue
			end
			local v429 = (v426 * 2 - 1) * v_u_282
			local v430 = (v427 * 2 - 1) * v_u_282
			local v431 = v_u_412
			local v432 = v428 * 360
			if not v431(p414, p415, p416, p417, v423, v429, v430, math.floor(v432), p420) then
				continue
			end
			v424 = v424 - 1
		end
		local v433 = p416.topUpStep
		if v424 > 0 and v433 ~= nil then
			local v434 = {}
			for _, v435 in p_u_275.cfg.paths do
				local v436 = v435.xs
				local v437 = v435.zs
				for v438 = 1, #v436 - 1 do
					local v439 = v436[v438]
					local v440 = v437[v438]
					local v441 = v436[v438 + 1] - v439
					local v442 = v437[v438 + 1] - v440
					local v443 = v441 * v441 + v442 * v442
					local v444 = math.sqrt(v443)
					if v444 < 1e-6 then
						continue
					end
					local v445 = v441 / v444
					local v446 = v442 / v444
					for v447 = 0, v444, v433 do
						for v448 = p416.pathFrom, p416.pathTo or p416.faceWithin, v433 do
							for _, v449 in { -1, 1 } do
								local v450 = v448 * v449
								local v451 = { v439 + v445 * v447 - v446 * v450, v440 + v446 * v447 + v445 * v450 }
								table.insert(v434, v451)
							end
						end
					end
				end
			end
			for _, v452 in v423 do
				local v453 = v452.strip
				if v453 == nil or v452.left <= 0 then
					continue
				end
				local v454 = v453.xs
				local v455 = v453.zs
				local v456 = v453.reach
				for v457 = 1, #v454 - 1 do
					local v458 = v454[v457]
					local v459 = v455[v457]
					local v460 = v454[v457 + 1] - v458
					local v461 = v455[v457 + 1] - v459
					local v462 = v460 * v460 + v461 * v461
					local v463 = math.sqrt(v462)
					if v463 < 1e-6 then
						continue
					end
					local v464 = v460 / v463
					local v465 = v461 / v463
					for v466 = 0, v463, v433 do
						for v467 = 0, v456, v433 do
							for _, v468 in v467 > 0 and { -1, 1 } or { 1 } do
								local v469 = v467 * v468
								local v470 = { v458 + v464 * v466 - v465 * v469, v459 + v465 * v466 + v464 * v469 }
								table.insert(v434, v470)
							end
						end
					end
				end
			end
			for v471 = #v434, 2, -1 do
				local v472 = p419:int(1, v471)
				local v473 = v434[v472]
				local v474 = v434[v471]
				v434[v471] = v473
				v434[v472] = v474
			end
			for _, v475 in v434 do
				if not v_u_412(p414, p415, p416, p417, v423, v475[1], v475[2], p419:int(0, 359), p420) then
					continue
				end
				v424 = v424 - 1
				if v424 > 0 then
					continue
				end
				return
			end
		end
	end
	v476("climb", "ClimbOak", p_u_277.climb, v286, v280, v413, v292)
	v476("hide", "HideBush", p_u_277.hide, v287, v280, v413, v292)
	local v477 = 0
	for _, v478 in p_u_277.zones do
		local v479 = v478.spacing
		v477 = math.max(v477, v479)
	end
	local v480 = (1 / 0)
	for _, v481 in p_u_277.kinds do
		local v482 = v_u_25.reach
		v480 = math.min(v480, v482(v481))
	end
	for _ = 1, p_u_277.scatter.draws do
		local v483 = v280:next()
		local v484 = v280:next()
		local v485 = v280:next()
		local v486 = v280:next()
		local v487 = (v483 * 2 - 1) * v_u_282
		local v488 = (v484 * 2 - 1) * v_u_282
		local v489 = v486 * 360
		local v490 = math.floor(v489)
		if not v_u_336(v487, v488, v480) then
			continue
		end
		local v491 = v_u_5.ground(p_u_276, v487, v488)
		local v_u_492 = p_u_277.zones[v491]
		if v_u_492 == nil then
			continue
		end
		local v493 = 0
		for _, v494 in v_u_492.weights do
			v493 = v493 + v494.weight
		end
		local v495 = v485 * v493
		local v496 = v_u_492.weights[#v_u_492.weights].kind
		for _, v497 in v_u_492.weights do
			v495 = v495 - v497.weight
			if v495 >= 0 then
				continue
			end
			v496 = v497.kind
		end
		local v498 = p_u_277.kinds[v496]
		local v_u_499 = v_u_25.reach(v498)
		if not v_u_336(v487, v488, v_u_499) then
			break
		end
		local v500 = v_u_499 + v_u_283 + v_u_281.crossRole
		if v_u_357(v487, v488, math.max(v477, v500), function(p501, p502)
			-- upvalues: (copy) v_u_281, (copy) v_u_492, (copy) v_u_499
			local v503 = p501.piece.role
			if v503 == "blocker" then
				local v504
				if p501.fixed then
					v504 = v_u_281.fromFixed
				else
					v504 = v_u_492.spacing
				end
				return p502 < v504
			else
				local v505
				if v503 == "climb" then
					v505 = v_u_281.crossRole
				else
					v505 = v_u_281.hideFromBlocker
				end
				return p502 - v_u_499 - p501.clearR < v505
			end
		end) or not v_u_320(v487, v488, v_u_499) then
			break
		end
		local v506, v507 = v_u_25.ground(p_u_275, v498, v487, v488, v490, v_u_281)
		if not v506 then
			break
		end
		local v508 = v_u_329(v496, v498, "blocker", v487, v488, v490, v507, #v285 + 1)
		table.insert(v285, v508)
		v_u_306(v508, v498, false)
	end
	local v509 = p_u_277.grove
	if v509 then
		local v510 = v509.pathTo or 0
		local v511 = v509.faceWithin or 0
		local v512 = v509.pathFrom
		local v513 = math.max(v510, v511, v512) + 1
		v476("climb", "ClimbOak", v509, v286, v_u_4.new(v_u_2.fork(p279, "blockers:grove")), v_u_4.new(v_u_2.fork(p279, "blockers:grove:topUp")), (v_u_259(p_u_275, v513)))
	end
	return v285, v286, v287
end
return v_u_25