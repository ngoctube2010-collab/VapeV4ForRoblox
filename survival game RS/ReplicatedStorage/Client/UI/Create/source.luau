local v_u_1 = require(script.Parent.Theme)
local v_u_2 = {}
local v_u_3 = {
	["Left"] = Enum.HorizontalAlignment.Left,
	["Center"] = Enum.HorizontalAlignment.Center,
	["Right"] = Enum.HorizontalAlignment.Right
}
local v_u_4 = {
	["Top"] = Enum.VerticalAlignment.Top,
	["Center"] = Enum.VerticalAlignment.Center,
	["Bottom"] = Enum.VerticalAlignment.Bottom
}
local v_u_36 = {
	["Corner"] = function(p5, p6) -- name: addCorner
		local v7 = Instance.new("UICorner")
		v7.Parent = p5
		if typeof(p6) ~= "UDim" then
			p6 = UDim.new(0, p6)
		end
		v7.CornerRadius = p6
	end,
	["Stroke"] = function(p8, p9) -- name: addStroke
		-- upvalues: (copy) v_u_1
		local v10 = Instance.new("UIStroke")
		v10.Parent = p8
		local v11 = p8:IsA("TextLabel") or p8:IsA("TextButton")
		local v12 = p9.Mode
		if not v12 then
			if v11 then
				v12 = Enum.ApplyStrokeMode.Contextual
			else
				v12 = Enum.ApplyStrokeMode.Border
			end
		end
		v10.ApplyStrokeMode = v12
		v10.LineJoinMode = Enum.LineJoinMode.Miter
		v10.Color = p9.Color or v_u_1.Color.Soot
		v10.Thickness = p9.Thickness or 1
		v10.Transparency = p9.Transparency or 0
	end,
	["Padding"] = function(p13, p14) -- name: addPadding
		local v15, v16, v17
		if type(p14) == "number" then
			v15 = p14
			v16 = v15
			v17 = v16
			local v18 = v15
			v15 = v17
			v18 = v16
			v16 = v15
			v18 = v17
		else
			local v19 = p14.All or 0
			local v20 = p14.X or v19
			local v21 = p14.Y or v19
			v17 = p14.Left or v20
			v16 = p14.Right or v20
			v15 = p14.Top or v21
			p14 = p14.Bottom or v21
		end
		local v22 = Instance.new("UIPadding")
		v22.Parent = p13
		v22.PaddingLeft = UDim.new(0, v17)
		v22.PaddingRight = UDim.new(0, v16)
		v22.PaddingTop = UDim.new(0, v15)
		v22.PaddingBottom = UDim.new(0, p14)
	end,
	["List"] = function(p23, p24) -- name: addList
		-- upvalues: (copy) v_u_3, (copy) v_u_4
		local v25 = Instance.new("UIListLayout")
		v25.Parent = p23
		v25.SortOrder = Enum.SortOrder.LayoutOrder
		local v26
		if p24.Dir == "Horizontal" then
			v26 = Enum.FillDirection.Horizontal
		else
			v26 = Enum.FillDirection.Vertical
		end
		v25.FillDirection = v26
		v25.Padding = UDim.new(0, p24.Gap or 0)
		v25.HorizontalAlignment = v_u_3[p24.HAlign or "Left"]
		v25.VerticalAlignment = v_u_4[p24.VAlign or "Top"]
		v25.Wraps = p24.Wrap == true
	end,
	["Gradient"] = function(p27, p28) -- name: addGradient
		local v29 = Instance.new("UIGradient")
		v29.Parent = p27
		v29.Color = p28.Colors
		if p28.Transparency then
			v29.Transparency = p28.Transparency
		end
		v29.Rotation = p28.Rotation or 0
	end,
	["Limit"] = function(p30, p31) -- name: addLimit
		local v32 = Instance.new("UISizeConstraint")
		v32.Parent = p30
		if p31.Min then
			v32.MinSize = p31.Min
		end
		if p31.Max then
			v32.MaxSize = p31.Max
		end
	end,
	["Aspect"] = function(p33, p34) -- name: Aspect
		local v35 = Instance.new("UIAspectRatioConstraint")
		v35.Parent = p33
		v35.AspectRatio = p34
	end
}
local v_u_37 = {
	["Role"] = true,
	["Parent"] = true,
	["Events"] = true
}
local function v_u_41(p38, p39) -- name: applyDefaults
	-- upvalues: (copy) v_u_1
	if p38:IsA("GuiObject") then
		p38.BorderSizePixel = 0
		if p39.BackgroundColor3 == nil and p39.BackgroundTransparency == nil then
			p38.BackgroundTransparency = 1
		end
		if p38:IsA("TextLabel") or p38:IsA("TextButton") then
			local v40 = v_u_1.Text[p39.Role or "Body"]
			p38.Text = ""
			p38.FontFace = v40.font
			p38.TextSize = v40.size
			p38.TextColor3 = v40.color
			p38.RichText = false
			if p38:IsA("TextButton") then
				p38.AutoButtonColor = false
			end
		end
	end
end
function v_u_2.new(p42, p43, p44) -- name: new
	-- upvalues: (copy) v_u_41, (copy) v_u_37, (copy) v_u_36
	local v45 = Instance.new(p42)
	local v46 = p43 or {}
	v_u_41(v45, v46)
	for v47, v48 in v46 do
		if v_u_37[v47] ~= nil or (v_u_36[v47] ~= nil or v48 == nil) then
			continue
		end
		v45[v47] = v48
	end
	for v49, v50 in v_u_36 do
		local v51 = v46[v49]
		if v51 == nil then
			continue
		end
		v50(v45, v51)
	end
	if v46.Corner ~= nil then
		local v52 = v46.Stroke
		local v53 = type(v52) == "table" and v45:FindFirstChildOfClass("UIStroke")
		if v53 then
			v53.LineJoinMode = v46.Stroke.Join or Enum.LineJoinMode.Round
		end
	end
	if p44 then
		for _, v54 in p44 do
			if typeof(v54) ~= "Instance" then
				continue
			end
			v54.Parent = v45
		end
	end
	local v55 = v46.Events
	if v55 then
		for v56, v57 in v55 do
			v45[v56]:Connect(v57)
		end
	end
	v45.Parent = v46.Parent
	return v45
end
function v_u_2.frame(p58, p59) -- name: frame
	-- upvalues: (copy) v_u_2
	return v_u_2.new("Frame", p58, p59)
end
function v_u_2.label(p60, p61) -- name: label
	-- upvalues: (copy) v_u_2
	return v_u_2.new("TextLabel", p60, p61)
end
function v_u_2.button(p62, p63) -- name: button
	-- upvalues: (copy) v_u_2
	return v_u_2.new("TextButton", p62, p63)
end
function v_u_2.canvas(p64, p65) -- name: canvas
	-- upvalues: (copy) v_u_2
	return v_u_2.new("CanvasGroup", p64, p65)
end
function v_u_2.scroll(p66, p67) -- name: scroll
	-- upvalues: (copy) v_u_2
	return v_u_2.new("ScrollingFrame", p66, p67)
end
function v_u_2.image(p68, p69) -- name: image
	-- upvalues: (copy) v_u_2
	return v_u_2.new("ImageLabel", p68, p69)
end
return v_u_2