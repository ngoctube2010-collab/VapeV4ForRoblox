local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Ui)
local v_u_3 = require(script.Parent.Parent.Audio.Sfx)
local v_u_4 = require(script.Parent.MenuStack)
local v_u_5 = require(script.Parent.Motion)
local v6 = {}
local v_u_7 = {}
local v_u_8 = {}
local v_u_9 = false
local v_u_10 = nil
local function v_u_15(p_u_11, p12) -- name: restOf
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	local v13 = v_u_7[p_u_11]
	if v13 then
		return v13
	end
	local v14 = {
		["position"] = p_u_11.Position,
		["veil"] = not p12 and 0 or p12.BackgroundTransparency
	}
	v_u_7[p_u_11] = v14
	p_u_11.Destroying:Once(function()
		-- upvalues: (ref) v_u_7, (copy) p_u_11, (ref) v_u_8
		v_u_7[p_u_11] = nil
		v_u_8[p_u_11] = nil
	end)
	return v14
end
local function v_u_19(p16) -- name: letGo
	local v17 = p16:GetDescendants()
	table.insert(v17, p16)
	for _, v18 in v17 do
		if v18:IsA("TextBox") then
			v18.Active = false
			v18.TextEditable = false
			if not v18:IsFocused() then
				continue
			end
			v18:ReleaseFocus(false)
		elseif v18:IsA("GuiButton") then
			v18.Active = false
			v18.Interactable = false
			v18.Selectable = false
		else
			if not v18:IsA("ScrollingFrame") then
				continue
			end
			v18.Active = false
			v18.ScrollingEnabled = false
		end
	end
	p16.Active = false
end
local function v_u_21(p20) -- name: showing
	while p20 and p20:IsA("GuiObject") do
		if not p20.Visible then
			return false
		end
		p20 = p20.Parent
	end
	return true
end
function v6.stage(p22, p23) -- name: stage
	local v24 = Instance.new("Frame")
	v24.Name = "Stage"
	v24.AnchorPoint = Vector2.new(0.5, 0.5)
	v24.Position = UDim2.fromScale(0.5, 0.5)
	v24.Size = UDim2.fromScale(1, 1)
	v24.BackgroundTransparency = 1
	v24.BorderSizePixel = 0
	v24.ZIndex = p23 or 1
	local v25 = Instance.new("UIScale")
	v25.Parent = v24
	v24.Parent = p22
	return {
		["frame"] = v24,
		["scale"] = v25
	}
end
function v6.enter(p26, p27, p28, p29) -- name: enter
	-- upvalues: (ref) v_u_9, (copy) v_u_3, (ref) v_u_10, (copy) v_u_15, (copy) v_u_8, (copy) v_u_5
	v_u_9 = true
	task.defer(function()
		-- upvalues: (ref) v_u_9
		v_u_9 = false
	end)
	v_u_3.stop(v_u_10, 0)
	v_u_10 = nil
	local v30 = v_u_15(p26, p27)
	local v31 = next(v_u_8) ~= nil
	v_u_8[p26] = true
	if v_u_5.enabled() then
		v_u_5.set(p28, {
			["Scale"] = p29 * 0.92
		})
		v_u_5.to(p28, 0.2, {
			["Scale"] = p29
		}, Enum.EasingStyle.Back)
		v_u_5.set(p26, {
			["Position"] = v30.position + UDim2.fromOffset(0, 24)
		})
		v_u_5.to(p26, 0.18, {
			["Position"] = v30.position
		}, Enum.EasingStyle.Quint)
		if p27 and not v31 then
			v_u_5.set(p27, {
				["BackgroundTransparency"] = 1
			})
			v_u_5.to(p27, 0.15, {
				["BackgroundTransparency"] = v30.veil
			}, Enum.EasingStyle.Quad)
		end
	else
		v_u_5.set(p28, {
			["Scale"] = p29
		})
	end
end
function v6.exit(p32, p33, p34, p35, p_u_36) -- name: exit
	-- upvalues: (ref) v_u_9, (ref) v_u_10, (copy) v_u_3, (copy) v_u_2, (copy) v_u_8, (copy) v_u_4, (copy) v_u_5, (copy) v_u_21, (copy) v_u_19, (copy) v_u_15
	if not (v_u_9 or v_u_10) then
		v_u_10 = v_u_3.ui(v_u_2.sounds.close)
		task.defer(function()
			-- upvalues: (ref) v_u_10
			v_u_10 = nil
		end)
	end
	v_u_8[p32] = nil
	v_u_4.settle()
	local v_u_37 = false
	local function v38() -- name: finish
		-- upvalues: (ref) v_u_37, (copy) p_u_36
		if not v_u_37 then
			v_u_37 = true
			p_u_36()
		end
	end
	if not (v_u_5.enabled() and v_u_21(p32)) then
		if not v_u_37 then
			v_u_37 = true
			p_u_36()
		end
		return v38
	end
	v_u_19(p32)
	local v39 = v_u_15(p32, p33)
	local v40 = Enum.EasingStyle.Quad
	local v41 = Enum.EasingDirection.In
	v_u_5.to(p34, 0.12, {
		["Scale"] = p35 * 0.95
	}, v40, v41)
	v_u_5.to(p32, 0.12, {
		["Position"] = v39.position + UDim2.fromOffset(0, 24)
	}, v40, v41)
	if p33 then
		v_u_19(p33)
		if next(v_u_8) == nil then
			v_u_5.to(p33, 0.12, {
				["BackgroundTransparency"] = 1
			}, v40, v41)
		else
			v_u_5.set(p33, {
				["BackgroundTransparency"] = 1
			})
		end
	end
	task.delay(0.12, v38)
	return v38
end
return v6