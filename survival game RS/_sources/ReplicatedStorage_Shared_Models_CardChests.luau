local v_u_1 = require("../Config/Cards")
local v_u_2 = require("../Logic/ChestMotion")
local v_u_3 = require("../Logic/ChestShow")
require(script.Parent.ItemRig)
local v_u_4 = require(script.Parent.Parent.Meshes.MeshFactory)
local v_u_5 = {}
local v_u_6 = v_u_1.ui.chest.model
local v_u_7 = v_u_6.names
local v_u_8 = {
	["worn"] = true,
	["iron"] = true,
	["gilded"] = true,
	["construct"] = true,
	["crate"] = true
}
local v_u_9 = v_u_6.view
function v_u_5.name(p10) -- name: name
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	return v_u_7[not v_u_8[p10] and "worn" or p10]
end
local function v_u_77(p11) -- name: blocks
	-- upvalues: (copy) v_u_1, (copy) v_u_3
	local v12 = v_u_1.ui.chest
	local v13
	if p11 == "crate" then
		v13 = v12.crate
	else
		v13 = v12.tiers[p11]
	end
	local v14 = v_u_3.dims(p11)
	local v15 = v14.width
	local v16 = v14.height
	local v17 = v14.depth
	local v18 = v14.lid
	local v19
	if p11 == "construct" then
		v19 = Enum.Material.SmoothPlastic
	else
		v19 = Enum.Material.WoodPlanks
	end
	local v20 = {}
	local v21 = CFrame.new(0, v16 / 2, 0)
	local v22 = Vector3.new(v15, v16, v17)
	local v23 = v13.body
	local v24 = Instance.new("Part")
	v24.Name = "Body"
	v24.Size = v22
	v24.CFrame = v21
	v24.Color = Color3.fromHex(v23)
	v24.Material = v19
	v24.Transparency = 0
	v24.Anchored = true
	v24.CanCollide = false
	v24.CanQuery = false
	v24.CanTouch = false
	v24.CastShadow = false
	v24.TopSurface = Enum.SurfaceType.Smooth
	v24.BottomSurface = Enum.SurfaceType.Smooth
	v24.Parent = nil
	local v25 = {
		["part"] = nil,
		["rest"] = nil,
		["joint"] = nil,
		["part"] = v24,
		["rest"] = v24.CFrame
	}
	table.insert(v20, v25)
	local v26 = CFrame.new(0, 0.08 * v16, 0)
	local v27 = v15 + 0.06
	local v28 = 0.16 * v16
	local v29 = v17 + 0.06
	local v30 = Vector3.new(v27, v28, v29)
	local v31 = v13.band
	local v32 = Enum.Material.Metal
	local v33 = Instance.new("Part")
	v33.Name = "Body"
	v33.Size = v30
	v33.CFrame = v26
	v33.Color = Color3.fromHex(v31)
	v33.Material = v32
	v33.Transparency = 0
	v33.Anchored = true
	v33.CanCollide = false
	v33.CanQuery = false
	v33.CanTouch = false
	v33.CastShadow = false
	v33.TopSurface = Enum.SurfaceType.Smooth
	v33.BottomSurface = Enum.SurfaceType.Smooth
	v33.Parent = nil
	local v34 = {
		["part"] = nil,
		["rest"] = nil,
		["joint"] = nil,
		["part"] = v33,
		["rest"] = v33.CFrame
	}
	table.insert(v20, v34)
	for _, v35 in { -1, 1 } do
		local v36 = CFrame.new(v35 * v15 * 0.3, v16 / 2, 0)
		local v37 = 0.07 * v15
		local v38 = v16 + 0.04
		local v39 = v17 + 0.06
		local v40 = Vector3.new(v37, v38, v39)
		local v41 = v13.band
		local v42 = Enum.Material.Metal
		local v43 = Instance.new("Part")
		v43.Name = "Body"
		v43.Size = v40
		v43.CFrame = v36
		v43.Color = Color3.fromHex(v41)
		v43.Material = v42
		v43.Transparency = 0
		v43.Anchored = true
		v43.CanCollide = false
		v43.CanQuery = false
		v43.CanTouch = false
		v43.CastShadow = false
		v43.TopSurface = Enum.SurfaceType.Smooth
		v43.BottomSurface = Enum.SurfaceType.Smooth
		v43.Parent = nil
		local v44 = {
			["part"] = nil,
			["rest"] = nil,
			["joint"] = nil,
			["part"] = v43,
			["rest"] = v43.CFrame
		}
		table.insert(v20, v44)
	end
	local v45 = 0.2 * v15
	local v46 = CFrame.new(0, v16 - v45 / 2 - 0.06 * v16, -v17 / 2 - 0.05)
	local v47 = Vector3.new(v45, v45, 0.12)
	local v48 = v13.lock
	local v49 = Enum.Material.Metal
	local v50 = Instance.new("Part")
	v50.Name = "Body"
	v50.Size = v47
	v50.CFrame = v46
	v50.Color = Color3.fromHex(v48)
	v50.Material = v49
	v50.Transparency = 0
	v50.Anchored = true
	v50.CanCollide = false
	v50.CanQuery = false
	v50.CanTouch = false
	v50.CastShadow = false
	v50.TopSurface = Enum.SurfaceType.Smooth
	v50.BottomSurface = Enum.SurfaceType.Smooth
	v50.Parent = nil
	local v51 = {
		["part"] = nil,
		["rest"] = nil,
		["joint"] = nil,
		["part"] = v50,
		["rest"] = v50.CFrame
	}
	table.insert(v20, v51)
	if v13.gem then
		local v52 = CFrame.new(0, v16 - v45 / 2 - 0.06 * v16, -v17 / 2 - 0.12) * CFrame.Angles(0, 0, 0.7853981633974483)
		local v53 = v45 * 0.45
		local v54 = v45 * 0.45
		local v55 = Vector3.new(v53, v54, 0.06)
		local v56 = v13.gem
		local v57 = Enum.Material.SmoothPlastic
		local v58 = Instance.new("Part")
		v58.Name = "Gem"
		v58.Size = v55
		v58.CFrame = v52
		v58.Color = Color3.fromHex(v56)
		v58.Material = v57
		v58.Transparency = 0
		v58.Anchored = true
		v58.CanCollide = false
		v58.CanQuery = false
		v58.CanTouch = false
		v58.CastShadow = false
		v58.TopSurface = Enum.SurfaceType.Smooth
		v58.BottomSurface = Enum.SurfaceType.Smooth
		v58.Parent = nil
		local v59 = {
			["part"] = nil,
			["rest"] = nil,
			["joint"] = nil,
			["part"] = v58,
			["rest"] = v58.CFrame
		}
		table.insert(v20, v59)
	end
	local v60 = CFrame.new(0, v16, v17 / 2)
	local v61 = v60 * CFrame.new(0, v18 / 2, -v17 / 2)
	local v62 = Vector3.new(v15, v18, v17)
	local v63 = v13.body
	local v64 = Instance.new("Part")
	v64.Name = "Lid"
	v64.Size = v62
	v64.CFrame = v61
	v64.Color = Color3.fromHex(v63)
	v64.Material = v19
	v64.Transparency = 0
	v64.Anchored = true
	v64.CanCollide = false
	v64.CanQuery = false
	v64.CanTouch = false
	v64.CastShadow = false
	v64.TopSurface = Enum.SurfaceType.Smooth
	v64.BottomSurface = Enum.SurfaceType.Smooth
	v64.Parent = nil
	local v65 = {
		["part"] = nil,
		["rest"] = nil,
		["joint"] = "Hinge",
		["part"] = v64,
		["rest"] = v64.CFrame
	}
	table.insert(v20, v65)
	local v66 = v60 * CFrame.new(0, v18 / 2, -v17 - 0.04)
	local v67 = v15 + 0.08
	local v68 = v18 + 0.06
	local v69 = Vector3.new(v67, v68, 0.14)
	local v70 = v13.trim
	local v71 = Enum.Material.Metal
	local v72 = Instance.new("Part")
	v72.Name = "Lid"
	v72.Size = v69
	v72.CFrame = v66
	v72.Color = Color3.fromHex(v70)
	v72.Material = v71
	v72.Transparency = 0
	v72.Anchored = true
	v72.CanCollide = false
	v72.CanQuery = false
	v72.CanTouch = false
	v72.CastShadow = false
	v72.TopSurface = Enum.SurfaceType.Smooth
	v72.BottomSurface = Enum.SurfaceType.Smooth
	v72.Parent = nil
	local v73 = {
		["part"] = nil,
		["rest"] = nil,
		["joint"] = "Hinge",
		["part"] = v72,
		["rest"] = v72.CFrame
	}
	table.insert(v20, v73)
	local v74 = {
		["pieces"] = nil,
		["mesh"] = false,
		["meta"] = nil,
		["pieces"] = v20
	}
	local v75 = {
		["width"] = nil,
		["depth"] = nil,
		["height"] = nil,
		["box"] = nil,
		["floor"] = nil,
		["inner"] = nil,
		["body"] = nil,
		["out"] = 0.03,
		["hinge"] = nil,
		["prompt"] = nil,
		["width"] = v15 + 0.08,
		["depth"] = v17 + 0.14,
		["height"] = v16 + v18,
		["box"] = v16,
		["floor"] = v16 * 0.55,
		["inner"] = Vector2.new(v15 * 0.86, v17 * 0.84),
		["body"] = Vector2.new(v15, v17),
		["hinge"] = v60
	}
	local v76 = v16 + v18 + 0.6
	v75.prompt = Vector3.new(0, v76, 0)
	v74.meta = v75
	return v74
end
local function v_u_92(p78) -- name: metaOf
	-- upvalues: (copy) v_u_4
	local v79 = v_u_4.data(p78)
	local v80 = v79.meta or {}
	local v81 = CFrame.identity
	for _, v82 in v79.joints do
		if v82.name ~= "Hinge" then
			continue
		end
		local v83 = v82.pivot
		if #v83 == 3 then
			v81 = CFrame.new(v83[1], v83[2], v83[3])
		else
			v81 = CFrame.new(v83[1], v83[2], v83[3], v83[4], v83[5], v83[6], v83[7], v83[8], v83[9], v83[10], v83[11], v83[12])
		end
	end
	local v84 = (v80.height or 2) + 0.6
	local v85 = Vector3.new(0, v84, 0)
	for _, v86 in v79.sockets do
		if v86.name ~= "Prompt" then
			continue
		end
		local v87 = v86.frame[1]
		local v88 = v86.frame[2]
		local v89 = v86.frame[3]
		v85 = Vector3.new(v87, v88, v89)
	end
	local v90 = v80.inner or { 2.9, 1.85 }
	local v91 = v80.body or { 3.3, 2.25 }
	return {
		["width"] = v80.width or 3.6,
		["depth"] = v80.depth or 2.5,
		["height"] = v80.height or 1.9,
		["box"] = v80.box or v81.Position.Y,
		["floor"] = v80.floor or 0.65,
		["inner"] = Vector2.new(v90[1], v90[2]),
		["body"] = Vector2.new(v91[1], v91[2]),
		["out"] = v80.out or 0.075,
		["hinge"] = v81,
		["prompt"] = v85
	}
end
local function v_u_103(p93, p94, p95) -- name: fromRig
	-- upvalues: (copy) v_u_92
	local v96 = p93.joints.Hinge
	local v97 = {}
	if v96 then
		for _, v98 in v96.parts do
			v97[v98] = true
		end
	end
	local v99 = {}
	for v100, v101 in p93._parts do
		local v102 = {
			["part"] = v101,
			["rest"] = p93._cframes[v100],
			["joint"] = v97[v101] and "Hinge" or nil
		}
		table.insert(v99, v102)
	end
	return {
		["pieces"] = v99,
		["meta"] = v_u_92(p94),
		["mesh"] = p95,
		["rig"] = p93
	}
end
local function v_u_112(p104, p105) -- name: source
	-- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_103, (copy) v_u_77
	local v106 = v_u_7[p104]
	if v106 and v_u_4.has(v106) then
		local v107 = v_u_4.rig
		local v108 = p105 and p105.primitives and {
			["primitives"] = true
		} or nil
		local v109, v110, v111 = pcall(v107, v106, v108)
		if v109 then
			return v_u_103(v110, v106, v111 == true)
		end
		warn((("[CardChests] %* did not build: %*; drawn as blocks"):format(v106, v110)))
	end
	return v_u_77(p104)
end
local function v_u_194(p113, p114, p115, p116) -- name: assemble
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_6, (copy) v_u_5
	local v117 = p114.meta
	local v118 = v_u_3.dims(p113).width * (p115 or 1) / v117.width
	local v119 = Instance.new("Model")
	v119.Name = "CardChest"
	v119:SetAttribute("Look", p113)
	v119:SetAttribute("Kind", v_u_2.kind(p113))
	v119:SetAttribute("Width", v117.width * v118)
	v119:SetAttribute("Scale", v118)
	v119:SetAttribute("Mesh", p114.mesh)
	v119:SetAttribute("width", v117.width * v118)
	v119:SetAttribute("depth", v117.depth * v118)
	v119:SetAttribute("height", v117.height * v118)
	v119:SetAttribute("box", v117.box * v118)
	v119:SetAttribute("floor", v117.floor * v118)
	v119:SetAttribute("inner", v117.inner * v118)
	v119:SetAttribute("body", v117.body * v118)
	v119:SetAttribute("out", v117.out * v118)
	local v120 = v117.box * v118
	local v121 = v117.body * v118
	local v122 = CFrame.new(0, v120 / 2, 0)
	local v123 = v121.X
	local v124 = v121.Y
	local v125 = Vector3.new(v123, v120, v124)
	local v126 = Enum.Material.SmoothPlastic
	local v127 = Instance.new("Part")
	v127.Name = "Base"
	v127.Size = v125
	v127.CFrame = v122
	v127.Color = Color3.fromHex("#FFFFFF")
	v127.Material = v126
	v127.Transparency = 1
	v127.Anchored = true
	v127.CanCollide = false
	v127.CanQuery = false
	v127.CanTouch = false
	v127.CastShadow = false
	v127.TopSurface = Enum.SurfaceType.Smooth
	v127.BottomSurface = Enum.SurfaceType.Smooth
	v127.Parent = v119
	local v128 = v127.CFrame
	local v129 = v127.Size
	v127:SetAttribute("Rest", v128)
	v127:SetAttribute("Size0", v129)
	v119.PrimaryPart = v127
	local v130 = Instance.new("Attachment")
	v130.Name = "PromptAt"
	v130.Position = v117.prompt * v118 - v127.CFrame.Position
	v130.Parent = v127
	local v131 = Instance.new("Model")
	v131.Name = "Lid"
	local v132 = v117.hinge
	local v133 = v132.Rotation + v132.Position * v118
	v119:SetAttribute("Hinge", v133)
	local v134 = Enum.Material.SmoothPlastic
	local v135 = Instance.new("Part")
	v135.Name = "Hinge"
	v135.Size = Vector3.new(0.1, 0.1, 0.1)
	v135.CFrame = v133
	v135.Color = Color3.fromHex("#FFFFFF")
	v135.Material = v134
	v135.Transparency = 1
	v135.Anchored = true
	v135.CanCollide = false
	v135.CanQuery = false
	v135.CanTouch = false
	v135.CastShadow = false
	v135.TopSurface = Enum.SurfaceType.Smooth
	v135.BottomSurface = Enum.SurfaceType.Smooth
	v135.Parent = v131
	local v136 = v135.Size
	v135:SetAttribute("Rest", v133)
	v135:SetAttribute("Size0", v136)
	v135:SetAttribute("Joint", "Hinge")
	v131.PrimaryPart = v135
	for _, v137 in p114.pieces do
		local v138 = v137.part
		v138.Anchored = true
		v138.CanCollide = false
		v138.CanQuery = false
		v138.CanTouch = false
		v138.CastShadow = false
		v138.TopSurface = Enum.SurfaceType.Smooth
		v138.BottomSurface = Enum.SurfaceType.Smooth
		local v139 = v137.rest
		local v140 = v139.Rotation + v139.Position * v118
		local v141 = v138.Size * v118
		v138.Size = v141
		v138.CFrame = v140
		local v142 = v137.joint
		v138:SetAttribute("Rest", v140)
		v138:SetAttribute("Size0", v141)
		if v142 then
			v138:SetAttribute("Joint", v142)
		end
		local v143
		if v137.joint == "Hinge" then
			v143 = v131
		else
			v143 = v119
		end
		v138.Parent = v143
	end
	local v144 = p114.rig
	if v144 then
		local v145 = v144.onDestroy
		v144.onDestroy = nil
		v144.model:Destroy()
		if v145 then
			v119.Destroying:Connect(v145)
		end
	end
	v131.Parent = v119
	local v146 = v_u_2.lights(p113)
	local v147 = v117.inner * v118
	local v148 = v117.floor * v118
	local v149 = v117.out * v118
	local v150 = CFrame.new(0, v120, 0)
	local v151 = v121.X + 2 * v149 + 0.05 * v118
	local v152 = 0.07 * v118
	local v153 = v121.Y + 2 * v149 + 0.05 * v118
	local v154 = Vector3.new(v151, v152, v153)
	local v155 = v146.seam
	local v156 = Enum.Material.Neon
	local v157 = Instance.new("Part")
	v157.Name = "Seam"
	v157.Size = v154
	v157.CFrame = v150
	v157.Color = Color3.fromHex(v155)
	v157.Material = v156
	v157.Transparency = 1
	v157.Anchored = true
	v157.CanCollide = false
	v157.CanQuery = false
	v157.CanTouch = false
	v157.CastShadow = false
	v157.TopSurface = Enum.SurfaceType.Smooth
	v157.BottomSurface = Enum.SurfaceType.Smooth
	v157.Parent = v119
	v157:SetAttribute("Rest", v150)
	v157:SetAttribute("Size0", v154)
	local v158 = CFrame.new(0, v148 + 0.02 * v118, 0)
	local v159 = v147.X * 0.94
	local v160 = 0.02 * v118
	local v161 = v147.Y * 0.92
	local v162 = Vector3.new(v159, v160, v161)
	local v163 = v146.color
	local v164 = Enum.Material.Neon
	local v165 = Instance.new("Part")
	v165.Name = "Mouth"
	v165.Size = v162
	v165.CFrame = v158
	v165.Color = Color3.fromHex(v163)
	v165.Material = v164
	v165.Transparency = 1
	v165.Anchored = true
	v165.CanCollide = false
	v165.CanQuery = false
	v165.CanTouch = false
	v165.CastShadow = false
	v165.TopSurface = Enum.SurfaceType.Smooth
	v165.BottomSurface = Enum.SurfaceType.Smooth
	v165.Parent = v119
	v165:SetAttribute("Rest", v158)
	v165:SetAttribute("Size0", v162)
	if p116 and p116.light then
		local v166 = v146.core or Color3.fromHex(v146.color):Lerp(Color3.new(1, 1, 1), 0.45):ToHex()
		local v167 = CFrame.new(0, v148 + 0.035 * v118, 0)
		local v168 = v147.X * 0.5
		local v169 = 0.02 * v118
		local v170 = v147.Y * 0.46
		local v171 = Vector3.new(v168, v169, v170)
		local v172 = Enum.Material.Neon
		local v173 = Instance.new("Part")
		v173.Name = "Core"
		v173.Size = v171
		v173.CFrame = v167
		v173.Color = Color3.fromHex(v166)
		v173.Material = v172
		v173.Transparency = 1
		v173.Anchored = true
		v173.CanCollide = false
		v173.CanQuery = false
		v173.CanTouch = false
		v173.CastShadow = false
		v173.TopSurface = Enum.SurfaceType.Smooth
		v173.BottomSurface = Enum.SurfaceType.Smooth
		v173.Parent = v119
		v173:SetAttribute("Rest", v167)
		v173:SetAttribute("Size0", v171)
		local v174 = v147.X / 2.9
		for v175, v176 in v_u_6.rays do
			for v177 = 1, 3 do
				local v178 = ("Ray%*_%*"):format(v175, v177)
				local v179 = CFrame.identity
				local v180 = Vector3.new(0.1, 0.1, 0.02) * v118
				local v181
				if v177 == 1 then
					v181 = v166
				else
					v181 = v146.color
				end
				local v182 = Enum.Material.Neon
				local v183 = Instance.new("Part")
				v183.Name = v178
				v183.Size = v180
				v183.CFrame = v179
				v183.Color = Color3.fromHex(v181)
				v183.Material = v182
				v183.Transparency = 1
				v183.Anchored = true
				v183.CanCollide = false
				v183.CanQuery = false
				v183.CanTouch = false
				v183.CastShadow = false
				v183.TopSurface = Enum.SurfaceType.Smooth
				v183.BottomSurface = Enum.SurfaceType.Smooth
				v183.Parent = v119
				v183:SetAttribute("Rest", v179)
				v183:SetAttribute("Size0", v180)
				v183:SetAttribute("Ray", v175)
				v183:SetAttribute("Seg", v177)
				local v184 = v176.x * v147.X / 2
				local v185 = v148 + 0.03 * v118
				local v186 = v176.z * v147.Y / 2
				v183:SetAttribute("Base", (Vector3.new(v184, v185, v186)))
				v183:SetAttribute("Reach", (v120 - v148 + 2.3 * v174) * v176.l)
				v183:SetAttribute("S", v174)
			end
		end
		for v187 = 1, v_u_6.sparks do
			local v188 = ("Spark%*"):format(v187)
			local v189 = CFrame.new(0, v148, 0)
			local v190 = Vector3.new(0.5, 0.5, 0.1) * v174
			local v191
			if v187 % 2 == 0 then
				v191 = v166
			else
				v191 = v146.color
			end
			local v192 = Enum.Material.Neon
			local v193 = Instance.new("Part")
			v193.Name = v188
			v193.Size = v190
			v193.CFrame = v189
			v193.Color = Color3.fromHex(v191)
			v193.Material = v192
			v193.Transparency = 1
			v193.Anchored = true
			v193.CanCollide = false
			v193.CanQuery = false
			v193.CanTouch = false
			v193.CastShadow = false
			v193.TopSurface = Enum.SurfaceType.Smooth
			v193.BottomSurface = Enum.SurfaceType.Smooth
			v193.Parent = v119
			v193:SetAttribute("Rest", v189)
			v193:SetAttribute("Size0", v190)
			v193:SetAttribute("Slot", v187)
			v193:SetAttribute("Base", v148 + 0.1 * v118)
		end
	end
	v_u_5.pose(v119, v_u_2.rest())
	return v119
end
function v_u_5.build(p195, p196, p197) -- name: build
	-- upvalues: (copy) v_u_8, (copy) v_u_194, (copy) v_u_112
	local v198 = not v_u_8[p195] and "worn" or p195
	return v_u_194(v198, v_u_112(v198, p197), p196, p197)
end
function v_u_5.detailed(p199, p200, p201) -- name: detailed
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_4, (copy) v_u_5, (copy) v_u_194, (copy) v_u_103
	local v202 = not v_u_8[p199] and "worn" or p199
	local v203 = v_u_7[v202]
	if not (v203 and v_u_4.has(v203)) then
		return v_u_5.build(v202, p200, p201), false
	end
	local v204, v205 = v_u_4.detailed(v203)
	return v_u_194(v202, v_u_103(v204, v203, v205), p200, p201), v205
end
function v_u_5.ready(p206) -- name: ready
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_4
	local v207 = v_u_7[not v_u_8[p206] and "worn" or p206]
	local v208
	if v207 then
		v208 = v_u_4.has(v207)
	else
		v208 = v207
	end
	return not v208 or v_u_4.ready(v207)
end
function v_u_5.meshed(p209) -- name: meshed
	-- upvalues: (copy) v_u_7, (copy) v_u_8, (copy) v_u_4
	local v210 = v_u_7[not v_u_8[p209] and "worn" or p209]
	local v211 = v210 ~= nil and v_u_4.has(v210)
	if v211 then
		v211 = v_u_4.loadState(v210) == "ready"
	end
	return v211
end
function v_u_5.preload() -- name: preload
	-- upvalues: (copy) v_u_7, (copy) v_u_4
	for _, v212 in {
		"worn",
		"iron",
		"gilded",
		"construct",
		"crate"
	} do
		local v213 = v_u_7[v212]
		if not (v213 and v_u_4.has(v213)) then
			continue
		end
		v_u_4.preload(v213)
	end
end
local v_u_214 = setmetatable({}, {
	["__mode"] = "k"
})
local function v_u_220(p215) -- name: partsOf
	-- upvalues: (copy) v_u_214
	local v216 = v_u_214[p215]
	if v216 then
		return v216
	end
	local v217 = {}
	for _, v218 in p215:GetDescendants() do
		if not v218:IsA("BasePart") or v218:GetAttribute("Rest") == nil then
			continue
		end
		table.insert(v217, v218)
	end
	local v219 = {
		["parts"] = v217,
		["look"] = p215:GetAttribute("Look") or "worn",
		["k"] = p215:GetAttribute("Scale") or 1
	}
	v_u_214[p215] = v219
	return v219
end
function v_u_5.pose(p221, p222) -- name: pose
	-- upvalues: (copy) v_u_220, (copy) v_u_2, (copy) v_u_9, (copy) v_u_6
	local v223 = v_u_220(p221)
	local v224 = v223.k
	local v225 = v223.look
	local v226 = p221:GetAttribute("Home") or CFrame.identity
	local v227 = p221:GetAttribute("Hinge") or CFrame.identity
	local v228 = p221:GetAttribute("box") or 1.2
	local v229 = (p221:GetAttribute("body") or Vector2.new(3, 2.2)).Y
	local v230 = v_u_2.lights(v225)
	local v231 = v226 * CFrame.new(0, p222.hop * v224, 0)
	local v232 = CFrame.Angles
	local v233 = p222.pitch
	local v234 = math.rad(v233)
	local v235 = p222.yaw
	local v236 = math.rad(v235)
	local v237 = p222.roll
	local v238 = v231 * v232(v234, v236, (math.rad(v237)))
	local v239 = p222.sx
	local v240 = p222.sy
	local v241 = p222.sz
	local v242 = Vector3.new(v239, v240, v241)
	local v243 = v227 * CFrame.new(0, p222.lift * v224, 0)
	local v244 = CFrame.Angles
	local v245 = p222.lid
	local v246 = v243 * v244(math.rad(v245), 0, 0)
	local v247
	if p222.fly >= 0 then
		local v248, v249, v250, v251, v252, v253 = v_u_2.flight(p222.fly)
		v247 = v246 * CFrame.new(v248 * v224, v249 * v224, v250 * v224) * CFrame.Angles(v251, v252, v253) * v227:Inverse()
	else
		v247 = v246 * v227:Inverse()
	end
	local v254 = v_u_2.gap(p222, v229 / v224) * v224
	local v255 = v_u_2.shine(v225, p222)
	local v256 = v_u_9.side
	local v257 = -math.atan(v256)
	for _, v258 in v223.parts do
		local v259 = v258:GetAttribute("Rest")
		local v260 = v258:GetAttribute("Size0")
		local v261 = v258:GetAttribute("Joint")
		if v261 == "Hinge" then
			v259 = v247 * v259
		end
		local v262 = v259.Rotation
		local v263 = v260.X * (v262.RightVector * v242).Magnitude
		local v264 = v260.Y * (v262.UpVector * v242).Magnitude
		local v265 = v260.Z * (v262.LookVector * v242).Magnitude
		local v266 = Vector3.new(v263, v264, v265)
		local v267 = v259.Position * v242
		local v268 = v258.Name
		if string.sub(v268, 1, 3) == "Ray" and v258:GetAttribute("Ray") then
			local v269 = v_u_6.rays[v258:GetAttribute("Ray")]
			local v270 = v_u_2.segment(v258:GetAttribute("Seg"), p222.rays, (v258:GetAttribute("Reach")))
			local v271 = v258:GetAttribute("S")
			local v272 = v258:GetAttribute("Base")
			local v273 = CFrame.Angles(0, v257, 0)
			local v274 = CFrame.Angles
			local v275 = -v269.a
			local v276 = v273 * v274(0, 0, (math.rad(v275)))
			local v277 = CFrame.new(v272 * v242) * v276 * CFrame.new(0, v270.up, 0)
			local v278 = v270.width * v271
			local v279 = v270.length
			local v280 = v224 * 0.02
			v266 = Vector3.new(v278, v279, v280)
			v267 = v277.Position
			v262 = v277.Rotation
			local v281 = v255 <= 0.01 and 1 or 1 - (1 - v270.alpha) * v255
			local v282 = v258.Transparency - v281
			if math.abs(v282) > 0.005 then
				v258.Transparency = v281
			end
		elseif string.sub(v268, 1, 5) == "Spark" and v258:GetAttribute("Slot") then
			local v283 = v_u_2.spark(v258:GetAttribute("Slot"), p222.spark)
			if v283 == nil then
				local v284 = v258.Transparency - 1
				if math.abs(v284) > 0.005 then
					v258.Transparency = 1
				end
			else
				local v285 = v258:GetAttribute("Base")
				local v286 = Vector3.new(0, v285, 0)
				local v287 = v283.x
				local v288 = v283.y
				local v289 = v283.z
				v267 = (v286 + Vector3.new(v287, v288, v289) * v224) * v242
				v266 = v260 * v283.size
				local v290 = CFrame.Angles(0, v257, 0)
				local v291 = CFrame.Angles
				local v292 = v283.spin
				v262 = v290 * v291(0, 0, (math.rad(v292)))
				local v293 = v283.alpha
				local v294 = v258.Transparency - v293
				if math.abs(v294) > 0.005 then
					v258.Transparency = v293
				end
			end
		elseif v268 == "Seam" then
			local v295 = v224 * 0.07 + v254
			local v296 = v260.X * v242.X
			local v297 = v295 * v242.Y
			local v298 = v260.Z * v242.Z
			v266 = Vector3.new(v296, v297, v298)
			local v299 = (v228 + v254 / 2) * v242.Y
			v267 = Vector3.new(0, v299, 0)
			local v300
			if p222.leak <= 0.01 then
				v300 = 1
			else
				local v301 = p222.leak
				v300 = 1 - math.clamp(v301, 0, 1) * 0.95
			end
			local v302 = v258.Transparency - v300
			if math.abs(v302) > 0.005 then
				v258.Transparency = v300
			end
		elseif v268 == "Mouth" or v268 == "Core" then
			local v303
			if p222.light <= 0.01 then
				v303 = 1
			else
				local v304 = p222.light
				v303 = 1 - math.clamp(v304, 0, 1) * v230.peak
			end
			local v305 = v258.Transparency - v303
			if math.abs(v305) > 0.005 then
				v258.Transparency = v303
			end
		elseif v268 == "Gem" then
			local v306
			if p222.gem > 0.5 then
				v306 = Enum.Material.Neon
			else
				v306 = Enum.Material.SmoothPlastic
			end
			v258.Material = v306
		elseif v268 == "Lining" then
			local v307 = p222.lining > 0.3
			local v308
			if v307 then
				v308 = Enum.Material.Neon
			else
				v308 = Enum.Material.SmoothPlastic
			end
			v258.Material = v308
			if v258:IsA("MeshPart") then
				local v309 = Color3.fromHex
				local v310
				if v307 then
					v310 = v_u_6.lining.lit
				else
					v310 = v_u_6.lining.shut
				end
				v258.Color = v309(v310)
			end
		end
		if v261 == "Hinge" and v268 ~= "Hinge" then
			local v311 = p222.lidAlpha >= 0.99 and 1 or p222.lidAlpha
			local v312 = v258.Transparency - v311
			if math.abs(v312) > 0.005 then
				v258.Transparency = v311
			end
		end
		v258.Size = v266
		v258.CFrame = v238 * CFrame.new(v267) * v262
	end
end
local function v_u_322() -- name: reference
	-- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_92, (copy) v_u_3
	local v313 = v_u_7.crate
	if v313 and v_u_4.has(v313) then
		local v314 = v_u_92(v313)
		local v315 = v314.width
		local v316 = v314.height
		local v317 = v314.depth
		return Vector3.new(v315, v316, v317)
	else
		local v318 = v_u_3.dims("crate")
		local v319 = v318.width
		local v320 = v318.height + v318.lid
		local v321 = v318.depth
		return Vector3.new(v319, v320, v321)
	end
end
function v_u_5.view(p323, p324, p325) -- name: view
	-- upvalues: (copy) v_u_322, (copy) v_u_9
	local v326 = p325 or {}
	local v327 = p323:GetAttribute("Scale") or 1
	local v328 = p323:GetAttribute("width") or 3.4
	local v329 = p323:GetAttribute("depth") or 2.6
	local v330 = p323:GetAttribute("height") or 2.2
	local v331 = p323:GetAttribute("box") or 1.4
	local v332 = -v328 / 2
	local v333 = -v329 / 2
	local v334 = Vector3.new(v332, 0, v333)
	local v335 = v328 / 2
	local v336 = v329 / 2
	local v337 = Vector3.new(v335, v330, v336)
	if not v326.own then
		local v338 = v_u_322() * v327
		local v339 = (v334 + v337) / 2
		v334 = v339 - v338 / 2
		v337 = v339 + v338 / 2
	end
	if v326.open and p323:GetAttribute("Kind") == "chest" then
		local v340 = v328 / 2
		local v341 = v331 + v329
		local v342 = v329 / 2 + (v330 - v331) * 0.95
		v337 = Vector3.new(v340, v341, v342)
	end
	local v343 = v_u_9.side
	local v344 = Vector2.new(v343, -1).Magnitude
	local v345 = v_u_9.elev + (v326.elev or 0)
	local v346 = math.rad(v345)
	local v347 = math.tan(v346) * v344
	local v348 = Vector3.new(v343, v347, -1).Unit
	local v349 = math.rad(p324) / 2
	local v350 = 1 / math.tan(v349)
	local v351 = (v334 + v337) / 2
	local v352 = (v337 - v334).Magnitude / 2
	local v353 = math.rad(p324) / 2
	local v354 = v352 / math.sin(v353)
	local v355 = v326.fill or v_u_9.fill
	CFrame.lookAt(v351 + v348 * v354, v351)
	for _ = 1, 6 do
		local v356 = CFrame.lookAt(v351 + v348 * v354, v351)
		local v357 = (1 / 0)
		local v358 = (-1 / 0)
		local v359 = (1 / 0)
		local v360 = (-1 / 0)
		for _, v361 in { v334.X, v337.X } do
			for _, v362 in { v334.Y, v337.Y } do
				for _, v363 in { v334.Z, v337.Z } do
					local v364 = v356:PointToObjectSpace((Vector3.new(v361, v362, v363)))
					local v365 = -v364.Z
					local v366 = v350 * v364.X / v365
					local v367 = v350 * v364.Y / v365
					v357 = math.min(v357, v366)
					v358 = math.max(v358, v366)
					v359 = math.min(v359, v367)
					v360 = math.max(v360, v367)
				end
			end
		end
		local v368 = v358 - v357
		local v369 = v360 - v359
		local v370 = math.max(v368, v369) / 2
		local v371 = (v357 + v358) / 2
		local v372 = (v359 + v360) / 2
		v351 = v351 + (v356.RightVector * (v371 * v354 / v350) + v356.UpVector * (v372 * v354 / v350))
		v354 = v354 * (v370 / v355)
	end
	return CFrame.lookAt(v351 + v348 * v354, v351), v354
end
function v_u_5.mouth(p373, p374, p375) -- name: mouth
	local v376 = ((p373:GetAttribute("floor") or 0.6) + (p373:GetAttribute("box") or 1.2)) / 2
	local v377 = p374:PointToObjectSpace((Vector3.new(0, v376, 0)))
	local v378 = -v377.Z
	local v379 = math.max(0.001, v378)
	local v380 = math.rad(p375) / 2
	local v381 = 1 / math.tan(v380)
	return Vector2.new(0.5 + v381 * 0.5 * v377.X / v379, 0.5 - v381 * 0.5 * v377.Y / v379)
end
function v_u_5.card(p382, p383, p384) -- name: card
	local v385 = Instance.new("Model")
	v385.Name = "Card"
	local v386 = p384.X
	local v387 = p384.Y
	local v388 = math.min(v386, v387) * 0.08
	local v389 = CFrame.new()
	local v390 = p384.X + v388 * 2
	local v391 = p384.Y + v388 * 2
	local v392 = p384.Z
	local v393 = Vector3.new(v390, v391, v392)
	local v394 = Enum.Material.Neon
	local v395 = Instance.new("Part")
	v395.Name = "Back"
	v395.Size = v393
	v395.CFrame = v389
	v395.Color = Color3.fromHex(p383)
	v395.Material = v394
	v395.Transparency = 0
	v395.Anchored = true
	v395.CanCollide = false
	v395.CanQuery = false
	v395.CanTouch = false
	v395.CastShadow = false
	v395.TopSurface = Enum.SurfaceType.Smooth
	v395.BottomSurface = Enum.SurfaceType.Smooth
	v395.Parent = v385
	v385.PrimaryPart = v395
	local v396 = CFrame.new()
	local v397 = p384.X
	local v398 = p384.Y
	local v399 = p384.Z + 0.04
	local v400 = Vector3.new(v397, v398, v399)
	local v401 = Enum.Material.SmoothPlastic
	local v402 = Instance.new("Part")
	v402.Name = "Face"
	v402.Size = v400
	v402.CFrame = v396
	v402.Color = Color3.fromHex(p382)
	v402.Material = v401
	v402.Transparency = 0
	v402.Anchored = true
	v402.CanCollide = false
	v402.CanQuery = false
	v402.CanTouch = false
	v402.CastShadow = false
	v402.TopSurface = Enum.SurfaceType.Smooth
	v402.BottomSurface = Enum.SurfaceType.Smooth
	v402.Parent = v385
	return v385
end
return v_u_5