local v1 = require("../../Config/Lobby")
local v_u_2 = require("../../Logic/WardGeometry")
local v3 = {}
local v_u_4 = v1.transfer
local v_u_5 = Font.new("rbxasset://fonts/families/Michroma.json", Enum.FontWeight.Regular)
local function v_u_15(p6) -- name: ward
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v7 = Instance.new("Frame")
	v7.Name = "Ward"
	v7.AnchorPoint = Vector2.new(0.5, 0.5)
	v7.Position = UDim2.fromScale(0.5, v_u_4.wardY)
	v7.Size = UDim2.fromScale(v_u_4.wardSize, v_u_4.wardSize)
	v7.SizeConstraint = Enum.SizeConstraint.RelativeYY
	v7.BackgroundTransparency = 1
	v7.BorderSizePixel = 0
	v7.Parent = p6
	local v8 = Color3.fromHex(v_u_4.ward)
	local v9 = v_u_2.rects()
	for v10, v11 in v_u_2.strokes do
		local v12 = v9[v10]
		local v13 = v11.name
		local v14 = Instance.new("Frame")
		v14.Name = v13
		v14.BackgroundColor3 = v8
		v14.BackgroundTransparency = 0
		v14.BorderSizePixel = 0
		v14.Parent = v7
		v14.Position = UDim2.fromScale(v12.x, v12.y)
		v14.Size = UDim2.fromScale(v12.w, v12.h)
	end
end
function v3.gui(p16) -- name: gui
	-- upvalues: (copy) v_u_4, (copy) v_u_15, (copy) v_u_5
	local v17 = Instance.new("ScreenGui")
	v17.Name = p16 == "arena" and "TrialsTransfer" or "IntakeTransfer"
	v17.IgnoreGuiInset = true
	v17.ScreenInsets = Enum.ScreenInsets.None
	v17.ClipToDeviceSafeArea = false
	v17.ResetOnSpawn = false
	v17.DisplayOrder = v_u_4.displayOrder
	v17.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	local v18 = Color3.fromHex(v_u_4.cover)
	local v19 = Instance.new("Frame")
	v19.Name = "Field"
	v19.BackgroundColor3 = v18
	v19.BackgroundTransparency = 0
	v19.BorderSizePixel = 0
	v19.Parent = v17
	v19.Size = UDim2.fromScale(1, 1)
	v19.Active = true
	v_u_15(v19)
	local v20 = Instance.new("TextLabel")
	v20.Name = "Word"
	v20.AnchorPoint = Vector2.new(0.5, 1)
	v20.Position = UDim2.fromScale(0.5, v_u_4.y)
	v20.Size = UDim2.fromScale(v_u_4.lineWidth, v_u_4.lineHeight)
	v20.BackgroundTransparency = 1
	v20.FontFace = v_u_5
	v20.TextScaled = true
	v20.TextColor3 = Color3.fromHex(v_u_4.text)
	local v21
	if p16 == "arena" then
		v21 = v_u_4.lines.arena
	else
		v21 = v_u_4.lines.lobby
	end
	v20.Text = v21
	v20.Parent = v19
	local v22 = Instance.new("UITextSizeConstraint")
	v22.MinTextSize = v_u_4.textMin
	v22.MaxTextSize = v_u_4.textMax
	v22.Parent = v20
	local v23 = Color3.fromHex(v_u_4.rule)
	local v24 = Instance.new("Frame")
	v24.Name = "Rule"
	v24.BackgroundColor3 = v23
	v24.BackgroundTransparency = 0
	v24.BorderSizePixel = 0
	v24.Parent = v19
	v24.AnchorPoint = Vector2.new(0.5, 0)
	v24.Position = UDim2.new(0.5, 0, v_u_4.y, v_u_4.ruleGap)
	v24.Size = UDim2.new(v_u_4.ruleWidth, 0, 0, 1)
	v24.BackgroundTransparency = v_u_4.ruleTransparency
	v24.ClipsDescendants = true
	return v17
end
return v3