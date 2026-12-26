local v_u_1 = require("../../Config/Lobby")
local v_u_2 = require("./Parts")
local v3 = {}
local v_u_4 = v_u_1.colors
local v_u_5 = Font.new(v_u_1.signage.font, Enum.FontWeight[v_u_1.signage.weight])
local function v_u_12(p6, p7, p8, p9, p10) -- name: lettering
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	local v11 = Instance.new("TextLabel")
	v11.Name = p6
	v11.BackgroundTransparency = 1
	v11.Size = UDim2.fromScale(1, 1)
	v11.FontFace = v_u_5
	v11.Text = p8
	v11.TextColor3 = v_u_2.color(p9)
	v11.TextWrapped = true
	v11.TextScaled = true
	v11.TextXAlignment = Enum.TextXAlignment.Center
	v11.TextYAlignment = Enum.TextYAlignment.Center
	v11.AutoLocalize = p10
	v11.Parent = p7
	return v11
end
function v3.face(p13) -- name: face
	-- upvalues: (copy) v_u_1, (copy) v_u_4, (copy) v_u_2, (copy) v_u_12
	local v_u_14 = v_u_1.countdown
	local v15 = v_u_1.screen
	local v16 = p13:GetAttribute("Face")
	local v_u_17 = Instance.new("SurfaceGui")
	v_u_17.Name = "Countdown"
	local v18
	if type(v16) == "string" then
		v18 = Enum.NormalId[v16]
	else
		v18 = Enum.NormalId.Right
	end
	v_u_17.Face = v18
	v_u_17.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v_u_17.PixelsPerStud = v_u_14.pixelsPerStud
	v_u_17.LightInfluence = v_u_14.lightInfluence
	pcall(function()
		-- upvalues: (copy) v_u_17, (copy) v_u_14
		v_u_17.Brightness = v_u_14.brightness
	end)
	v_u_17.MaxDistance = v15.maxDistance
	v_u_17.ResetOnSpawn = false
	v_u_17.AutoLocalize = true
	v_u_17.Enabled = true
	local v19 = v_u_4.posterCream
	local v20 = Instance.new("Frame")
	v20.Name = "Field"
	v20.BackgroundColor3 = v_u_2.color(v19)
	v20.BackgroundTransparency = 0
	v20.BorderSizePixel = 0
	v20.Parent = v_u_17
	v20.Size = UDim2.fromScale(1, 1)
	local v21 = v_u_14.band
	local v22 = v_u_4.posterRed
	local v23 = v22 or v_u_4.posterCream
	local v24 = Instance.new("Frame")
	v24.Name = "Title"
	v24.BackgroundColor3 = v_u_2.color(v23)
	v24.BackgroundTransparency = 0
	v24.BorderSizePixel = 0
	v24.Parent = v20
	if v22 == nil then
		v24.BackgroundTransparency = 1
	end
	v24.Position = UDim2.fromScale(0, 0)
	v24.Size = UDim2.fromScale(1, v21 - 0)
	local v25 = Instance.new("Frame")
	v25.Name = "Box"
	v25.BackgroundTransparency = 1
	v25.AnchorPoint = Vector2.new(0.5, 0.5)
	v25.Position = UDim2.fromScale(0.5, 0.5)
	v25.Size = UDim2.fromScale(1 - 2 * v_u_14.inset, v_u_14.fill)
	v25.Parent = v24
	v_u_12("Text", v25, string.upper(v_u_14.title), v_u_4.posterCream, true)
	local v26 = v_u_14.band
	local v27 = v_u_14.band + v_u_14.rule
	local v28 = v_u_4.posterMustard
	local v29 = v28 or v_u_4.posterCream
	local v30 = Instance.new("Frame")
	v30.Name = "RuleTop"
	v30.BackgroundColor3 = v_u_2.color(v29)
	v30.BackgroundTransparency = 0
	v30.BorderSizePixel = 0
	v30.Parent = v20
	if v28 == nil then
		v30.BackgroundTransparency = 1
	end
	v30.Position = UDim2.fromScale(0, v26)
	v30.Size = UDim2.fromScale(1, v27 - v26)
	local v31 = v_u_14.figureRow[1]
	local v32 = v_u_14.unitRow[2]
	local v33 = v_u_4.posterCream
	local v34 = Instance.new("Frame")
	v34.Name = "Figures"
	v34.BackgroundColor3 = v_u_2.color(v33)
	v34.BackgroundTransparency = 0
	v34.BorderSizePixel = 0
	v34.Parent = v20
	v34.BackgroundTransparency = 1
	v34.Position = UDim2.fromScale(0, v31)
	v34.Size = UDim2.fromScale(1, v32 - v31)
	local v35 = v_u_14.unitRow[2] - v_u_14.figureRow[1]
	local v36 = (1 - 2 * v_u_14.inset - 3 * v_u_14.gap) / 4
	for v37, v38 in v_u_14.units do
		local v39 = Instance.new("Frame")
		v39.Name = ("Cell%*"):format(v37)
		v39.BackgroundTransparency = 1
		v39.Position = UDim2.fromScale(v_u_14.inset + (v37 - 1) * (v36 + v_u_14.gap), 0)
		v39.Size = UDim2.fromScale(v36, 1)
		v39.Parent = v34
		v_u_12("Value", v39, "--", v_u_4.posterInk, false).Size = UDim2.fromScale(1, (v_u_14.figureRow[2] - v_u_14.figureRow[1]) / v35)
		local v40 = v_u_12("Unit", v39, string.upper(v38), v_u_4.posterRed, true)
		v40.Position = UDim2.fromScale(0, (v_u_14.unitRow[1] - v_u_14.figureRow[1]) / v35)
		v40.Size = UDim2.fromScale(1, (v_u_14.unitRow[2] - v_u_14.unitRow[1]) / v35)
	end
	local v41 = v_u_14.figureRow[1]
	local v42 = v_u_14.unitRow[2]
	local v43 = v_u_4.posterCream
	local v44 = Instance.new("Frame")
	v44.Name = "Soon"
	v44.BackgroundColor3 = v_u_2.color(v43)
	v44.BackgroundTransparency = 0
	v44.BorderSizePixel = 0
	v44.Parent = v20
	v44.BackgroundTransparency = 1
	v44.Position = UDim2.fromScale(0, v41)
	v44.Size = UDim2.fromScale(1, v42 - v41)
	local v45 = v_u_12("Text", v44, string.upper(v_u_14.after), v_u_4.posterInk, true)
	v45.Size = UDim2.fromScale(1 - 2 * v_u_14.inset, 1)
	v45.Position = UDim2.fromScale(v_u_14.inset, 0)
	v44.Visible = false
	local v46 = 1 - v_u_14.foot - v_u_14.rule
	local v47 = 1 - v_u_14.foot
	local v48 = v_u_4.posterMustard
	local v49 = v48 or v_u_4.posterCream
	local v50 = Instance.new("Frame")
	v50.Name = "RuleFoot"
	v50.BackgroundColor3 = v_u_2.color(v49)
	v50.BackgroundTransparency = 0
	v50.BorderSizePixel = 0
	v50.Parent = v20
	if v48 == nil then
		v50.BackgroundTransparency = 1
	end
	v50.Position = UDim2.fromScale(0, v46)
	v50.Size = UDim2.fromScale(1, v47 - v46)
	local v51 = 1 - v_u_14.foot
	local v52 = v_u_4.posterInk
	local v53 = v52 or v_u_4.posterCream
	local v54 = Instance.new("Frame")
	v54.Name = "Foot"
	v54.BackgroundColor3 = v_u_2.color(v53)
	v54.BackgroundTransparency = 0
	v54.BorderSizePixel = 0
	v54.Parent = v20
	if v52 == nil then
		v54.BackgroundTransparency = 1
	end
	v54.Position = UDim2.fromScale(0, v51)
	v54.Size = UDim2.fromScale(1, 1 - v51)
	v_u_17.Parent = p13
	return v_u_17
end
return v3