local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = require(v1.Shared.Config.Ui)
local v_u_4 = require(script.Parent.Create)
local v_u_5 = require(script.Parent.Halftone)
local v_u_6 = require(script.Parent.Motion)
local v_u_7 = require(script.Parent.Press)
local v_u_8 = require(script.Parent.Theme)
local v_u_9 = require(script.Parent.Parent.Input.Touches)
local v_u_10 = {}
local v11 = Color3.new(1, 1, 1)
local v_u_12 = nil
local v_u_13 = nil
local v_u_14 = 0
local v15 = v_u_8.Color.ScanCyan:Lerp(v_u_8.Color.ConstructInk, 0.45)
local v16 = v_u_8.Color.ClearGreen:Lerp(v_u_8.Color.Soot, 0.45)
local v_u_17 = {}
local v18 = {
	["rest"] = {
		["face"] = v_u_8.Color.Line:Lerp(v11, 0.07),
		["lip"] = v_u_8.Color.Soot,
		["line"] = v_u_8.Color.Ash,
		["text"] = v_u_8.Color.Bone
	},
	["hover"] = {
		["face"] = v_u_8.Color.Line:Lerp(v11, 0.16),
		["lip"] = v_u_8.Color.Soot,
		["line"] = v_u_8.Color.Ember,
		["text"] = v_u_8.Color.Bone
	},
	["press"] = {
		["face"] = v_u_8.Color.SootSoft,
		["lip"] = v_u_8.Color.Soot,
		["line"] = v_u_8.Color.Ember,
		["text"] = v_u_8.Color.Bone
	},
	["chosen"] = {
		["face"] = v_u_8.Color.Ember,
		["lip"] = v_u_8.Color.EmberDark,
		["line"] = v_u_8.Color.EmberDark,
		["text"] = v_u_8.Color.Soot
	},
	["off"] = {
		["face"] = v_u_8.Color.SootSoft,
		["lip"] = v_u_8.Color.SootSoft,
		["line"] = v_u_8.Color.Line,
		["text"] = v_u_8.Color.Ash
	}
}
v_u_17.Default = v18
local v19 = {
	["rest"] = {
		["face"] = v_u_8.Color.Ember,
		["lip"] = v_u_8.Color.EmberDark,
		["line"] = v_u_8.Color.EmberDark,
		["text"] = v_u_8.Color.Soot
	},
	["hover"] = {
		["face"] = v_u_8.Color.Ember:Lerp(v11, 0.18),
		["lip"] = v_u_8.Color.EmberDark,
		["line"] = v_u_8.Color.Bone,
		["text"] = v_u_8.Color.Soot
	},
	["press"] = {
		["face"] = v_u_8.Color.EmberDark,
		["lip"] = v_u_8.Color.EmberDark,
		["line"] = v_u_8.Color.Bone,
		["text"] = v_u_8.Color.Soot
	},
	["chosen"] = {
		["face"] = v_u_8.Color.Ember,
		["lip"] = v_u_8.Color.EmberDark,
		["line"] = v_u_8.Color.Bone,
		["text"] = v_u_8.Color.Soot
	},
	["off"] = {
		["face"] = v_u_8.Color.SootSoft,
		["lip"] = v_u_8.Color.SootSoft,
		["line"] = v_u_8.Color.Line,
		["text"] = v_u_8.Color.Ash
	}
}
v_u_17.Primary = v19
local v20 = {
	["rest"] = {
		["face"] = v_u_8.Color.ClearGreen,
		["lip"] = v16,
		["line"] = v16,
		["text"] = v_u_8.Color.Soot
	},
	["hover"] = {
		["face"] = v_u_8.Color.ClearGreen:Lerp(v11, 0.2),
		["lip"] = v16,
		["line"] = v_u_8.Color.Bone,
		["text"] = v_u_8.Color.Soot
	},
	["press"] = {
		["face"] = v16,
		["lip"] = v16,
		["line"] = v_u_8.Color.Bone,
		["text"] = v_u_8.Color.Soot
	},
	["chosen"] = {
		["face"] = v_u_8.Color.ClearGreen,
		["lip"] = v16,
		["line"] = v_u_8.Color.Bone,
		["text"] = v_u_8.Color.Soot
	},
	["off"] = {
		["face"] = v_u_8.Color.SootSoft,
		["lip"] = v_u_8.Color.SootSoft,
		["line"] = v_u_8.Color.Line,
		["text"] = v_u_8.Color.Ash
	}
}
v_u_17.Go = v20
local v21 = {
	["rest"] = {
		["face"] = v_u_8.Color.ScanCyan,
		["lip"] = v15,
		["line"] = v15,
		["text"] = v_u_8.Color.ConstructInk
	},
	["hover"] = {
		["face"] = v_u_8.Color.ScanCyan:Lerp(v11, 0.35),
		["lip"] = v15,
		["line"] = v_u_8.Color.ConstructWhite,
		["text"] = v_u_8.Color.ConstructInk
	},
	["press"] = {
		["face"] = v15,
		["lip"] = v15,
		["line"] = v_u_8.Color.ConstructWhite,
		["text"] = v_u_8.Color.ConstructInk
	},
	["chosen"] = {
		["face"] = v_u_8.Color.ScanCyan:Lerp(v11, 0.5),
		["lip"] = v15,
		["line"] = v_u_8.Color.ConstructWhite,
		["text"] = v_u_8.Color.ConstructInk
	},
	["off"] = {
		["face"] = v_u_8.Color.SootSoft,
		["lip"] = v_u_8.Color.SootSoft,
		["line"] = v_u_8.Color.Line,
		["text"] = v_u_8.Color.Ash
	}
}
v_u_17.Scan = v21
local v_u_22 = ColorSequence.new(v11, Color3.fromRGB(196, 196, 196))
local v_u_23 = ColorSequence.new(Color3.fromRGB(190, 190, 190), v11)
local v_u_24 = nil
local v_u_25 = {
	"Text",
	"FontFace",
	"TextSize",
	"TextColor3",
	"TextScaled",
	"TextWrapped",
	"TextTruncate",
	"TextXAlignment",
	"TextYAlignment",
	"RichText",
	"LineHeight",
	"TextStrokeColor3",
	"TextStrokeTransparency",
	"MaxVisibleGraphemes"
}
local function v_u_31(p_u_26) -- name: ink
	-- upvalues: (copy) v_u_25
	local v_u_27 = Instance.new("TextLabel")
	v_u_27.Name = "Ink"
	v_u_27.BackgroundTransparency = 1
	v_u_27.BorderSizePixel = 0
	v_u_27.Size = UDim2.fromScale(1, 1)
	v_u_27.ZIndex = 3
	v_u_27.Active = false
	for _, v_u_28 in v_u_25 do
		v_u_27[v_u_28] = p_u_26[v_u_28]
		p_u_26:GetPropertyChangedSignal(v_u_28):Connect(function()
			-- upvalues: (copy) v_u_27, (copy) v_u_28, (copy) p_u_26
			v_u_27[v_u_28] = p_u_26[v_u_28]
		end)
	end
	p_u_26.TextTransparency = 1
	p_u_26.ChildAdded:Connect(function(p_u_29) -- name: follow
		-- upvalues: (copy) p_u_26, (copy) v_u_27
		if p_u_29:IsA("UITextSizeConstraint") then
			local v_u_30 = Instance.new("UITextSizeConstraint")
			v_u_30.MaxTextSize = p_u_29.MaxTextSize
			v_u_30.MinTextSize = p_u_29.MinTextSize
			p_u_29.Changed:Connect(function() -- name: sync
				-- upvalues: (copy) v_u_30, (copy) p_u_29
				v_u_30.MaxTextSize = p_u_29.MaxTextSize
				v_u_30.MinTextSize = p_u_29.MinTextSize
			end)
			p_u_29.AncestryChanged:Connect(function()
				-- upvalues: (copy) p_u_29, (ref) p_u_26, (copy) v_u_30
				if p_u_29.Parent ~= p_u_26 then
					v_u_30:Destroy()
				end
			end)
			v_u_30.Parent = v_u_27
		end
	end)
	v_u_27.Parent = p_u_26
	return v_u_27
end
function v_u_10.focusRing() -- name: focusRing
	-- upvalues: (ref) v_u_24, (copy) v_u_4, (copy) v_u_8
	local v32 = v_u_24
	if v32 then
		return v32
	end
	local v33 = v_u_4.frame
	local v34 = {
		["Name"] = "FocusRing",
		["Size"] = nil,
		["Position"] = nil,
		["BackgroundTransparency"] = 1,
		["Corner"] = nil,
		["Stroke"] = nil,
		["Size"] = UDim2.new(1, 8, 1, 8),
		["Position"] = UDim2.fromOffset(-4, -4),
		["Corner"] = v_u_8.Size.Corner + 3,
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 3,
			["Color"] = v_u_8.Color.Ember
		}
	}
	local v35 = v33(v34)
	v_u_24 = v35
	return v35
end
function v_u_10.setSound(p36, p37) -- name: setSound
	-- upvalues: (ref) v_u_12, (ref) v_u_13
	v_u_12 = p36
	v_u_13 = p37
end
function v_u_10.hover() -- name: hover
	-- upvalues: (ref) v_u_12, (ref) v_u_14, (copy) v_u_2, (copy) v_u_3
	local v38 = v_u_12
	local v39 = os.clock()
	if v38 and (v39 - v_u_14 >= 0.08 and v_u_2:GetLastInputType() == Enum.UserInputType.MouseMovement) then
		v_u_14 = v39
		v38(v_u_3.sounds.hover, {
			["volume"] = 0.35
		})
	end
end
function v_u_10.press(p40) -- name: press
	-- upvalues: (ref) v_u_12, (ref) v_u_13, (copy) v_u_3
	local v41 = v_u_12
	local v42 = v_u_13
	if v41 == nil or v42 == nil then
		p40()
	else
		local v43 = v42()
		task.spawn(p40)
		if v42() <= v43 then
			v41(v_u_3.sounds.click, nil)
		end
	end
end
function v_u_10.new(p44, p45, p_u_46, p_u_47) -- name: new
	-- upvalues: (copy) v_u_17, (copy) v_u_4, (copy) v_u_8, (copy) v_u_10, (copy) v_u_22, (copy) v_u_5, (copy) v_u_31, (copy) v_u_23, (copy) v_u_6, (copy) v_u_7, (copy) v_u_9
	local v_u_48 = p_u_47 and (p_u_47.style or "Default") or "Default"
	local v_u_49 = v_u_17[v_u_48]
	local v_u_50 = true
	local v_u_51 = false
	local v_u_52 = false
	local v_u_53 = false
	local v_u_54 = v_u_4.button({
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
		["Size"] = UDim2.fromOffset(160, v_u_8.Size.Target),
		["BackgroundColor3"] = v_u_49.rest.face,
		["Corner"] = v_u_8.Size.Corner + 1,
		["Stroke"] = {
			["Color"] = v_u_49.rest.line,
			["Thickness"] = v_u_8.Size.Hairline,
			["Mode"] = Enum.ApplyStrokeMode.Border
		},
		["Text"] = string.upper(p45),
		["TextColor3"] = v_u_49.rest.text,
		["TextXAlignment"] = Enum.TextXAlignment.Center,
		["TextYAlignment"] = Enum.TextYAlignment.Center,
		["TextTruncate"] = Enum.TextTruncate.AtEnd,
		["SelectionImageObject"] = v_u_10.focusRing(),
		["Parent"] = p44
	})
	local v_u_55 = v_u_54:FindFirstChildOfClass("UIStroke")
	local v_u_56 = Instance.new("UIGradient")
	v_u_56.Rotation = 90
	v_u_56.Color = v_u_22
	v_u_56.Parent = v_u_54
	local v_u_57 = Instance.new("UIPadding")
	v_u_57.PaddingLeft = UDim.new(0, v_u_8.Space.Sm)
	v_u_57.PaddingRight = UDim.new(0, v_u_8.Space.Sm)
	v_u_57.PaddingBottom = UDim.new(0, 4)
	v_u_57.Parent = v_u_54
	local v_u_58 = v_u_4.frame({
		["Name"] = "Lip",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0, 1),
		["Position"] = UDim2.new(0, -v_u_8.Space.Sm, 1, 4),
		["Size"] = UDim2.new(1, v_u_8.Space.Sm * 2, 0, 4),
		["BackgroundColor3"] = v_u_49.rest.lip,
		["Corner"] = v_u_8.Size.Corner,
		["Parent"] = v_u_54
	})
	local v59 = Instance.new("UIScale")
	v59.Parent = v_u_54
	local v_u_60 = 0
	local v61
	if p_u_47 then
		v61 = p_u_47.dots
	else
		v61 = p_u_47
	end
	local v62 = v61 ~= nil and true or v_u_5.kit("Button")
	local v63 = {
		["preset"] = "Key",
		["color"] = nil,
		["corner"] = nil,
		["color"] = v_u_49.rest.lip,
		["corner"] = v_u_8.Size.Corner + 1
	}
	if v61 then
		for v64, v65 in v61 do
			v63[v64] = v65
		end
	end
	function v63.onLayout(p66)
		-- upvalues: (ref) v_u_60, (copy) v_u_56, (ref) v_u_50
		v_u_60 = p66
		local v67 = v_u_56
		local v68
		if p66 == 0 then
			v68 = v_u_50
		else
			v68 = false
		end
		v67.Enabled = v68
	end
	local v_u_69
	if v62 then
		v_u_69 = v_u_5.mount(v_u_54, v63)
		v_u_69.root.Position = UDim2.fromOffset(-v_u_8.Space.Sm, 0)
		v_u_69.root.Size = UDim2.new(1, v_u_8.Space.Sm * 2, 1, 0)
		v_u_31(v_u_54)
	else
		v_u_69 = nil
	end
	local v_u_70 = false
	local function v_u_80() -- name: paint
		-- upvalues: (copy) v_u_49, (ref) v_u_50, (ref) v_u_53, (ref) v_u_51, (ref) v_u_52, (copy) v_u_58, (copy) v_u_56, (ref) v_u_23, (ref) v_u_22, (ref) v_u_60, (ref) v_u_69, (copy) v_u_48, (ref) v_u_8, (ref) v_u_70, (copy) v_u_57, (copy) v_u_54, (ref) v_u_6, (copy) v_u_55
		local v71 = v_u_49.rest
		if v_u_50 then
			if v_u_53 then
				v71 = v_u_49.press
			elseif v_u_51 then
				v71 = v_u_49.chosen
			elseif v_u_52 then
				v71 = v_u_49.hover
			end
		else
			v71 = v_u_49.off
		end
		local v72 = v_u_50
		if v72 then
			v72 = v_u_53
		end
		local v73 = not v_u_50
		local v74 = v_u_58
		local v75 = not v72
		if v75 then
			v75 = not v73
		end
		v74.Visible = v75
		v_u_58.BackgroundColor3 = v71.lip
		local v76 = v_u_56
		local v77
		if v72 then
			v77 = v_u_23
		else
			v77 = v_u_22
		end
		v76.Color = v77
		local v78 = v_u_56
		local v79 = not v73
		if v79 then
			v79 = v_u_60 == 0
		end
		v78.Enabled = v79
		if v_u_69 then
			v_u_69.setVisible(not v73)
			v_u_69.setColor(v71.lip, v_u_48 == "Default" and not v_u_51 and 0.35 or v_u_8.Dots.Key.transparency)
			if v72 ~= v_u_70 then
				v_u_70 = v72
				v_u_69.set({
					["direction"] = v72 and 270 or 90
				})
			end
		end
		v_u_57.PaddingTop = UDim.new(0, v72 and 4 or 0)
		v_u_57.PaddingBottom = UDim.new(0, v72 and 0 or 4)
		v_u_54.BackgroundTransparency = v73 and 0.25 or 0
		v_u_6.to(v_u_54, v_u_8.Motion.Snap, {
			["BackgroundColor3"] = v71.face,
			["TextColor3"] = v71.text
		})
		v_u_6.to(v_u_55, v_u_8.Motion.Snap, {
			["Color"] = v71.line
		})
		v_u_55.Thickness = v_u_52 and v_u_50 and 2 or v_u_8.Size.Hairline
	end
	v_u_54.MouseEnter:Connect(function()
		-- upvalues: (ref) v_u_52, (copy) v_u_80, (ref) v_u_50, (ref) v_u_10
		v_u_52 = true
		v_u_80()
		if v_u_50 then
			v_u_10.hover()
		end
	end)
	v_u_54.MouseLeave:Connect(function()
		-- upvalues: (ref) v_u_52, (copy) v_u_80
		v_u_52 = false
		v_u_80()
	end)
	v_u_54.SelectionGained:Connect(function()
		-- upvalues: (ref) v_u_52, (copy) v_u_80
		v_u_52 = true
		v_u_80()
	end)
	v_u_54.SelectionLost:Connect(function()
		-- upvalues: (ref) v_u_52, (copy) v_u_80
		v_u_52 = false
		v_u_80()
	end)
	local function v85() -- name: give
		-- upvalues: (copy) v_u_54, (ref) v_u_7
		local v81 = v_u_54.Parent
		if v81 and v81:FindFirstChildWhichIsA("UIGridStyleLayout") then
			return 1
		end
		local v82 = v_u_7.Held.Button
		local v83 = v_u_54.AbsoluteSize.X
		local v84 = 1 - 10 / math.max(v83, 1)
		return math.max(v82, v84)
	end
	v_u_7.bind(v_u_54, v59, v85, function(p86)
		-- upvalues: (ref) v_u_53, (ref) v_u_50, (copy) v_u_80
		if p86 then
			p86 = v_u_50
		end
		v_u_53 = p86
		v_u_80()
	end)
	v_u_9.activated(v_u_54, function()
		-- upvalues: (ref) v_u_50, (copy) p_u_47, (copy) p_u_46, (ref) v_u_10
		if v_u_50 then
			if p_u_47 and p_u_47.silent then
				p_u_46()
			else
				v_u_10.press(p_u_46)
			end
		else
			return
		end
	end)
	v_u_80()
	return {
		["frame"] = v_u_54,
		["button"] = v_u_54,
		["setLabel"] = function(p87) -- name: setLabel
			-- upvalues: (copy) v_u_54
			v_u_54.Text = string.upper(p87)
		end,
		["setEnabled"] = function(p88) -- name: setEnabled
			-- upvalues: (ref) v_u_50, (copy) v_u_54, (ref) v_u_53, (copy) v_u_80
			if v_u_50 ~= p88 then
				v_u_50 = p88
				v_u_54.Active = p88
				v_u_53 = false
				v_u_80()
			end
		end,
		["setSelected"] = function(p89) -- name: setSelected
			-- upvalues: (ref) v_u_51, (copy) v_u_80
			if v_u_51 ~= p89 then
				v_u_51 = p89
				v_u_80()
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_54
			v_u_54:Destroy()
		end
	}
end
return v_u_10