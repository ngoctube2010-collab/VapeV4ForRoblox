local v1 = require("../Config/Look/Rain")
local v2 = {}
local v_u_3 = v1.splash
local v_u_4 = v1.cells.minRate
local v_u_5 = v_u_3.lifetime[2]
function v2.window(p6, p7, p8, p9, p10) -- name: window
	local v11 = p10.snap
	local v12 = p8 / v11 + 0.5
	local v13 = math.floor(v12) * v11
	local v14 = p10.snap
	local v15 = p9 / v14 + 0.5
	local v16 = math.floor(v15) * v14
	if p6 == nil or p7 == nil then
		return v13, v16, true, true
	else
		local v17 = p8 - p6
		local v18 = math.abs(v17)
		local v19 = p9 - p7
		local v20 = math.abs(v19)
		if p10.jump < v18 or p10.jump < v20 then
			return v13, v16, true, true
		elseif p10.recentre < v18 or p10.recentre < v20 then
			return v13, v16, v13 ~= p6 and true or v16 ~= p7, false
		else
			return p6, p7, false, false
		end
	end
end
function v2.nearRects(p21, p22, p23) -- name: nearRects
	local v24 = p23.grid
	local v25 = math.floor(v24)
	local v26 = math.max(1, v25)
	local v27 = p23.size
	local v28 = (v26 - 1) / 2
	local v29 = {}
	for v30 = 0, v26 - 1 do
		for v31 = 0, v26 - 1 do
			local v32 = v31 - v28
			local v33 = v30 - v28
			local v34 = -v33
			local v35 = math.atan2(v32, v34)
			local v36 = math.deg(v35) % 360
			local v37 = {
				["i"] = v32,
				["j"] = v33
			}
			local v38 = math.abs(v32)
			local v39 = math.abs(v33)
			v37.ring = math.max(v38, v39)
			v37.steps = math.abs(v32) + math.abs(v33)
			v37.bearing = v32 == 0 and v33 == 0 and 0 or v36
			table.insert(v29, v37)
		end
	end
	table.sort(v29, function(p40, p41)
		if p40.ring == p41.ring then
			if p40.steps == p41.steps then
				return p40.bearing < p41.bearing
			else
				return p40.steps < p41.steps
			end
		else
			return p40.ring < p41.ring
		end
	end)
	local v42 = {}
	for _, v43 in v29 do
		local v44 = p21 + v43.i * v27 - v27 / 2
		local v45 = p22 + v43.j * v27 - v27 / 2
		local v46 = {
			["x0"] = v44,
			["z0"] = v45,
			["x1"] = v44 + v27,
			["z1"] = v45 + v27
		}
		table.insert(v42, v46)
	end
	return v42
end
function v2.farRects(p47, p48, p49, p50) -- name: farRects
	if not p49.far then
		return {}
	end
	local v51 = p49.grid * p49.size / 2
	local v52 = v51 + p50.ring
	return {
		{
			["x0"] = p47 - v52,
			["z0"] = p48 - v52,
			["x1"] = p47 + v52,
			["z1"] = p48 - v51
		},
		{
			["x0"] = p47 + v51,
			["z0"] = p48 - v51,
			["x1"] = p47 + v52,
			["z1"] = p48 + v51
		},
		{
			["x0"] = p47 - v52,
			["z0"] = p48 + v51,
			["x1"] = p47 + v52,
			["z1"] = p48 + v52
		},
		{
			["x0"] = p47 - v52,
			["z0"] = p48 - v51,
			["x1"] = p47 - v51,
			["z1"] = p48 + v51
		}
	}
end
function v2.quarters(p53) -- name: quarters
	local v54 = (p53.x0 + p53.x1) / 2
	local v55 = (p53.z0 + p53.z1) / 2
	return {
		{
			["x0"] = p53.x0,
			["z0"] = p53.z0,
			["x1"] = v54,
			["z1"] = v55
		},
		{
			["x0"] = v54,
			["z0"] = p53.z0,
			["x1"] = p53.x1,
			["z1"] = v55
		},
		{
			["x0"] = p53.x0,
			["z0"] = v55,
			["x1"] = v54,
			["z1"] = p53.z1
		},
		{
			["x0"] = v54,
			["z0"] = v55,
			["x1"] = p53.x1,
			["z1"] = p53.z1
		}
	}
end
function v2.columns(p56, p57) -- name: columns
	local v58 = p56.x0 / p57 - 1e-6
	local v59 = math.ceil(v58)
	local v60 = p56.x1 / p57 + 1e-6
	local v61 = math.floor(v60)
	local v62 = p56.z0 / p57 - 1e-6
	local v63 = math.ceil(v62)
	local v64 = p56.z1 / p57 + 1e-6
	local v65 = {}
	for v66 = v63, math.floor(v64) do
		for v67 = v59, v61 do
			local v68 = { v67 * p57, v66 * p57 }
			table.insert(v65, v68)
		end
	end
	return v65
end
function v2.key(p69, p70, p71) -- name: key
	local v72 = p69 / p71 + 0.5
	local v73 = math.floor(v72)
	local v74 = p70 / p71 + 0.5
	local v75 = math.floor(v74)
	return (v73 + 1048576) * 2097152 + (v75 + 1048576)
end
function v2.narrow(p76, p77, p78, p79, p80, p81, p82) -- name: narrow
	local v83 = math.abs(p79)
	local v84 = math.abs(p80)
	local v85 = math.abs(p81)
	if v83 <= v84 and v85 <= v84 then
		p77 = p78
	elseif v85 <= v83 then
		p76 = p77
		p77 = p78
	end
	return math.min(p76, p77) < p82
end
function v2.planWidth(p86, p87, p88, p89, p90, p91, p92, p93, p94) -- name: planWidth
	local v95 = { p89 * p86, p91 * p87, p93 * p88 }
	local v96 = { p90 * p86, p92 * p87, p94 * p88 }
	local v97 = (1 / 0)
	for v98 = 1, 3 do
		local v99 = v95[v98] * v95[v98] + v96[v98] * v96[v98]
		local v100 = math.sqrt(v99)
		if v100 <= 1e-9 then
			continue
		end
		local v101 = -v96[v98] / v100
		local v102 = v95[v98] / v100
		local v103 = v95[1] * v101 + v96[1] * v102
		local v104 = 0 + math.abs(v103)
		local v105 = v95[2] * v101 + v96[2] * v102
		local v106 = v104 + math.abs(v105)
		local v107 = v95[3] * v101 + v96[3] * v102
		local v108 = v106 + math.abs(v107)
		v97 = math.min(v97, v108)
	end
	return v97 == (1 / 0) and 0 or v97
end
function v2.judge(p109, p110, p111, p112, p113, p114) -- name: judge
	local v115 = p110 + p111.topAbove
	local v116 = 0
	local v117 = 0
	for v118 in p109 do
		v116 = v116 + 1
		v117 = math.max(v117, v118)
	end
	if v116 == 0 or v116 < v117 then
		return {
			["state"] = "unknown",
			["covered"] = false,
			["mixed"] = false,
			["floor"] = nil,
			["emitY"] = nil,
			["fall"] = 0,
			["lifetime"] = 0,
			["splash"] = false,
			["floor"] = v115,
			["emitY"] = v115
		}
	end
	local v119 = v115 - p111.minFall
	local v120 = v115 - p111.maxFall
	local v121 = 0
	local v122 = (1 / 0)
	local v123 = false
	local v124 = false
	for _, v125 in p109 do
		if v125.kind == "narrow" then
			continue
		end
		local v126
		if v125.kind == "none" then
			v126 = nil
		else
			v126 = v125.top
		end
		if v126 and v119 <= v126 then
			v123 = true
		else
			v121 = v121 + 1
			v122 = math.min(v122, v126 or v120)
			if v125.kind == "part" then
				continue
			end
			v124 = true
		end
	end
	if v123 then
		return {
			["state"] = "off",
			["covered"] = true,
			["mixed"] = nil,
			["floor"] = nil,
			["emitY"] = nil,
			["fall"] = 0,
			["lifetime"] = 0,
			["splash"] = false,
			["mixed"] = v121 > 0,
			["floor"] = v115,
			["emitY"] = v115
		}
	end
	if v121 == 0 then
		return {
			["state"] = "off",
			["covered"] = false,
			["mixed"] = false,
			["floor"] = nil,
			["emitY"] = nil,
			["fall"] = 0,
			["lifetime"] = 0,
			["splash"] = false,
			["floor"] = v115,
			["emitY"] = v115
		}
	end
	local v127 = not v124 and (-1 / 0) or v122 + p111.groundStuds
	local v128 = v122
	for _, v129 in p109 do
		local v130 = v129.top
		if v129.kind ~= "part" or (not v130 or (v127 >= v130 or v122 >= v130)) then
			continue
		end
		v122 = v130
	end
	local v131 = v122 - v128 > p111.mixStuds
	local v132 = v122 + p111.maxFall
	local v133 = math.min(v115, v132)
	local v134 = v133 - v122
	if v134 < p111.minFall then
		return {
			["state"] = "off",
			["covered"] = false,
			["mixed"] = nil,
			["floor"] = nil,
			["emitY"] = nil,
			["fall"] = nil,
			["lifetime"] = 0,
			["splash"] = false,
			["mixed"] = v131,
			["floor"] = v122,
			["emitY"] = v133,
			["fall"] = v134
		}
	end
	local v135 = math.rad(p113)
	local v136 = v134 / math.cos(v135) / math.max(p112, 1e-6)
	local v137 = p110 - v122
	local v138 = p114 and not v131
	if v138 then
		if v137 >= 0 then
			v138 = v137 <= p111.splashBelow
		else
			v138 = false
		end
	end
	return {
		["state"] = "open",
		["covered"] = false,
		["mixed"] = nil,
		["floor"] = nil,
		["emitY"] = nil,
		["fall"] = nil,
		["lifetime"] = nil,
		["splash"] = nil,
		["mixed"] = v131,
		["floor"] = v122,
		["emitY"] = v133,
		["fall"] = v134,
		["lifetime"] = v136,
		["splash"] = v138
	}
end
function v2.splitOrder(p139, p140, p141, p142, p143) -- name: splitOrder
	local v144 = {}
	if p143 <= 0 then
		return v144
	end
	local v145 = {}
	for v146, v147 in p139 do
		local v148 = p140[v146]
		if not v148 or (not v148.mixed or v148.state == "unknown") then
			continue
		end
		local v149 = v147.x0 - p141
		local v150 = p141 - v147.x1
		local v151 = math.max(v149, 0, v150)
		local v152 = v147.z0 - p142
		local v153 = p142 - v147.z1
		local v154 = math.max(v152, 0, v153)
		local v155 = (v147.x0 + v147.x1) / 2 - p141
		local v156 = (v147.z0 + v147.z1) / 2 - p142
		local v157 = {
			["index"] = v146,
			["near"] = v151 * v151 + v154 * v154,
			["centre"] = v155 * v155 + v156 * v156
		}
		table.insert(v145, v157)
	end
	table.sort(v145, function(p158, p159)
		if p158.near == p159.near then
			if p158.centre == p159.centre then
				return p158.index < p159.index
			else
				return p158.centre < p159.centre
			end
		else
			return p158.near < p159.near
		end
	end)
	local v160 = math.floor(p143)
	local v161 = #v145
	for v162 = 1, math.min(v160, v161) do
		local v163 = v145[v162].index
		table.insert(v144, v163)
	end
	return v144
end
function v2.rates(p164, p165, p166, p167, p168) -- name: rates
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4
	local v169 = math.max(p166, 0) * math.clamp(p167, 0, 1)
	local v170 = #p164
	local v171 = table.create(v170, 0)
	local v172 = 0
	for v173, v174 in p164 do
		local v175
		if v174.lifetime > 0 and v174.area > 0 then
			v175 = p165.density * v174.area / 256 * v169
			if v174.far then
				v175 = v175 * (not p165.far and 0 or p165.farShare)
			end
		else
			v175 = 0
		end
		v171[v173] = v175
		local v176 = v174.lifetime
		v172 = v172 + v175 * math.max(v176, 0)
	end
	local v177
	if p168 and (p165.splash and p168 > 0) then
		v177 = v_u_3.density * p168 / 256 * math.clamp(p167, 0, 1)
		v172 = v172 + v177 * v_u_5
	else
		v177 = 0
	end
	local v178
	if p165.budget < v172 then
		local v179 = p165.budget
		v178 = math.max(v179, 0) / v172
	else
		v178 = 1
	end
	local v180 = #p164
	local v181 = table.create(v180, 0)
	local v182 = 0
	for v183, v184 in p164 do
		local v185 = v171[v183] * v178
		local v186 = v185 < v_u_4 and 0 or v185
		v181[v183] = v186
		local v187 = v184.lifetime
		v182 = v182 + v186 * math.max(v187, 0)
	end
	if p168 then
		local v188 = v177 * v178
		local v189 = v188 < v_u_4 and 0 or v188
		v181[#p164 + 1] = v189
		v182 = v182 + v189 * v_u_5
	end
	return v181, v178, v182
end
function v2.upwind(p190, p191, p192) -- name: upwind
	local v193 = math.rad(p191)
	local v194 = p190 * math.tan(v193) / 2
	local v195 = math.rad(p192)
	return -math.sin(v195) * v194, math.cos(v195) * v194
end
local v_u_196 = table.freeze({
	["windYawDeg"] = 0,
	["rate"] = 1
})
function v2.mapRow(p197, p198) -- name: mapRow
	-- upvalues: (copy) v_u_196
	local v199 = p197.default or v_u_196
	local v200
	if p198 then
		v200 = p197[p198]
	else
		v200 = nil
	end
	local v201 = v200 or v199
	local v202 = nil
	local v203 = v199.look
	local v204
	if v200 then
		v204 = v200.look
	else
		v204 = nil
	end
	if v203 or v204 then
		local v205 = v203 or {}
		local v206 = v204 or {}
		v202 = {}
		local v207
		if v206.tint == nil then
			v207 = v205.tint
		else
			v207 = v206.tint
		end
		v202.tint = v207
		local v208
		if v206.tintAmount == nil then
			v208 = v205.tintAmount
		else
			v208 = v206.tintAmount
		end
		v202.tintAmount = v208
		local v209
		if v206.densityAdd == nil then
			v209 = v205.densityAdd
		else
			v209 = v206.densityAdd
		end
		v202.densityAdd = v209
	end
	local v210 = {
		["windYawDeg"] = v201.windYawDeg,
		["rate"] = v201.rate
	}
	local v211
	if v201.color == nil then
		v211 = v199.color
	else
		v211 = v201.color
	end
	v210.color = v211
	v210.look = v202
	return v210
end
return v2