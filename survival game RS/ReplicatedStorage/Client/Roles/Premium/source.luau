local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("TweenService")
local v_u_3 = require(v1.Shared.Config.RolesUi)
local v_u_4 = require(v1.Client.UI.Create)
local v_u_5 = require(v1.Client.UI.Motion)
local v_u_6 = require(v1.Client.UI.Theme)
local v_u_7 = require(script.Parent.Text)
local v_u_8 = {}
local v_u_9 = v_u_3.premium
v_u_8.gold = Color3.fromHex(v_u_9.gold)
v_u_8.goldLight = Color3.fromHex(v_u_9.goldLight)
v_u_8.goldDark = Color3.fromHex(v_u_9.goldDark)
local function v_u_11() -- name: goldGradient
	-- upvalues: (copy) v_u_8, (copy) v_u_9
	local v10 = Instance.new("UIGradient")
	v10.Name = "Gold"
	v10.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, v_u_8.goldLight), ColorSequenceKeypoint.new(0.45, v_u_8.gold), ColorSequenceKeypoint.new(1, v_u_8.goldDark) })
	v10.Rotation = v_u_9.strokeRotation
	return v10
end
function v_u_8.dress(p12, p_u_13) -- name: dress
	-- upvalues: (copy) v_u_8, (copy) v_u_9, (copy) v_u_11
	p12.BackgroundColor3 = p12.BackgroundColor3:Lerp(v_u_8.gold, v_u_9.face)
	local v_u_14 = v_u_11()
	v_u_14.Parent = p_u_13
	local function v16(p15) -- name: paint
		-- upvalues: (copy) v_u_14, (copy) p_u_13, (ref) v_u_9
		v_u_14.Enabled = not p15
		if not p15 then
			p_u_13.Color = Color3.new(1, 1, 1)
			p_u_13.Thickness = v_u_9.stroke
		end
	end
	v_u_14.Enabled = true
	p_u_13.Color = Color3.new(1, 1, 1)
	p_u_13.Thickness = v_u_9.stroke
	return {
		["equipped"] = v16,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_14
			v_u_14:Destroy()
		end
	}
end
function v_u_8.shine(p17, p18, p19) -- name: shine
	-- upvalues: (copy) v_u_4, (copy) v_u_9, (copy) v_u_5, (copy) v_u_2
	local v_u_20 = v_u_4.frame({
		["Name"] = "Shine",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["Corner"] = p18,
		["ZIndex"] = p17.ZIndex + 2,
		["Parent"] = p17
	})
	local v21 = p19 or v_u_9.shine
	local v22 = Instance.new("UIGradient")
	v22.Name = "Sweep"
	v22.Rotation = v21.rotation
	v22.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5 - v21.width, 1),
		NumberSequenceKeypoint.new(0.5, v21.alpha),
		NumberSequenceKeypoint.new(v21.width + 0.5, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
	v22.Offset = Vector2.new(-1, 0)
	v22.Parent = v_u_20
	local v_u_23 = nil
	if v_u_5.enabled() then
		v_u_23 = v_u_2:Create(v22, TweenInfo.new(v21.sweepS, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, v21.waitS), {
			["Offset"] = Vector2.new(1, 0)
		})
		v_u_23:Play()
	else
		v_u_20.Visible = false
	end
	return {
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_23, (copy) v_u_20
			local v24 = v_u_23
			v_u_23 = nil
			if v24 then
				v24:Cancel()
			end
			v_u_20:Destroy()
		end
	}
end
function v_u_8.tag(p25, p26, p27) -- name: tag
	-- upvalues: (copy) v_u_4, (copy) v_u_11, (copy) v_u_7, (copy) v_u_3, (copy) v_u_6
	local v28 = v_u_4.frame({
		["Name"] = "Premium",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 3,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(p26.x, p26.y),
		["Size"] = UDim2.fromOffset(p26.w, p26.h),
		["BackgroundColor3"] = Color3.new(1, 1, 1),
		["ZIndex"] = p25.ZIndex + 6,
		["Parent"] = p25
	})
	local v29 = v_u_11()
	v29.Rotation = 90
	v29.Parent = v28
	v_u_7.label({
		["Name"] = "Label",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v28,
		["Text"] = v_u_3.text.picker.premium,
		["Size"] = p27,
		["Color"] = v_u_6.Color.Soot,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v28.ZIndex + 1
	})
	return v28
end
return v_u_8