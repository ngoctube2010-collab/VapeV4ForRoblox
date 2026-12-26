require("../Types/Cards")
local v_u_1 = require("../Config/Present")
local v_u_2 = require("./Grants")
local v_u_3 = require("../Config/Lobby")
local v_u_4 = require("./LobbyGarden")
local v_u_5 = {}
local v_u_6 = v_u_1.dayS
local v_u_7 = v_u_1.dayStart
local v_u_8 = v_u_1.endsAt
local v_u_9 = v_u_1.christmas
local v_u_10 = v_u_1.tree
function v_u_5.day(p11) -- name: day
	-- upvalues: (copy) v_u_7, (copy) v_u_6
	local v12 = (p11 - v_u_7) / v_u_6
	return math.floor(v12)
end
function v_u_5.key(p13) -- name: key
	-- upvalues: (copy) v_u_1
	return ("%*%*"):format(v_u_1.keyPrefix, (math.floor(p13)))
end
function v_u_5.startOf(p14) -- name: startOf
	-- upvalues: (copy) v_u_6, (copy) v_u_7
	return math.floor(p14) * v_u_6 + v_u_7
end
function v_u_5.open(p15) -- name: open
	-- upvalues: (copy) v_u_8
	return p15 < v_u_8
end
function v_u_5.christmas(p16) -- name: christmas
	-- upvalues: (copy) v_u_9
	local v17
	if v_u_9.from <= p16 then
		v17 = p16 < v_u_9.to
	else
		v17 = false
	end
	return v17
end
function v_u_5.tierAt(p18) -- name: tierAt
	-- upvalues: (copy) v_u_5, (copy) v_u_1
	if v_u_5.christmas(p18) then
		return v_u_1.tiers.christmas
	else
		return v_u_1.tiers.normal
	end
end
function v_u_5.coins(p19) -- name: coins
	-- upvalues: (copy) v_u_2
	return v_u_2.coinValue(p19)
end
function v_u_5.nextAt(p20) -- name: nextAt
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v21 = v_u_5.startOf(v_u_5.day(p20) + 1)
	return v21 >= v_u_8 and 0 or v21
end
function v_u_5.state(p22, p23) -- name: state
	-- upvalues: (copy) v_u_5
	return v_u_5.open(p22) and (p23 and {
		["ready"] = false,
		["nextAt"] = nil,
		["nextAt"] = v_u_5.nextAt(p22)
	} or {
		["ready"] = true,
		["nextAt"] = 0
	}) or {
		["ready"] = false,
		["nextAt"] = 0
	}
end
function v_u_5.parse(p24) -- name: parse
	if type(p24) ~= "table" then
		return nil
	end
	local v25 = p24.ready
	if type(v25) == "boolean" then
		local v26 = p24.nextAt
		local v27
		if type(v26) == "number" and (v26 == v26 and v26 ~= (1 / 0)) then
			v27 = v26 ~= (-1 / 0)
		else
			v27 = false
		end
		if v27 and p24.nextAt >= 0 then
			return {
				["ready"] = p24.ready,
				["nextAt"] = p24.nextAt
			}
		end
	end
	return nil
end
function v_u_5.clock(p28) -- name: clock
	local v29
	if type(p28) == "number" and (p28 == p28 and p28 ~= (1 / 0)) then
		v29 = p28 ~= (-1 / 0)
	else
		v29 = false
	end
	local v30
	if v29 then
		local v31 = p28 - 1e-6
		local v32 = math.ceil(v31)
		v30 = math.max(0, v32)
	else
		v30 = 0
	end
	return string.format("%d:%02d:%02d", v30 // 3600, v30 // 60 % 60, v30 % 60)
end
function v_u_5.prompt(p33, p34) -- name: prompt
	-- upvalues: (copy) v_u_1, (copy) v_u_5
	local v35 = v_u_1.prompt
	return p33 == nil and {
		["enabled"] = false,
		["action"] = nil,
		["object"] = nil,
		["action"] = v35.action,
		["object"] = v35.object
	} or (p33.ready and {
		["enabled"] = true,
		["action"] = nil,
		["object"] = nil,
		["action"] = v35.action,
		["object"] = v35.object
	} or (p33.nextAt <= 0 and {
		["enabled"] = false,
		["action"] = nil,
		["object"] = nil,
		["action"] = v35.action,
		["object"] = v35.object
	} or {
		["enabled"] = true,
		["action"] = nil,
		["object"] = nil,
		["action"] = v_u_5.clock(p34 or 0),
		["object"] = v35.waiting
	}))
end
function v_u_5.frame() -- name: frame
	-- upvalues: (copy) v_u_10, (copy) v_u_4, (copy) v_u_3
	local v36 = v_u_10.faces.x - v_u_10.at.x
	local v37 = v_u_10.faces.z - v_u_10.at.z
	local v38 = v36 * v36 + v37 * v37
	local v39 = math.sqrt(v38)
	local v40 = v39 > 1e-6 and {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v36 / v39,
		["z"] = v37 / v39
	} or {
		["x"] = 0,
		["y"] = 0,
		["z"] = -1
	}
	local v41 = {
		["at"] = {
			["x"] = v_u_10.at.x,
			["y"] = v_u_4.height(v_u_3, v_u_10.at.x, v_u_10.at.z),
			["z"] = v_u_10.at.z
		},
		["look"] = v40
	}
	local v42 = -v40.x
	local v43 = -v40.z
	v41.yaw = math.atan2(v42, v43)
	return v41
end
function v_u_5.near(p44, p45, p46) -- name: near
	-- upvalues: (copy) v_u_10, (copy) v_u_1
	local v47 = p44 - v_u_10.at.x
	local v48 = p45 - v_u_10.at.z
	local v49 = p46 or v_u_1.reach
	return v47 * v47 + v48 * v48 <= v49 * v49
end
local function v_u_54(p50, p51, p52, p53) -- name: axes
	return {
		p50.x,
		p50.y,
		p50.z,
		p51.x,
		p52.x,
		p53.x,
		p51.y,
		p52.y,
		p53.y,
		p51.z,
		p52.z,
		p53.z
	}
end
local function v_u_61(p55, p56) -- name: mul
	local v57 = table.create(12, 0)
	v57[1] = p55[1] + p55[4] * p56[1] + p55[5] * p56[2] + p55[6] * p56[3]
	v57[2] = p55[2] + p55[7] * p56[1] + p55[8] * p56[2] + p55[9] * p56[3]
	v57[3] = p55[3] + p55[10] * p56[1] + p55[11] * p56[2] + p55[12] * p56[3]
	for v58 = 0, 2 do
		for v59 = 0, 2 do
			local v60 = 0 + p55[v58 * 3 + 4 + 0] * p56[v59 + 4] + p55[v58 * 3 + 4 + 1] * p56[v59 + 7] + p55[v58 * 3 + 4 + 2] * p56[v59 + 10]
			v57[v58 * 3 + 4 + v59] = v60
		end
	end
	return v57
end
local function v_u_66(p62, p63, p64, p65) -- name: apply
	return {
		["x"] = p62[1] + p62[4] * p63 + p62[5] * p64 + p62[6] * p65,
		["y"] = p62[2] + p62[7] * p63 + p62[8] * p64 + p62[9] * p65,
		["z"] = p62[3] + p62[10] * p63 + p62[11] * p64 + p62[12] * p65
	}
end
local function v_u_72(p67, p68) -- name: local_
	local v69 = p68.x - p67[1]
	local v70 = p68.y - p67[2]
	local v71 = p68.z - p67[3]
	return {
		["x"] = p67[4] * v69 + p67[7] * v70 + p67[10] * v71,
		["y"] = p67[5] * v69 + p67[8] * v70 + p67[11] * v71,
		["z"] = p67[6] * v69 + p67[9] * v70 + p67[12] * v71
	}
end
function v_u_5.corners(p73) -- name: corners
	-- upvalues: (copy) v_u_66
	local v74 = p73.size.x / 2
	local v75 = p73.size.y / 2
	local v76 = p73.size.z / 2
	local v77 = {}
	for _, v78 in { -1, 1 } do
		for _, v79 in { -1, 1 } do
			for _, v80 in { -1, 1 } do
				local v81 = v_u_66(p73.cf, v78 * v74, v79 * v75, v80 * v76)
				table.insert(v77, v81)
			end
		end
	end
	return v77
end
local function v_u_104(p82, p83) -- name: multiply
	local v84 = string.gsub(p82, "#", "")
	local v85 = string.sub(v84, 1, 2)
	local v86 = tonumber(v85, 16) or 0
	local v87 = string.sub(v84, 3, 4)
	local v88 = tonumber(v87, 16) or 0
	local v89 = string.sub(v84, 5, 6)
	local v90 = tonumber(v89, 16) or 0
	local v91 = string.gsub(p83, "#", "")
	local v92 = string.sub(v91, 1, 2)
	local v93 = tonumber(v92, 16) or 0
	local v94 = string.sub(v91, 3, 4)
	local v95 = tonumber(v94, 16) or 0
	local v96 = string.sub(v91, 5, 6)
	local v97 = tonumber(v96, 16) or 0
	local v98 = string.format
	local v99 = v86 * v93 / 255 + 0.5
	local v100 = math.floor(v99)
	local v101 = v88 * v95 / 255 + 0.5
	local v102 = math.floor(v101)
	local v103 = v90 * v97 / 255 + 0.5
	return v98("#%02X%02X%02X", v100, v102, (math.floor(v103)))
end
local function v_u_115(p105, p106, p107) -- name: hiddenIn
	-- upvalues: (copy) v_u_72
	for v108, v109 in p105 do
		if v108 == p106 then
			continue
		end
		local v110 = v_u_72(v109.m, p107)
		local v111 = v110.x
		local v112
		if math.abs(v111) < v109.hx - 0.15 then
			local v113 = v110.y
			if math.abs(v113) < v109.hy - 0.15 then
				local v114 = v110.z
				v112 = math.abs(v114) < v109.hz - 0.15
			else
				v112 = false
			end
		else
			v112 = false
		end
		if not v112 then
			continue
		end
		return true
	end
	return false
end
local function v_u_144(p116, p117, p118) -- name: starParts
	-- upvalues: (copy) v_u_10, (copy) v_u_61, (copy) v_u_54
	local v119 = v_u_10.star
	local v120 = v119.outer
	local v121 = v119.inner
	local v122 = v119.thick
	local v123 = 0
	for v124 = 0, 4 do
		local v125 = v124 * 72 + 90
		local v126 = math.rad(v125)
		local v127 = {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = math.cos(v126),
			["y"] = math.sin(v126)
		}
		local v128 = v121 * 0.8090169943749475
		local v129 = {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = v127.x * v128,
			["y"] = v127.y * v128
		}
		local v130 = v120 - v128
		for _, v131 in { -1, 1 } do
			local v132 = v126 + v131 * 0.6283185307179586
			local v133 = {
				["x"] = nil,
				["y"] = nil,
				["z"] = 0,
				["x"] = v121 * math.cos(v132),
				["y"] = v121 * math.sin(v132)
			}
			local v134 = v133.x - v129.x
			local v135 = v133.y - v129.y
			local v136 = v134 * v134 + v135 * v135
			local v137 = math.sqrt(v136)
			local v138 = {
				["x"] = nil,
				["y"] = nil,
				["z"] = 0,
				["x"] = v134 / v137,
				["y"] = v135 / v137
			}
			local v139 = {
				["x"] = nil,
				["y"] = nil,
				["z"] = 0,
				["x"] = -v127.x,
				["y"] = -v127.y
			}
			local v140 = {
				["x"] = v138.y * v139.z - v138.z * v139.y,
				["y"] = v138.z * v139.x - v138.x * v139.z,
				["z"] = v138.x * v139.y - v138.y * v139.x
			}
			local v141 = {
				["x"] = nil,
				["y"] = nil,
				["z"] = 0,
				["x"] = v129.x + v138.x * v137 / 2 + v127.x * v130 / 2,
				["y"] = v129.y + v138.y * v137 / 2 + v127.y * v130 / 2
			}
			v123 = v123 + 1
			local v142 = {
				["name"] = nil,
				["role"] = "star",
				["shape"] = "Wedge",
				["cf"] = nil,
				["size"] = nil,
				["color"] = nil,
				["material"] = "Neon",
				["collide"] = false,
				["name"] = ("Star%*"):format(v123),
				["cf"] = v_u_61(p116, (v_u_54(v141, v140, v138, v139))),
				["size"] = {
					["x"] = v122,
					["y"] = v137,
					["z"] = v130
				},
				["color"] = p117
			}
			p118(v142)
		end
	end
	local v143 = {
		["name"] = "StarHeart",
		["role"] = "star",
		["shape"] = "Cylinder",
		["cf"] = nil,
		["size"] = nil,
		["color"] = nil,
		["material"] = "Neon",
		["collide"] = false,
		["cf"] = v_u_61(p116, {
			0,
			0,
			0,
			6.123233995736766e-17,
			0,
			1,
			0,
			1,
			0,
			-1,
			0,
			6.123233995736766e-17
		}),
		["size"] = {
			["x"] = v122,
			["y"] = v121 * 2,
			["z"] = v121 * 2
		},
		["color"] = p117
	}
	p118(v143)
end
local function v_u_185(p145, p_u_146, p147, p_u_148) -- name: presentParts
	-- upvalues: (copy) v_u_61, (copy) v_u_10
	local v149 = v_u_61
	local v150 = v_u_61
	local v151 = {
		p147.x,
		0,
		p147.z,
		1,
		0,
		0,
		0,
		1,
		0,
		0,
		0,
		1
	}
	local v152 = p147.yaw
	local v153 = math.rad(v152)
	local v154 = math.cos(v153)
	local v155 = math.sin(v153)
	local v_u_156 = v149(p145, (v150(v151, {
		0,
		0,
		0,
		v154,
		0,
		v155,
		0,
		1,
		0,
		-v155,
		0,
		v154
	})))
	local v157 = v_u_10.ribbon
	local v158 = p_u_146 ~= 1 and 0 or v_u_10.lid
	local v159 = p147.h - v158
	local function v168(p160, p161, p162, p163, p164, p165, p166) -- name: part
		-- upvalues: (ref) v_u_61, (copy) p_u_148, (copy) p_u_146, (copy) v_u_156
		local v167 = v_u_61({
			p162.x,
			p162.y,
			p162.z,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}, p166 or {
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		})
		p_u_148({
			["name"] = nil,
			["role"] = nil,
			["shape"] = "Block",
			["cf"] = nil,
			["size"] = nil,
			["color"] = nil,
			["material"] = "SmoothPlastic",
			["collide"] = nil,
			["present"] = nil,
			["name"] = ("Box%*%*"):format(p_u_146, p160),
			["role"] = p161,
			["cf"] = v_u_61(v_u_156, v167),
			["size"] = p163,
			["color"] = p164,
			["collide"] = p165,
			["present"] = p_u_146
		})
	end
	v168("", "box", {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = v159 / 2
	}, {
		["x"] = p147.w,
		["y"] = v159,
		["z"] = p147.d
	}, p147.color, true)
	v168("RibbonX", "box", {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = (v159 + 0.04) / 2
	}, {
		["x"] = p147.w + 0.08,
		["y"] = v159 + 0.04,
		["z"] = v157
	}, p147.ribbon, false)
	v168("RibbonZ", "box", {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = (v159 + 0.04) / 2
	}, {
		["x"] = v157,
		["y"] = v159 + 0.04,
		["z"] = p147.d + 0.08
	}, p147.ribbon, false)
	local v169 = v159 + 0.04
	local v170
	if v158 > 0 then
		local v171 = p147.w + 0.1
		local v172 = p147.d + 0.1
		v168("Lid", "lid", {
			["x"] = 0,
			["y"] = nil,
			["z"] = 0,
			["y"] = v159 + v158 / 2
		}, {
			["x"] = v171,
			["y"] = v158,
			["z"] = v172
		}, p147.color, false)
		v168("LidX", "lid", {
			["x"] = 0,
			["y"] = nil,
			["z"] = 0,
			["y"] = v159 + (v158 + 0.04) / 2
		}, {
			["x"] = v171 + 0.08,
			["y"] = v158 + 0.04,
			["z"] = v157
		}, p147.ribbon, false)
		v168("LidZ", "lid", {
			["x"] = 0,
			["y"] = nil,
			["z"] = 0,
			["y"] = v159 + (v158 + 0.04) / 2
		}, {
			["x"] = v157,
			["y"] = v158 + 0.04,
			["z"] = v172 + 0.08
		}, p147.ribbon, false)
		v169 = v159 + v158 + 0.04
		v170 = "lid"
	else
		v170 = "bow"
	end
	local v173 = v_u_10.bow
	local v174 = v173.tilt
	local v175 = math.rad(v174)
	for _, v176 in { -1, 1 } do
		local v177 = v176 * v173.w * 0.42
		local v178 = v169 + v173.h / 2 + math.sin(v175) * v173.w * 0.3
		local v179 = v176 < 0 and "BowL" or "BowR"
		local v180 = {
			["x"] = v173.w,
			["y"] = v173.h,
			["z"] = v173.d
		}
		local v181 = p147.ribbon
		local v182 = v176 * v175
		local v183 = math.cos(v182)
		local v184 = math.sin(v182)
		v168(v179, v170, {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = v177,
			["y"] = v178
		}, v180, v181, false, {
			0,
			0,
			0,
			v183,
			-v184,
			0,
			v184,
			v183,
			0,
			0,
			0,
			1
		})
	end
end
function v_u_5.tree(p186) -- name: tree
	-- upvalues: (copy) v_u_5, (copy) v_u_61, (copy) v_u_10, (copy) v_u_104, (copy) v_u_66, (copy) v_u_115, (copy) v_u_144, (copy) v_u_185, (copy) v_u_1
	local v187 = v_u_5.frame()
	local v188 = v_u_61
	local v189 = {
		v187.at.x,
		v187.at.y,
		v187.at.z,
		1,
		0,
		0,
		0,
		1,
		0,
		0,
		0,
		1
	}
	local v190 = v187.yaw
	local v191 = math.cos(v190)
	local v192 = math.sin(v190)
	local v193 = v188(v189, {
		0,
		0,
		0,
		v191,
		0,
		v192,
		0,
		1,
		0,
		-v192,
		0,
		v191
	})
	local v_u_194 = {}
	local v195 = v_u_10.canopy
	local v196 = nil
	local v197 = (1 / 0)
	local v198 = (-1 / 0)
	local function v201(p199) -- name: add
		-- upvalues: (copy) v_u_194
		local v200 = v_u_194
		table.insert(v200, p199)
	end
	for _, v202 in p186.prims do
		if v202.part == "Canopy" then
			local v203 = v202.cf[2] - v202.size[2] / 2
			v197 = math.min(v197, v203)
			local v204 = v202.cf[2] + v202.size[2] / 2
			v198 = math.max(v198, v204)
		else
			if v202.part ~= "Trunk" or v196 ~= nil then
				continue
			end
			v196 = v202
		end
	end
	local v205 = (v195.top - v195.bottom) / (v198 - v197)
	local v206 = v195.width
	local v_u_207 = {}
	for _, v208 in p186.prims do
		if v208.part ~= "Canopy" then
			continue
		end
		local v209 = v208.cf
		local v210 = v_u_61(v193, {
			v206 * v209[1],
			v195.bottom + v205 * (v209[2] - v197),
			v206 * v209[3],
			v209[4],
			v209[5],
			v209[6],
			v209[7],
			v209[8],
			v209[9],
			v209[10],
			v209[11],
			v209[12]
		})
		local v211 = {
			["x"] = v208.size[1] * v206,
			["y"] = v208.size[2] * v205,
			["z"] = v208.size[3] * v206
		}
		local v212 = {
			["m"] = v210,
			["hx"] = v211.x / 2,
			["hy"] = v211.y / 2,
			["hz"] = v211.z / 2
		}
		table.insert(v_u_207, v212)
		local v213 = {
			["name"] = nil,
			["role"] = "canopy",
			["shape"] = "Block",
			["cf"] = nil,
			["size"] = nil,
			["color"] = nil,
			["material"] = nil,
			["collide"] = false,
			["name"] = ("Canopy%*"):format(#v_u_207),
			["cf"] = v210,
			["size"] = v211,
			["color"] = v_u_104(p186.colors[v208.color] or "#FFFFFF", v195.foliage),
			["material"] = v195.material
		}
		table.insert(v_u_194, v213)
	end
	local v214 = v_u_10.trunk
	local v215 = (not v196 and 2.3 or v196.size[1]) * v214.width
	local v216 = v196 and (p186.colors[v196.color] or "#FFFFFF") or "#FFFFFF"
	local v217 = {
		["name"] = "Trunk",
		["role"] = "trunk",
		["shape"] = "Block",
		["cf"] = nil,
		["size"] = nil,
		["color"] = nil,
		["material"] = "SmoothPlastic",
		["collide"] = false,
		["cf"] = v_u_61(v193, {
			0,
			v214.top / 2,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}),
		["size"] = {
			["x"] = v215,
			["y"] = v214.top,
			["z"] = v215
		},
		["color"] = v_u_104(v216, v214.color)
	}
	table.insert(v_u_194, v217)
	local v218 = v_u_10.baubles
	local v_u_219 = v_u_10.lights
	local v220 = #v_u_207
	local v221 = 0
	local v_u_222 = { 0.25, 0.5, 0.75 }
	local v223 = 0
	local v224 = {
		[0.5] = 1,
		[0.25] = 2,
		[0.75] = 3
	}
	for v_u_225 = 1, math.min(v220, 6) do
		local v_u_226 = v_u_207[v_u_225]
		local v227 = v_u_226.hx
		local v_u_228 = v_u_226.hy
		local v229 = v_u_226.hz
		for _, v230 in {
			{ 1, 1 },
			{ -1, 1 },
			{ -1, -1 },
			{ 1, -1 }
		} do
			local v231 = v_u_66(v_u_226.m, v230[1] * v227 * v218.inset, -v_u_228 - v218.drop, v230[2] * v229 * v218.inset)
			if v_u_115(v_u_207, v_u_225, v231) then
				continue
			end
			v221 = v221 + 1
			local v232 = {
				["name"] = nil,
				["role"] = "bauble",
				["shape"] = "Ball",
				["cf"] = nil,
				["size"] = nil,
				["color"] = nil,
				["material"] = nil,
				["collide"] = false,
				["tier"] = nil,
				["name"] = ("Bauble%*"):format(v221),
				["cf"] = {
					v231.x,
					v231.y,
					v231.z,
					1,
					0,
					0,
					0,
					1,
					0,
					0,
					0,
					1
				},
				["size"] = {
					["x"] = v218.size,
					["y"] = v218.size,
					["z"] = v218.size
				},
				["color"] = v218.colors[(v221 - 1) % #v218.colors + 1],
				["material"] = v218.material,
				["tier"] = v_u_225
			}
			table.insert(v_u_194, v232)
		end
		local v_u_233 = {
			{
				["a"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = v227,
					["z"] = -v229
				},
				["b"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = v227,
					["z"] = v229
				},
				["n"] = {
					["x"] = 1,
					["y"] = 0,
					["z"] = 0
				}
			},
			{
				["a"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = v227,
					["z"] = v229
				},
				["b"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = -v227,
					["z"] = v229
				},
				["n"] = {
					["x"] = 0,
					["y"] = 0,
					["z"] = 1
				}
			},
			{
				["a"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = -v227,
					["z"] = v229
				},
				["b"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = -v227,
					["z"] = -v229
				},
				["n"] = {
					["x"] = -1,
					["y"] = 0,
					["z"] = 0
				}
			},
			{
				["a"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = -v227,
					["z"] = -v229
				},
				["b"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = v227,
					["z"] = -v229
				},
				["n"] = {
					["x"] = 0,
					["y"] = 0,
					["z"] = -1
				}
			}
		}
		local function v245(p234) -- name: string_
			-- upvalues: (copy) v_u_233, (copy) v_u_222, (copy) v_u_228, (copy) v_u_219, (ref) v_u_66, (copy) v_u_226, (ref) v_u_115, (copy) v_u_207, (copy) v_u_225
			local v235 = {}
			for _, v236 in v_u_233 do
				for _, v237 in v_u_222 do
					local v238 = -v_u_228 + p234 * 2 * v_u_228
					local v239 = v_u_219.sag
					local v240 = 3.141592653589793 * v237
					local v241 = v238 - v239 * math.sin(v240)
					local v242 = v236.a.x + (v236.b.x - v236.a.x) * v237 + v236.n.x * v_u_219.out
					local v243 = v236.a.z + (v236.b.z - v236.a.z) * v237 + v236.n.z * v_u_219.out
					local v244 = v_u_66(v_u_226.m, v242, v241, v243)
					if v_u_115(v_u_207, v_u_225, v244) then
						continue
					end
					table.insert(v235, {
						["p"] = v244,
						["t"] = v237
					})
				end
			end
			return v235
		end
		local v246 = {}
		for _, v247 in v_u_219.heights do
			local v248 = v245(v247)
			if #v248 > #v246 then
				v246 = v248
			end
			if #v248 < v_u_219.least then
				continue
			end
		end
		for _, v249 in v246 do
			v223 = v223 + 1
			local v250 = table.clone(v_u_226.m)
			local v251 = v249.p.x
			local v252 = v249.p.y
			local v253 = v249.p.z
			v250[1] = v251
			v250[2] = v252
			v250[3] = v253
			local v254 = {
				["name"] = nil,
				["role"] = "light",
				["shape"] = "Block",
				["cf"] = nil,
				["size"] = nil,
				["color"] = nil,
				["material"] = "Neon",
				["collide"] = false,
				["rank"] = nil,
				["tier"] = nil,
				["name"] = ("Light%*"):format(v223),
				["cf"] = v250,
				["size"] = {
					["x"] = v_u_219.size,
					["y"] = v_u_219.size,
					["z"] = v_u_219.size
				},
				["color"] = v_u_219.colors[(v223 - 1) % #v_u_219.colors + 1],
				["rank"] = v224[v249.t],
				["tier"] = v_u_225
			}
			table.insert(v_u_194, v254)
		end
	end
	local v255 = v_u_10.star
	local v256 = v_u_61(v193, {
		0,
		v195.top + v255.over * v255.outer,
		0,
		1,
		0,
		0,
		0,
		1,
		0,
		0,
		0,
		1
	})
	v_u_144(v256, v255.color, v201)
	local v257 = v_u_10.skirt
	local v258 = {
		0,
		0,
		0,
		6.123233995736766e-17,
		-1,
		0,
		1,
		6.123233995736766e-17,
		0,
		0,
		0,
		1
	}
	local v259 = {
		["name"] = "SkirtRim",
		["role"] = "skirt",
		["shape"] = "Cylinder",
		["cf"] = nil,
		["size"] = nil,
		["color"] = nil,
		["material"] = nil,
		["collide"] = false,
		["cf"] = v_u_61(v193, (v_u_61({
			0,
			v257.thick / 2,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}, v258))),
		["size"] = {
			["x"] = v257.thick,
			["y"] = v257.radius * 2,
			["z"] = v257.radius * 2
		},
		["color"] = v257.rim,
		["material"] = v257.material
	}
	table.insert(v_u_194, v259)
	local v260 = {
		["name"] = "Skirt",
		["role"] = "skirt",
		["shape"] = "Cylinder",
		["cf"] = nil,
		["size"] = nil,
		["color"] = nil,
		["material"] = nil,
		["collide"] = false,
		["cf"] = v_u_61(v193, (v_u_61({
			0,
			(v257.thick + 0.04) / 2,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}, v258))),
		["size"] = {
			["x"] = v257.thick + 0.04,
			["y"] = v257.inner * 2,
			["z"] = v257.inner * 2
		},
		["color"] = v257.cloth,
		["material"] = v257.material
	}
	table.insert(v_u_194, v260)
	local v261 = v_u_10.collider
	local v262 = {
		["name"] = "Collider",
		["role"] = "collider",
		["shape"] = "Cylinder",
		["cf"] = nil,
		["size"] = nil,
		["color"] = "#FFFFFF",
		["material"] = "SmoothPlastic",
		["collide"] = true,
		["cf"] = v_u_61(v193, (v_u_61({
			0,
			v261.height / 2,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}, v258))),
		["size"] = {
			["x"] = v261.height,
			["y"] = v261.radius * 2,
			["z"] = v261.radius * 2
		}
	}
	table.insert(v_u_194, v262)
	for v263, v264 in v_u_10.presents do
		v_u_185(v193, v263, v264, v201)
	end
	local v265 = v_u_10.presents[1]
	local v266 = v_u_66(v193, v265.x, 0, v265.z)
	local v267 = v_u_66(v193, v265.x, v_u_1.prompt.up, v265.z)
	local v268 = v_u_66(v256, 0, 0, 0)
	return {
		["prims"] = v_u_194,
		["frame"] = v193,
		["star"] = v268,
		["front"] = v266,
		["prompt"] = v267,
		["top"] = v268.y + v255.outer
	}
end
return v_u_5