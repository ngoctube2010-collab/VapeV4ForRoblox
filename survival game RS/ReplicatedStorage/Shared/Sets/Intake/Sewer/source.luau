local v_u_1 = require("../../Config/Sewer")
local v_u_2 = require("../Dressed")
local v_u_3 = require("../../Meshes/MeshFactory")
local v_u_4 = require("./Parts")
local v_u_5 = require("../../Config/Showcase")
local v_u_6 = require("../../Logic/SewerMaze")
local v_u_7 = {}
local v_u_8 = v_u_1.colors
local v_u_9 = v_u_1.materials
local v_u_10 = v_u_1.grid
local v_u_11 = 0
local function v_u_79(p12) -- name: floorAndRoof
	-- upvalues: (copy) v_u_10, (copy) v_u_1, (copy) v_u_8, (copy) v_u_9, (ref) v_u_11, (copy) v_u_4
	local v13 = v_u_10.wall / 2
	local v14 = v_u_10.x0 - v13
	local v15 = v_u_10.x0 + v_u_10.cols * v_u_10.pitch + v13
	local v16 = v_u_10.z0 - v13
	local v17 = v_u_10.z0 + v_u_10.rows * v_u_10.pitch + v13
	local v18 = v_u_1.slab
	local v19 = v_u_10.floor - v18
	local v20 = v_u_10.floor
	local v21 = v_u_8.floor
	local v22 = v_u_9.floor
	local v23 = CFrame.new((v14 + v15) / 2, (v19 + v20) / 2, (v16 + v17) / 2)
	local v24 = v15 - v14
	local v25 = v20 - v19
	local v26 = v17 - v16
	local v27 = Vector3.new(v24, v25, v26)
	v_u_11 = v_u_11 + 1
	v_u_4.block(p12, "Floor", v23, v27, v21, v22, nil)
	local v28 = v_u_1.water
	if v28.depth > 0 then
		local v29 = v14 + v_u_10.wall
		local v30 = v15 - v_u_10.wall
		local v31 = v_u_10.floor
		local v32 = v_u_10.floor + v28.depth
		local v33 = v16 + v_u_10.wall
		local v34 = v17 - v_u_10.wall
		local v35 = v_u_8.water
		local v36 = {
			["collide"] = false,
			["shadow"] = false,
			["transparency"] = nil,
			["reflectance"] = nil,
			["transparency"] = v28.transparency,
			["reflectance"] = v28.reflectance
		}
		local v37 = CFrame.new((v29 + v30) / 2, (v31 + v32) / 2, (v33 + v34) / 2)
		local v38 = v30 - v29
		local v39 = v32 - v31
		local v40 = v34 - v33
		local v41 = Vector3.new(v38, v39, v40)
		v_u_11 = v_u_11 + 1
		v_u_4.block(p12, "Water", v37, v41, v35, "SmoothPlastic", v36)
	end
	local v42 = v_u_4.folder(p12, "Roof")
	local v43 = v_u_1.shaft
	local v44 = v43.lining.thick - v43.lining.inset
	local v45 = v43.x0 - v44
	local v46 = v43.x1 + v44
	local v47 = v43.z0 - v44
	local v48 = v43.z1 + v44
	local v49 = v_u_10.roof
	local v50 = v_u_10.roof + v_u_1.roofSlab
	local v51 = v_u_8.roof
	local v52 = v_u_9.roof
	local v53 = CFrame.new((v14 + v45) / 2, (v49 + v50) / 2, (v16 + v17) / 2)
	local v54 = v45 - v14
	local v55 = v50 - v49
	local v56 = v17 - v16
	local v57 = Vector3.new(v54, v55, v56)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v42, "West", v53, v57, v51, v52, nil)
	local v58 = v_u_8.roof
	local v59 = v_u_9.roof
	local v60 = CFrame.new((v46 + v15) / 2, (v49 + v50) / 2, (v16 + v17) / 2)
	local v61 = v15 - v46
	local v62 = v50 - v49
	local v63 = v17 - v16
	local v64 = Vector3.new(v61, v62, v63)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v42, "East", v60, v64, v58, v59, nil)
	local v65 = v_u_8.roof
	local v66 = v_u_9.roof
	local v67 = CFrame.new((v45 + v46) / 2, (v49 + v50) / 2, (v16 + v47) / 2)
	local v68 = v46 - v45
	local v69 = v50 - v49
	local v70 = v47 - v16
	local v71 = Vector3.new(v68, v69, v70)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v42, "North", v67, v71, v65, v66, nil)
	local v72 = v_u_8.roof
	local v73 = v_u_9.roof
	local v74 = CFrame.new((v45 + v46) / 2, (v49 + v50) / 2, (v48 + v17) / 2)
	local v75 = v46 - v45
	local v76 = v50 - v49
	local v77 = v17 - v48
	local v78 = Vector3.new(v75, v76, v77)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v42, "South", v74, v78, v72, v73, nil)
end
local function v_u_93(p80, p81) -- name: walls
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_10, (copy) v_u_8, (copy) v_u_9, (ref) v_u_11
	local v82 = v_u_4.folder(p80, "Walls")
	for v83, v84 in v_u_6.runs(p81, v_u_10) do
		local v85 = ("Wall%*"):format(v83)
		local v86 = CFrame.new(v84.x, v84.y, v84.z)
		local v87 = v84.sx
		local v88 = v84.sy
		local v89 = v84.sz
		local v90 = Vector3.new(v87, v88, v89)
		local v91 = v_u_8.wall
		local v92 = v_u_9.wall
		v_u_11 = v_u_11 + 1
		v_u_4.block(v82, v85, v86, v90, v91, v92, nil)
	end
end
local function v_u_108(p94) -- name: pipes
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (ref) v_u_11, (copy) v_u_8, (copy) v_u_9
	local v95 = v_u_4.folder(p94, "Pipes")
	for v96, v97 in v_u_1.pipes do
		local v98 = v97.from[1]
		local v99 = v97.y
		local v100 = v97.from[2]
		local v101 = Vector3.new(v98, v99, v100)
		local v102 = v97.to[1]
		local v103 = v97.y
		local v104 = v97.to[2]
		local v105 = Vector3.new(v102, v103, v104)
		local v106 = v105 - v101
		local v107 = v_u_4.facing((v101 + v105) / 2, v106) * CFrame.Angles(0, 1.5707963267948966, 0)
		v_u_11 = v_u_11 + 1
		v_u_4.cylinder(v95, ("Pipe%*"):format(v96), v107, v106.Magnitude, v97.d, v_u_8.pipe, v_u_9.pipe, {
			["collide"] = false,
			["shadow"] = false
		})
	end
end
local function v_u_124(p109, p110, p111, p112, p113, p114, p115, p116) -- name: lamp
	-- upvalues: (copy) v_u_4, (copy) v_u_10, (copy) v_u_8, (ref) v_u_11
	local v117 = v_u_4.model(p109, p110)
	local v118 = v_u_10.roof
	local v119 = CFrame.new(p111, v118 - 0.25, p112)
	local v120 = v_u_8.cage
	v_u_11 = v_u_11 + 1
	v_u_4.block(v117, "Cage", v119, Vector3.new(1.6, 0.5, 1.6), v120, "Metal", {
		["collide"] = false,
		["shadow"] = false
	})
	local v121 = CFrame.new(p111, v118 - 0.6, p112)
	v_u_11 = v_u_11 + 1
	local v122 = v_u_4.block(v117, "Bulb", v121, Vector3.new(1, 0.3, 1), p113, "Neon", {
		["collide"] = false,
		["shadow"] = false
	})
	local v123 = v_u_4.light(v122, "PointLight", p114, p115, p116)
	v123.Enabled = false
	return v123
end
local function v_u_134(p125, p126) -- name: lamps
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_6, (copy) v_u_10, (copy) v_u_124, (copy) v_u_8
	local v127 = v_u_4.folder(p125, "Lamps")
	local v128 = v_u_1.lamps
	for v129, v130 in v128.cells do
		local v131, v132 = v_u_6.centre(v_u_10, v130[1], v130[2])
		local v133 = v_u_124(v127, ("Lamp%*"):format(v129), v131, v132, v_u_8.bulb, v128.color, v128.brightness, v128.range)
		table.insert(p126, v133)
	end
end
local function v_u_253(p135, p136) -- name: shaft
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_10, (copy) v_u_8, (copy) v_u_9, (ref) v_u_11
	local v137 = v_u_1.shaft
	local v138 = v_u_4.model(p135, "Shaft")
	local v139 = v_u_1.shaft
	local v140 = v139.lining.thick - v139.lining.inset
	local v141 = v139.x0 - v140
	local v142 = v139.x1 + v140
	local v143 = v139.z0 - v140
	local v144 = v139.z1 + v140
	local v145 = v137.x0 + v137.lining.inset
	local v146 = v137.x1 - v137.lining.inset
	local v147 = v137.z0 + v137.lining.inset
	local v148 = v137.z1 - v137.lining.inset
	local v149 = v_u_1.grate
	local v150 = v_u_10.roof
	local v151 = v149.y
	local v152 = v_u_8.lining
	local v153 = v_u_9.lining
	local v154 = CFrame.new((v141 + v142) / 2, (v150 + v151) / 2, (v143 + v147) / 2)
	local v155 = v142 - v141
	local v156 = v151 - v150
	local v157 = v147 - v143
	local v158 = Vector3.new(v155, v156, v157)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v138, "LiningN", v154, v158, v152, v153, nil)
	local v159 = v_u_8.lining
	local v160 = v_u_9.lining
	local v161 = CFrame.new((v141 + v142) / 2, (v150 + v151) / 2, (v148 + v144) / 2)
	local v162 = v142 - v141
	local v163 = v151 - v150
	local v164 = v144 - v148
	local v165 = Vector3.new(v162, v163, v164)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v138, "LiningS", v161, v165, v159, v160, nil)
	local v166 = v_u_8.lining
	local v167 = v_u_9.lining
	local v168 = CFrame.new((v141 + v145) / 2, (v150 + v151) / 2, (v147 + v148) / 2)
	local v169 = v145 - v141
	local v170 = v151 - v150
	local v171 = v148 - v147
	local v172 = Vector3.new(v169, v170, v171)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v138, "LiningW", v168, v172, v166, v167, nil)
	local v173 = v_u_8.lining
	local v174 = v_u_9.lining
	local v175 = CFrame.new((v146 + v142) / 2, (v150 + v151) / 2, (v147 + v148) / 2)
	local v176 = v142 - v146
	local v177 = v151 - v150
	local v178 = v148 - v147
	local v179 = Vector3.new(v176, v177, v178)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v138, "LiningE", v175, v179, v173, v174, nil)
	local v180 = v145 + 1
	local v181 = v146 - 1
	local v182 = v_u_10.roof - 1.2
	local v183 = v_u_10.roof - 1
	local v184 = v147 + 1
	local v185 = v148 - 1
	local v186 = v_u_8.lining
	local v187 = CFrame.new((v180 + v181) / 2, (v182 + v183) / 2, (v184 + v185) / 2)
	local v188 = v181 - v180
	local v189 = v183 - v182
	local v190 = v185 - v184
	local v191 = Vector3.new(v188, v189, v190)
	v_u_11 = v_u_11 + 1
	local v192 = v_u_4.block(v138, "Daylight", v187, v191, v186, nil, {
		["collide"] = false,
		["shadow"] = false,
		["transparency"] = 1
	})
	local v193 = v_u_1.lamps.entry
	local v194 = v193.color
	local v195 = v193.brightness
	local v196 = v193.range
	local v197 = v_u_4.light(v192, "PointLight", v194, v195, v196)
	v197.Enabled = false
	table.insert(p136, v197)
	local v198 = (v137.x0 + v137.x1) / 2
	local v199 = (v137.z0 + v137.z1) / 2
	local v200 = v149.outer / 2
	local v201 = v149.y
	local v202 = v149.y + v149.height
	local v203 = v_u_4.model(v138, "Grate")
	local v204 = v198 - v200
	local v205 = v198 + v200
	local v206 = v199 - v200
	local v207 = v_u_8.steel
	local v208 = v_u_9.steel
	local v209 = CFrame.new((v204 + v205) / 2, (v201 + v202) / 2, (v206 + v147) / 2)
	local v210 = v205 - v204
	local v211 = v202 - v201
	local v212 = v147 - v206
	local v213 = Vector3.new(v210, v211, v212)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v203, "FrameN", v209, v213, v207, v208, nil)
	local v214 = v198 - v200
	local v215 = v198 + v200
	local v216 = v199 + v200
	local v217 = v_u_8.steel
	local v218 = v_u_9.steel
	local v219 = CFrame.new((v214 + v215) / 2, (v201 + v202) / 2, (v148 + v216) / 2)
	local v220 = v215 - v214
	local v221 = v202 - v201
	local v222 = v216 - v148
	local v223 = Vector3.new(v220, v221, v222)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v203, "FrameS", v219, v223, v217, v218, nil)
	local v224 = v198 - v200
	local v225 = v_u_8.steel
	local v226 = v_u_9.steel
	local v227 = CFrame.new((v224 + v145) / 2, (v201 + v202) / 2, (v147 + v148) / 2)
	local v228 = v145 - v224
	local v229 = v202 - v201
	local v230 = v148 - v147
	local v231 = Vector3.new(v228, v229, v230)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v203, "FrameW", v227, v231, v225, v226, nil)
	local v232 = v198 + v200
	local v233 = v_u_8.steel
	local v234 = v_u_9.steel
	local v235 = CFrame.new((v146 + v232) / 2, (v201 + v202) / 2, (v147 + v148) / 2)
	local v236 = v232 - v146
	local v237 = v202 - v201
	local v238 = v148 - v147
	local v239 = Vector3.new(v236, v237, v238)
	v_u_11 = v_u_11 + 1
	v_u_4.block(v203, "FrameE", v235, v239, v233, v234, nil)
	local v240 = v148 - v147 - 0.2
	for v241, v242 in v149.bars do
		local v243 = CFrame.new(v198 + v242.x, v202 - v149.bar.thick / 2, v147)
		local v244 = CFrame.Angles
		local v245 = v242.angle
		local v246 = v243 * v244(math.rad(v245), 0, 0)
		local v247 = ("Bar%*"):format(v241)
		local v248 = v246 * CFrame.new(0, 0, v240 / 2)
		local v249 = v149.bar.width
		local v250 = v149.bar.thick
		local v251 = Vector3.new(v249, v250, v240)
		local v252 = v_u_8.rust
		v_u_11 = v_u_11 + 1
		v_u_4.block(v203, v247, v248, v251, v252, "CorrodedMetal", {
			["collide"] = false,
			["shadow"] = false
		})
	end
end
local function v_u_261(p254, p255, p256, p257) -- name: dressed
	-- upvalues: (copy) v_u_2, (ref) v_u_11
	local v258 = v_u_2.place(p254, p255, p256, p257)
	local v259 = ("Sets/Intake/Sewer: no mesh data for %*"):format(p255)
	assert(v258, v259)
	for _, v260 in v258:GetDescendants() do
		if not v260:IsA("BasePart") then
			continue
		end
		v_u_11 = v_u_11 + 1
	end
	return v258
end
local function v_u_284(p262) -- name: chest
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_3, (copy) v_u_10, (copy) v_u_8, (ref) v_u_11, (copy) v_u_4
	local v263 = v_u_1.chest
	local v264 = v_u_5.show.proportion
	local v265 = v263.width * v264.height
	local v266 = v263.width * v264.depth
	local v267 = v_u_3.data("SewerExit").meta
	local v268
	if v267 then
		local v269 = v267.Deck
		v268 = type(v269) ~= "number" and 0 or v267.Deck
	else
		v268 = 0
	end
	local v270 = v263.at[1]
	local v271 = v_u_10.floor + v268
	local v272 = v263.at[2]
	local v273 = Vector3.new(v270, v271, v272)
	local v274 = CFrame.lookAt(v273, v273 - Vector3.new(1, 0, 0)) * CFrame.new(0, v265 / 2, 0)
	local v275 = v263.width
	local v276 = Vector3.new(v275, v265, v266)
	local v277 = v_u_8.steel
	v_u_11 = v_u_11 + 1
	local v278 = v_u_4.block(p262, "Chest", v274, v276, v277, nil, {
		["shadow"] = false,
		["transparency"] = 1
	})
	local v279 = Instance.new("Attachment")
	v279.Name = "PromptAt"
	local v280 = v265 / 2 + 0.6
	v279.Position = Vector3.new(0, v280, 0)
	v279.Parent = v278
	local v281 = v263.prompt
	local v282 = v263.prompt.hold
	local v283 = Instance.new("ProximityPrompt")
	v283.Name = "Open"
	v283.ActionText = v281.action
	v283.ObjectText = v281.object
	v283.MaxActivationDistance = v281.distance
	v283.HoldDuration = v282
	v283.RequiresLineOfSight = false
	v283.KeyboardKeyCode = Enum.KeyCode[v281.key]
	v283.Parent = v279
	return v278, v283
end
local function v_u_315(p285, p286) -- name: exitCell
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_6, (copy) v_u_10, (copy) v_u_261, (copy) v_u_8, (ref) v_u_11, (copy) v_u_284
	local v287 = v_u_4.model(p285, "Exit")
	local v288 = v_u_1.ladder
	local v289, v290 = v_u_6.centre(v_u_10, v_u_1.exit.i, v_u_1.exit.j)
	local v291 = v_u_261
	local v292 = CFrame.new(v289, v_u_10.floor, v290) * CFrame.Angles(0, 1.5707963267948966, 0)
	local v293 = {
		["name"] = "Bay",
		["decor"] = nil,
		["tints"] = nil,
		["materials"] = nil,
		["decor"] = {
			["Ladder"] = true,
			["Light"] = true,
			["Glow"] = true
		},
		["tints"] = {
			["Light"] = v_u_4.color(v_u_8.strip),
			["Glow"] = v_u_4.color(v_u_1.lamps.exit.color)
		},
		["materials"] = {
			["Light"] = "Neon",
			["Glow"] = "Neon"
		}
	}
	v291(v287, "SewerExit", v292, v293)
	local v294 = v_u_10.x0 + (v_u_1.exit.i + 1) * v_u_10.pitch - v_u_10.wall / 2
	local v295 = Instance.new("TrussPart")
	v295.Name = "Ladder"
	local v296 = v288.width
	local v297 = v288.height
	local v298 = v288.width
	v295.Size = Vector3.new(v296, v297, v298)
	v295.CFrame = CFrame.new(v294 - v288.width / 2, v_u_10.floor + v288.height / 2, v290)
	v295.Transparency = 1
	v295.Anchored = true
	v295.CanCollide = true
	v295.CanTouch = false
	v295.CanQuery = true
	v295.Parent = v287
	v_u_11 = v_u_11 + 1
	local v299 = Instance.new("Attachment")
	v299.Name = "PromptAt"
	local v300 = -v288.width / 2 - 0.5
	local v301 = v288.prompt.y - (v_u_10.floor + v288.height / 2)
	v299.Position = Vector3.new(v300, v301, 0)
	v299.Parent = v295
	local v302 = v288.prompt
	local v303 = Instance.new("ProximityPrompt")
	v303.Name = "Climb"
	v303.ActionText = v302.action
	v303.ObjectText = v302.object
	v303.MaxActivationDistance = v302.distance
	v303.HoldDuration = 0
	v303.RequiresLineOfSight = false
	v303.KeyboardKeyCode = Enum.KeyCode[v302.key]
	v303.Parent = v299
	local v304 = v_u_1.hatch
	local v305 = CFrame.new(v304.at[1], v_u_10.roof - 1.2, v304.at[2])
	local v306 = v_u_8.lining
	v_u_11 = v_u_11 + 1
	local v307 = v_u_4.block(v287, "Daylight", v305, Vector3.new(1, 1, 1), v306, nil, {
		["collide"] = false,
		["shadow"] = false,
		["transparency"] = 1
	})
	local v308 = v_u_1.lamps.exit
	local v309 = v308.color
	local v310 = v308.brightness
	local v311 = v308.range
	local v312 = v_u_4.light(v307, "PointLight", v309, v310, v311)
	v312.Enabled = false
	table.insert(p286, v312)
	local v313, v314 = v_u_284(v287)
	return v295, v303, v313, v314
end
local function v_u_322(p316) -- name: manhole
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_261
	local v317 = v_u_1.hatch
	local v318 = v_u_4.model(p316, "Manhole")
	local v319 = CFrame.new(v317.at[1], 0, v317.at[2])
	v_u_261(v318, "SewerManhole", v319, {
		["name"] = "Frame",
		["except"] = nil,
		["except"] = {
			["Lid"] = true
		}
	})
	local v320 = v_u_261(v318, "SewerManhole", v319, {
		["name"] = "Lid",
		["only"] = nil,
		["moves"] = true,
		["only"] = {
			["Lid"] = true
		}
	}):FindFirstChild("Lid")
	local v321
	if v320 then
		v321 = v320:IsA("BasePart")
	else
		v321 = v320
	end
	assert(v321, "Sets/Intake/Sewer: SewerManhole has no Lid stand-in")
	return v320, v320.CFrame
end
function v_u_7.carve(p_u_323) -- name: carve
	-- upvalues: (copy) v_u_1
	if p_u_323 == nil then
		return 0
	end
	local v324 = 0
	for _, v_u_325 in v_u_1.shaft.carves do
		if not pcall(function()
			-- upvalues: (copy) p_u_323, (copy) v_u_325
			local v326 = p_u_323
			local v327 = CFrame.new(v_u_325.at[1], v_u_325.at[2], v_u_325.at[3])
			local v328 = v_u_325.size[1]
			local v329 = v_u_325.size[2]
			local v330 = v_u_325.size[3]
			v326:FillBlock(v327, Vector3.new(v328, v329, v330), Enum.Material.Air)
		end) then
			continue
		end
		v324 = v324 + 1
	end
	return v324
end
function v_u_7.maze() -- name: maze
	-- upvalues: (copy) v_u_6, (copy) v_u_10, (copy) v_u_1
	return v_u_6.generate(v_u_10.cols, v_u_10.rows, v_u_1.seed, v_u_1.entry)
end
function v_u_7.build(p331) -- name: build
	-- upvalues: (ref) v_u_11, (copy) v_u_7, (copy) v_u_1, (copy) v_u_79, (copy) v_u_93, (copy) v_u_108, (copy) v_u_134, (copy) v_u_253, (copy) v_u_315, (copy) v_u_322
	v_u_11 = 0
	local v332 = v_u_7.maze()
	local v333 = Instance.new("Model")
	v333.Name = v_u_1.modelName
	local v334 = {}
	v_u_79(v333)
	v_u_93(v333, v332)
	v_u_108(v333)
	v_u_134(v333, v334)
	v_u_253(v333, v334)
	local v335, v336, v337, v338 = v_u_315(v333, v334)
	local v339, v340 = v_u_322(v333)
	v333:SetAttribute("Parts", v_u_11)
	v333:SetAttribute("Seed", v_u_1.seed)
	v333.Parent = p331
	return {
		["model"] = v333,
		["maze"] = v332,
		["ladder"] = v335,
		["prompt"] = v336,
		["chest"] = v337,
		["open"] = v338,
		["lid"] = v339,
		["hinge"] = v340,
		["lights"] = v334,
		["parts"] = v_u_11
	}
end
return v_u_7