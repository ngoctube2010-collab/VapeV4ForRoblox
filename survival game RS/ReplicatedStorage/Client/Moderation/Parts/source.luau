local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("GuiService")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("TweenService")
local v_u_5 = game:GetService("UserInputService")
local v6 = require(v3.Shared.Config.Moderation)
require(v3.Shared.Logic.ModLayout)
local v_u_7 = require(v3.Shared.Util.Trove)
local v_u_8 = require(v3.Client.UI.Button)
local v_u_9 = require(v3.Client.Cards.ChatHold)
local v_u_10 = require(v3.Client.UI.Create)
local v_u_11 = require(v3.Client.UI.Motion)
local v_u_12 = require(v3.Client.UI.Panel)
local v_u_13 = require(v3.Client.UI.Scale)
local v_u_14 = require(v3.Client.UI.Screen)
local v_u_15 = require(v3.Client.UI.Theme)
local v_u_16 = require(v3.Client.Input.Touches)
local v17 = {}
local v_u_18 = v6.ui
local v_u_19 = Color3.new(0, 0, 0)
local v_u_20 = Color3.new(1, 1, 1)
local v_u_21 = ColorSequence.new(v_u_20, Color3.fromRGB(196, 196, 196))
local v_u_22 = ColorSequence.new(Color3.fromRGB(190, 190, 190), v_u_20)
local v_u_23 = Vector2.new(0, 24)
function v17.screen() -- name: screen
	-- upvalues: (copy) v_u_13, (copy) v_u_15
	local v24 = v_u_13.canvas()
	local v25 = v_u_13.insets()
	local v26 = v_u_15.Space.Edge
	return {
		["safeW"] = v24.X - v25.left - v25.right - 2 * v26,
		["safeH"] = v24.Y - v25.top - v25.bottom - 2 * v26,
		["scale"] = v_u_13.get(),
		["touch"] = v_u_13.isTouch()
	}
end
local v_u_27 = 0
function v17.modal(p28, p29, p30, p_u_31) -- name: modal
	-- upvalues: (copy) v_u_14, (copy) v_u_7, (copy) v_u_10, (copy) v_u_16, (ref) v_u_27, (copy) v_u_1, (copy) v_u_13, (copy) v_u_2, (copy) v_u_9
	local v32 = v_u_14.layer("Overlay")
	local v33 = v_u_7.new()
	local v_u_34 = v_u_10.frame({
		["Name"] = p28,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = p29,
		["Parent"] = v32.root
	})
	v33:Add(v_u_34)
	local v35 = v_u_10.button({
		["Name"] = "Dim",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["ZIndex"] = 1,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = p30.color,
		["BackgroundTransparency"] = p30.alpha,
		["Parent"] = v_u_34
	})
	v35.Modal = true
	if p_u_31 then
		v33:Add(v_u_16.activated(v35, p_u_31))
		v_u_27 = v_u_27 + 1
		local v_u_36 = ("SgModeration%*"):format(v_u_27)
		v_u_1:BindAction(v_u_36, function(_, p37)
			-- upvalues: (copy) p_u_31
			if p37 ~= Enum.UserInputState.Begin then
				return Enum.ContextActionResult.Pass
			end
			p_u_31()
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.ButtonB)
		v33:Add(function()
			-- upvalues: (ref) v_u_1, (copy) v_u_36
			v_u_1:UnbindAction(v_u_36)
		end)
	end
	local v38 = v_u_10.frame({
		["Name"] = "Safe",
		["Size"] = nil,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v_u_34
	})
	v_u_13.padding().Parent = v38
	v33:Add(function()
		-- upvalues: (ref) v_u_2, (copy) v_u_34
		local v39 = v_u_2.SelectedObject
		if v39 and v39:IsDescendantOf(v_u_34) then
			local function v40()
				-- upvalues: (ref) v_u_2
				v_u_2.SelectedObject = nil
			end
			pcall(v40)
		end
	end)
	v_u_9.hide(v_u_34)
	v33:Add(function()
		-- upvalues: (ref) v_u_9, (copy) v_u_34
		v_u_9.release(v_u_34)
	end)
	return {
		["trove"] = v33,
		["root"] = v_u_34,
		["safe"] = v38,
		["dim"] = v35
	}
end
local function v_u_45() -- name: gamepad
	-- upvalues: (copy) v_u_5
	local function v41()
		-- upvalues: (ref) v_u_5
		return v_u_5:GetLastInputType()
	end
	local v42, v43 = pcall(v41)
	if v42 and string.find(v43.Name, "Gamepad", 1, true) then
		return true
	end
	local v44 = v_u_5.GamepadEnabled and not v_u_5.TouchEnabled
	if v44 then
		v44 = not v_u_5.MouseEnabled
	end
	return v44
end
function v17.focus(p46, p47) -- name: focus
	-- upvalues: (copy) v_u_45, (copy) v_u_2
	if v_u_45() and p46.root.Parent ~= nil then
		local v48 = v_u_2.SelectedObject
		if not (v48 and v48:IsDescendantOf(p46.root)) then
			if not (p47 and p47:IsDescendantOf(p46.root)) then
				p47 = nil
			end
			if p47 == nil then
				for _, v49 in p46.safe:GetDescendants() do
					if not v49:IsA("GuiButton") or (v49.Name == "Close" or not (v49.Selectable and (v49.Visible and v49.Active))) then
						continue
					end
					p47 = v49
				end
			end
			if p47 then
				v_u_2.SelectedObject = p47
			end
		end
	else
		return
	end
end
function v17.sheet(p50, p51, p52) -- name: sheet
	-- upvalues: (copy) v_u_10, (copy) v_u_12, (copy) v_u_18, (copy) v_u_15
	local v53 = UDim2.fromOffset(p51.x, p51.y)
	local v54 = v_u_10.canvas({
		["Name"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Parent"] = nil,
		["Name"] = p52,
		["Position"] = v53,
		["Size"] = UDim2.fromOffset(p51.w, p51.h),
		["Parent"] = p50.safe
	})
	local v55 = Instance.new("UIScale")
	v55.Scale = p51.k
	v55.Parent = v54
	local v56 = v_u_12.new({
		["Name"] = "Panel",
		["Size"] = nil,
		["Transparency"] = nil,
		["Cut"] = "None",
		["Accent"] = nil,
		["AccentSide"] = "Top",
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Transparency"] = v_u_18.panelAlpha,
		["Accent"] = v_u_15.Color.Ember,
		["Parent"] = v54
	})
	v56.Active = true
	v_u_10.button({
		["Name"] = "Catch",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["ZIndex"] = 1,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v56
	})
	return {
		["group"] = v54,
		["scale"] = v55,
		["panel"] = v56,
		["home"] = v53
	}
end
function v17.appear(p57) -- name: appear
	-- upvalues: (copy) v_u_11, (copy) v_u_23, (copy) v_u_4, (copy) v_u_18
	if v_u_11.enabled() then
		v_u_11.slideIn(p57.group, p57.home, v_u_23, p57.group)
		return "slide"
	end
	p57.group.Position = p57.home
	p57.group.GroupTransparency = 1
	v_u_4:Create(p57.group, TweenInfo.new(v_u_18.fadeS), {
		["GroupTransparency"] = 0
	}):Play()
	return "fade"
end
function v17.place(p58, p59) -- name: place
	p58.Position = UDim2.fromOffset(p59.x, p59.y)
	p58.Size = UDim2.fromOffset(p59.w, p59.h)
end
function v17.label(p60, p61, p62, p63, p64, p65, p66, p67) -- name: label
	-- upvalues: (copy) v_u_10, (copy) v_u_15
	return v_u_10.label({
		["Name"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Role"] = nil,
		["Text"] = nil,
		["TextSize"] = nil,
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["TextTruncate"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["Name"] = p61,
		["Position"] = UDim2.fromOffset(p62.x, p62.y),
		["Size"] = UDim2.fromOffset(p62.w, p62.h),
		["Role"] = p64,
		["Text"] = p63,
		["TextSize"] = p65,
		["TextColor3"] = p66 or v_u_15.Text[p64].color,
		["TextXAlignment"] = p67 or Enum.TextXAlignment.Left,
		["TextTruncate"] = Enum.TextTruncate.AtEnd,
		["Parent"] = p60
	})
end
local function v_u_108(p68, p69, p_u_70, p_u_71) -- name: tinted
	-- upvalues: (copy) v_u_15, (copy) v_u_19, (copy) v_u_10, (copy) v_u_8, (copy) v_u_21, (copy) v_u_20, (copy) v_u_22, (copy) v_u_11, (copy) v_u_16
	local v72 = p_u_71.R
	local v73 = p_u_71.G
	local v74 = p_u_71.B
	local v_u_75
	if 0.2126 * v72 + 0.7152 * v73 + 0.0722 * v74 > 0.55 then
		v_u_75 = v_u_15.Color.Soot
	else
		v_u_75 = v_u_15.Color.Bone
	end
	local v_u_76 = p_u_71:Lerp(v_u_19, 0.4)
	local v_u_77 = true
	local v_u_78 = false
	local v_u_79 = false
	local v_u_80 = false
	local v81 = v_u_10.button
	local v82 = {
		["Name"] = "Button",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["AutoButtonColor"] = false,
		["Corner"] = nil,
		["Stroke"] = nil,
		["Text"] = nil,
		["Role"] = "Label",
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["TextYAlignment"] = nil,
		["TextTruncate"] = nil,
		["Selectable"] = true,
		["SelectionImageObject"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(160, v_u_15.Size.Target),
		["BackgroundColor3"] = p_u_71,
		["Corner"] = v_u_15.Size.Corner + 1,
		["Stroke"] = {
			["Color"] = v_u_76,
			["Thickness"] = v_u_15.Size.Hairline,
			["Mode"] = Enum.ApplyStrokeMode.Border
		},
		["Text"] = string.upper(p69),
		["TextColor3"] = v_u_75,
		["TextXAlignment"] = Enum.TextXAlignment.Center,
		["TextYAlignment"] = Enum.TextYAlignment.Center,
		["TextTruncate"] = Enum.TextTruncate.AtEnd,
		["SelectionImageObject"] = v_u_8.focusRing(),
		["Parent"] = p68
	}
	local v_u_83 = v81(v82)
	local v_u_84 = v_u_83:FindFirstChildOfClass("UIStroke")
	local v_u_85 = Instance.new("UIGradient")
	v_u_85.Rotation = 90
	v_u_85.Color = v_u_21
	v_u_85.Parent = v_u_83
	local v_u_86 = Instance.new("UIPadding")
	v_u_86.PaddingLeft = UDim.new(0, v_u_15.Space.Sm)
	v_u_86.PaddingRight = UDim.new(0, v_u_15.Space.Sm)
	v_u_86.PaddingBottom = UDim.new(0, 4)
	v_u_86.Parent = v_u_83
	local v_u_87 = v_u_10.frame({
		["Name"] = "Lip",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0, 1),
		["Position"] = UDim2.new(0, -v_u_15.Space.Sm, 1, 4),
		["Size"] = UDim2.new(1, v_u_15.Space.Sm * 2, 0, 4),
		["BackgroundColor3"] = v_u_76,
		["Corner"] = v_u_15.Size.Corner,
		["Parent"] = v_u_83
	})
	local v_u_88 = Instance.new("UIScale")
	v_u_88.Parent = v_u_83
	local function v_u_102() -- name: paint
		-- upvalues: (ref) v_u_77, (ref) v_u_79, (ref) v_u_15, (copy) v_u_76, (ref) v_u_78, (ref) v_u_80, (copy) p_u_71, (ref) v_u_20, (copy) v_u_87, (copy) v_u_85, (ref) v_u_22, (ref) v_u_21, (copy) v_u_86, (ref) v_u_11, (copy) v_u_83, (copy) v_u_75, (copy) v_u_84
		local v89 = v_u_77
		if v89 then
			v89 = v_u_79
		end
		local v90
		if v_u_77 then
			if v89 then
				v90 = v_u_76
			elseif v_u_78 or v_u_80 then
				v90 = p_u_71:Lerp(v_u_20, 0.16)
			else
				v90 = p_u_71
			end
		else
			v90 = v_u_15.Color.SootSoft
		end
		local v91 = v_u_87
		local v92 = v_u_77
		if v92 then
			v92 = not v89
		end
		v91.Visible = v92
		local v93 = v_u_85
		local v94
		if v89 then
			v94 = v_u_22
		else
			v94 = v_u_21
		end
		v93.Color = v94
		v_u_85.Enabled = v_u_77
		v_u_86.PaddingTop = UDim.new(0, v89 and 4 or 0)
		v_u_86.PaddingBottom = UDim.new(0, v89 and 0 or 4)
		local v95 = v_u_11.to
		local v96 = v_u_83
		local v97 = v_u_15.Motion.Snap
		local v98 = {
			["BackgroundColor3"] = v90
		}
		local v99
		if v_u_77 then
			v99 = v_u_75
		else
			v99 = v_u_15.Color.Ash
		end
		v98.TextColor3 = v99
		v95(v96, v97, v98)
		local v100 = v_u_84
		local v101
		if v_u_80 or v_u_78 and v_u_77 then
			v101 = v_u_15.Color.Bone
		else
			v101 = v_u_76
		end
		v100.Color = v101
		v_u_84.Thickness = v_u_78 and v_u_77 and 2 or v_u_15.Size.Hairline
	end
	v_u_83.MouseEnter:Connect(function()
		-- upvalues: (ref) v_u_78, (copy) v_u_102
		v_u_78 = true
		v_u_102()
	end)
	v_u_83.MouseLeave:Connect(function()
		-- upvalues: (ref) v_u_78, (ref) v_u_79, (copy) v_u_102
		v_u_78 = false
		v_u_79 = false
		v_u_102()
	end)
	v_u_83.SelectionGained:Connect(function()
		-- upvalues: (ref) v_u_78, (copy) v_u_102
		v_u_78 = true
		v_u_102()
	end)
	v_u_83.SelectionLost:Connect(function()
		-- upvalues: (ref) v_u_78, (ref) v_u_79, (copy) v_u_102
		v_u_78 = false
		v_u_79 = false
		v_u_102()
	end)
	v_u_83.InputBegan:Connect(function(p103)
		-- upvalues: (ref) v_u_77, (ref) v_u_79, (copy) v_u_102
		local v104 = p103.UserInputType
		if v_u_77 and (v104 == Enum.UserInputType.MouseButton1 or (v104 == Enum.UserInputType.Touch or p103.KeyCode == Enum.KeyCode.ButtonA)) then
			v_u_79 = true
			v_u_102()
		end
	end)
	v_u_83.InputEnded:Connect(function()
		-- upvalues: (ref) v_u_79, (copy) v_u_102
		if v_u_79 then
			v_u_79 = false
			v_u_102()
		end
	end)
	v_u_16.activated(v_u_83, function()
		-- upvalues: (ref) v_u_77, (ref) v_u_11, (copy) v_u_88, (ref) v_u_15, (copy) p_u_70
		if v_u_77 then
			v_u_11.pop(v_u_88, v_u_15.Motion.Overshoot * 0.98)
			p_u_70()
		end
	end)
	v_u_102()
	return {
		["frame"] = v_u_83,
		["button"] = v_u_83,
		["setLabel"] = function(p105) -- name: setLabel
			-- upvalues: (copy) v_u_83
			v_u_83.Text = string.upper(p105)
		end,
		["setEnabled"] = function(p106) -- name: setEnabled
			-- upvalues: (ref) v_u_77, (copy) v_u_83, (ref) v_u_79, (copy) v_u_102
			if v_u_77 ~= p106 then
				v_u_77 = p106
				v_u_83.Active = p106
				v_u_79 = false
				v_u_102()
			end
		end,
		["setSelected"] = function(p107) -- name: setSelected
			-- upvalues: (ref) v_u_80, (copy) v_u_102
			if v_u_80 ~= p107 then
				v_u_80 = p107
				v_u_102()
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_83
			v_u_83:Destroy()
		end
	}
end
function v17.key(p109, p110, p111, p112) -- name: key
	-- upvalues: (copy) v_u_8, (copy) v_u_108
	local v113
	if p112 == nil then
		v113 = v_u_8.new(p109, p110, p111)
	elseif p112 == "Primary" then
		v113 = v_u_8.new(p109, p110, p111, {
			["style"] = "Primary"
		})
	else
		v113 = v_u_108(p109, p110, p111, p112)
	end
	v113.button.ZIndex = 3
	return v113
end
return v17