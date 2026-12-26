local v_u_1 = require("../../Config/Lobby")
local v_u_2 = require("../../Logic/LobbyGarden")
local v_u_3 = require("./Parts")
local v_u_4 = require("./Structures")
local v_u_5 = {}
local v_u_6 = v_u_1.colors
local v_u_7 = v_u_1.ground
local v_u_8 = v_u_7.perimeter
local v_u_9 = {
	["north"] = Vector3.new(0, 0, 1),
	["south"] = Vector3.new(0, 0, -1),
	["west"] = Vector3.new(1, 0, 0),
	["east"] = Vector3.new(-1, 0, 0)
}
function v_u_5.voxels() -- name: voxels
	-- upvalues: (copy) v_u_7, (copy) v_u_1, (copy) v_u_2
	local v10 = v_u_7.slab
	local v11 = v_u_7.rim
	local v12 = v_u_7.lift
	local v13 = v_u_1.fence
	local v14 = (v10.at[1] - v10.size[1] / 2) / 4
	local v15 = math.floor(v14) * 4
	local v16 = (v10.at[1] + v10.size[1] / 2) / 4
	local v17 = math.ceil(v16) * 4
	local v18 = (v10.at[3] - v10.size[3] / 2) / 4
	local v19 = math.floor(v18) * 4
	local v20 = (v10.at[3] + v10.size[3] / 2) / 4
	local v21 = math.ceil(v20) * 4
	local v22 = (v10.at[2] - v10.size[2] / 2) / 4
	local v23 = math.floor(v22) * 4
	local v24 = (v10.at[2] + v10.size[2] / 2 + v11.max + v11.noise.amp - v12) / 4
	local v25 = math.ceil(v24) * 4
	local v26 = (v17 - v15) // 4
	local v27 = (v25 - v23) // 4
	local v28 = (v21 - v19) // 4
	local v29 = Enum.Material[v_u_7.material]
	local v30 = Enum.Material[v_u_7.lawn.material]
	local v31 = Enum.Material.Air
	local v32 = table.create(v26)
	local v33 = table.create(v26)
	for v34 = 1, v26 do
		local v35 = v15 + (v34 - 0.5) * 4
		local v36 = table.create(v27)
		local v37 = table.create(v27)
		for v38 = 1, v27 do
			v36[v38] = table.create(v28)
			v37[v38] = table.create(v28)
		end
		for v39 = 1, v28 do
			local v40 = v19 + (v39 - 0.5) * 4
			local v41 = v_u_2.height(v_u_1, v35, v40) - v12
			local v42
			if math.abs(v35) < v13.x and math.abs(v40) < v13.z then
				v42 = v30
			else
				v42 = v29
			end
			for v43 = 1, v27 do
				local v44 = (v41 - (v23 + (v43 - 1) * 4)) / 4
				local v45 = math.clamp(v44, 0, 1)
				v37[v43][v39] = v45
				local v46 = v36[v43]
				local v47
				if v45 > 0 then
					v47 = v42
				else
					v47 = v31
				end
				v46[v39] = v47
			end
		end
		v32[v34] = v36
		v33[v34] = v37
	end
	local v48 = {
		["low"] = Vector3.new(v15, v23, v19)
	}
	local v49 = v17 - v15
	local v50 = v25 - v23
	local v51 = v21 - v19
	v48.size = Vector3.new(v49, v50, v51)
	v48.materials = v32
	v48.occupancy = v33
	return v48
end
function v_u_5.terrain(p_u_52) -- name: terrain
	-- upvalues: (copy) v_u_5
	if p_u_52 == nil then
		return 0
	end
	local v_u_53 = v_u_5.voxels()
	return pcall(function()
		-- upvalues: (copy) p_u_52, (copy) v_u_53
		p_u_52:WriteVoxels(Region3.new(v_u_53.low, v_u_53.low + v_u_53.size), 4, v_u_53.materials, v_u_53.occupancy)
	end) and 1 or 0
end
function v_u_5.runs() -- name: runs
	-- upvalues: (copy) v_u_8
	local v54 = v_u_8.x
	local v55 = v_u_8.z
	local v56 = v_u_8.tower.size / 2
	local v57 = {}
	for _, v58 in { -1, 1 } do
		local v59 = v58 < 0 and "north" or "south"
		local v60 = {}
		local v61 = -v54 + v56
		local v62 = v58 * v55
		v60.a = Vector3.new(v61, 0, v62)
		local v63 = -v56
		local v64 = v58 * v55
		v60.b = Vector3.new(v63, 0, v64)
		v60.side = v59
		table.insert(v57, v60)
		local v65 = {}
		local v66 = v58 * v55
		v65.a = Vector3.new(v56, 0, v66)
		local v67 = v54 - v56
		local v68 = v58 * v55
		v65.b = Vector3.new(v67, 0, v68)
		v65.side = v59
		table.insert(v57, v65)
	end
	for _, v69 in { -1, 1 } do
		local v70 = v69 < 0 and "west" or "east"
		local v71 = {}
		local v72 = v69 * v54
		local v73 = -v55 + v56
		v71.a = Vector3.new(v72, 0, v73)
		local v74 = v69 * v54
		local v75 = -v56
		v71.b = Vector3.new(v74, 0, v75)
		v71.side = v70
		table.insert(v57, v71)
		local v76 = {}
		local v77 = v69 * v54
		v76.a = Vector3.new(v77, 0, v56)
		local v78 = v69 * v54
		local v79 = v55 - v56
		v76.b = Vector3.new(v78, 0, v79)
		v76.side = v70
		table.insert(v57, v76)
	end
	return v57
end
local function v_u_96() -- name: towerSpots
	-- upvalues: (copy) v_u_8
	local v80 = v_u_8.x
	local v81 = v_u_8.z
	local v82 = {}
	local v83 = -v80
	local v84 = -v81
	local v85 = Vector3.new(v83, 0, v84)
	local v86 = -v81
	local v87 = Vector3.new(0, 0, v86)
	local v88 = -v81
	local v89 = Vector3.new(v80, 0, v88)
	local v90 = Vector3.new(v80, 0, 0)
	local v91 = Vector3.new(v80, 0, v81)
	local v92 = Vector3.new(0, 0, v81)
	local v93 = -v80
	local v94 = Vector3.new(v93, 0, v81)
	local v95 = -v80
	__set_list(v82, 1, {v85, v87, v89, v90, v91, v92, v94, (Vector3.new(v95, 0, 0))})
	return v82
end
local function v_u_119(p97) -- name: wall
	-- upvalues: (copy) v_u_8, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3, (copy) v_u_9
	local v98 = v_u_8.panel
	local v99 = v_u_4.meta("IntakePanel", "bay")
	for v100, v101 in v_u_5.runs() do
		local v102 = v_u_3.model(p97, (("Run%*"):format(v100)))
		local v103 = v101.b - v101.a
		local v104 = v103.Magnitude
		local v105 = v103.Unit
		local v106 = v104 / v98.length - 1e-9
		local v107 = math.ceil(v106)
		local v108 = math.max(1, v107)
		local v109 = v104 / v108
		local v110 = v109 < v99 - 0.01
		local v111 = v_u_9[v101.side]
		for v112 = 0, v108 - 1 do
			local v113 = (not v110 or v112 % 2 ~= 1) and Vector3.new(0, 0, 0) or -v111 * 0.06
			local v114 = v101.a + v105 * (v109 * (v112 + 0.5)) + v113
			local v115 = v_u_4.place
			local v116 = v_u_4.turned
			local v117 = v114.X
			local v118 = v114.Z
			v115(v102, "IntakePanel", v116(Vector3.new(v117, 0, v118), Vector3.new(0, 0, -1), v111), {
				["name"] = ("Panel%*"):format(v112 + 1)
			})
		end
	end
end
local function v_u_140(p120, p121, p122) -- name: tower
	-- upvalues: (copy) v_u_8, (copy) v_u_3, (copy) v_u_4, (copy) v_u_6, (copy) v_u_1
	local v123 = v_u_8.tower
	local v124 = v_u_3.model(p120, (("Tower%*"):format(p121)))
	local v125
	if p122.X == 0 then
		local v126 = p122.Z
		local v127 = -math.sign(v126)
		v125 = Vector3.new(0, 0, v127)
	else
		local v128 = p122.X
		local v129 = -math.sign(v128)
		v125 = Vector3.new(v129, 0, 0)
	end
	local v130 = v_u_4.turned
	local v131 = p122.X
	local v132 = p122.Z
	local v133 = v130(Vector3.new(v131, 0, v132), Vector3.new(0, 0, -1), v125)
	v_u_4.place(v124, "IntakeTower", v133)
	local v134 = v_u_3.neon
	local v135 = CFrame.new(v_u_4.socket("IntakeTower", v133, "Aviation").Position)
	local v136 = v123.light
	local v137 = v123.light
	local v138 = v123.light
	local v139 = v134(v124, "AviationLight", v135, Vector3.new(v136, v137, v138), v_u_6.beacon)
	v_u_3.tag(v139, v_u_1.tags.aviation)
end
local function v_u_157(p141) -- name: wards
	-- upvalues: (copy) v_u_8, (copy) v_u_3, (copy) v_u_6
	local v142 = v_u_8.ward
	for _, v143 in { -1, 1 } do
		local v144 = v_u_3.model(p141, v143 < 0 and "WardNorth" or "WardSouth")
		local v145 = -v143
		local v146 = v143 * (v_u_8.z - v_u_8.tower.size / 2)
		local v147 = v_u_3.block
		local v148 = CFrame.new(0, v142.y, v146 + v145 * 0.3)
		local v149 = v142.plate
		local v150 = v142.plate
		local v151 = v147(v144, "Plate", v148, Vector3.new(v149, v150, 0.6), v_u_6.ink, "SmoothPlastic", {
			["collide"] = false
		}).CFrame.Position
		local v152 = v145 * 0.35
		local v153 = v151 + Vector3.new(0, 0, v152)
		local v154 = v_u_3.facing
		local v155 = -v145
		local v156 = v154(v153, (Vector3.new(0, 0, v155)))
		v_u_3.ward(v144, v156, v142.size, v_u_6.white, 0.1)
	end
end
function v_u_5.perimeter(p158) -- name: perimeter
	-- upvalues: (copy) v_u_3, (copy) v_u_119, (copy) v_u_96, (copy) v_u_140, (copy) v_u_157
	local v159 = v_u_3.folder(p158, "Perimeter")
	v_u_119(v_u_3.folder(v159, "Wall"))
	local v160 = v_u_3.folder(v159, "Towers")
	for v161, v162 in v_u_96() do
		v_u_140(v160, v161, v162)
	end
	v_u_157(v159)
	return v159
end
return v_u_5