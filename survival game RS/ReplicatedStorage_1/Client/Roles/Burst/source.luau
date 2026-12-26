local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.RolesUi)
local v_u_3 = require(v1.Shared.Logic.RolesLayout)
require(v1.Shared.Logic.RolesText)
local v_u_4 = require(v1.Client.UI.Create)
local v_u_5 = require(v1.Client.UI.Motion)
local v_u_6 = require(v1.Client.Audio.Sfx)
local v_u_7 = require(v1.Client.UI.Theme)
local v_u_8 = require(script.Parent.Text)
local v9 = {}
local v_u_10 = v_u_2.burst
local function v_u_14(p_u_11) -- name: widthOf
	-- upvalues: (copy) v_u_3, (copy) v_u_10
	local v12, v13 = pcall(function()
		-- upvalues: (copy) p_u_11
		return p_u_11.TextBounds
	end)
	if v12 and v13.X > 0 then
		return v_u_3.textUnits(v13.X, p_u_11.AbsoluteSize.X, p_u_11.Size.X.Offset)
	else
		return (utf8.len(p_u_11.Text) or #p_u_11.Text) * p_u_11.TextSize * v_u_10.em
	end
end
function v9.play(p15, p16, p17, p18) -- name: play
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_5, (copy) v_u_4, (copy) v_u_8, (copy) v_u_10, (copy) v_u_7, (copy) v_u_14
	local v19 = p17.unlock ~= nil
	local v20 = v_u_6.ui
	local v21
	if v19 then
		v21 = v_u_2.sounds.unlock
	else
		v21 = v_u_2.sounds.level
	end
	v20(v21)
	local v22 = v_u_5.enabled()
	local v23 = p16.ZIndex + 10
	local v_u_24 = v_u_4.frame({
		["Name"] = "Burst",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromOffset(0, 0),
		["ZIndex"] = v23,
		["Parent"] = p16
	})
	local v_u_25 = v_u_8.label({
		["Name"] = "Level",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["AnchorPoint"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_24,
		["Text"] = p17.level,
		["Size"] = v_u_10.levelSize,
		["Color"] = v_u_7.Color.Ember,
		["XAlign"] = Enum.TextXAlignment.Center,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Box"] = UDim2.fromOffset(360, v_u_10.levelSize + 8),
		["ZIndex"] = v23 + 2
	})
	local v26
	if p17.unlock then
		v26 = v_u_8.label({
			["Name"] = "Unlock",
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Color"] = nil,
			["XAlign"] = nil,
			["AnchorPoint"] = nil,
			["Box"] = nil,
			["ZIndex"] = nil,
			["Parent"] = v_u_24,
			["Text"] = p17.unlock,
			["Size"] = v_u_10.unlockSize,
			["Color"] = v_u_8.specialColor,
			["XAlign"] = Enum.TextXAlignment.Center,
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Box"] = UDim2.fromOffset(360, v_u_10.unlockSize + 6),
			["ZIndex"] = v23 + 2
		})
	else
		v26 = nil
	end
	local v27 = v_u_14(v_u_25)
	local v28
	if v26 then
		v28 = v_u_14(v26)
	else
		v28 = nil
	end
	local v29 = p18(v27, v28)
	v_u_24.Position = UDim2.fromOffset(v29.centre.x, v29.centre.y)
	local v30 = v29.words.x - v29.centre.x
	local v31 = v29.words.y - v29.centre.y
	v_u_25.Position = UDim2.fromOffset(v30, v31)
	v_u_25.TextSize = v_u_10.levelSize * v29.scale
	v_u_25.Size = UDim2.fromOffset(360, (v_u_10.levelSize + 8) * v29.scale)
	if v26 then
		v26.Position = UDim2.fromOffset(v30, v31 + v29.unlockDrop)
		v26.TextSize = v_u_10.unlockSize * v29.scale
		v26.Size = UDim2.fromOffset(360, (v_u_10.unlockSize + 6) * v29.scale)
	end
	local v_u_32
	if v22 then
		local v_u_33 = p15:FindFirstChild("Swell")
		if v_u_33 == nil then
			v_u_33 = Instance.new("UIScale")
			v_u_33.Name = "Swell"
			v_u_33.Parent = p15
		end
		v_u_33.Scale = 1
		v_u_5.to(v_u_33, v_u_10.swellS / 2, {
			["Scale"] = v_u_10.swell
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		task.delay(v_u_10.swellS / 2, function()
			-- upvalues: (ref) v_u_5, (copy) v_u_33, (ref) v_u_10
			v_u_5.to(v_u_33, v_u_10.swellS / 2, {
				["Scale"] = 1
			}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		end)
		local v34 = v_u_4.frame({
			["Name"] = "Ring",
			["AnchorPoint"] = nil,
			["Size"] = nil,
			["Corner"] = nil,
			["Stroke"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Size"] = UDim2.fromOffset(0, 0),
			["Corner"] = UDim.new(0.5, 0),
			["Stroke"] = {
				["Color"] = v_u_8.coinColor,
				["Thickness"] = v_u_10.ringThickness
			},
			["ZIndex"] = v23,
			["Parent"] = v_u_24
		})
		local v35 = v34:FindFirstChildOfClass("UIStroke")
		v_u_5.to(v34, v_u_10.ringS, {
			["Size"] = UDim2.fromOffset(v29.ring, v29.ring)
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
		v_u_5.to(v35, v_u_10.ringS, {
			["Transparency"] = 1
		}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		if v19 and v29.ray > 0 then
			v_u_32 = v26
			for v36 = 1, v_u_10.rays do
				local v37 = (v36 - 1) * 360 / v_u_10.rays
				local v38 = Vector2.new
				local v39 = math.rad(v37)
				local v40 = math.sin(v39)
				local v41 = math.rad(v37)
				local v42 = v38(v40, -math.cos(v41))
				local v43 = v42 * v_u_10.rayFrom
				local v44 = v42 * (v_u_10.rayFrom + v29.ray / 2)
				local v45 = v_u_4.frame({
					["Name"] = nil,
					["AnchorPoint"] = nil,
					["Position"] = nil,
					["Size"] = nil,
					["Rotation"] = nil,
					["BackgroundColor3"] = nil,
					["BackgroundTransparency"] = 0,
					["ZIndex"] = nil,
					["Parent"] = nil,
					["Name"] = ("Ray%*"):format(v36),
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = UDim2.fromOffset(v43.X, v43.Y),
					["Size"] = UDim2.fromOffset(v_u_10.rayWidth, 0),
					["Rotation"] = v37,
					["BackgroundColor3"] = v_u_8.specialColor,
					["ZIndex"] = v23,
					["Parent"] = v_u_24
				})
				v_u_5.to(v45, v_u_10.rayS, {
					["Position"] = nil,
					["Size"] = nil,
					["BackgroundTransparency"] = 1,
					["Position"] = UDim2.fromOffset(v44.X, v44.Y),
					["Size"] = UDim2.fromOffset(v_u_10.rayWidth, v29.ray)
				}, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
			end
		else
			v_u_32 = v26
		end
	else
		v_u_32 = v26
	end
	local v46 = Instance.new("UIStroke")
	v46.Color = v_u_7.Color.Soot
	v46.Thickness = 2
	v46.Parent = v_u_25
	local v47 = Instance.new("UIScale")
	v47.Parent = v_u_25
	if v22 then
		v47.Scale = v_u_10.levelFrom
		v_u_5.to(v47, v_u_10.levelS, {
			["Scale"] = 1
		}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
	end
	if v26 then
		local v48 = Instance.new("UIStroke")
		v48.Color = v_u_7.Color.Soot
		v48.Thickness = 2
		v48.Parent = v26
	end
	task.delay(v_u_10.holdS, function()
		-- upvalues: (copy) v_u_24, (copy) v_u_25, (ref) v_u_32, (ref) v_u_5
		if v_u_24.Parent ~= nil then
			for _, v49 in { v_u_25, v_u_32 } do
				if not v49 then
					continue
				end
				v_u_5.to(v49, 0.3, {
					["TextTransparency"] = 1
				})
				local v50 = v49:FindFirstChildOfClass("UIStroke")
				if not v50 then
					continue
				end
				v_u_5.to(v50, 0.3, {
					["Transparency"] = 1
				})
			end
			task.delay(0.35, function()
				-- upvalues: (ref) v_u_24
				v_u_24:Destroy()
			end)
		end
	end)
	return v_u_24
end
return v9