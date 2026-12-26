local v_u_1 = require("./Rng")
local v_u_2 = {}
local v_u_3 = {
	"N",
	"E",
	"S",
	"W"
}
local v_u_4 = {
	["N"] = { 0, -1 },
	["E"] = { 1, 0 },
	["S"] = { 0, 1 },
	["W"] = { -1, 0 }
}
function v_u_2.index(p5, p6, p7) -- name: index
	return p7 * p5.cols + p6 + 1
end
function v_u_2.open(p8, p9, p10, p11) -- name: open
	-- upvalues: (copy) v_u_2
	local v12
	if p9 >= 0 and (p10 >= 0 and p9 < p8.cols) then
		v12 = p10 < p8.rows
	else
		v12 = false
	end
	if v12 then
		if p11 == "E" then
			return p8.east[v_u_2.index(p8, p9, p10)] == true
		elseif p11 == "S" then
			return p8.south[v_u_2.index(p8, p9, p10)] == true
		elseif p11 == "W" then
			local v13 = p9 - 1
			local v14
			if v13 >= 0 and (p10 >= 0 and v13 < p8.cols) then
				v14 = p10 < p8.rows
			else
				v14 = false
			end
			if v14 then
				v14 = p8.east[v_u_2.index(p8, p9 - 1, p10)] == true
			end
			return v14
		else
			local v15 = p10 - 1
			local v16
			if p9 >= 0 and (v15 >= 0 and p9 < p8.cols) then
				v16 = v15 < p8.rows
			else
				v16 = false
			end
			if v16 then
				v16 = p8.south[v_u_2.index(p8, p9, p10 - 1)] == true
			end
			return v16
		end
	else
		return false
	end
end
local function v_u_21(p17, p18, p19, p20) -- name: carve
	-- upvalues: (copy) v_u_2
	if p20 == "E" then
		p17.east[v_u_2.index(p17, p18, p19)] = true
		return
	elseif p20 == "S" then
		p17.south[v_u_2.index(p17, p18, p19)] = true
		return
	elseif p20 == "W" then
		p17.east[v_u_2.index(p17, p18 - 1, p19)] = true
	else
		p17.south[v_u_2.index(p17, p18, p19 - 1)] = true
	end
end
function v_u_2.generate(p22, p23, p24, p25) -- name: generate
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_4, (copy) v_u_21
	local v26
	if p22 >= 1 and (p23 >= 1 and p22 % 1 == 0) then
		v26 = p23 % 1 == 0
	else
		v26 = false
	end
	assert(v26, "SewerMaze.generate: a whole grid")
	local v27 = p22 * p23
	local v28 = {
		["cols"] = p22,
		["rows"] = p23,
		["east"] = table.create(v27, false),
		["south"] = table.create(v27, false)
	}
	local v29 = v_u_1.new(p24)
	local v30 = table.create(v27, false)
	local v31 = p25 or {
		["i"] = 0,
		["j"] = 0
	}
	local v32 = {
		{
			["i"] = v31.i,
			["j"] = v31.j
		}
	}
	v30[v_u_2.index(v28, v31.i, v31.j)] = true
	local v33 = table.create(4)
	while #v32 > 0 do
		local v34 = v32[#v32]
		table.clear(v33)
		for _, v35 in v_u_3 do
			local v36 = v_u_4[v35]
			local v37 = v34.i + v36[1]
			local v38 = v34.j + v36[2]
			local v39
			if v37 >= 0 and (v38 >= 0 and v37 < v28.cols) then
				v39 = v38 < v28.rows
			else
				v39 = false
			end
			if not v39 or v30[v_u_2.index(v28, v37, v38)] then
				continue
			end
			table.insert(v33, v35)
		end
		if #v33 == 0 then
			table.remove(v32)
		else
			local v40 = v33[v29:int(1, #v33)]
			local v41 = v_u_4[v40]
			local v42 = v34.i + v41[1]
			local v43 = v34.j + v41[2]
			v_u_21(v28, v34.i, v34.j, v40)
			v30[v_u_2.index(v28, v42, v43)] = true
			table.insert(v32, {
				["i"] = v42,
				["j"] = v43
			})
		end
	end
	return v28
end
function v_u_2.passages(p44) -- name: passages
	local v45 = 0
	for v46 = 1, p44.cols * p44.rows do
		if p44.east[v46] then
			v45 = v45 + 1
		end
		if not p44.south[v46] then
			continue
		end
		v45 = v45 + 1
	end
	return v45
end
function v_u_2.distances(p47, p48) -- name: distances
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	local v49 = p47.cols * p47.rows
	local v50 = table.create(v49, -1)
	v50[v_u_2.index(p47, p48.i, p48.j)] = 0
	local v51 = { p48 }
	local v52 = 1
	while v52 <= #v51 do
		local v53 = v51[v52]
		v52 = v52 + 1
		local v54 = v50[v_u_2.index(p47, v53.i, v53.j)]
		for _, v55 in v_u_3 do
			if not v_u_2.open(p47, v53.i, v53.j, v55) then
				continue
			end
			local v56 = v_u_4[v55]
			local v57 = v53.i + v56[1]
			local v58 = v53.j + v56[2]
			local v59 = v_u_2.index(p47, v57, v58)
			if v50[v59] >= 0 then
				continue
			end
			v50[v59] = v54 + 1
			table.insert(v51, {
				["i"] = v57,
				["j"] = v58
			})
		end
	end
	return v50
end
function v_u_2.path(p60, p61, p62) -- name: path
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	local v63 = v_u_2.distances(p60, p62)
	if v63[v_u_2.index(p60, p61.i, p61.j)] < 0 then
		return {}
	end
	local v64 = {
		{
			["i"] = p61.i,
			["j"] = p61.j
		}
	}
	while p61.i ~= p62.i or p61.j ~= p62.j do
		local v65 = v63[v_u_2.index(p60, p61.i, p61.j)]
		local v66 = nil
		for _, v67 in v_u_3 do
			if not v_u_2.open(p60, p61.i, p61.j, v67) then
				continue
			end
			local v68 = v_u_4[v67]
			local v69 = p61.i + v68[1]
			local v70 = p61.j + v68[2]
			if v63[v_u_2.index(p60, v69, v70)] ~= v65 - 1 then
				continue
			end
			v66 = {
				["i"] = v69,
				["j"] = v70
			}
		end
		if v66 == nil then
			return {}
		end
		table.insert(v64, v66)
		p61 = v66
	end
	return v64
end
function v_u_2.deadEnds(p71) -- name: deadEnds
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v72 = {}
	for v73 = 0, p71.rows - 1 do
		for v74 = 0, p71.cols - 1 do
			local v75 = 0
			for _, v76 in v_u_3 do
				if not v_u_2.open(p71, v74, v73, v76) then
					continue
				end
				v75 = v75 + 1
			end
			if v75 ~= 1 then
				break
			end
			table.insert(v72, {
				["i"] = v74,
				["j"] = v73
			})
		end
	end
	return v72
end
function v_u_2.centre(p77, p78, p79) -- name: centre
	return p77.x0 + (p78 + 0.5) * p77.pitch, p77.z0 + (p79 + 0.5) * p77.pitch
end
function v_u_2.cellAt(p80, p81, p82) -- name: cellAt
	local v83 = (p81 - p80.x0) / p80.pitch
	local v84 = math.floor(v83)
	local v85 = (p82 - p80.z0) / p80.pitch
	local v86 = math.floor(v85)
	if v84 < 0 or (v86 < 0 or (p80.cols <= v84 or p80.rows <= v86)) then
		return nil, nil
	else
		return v84, v86
	end
end
function v_u_2.cellBox(p87, p88, p89, p90) -- name: cellBox
	-- upvalues: (copy) v_u_2
	local v91 = p90 or 0
	local v92, v93 = v_u_2.centre(p87, p88, p89)
	local v94 = (p87.pitch - p87.wall) / 2 + v91
	return {
		["x0"] = v92 - v94,
		["x1"] = v92 + v94,
		["z0"] = v93 - v94,
		["z1"] = v93 + v94,
		["y0"] = p87.floor - v91,
		["y1"] = p87.roof + v91
	}
end
function v_u_2.volume(p95, p96) -- name: volume
	local v97 = p96 or 0
	local v98 = p95.wall / 2 + v97
	return {
		["x0"] = p95.x0 - v98,
		["x1"] = p95.x0 + p95.cols * p95.pitch + v98,
		["z0"] = p95.z0 - v98,
		["z1"] = p95.z0 + p95.rows * p95.pitch + v98,
		["y0"] = p95.floor - v97,
		["y1"] = p95.roof + v97
	}
end
function v_u_2.zones(p99) -- name: zones
	local v100 = {
		["grid"] = p99.grid,
		["entry"] = {
			["i"] = p99.entry.i,
			["j"] = p99.entry.j
		},
		["exit"] = {
			["i"] = p99.exit.i,
			["j"] = p99.exit.j
		},
		["shaft"] = {
			["x0"] = p99.shaft.x0,
			["x1"] = p99.shaft.x1,
			["z0"] = p99.shaft.z0,
			["z1"] = p99.shaft.z1,
			["top"] = p99.shaft.top
		},
		["ladder"] = {
			["top"] = p99.ladder.top,
			["reach"] = p99.ladder.reach
		},
		["margin"] = p99.margin
	}
	return v100
end
function v_u_2.zone(p101, p102) -- name: zone
	-- upvalues: (copy) v_u_2
	local v103 = p101.grid
	local v104 = p101.margin
	local v105 = v_u_2.volume(v103, v104)
	local v106
	if p102.x >= v105.x0 and (p102.x <= v105.x1 and (p102.z >= v105.z0 and (p102.z <= v105.z1 and p102.y >= v105.y0))) then
		v106 = p102.y <= v105.y1
	else
		v106 = false
	end
	if not v106 then
		local v107 = p101.shaft
		local v108 = {
			["x0"] = v107.x0,
			["x1"] = v107.x1,
			["z0"] = v107.z0,
			["z1"] = v107.z1,
			["y0"] = p101.grid.roof,
			["y1"] = v107.top
		}
		local v109
		if p102.x >= v108.x0 and (p102.x <= v108.x1 and (p102.z >= v108.z0 and (p102.z <= v108.z1 and p102.y >= v108.y0))) then
			v109 = p102.y <= v108.y1
		else
			v109 = false
		end
		return v109 and "shaft" or nil
	end
	local v110 = v_u_2.cellBox(v103, p101.exit.i, p101.exit.j, v104)
	local v111
	if p102.x >= v110.x0 and (p102.x <= v110.x1 and (p102.z >= v110.z0 and (p102.z <= v110.z1 and p102.y >= v110.y0))) then
		v111 = p102.y <= v110.y1
	else
		v111 = false
	end
	if v111 then
		return "exit"
	end
	local v112 = v_u_2.cellBox(v103, p101.entry.i, p101.entry.j, v104)
	local v113
	if p102.x >= v112.x0 and (p102.x <= v112.x1 and (p102.z >= v112.z0 and (p102.z <= v112.z1 and p102.y >= v112.y0))) then
		v113 = p102.y <= v112.y1
	else
		v113 = false
	end
	return v113 and "entry" or "maze"
end
function v_u_2.inside(p114, p115) -- name: inside
	-- upvalues: (copy) v_u_2
	return v_u_2.zone(p114, p115) ~= nil
end
function v_u_2.atTop(p116, p117) -- name: atTop
	-- upvalues: (copy) v_u_2
	if v_u_2.zone(p116, p117) ~= "exit" then
		return false
	end
	local v118 = p116.grid
	local v119 = v118.x0 + (p116.exit.i + 1) * v118.pitch - v118.wall / 2
	local _, v120 = v_u_2.centre(v118, p116.exit.i, p116.exit.j)
	local v121
	if p117.y >= p116.ladder.top and v119 - p117.x <= p116.ladder.reach then
		local v122 = p117.z - v120
		v121 = math.abs(v122) <= p116.ladder.reach
	else
		v121 = false
	end
	return v121
end
function v_u_2.below(p123, p124) -- name: below
	-- upvalues: (copy) v_u_2
	local v125 = p123.grid
	local v126 = v_u_2.volume(v125, p123.margin)
	if p124.x >= v126.x0 and (p124.x <= v126.x1 and (p124.z >= v126.z0 and (p124.z <= v126.z1 and (p124.y < v125.roof + 1 and p124.y > v126.y0 - 4)))) then
		return true
	end
	local v127 = p123.shaft
	local v128
	if p124.x >= v127.x0 and (p124.x <= v127.x1 and (p124.z >= v127.z0 and (p124.z <= v127.z1 and p124.y < v127.top - 1))) then
		v128 = p124.y >= v125.roof
	else
		v128 = false
	end
	return v128
end
function v_u_2.runs(p129, p_u_130) -- name: runs
	-- upvalues: (copy) v_u_2
	local v_u_131 = p_u_130.pitch
	local v_u_132 = p_u_130.wall
	local v133 = v_u_132 / 2
	local v_u_134 = (p_u_130.floor + p_u_130.roof) / 2
	local v_u_135 = p_u_130.roof - p_u_130.floor
	local v_u_136 = {}
	local function v147(p137, p138, p139, p140, p141, p142) -- name: along
		-- upvalues: (copy) p_u_130, (copy) v_u_131, (copy) v_u_136, (copy) v_u_134, (copy) v_u_135, (copy) v_u_132
		local v143 = p_u_130.x0 + p137 * v_u_131 + p140
		local v144 = p_u_130.x0 + p138 * v_u_131 + p141
		local v145 = v_u_136
		local v146 = {
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["axis"] = "x",
			["boundary"] = nil,
			["x"] = (v143 + v144) / 2,
			["y"] = v_u_134,
			["z"] = p_u_130.z0 + p139 * v_u_131,
			["sx"] = v144 - v143,
			["sy"] = v_u_135,
			["sz"] = v_u_132,
			["boundary"] = p142
		}
		table.insert(v145, v146)
	end
	local v148 = {}
	local function v159(p149, p150, p151, p152, p153, p154) -- name: across
		-- upvalues: (copy) p_u_130, (copy) v_u_131, (copy) v_u_136, (copy) v_u_134, (copy) v_u_132, (copy) v_u_135
		local v155 = p_u_130.z0 + p149 * v_u_131 + p152
		local v156 = p_u_130.z0 + p150 * v_u_131 + p153
		local v157 = v_u_136
		local v158 = {
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["axis"] = "z",
			["boundary"] = nil,
			["x"] = p_u_130.x0 + p151 * v_u_131,
			["y"] = v_u_134,
			["z"] = (v155 + v156) / 2,
			["sx"] = v_u_132,
			["sy"] = v_u_135,
			["sz"] = v156 - v155,
			["boundary"] = p154
		}
		table.insert(v157, v158)
	end
	for _, v160 in { 0, p129.rows } do
		v147(0, p129.cols, v160, -v133, v133, true)
		for v161 = 0, p129.cols do
			v148[v160 * (p129.cols + 1) + v161] = true
		end
	end
	for _, v162 in { 0, p129.cols } do
		v159(0, p129.rows, v162, v133, -v133, true)
		for v163 = 1, p129.rows - 1 do
			v148[v163 * (p129.cols + 1) + v162] = true
		end
	end
	for v164 = 1, p129.rows - 1 do
		local v165 = 0
		while v165 < p129.cols do
			if (v164 == 0 or v164 == p129.rows) and true or not v_u_2.open(p129, v165, v164 - 1, "S") then
				local v166 = v165
				while v165 < p129.cols and (v164 == 0 or v164 == p129.rows or not v_u_2.open(p129, v165, v164 - 1, "S")) do
					v165 = v165 + 1
				end
				local v167
				if v148[v164 * (p129.cols + 1) + v166] then
					v167 = v133
				else
					v167 = -v133
				end
				local v168
				if v148[v164 * (p129.cols + 1) + v165] then
					v168 = -v133
				else
					v168 = v133
				end
				local v169 = v165
				for v170 = v166, v165 do
					v148[v164 * (p129.cols + 1) + v170] = true
				end
				v147(v166, v165, v164, v167, v168, false)
				v165 = v169
			else
				v165 = v165 + 1
			end
		end
	end
	for v171 = 1, p129.cols - 1 do
		local v172 = 0
		while v172 < p129.rows do
			if (v171 == 0 or v171 == p129.cols) and true or not v_u_2.open(p129, v171 - 1, v172, "E") then
				local v173 = v172 + 1
				while v173 < p129.rows and ((v171 == 0 or v171 == p129.cols or not v_u_2.open(p129, v171 - 1, v173, "E")) and not v148[v173 * (p129.cols + 1) + v171]) do
					v173 = v173 + 1
				end
				local v174
				if v148[v172 * (p129.cols + 1) + v171] then
					v174 = v133
				else
					v174 = -v133
				end
				local v175
				if v148[v173 * (p129.cols + 1) + v171] then
					v175 = -v133
				else
					v175 = v133
				end
				local v176 = v173
				for v177 = v172, v173 do
					v148[v177 * (p129.cols + 1) + v171] = true
				end
				v159(v172, v173, v171, v174, v175, false)
				v172 = v176
			else
				v172 = v172 + 1
			end
		end
	end
	return v_u_136
end
return v_u_2