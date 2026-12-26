local v_u_1 = game:GetService("TweenService")
local v_u_2 = require(script.Parent.Create)
local v_u_3 = require(script.Parent.Theme)
local v4 = {}
local v_u_5 = NumberSequence.new({
	NumberSequenceKeypoint.new(0, 1),
	NumberSequenceKeypoint.new(0.5, 1),
	NumberSequenceKeypoint.new(0.5001, 0),
	NumberSequenceKeypoint.new(1, 0)
})
local v_u_6 = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local function v_u_15(p7, p8, p9, p10, p11, p12) -- name: circle
	-- upvalues: (copy) v_u_2
	local v13 = v_u_2.frame({
		["Name"] = p8,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.new(1, (p10 + p9) * -2, 1, (p10 + p9) * -2),
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = p7
	})
	local v14 = Instance.new("UIStroke")
	v14.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v14.Thickness = p9
	v14.Color = p11
	v14.Transparency = p12
	v14.Parent = v13
	return v14
end
local function v_u_24(p16, p17, p18, p19, p20) -- name: half
	-- upvalues: (copy) v_u_2, (copy) v_u_15, (copy) v_u_5
	local v21 = v_u_2.frame({
		["Name"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["ClipsDescendants"] = true,
		["Parent"] = nil,
		["Name"] = ("Half%*"):format(p17),
		["Size"] = UDim2.fromScale(0.5, 1),
		["Position"] = UDim2.fromScale(p17 == "Right" and 0.5 or 0, 0),
		["Parent"] = p16
	})
	local v22 = v_u_15(v_u_2.frame({
		["Name"] = "Holder",
		["Size"] = nil,
		["Position"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(2, 1),
		["Position"] = UDim2.fromScale(p17 == "Right" and -1 or 0, 0),
		["Parent"] = v21
	}), "Fill", p18, p19, p20, 0)
	local v23 = Instance.new("UIGradient")
	v23.Transparency = v_u_5
	v23.Parent = v22
	return v23, v22
end
function v4.new(p25, p26) -- name: new
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_15, (copy) v_u_24, (copy) v_u_1, (copy) v_u_6
	local v27 = p26 or {}
	local v28 = v27.thickness or 4
	local v29 = v27.color or v_u_3.Color.Ember
	local v_u_30 = v_u_2.frame({
		["Name"] = "Ring",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Aspect"] = 1,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = p25
	})
	local v_u_31 = Instance.new("UIScale")
	v_u_31.Parent = v_u_30
	if v27.disc == true then
		v_u_2.frame({
			["Name"] = "Disc",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0.55,
			["Corner"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = v_u_3.Color.Soot,
			["Corner"] = UDim.new(0.5, 0),
			["Parent"] = v_u_30
		})
	end
	v_u_15(v_u_30, "Outline", v28 + 3, 0, v_u_3.Color.Soot, 0.45)
	local v_u_32 = v_u_15(v_u_30, "Track", v28, 1.5, v_u_3.Color.Bone, 0.72)
	local v33 = v_u_2.frame({
		["Name"] = "Sweep",
		["Size"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v_u_30
	})
	local v_u_34, v_u_35 = v_u_24(v33, "Right", v28, 1.5, v29)
	local v_u_36, v_u_37 = v_u_24(v33, "Left", v28, 1.5, v29)
	local v_u_38 = v_u_2.frame({
		["Name"] = "Head",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["Corner"] = nil,
		["Visible"] = false,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v28 + 2, v28 + 2),
		["BackgroundColor3"] = v_u_3.Color.Bone,
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = v_u_30
	}, { v_u_2.new("UIStroke", {
			["Color"] = nil,
			["Thickness"] = 1.5,
			["Transparency"] = 0.1,
			["Color"] = v29
		}) })
	local v_u_39 = v_u_38:FindFirstChildOfClass("UIStroke")
	local v_u_40
	if v27.label == false then
		v_u_40 = nil
	else
		v_u_40 = v_u_2.label({
			["Name"] = "Label",
			["Role"] = "Label",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["TextXAlignment"] = nil,
			["TextSize"] = 16,
			["Text"] = "",
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.new(0.5, 0, 1, v_u_3.Space.Xs),
			["Size"] = UDim2.fromOffset(280, 20),
			["TextXAlignment"] = Enum.TextXAlignment.Center,
			["Parent"] = v_u_30
		}, { v_u_2.new("UIStroke", {
				["Color"] = nil,
				["Thickness"] = 1.5,
				["Transparency"] = 0.3,
				["Color"] = v_u_3.Color.Soot
			}) })
	end
	local v_u_41 = 1.5 + v28 / 2
	local v_u_42 = nil
	local v_u_43 = -1
	local function v55(p44, p45) -- name: set
		-- upvalues: (ref) v_u_43, (copy) v_u_34, (copy) v_u_36, (copy) v_u_35, (copy) v_u_37, (copy) v_u_38, (copy) v_u_41, (copy) v_u_32, (ref) v_u_40
		local v46 = p44 ~= p44 and 0 or p44
		local v47 = math.clamp(v46, 0, 1)
		if v47 ~= v_u_43 then
			v_u_43 = v47
			v_u_34.Rotation = math.min(v47, 0.5) * 360 - 180
			local v48 = v_u_36
			local v49 = v47 - 0.5
			v48.Rotation = math.max(v49, 0) * 360
			v_u_35.Enabled = v47 > 0
			v_u_37.Enabled = v47 > 0.5
			local v50 = v47 * 2 * 3.141592653589793
			local v51 = math.sin(v50)
			local v52 = math.cos(v50)
			v_u_38.Position = UDim2.new(v51 * 0.5 + 0.5, -v_u_41 * v51, 0.5 - v52 * 0.5, v_u_41 * v52)
			local v53 = v_u_38
			local v54
			if v47 > 0.02 then
				v54 = v47 < 1
			else
				v54 = false
			end
			v53.Visible = v54
			v_u_32.Transparency = v47 >= 1 and 1 or 0.72
		end
		if p45 ~= nil and v_u_40 then
			v_u_40.Text = string.upper(p45)
		end
	end
	local v_u_56
	if v_u_43 == 0 then
		v_u_56 = v_u_43
	else
		v_u_43 = 0
		v_u_34.Rotation = -180
		v_u_36.Rotation = 0
		v_u_35.Enabled = false
		v_u_37.Enabled = false
		v_u_38.Position = UDim2.new(0.5, -v_u_41 * 0, 0, v_u_41 * 1)
		v_u_38.Visible = false
		v_u_32.Transparency = 0.72
		v_u_56 = v_u_43
	end
	if v_u_40 then
		v_u_40.Text = string.upper("")
	end
	return {
		["frame"] = v_u_30,
		["set"] = v55,
		["setColor"] = function(p57) -- name: setColor
			-- upvalues: (copy) v_u_35, (copy) v_u_37, (copy) v_u_39
			v_u_35.Color = p57
			v_u_37.Color = p57
			v_u_39.Color = p57
		end,
		["complete"] = function() -- name: complete
			-- upvalues: (ref) v_u_56, (copy) v_u_34, (copy) v_u_36, (copy) v_u_35, (copy) v_u_37, (copy) v_u_38, (copy) v_u_41, (copy) v_u_32, (ref) v_u_42, (copy) v_u_31, (ref) v_u_1, (ref) v_u_6
			if v_u_56 ~= 1 then
				v_u_56 = 1
				v_u_34.Rotation = 0
				v_u_36.Rotation = 180
				v_u_35.Enabled = true
				v_u_37.Enabled = true
				v_u_38.Position = UDim2.new(0.4999999999999999, -v_u_41 * -2.4492935982947064e-16, 0, v_u_41 * 1)
				v_u_38.Visible = false
				v_u_32.Transparency = 1
			end
			if v_u_42 then
				v_u_42:Cancel()
			end
			v_u_31.Scale = 1.18
			v_u_42 = v_u_1:Create(v_u_31, v_u_6, {
				["Scale"] = 1
			})
			v_u_42:Play()
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_42, (copy) v_u_30
			if v_u_42 then
				v_u_42:Cancel()
			end
			v_u_30:Destroy()
		end
	}
end
return v4