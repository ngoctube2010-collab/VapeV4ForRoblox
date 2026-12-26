local v1 = require("../../Config/Map/Build")
local v2 = require("../../Config/Fit")
local v_u_3 = {}
local v_u_4 = v1.fit
local v_u_5 = v2.r6
local v_u_6 = v2.structure
local function v_u_29(p7, p8, p9, p10, p11, p12, p13) -- name: standing
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v14 = v_u_5.body
	local v15 = p10 + v_u_4.lift
	local v16 = p10 + v_u_4.carpet
	local v17 = v14[1]
	local v18 = v14[2]
	local v19 = v14[3]
	local v20 = {
		["fit"] = nil,
		["test"] = "body",
		["parts"] = "solid",
		["ladder"] = false,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["fit"] = p8,
		["x"] = p9,
		["y"] = v15 + v18 / 2,
		["z"] = p11,
		["yaw"] = p12,
		["sx"] = v17,
		["sy"] = v18,
		["sz"] = v19
	}
	table.insert(p7, v20)
	local v21 = v_u_5.shoulders
	local v22 = v14[2] + v_u_4.lift - v_u_4.carpet
	local v23 = v_u_4.shoulderDepth
	local v24 = {
		["fit"] = nil,
		["test"] = "shoulders",
		["parts"] = "all",
		["ladder"] = false,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["fit"] = p8,
		["x"] = p9,
		["y"] = v16 + v22 / 2,
		["z"] = p11,
		["yaw"] = p12,
		["sx"] = v21,
		["sy"] = v22,
		["sz"] = v23
	}
	table.insert(p7, v24)
	local v25 = v14[1]
	local v26 = p13 - v_u_4.carpet
	local v27 = v14[3]
	local v28 = {
		["fit"] = nil,
		["test"] = "head",
		["parts"] = "all",
		["ladder"] = false,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["fit"] = p8,
		["x"] = p9,
		["y"] = v16 + v26 / 2,
		["z"] = p11,
		["yaw"] = p12,
		["sx"] = v25,
		["sy"] = v26,
		["sz"] = v27
	}
	table.insert(p7, v28)
end
function v_u_3.boxes(p30) -- name: boxes
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_29, (copy) v_u_5
	local v31 = {}
	local v32 = p30.yaw or 0
	local v33 = math.rad(v32)
	local v34 = p30.kind
	if v34 ~= "door" then
		if v34 == "room" or v34 == "deck" then
			local v35 = p30.h or v_u_6.roomHead
			v_u_29(v31, p30.name, p30.lx, p30.ly, p30.lz, v33, v35)
			local v36 = p30.w
			local v37 = p30.d
			if v36 and v37 then
				local v38 = v36 / 2 - v_u_5.shoulders / 2
				local v39 = math.max(0, v38)
				local v40 = v37 / 2 - v_u_4.shoulderDepth / 2
				local v41 = math.max(0, v40)
				for v42, v43 in {
					{ -1, -1 },
					{ 1, -1 },
					{ 1, 1 },
					{ -1, 1 }
				} do
					local v44 = v43[1] * v39
					local v45 = v43[2] * v41
					local v46 = math.cos(v33)
					local v47 = math.sin(v33)
					local v48 = v44 * v46 + v45 * v47
					local v49 = -v44 * v47 + v45 * v46
					v_u_29(v31, ("%*@%*"):format(p30.name, v42), p30.lx + v48, p30.ly, p30.lz + v49, v33, v35)
				end
				return v31
			end
		else
			if v34 == "stair" then
				local v50 = p30.to or { p30.lx, p30.ly, p30.lz }
				local v51 = v50[1] - p30.lx
				local v52 = v50[2] - p30.ly
				local v53 = v50[3] - p30.lz
				local v54 = -v51
				local v55 = -v53
				local v56 = math.atan2(v54, v55)
				local v57 = v_u_5.body
				for v58, v59 in { 0.25, 0.5, 0.75 } do
					local v60 = p30.lx + v51 * v59
					local v61 = p30.ly + v52 * v59 + v_u_4.stairLift
					local v62 = p30.lz + v53 * v59
					local v63 = ("%*Q%*"):format(p30.name, v58)
					local v64 = v57[1]
					local v65 = v57[2]
					local v66 = v57[3]
					local v67 = {
						["fit"] = nil,
						["test"] = "body",
						["parts"] = "solid",
						["ladder"] = false,
						["x"] = nil,
						["y"] = nil,
						["z"] = nil,
						["yaw"] = nil,
						["sx"] = nil,
						["sy"] = nil,
						["sz"] = nil,
						["fit"] = v63,
						["x"] = v60,
						["y"] = v61 + v65 / 2,
						["z"] = v62,
						["yaw"] = v56,
						["sx"] = v64,
						["sy"] = v65,
						["sz"] = v66
					}
					table.insert(v31, v67)
					local v68 = p30.w or 4
					local v69 = p30.h or v_u_6.roomHead
					local v70 = v_u_6.stair.tread
					local v71 = {
						["fit"] = nil,
						["test"] = "head",
						["parts"] = "all",
						["ladder"] = false,
						["x"] = nil,
						["y"] = nil,
						["z"] = nil,
						["yaw"] = nil,
						["sx"] = nil,
						["sy"] = nil,
						["sz"] = nil,
						["fit"] = v63,
						["x"] = v60,
						["y"] = v61 + v69 / 2,
						["z"] = v62,
						["yaw"] = v56,
						["sx"] = v68,
						["sy"] = v69,
						["sz"] = v70
					}
					table.insert(v31, v71)
				end
				return v31
			end
			if v34 == "ladder" then
				local v72 = v_u_6.ladder.column
				local v73 = v_u_6.ladder.exit
				local v74 = p30.h or 0
				local v75 = p30.name
				local v76 = p30.lx
				local v77 = p30.ly + v_u_4.lift
				local v78 = p30.lz
				local v79 = v72[1]
				local v80 = v72[2]
				local v81 = {
					["fit"] = nil,
					["test"] = "column",
					["parts"] = "solid",
					["ladder"] = true,
					["x"] = nil,
					["y"] = nil,
					["z"] = nil,
					["yaw"] = nil,
					["sx"] = nil,
					["sy"] = nil,
					["sz"] = nil,
					["fit"] = v75,
					["x"] = v76,
					["y"] = v77 + v74 / 2,
					["z"] = v78,
					["yaw"] = v33,
					["sx"] = v79,
					["sy"] = v74,
					["sz"] = v80
				}
				table.insert(v31, v81)
				local v82 = p30.name
				local v83 = p30.lx
				local v84 = p30.ly + v74 + v_u_4.carpet
				local v85 = p30.lz
				local v86 = v73[1]
				local v87 = v73[2]
				local v88 = v73[1]
				local v89 = {
					["fit"] = nil,
					["test"] = "exit",
					["parts"] = "all",
					["ladder"] = true,
					["x"] = nil,
					["y"] = nil,
					["z"] = nil,
					["yaw"] = nil,
					["sx"] = nil,
					["sy"] = nil,
					["sz"] = nil,
					["fit"] = v82,
					["x"] = v83,
					["y"] = v84 + v87 / 2,
					["z"] = v85,
					["yaw"] = v33,
					["sx"] = v86,
					["sy"] = v87,
					["sz"] = v88
				}
				table.insert(v31, v89)
				local v90 = p30.climb
				if v90 then
					local v91 = math.rad(v90 or 0)
					local v92 = v_u_5.body
					local v93 = v_u_4.climbMargin
					local v94 = v92[3] + v93
					local v95 = v72[2] / 2 + v94 / 2
					local v96 = math.cos(v91)
					local v97 = math.sin(v91)
					local v98 = v96 * 0 + v95 * v97
					local v99 = v97 * -0 + v95 * v96
					local v100 = p30.name
					local v101 = p30.lx + v98
					local v102 = p30.ly + v_u_4.lift
					local v103 = p30.lz + v99
					local v104 = v92[1] + 2 * v93
					local v105 = v74 + v92[2] - v_u_4.lift
					local v106 = {
						["fit"] = nil,
						["test"] = "climb",
						["parts"] = "solid",
						["ladder"] = true,
						["x"] = nil,
						["y"] = nil,
						["z"] = nil,
						["yaw"] = nil,
						["sx"] = nil,
						["sy"] = nil,
						["sz"] = nil,
						["fit"] = v100,
						["x"] = v101,
						["y"] = v102 + v105 / 2,
						["z"] = v103,
						["yaw"] = v91,
						["sx"] = v104,
						["sy"] = v105,
						["sz"] = v94
					}
					table.insert(v31, v106)
					return v31
				end
			elseif v34 == "jump" then
				local v107 = v_u_5.body
				local v108 = p30.name
				local v109 = p30.lx
				local v110 = p30.ly + v_u_4.lift
				local v111 = p30.lz
				local v112 = v107[1]
				local v113 = v_u_4.jump
				local v114 = v107[3]
				local v115 = {
					["fit"] = nil,
					["test"] = "jump",
					["parts"] = "solid",
					["ladder"] = false,
					["x"] = nil,
					["y"] = nil,
					["z"] = nil,
					["yaw"] = nil,
					["sx"] = nil,
					["sy"] = nil,
					["sz"] = nil,
					["fit"] = v108,
					["x"] = v109,
					["y"] = v110 + v113 / 2,
					["z"] = v111,
					["yaw"] = v33,
					["sx"] = v112,
					["sy"] = v113,
					["sz"] = v114
				}
				table.insert(v31, v115)
			end
		end
		return v31
	end
	local v116 = v_u_6.door
	local v117 = p30.name
	local v118 = p30.lx
	local v119 = p30.ly + v_u_4.carpet
	local v120 = p30.lz
	local v121 = p30.w or v116[1]
	local v122 = (p30.h or v116[2]) - v_u_4.carpet
	local v123 = v_u_4.doorDepth
	local v124 = {
		["fit"] = nil,
		["test"] = "door",
		["parts"] = "all",
		["ladder"] = false,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["fit"] = v117,
		["x"] = v118,
		["y"] = v119 + v122 / 2,
		["z"] = v120,
		["yaw"] = v33,
		["sx"] = v121,
		["sy"] = v122,
		["sz"] = v123
	}
	table.insert(v31, v124)
	return v31
end
function v_u_3.sizing(p125) -- name: sizing
	-- upvalues: (copy) v_u_6
	local v126 = {}
	if p125.crawl then
		return v126
	end
	local v127 = p125.kind
	if v127 == "door" then
		local v128 = p125.w or v_u_6.door[1]
		local v129 = p125.h or v_u_6.door[2]
		if v128 < v_u_6.door[1] - 1e-6 or v129 < v_u_6.door[2] - 1e-6 then
			local v130 = string.format
			local v131 = p125.name
			local v132 = v_u_6.door[1]
			local v133 = v_u_6.door[2]
			table.insert(v126, v130("door %s is %.2f x %.2f (at least %g x %g)", v131, v128, v129, v132, v133))
			return v126
		end
	elseif v127 == "room" or v127 == "deck" then
		local v134 = p125.h or v_u_6.roomHead
		if v134 < v_u_6.roomHead - 1e-6 then
			local v135 = string.format
			local v136 = p125.name
			local v137 = v_u_6.roomHead
			table.insert(v126, v135("%s %s has %.2f clear (at least %g)", v127, v136, v134, v137))
			return v126
		end
	elseif v127 == "stair" then
		local v138 = p125.to
		if v138 == nil then
			local v139 = ("stair %* has no head (to)"):format(p125.name)
			table.insert(v126, v139)
			return v126
		end
		local v140 = v138[2] - p125.ly
		local v141 = (v138[1] - p125.lx) ^ 2 + (v138[3] - p125.lz) ^ 2
		local v142 = math.sqrt(v141)
		local v143 = math.abs(v140)
		local v144 = math.atan2(v143, v142)
		local v145 = math.deg(v144)
		if v_u_6.stair.ramp + 1e-6 < v145 then
			local v146 = string.format
			local v147 = p125.name
			local v148 = v_u_6.stair.ramp
			table.insert(v126, v146("stair %s rises at %.1f degrees (at most %g)", v147, v145, v148))
			return v126
		end
	elseif v127 == "ladder" and (p125.h or 0) <= 0 then
		local v149 = ("ladder %* has no height (h)"):format(p125.name)
		table.insert(v126, v149)
	end
	return v126
end
local function v_u_153(p150) -- name: unit
	local v151 = p150[1] * p150[1] + p150[2] * p150[2] + p150[3] * p150[3]
	local v152 = math.sqrt(v151)
	return v152 >= 1e-9 and { p150[1] / v152, p150[2] / v152, p150[3] / v152 } or nil
end
local function v_u_156(p154, p155) -- name: cross
	return { p154[2] * p155[3] - p154[3] * p155[2], p154[3] * p155[1] - p154[1] * p155[3], p154[1] * p155[2] - p154[2] * p155[1] }
end
local function v_u_161(p157, p158, p159, p160) -- name: place
	return { p157[1] + p157[4] * p158 + p157[5] * p159 + p157[6] * p160, p157[2] + p157[7] * p158 + p157[8] * p159 + p157[9] * p160, p157[3] + p157[10] * p158 + p157[11] * p159 + p157[12] * p160 }
end
function v_u_3.shape(p162, p163, p164) -- name: shape
	-- upvalues: (copy) v_u_161, (copy) v_u_153
	local v165 = p164[1] / 2
	local v166 = p164[2] / 2
	local v167 = p164[3] / 2
	local v168 = { p163[4], p163[7], p163[10] }
	local v169 = { p163[5], p163[8], p163[11] }
	local v170 = { p163[6], p163[9], p163[12] }
	local v171 = {}
	local v172 = { v168, v169, v170 }
	local v173 = { v168, v169, v170 }
	if p162 == "wedge" then
		for _, v174 in { -1, 1 } do
			local v175 = v_u_161(p163, v174 * v165, -v166, -v167)
			table.insert(v171, v175)
			local v176 = v_u_161(p163, v174 * v165, -v166, v167)
			table.insert(v171, v176)
			local v177 = v_u_161(p163, v174 * v165, v166, v167)
			table.insert(v171, v177)
		end
		local v178 = v_u_161(p163, 0, v167, -v166)
		local v179 = v_u_161(p163, 0, 0, 0)
		local v180 = v_u_153({ v178[1] - v179[1], v178[2] - v179[2], v178[3] - v179[3] })
		local v181 = v_u_161(p163, 0, v166, v167)
		local v182 = v_u_153({ v181[1] - v179[1], v181[2] - v179[2], v181[3] - v179[3] })
		if v180 then
			table.insert(v172, v180)
		end
		if v182 then
			table.insert(v173, v182)
		end
	else
		for _, v183 in { -1, 1 } do
			for _, v184 in { -1, 1 } do
				for _, v185 in { -1, 1 } do
					local v186 = v_u_161(p163, v183 * v165, v184 * v166, v185 * v167)
					table.insert(v171, v186)
				end
			end
		end
	end
	return {
		["kind"] = p162,
		["verts"] = v171,
		["normals"] = v172,
		["edges"] = v173,
		["centre"] = { p163[1], p163[2], p163[3] },
		["radius"] = math.min(v165, v166, v167)
	}
end
function v_u_3.frame(p187) -- name: frame
	local v188 = p187.yaw
	local v189 = math.cos(v188)
	local v190 = p187.yaw
	local v191 = math.sin(v190)
	return {
		p187.x,
		p187.y,
		p187.z,
		v189,
		0,
		v191,
		0,
		1,
		0,
		-v191,
		0,
		v189
	}
end
local function v_u_198(p192, p193) -- name: project
	local v194 = (1 / 0)
	local v195 = (-1 / 0)
	for _, v196 in p192 do
		local v197 = v196[1] * p193[1] + v196[2] * p193[2] + v196[3] * p193[3]
		if v197 < v194 then
			v194 = v197
		end
		if v195 >= v197 then
			continue
		end
		v195 = v197
	end
	return v194, v195
end
local function v_u_215(p199, p200, p201) -- name: ballMeets
	-- upvalues: (copy) v_u_3
	local v202 = v_u_3.frame(p200)
	local v203 = p199.centre[1] - v202[1]
	local v204 = p199.centre[2] - v202[2]
	local v205 = p199.centre[3] - v202[3]
	local v206 = { p200.sx / 2, p200.sy / 2, p200.sz / 2 }
	local v207 = 0
	for v208 = 1, 3 do
		local v209 = { v202[v208 + 3], v202[v208 + 6], v202[v208 + 9] }
		local v210 = v203 * v209[1] + v204 * v209[2] + v205 * v209[3]
		local v211 = math.abs(v210) - v206[v208]
		local v212 = math.max(v211, 0)
		v207 = v207 + v212 * v212
	end
	local v213 = p199.radius - p201
	local v214
	if v213 > 0 then
		v214 = v207 < v213 * v213
	else
		v214 = false
	end
	return v214
end
function v_u_3.meets(p216, p217) -- name: meets
	-- upvalues: (copy) v_u_4, (copy) v_u_215, (copy) v_u_3, (copy) v_u_153, (copy) v_u_156, (copy) v_u_198
	local v218 = v_u_4.tolerance
	if p216.kind == "ball" then
		return v_u_215(p216, p217, v218)
	end
	local v219 = v_u_3.shape("box", v_u_3.frame(p217), { p217.sx, p217.sy, p217.sz })
	local v220 = {}
	for _, v221 in p216.normals do
		table.insert(v220, v221)
	end
	for _, v222 in v219.normals do
		table.insert(v220, v222)
	end
	for _, v223 in p216.edges do
		for _, v224 in v219.edges do
			local v225 = v_u_153((v_u_156(v223, v224)))
			if not v225 then
				continue
			end
			table.insert(v220, v225)
		end
	end
	for _, v226 in v220 do
		local v227, v228 = v_u_198(p216.verts, v226)
		local v229, v230 = v_u_198(v219.verts, v226)
		if math.min(v228, v230) - math.max(v227, v229) > v218 then
			continue
		end
		return false
	end
	return true
end
function v_u_3.pitRows(p231) -- name: pitRows
	local v232 = p231.pillars
	local v233 = {}
	for v234 = 0, v232.count - 1 do
		local v235 = ("pillar%*"):format(v234 + 1)
		local v236 = v232.radius + v232.sz / 2 + 0.8
		local v237 = v232.startDeg + v234 * 360 / v232.count
		local v238 = math.rad(v237)
		local v239 = {
			["kind"] = "room",
			["name"] = nil,
			["lx"] = nil,
			["ly"] = 0,
			["lz"] = nil,
			["yaw"] = nil,
			["name"] = v235,
			["lx"] = math.cos(v238) * v236,
			["lz"] = math.sin(v238) * v236,
			["yaw"] = 90 - v237
		}
		table.insert(v233, v239)
	end
	local v240 = p231.lowWalls
	for v241 = 0, v240.count - 1 do
		local v242 = ("lowWall%*"):format(v241 + 1)
		local v243 = v240.radius + v240.sz / 2 + 0.8
		local v244 = v240.startDeg + v241 * 360 / v240.count
		local v245 = math.rad(v244)
		local v246 = {
			["kind"] = "room",
			["name"] = nil,
			["lx"] = nil,
			["ly"] = 0,
			["lz"] = nil,
			["yaw"] = nil,
			["name"] = v242,
			["lx"] = math.cos(v245) * v243,
			["lz"] = math.sin(v245) * v243,
			["yaw"] = 90 - v244
		}
		table.insert(v233, v246)
	end
	for v247 = 0, p231.spawns - 1, 6 do
		local v248 = ("spawn%*"):format(v247 + 1)
		local v249 = p231.spawnRadius
		local v250 = p231.spawnStartDeg + v247 * 360 / p231.spawns
		local v251 = math.rad(v250)
		local v252 = {
			["kind"] = "room",
			["name"] = nil,
			["lx"] = nil,
			["ly"] = 0,
			["lz"] = nil,
			["yaw"] = nil,
			["name"] = v248,
			["lx"] = math.cos(v251) * v249,
			["lz"] = math.sin(v251) * v249,
			["yaw"] = 90 - v250
		}
		table.insert(v233, v252)
	end
	return v233
end
return v_u_3