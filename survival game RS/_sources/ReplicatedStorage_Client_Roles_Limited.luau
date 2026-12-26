local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("TweenService")
local v_u_3 = game:GetService("Workspace")
local v_u_4 = require(v1.Shared.Config.Cards)
local v5 = require(v1.Shared.Config.RolesUi)
local v_u_6 = require(v1.Shared.Logic.DeckText)
require(v1.Shared.Logic.RolesLayout)
local v_u_7 = require(v1.Shared.Util.Trove)
local v_u_8 = require(v1.Client.UI.Create)
local v_u_9 = require(v1.Client.UI.Motion)
local v_u_10 = require(v1.Client.UI.Theme)
local v_u_11 = require(script.Parent.Premium)
local v_u_12 = require(script.Parent.Text)
local v_u_13 = {}
local v_u_14 = v5.limited
local v_u_15 = v_u_4.ui.rarity.LIMITED.gradient
v_u_13.blue = Color3.fromHex(v_u_15[1])
v_u_13.pink = Color3.fromHex(v_u_15[#v_u_15])
v_u_13.middle = Color3.fromHex(v_u_14.glow.middle)
v_u_13.rim = Color3.fromHex(v_u_14.glow.rim)
local v_u_16 = Color3.new(1, 1, 1)
local v_u_17 = Color3.fromHex(v_u_14.glintCore)
function v_u_13.is(p18) -- name: is
	return p18 == "LIMITED"
end
function v_u_13.gradient() -- name: gradient
	-- upvalues: (copy) v_u_13, (copy) v_u_14
	local v19 = Instance.new("UIGradient")
	v19.Name = "Limited"
	v19.Color = v_u_13.colors()
	v19.Rotation = v_u_14.rotation
	return v19
end
function v_u_13.paint(p20, p21) -- name: paint
	-- upvalues: (copy) v_u_13, (copy) v_u_14, (copy) v_u_9, (copy) v_u_2
	if p20:IsA("UIStroke") then
		p20.Color = Color3.new(1, 1, 1)
	elseif p20:IsA("TextLabel") or p20:IsA("TextButton") then
		p20.TextColor3 = Color3.new(1, 1, 1)
	elseif p20:IsA("GuiObject") then
		p20.BackgroundColor3 = Color3.new(1, 1, 1)
	end
	local v_u_22 = v_u_13.gradient()
	local v23
	if p21 and p21.rotation then
		v23 = p21.rotation
	else
		v23 = v_u_14.rotation
	end
	v_u_22.Rotation = v23
	v_u_22.Parent = p20
	local v_u_24
	if v_u_9.enabled() and not (p21 and p21.still) then
		v_u_22.Offset = Vector2.new(-v_u_14.drift, 0)
		v_u_24 = v_u_2:Create(v_u_22, TweenInfo.new(v_u_14.driftS, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
			["Offset"] = Vector2.new(v_u_14.drift, 0)
		})
		v_u_24:Play()
	else
		v_u_24 = nil
	end
	return {
		["gradient"] = v_u_22,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_24, (copy) v_u_22
			local v25 = v_u_24
			v_u_24 = nil
			if v25 then
				v25:Cancel()
			end
			v_u_22:Destroy()
		end
	}
end
local function v_u_35(p26) -- name: sequence
	local v27 = {}
	for v28, v29 in p26 do
		local v30 = ColorSequenceKeypoint.new
		local v31 = v28 - 1
		local v32 = #p26 - 1
		local v33 = v31 / math.max(1, v32)
		local v34 = Color3.fromHex
		table.insert(v27, v30(v33, v34(v29)))
	end
	return ColorSequence.new(v27)
end
function v_u_13.colors() -- name: colors
	-- upvalues: (copy) v_u_35, (copy) v_u_15
	return v_u_35(v_u_15)
end
local function v_u_54(p36, p37, p38, p39) -- name: glint
	-- upvalues: (copy) v_u_8, (copy) v_u_16, (copy) v_u_17, (copy) v_u_14
	local v40 = v_u_8.frame({
		["Name"] = ("Glint%*"):format(p39),
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(p37.x, p37.y),
		["Size"] = UDim2.fromOffset(p37.size, p37.size),
		["ZIndex"] = p38,
		["Parent"] = p36
	})
	local v41 = Instance.new("UIScale")
	v41.Parent = v40
	local v42 = p37.size / 6
	local v43 = math.floor(v42)
	local v44 = math.max(2, v43)
	for _, v45 in { true, false } do
		local v46 = v_u_8.frame
		local v47 = {
			["Name"] = nil,
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Name"] = v45 and "Up" or "Across",
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5)
		}
		local v48
		if v45 then
			v48 = UDim2.new(0, v44, 1, 0)
		else
			v48 = UDim2.new(1, 0, 0, v44)
		end
		v47.Size = v48
		v47.BackgroundColor3 = v_u_16
		v47.ZIndex = p38
		v47.Parent = v40
		local v49 = v46(v47)
		local v50 = Instance.new("UIGradient")
		v50.Rotation = v45 and 90 or 0
		v50.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
		v50.Parent = v49
	end
	local v51 = p37.size * 0.3
	local v52 = math.floor(v51)
	local v53 = math.max(3, v52)
	v_u_8.frame({
		["Name"] = "Halo",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.55, 0.55),
		["BackgroundColor3"] = v_u_17,
		["BackgroundTransparency"] = v_u_14.glintHalo,
		["Corner"] = UDim.new(0.5, 0),
		["ZIndex"] = p38,
		["Parent"] = v40
	})
	v_u_8.frame({
		["Name"] = "Core",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Rotation"] = 45,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v53, v53),
		["BackgroundColor3"] = v_u_17,
		["ZIndex"] = p38 + 1,
		["Parent"] = v40
	})
	return v40, v41
end
function v_u_13.dress(p55, p56, p57) -- name: dress
	-- upvalues: (copy) v_u_7, (copy) v_u_9, (copy) v_u_2, (copy) v_u_14, (copy) v_u_16, (copy) v_u_35, (copy) v_u_8, (copy) v_u_11, (copy) v_u_54, (copy) v_u_13, (copy) v_u_12, (copy) v_u_6, (copy) v_u_10
	local v_u_58 = v_u_7.new()
	local v59 = v_u_9.enabled()
	local v60 = p57.parts
	local v61 = TweenInfo.new(v_u_14.aura.breatheS, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true)
	p56.Color = v_u_16
	p56.Thickness = v_u_14.stroke
	p56.Transparency = 0
	local v62 = Instance.new("UIGradient")
	v62.Name = "LimitedSpin"
	v62.Color = v_u_35(v_u_14.spin.colors)
	v62.Rotation = v59 and 0 or v_u_14.rotation
	v62.Parent = p56
	v_u_58:Add(v62)
	local v63 = TweenInfo.new(v_u_14.spin.s, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1)
	local v64 = {
		["Rotation"] = 360
	}
	if v59 then
		local v_u_65 = v_u_2:Create(v62, v63, v64)
		v_u_65:Play()
		v_u_58:Add(function()
			-- upvalues: (copy) v_u_65
			v_u_65:Cancel()
		end)
	end
	for v66, v67 in v60.aura do
		local v68 = v_u_8.frame({
			["Name"] = ("LimitedAura%*"):format(v66),
			["AnchorPoint"] = p55.AnchorPoint,
			["Position"] = p55.Position,
			["Size"] = p55.Size,
			["Corner"] = p57.corner,
			["ZIndex"] = p55.ZIndex - 1,
			["Parent"] = p57.behind
		})
		v_u_58:Add(v68)
		local v69 = Instance.new("UIStroke")
		v69.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v69.Color = v_u_16
		v69.Thickness = v67.width
		v69.Transparency = 1 - v67.alpha
		v69.Parent = v68
		local v70 = Instance.new("UIGradient")
		v70.Color = v_u_35(v_u_14.aura.colors)
		v70.Rotation = v_u_14.rotation
		v70.Parent = v69
		local v71 = {
			["Transparency"] = 1 - v67.alpha * v_u_14.aura.low
		}
		if not v59 then
			continue
		end
		local v_u_72 = v_u_2:Create(v69, v61, v71)
		v_u_72:Play()
		v_u_58:Add(function()
			-- upvalues: (copy) v_u_72
			v_u_72:Cancel()
		end)
	end
	local v73 = v_u_8.frame({
		["Name"] = "LimitedTint",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_16,
		["Corner"] = p57.corner,
		["ZIndex"] = p55.ZIndex,
		["Parent"] = p55
	})
	v_u_58:Add(v73)
	local v74 = Instance.new("UIGradient")
	v74.Color = v_u_35(v_u_14.tint.colors)
	v74.Rotation = 90
	v74.Transparency = NumberSequence.new(v_u_14.tint.top, v_u_14.tint.bottom)
	v74.Parent = v73
	for v75, v76 in v60.inner do
		local v77 = v_u_8.frame
		local v78 = {
			["Name"] = ("LimitedFrost%*"):format(v75),
			["Position"] = UDim2.fromOffset(v76.width, v76.width),
			["Size"] = UDim2.new(1, -2 * v76.width, 1, -2 * v76.width)
		}
		local v79 = p57.corner - v76.width
		v78.Corner = math.max(0, v79)
		v78.ZIndex = p55.ZIndex
		v78.Parent = p55
		local v80 = v77(v78)
		v_u_58:Add(v80)
		local v81 = Instance.new("UIStroke")
		v81.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v81.Color = v_u_16
		v81.Thickness = v76.width
		v81.Transparency = 1 - v76.alpha
		v81.Parent = v80
		local v82 = Instance.new("UIGradient")
		v82.Color = v_u_35(v_u_14.aura.colors)
		v82.Rotation = v_u_14.rotation
		v82.Parent = v81
	end
	local v83 = p57.glow
	if v83 then
		local v84 = {
			["Size"] = UDim2.fromScale(v_u_14.glow.swell, v_u_14.glow.swell)
		}
		if v59 then
			local v_u_85 = v_u_2:Create(v83, v61, v84)
			v_u_85:Play()
			v_u_58:Add(function()
				-- upvalues: (copy) v_u_85
				v_u_85:Cancel()
			end)
		end
	end
	v_u_58:Add(v_u_11.shine(p55, p57.corner, v_u_14.shine).destroy)
	local v86 = p55.ZIndex + 5
	for v87, v88 in v60.sparkles do
		local v89, v90 = v_u_54(p55, v88, v86, v87)
		v_u_58:Add(v89)
		local v91
		if v59 then
			v91 = v_u_14.glintRest
		else
			v91 = v_u_14.stillScale
		end
		v90.Scale = v91
		local v92 = TweenInfo.new(v88.s, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, v88.delay)
		local v93 = {
			["Scale"] = 1
		}
		if not v59 then
			continue
		end
		local v_u_94 = v_u_2:Create(v90, v92, v93)
		v_u_94:Play()
		v_u_58:Add(function()
			-- upvalues: (copy) v_u_94
			v_u_94:Cancel()
		end)
	end
	for _, v95 in p57.words or {} do
		v_u_58:Add(v_u_13.paint(v95, {
			["still"] = true
		}).destroy)
	end
	local v96 = v60.ribbon
	local v97 = p55.ZIndex + 7
	local v98 = v_u_8.frame({
		["Name"] = "LimitedRibbon",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 3,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v96.x, v96.y),
		["Size"] = UDim2.fromOffset(v96.w, v96.h),
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = nil,
			["Transparency"] = 0.2,
			["Color"] = v_u_16,
			["Thickness"] = v_u_14.ribbon.stroke
		},
		["ZIndex"] = v97,
		["Parent"] = p55
	})
	v_u_58:Add(v98)
	v_u_58:Add(v_u_13.paint(v98, {
		["rotation"] = 0
	}).destroy)
	v_u_12.label({
		["Name"] = "Label",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v98,
		["Text"] = v_u_6.rarityName("LIMITED"),
		["Size"] = v60.textSize,
		["Color"] = v_u_10.Color.Soot,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Position"] = UDim2.fromOffset(v60.word.x, v60.word.y),
		["Box"] = UDim2.fromOffset(v60.word.w, v60.word.h),
		["ZIndex"] = v97 + 1
	})
	return {
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_58
			v_u_58:Clean()
		end
	}
end
function v_u_13.now() -- name: now
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v99 = v_u_3:GetAttribute(v_u_4.limitedDev)
	return v_u_3:GetServerTimeNow() + ((type(v99) ~= "number" or v99 ~= v99) and 0 or v99)
end
function v_u_13.endsAt(p100) -- name: endsAt
	-- upvalues: (copy) v_u_4
	local v101 = v_u_4.limited[p100]
	if v101 then
		return v101.endsAt
	else
		return nil
	end
end
local v_u_102 = {}
local v_u_103 = false
local function v_u_108() -- name: tickAll
	-- upvalues: (copy) v_u_13, (copy) v_u_102
	local v104 = v_u_13.now()
	for v105, v106 in v_u_102 do
		if not v105.Visible then
			continue
		end
		local v107 = v106(v104)
		if v105.Text == v107 then
			continue
		end
		v105.Text = v107
	end
end
function v_u_13.countdown(p_u_109, p_u_110) -- name: countdown
	-- upvalues: (copy) v_u_102, (copy) v_u_13, (ref) v_u_103, (copy) v_u_108
	v_u_102[p_u_109] = p_u_110
	p_u_109.Text = p_u_110(v_u_13.now())
	if not v_u_103 then
		v_u_103 = true
		task.spawn(function()
			-- upvalues: (ref) v_u_102, (ref) v_u_13, (ref) v_u_108, (ref) v_u_103
			while next(v_u_102) ~= nil do
				local v111 = v_u_13.now()
				task.wait(1 - v111 % 1 + 0.02)
				v_u_108()
			end
			v_u_103 = false
		end)
	end
	return function()
		-- upvalues: (ref) v_u_102, (copy) p_u_109, (copy) p_u_110
		if v_u_102[p_u_109] == p_u_110 then
			v_u_102[p_u_109] = nil
		end
	end
end
function v_u_13.bar(p112, p113) -- name: bar
	-- upvalues: (copy) v_u_14, (copy) v_u_8, (copy) v_u_10, (copy) v_u_13, (copy) v_u_12
	local v114 = v_u_14.bar
	local v_u_115 = v_u_8.frame({
		["Name"] = "LimitedBar",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = 5,
		["ClipsDescendants"] = true,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_10.Color.ConstructInk,
		["BackgroundTransparency"] = v114.track,
		["ZIndex"] = p113,
		["Parent"] = p112
	})
	local v_u_116 = v_u_8.frame({
		["Name"] = "Fill",
		["Size"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 5,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(0, 1),
		["ZIndex"] = p113 + 1,
		["Parent"] = v_u_115
	})
	local v_u_117 = v_u_13.paint(v_u_116, {
		["rotation"] = 0
	})
	local v_u_118 = v_u_12.label({
		["Name"] = "Words",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_115,
		["Size"] = v114.textSize,
		["Color"] = v_u_10.Color.Bone,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromScale(1, 1),
		["ZIndex"] = p113 + 2
	})
	local v119 = Instance.new("UIStroke")
	v119.Name = "Edge"
	v119.ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual
	v119.Color = v_u_10.Color.Soot
	v119.Thickness = 1.5
	v119.Parent = v_u_118
	return {
		["root"] = v_u_115,
		["set"] = function(p120, p121) -- name: set
			-- upvalues: (copy) v_u_118, (copy) v_u_116
			v_u_118.Text = p120
			v_u_116.Size = UDim2.fromScale(math.clamp(p121, 0, 1), 1)
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_117, (copy) v_u_115
			v_u_117.destroy()
			v_u_115:Destroy()
		end
	}
end
return v_u_13