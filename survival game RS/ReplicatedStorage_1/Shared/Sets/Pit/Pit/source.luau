local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Construct.Devices)
local v_u_3 = require(v1.Shared.Sets.Dressed)
local v_u_4 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Plan)
local v_u_5 = require(v1.Shared.Sets.Construct.Ward)
local v6 = {}
local v_u_7 = {
	["decor"] = true,
	["shadow"] = false
}
local v_u_8 = {
	["shadow"] = false
}
local function v_u_16(p9, p10, p11, p12, p13) -- name: onRing
	local v14 = p9 + math.cos(p12) * p11
	local v15 = p10 + math.sin(p12) * p11
	return CFrame.lookAt(Vector3.new(v14, p13, v15), (Vector3.new(p9, p13, p10)))
end
local function v_u_26(p17, p18, p19) -- name: floor
	-- upvalues: (copy) v_u_4, (copy) v_u_7, (copy) v_u_5
	local v20 = p19.x
	local v21 = p19.y
	local v22 = p19.z
	local v23 = p19.floorRadius
	local v24 = CFrame.new(v20, v21, v22)
	v_u_4.cylinder(p17, "Floor", v24 * CFrame.new(0, -1, 0), 2, 2 * v23 + 2, "concrete")
	v_u_4.cylinder(p17, "Ring", v24 * CFrame.new(0, 0.01, 0), 0.04, 2 * v23 - 6, "hazardRed", v_u_7)
	v_u_4.cylinder(p17, "Inner", v24 * CFrame.new(0, 0.02, 0), 0.04, 2 * v23 - 8, "concrete", v_u_7)
	v_u_5.build(p17, v24 * CFrame.new(0, 0.02, 0) * CFrame.Angles(1.5707963267948966, 0, 0), 14, "inkSoft", 0.04)
	for _, v25 in p18.pit.spawns do
		v_u_4.cylinder(p17, "Mark", CFrame.new(v25.x, v21 + 0.05, v25.z), 0.06, 3, "ink", v_u_7)
	end
end
local function v_u_43(p27, p28) -- name: wall
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v29 = p28.x
	local v30 = p28.y
	local v31 = p28.z
	local v32 = p28.floorRadius
	local v33 = p28.wallSegments
	local v34 = p28.wallThickness
	local v35 = v_u_4.model("Wall", p27)
	for v36 = 0, v33 - 1 do
		local v37 = (v36 + 0.5) / v33 * 3.141592653589793 * 2
		local v38 = v32 + v34 / 2
		local v39 = v29 + math.cos(v37) * v38
		local v40 = v31 + math.sin(v37) * v38
		local v41 = CFrame.lookAt(Vector3.new(v39, v30, v40), (Vector3.new(v29, v30, v31)))
		local v42 = v_u_3.place(v35, "PitRingWall", v41)
		assert(v42, "Pit: no Meshes/Data for PitRingWall")
		v42.ModelStreamingMode = Enum.ModelStreamingMode.Default
	end
end
local function v_u_72(p44, p45) -- name: cover
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_7
	local v46 = p45.x
	local v47 = p45.y
	local v48 = p45.z
	local v49 = p45.pillars
	local v50 = CFrame.new(0, v49.sy - 2, -v49.sz / 2)
	local v51 = v_u_3.socket("PitPillar", "Strip") or v50
	for v52 = 0, v49.count - 1 do
		local v53 = v49.radius
		local v54 = v49.startDeg
		local v55 = math.rad(v54) + v52 / v49.count * 3.141592653589793 * 2
		local v56 = v46 + math.cos(v55) * v53
		local v57 = v48 + math.sin(v55) * v53
		local v58 = CFrame.lookAt(Vector3.new(v56, v47, v57), (Vector3.new(v46, v47, v48)))
		local v59 = v_u_3.place(p44, "PitPillar", v58)
		assert(v59, "Pit: no Meshes/Data for PitPillar")
		v59.ModelStreamingMode = Enum.ModelStreamingMode.Default
		v59.Name = "Pillar"
		local v60 = v_u_4.part
		local v61 = v58 * v51 * CFrame.new(0, 0, -0.05)
		local v62 = v49.sx - 1
		v60(p44, "Strip", v61, Vector3.new(v62, 0.25, 0.1), "signalRed", v_u_7)
	end
	local v63 = p45.lowWalls
	for v64 = 0, v63.count - 1 do
		local v65 = v63.radius
		local v66 = v63.startDeg
		local v67 = math.rad(v66) + v64 / v63.count * 3.141592653589793 * 2
		local v68 = v46 + math.cos(v67) * v65
		local v69 = v48 + math.sin(v67) * v65
		local v70 = CFrame.lookAt(Vector3.new(v68, v47, v69), (Vector3.new(v46, v47, v48)))
		local v71 = v_u_3.place(p44, "PitLowWall", v70)
		assert(v71, "Pit: no Meshes/Data for PitLowWall")
		v71.ModelStreamingMode = Enum.ModelStreamingMode.Default
		v71.Name = "LowWall"
	end
end
local function v_u_76(p73, p74) -- name: tierTop
	for _, v75 in p73.bowl.tiers do
		if v75.inner > p74 or p74 >= v75.outer then
			continue
		end
		return v75.top
	end
	return p73.y + p73.wallHeight
end
local function v_u_96(p77, p78) -- name: bowl
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_7
	local v79 = p78.x
	local v80 = p78.y
	local v81 = p78.z
	local v82 = p78.bowl
	local v83 = v82.segments
	local v84 = v82.wall
	local v85 = v_u_4.model("Bowl", p77)
	local v86 = CFrame.new(v79, v80, v81)
	local v87 = CFrame.new(v84.inner - 0.25, v84.top - 0.9, 0)
	local v88 = v_u_3.socket("PitTerrace", "Line") or v87
	local v89 = 2 * v84.inner
	local v90 = 3.141592653589793 / v83
	local v91 = v89 * math.sin(v90) + 0.1
	for v92 = 0, v83 - 1 do
		local v93 = (v92 + 0.5) / v83 * 3.141592653589793 * 2
		local v94 = v86 * CFrame.Angles(0, -v93, 0)
		local v95 = v_u_3.place(v85, "PitTerrace", v94)
		assert(v95, "Pit: no Meshes/Data for PitTerrace")
		v95.ModelStreamingMode = Enum.ModelStreamingMode.Default
		v_u_4.part(v85, "RingLine", v94 * CFrame.new(v88.Position), Vector3.new(0.1, 0.35, v91), "signalRed", v_u_7)
	end
end
local function v_u_120(p97, p98) -- name: masts
	-- upvalues: (copy) v_u_76, (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_7
	local v99 = p98.x
	local v100 = p98.y
	local v101 = p98.z
	local v102 = p98.floodlights
	local v103 = v100 + p98.wallHeight + v102.height
	for v104 = 0, v102.count - 1 do
		local v105 = v102.startDeg
		local v106 = math.rad(v105) + v104 / v102.count * 3.141592653589793 * 2
		local v107 = v102.radius
		local v108 = v99 + math.cos(v106) * v107
		local v109 = v101 + math.sin(v106) * v107
		local v110 = v_u_76(p98, v102.radius)
		local v111 = CFrame.lookAt(Vector3.new(v108, v110, v109), (Vector3.new(v99, v110, v101)))
		local v112 = v_u_3.place(p97, "PitMast", v111)
		assert(v112, "Pit: no Meshes/Data for PitMast")
		v112.ModelStreamingMode = Enum.ModelStreamingMode.Default
		v112.Name = "Mast"
		local v113 = v103 - v110
		for _, v114 in {
			{
				["name"] = "FloodL",
				["x"] = -1.8
			},
			{
				["name"] = "FloodR",
				["x"] = 1.8
			}
		} do
			local v115 = v114.name
			local v116 = CFrame.new(v114.x, v113 - 0.2, -2.2)
			local v117 = v_u_3.socket("PitMast", v115) or v116
			v_u_2.floodlight(p97, v111 * v117 * CFrame.Angles(-0.24434609527920614, 0, 0), true, "pitFloodlight")
		end
		local v118 = CFrame.new(0, v113 + 1, 0)
		local v119 = v_u_3.socket("PitMast", "Aviation") or v118
		v_u_4.part(p97, "Aviation", v111 * v119, Vector3.new(0.9, 0.9, 0.9), "signalRed", v_u_7)
	end
end
local function v_u_136(p_u_121, p122) -- name: rim
	-- upvalues: (copy) v_u_16, (copy) v_u_4, (copy) v_u_7, (copy) v_u_2
	local v_u_123 = p122.x
	local v_u_124 = p122.y
	local v_u_125 = p122.z
	local v_u_126 = p122.floorRadius
	local v_u_127 = p122.wallHeight
	local v_u_128 = p122.wallThickness
	local function v133(p129, p130, p131) -- name: each
		-- upvalues: (ref) v_u_16, (copy) v_u_123, (copy) v_u_125, (copy) v_u_126, (copy) v_u_128, (copy) v_u_124, (copy) v_u_127
		for v132 = 0, p129 - 1 do
			p131(v_u_16(v_u_123, v_u_125, v_u_126 + v_u_128 + 0.2, math.rad(p130) + v132 / p129 * 3.141592653589793 * 2, v_u_124 + v_u_127 + 2.6))
		end
	end
	v133(p122.cameras.count, p122.cameras.startDeg, function(p134)
		-- upvalues: (ref) v_u_4, (copy) p_u_121, (ref) v_u_7, (ref) v_u_2
		v_u_4.part(p_u_121, "CameraPost", p134 * CFrame.new(0, -1.3, 0.6), Vector3.new(0.6, 2.6, 0.6), "steel", v_u_7)
		v_u_2.camera(p_u_121, p134)
	end)
	v133(p122.speakers.count, p122.speakers.startDeg, function(p135)
		-- upvalues: (ref) v_u_4, (copy) p_u_121, (ref) v_u_7, (ref) v_u_2
		v_u_4.part(p_u_121, "SpeakerPost", p135 * CFrame.new(0, -1.3, 0.6), Vector3.new(0.6, 2.6, 0.6), "steel", v_u_7)
		v_u_2.speaker(p_u_121, p135)
	end)
end
local function v_u_159(p137, p138) -- name: screens
	-- upvalues: (copy) v_u_4, (copy) v_u_8, (copy) v_u_7, (copy) v_u_5
	local v139 = p138.screens
	local v140 = p138.bowl.wall
	for _, v141 in v139.angles do
		local v142 = p138.x
		local v143 = p138.z
		local v144 = v140.inner
		local v145 = math.rad(v141)
		local v146 = v139.y
		local v147 = v142 + math.cos(v145) * v144
		local v148 = v143 + math.sin(v145) * v144
		local v149 = CFrame.lookAt(Vector3.new(v147, v146, v148), (Vector3.new(v142, v146, v143)))
		local v150 = v_u_4.model("Screen", p137)
		local v151 = v_u_4.part
		local v152 = v149 * CFrame.new(0, 0, -0.6)
		local v153 = v139.width
		local v154 = v139.height
		v151(v150, "ScreenFrame", v152, Vector3.new(v153, v154, 1.2), "steel", v_u_8)
		local v155 = v_u_4.part
		local v156 = v149 * CFrame.new(0, 0, -1.25)
		local v157 = v139.width - 1.2
		local v158 = v139.height - 1.2
		v155(v150, "ScreenFace", v156, Vector3.new(v157, v158, 0.1), "screen", v_u_7)
		v_u_5.build(v150, v149 * CFrame.new(0, 0, -1.3), v139.ward, "lens", 0.06)
		v_u_4.part(v150, "Tally", v149 * CFrame.new(v139.width / 2 - 1.3, v139.height / 2 - 1.3, -1.32), Vector3.new(0.5, 0.5, 0.06), "signalRed", v_u_7)
	end
end
local function v_u_182(p160, p161) -- name: booth
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_7, (copy) v_u_5
	local v162 = p161.gallery
	local v163 = p161.booth
	local v164 = CFrame.lookAt
	local v165 = v162.x
	local v166 = v162.y - 1
	local v167 = v162.z + v163.back
	local v168 = Vector3.new(v165, v166, v167)
	local v169 = v162.lookX
	local v170 = v162.y - 1
	local v171 = v162.lookZ
	local v172 = v164(v168, (Vector3.new(v169, v170, v171)))
	local v173 = v163.depth / 2
	local v174 = v_u_3.place(p160, "PitBooth", v172)
	assert(v174, "Pit: no Meshes/Data for PitBooth")
	v174.ModelStreamingMode = Enum.ModelStreamingMode.Default
	v174.Name = "Booth"
	local v175 = CFrame.new(0, v163.height / 2 - 0.4, -v173 - 0.1)
	local v176 = v_u_3.socket("PitBooth", "Light") or v175
	local v177 = v_u_4.part
	local v178 = v172 * v176
	local v179 = v163.width - 2
	v177(p160, "BoothLight", v178, Vector3.new(v179, 0.25, 0.1), "signalRed", v_u_7)
	local v180 = CFrame.new(0, -2.6, -v173 - 0.12)
	local v181 = v_u_3.socket("PitBooth", "Ward") or v180
	v_u_5.build(p160, v172 * v181, 2.4, "polymer", 0.06)
end
function v6.build(p183, p184) -- name: build
	-- upvalues: (copy) v_u_4, (copy) v_u_26, (copy) v_u_43, (copy) v_u_72, (copy) v_u_96, (copy) v_u_120, (copy) v_u_136, (copy) v_u_159, (copy) v_u_182
	local v185 = p184.cfg.pit
	local v186 = v_u_4.model("Pit", p183, "Persistent")
	v_u_26(v186, p184, v185)
	v_u_43(v186, v185)
	v_u_72(v186, v185)
	v_u_96(v186, v185)
	v_u_120(v186, v185)
	v_u_136(v186, v185)
	v_u_159(v186, v185)
	v_u_182(v186, v185)
	return v186
end
return v6