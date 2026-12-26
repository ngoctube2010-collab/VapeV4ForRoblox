local v_u_1 = require("../../Config/Lobby")
local v_u_2 = require("../../Logic/LobbyLayout")
local v_u_3 = require("../../Logic/WardGeometry")
local v_u_4 = require("./Parts")
local v_u_5 = require("./Structures")
local v6 = {}
local v_u_7 = v_u_1.colors
local v_u_8 = v_u_1.billboards
local v_u_9 = { "BillboardFrame", "BillboardFrameTall" }
local v_u_10 = Font.new(v_u_1.signage.font, Enum.FontWeight[v_u_1.signage.weight])
local function v_u_62(p11) -- name: field
	-- upvalues: (copy) v_u_8, (copy) v_u_7, (copy) v_u_4, (copy) v_u_3
	local v12 = v_u_8.fallback
	local v13 = v_u_8.face.width * v12.pixelsPerStud
	local v14 = v_u_8.face.height * v12.pixelsPerStud
	local v15 = v_u_7.posterCream
	local v16 = Instance.new("Frame")
	v16.Name = "Field"
	v16.BackgroundColor3 = v_u_4.color(v15)
	v16.BackgroundTransparency = 0
	v16.BorderSizePixel = 0
	v16.Parent = p11
	v16.Size = UDim2.fromScale(1, 1)
	local v17 = v14 * v12.stripe
	local v18 = math.floor(v17)
	local v19 = v14 * v12.margin
	local v20 = math.floor(v19)
	local v21 = v14 * v12.rule
	local v22 = math.floor(v21)
	local v23 = math.max(2, v22)
	local v24 = v14 * v_u_8.band.height
	local v25 = v14 - math.ceil(v24)
	local v26 = v_u_7.posterRed
	local v27 = Instance.new("Frame")
	v27.Name = "Stripe"
	v27.BackgroundColor3 = v_u_4.color(v26)
	v27.BackgroundTransparency = 0
	v27.BorderSizePixel = 0
	v27.Parent = v16
	v27.Size = UDim2.fromOffset(v13, v18)
	local v28 = v18 + v20
	local v29 = v25 - v23 - v20 - v28
	local v30 = v_u_7.posterRed
	local v31 = Instance.new("Frame")
	v31.Name = "Block"
	v31.BackgroundColor3 = v_u_4.color(v30)
	v31.BackgroundTransparency = 0
	v31.BorderSizePixel = 0
	v31.Parent = v16
	v31.Position = UDim2.fromOffset(v20, v28)
	v31.Size = UDim2.fromOffset(v29, v29)
	local v32 = v29 * v12.ward
	local v33 = math.floor(v32)
	local v34 = Instance.new("Frame")
	v34.Name = "Ward"
	v34.BackgroundTransparency = 1
	v34.Size = UDim2.fromOffset(v33, v33)
	local v35 = UDim2.fromOffset
	local v36 = (v29 - v33) / 2
	local v37 = v20 + math.floor(v36)
	local v38 = (v29 - v33) / 2
	v34.Position = v35(v37, v28 + math.floor(v38))
	v34.ZIndex = 2
	v34.Parent = v16
	for v39, v40 in v_u_3.pixelRects(v33) do
		local v41 = v_u_3.strokes[v39].name
		local v42 = v_u_7.posterCream
		local v43 = Instance.new("Frame")
		v43.Name = v41
		v43.BackgroundColor3 = v_u_4.color(v42)
		v43.BackgroundTransparency = 0
		v43.BorderSizePixel = 0
		v43.Parent = v34
		v43.Position = UDim2.fromOffset(v40.x, v40.y)
		v43.Size = UDim2.fromOffset(v40.w, v40.h)
		v43.ZIndex = 2
	end
	local v44 = v20 * 2 + v29
	local v45 = v13 - v44 - v20
	local v46 = { v_u_7.posterInk, v_u_7.posterRed, v_u_7.posterMustard }
	local v47 = v29 * 0.12
	local v48 = v28 + math.floor(v47)
	for v49, v50 in v12.bars do
		local v51 = v14 * v50
		local v52 = math.floor(v51)
		local v53 = math.max(2, v52)
		local v54 = ("Bar%*"):format(v49)
		local v55 = v46[v49]
		local v56 = Instance.new("Frame")
		v56.Name = v54
		v56.BackgroundColor3 = v_u_4.color(v55)
		v56.BackgroundTransparency = 0
		v56.BorderSizePixel = 0
		v56.Parent = v16
		v56.Position = UDim2.fromOffset(v44, v48)
		local v57 = UDim2.fromOffset
		local v58 = v45 * v12.barLengths[v49]
		v56.Size = v57(math.floor(v58), v53)
		local v59 = v20 * 0.9
		v48 = v48 + (v53 + math.floor(v59))
	end
	local v60 = v_u_7.posterMustard
	local v61 = Instance.new("Frame")
	v61.Name = "Rule"
	v61.BackgroundColor3 = v_u_4.color(v60)
	v61.BackgroundTransparency = 0
	v61.BorderSizePixel = 0
	v61.Parent = v16
	v61.Position = UDim2.fromOffset(0, v25 - v23)
	v61.Size = UDim2.fromOffset(v13, v23)
end
local function v_u_71(p63, p64) -- name: band
	-- upvalues: (copy) v_u_8, (copy) v_u_2, (copy) v_u_1, (copy) v_u_4, (copy) v_u_10
	local v65 = v_u_8.band
	local v66 = v_u_2.sloganFit(v_u_1)
	local v67 = v65.colour
	local v68 = Instance.new("Frame")
	v68.Name = "Band"
	v68.BackgroundColor3 = v_u_4.color(v67)
	v68.BackgroundTransparency = 0
	v68.BorderSizePixel = 0
	v68.Parent = p63
	v68.AnchorPoint = Vector2.new(0, 1)
	v68.Position = UDim2.fromScale(0, 1)
	v68.Size = UDim2.fromScale(1, v65.height)
	v68.ZIndex = 20
	local v69 = Instance.new("TextLabel")
	v69.Name = "Slogan"
	v69.BackgroundTransparency = 1
	v69.AnchorPoint = Vector2.new(0.5, 0.5)
	v69.Position = UDim2.fromScale(0.5, 0.5)
	v69.Size = UDim2.fromScale(1 - 2 * v65.inset, v65.fill)
	v69.FontFace = v_u_10
	v69.Text = string.upper(p64)
	v69.TextColor3 = v_u_4.color(v65.textColour)
	v69.TextScaled = true
	v69.TextWrapped = true
	v69.TextXAlignment = Enum.TextXAlignment.Center
	v69.TextYAlignment = Enum.TextYAlignment.Center
	v69.AutoLocalize = true
	v69.ZIndex = 21
	local v70 = Instance.new("UITextSizeConstraint")
	v70.Name = "Fit"
	v70.MinTextSize = v66.minText
	v70.MaxTextSize = v66.maxText
	v70.Parent = v69
	v69.Parent = v68
end
local function v_u_78(p72, p73, p74) -- name: surface
	-- upvalues: (copy) v_u_8, (copy) v_u_62, (copy) v_u_71
	local v75 = v_u_8.fallback
	local v76 = Instance.new("SurfaceGui")
	v76.Name = "Fallback"
	v76.Face = Enum.NormalId.Front
	v76.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	v76.PixelsPerStud = v75.pixelsPerStud
	v76.LightInfluence = v75.lightInfluence
	v76.MaxDistance = v75.maxDistance
	v76.ResetOnSpawn = false
	v76.AutoLocalize = true
	v76.Enabled = true
	v_u_62(v76)
	if p74 > 0 then
		local v77 = Instance.new("ImageLabel")
		v77.Name = "Image"
		v77.BackgroundTransparency = 1
		v77.BorderSizePixel = 0
		v77.Size = UDim2.fromScale(1, 1 - v_u_8.band.height)
		v77.Image = ("rbxassetid://%*"):format(p74)
		v77.ScaleType = Enum.ScaleType.Crop
		v77.ZIndex = 10
		v77.Parent = v76
	end
	v_u_71(v76, p73)
	v76.Parent = p72
	return v76
end
local function v_u_82(p79) -- name: frameFor
	-- upvalues: (copy) v_u_9, (copy) v_u_5
	for _, v80 in v_u_9 do
		local v81 = v_u_5.meta(v80, "faceCentre") - p79.at.y
		if math.abs(v81) >= 0.01 then
			continue
		end
		return v80
	end
	error((("Sets/Intake: no billboard frame stands a face at %*"):format(p79.at.y)))
end
local function v_u_98(p83, p84) -- name: board
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_7, (copy) v_u_78, (copy) v_u_5, (copy) v_u_82
	local v85 = v_u_4.model(p83, (("Billboard%*"):format(p84.index)))
	v85:SetAttribute("Index", p84.index)
	v85:SetAttribute("Poster", p84.poster)
	v_u_4.tag(v85, v_u_1.tags.billboard)
	local v86 = v_u_4.v3(p84.at)
	local v87 = v_u_4.v3(p84.facing)
	local v88 = v_u_4.facing(v86, v87)
	local v89 = v_u_4.block
	local v90 = v88 * CFrame.new(0, 0, 0.05)
	local v91 = p84.width
	local v92 = p84.height
	v_u_78(v89(v85, "Face", v90, Vector3.new(v91, v92, 0.2), v_u_7.white, "SmoothPlastic", {
		["collide"] = false
	}), p84.slogan, p84.image)
	v85:SetAttribute("Image", p84.image)
	local v93 = v_u_5.place
	local v94 = v_u_82(p84)
	local v95 = v_u_4.facing
	local v96 = p84.at.x
	local v97 = p84.at.z
	v93(v85, v94, v95(Vector3.new(v96, 0, v97), v87), {
		["name"] = "Structure"
	})
	return v85
end
function v6.build(p99, p100) -- name: build
	-- upvalues: (copy) v_u_4, (copy) v_u_98
	local v101 = v_u_4.folder(p99, "Billboards")
	local v102 = {}
	for _, v103 in p100.billboards do
		local v104 = v_u_98(v101, v103)
		table.insert(v102, v104)
	end
	return v102
end
return v6