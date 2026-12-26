local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Devices)
local v_u_3 = require(v1.Shared.Sets.Dressed)
local v_u_4 = require(v1.Shared.Logic.MapGen.Height)
local v_u_5 = require(script.Parent.Kit)
require(v1.Shared.Logic.MapGen.Plan)
local v6 = {}
local v_u_7 = {
	["decor"] = true,
	["shadow"] = false
}
local function v_u_21(p8, p9, p10, p11) -- name: groundAlong
	-- upvalues: (copy) v_u_4
	local v12 = (p11 - p10) / 6
	local v13 = math.ceil(v12)
	local v14 = math.max(2, v13)
	local v15 = (-1 / 0)
	local v16 = (1 / 0)
	for v17 = 0, v14 do
		local v18 = p10 + (p11 - p10) * v17 / v14
		local v19 = p9.origin + p9.along * v18 + p9.inward * 3
		local v20 = v_u_4.at(p8.field, v19.X, v19.Z)
		v16 = math.min(v16, v20)
		v15 = math.max(v15, v20)
	end
	return v16, v15
end
local function v_u_33(p22, p23, p24, p25) -- name: frameAt
	local v26 = p22.origin + p22.along * p23 + p22.inward * p25
	local v27 = CFrame.lookAt
	local v28 = v26.X
	local v29 = v26.Z
	local v30 = Vector3.new(v28, p24, v29)
	local v31 = v26.X
	local v32 = v26.Z
	return v27(v30, Vector3.new(v31, p24, v32) + p22.inward)
end
local function v_u_93(p34, p35, p36, p37, p38) -- name: panel
	-- upvalues: (copy) v_u_3, (copy) v_u_21, (copy) v_u_5, (copy) v_u_7
	local v39 = p35.cfg.wall
	local v40 = (p37 + p38) / 2
	local v41 = p38 - p37
	local v42 = p36.origin + p36.along * v40 + p36.inward * 0
	local v43 = CFrame.lookAt
	local v44 = v42.X
	local v45 = v42.Z
	local v46 = Vector3.new(v44, 0, v45)
	local v47 = v42.X
	local v48 = v42.Z
	local v49 = v43(v46, Vector3.new(v47, 0, v48) + p36.inward)
	local v50 = v_u_3.place(p34, "WallPanel", v49)
	assert(v50, "Wall: no Meshes/Data for WallPanel")
	v50.ModelStreamingMode = Enum.ModelStreamingMode.Default
	local v51 = v39.plinth
	local v52 = v41 / v51.pieces
	for v53 = 0, v51.pieces - 1 do
		local v54 = p37 + v53 * v52
		local v55 = v54 + v52
		local v56, v57 = v_u_21(p35, p36, v54, v55)
		local v58 = v56 - 2
		local v59 = v57 + v51.height - 1.5
		local v60 = v_u_5.part
		local v61 = (v54 + v55) / 2
		local v62 = (v58 + v59) / 2
		local v63 = v51.out / 2
		local v64 = p36.origin + p36.along * v61 + p36.inward * v63
		local v65 = CFrame.lookAt
		local v66 = v64.X
		local v67 = v64.Z
		local v68 = Vector3.new(v66, v62, v67)
		local v69 = v64.X
		local v70 = v64.Z
		local v71 = v65(v68, Vector3.new(v69, v62, v70) + p36.inward)
		local v72 = v59 - v58
		local v73 = v51.out
		v60(p34, "Plinth", v71, Vector3.new(v52, v72, v73), "ink", {
			["shadow"] = false
		})
		local v74 = v57 + 0.9
		local v75 = v59 - 0.9
		local v76 = (v75 - v74) / 1.4142135623730951
		if v76 <= 0.8 then
			continue
		end
		local v77 = v52 / v51.barEvery
		local v78 = math.floor(v77)
		for v79 = 0, v78 - 1 do
			local v80 = v54 + (v79 + 0.5) * v52 / v78
			local v81 = v_u_5.part
			local v82 = (v74 + v75) / 2
			local v83 = v51.out + 0.12
			local v84 = p36.origin + p36.along * v80 + p36.inward * v83
			local v85 = CFrame.lookAt
			local v86 = v84.X
			local v87 = v84.Z
			local v88 = Vector3.new(v86, v82, v87)
			local v89 = v84.X
			local v90 = v84.Z
			local v91 = v85(v88, Vector3.new(v89, v82, v90) + p36.inward) * CFrame.Angles(0, 0, 0.7853981633974483)
			local v92 = v51.barWidth
			v81(p34, "Bar", v91, Vector3.new(v92, v76, 0.25), "hazardRed", v_u_7)
		end
	end
end
local function v_u_114(p94, p95, p96) -- name: devices
	-- upvalues: (copy) v_u_2, (copy) v_u_33
	local v97 = p95.cfg.wall
	local v98 = p95.cfg.half
	local v99 = v97.camerasEvery
	local v100 = v99 / 2
	while v100 < 2 * v98 do
		v_u_2.camera(p94, v_u_33(p96, v100, v97.topY - 6, 0))
		v100 = v100 + v99
	end
	local v101 = v97.speakersEvery
	local v102 = v101 / 2
	while v102 < 2 * v98 do
		v_u_2.speaker(p94, v_u_33(p96, v102, v97.topY - 9, 0))
		v102 = v102 + v101
	end
	local v103 = v97.floodlightsEvery
	local v104 = v103 / 2
	while v104 < 2 * v98 do
		local v105 = v_u_2.floodlight
		local v106 = v97.topY - 2.5
		local v107 = p96.origin + p96.along * v104 + p96.inward * 0
		local v108 = CFrame.lookAt
		local v109 = v107.X
		local v110 = v107.Z
		local v111 = Vector3.new(v109, v106, v110)
		local v112 = v107.X
		local v113 = v107.Z
		v105(p94, v108(v111, Vector3.new(v112, v106, v113) + p96.inward), false)
		v104 = v104 + v103
	end
end
local v_u_115 = {
	["1,1"] = 0,
	["1,-1"] = 90,
	["-1,-1"] = 180,
	["-1,1"] = 270
}
local function v_u_135(p116, p117, p118, p119) -- name: tower
	-- upvalues: (copy) v_u_115, (copy) v_u_3, (copy) v_u_5, (copy) v_u_7, (copy) v_u_2
	local v120 = p117.cfg.wall
	local v121 = v120.towers.topY
	local v122 = v_u_115[("%*,%*"):format(math.sign(p118), (math.sign(p119)))] or 0
	local v123 = CFrame.new(p118, 0, p119) * CFrame.Angles(0, math.rad(v122), 0)
	local v124 = v_u_3.place(p116, "WallTower", v123)
	assert(v124, "Wall: no Meshes/Data for WallTower")
	v124.ModelStreamingMode = Enum.ModelStreamingMode.Default
	local v125 = v120.towers.size / 2
	local v126 = v_u_5.part
	local v127 = CFrame.new(0, v121 + 2.6, 0)
	v126(p116, "Aviation", v123 * (v_u_3.socket("WallTower", "Aviation") or v127), Vector3.new(1.2, 1.2, 1.2), "signalRed", v_u_7)
	local v128 = CFrame.Angles(0, 1.5707963267948966, 0)
	local v129 = CFrame.new(-v125, v121 - 3, 0) * v128
	local v130 = v123 * (v_u_3.socket("WallTower", "FloodX") or v129)
	v_u_2.floodlight(p116, v130, false)
	local v131 = v_u_2.floodlight
	local v132 = CFrame.new(0, v121 - 3, -v125)
	v131(p116, v123 * (v_u_3.socket("WallTower", "FloodZ") or v132), false)
	local v133 = v_u_2.speaker
	local v134 = CFrame.new(-v125, v121 - 9, 0) * v128
	v133(p116, v123 * (v_u_3.socket("WallTower", "Speaker") or v134))
end
local function v_u_150(p136, p137) -- name: culvert
	-- upvalues: (copy) v_u_3
	local v138 = p137.cfg.wall.culvert
	if v138 ~= nil then
		local v139 = p137.cfg.wall.inner
		local v140 = CFrame.lookAt
		local v141 = v138.x
		local v142 = v138.y
		local v143 = -v139
		local v144 = Vector3.new(v141, v142, v143)
		local v145 = v138.x
		local v146 = v138.y
		local v147 = -v139 + 1
		local v148 = v140(v144, (Vector3.new(v145, v146, v147)))
		local v149 = v_u_3.place(p136, "WallCulvert", v148)
		assert(v149, "Wall: no Meshes/Data for WallCulvert")
		v149.ModelStreamingMode = Enum.ModelStreamingMode.Default
	end
end
function v6.build(p151, p152) -- name: build
	-- upvalues: (copy) v_u_5, (copy) v_u_93, (copy) v_u_114, (copy) v_u_135, (copy) v_u_150
	local v153 = p152.cfg.wall
	local v154 = p152.cfg.half
	local v155 = v153.inner
	local v156 = Instance.new("Folder")
	v156.Name = "Walls"
	v156.Parent = p151
	local v157 = {}
	local v158 = {
		["name"] = "North",
		["origin"] = nil,
		["along"] = Vector3.new(1, 0, 0),
		["inward"] = Vector3.new(0, 0, 1)
	}
	local v159 = -v154
	local v160 = -v155
	v158.origin = Vector3.new(v159, 0, v160)
	local v161 = {
		["name"] = "East",
		["origin"] = nil,
		["along"] = Vector3.new(0, 0, 1),
		["inward"] = Vector3.new(-1, -0, -0)
	}
	local v162 = -v154
	v161.origin = Vector3.new(v155, 0, v162)
	local v163 = {
		["name"] = "South",
		["origin"] = nil,
		["along"] = Vector3.new(-1, -0, -0),
		["inward"] = Vector3.new(-0, -0, -1),
		["origin"] = Vector3.new(v154, 0, v155)
	}
	local v164 = {
		["name"] = "West",
		["origin"] = nil,
		["along"] = Vector3.new(-0, -0, -1),
		["inward"] = Vector3.new(1, 0, 0)
	}
	local v165 = -v155
	v164.origin = Vector3.new(v165, 0, v154)
	__set_list(v157, 1, {v158, v161, v163, v164})
	local v166 = 2 * v154 / v153.panel - 1e-6
	local v167 = math.ceil(v166)
	local v168 = 2 * v154 / v167
	for _, v169 in v157 do
		local v170 = v_u_5.model(v169.name, v156, "Persistent")
		for v171 = 0, v167 - 1 do
			v_u_93(v170, p152, v169, v171 * v168, (v171 + 1) * v168)
		end
		v_u_114(v170, p152, v169)
	end
	local v172 = v_u_5.model("Towers", v156, "Persistent")
	for _, v173 in {
		{ -1, -1 },
		{ 1, -1 },
		{ 1, 1 },
		{ -1, 1 }
	} do
		v_u_135(v172, p152, v173[1] * (v155 + v153.towers.size / 2 - 4), v173[2] * (v155 + v153.towers.size / 2 - 4))
	end
	v_u_150(v156:FindFirstChild("North"), p152)
	return v156
end
return v6