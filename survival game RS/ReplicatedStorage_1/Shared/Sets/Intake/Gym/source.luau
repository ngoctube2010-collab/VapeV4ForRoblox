local v_u_1 = require("../../Config/Gym")
local v_u_2 = require("../../Logic/GymLayout")
local v_u_3 = require("./Parts")
local v_u_4 = {}
local v_u_5 = v_u_1.colors
local v_u_6 = Font.new("rbxasset://fonts/families/Oswald.json", Enum.FontWeight.Bold)
local v_u_7 = 0
function v_u_4.frame(p8) -- name: frame
	-- upvalues: (copy) v_u_2
	local v9
	if p8.head > 0 then
		v9 = CFrame.Angles(0, 3.141592653589793, 0)
	else
		v9 = CFrame.identity
	end
	return CFrame.new(p8.x, v_u_2.floorY(), p8.z) * v9
end
local function v_u_33(p10, p11, p12) -- name: piece
	-- upvalues: (ref) v_u_7, (copy) v_u_3, (copy) v_u_5
	v_u_7 = v_u_7 + 1
	local v13 = {
		["collide"] = p12.collide,
		["shadow"] = p12.collide or p12.shape == "cylinder"
	}
	if p12.shape == "cylinder" then
		local v14 = v_u_3.cylinder
		local v15 = p12.name
		local v16 = CFrame.new
		local v17 = p12.at
		local v18 = v17.x
		local v19 = v17.y
		local v20 = v17.z
		return v14(p10, v15, p11 * v16((Vector3.new(v18, v19, v20))), p12.size.x, p12.size.y, v_u_5[p12.color], p12.material, v13)
	end
	local v21 = v_u_3.block
	local v22 = p12.name
	local v23 = CFrame.new
	local v24 = p12.at
	local v25 = v24.x
	local v26 = v24.y
	local v27 = v24.z
	local v28 = p11 * v23((Vector3.new(v25, v26, v27)))
	local v29 = p12.size
	local v30 = v29.x
	local v31 = v29.y
	local v32 = v29.z
	return v21(p10, v22, v28, Vector3.new(v30, v31, v32), v_u_5[p12.color], p12.material, v13)
end
local function v_u_47(p34, p35, p36) -- name: seat
	-- upvalues: (ref) v_u_7
	v_u_7 = v_u_7 + 1
	local v37 = Instance.new("Seat")
	v37.Name = "Seat"
	local v38 = p36.size
	local v39 = v38.x
	local v40 = v38.y
	local v41 = v38.z
	v37.Size = Vector3.new(v39, v40, v41)
	local v42 = CFrame.new
	local v43 = p36.at
	local v44 = v43.x
	local v45 = v43.y
	local v46 = v43.z
	v37.CFrame = p35 * v42((Vector3.new(v44, v45, v46))) * CFrame.Angles(0, 3.141592653589793, 0)
	v37.Anchored = true
	v37.CanCollide = false
	v37.CanTouch = false
	v37.CanQuery = false
	v37.CastShadow = false
	v37.Transparency = 1
	v37.Parent = p34
	return v37
end
local function v_u_62(p48, p49) -- name: station
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_47, (copy) v_u_33, (copy) v_u_1, (copy) v_u_3
	local v50 = v_u_4.frame(p49)
	local v51 = Instance.new("Model")
	v51.Name = string.format("Station%02d", p49.index)
	local v52 = nil
	for _, v53 in v_u_2.pieces() do
		if v53.name == "Seat" then
			v52 = v_u_47(v51, v50, v53)
		else
			v_u_33(v51, v50, v53)
		end
	end
	local v54 = Instance.new("Model")
	v54.Name = "Bar"
	local v55 = nil
	for _, v56 in v_u_2.bar() do
		local v57 = v_u_33(v54, v50, v56)
		if v56.name ~= "Shaft" then
			continue
		end
		v55 = v57
	end
	v54.PrimaryPart = v55
	v54.Parent = v51
	local v58 = v_u_1.station.prompt
	local v59 = v51:FindFirstChild("Pad")
	local v60 = Instance.new("Attachment")
	v60.Name = "PromptAt"
	v60.CFrame = v59.CFrame:Inverse() * (v50 * CFrame.new(0, v58.y, v_u_1.pose.torso.z))
	v60.Parent = v59
	local v61 = Instance.new("ProximityPrompt")
	v61.Name = "Prompt"
	v61.ActionText = v_u_1.text.lift
	v61.ObjectText = v_u_1.text.object
	v61.MaxActivationDistance = v58.distance
	v61.HoldDuration = 0
	v61.RequiresLineOfSight = false
	v61.KeyboardKeyCode = Enum.KeyCode[v58.key]
	v_u_3.try(v61, "Exclusivity", Enum.ProximityPromptExclusivity.OnePerButton)
	v61.Parent = v60
	v51:SetAttribute("Index", p49.index)
	v51.WorldPivot = v50
	v51:AddTag(v_u_1.tags.station)
	v51.Parent = p48
	return {
		["index"] = p49.index,
		["model"] = v51,
		["seat"] = v52,
		["bar"] = v54,
		["frame"] = v50,
		["prompt"] = v61
	}
end
local function v_u_130(p63) -- name: sign
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (ref) v_u_7, (copy) v_u_5, (copy) v_u_6
	local v64 = v_u_1.sign
	local v65 = v_u_2.sign()
	local v66 = v_u_3.model(p63, "Sign")
	local v67 = {
		["collide"] = false,
		["shadow"] = true
	}
	v_u_7 = v_u_7 + 1
	local v68 = v_u_3.block
	local v69 = CFrame.new
	local v70 = v65.mast.at
	local v71 = v70.x
	local v72 = v70.y
	local v73 = v70.z
	local v74 = v69((Vector3.new(v71, v72, v73)))
	local v75 = v65.mast.size
	local v76 = v75.x
	local v77 = v75.y
	local v78 = v75.z
	v68(v66, "Mast", v74, Vector3.new(v76, v77, v78), v_u_5.steel, "Metal")
	for _, v79 in v65.arms do
		v_u_7 = v_u_7 + 1
		local v80 = v_u_3.block
		local v81 = CFrame.new
		local v82 = v79.at
		local v83 = v82.x
		local v84 = v82.y
		local v85 = v82.z
		local v86 = v81((Vector3.new(v83, v84, v85)))
		local v87 = v79.size
		local v88 = v87.x
		local v89 = v87.y
		local v90 = v87.z
		v80(v66, "Arm", v86, Vector3.new(v88, v89, v90), v_u_5.steel, "Metal", v67)
	end
	v_u_7 = v_u_7 + 1
	local v91 = v_u_3.block
	local v92 = CFrame.new
	local v93 = v65.board.at
	local v94 = v93.x
	local v95 = v93.y
	local v96 = v93.z
	local v97 = v92((Vector3.new(v94, v95, v96)))
	local v98 = v65.board.size
	local v99 = v98.x
	local v100 = v98.y
	local v101 = v98.z
	local v102 = v91(v66, "Board", v97, Vector3.new(v99, v100, v101), v_u_5.ink, "SmoothPlastic", v67)
	v_u_7 = v_u_7 + 1
	local v103 = v_u_3.block
	local v104 = CFrame.new
	local v105 = v65.back.at
	local v106 = v105.x
	local v107 = v105.y
	local v108 = v105.z
	local v109 = v104((Vector3.new(v106, v107, v108)))
	local v110 = v65.back.size
	local v111 = v110.x
	local v112 = v110.y
	local v113 = v110.z
	v103(v66, "Back", v109, Vector3.new(v111, v112, v113), v_u_5.steelLight, "Metal", v67)
	v_u_7 = v_u_7 + 1
	local v114 = v_u_3.block
	local v115 = CFrame.new
	local v116 = v65.stripe.at
	local v117 = v116.x
	local v118 = v116.y
	local v119 = v116.z
	local v120 = v115((Vector3.new(v117, v118, v119)))
	local v121 = v65.stripe.size
	local v122 = v121.x
	local v123 = v121.y
	local v124 = v121.z
	v114(v66, "Stripe", v120, Vector3.new(v122, v123, v124), v_u_5.hazard, "SmoothPlastic", {
		["collide"] = false,
		["shadow"] = false
	})
	local v125 = v65.facing
	local v126
	if v125.x < -0.5 then
		v126 = Enum.NormalId.Left
	elseif v125.x > 0.5 then
		v126 = Enum.NormalId.Right
	elseif v125.z > 0.5 then
		v126 = Enum.NormalId.Back
	else
		v126 = Enum.NormalId.Front
	end
	local v127 = Instance.new("SurfaceGui")
	v127.Name = "Words"
	v127.Face = v126
	v127.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v127.PixelsPerStud = v64.pixelsPerStud
	v127.LightInfluence = 0.4
	v127.MaxDistance = v64.maxDistance
	v127.ResetOnSpawn = false
	local v128 = Instance.new("TextLabel")
	v128.Name = "Title"
	v128.Size = UDim2.fromScale(0.92, 0.56)
	v128.Position = UDim2.fromScale(0.04, 0.06)
	v128.BackgroundTransparency = 1
	v128.FontFace = v_u_6
	v128.TextScaled = true
	v128.TextColor3 = v_u_3.color(v_u_5.white)
	v128.Text = v64.title
	v128.Parent = v127
	local v129 = Instance.new("TextLabel")
	v129.Name = "Sub"
	v129.Size = UDim2.fromScale(0.92, 0.26)
	v129.Position = UDim2.fromScale(0.04, 0.66)
	v129.BackgroundTransparency = 1
	v129.FontFace = v_u_6
	v129.TextScaled = true
	v129.TextColor3 = v_u_3.color(v_u_5.hazard)
	v129.Text = v64.sub
	v129.Parent = v127
	v127.Parent = v102
end
function v_u_4.build(p131) -- name: build
	-- upvalues: (ref) v_u_7, (copy) v_u_1, (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_62, (copy) v_u_130
	v_u_7 = 0
	local v132 = Instance.new("Model")
	v132.Name = v_u_1.modelName
	local v133 = v_u_2.pad()
	v_u_7 = v_u_7 + 1
	local v134 = v_u_3.block
	local v135 = CFrame.new
	local v136 = v133.at
	local v137 = v136.x
	local v138 = v136.y
	local v139 = v136.z
	local v140 = v135((Vector3.new(v137, v138, v139)))
	local v141 = v133.size
	local v142 = v141.x
	local v143 = v141.y
	local v144 = v141.z
	v134(v132, "Floor", v140, Vector3.new(v142, v143, v144), v_u_5.pad, "Concrete")
	local v145 = v_u_3.folder(v132, "Stations")
	local v146 = {}
	for _, v147 in v_u_2.stations() do
		local v148 = v_u_62(v145, v147)
		table.insert(v146, v148)
	end
	v_u_130(v132)
	v132:SetAttribute("Parts", v_u_7)
	v132.Parent = p131
	return {
		["model"] = v132,
		["stations"] = v146,
		["parts"] = v_u_7
	}
end
return v_u_4