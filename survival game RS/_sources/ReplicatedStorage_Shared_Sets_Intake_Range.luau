local v_u_1 = require("../../Config/Range")
local v_u_2 = require("../../Config/Items")
local v_u_3 = require("../../Models/Items")
local v_u_4 = require("../../Logic/LobbyLayout")
local v_u_5 = require("../../Logic/RangeLayout")
local v_u_6 = require("./Parts")
local v_u_7 = {}
local v_u_8 = v_u_1.colors
local v_u_9 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Bold)
local v_u_10 = 0
local function v_u_29(p11, p12) -- name: lane
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_8, (ref) v_u_10, (copy) v_u_4
	local v13 = v_u_6.folder(p11, "Lane")
	local v14 = p12.line
	local v15 = v_u_6.surface
	local v16 = v14.at.x
	local v17 = v14.at.z
	local v18 = v15(Vector3.new(v16, 0, v17), Vector3.new(1, 0, 0), Vector3.new(0, 1, 0))
	v_u_6.band(v13, "FiringLine", v18, v14.size.x, v14.size.z, {
		["stripe"] = nil,
		["cover"] = 0.4,
		["coverColor"] = nil,
		["thickness"] = 0.04,
		["collide"] = false,
		["stripe"] = v_u_1.lane.line.stripe,
		["coverColor"] = v_u_8.steel
	})
	v_u_10 = v_u_10 + (#v_u_4.stripes(v14.size.x, v14.size.z, v_u_1.lane.line.stripe) + 3)
	local v19 = v_u_1.lane.station
	local v20 = v_u_1.lane.mark
	for v21, v22 in p12.stations do
		local v23 = v_u_6.model(v13, (("Station%*"):format(v21)))
		for _, v24 in {
			{ 0, -1 },
			{ 0, 1 },
			{ -1, 0 },
			{ 1, 0 }
		} do
			local v25 = v24[1] == 0
			local v26 = CFrame.new(v22.x + v24[1] * (v19 - v20) / 2, 0.02, v22.z + v24[2] * (v19 - v20) / 2)
			local v27
			if v25 then
				v27 = Vector3.new(v19, 0.04, v20)
			else
				v27 = Vector3.new(v20, 0.04, v19)
			end
			local v28 = v_u_8.mark
			v_u_10 = v_u_10 + 1
			v_u_6.block(v23, "Edge", v26, v27, v28, "SmoothPlastic", {
				["collide"] = false,
				["shadow"] = false
			})
		end
	end
end
local function v_u_68(p30, p31) -- name: rail
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_8, (ref) v_u_10
	local v32 = v_u_6.folder(p30, "Rail")
	local v33 = v_u_1.rail
	for _, v34 in p31.posts do
		local v35 = CFrame.new(v34.x, v33.height / 2, v34.z)
		local v36 = v33.post
		local v37 = v33.height
		local v38 = v33.post
		local v39 = Vector3.new(v36, v37, v38)
		local v40 = v_u_8.steel
		v_u_10 = v_u_10 + 1
		v_u_6.block(v32, "Post", v35, v39, v40, "Metal", nil)
		local v41 = CFrame.new(v34.x, v33.height + 0.06, v34.z)
		local v42 = v33.post + 0.06
		local v43 = v33.post + 0.06
		local v44 = Vector3.new(v42, 0.12, v43)
		local v45 = v_u_8.hazard
		v_u_10 = v_u_10 + 1
		v_u_6.block(v32, "Cap", v41, v44, v45, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
	end
	for _, v46 in p31.runs do
		local v47 = v46.a
		local v48 = v47.x
		local v49 = v47.y
		local v50 = v47.z
		local v51 = Vector3.new(v48, v49, v50)
		local v52 = v46.b
		local v53 = v52.x
		local v54 = v52.y
		local v55 = v52.z
		local v56 = Vector3.new(v53, v54, v55)
		local v57 = (v56 - v51).Magnitude
		if v57 < 0.5 then
			continue
		end
		local v58 = (v51 + v56) / 2
		local v59 = v_u_6.facing
		local v60 = v58.X
		local v61 = v33.height - v33.bar / 2
		local v62 = v58.Z
		local v63 = v59(Vector3.new(v60, v61, v62), (v56 - v51).Unit)
		local v64 = v33.bar
		local v65 = v33.bar
		local v66 = Vector3.new(v64, v65, v57)
		local v67 = v_u_8.steelLight
		v_u_10 = v_u_10 + 1
		v_u_6.block(v32, "Bar", v63, v66, v67, "Metal", nil)
	end
end
function v_u_7.display(p69, p70) -- name: display
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_2
	local v71 = p69:FindFirstChild("Display")
	local v_u_72 = v_u_3.build(p70.item)
	v_u_72.Name = "Display"
	local v73 = p70.grip
	local v74 = v73.x
	local v75 = v73.y
	local v76 = v73.z
	local v_u_77 = Vector3.new(v74, v75, v76)
	local v78 = v_u_6.facing
	local v79 = p70.facing
	local v80 = v79.x
	local v81 = v79.y
	local v82 = v79.z
	local v83 = v78(v_u_77, (Vector3.new(v80, v81, v82)))
	local v84 = v_u_2.def(p70.item)
	local v85
	if v84 then
		v85 = v84.weapon
	else
		v85 = nil
	end
	if v85 and v85.class == "bow" then
		v83 = v83 * CFrame.Angles(0, 1.5707963267948966, 0)
	end
	v_u_72:PivotTo(v83)
	pcall(function()
		-- upvalues: (copy) v_u_72, (copy) v_u_77
		local _, v86 = v_u_72:GetBoundingBox()
		local v87 = v86.X
		local v88 = v86.Y
		local v89 = v86.Z
		local v90 = math.max(v87, v88, v89)
		if v90 > 4.6 then
			v_u_72:ScaleTo(v_u_72:GetScale() * 4.6 / v90)
		end
		local v91 = v_u_72:GetBoundingBox()
		v_u_72:PivotTo(v_u_72:GetPivot() + (v_u_77 - v91.Position))
	end)
	for _, v92 in v_u_72:GetDescendants() do
		if not v92:IsA("BasePart") then
			continue
		end
		v92.Anchored = true
		v92.CanCollide = false
		v92.CanQuery = false
		v92.CanTouch = false
	end
	v_u_72.Parent = p69
	if v71 then
		v71:Destroy()
	end
	return v_u_72
end
local function v_u_124(p93, p94) -- name: racks
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_8, (ref) v_u_10, (copy) v_u_2, (copy) v_u_7
	local v95 = v_u_6.folder(p93, "Racks")
	local v96 = v_u_1.rack
	local v97 = {}
	for _, v98 in p94.racks do
		local v99 = v_u_6.model(v95, (("Rack%*"):format(v98.index)))
		v99:SetAttribute("Index", v98.index)
		v99:SetAttribute("Item", v98.item)
		v_u_6.tag(v99, v_u_1.tags.rack)
		local v100 = v98.plinth
		local v101 = v_u_8.concrete
		v_u_10 = v_u_10 + 1
		v_u_6.box(v99, "Plinth", v100, v101, "Concrete", nil)
		local v102 = v98.plate
		local v103 = v_u_8.steel
		v_u_10 = v_u_10 + 1
		v_u_6.box(v99, "Plate", v102, v103, "Metal", nil)
		local v104 = v98.facing
		local v105 = v104.x
		local v106 = v104.y
		local v107 = v104.z
		local v108 = Vector3.new(v105, v106, v107)
		local v109 = v98.plate.at.y + v98.plate.size.y / 2
		local v110 = v_u_6.facing
		local v111 = v98.plate.at.x
		local v112 = v109 - 0.25
		local v113 = v98.plate.at.z
		local v114 = v110(Vector3.new(v111, v112, v113) + v108 * (v96.plate.thick / 2 + 0.02), v108)
		local v115 = v96.plate.width * 0.9
		local v116 = Vector3.new(v115, 0.18, 0.04)
		local v117 = v_u_8.red
		v_u_10 = v_u_10 + 1
		v_u_6.block(v99, "Line", v114, v116, v117, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
		local v118 = v98.pick
		local v119 = v_u_8.white
		v_u_10 = v_u_10 + 1
		local v120 = v_u_6.box(v99, "Pick", v118, v119, "SmoothPlastic", {
			["collide"] = false,
			["shadow"] = false
		})
		v120.Transparency = 1
		v120.CanCollide = false
		v120.CanQuery = true
		v120:SetAttribute("Index", v98.index)
		v_u_6.tag(v120, v_u_1.tags.pick)
		local v121 = v_u_2.def(v98.item)
		local v122 = Instance.new("ProximityPrompt")
		v122.Name = "Prompt"
		v122.ActionText = v96.prompt.take
		local v123
		if v121 then
			v123 = v121.name
		else
			v123 = string.upper(v98.item)
		end
		v122.ObjectText = v123
		v122.MaxActivationDistance = v96.prompt.distance
		v122.HoldDuration = 0
		v122.RequiresLineOfSight = false
		v122.KeyboardKeyCode = Enum.KeyCode[v96.prompt.key]
		v_u_6.try(v122, "Exclusivity", Enum.ProximityPromptExclusivity.OnePerButton)
		v122.Parent = v120
		v_u_7.display(v99, v98)
		table.insert(v97, v99)
	end
	return v97
end
local function v_u_170(p125, p126) -- name: dummies
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_5, (ref) v_u_10, (copy) v_u_8
	local v127 = v_u_1.dummies
	local v128 = {}
	for _, v129 in p126.dummies do
		local v130 = v_u_6.model(p125, (("Dummy%*"):format(v129.index)))
		v130:SetAttribute("Index", v_u_5.markIndex(p126, "dummy", v129.index))
		v130:SetAttribute("Kind", "dummy")
		v130:SetAttribute("Max", v127.health)
		v130:SetAttribute("Health", v127.health)
		v130:SetAttribute("Recent", 0)
		v130:SetAttribute("Down", false)
		v_u_10 = v_u_10 + 1
		local v131 = v_u_6.disc
		local v132 = CFrame.new
		local v133 = v129.base.at
		local v134 = v133.x
		local v135 = v133.y
		local v136 = v133.z
		v131(v130, "Base", v132((Vector3.new(v134, v135, v136))), v129.base.size.y, v129.base.size.x, v_u_8.steel, "Metal")
		local v137 = v129.pole
		local v138 = v_u_8.dummyJoint
		v_u_10 = v_u_10 + 1
		v_u_6.box(v130, "Pole", v137, v138, "Metal", nil)
		local v139 = v129.facing
		local v140 = v139.x
		local v141 = v139.y
		local v142 = v139.z
		local v143 = Vector3.new(v140, v141, v142)
		for _, v144 in v129.parts do
			local v145
			if v144.name == "Torso" or v144.name == "Head" then
				v145 = v_u_8.dummy
			else
				v145 = v_u_8.dummyLimb
			end
			local v146 = v144.name
			local v147 = v144.box
			v_u_10 = v_u_10 + 1
			v_u_6.box(v130, v146, v147, v145, "SmoothPlastic", nil)
			if v144.name ~= "Torso" then
				continue
			end
			local v148 = v144.box.size.x * v143.X
			local v149 = math.abs(v148)
			local v150 = v144.box.size.z * v143.Z
			local v151 = v149 + math.abs(v150)
			local v152 = v144.box.size.x * v143.Z
			local v153 = math.abs(v152)
			local v154 = v144.box.size.z * v143.X
			local v155 = v153 + math.abs(v154)
			local v156 = v_u_6.facing
			local v157 = v144.box.at
			local v158 = v157.x
			local v159 = v157.y
			local v160 = v157.z
			local v161 = v156(Vector3.new(v158, v159, v160) + Vector3.new(0, 0.35, 0) + v143 * (v151 / 2 + 0.02), v143)
			local v162 = v155 * 0.98
			local v163 = Vector3.new(v162, 0.3, 0.04)
			local v164 = v_u_8.red
			v_u_10 = v_u_10 + 1
			v_u_6.block(v130, "Band", v161, v163, v164, "SmoothPlastic", {
				["collide"] = false,
				["shadow"] = false
			})
		end
		local v165 = v_u_6.facing
		local v166 = v129.at
		local v167 = v166.x
		local v168 = v166.y
		local v169 = v166.z
		v130.WorldPivot = v165(Vector3.new(v167, v168, v169), v143)
		v_u_6.tag(v130, v_u_1.tags.dummy)
		table.insert(v128, v130)
	end
	return v128
end
local function v_u_209(p171, p172) -- name: targets
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_5, (copy) v_u_8, (ref) v_u_10
	local v173 = v_u_1.target
	local v174 = {}
	for _, v175 in p172.targets do
		local v176 = v_u_6.model(p171, (("Target%*"):format(v175.index)))
		v176:SetAttribute("Index", v_u_5.markIndex(p172, "target", v175.index))
		v176:SetAttribute("Kind", "target")
		v176:SetAttribute("Recent", 0)
		v176:SetAttribute("Down", false)
		local v177 = v175.foot
		local v178 = v_u_8.steel
		v_u_10 = v_u_10 + 1
		v_u_6.box(v176, "Foot", v177, v178, "Metal", nil)
		local v179 = v175.post
		local v180 = v_u_8.steelLight
		v_u_10 = v_u_10 + 1
		local v181 = v_u_6.box(v176, "Post", v179, v180, "Metal", {
			["collide"] = false,
			["shadow"] = true
		})
		v181.CanCollide = false
		v181.CanQuery = true
		local v182 = v175.facing
		local v183 = v182.x
		local v184 = v182.y
		local v185 = v182.z
		local v186 = Vector3.new(v183, v184, v185)
		local v187 = CFrame.Angles(0, 1.5707963267948966, 0)
		local v188 = {
			{
				["name"] = "Board",
				["r"] = nil,
				["color"] = nil,
				["r"] = v175.radius,
				["color"] = v_u_8.board
			}
		}
		local v189 = (v175.radius - v175.bull) / (v173.rings + 1)
		for v190 = 1, v173.rings do
			local v191 = {
				["name"] = ("Ring%*"):format(v190),
				["r"] = v175.radius - v189 * v190 + v189 * 0.5
			}
			local v192
			if v190 % 2 == 1 then
				v192 = v_u_8.ring
			else
				v192 = v_u_8.board
			end
			v191.color = v192
			table.insert(v188, v191)
		end
		local v193 = {
			["name"] = "Bull",
			["r"] = nil,
			["color"] = nil,
			["r"] = v175.bull,
			["color"] = v_u_8.bull
		}
		table.insert(v188, v193)
		for v194, v195 in v188 do
			local v196 = v194 ~= 1 and 0.05 or v173.thick
			local v197 = v194 == 1 and 0 or v173.thick / 2 + (v194 - 1) * 0.03
			v_u_10 = v_u_10 + 1
			local v198 = v_u_6.cylinder
			local v199 = v195.name
			local v200 = CFrame.new
			local v201 = v175.at
			local v202 = v201.x
			local v203 = v201.y
			local v204 = v201.z
			local v205 = v198(v176, v199, v200(Vector3.new(v202, v203, v204) + v186 * v197) * v187, v196, v195.r * 2, v195.color, "SmoothPlastic", {
				["collide"] = false,
				["shadow"] = nil,
				["shadow"] = v194 == 1
			})
			v205.CanCollide = false
			v205.CanQuery = true
		end
		local v206 = v_u_6.facing
		local v207 = v175.at.x
		local v208 = v175.at.z
		v176.WorldPivot = v206(Vector3.new(v207, 0, v208), v186)
		v_u_6.tag(v176, v_u_1.tags.dummy)
		table.insert(v174, v176)
	end
	return v174
end
local function v_u_230(p210, p211) -- name: sign
	-- upvalues: (copy) v_u_1, (copy) v_u_6, (copy) v_u_8, (ref) v_u_10, (copy) v_u_9
	local v212 = v_u_1.sign
	local v213 = v_u_6.model(p210, "Sign")
	for _, v214 in p211.sign.posts do
		local v215 = v_u_8.steel
		v_u_10 = v_u_10 + 1
		v_u_6.box(v213, "Post", v214, v215, "Metal", nil)
	end
	local v216 = p211.sign.board
	local v217 = v_u_8.ink
	v_u_10 = v_u_10 + 1
	local v218 = v_u_6.box(v213, "Board", v216, v217, "SmoothPlastic", nil)
	local v219 = p211.sign.board
	local v220 = CFrame.new(v219.at.x, v219.at.y + v219.size.y / 2 + 0.1, v219.at.z)
	local v221 = v219.size.x + 0.04
	local v222 = v219.size.z + 0.04
	local v223 = Vector3.new(v221, 0.2, v222)
	local v224 = v_u_8.hazard
	v_u_10 = v_u_10 + 1
	v_u_6.block(v213, "Stripe", v220, v223, v224, "SmoothPlastic", {
		["collide"] = false,
		["shadow"] = false
	})
	local v225 = p211.sign.facing
	local v226
	if v225.x < -0.5 then
		v226 = Enum.NormalId.Left
	elseif v225.x > 0.5 then
		v226 = Enum.NormalId.Right
	elseif v225.z > 0.5 then
		v226 = Enum.NormalId.Back
	else
		v226 = Enum.NormalId.Front
	end
	local v227 = Instance.new("SurfaceGui")
	v227.Name = "Words"
	v227.Face = v226
	v227.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v227.PixelsPerStud = v212.pixelsPerStud
	v227.LightInfluence = 0.4
	v227.MaxDistance = 160
	v227.ResetOnSpawn = false
	local v228 = Instance.new("TextLabel")
	v228.Name = "Title"
	v228.Size = UDim2.fromScale(0.92, 0.56)
	v228.Position = UDim2.fromScale(0.04, 0.06)
	v228.BackgroundTransparency = 1
	v228.FontFace = v_u_9
	v228.TextScaled = true
	v228.TextColor3 = v_u_6.color(v_u_8.white)
	v228.Text = v212.title
	v228.Parent = v227
	local v229 = Instance.new("TextLabel")
	v229.Name = "Sub"
	v229.Size = UDim2.fromScale(0.92, 0.26)
	v229.Position = UDim2.fromScale(0.04, 0.66)
	v229.BackgroundTransparency = 1
	v229.FontFace = v_u_9
	v229.TextScaled = true
	v229.TextColor3 = v_u_6.color(v_u_8.hazard)
	v229.Text = v212.sub
	v229.Parent = v227
	v227.Parent = v218
end
function v_u_7.build(p231) -- name: build
	-- upvalues: (ref) v_u_10, (copy) v_u_5, (copy) v_u_1, (copy) v_u_29, (copy) v_u_68, (copy) v_u_124, (copy) v_u_6, (copy) v_u_170, (copy) v_u_209, (copy) v_u_230
	v_u_10 = 0
	local v232 = v_u_5.compute(v_u_1)
	local v233 = Instance.new("Model")
	v233.Name = v_u_1.modelName
	v_u_29(v233, v232)
	v_u_68(v233, v232)
	local v234 = v_u_124(v233, v232)
	local v235 = v_u_6.folder(v233, "Marks")
	local v236 = v_u_170(v235, v232)
	for _, v237 in v_u_209(v235, v232) do
		table.insert(v236, v237)
	end
	v_u_230(v233, v232)
	v233:SetAttribute("Parts", v_u_10)
	v233.Parent = p231
	return {
		["model"] = v233,
		["racks"] = v234,
		["marks"] = v236,
		["layout"] = v232,
		["parts"] = v_u_10
	}
end
return v_u_7