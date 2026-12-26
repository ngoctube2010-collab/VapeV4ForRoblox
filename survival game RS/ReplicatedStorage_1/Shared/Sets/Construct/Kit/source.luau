local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Map.Build)
local v_u_3 = require(v1.Shared.Config.Map.Looks)
local v_u_4 = {}
local v_u_5 = {}
local v_u_6 = {}
local v_u_7 = 0
function v_u_4.color(p8) -- name: color
	-- upvalues: (copy) v_u_5
	local v9 = v_u_5[p8]
	if v9 then
		return v9
	end
	local v10 = Color3.fromHex(p8)
	v_u_5[p8] = v10
	return v10
end
function v_u_4.material(p_u_11) -- name: material
	-- upvalues: (copy) v_u_6
	local v12 = v_u_6[p_u_11]
	if v12 == nil then
		local v13, v14 = pcall(function()
			-- upvalues: (copy) p_u_11
			return Enum.Material[p_u_11]
		end)
		v12 = v13 and v14 and v14 or Enum.Material.SmoothPlastic
		v_u_6[p_u_11] = v12
	end
	return v12
end
function v_u_4.count() -- name: count
	-- upvalues: (ref) v_u_7
	return v_u_7
end
function v_u_4.reset() -- name: reset
	-- upvalues: (ref) v_u_7
	v_u_7 = 0
end
function v_u_4.counted(p15) -- name: counted
	-- upvalues: (ref) v_u_7
	v_u_7 = v_u_7 + p15
end
function v_u_4.model(p16, p17, p18) -- name: model
	local v19 = Instance.new("Model")
	v19.Name = p16
	if p18 == "Atomic" then
		v19.ModelStreamingMode = Enum.ModelStreamingMode.Atomic
	elseif p18 == "Persistent" then
		v19.ModelStreamingMode = Enum.ModelStreamingMode.Persistent
	end
	if p17 then
		v19.Parent = p17
	end
	return v19
end
local function v_u_39(p20, p21, p22, p23, p24, p25) -- name: dress
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_2, (ref) v_u_7
	local v26 = v_u_3.looks[p24]
	local v27 = ("Kit: unknown look %*"):format(p24)
	assert(v26, v27)
	p20.Name = p21
	p20.Anchored = true
	p20.CanTouch = false
	p20.TopSurface = Enum.SurfaceType.Smooth
	p20.BottomSurface = Enum.SurfaceType.Smooth
	p20.Size = p23
	p20.CFrame = p22
	local v28 = p25 or {}
	p20.Color = v28.rgb or v_u_4.color(v28.color or v26.color)
	p20.Material = v_u_4.material(v28.material or v26.material)
	local v29 = v28.transparency or v26.transparency
	if v29 then
		p20.Transparency = v29
	end
	local v30 = p23.X
	local v31 = p23.Y
	local v32 = p23.Z
	local v33 = math.max(v30, v31, v32)
	local v34 = v33 < v_u_2.decorMax
	local v35 = v28.decor == true and true or v34
	local v36
	if v28.collide == nil then
		v36 = not v35
	else
		v36 = v28.collide
	end
	p20.CanCollide = v36
	local v37
	if v28.query == nil then
		v37 = not v35
	else
		v37 = v28.query
	end
	p20.CanQuery = v37
	local v38
	if v28.shadow == nil then
		v38 = v_u_2.shadowMin <= v33
	else
		v38 = v28.shadow
	end
	p20.CastShadow = v38
	v_u_7 = v_u_7 + 1
end
function v_u_4.part(p40, p41, p42, p43, p44, p45) -- name: part
	-- upvalues: (copy) v_u_39
	local v46 = Instance.new("Part")
	local v47
	if p45 then
		v47 = p45.shape
	else
		v47 = p45
	end
	if v47 == "Cylinder" then
		v46.Shape = Enum.PartType.Cylinder
	elseif v47 == "Ball" then
		v46.Shape = Enum.PartType.Ball
	end
	v_u_39(v46, p41, p42, p43, p44, p45)
	v46.Parent = p40
	return v46
end
function v_u_4.wedge(p48, p49, p50, p51, p52, p53) -- name: wedge
	-- upvalues: (copy) v_u_39
	local v54 = Instance.new("WedgePart")
	v_u_39(v54, p49, p50, p51, p52, p53)
	v54.Parent = p48
	return v54
end
local v_u_55 = CFrame.Angles(0, 0, 1.5707963267948966)
function v_u_4.cylinder(p56, p57, p58, p59, p60, p61, p62) -- name: cylinder
	-- upvalues: (copy) v_u_4, (copy) v_u_55
	local v63 = not p62 and {} or table.clone(p62)
	v63.shape = "Cylinder"
	return v_u_4.part(p56, p57, p58 * v_u_55, Vector3.new(p59, p60, p60), p61, v63)
end
function v_u_4.ball(p64, p65, p66, p67, p68, p69) -- name: ball
	-- upvalues: (copy) v_u_4
	local v70 = not p69 and {} or table.clone(p69)
	v70.shape = "Ball"
	return v_u_4.part(p64, p65, p66, Vector3.new(p67, p67, p67), p68, v70)
end
function v_u_4.ladder(p71, p72, p73, p74, p75) -- name: ladder
	-- upvalues: (copy) v_u_39
	local v76 = Instance.new("TrussPart")
	v76.Style = Enum.Style.NoSupports
	local v77 = p74 / 2 + 0.5
	local v78 = math.floor(v77)
	local v79 = v_u_39
	local v80 = math.max(1, v78) * 2
	v79(v76, p72, p73, Vector3.new(2, v80, 2), p75, {
		["shadow"] = false
	})
	v76.Parent = p71
	return v76
end
function v_u_4.triangle(p81, p82, p83, p84, p85, p86, p87, p88) -- name: triangle
	-- upvalues: (copy) v_u_4
	local v89 = p84 - p83
	local v90 = p85 - p83
	local v91 = v89.Magnitude
	local v92 = v90.Magnitude
	if v91 < 0.05 or v92 < 0.05 then
		return nil
	end
	local v93 = v89 / v91
	local v94 = -v90 / v92
	local v95 = v93:Cross(v94)
	local v96 = p83 + v89 / 2 + v90 / 2
	return v_u_4.wedge(p81, p82, CFrame.fromMatrix(v96, v95, v93, v94), Vector3.new(p86, v91, v92), p87, p88)
end
function v_u_4.quad(p97, p98, p99, p100, p101, p102, p103, p104, p105, p106) -- name: quad
	-- upvalues: (copy) v_u_4
	local v107 = p100 - p99
	local v108 = v107.Magnitude
	local v109 = v107 / v108
	local v110 = p101 - p99
	local v111 = v110 - v109 * v110:Dot(v109)
	local v112 = v111.Magnitude
	if v112 < 0.05 then
		return
	else
		local v113 = v111 / v112
		local v114 = p99 + (not p105 and Vector3.new(0, 0, 0) or -p105.Unit * (p103 / 2))
		local v115 = (p101 - p99):Dot(v109)
		local v116 = (p102 - p99):Dot(v109)
		local v117 = math.max(0, v115)
		local v118 = math.min(v108, v116)
		if v118 - v117 > 0.05 then
			local v119 = v114 + v109 * ((v117 + v118) / 2) + v113 * (v112 / 2)
			local v120 = v109:Cross(v113)
			local v121 = v_u_4.part
			local v122 = CFrame.fromMatrix(v119, v109, v113, v120)
			local v123 = v118 - v117
			v121(p97, p98, v122, Vector3.new(v123, v112, p103), p104, p106)
		end
		if v115 > 0.05 then
			v_u_4.triangle(p97, p98, v114 + v109 * v115, v114, v114 + v109 * v115 + v113 * v112, p103, p104, p106)
		elseif v115 < -0.05 then
			v_u_4.triangle(p97, p98, v114 + v113 * v112, v114 + v109 * v115 + v113 * v112, v114, p103, p104, p106)
		end
		if v116 < v108 - 0.05 then
			v_u_4.triangle(p97, p98, v114 + v109 * v116, v114 + v109 * v108, v114 + v109 * v116 + v113 * v112, p103, p104, p106)
		elseif v108 + 0.05 < v116 then
			v_u_4.triangle(p97, p98, v114 + v109 * v108 + v113 * v112, v114 + v109 * v116 + v113 * v112, v114 + v109 * v108, p103, p104, p106)
		end
	end
end
function v_u_4.prompt(p124, p125, p126, p127, p128, p129) -- name: prompt
	local v130 = Instance.new("ProximityPrompt")
	v130.Style = Enum.ProximityPromptStyle.Custom
	v130.ActionText = string.upper(p125)
	v130.ObjectText = string.upper(p126)
	v130.HoldDuration = p127
	v130.MaxActivationDistance = p128
	v130.RequiresLineOfSight = p129 ~= false
	v130.KeyboardKeyCode = Enum.KeyCode.E
	v130.GamepadKeyCode = Enum.KeyCode.ButtonX
	v130.Parent = p124
	return v130
end
function v_u_4.attach(p131, p132, p133) -- name: attach
	local v134 = Instance.new("Attachment")
	v134.Name = p132
	v134.CFrame = p131.CFrame:ToObjectSpace(p133)
	v134.Parent = p131
	return v134
end
function v_u_4.pointLight(p135, p136) -- name: pointLight
	-- upvalues: (copy) v_u_4
	local v137 = Instance.new("PointLight")
	v137.Color = v_u_4.color(p136.color)
	v137.Range = p136.range
	v137.Brightness = p136.brightness
	v137.Shadows = false
	v137.Parent = p135
	return v137
end
function v_u_4.spotLight(p138, p139, p140) -- name: spotLight
	-- upvalues: (copy) v_u_4
	local v141 = Instance.new("SpotLight")
	v141.Color = v_u_4.color(p139.color)
	v141.Range = p139.range
	v141.Brightness = p139.brightness
	v141.Angle = p139.angle
	v141.Face = p140
	v141.Shadows = false
	v141.Parent = p138
	return v141
end
return v_u_4