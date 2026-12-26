local v_u_1 = require("../Config/Ui").touchEdit
local v_u_2 = v_u_1.percent
local v_u_3 = table.clone(v_u_1.ids)
local v_u_4 = {}
local v_u_5 = {}
for _, v6 in v_u_3 do
	v_u_4[v6] = true
end
v_u_5.ids = table.freeze(v_u_3)
local function v_u_25(p7) -- name: decodeEntry
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v8 = string.split(p7, ",")
	if #v8 == 1 then
		local v9 = v8[1]
		local v10
		if string.match(v9, "^%d+$") == nil or #v9 > 6 then
			v10 = nil
		else
			v10 = tonumber(v9)
		end
		if v10 ~= nil and v10 ~= 100 then
			local v11
			if v_u_2.min <= v10 and v10 <= v_u_2.max then
				v11 = v10 % v_u_2.step == 0
			else
				v11 = false
			end
			if v11 then
				return {
					["pct"] = v10
				}
			end
		end
		return nil
	end
	if #v8 ~= 2 and #v8 ~= 3 then
		return nil
	end
	local v12 = v8[1]
	local v13 = string.sub(v12, 1, 1)
	local v14 = string.sub(v12, 2)
	local v15
	if string.match(v14, "^%d+$") == nil or #v14 > 6 then
		v15 = nil
	else
		v15 = tonumber(v14)
	end
	local v16
	if v15 == nil or (v_u_1.coordMax < v15 or v13 ~= "l" and v13 ~= "r") then
		v16 = nil
		v15 = nil
	else
		v16 = v13 == "r"
	end
	local v17 = v8[2]
	local v18 = string.sub(v17, 1, 1)
	local v19 = string.sub(v17, 2)
	local v20
	if string.match(v19, "^%d+$") == nil or #v19 > 6 then
		v20 = nil
	else
		v20 = tonumber(v19)
	end
	local v21
	if v20 == nil or (v_u_1.coordMax < v20 or v18 ~= "t" and v18 ~= "b") then
		v21 = nil
		v20 = nil
	else
		v21 = v18 == "b"
	end
	if v16 == nil or (v15 == nil or (v21 == nil or v20 == nil)) then
		return nil
	end
	local v22
	if #v8 == 3 then
		local v23 = v8[3]
		if string.match(v23, "^%d+$") == nil or #v23 > 6 then
			v22 = nil
		else
			v22 = tonumber(v23)
		end
		if v22 == nil or v22 == 100 then
			return nil
		else
			local v24
			if v_u_2.min <= v22 and v22 <= v_u_2.max then
				v24 = v22 % v_u_2.step == 0
			else
				v24 = false
			end
			if v24 then
				return {
					["pct"] = v22,
					["at"] = {
						["right"] = v16,
						["bottom"] = v21,
						["x"] = v15,
						["y"] = v20
					}
				}
			else
				return nil
			end
		end
	else
		v22 = 100
		return {
			["pct"] = v22,
			["at"] = {
				["right"] = v16,
				["bottom"] = v21,
				["x"] = v15,
				["y"] = v20
			}
		}
	end
end
local function v_u_35(p26, p27) -- name: entries
	-- upvalues: (copy) v_u_1, (copy) v_u_25, (copy) v_u_4
	if type(p26) ~= "string" then
		return nil
	end
	local v28 = #p26
	local v29
	if p27 then
		v29 = v_u_1.maxChars
	else
		v29 = v_u_1.maxChars * 4
	end
	if v29 < v28 then
		return not p27 and {} or nil
	end
	local v30 = {}
	if p26 == "" then
		return v30
	end
	for _, v31 in string.split(p26, ";") do
		local v32, v33 = string.match(v31, "^(%a+):(.+)$")
		local v34
		if v32 and v33 then
			v34 = v_u_25(v33)
		else
			v34 = nil
		end
		if v32 == nil or (v34 == nil or (not v_u_4[v32] or v30[v32] ~= nil)) then
			if not p27 then
				continue
			end
			return nil
		end
		v30[v32] = v34
	end
	return v30
end
function v_u_5.encode(p36) -- name: encode
	-- upvalues: (copy) v_u_3
	local v37 = {}
	for _, v38 in v_u_3 do
		local v39 = p36[v38]
		if v39 == nil then
			continue
		end
		local v40 = v39.at
		local v41
		if v40 then
			v41 = string.format("%s%d,%s%d", v40.right and "r" or "l", v40.x, v40.bottom and "b" or "t", v40.y)
			if v39.pct ~= 100 then
				v41 = v41 .. string.format(",%d", v39.pct)
			end
		else
			if v39.pct == 100 then
				continue
			end
			v41 = string.format("%d", v39.pct)
		end
		local v42 = ("%*:%*"):format(v38, v41)
		table.insert(v37, v42)
	end
	return table.concat(v37, ";")
end
function v_u_5.decode(p43) -- name: decode
	-- upvalues: (copy) v_u_35
	return v_u_35(p43, false) or {}
end
function v_u_5.accept(p44) -- name: accept
	-- upvalues: (copy) v_u_35, (copy) v_u_5
	local v45 = v_u_35(p44, true)
	if v45 == nil or v_u_5.encode(v45) ~= p44 then
		return nil
	else
		return p44
	end
end
function v_u_5.clean(p46) -- name: clean
	-- upvalues: (copy) v_u_5
	return v_u_5.encode(v_u_5.decode(p46))
end
local function v_u_51(p47, p48) -- name: inside
	local v49 = p48.safe
	local v50
	if p47.x >= v49.x - 0.01 and (p47.y >= v49.y - 0.01 and p47.x + p47.w <= v49.x + v49.w + 0.01) then
		v50 = p47.y + p47.h <= v49.y + v49.h + 0.01
	else
		v50 = false
	end
	return v50
end
local function v_u_66(p52, p53) -- name: clamp
	local v54 = p53.safe
	local v55 = {}
	local v56 = p52.x
	local v57 = v54.x
	local v58 = v54.x
	local v59 = v54.x + v54.w - p52.w
	local v60 = math.max(v58, v59)
	v55.x = math.clamp(v56, v57, v60)
	local v61 = p52.y
	local v62 = v54.y
	local v63 = v54.y
	local v64 = v54.y + v54.h - p52.h
	local v65 = math.max(v63, v64)
	v55.y = math.clamp(v61, v62, v65)
	v55.w = p52.w
	v55.h = p52.h
	return v55
end
local function v_u_77(p67, p68) -- name: cornerOf
	local v69 = p67.safe
	local v70 = p68.x + p68.w / 2
	local v71 = p68.y + p68.h / 2
	local v72 = v69.x + v69.w / 2 < v70
	local v73 = v69.y + v69.h / 2 < v71
	local v74 = {
		["right"] = v72,
		["bottom"] = v73
	}
	local v75
	if v72 then
		v75 = v69.x + v69.w - (p68.x + p68.w)
	else
		v75 = p68.x - v69.x
	end
	v74.x = v75
	local v76
	if v73 then
		v76 = v69.y + v69.h - (p68.y + p68.h)
	else
		v76 = p68.y - v69.y
	end
	v74.y = v76
	return v74
end
local function v_u_85(p78, p79, p80) -- name: rectAt
	local v81 = p78.safe
	local v82 = {}
	local v83
	if p79.right then
		v83 = v81.x + v81.w - p79.x - p80
	else
		v83 = v81.x + p79.x
	end
	v82.x = v83
	local v84
	if p79.bottom then
		v84 = v81.y + v81.h - p79.y - p80
	else
		v84 = v81.y + p79.y
	end
	v82.y = v84
	v82.w = p80
	v82.h = p80
	return v82
end
local function v_u_102(p86, p87, p88) -- name: spotOf
	-- upvalues: (copy) v_u_1, (copy) v_u_66, (copy) v_u_85, (copy) v_u_77, (copy) v_u_51
	local v89 = p86.elements[p87]
	local v90 = v89.rect
	if p88 == nil then
		return {
			["rect"] = nil,
			["face"] = nil,
			["moved"] = false,
			["custom"] = false,
			["rect"] = v90,
			["face"] = v89.face
		}
	end
	local v91 = p88.pct
	local v92 = p86.safe
	local v93 = v92.w
	local v94 = v92.h
	local v95 = math.min(v93, v94)
	local v96 = v89.face * v91 / 100
	local v97 = math.min(v96, v95)
	local v98 = v_u_1.target
	local v99 = math.max(v97, v98)
	local v100 = p88.at
	local v101
	if v100 then
		v101 = v_u_66(v_u_85(p86, v100, v99), p86)
	else
		v101 = v_u_85(p86, v_u_77(p86, v89.rect), v99)
		if v_u_51(v89.rect, p86) then
			v101 = v_u_66(v101, p86)
		end
	end
	return {
		["rect"] = nil,
		["face"] = nil,
		["moved"] = nil,
		["custom"] = true,
		["rect"] = v101,
		["face"] = v97,
		["moved"] = v100 ~= nil
	}
end
local function v_u_124(p_u_103, p_u_104, p_u_105, p106) -- name: settle
	-- upvalues: (copy) v_u_66
	for _, v107 in p_u_104 do
		local v108
		if p_u_103.x < v107.x + v107.w + 0 and (v107.x < p_u_103.x + p_u_103.w + 0 and p_u_103.y < v107.y + v107.h + 0) then
			v108 = v107.y < p_u_103.y + p_u_103.h + 0
		else
			v108 = false
		end
		if not v108 then
			continue
		end
		v109 = false
	end
	local v109 = true
	if v109 then
		return p_u_103
	end
	local v_u_110 = nil
	local v_u_111 = p106 * p106
	local function v121(p112, p113) -- name: try
		-- upvalues: (ref) v_u_66, (copy) p_u_103, (copy) p_u_105, (ref) v_u_111, (copy) p_u_104, (ref) v_u_110
		local v114 = v_u_66({
			["x"] = p112,
			["y"] = p113,
			["w"] = p_u_103.w,
			["h"] = p_u_103.h
		}, p_u_105)
		local v115 = v114.x - p_u_103.x
		local v116 = v114.y - p_u_103.y
		local v117 = v115 * v115 + v116 * v116
		if v117 < v_u_111 then
			for _, v118 in p_u_104 do
				local v119
				if v114.x < v118.x + v118.w + 0 and (v118.x < v114.x + v114.w + 0 and v114.y < v118.y + v118.h + 0) then
					v119 = v118.y < v114.y + v114.h + 0
				else
					v119 = false
				end
				if not v119 then
					continue
				end
				v120 = false
			end
			local v120 = true
			if v120 then
				v_u_110 = v114
				v_u_111 = v117
			end
		end
	end
	local v122 = v_u_110
	for _, v123 in p_u_104 do
		v121(v123.x - p_u_103.w - 0.01, p_u_103.y)
		v121(v123.x + v123.w + 0.01, p_u_103.y)
		v121(p_u_103.x, v123.y - p_u_103.h - 0.01)
		v121(p_u_103.x, v123.y + v123.h + 0.01)
	end
	return v122
end
local function v_u_158(p_u_125, p126, p127) -- name: placeOnce
	-- upvalues: (copy) v_u_3, (copy) v_u_102, (copy) v_u_124, (copy) v_u_1
	local v_u_128 = {}
	local v_u_129 = {}
	local v130 = {}
	local v131 = 0
	for _, v132 in v_u_3 do
		local v133 = p126[v132]
		if p_u_125.elements[v132] == nil then
			continue
		end
		if v133 == nil or p127[v132] then
			local v134 = p_u_125.elements[v132]
			v_u_128[v132] = {
				["rect"] = nil,
				["face"] = nil,
				["moved"] = false,
				["custom"] = false,
				["rect"] = v134.rect,
				["face"] = v134.face
			}
			table.insert(v_u_129, v132)
		elseif v133.at == nil then
			v131 = v131 + 1
			table.insert(v130, v131, v132)
		else
			table.insert(v130, v132)
		end
	end
	local v_u_135 = {}
	for v136 in p_u_125.locks do
		table.insert(v_u_135, v136)
	end
	table.sort(v_u_135)
	for _, v137 in v130 do
		local v_u_138 = p_u_125.elements[v137]
		local v_u_139 = v_u_102(p_u_125, v137, p126[v137])
		local v150 = v_u_124(v_u_139.rect, (function(p140) -- name: blockers
			-- upvalues: (copy) v_u_129, (copy) v_u_128, (copy) v_u_139, (copy) v_u_138, (copy) p_u_125, (copy) v_u_135
			local v141 = {}
			for _, v142 in v_u_129 do
				local v143 = v_u_128[v142]
				if p140 and not (v_u_139.moved or v143.moved) then
					local v144 = v_u_138.rect
					local v145 = p_u_125.elements[v142].rect
					local v146
					if v144.x < v145.x + v145.w + 0 and (v145.x < v144.x + v144.w + 0 and v144.y < v145.y + v145.h + 0) then
						v146 = v145.y < v144.y + v144.h + 0
					else
						v146 = false
					end
					if v146 then
						continue
					end
				end
				local v147 = v143.rect
				table.insert(v141, v147)
			end
			for _, v148 in v_u_135 do
				local v149 = p_u_125.locks[v148]
				table.insert(v141, v149)
			end
			return v141
		end)(true), p_u_125, v_u_1.settleReach)
		if v150 and v150 ~= v_u_139.rect then
			local v151 = v_u_124
			local v152 = v_u_139.rect
			local v153 = {}
			for _, v154 in v_u_129 do
				local v155 = v_u_128[v154].rect
				table.insert(v153, v155)
			end
			for _, v156 in v_u_135 do
				local v157 = p_u_125.locks[v156]
				table.insert(v153, v157)
			end
			v150 = v151(v152, v153, p_u_125, v_u_1.settleReach)
		end
		if v150 == nil then
			p127[v137] = true
			return v_u_128, false
		end
		v_u_139.moved = v_u_139.moved or v150 ~= v_u_139.rect
		v_u_139.rect = v150
		v_u_128[v137] = v_u_139
		table.insert(v_u_129, v137)
	end
	return v_u_128, true
end
function v_u_5.resolve(p159, p160) -- name: resolve
	-- upvalues: (copy) v_u_3, (copy) v_u_158
	local v161 = p160 or {}
	local v162 = {}
	for _ = 1, #v_u_3 + 1 do
		local v163, v164 = v_u_158(p159, v161, v162)
		if not v164 then
			continue
		end
		return v163
	end
	return v_u_158(p159, {}, {})
end
function v_u_5.covers(p165, p166, p167, p168, p169) -- name: covers
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	local v170 = p165.elements[p167]
	local v171
	if p169 then
		local v172 = p168.w - v170.rect.w
		v171 = math.abs(v172) < 0.01
	else
		v171 = p169
	end
	if not v171 then
		local v173 = {}
		for v174 in p165.locks do
			table.insert(v173, v174)
		end
		table.sort(v173)
		for _, v175 in v173 do
			local v176 = p165.locks[v175]
			local v177
			if v171 then
				v177 = 0
			elseif p169 then
				local v178 = v170.rect
				local v179 = v176.x - (v178.x + v178.w)
				local v180 = v178.x - (v176.x + v176.w)
				local v181 = math.max(v179, v180, 0)
				local v182 = v176.y - (v178.y + v178.h)
				local v183 = v178.y - (v176.y + v176.h)
				local v184 = math.max(v182, v183, 0)
				local v185 = math.max(v181, v184)
				if v_u_1.gap <= v185 then
					v177 = v_u_1.gap
				else
					local v186 = v185 - 0.01
					v177 = math.max(v186, 0)
				end
			else
				v177 = v_u_1.gap
			end
			local v187
			if p168.x < v176.x + v176.w + v177 and (v176.x < p168.x + p168.w + v177 and p168.y < v176.y + v176.h + v177) then
				v187 = v176.y < p168.y + p168.h + v177
			else
				v187 = false
			end
			if not v187 then
				continue
			end
			return v175
		end
	end
	for _, v188 in v_u_3 do
		local v189 = p166[v188]
		if v188 == p167 or not (v189 and p165.elements[v188]) then
			continue
		end
		local v190 = p169 and not v189.moved
		if v190 then
			local v191 = v170.rect
			local v192 = p165.elements[v188].rect
			if v191.x < v192.x + v192.w + 0 and (v192.x < v191.x + v191.w + 0 and v191.y < v192.y + v192.h + 0) then
				v190 = v192.y < v191.y + v191.h + 0
			else
				v190 = false
			end
		end
		local v193 = not v190
		if v193 then
			v193 = v189.custom or not v171
		end
		if not v193 then
			continue
		end
		local v194 = v189.rect
		local v195 = v189.rect
		local v196
		if v171 then
			v196 = 0
		elseif p169 then
			local v197 = v170.rect
			local v198 = v195.x - (v197.x + v197.w)
			local v199 = v197.x - (v195.x + v195.w)
			local v200 = math.max(v198, v199, 0)
			local v201 = v195.y - (v197.y + v197.h)
			local v202 = v197.y - (v195.y + v195.h)
			local v203 = math.max(v201, v202, 0)
			local v204 = math.max(v200, v203)
			if v_u_1.gap <= v204 then
				v196 = v_u_1.gap
			else
				local v205 = v204 - 0.01
				v196 = math.max(v205, 0)
			end
		else
			v196 = v_u_1.gap
		end
		local v206
		if p168.x < v194.x + v194.w + v196 and (v194.x < p168.x + p168.w + v196 and p168.y < v194.y + v194.h + v196) then
			v206 = v194.y < p168.y + p168.h + v196
		else
			v206 = false
		end
		if not v206 then
			continue
		end
		return v188
	end
	return nil
end
function v_u_5.snap(p207, p208, p209) -- name: snap
	-- upvalues: (copy) v_u_85, (copy) v_u_77, (copy) v_u_51, (copy) v_u_66, (copy) v_u_1
	local v210 = p207.safe
	local v211 = p207.elements[p208]
	local v212 = p209.w
	local v213 = v_u_85(p207, v_u_77(p207, v211.rect), v212)
	if v_u_51(v211.rect, p207) then
		v213 = v_u_66(v213, p207)
	end
	local v214 = v213.x + v213.w / 2
	local v215 = v213.y + v213.h / 2
	local v216 = p209.x + p209.w / 2
	local v217 = p209.y + p209.h / 2
	local v218 = v216 - v214
	local v219 = v217 - v215
	if v218 * v218 + v219 * v219 <= v_u_1.defaultPull * v_u_1.defaultPull then
		return v213, true
	end
	local v220 = v_u_66
	local v221 = v216 - v210.x
	local v222 = v221 / v_u_1.grid
	local v223 = math.round(v222) * v_u_1.grid
	local v224 = v221 - v223
	if math.abs(v224) <= v_u_1.gridPull then
		v221 = v223
	end
	local v225 = v221 + v210.x
	local v226 = v217 - v210.y
	local v227 = v226 / v_u_1.grid
	local v228 = math.round(v227) * v_u_1.grid
	local v229 = v226 - v228
	if math.abs(v229) <= v_u_1.gridPull then
		v226 = v228
	end
	local v230 = v226 + v210.y
	local v231 = p209.w
	local v232 = p209.h
	return v220({
		["x"] = v225 - v231 / 2,
		["y"] = v230 - v232 / 2,
		["w"] = v231,
		["h"] = v232
	}, p207), false
end
function v_u_5.percent(p233, p234) -- name: percent
	local v235 = p233[p234]
	return not v235 and 100 or v235.pct
end
function v_u_5.drop(p236, p237, p238, p239) -- name: drop
	-- upvalues: (copy) v_u_5, (copy) v_u_77, (copy) v_u_1, (copy) v_u_102
	local v240, v241 = v_u_5.snap(p236, p238, p239)
	local v242 = v_u_5.percent(p237, p238)
	local v243
	if v241 then
		if v242 == 100 then
			v243 = nil
		else
			v243 = {
				["pct"] = v242
			}
		end
	else
		local v244 = v_u_77(p236, v240)
		local v245 = v244.x
		local v246 = math.round(v245)
		local v247 = v_u_1.coordMax
		v244.x = math.clamp(v246, 0, v247)
		local v248 = v244.y
		local v249 = math.round(v248)
		local v250 = v_u_1.coordMax
		v244.y = math.clamp(v249, 0, v250)
		v243 = {
			["pct"] = v242,
			["at"] = v244
		}
		v240 = v_u_102(p236, p238, v243).rect
	end
	local v251 = v_u_5.covers(p236, v_u_5.resolve(p236, p237), p238, v240, v241)
	if v251 then
		return p237, v251
	end
	local v252 = table.clone(p237)
	if v243 then
		v252[p238] = v243
	else
		v252[p238] = nil
	end
	return v252, nil
end
function v_u_5.resize(p253, p254, p255, p256) -- name: resize
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_102
	local v257 = p254[p255]
	local v258 = v_u_5.percent(p254, p255)
	local v259 = p256 > 0
	local v260
	if v259 then
		v260 = v_u_2.step
	else
		v260 = -v_u_2.step
	end
	local v261 = v258 + v260
	local v262 = v_u_2.min
	local v263 = v_u_2.max
	local v264 = math.clamp(v261, v262, v263)
	if v264 == v258 then
		return p254, nil
	end
	local v265
	if v257 then
		v265 = v257.at
	else
		v265 = nil
	end
	local v266 = (v264 ~= 100 or v265 ~= nil) and {
		["pct"] = v264,
		["at"] = v265
	} or nil
	if v266 == nil then
		local v267 = table.clone(p254)
		v267[p255] = nil
		return v267, nil
	end
	if v259 then
		local v268 = p253.elements[p255]
		local v269 = v_u_102(p253, p255, v266)
		if v269.face < v268.face * v264 / 100 - 0.01 then
			return p254, nil
		end
		local v270 = v_u_5.covers(p253, v_u_5.resolve(p253, p254), p255, v269.rect, v265 == nil)
		if v270 then
			return p254, v270
		end
	end
	local v271 = table.clone(p254)
	if v266 then
		v271[p255] = v266
	else
		v271[p255] = nil
	end
	return v271, nil
end
function v_u_5.reset(p272, p273) -- name: reset
	local v274 = table.clone(p272)
	v274[p273] = nil
	return v274
end
function v_u_5.placed(p275) -- name: placed
	-- upvalues: (copy) v_u_3
	local v276 = {}
	for _, v277 in v_u_3 do
		local v278 = p275[v277]
		if not (v278 and v278.custom) then
			continue
		end
		local v279 = v278.rect
		table.insert(v276, v279)
	end
	return v276
end
function v_u_5.barSpot(p280, p281, p282, p283, p284) -- name: barSpot
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	local v285 = p280.safe
	local v286 = v285.x + (v285.w - p283) / 2
	local v287 = v285.y
	local v288 = { v285.x + (v285.w - p283) / 2, v285.x, v285.x + v285.w - p283 }
	local v289 = (1 / 0)
	for _, v290 in v_u_1.barRows do
		local v291 = v285.y
		local v292 = v285.h * v290 - p284 / 2
		local v293 = v285.h - p284
		local v294 = math.max(0, v293)
		local v295 = v291 + math.clamp(v292, 0, v294)
		for _, v296 in v288 do
			local v297 = {
				["x"] = v296,
				["y"] = v295,
				["w"] = p283,
				["h"] = p284
			}
			if p282 ~= nil then
				local v298
				if p282.x < v297.x + v297.w + 0 and (v297.x < p282.x + p282.w + 0 and p282.y < v297.y + v297.h + 0) then
					v298 = v297.y < p282.y + p282.h + 0
				else
					v298 = false
				end
				if v298 then
					continue
				end
			end
			local v299 = 0
			for _, v300 in v_u_3 do
				local v301 = p281[v300]
				if not v301 then
					continue
				end
				local v302 = v301.rect
				local v303
				if v302.x < v297.x + v297.w + 0 and (v297.x < v302.x + v302.w + 0 and v302.y < v297.y + v297.h + 0) then
					v303 = v297.y < v302.y + v302.h + 0
				else
					v303 = false
				end
				if not v303 then
					continue
				end
				v299 = v299 + 1
			end
			if v299 >= v289 then
				break
			end
			v287 = v295
			v286 = v296
			v289 = v299
		end
	end
	return v286, v287
end
return v_u_5