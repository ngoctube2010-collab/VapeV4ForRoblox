local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = require(v1.Shared.Config.FxTextures)
local v_u_4 = require(v1.Shared.Config.UiFx)
local v_u_5 = require(script.Parent.Parent.Quality)
local v_u_6 = require(script.Parent.Motion)
local v_u_7 = {}
local v_u_8 = Color3.new(1, 1, 1)
local v_u_9 = Random.new()
function v_u_7.texture(p10) -- name: texture
	-- upvalues: (copy) v_u_3
	local v11 = v_u_3[p10]
	local v12 = ("Config/FxTextures has no %*"):format(p10)
	assert(v11, v12)
	return ("rbxassetid://%*"):format(v11.id)
end
function v_u_7.enabled() -- name: enabled
	-- upvalues: (copy) v_u_6
	return v_u_6.enabled()
end
function v_u_7.count(p13) -- name: count
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_5
	if not v_u_6.enabled() then
		return 0
	end
	local v14 = p13 * (v_u_4.share[v_u_5.tier()] or 1) + 0.5
	return math.floor(v14)
end
function v_u_7.between(p15) -- name: between
	-- upvalues: (copy) v_u_9
	return v_u_9:NextNumber(p15[1], p15[2])
end
function v_u_7.hot(p16, p17) -- name: hot
	-- upvalues: (copy) v_u_8
	return p16:Lerp(v_u_8, p17)
end
function v_u_7.sprites(p18, p19, p20, p21) -- name: sprites
	-- upvalues: (copy) v_u_7
	local v22 = v_u_7.texture(p21)
	local v23 = {}
	for v24 = 1, p19 do
		local v25 = Instance.new("ImageLabel")
		v25.Name = ("%*%*"):format(p21, v24)
		v25.AnchorPoint = Vector2.new(0.5, 0.5)
		v25.BackgroundTransparency = 1
		v25.BorderSizePixel = 0
		v25.Image = v22
		v25.ImageTransparency = 1
		v25.Visible = false
		v25.ZIndex = p20
		Instance.new("UIScale").Parent = v25
		v25.Parent = p18
		table.insert(v23, v25)
	end
	return v23
end
local v_u_26 = setmetatable({}, {
	["__mode"] = "k"
})
function v_u_7.fly(p_u_27, p_u_28) -- name: fly
	-- upvalues: (copy) v_u_26, (copy) v_u_8, (copy) v_u_9, (copy) v_u_6
	local v_u_29 = p_u_27:FindFirstChildOfClass("UIScale")
	local v_u_30 = (v_u_26[p_u_27] or 0) + 1
	v_u_26[p_u_27] = v_u_30
	local function v41() -- name: start
		-- upvalues: (ref) v_u_26, (copy) p_u_27, (copy) v_u_30, (copy) p_u_28, (ref) v_u_8, (ref) v_u_9, (ref) v_u_6, (copy) v_u_29
		if v_u_26[p_u_27] == v_u_30 then
			local v_u_31 = p_u_28.life
			local v_u_32 = v_u_31 * (p_u_28.inShare or 0.14)
			local v33 = p_u_28.stretch or Vector2.new(1, 1)
			p_u_27.Size = UDim2.fromOffset(p_u_28.size * v33.X, p_u_28.size * v33.Y)
			p_u_27.Position = UDim2.fromOffset(p_u_28.from.X, p_u_28.from.Y)
			p_u_27.ImageColor3 = p_u_28.color or v_u_8
			local v34 = p_u_28.rotation or v_u_9:NextNumber(-180, 180)
			p_u_27.Rotation = v34
			p_u_27.Visible = true
			v_u_6.set(p_u_27, {
				["ImageTransparency"] = p_u_28.alpha or 0
			})
			v_u_6.set(v_u_29, {
				["Scale"] = 0.05
			})
			v_u_6.to(v_u_29, v_u_32, {
				["Scale"] = p_u_28.peak or 1
			}, Enum.EasingStyle.Back)
			local v35 = {
				["Rotation"] = v34 + (p_u_28.spin or v_u_9:NextNumber(40, 120) * (v_u_9:NextNumber() < 0.5 and -1 or 1))
			}
			local v36 = p_u_28.to
			if v36 then
				v35.Position = UDim2.fromOffset(v36.X, v36.Y)
			end
			v_u_6.to(p_u_27, v_u_31, v35, Enum.EasingStyle.Quint)
			task.delay(v_u_32, function()
				-- upvalues: (ref) v_u_26, (ref) p_u_27, (ref) v_u_30, (ref) v_u_6, (ref) v_u_29, (copy) v_u_31, (copy) v_u_32
				if v_u_26[p_u_27] == v_u_30 then
					v_u_6.to(v_u_29, v_u_31 - v_u_32, {
						["Scale"] = 0.2
					}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
					local v37 = Enum.EasingStyle.Quad
					local v38 = Enum.EasingDirection.In
					local v39 = v_u_6.to(p_u_27, v_u_31 - v_u_32, {
						["ImageTransparency"] = 1
					}, v37, v38)
					if v39 then
						v39.Completed:Once(function(p40)
							-- upvalues: (ref) v_u_26, (ref) p_u_27, (ref) v_u_30
							if p40 == Enum.PlaybackState.Completed and v_u_26[p_u_27] == v_u_30 then
								p_u_27.Visible = false
							end
						end)
					else
						p_u_27.Visible = false
					end
				else
					return
				end
			end)
		end
	end
	if (p_u_28.delay or 0) > 0 then
		task.delay(p_u_28.delay, v41)
	else
		v41()
	end
end
function v_u_7.clear(p42) -- name: clear
	-- upvalues: (copy) v_u_26, (copy) v_u_6
	for _, v43 in p42 do
		v_u_26[v43] = (v_u_26[v43] or 0) + 1
		v_u_6.cancel(v43)
		local v44 = v43:FindFirstChildOfClass("UIScale")
		if v44 then
			v_u_6.cancel(v44)
		end
		v43.ImageTransparency = 1
		v43.Visible = false
	end
end
local function v_u_46() -- name: band
	-- upvalues: (copy) v_u_4
	local v45 = v_u_4.shine.band / 2
	return NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5 - v45 * 2, 1),
		NumberSequenceKeypoint.new(0.5 - v45, v_u_4.shine.peak + (1 - v_u_4.shine.peak) * 0.5),
		NumberSequenceKeypoint.new(0.5, v_u_4.shine.peak),
		NumberSequenceKeypoint.new(0.5 + v45, v_u_4.shine.peak + (1 - v_u_4.shine.peak) * 0.5),
		NumberSequenceKeypoint.new(0.5 + v45 * 2, 1),
		NumberSequenceKeypoint.new(1, 1)
	})
end
local function v_u_57(p_u_47, p_u_48, p_u_49) -- name: sweeper
	-- upvalues: (copy) v_u_6, (copy) v_u_4
	local v_u_50 = 0
	return {
		["frame"] = p_u_47,
		["play"] = function(p51) -- name: play
			-- upvalues: (ref) v_u_6, (ref) v_u_50, (copy) p_u_49, (copy) p_u_48, (copy) p_u_47, (ref) v_u_4
			if v_u_6.enabled() then
				v_u_50 = v_u_50 + 1
				local v_u_52 = v_u_50
				if p_u_49 then
					p_u_49()
				end
				v_u_6.set(p_u_48, {
					["Offset"] = Vector2.new(-1, 0)
				})
				p_u_47.Visible = true
				local v53 = p51 or v_u_4.shine.seconds
				local v54 = Enum.EasingDirection.InOut
				local v55 = v_u_6.to(p_u_48, v53, {
					["Offset"] = Vector2.new(1, 0)
				}, Enum.EasingStyle.Quad, v54)
				if v55 then
					v55.Completed:Once(function(p56)
						-- upvalues: (ref) v_u_50, (copy) v_u_52, (ref) p_u_47
						if p56 == Enum.PlaybackState.Completed and v_u_50 == v_u_52 then
							p_u_47.Visible = false
						end
					end)
				end
			end
		end,
		["stop"] = function() -- name: stop
			-- upvalues: (ref) v_u_50, (ref) v_u_6, (copy) p_u_48, (copy) p_u_47
			v_u_50 = v_u_50 + 1
			v_u_6.cancel(p_u_48)
			p_u_47.Visible = false
		end
	}
end
function v_u_7.shine(p58, p59) -- name: shine
	-- upvalues: (copy) v_u_8, (copy) v_u_46, (copy) v_u_4, (copy) v_u_57
	local v60 = Instance.new("Frame")
	v60.Name = "Shine"
	v60.Size = UDim2.fromScale(1, 1)
	v60.BackgroundColor3 = v_u_8
	v60.BackgroundTransparency = 0
	v60.BorderSizePixel = 0
	v60.Visible = false
	v60.ZIndex = p59 or p58.ZIndex + 5
	local v61 = p58:FindFirstChildOfClass("UICorner")
	if v61 then
		v61:Clone().Parent = v60
	end
	local v62 = Instance.new("UIGradient")
	v62.Transparency = v_u_46()
	v62.Rotation = v_u_4.shine.angle
	v62.Offset = Vector2.new(-1, 0)
	v62.Parent = v60
	v60.Parent = p58
	return v_u_57(v60, v62)
end
function v_u_7.shineText(p_u_63) -- name: shineText
	-- upvalues: (copy) v_u_8, (copy) v_u_46, (copy) v_u_4, (copy) v_u_57
	local v_u_64 = p_u_63:Clone()
	for _, v65 in v_u_64:GetChildren() do
		if v65:IsA("UITextSizeConstraint") then
			continue
		end
		v65:Destroy()
	end
	v_u_64.Name = "Shine"
	v_u_64.AnchorPoint = Vector2.zero
	v_u_64.Position = UDim2.fromScale(0, 0)
	v_u_64.Size = UDim2.fromScale(1, 1)
	v_u_64.Rotation = 0
	v_u_64.BackgroundTransparency = 1
	v_u_64.TextColor3 = v_u_8
	v_u_64.TextTransparency = 0
	v_u_64.TextStrokeTransparency = 1
	v_u_64.Visible = false
	v_u_64.ZIndex = p_u_63.ZIndex + 1
	local v66 = Instance.new("UIGradient")
	v66.Transparency = v_u_46()
	v66.Rotation = v_u_4.shine.angle
	v66.Offset = Vector2.new(-1, 0)
	v66.Parent = v_u_64
	v_u_64.Parent = p_u_63
	return v_u_57(v_u_64, v66, function()
		-- upvalues: (copy) v_u_64, (copy) p_u_63
		v_u_64.Text = p_u_63.Text
		v_u_64.TextSize = p_u_63.TextSize
		v_u_64.FontFace = p_u_63.FontFace
		v_u_64.MaxVisibleGraphemes = p_u_63.MaxVisibleGraphemes
	end)
end
function v_u_7.flash(p_u_67, p68, p_u_69, p70) -- name: flash
	-- upvalues: (copy) v_u_6
	if v_u_6.enabled() then
		v_u_6.set(p_u_67, {
			["BackgroundTransparency"] = p68
		})
		task.delay(p70 or 0.016666666666666666, function()
			-- upvalues: (ref) v_u_6, (copy) p_u_67, (copy) p_u_69
			v_u_6.to(p_u_67, p_u_69, {
				["BackgroundTransparency"] = 1
			}, Enum.EasingStyle.Quad)
		end)
	else
		v_u_6.set(p_u_67, {
			["BackgroundTransparency"] = 1
		})
	end
end
function v_u_7.roll(p_u_71, p_u_72, p_u_73, p_u_74, p_u_75, p_u_76) -- name: roll
	-- upvalues: (copy) v_u_6, (copy) v_u_2
	if not v_u_6.enabled() or (p_u_74 <= 0 or p_u_72 == p_u_73) then
		p_u_71.Text = p_u_75(p_u_73)
		if p_u_76 then
			p_u_76()
		end
		return function() end
	end
	local v_u_77 = os.clock()
	local v_u_78 = p_u_72
	p_u_71.Text = p_u_75(p_u_72)
	local v_u_79 = nil
	v_u_79 = v_u_2.Heartbeat:Connect(function()
		-- upvalues: (copy) v_u_77, (copy) p_u_74, (copy) p_u_72, (copy) p_u_73, (ref) v_u_78, (copy) p_u_71, (copy) p_u_75, (ref) v_u_79, (copy) p_u_76
		local v80 = (os.clock() - v_u_77) / p_u_74
		local v81 = math.clamp(v80, 0, 1)
		local v82 = 1 - (1 - v81) ^ 5
		local v83 = p_u_72 + (p_u_73 - p_u_72) * v82 + 0.5
		local v84 = math.floor(v83)
		if v84 ~= v_u_78 then
			v_u_78 = v84
			p_u_71.Text = p_u_75(v84)
		end
		if v81 >= 1 then
			if v_u_79 then
				v_u_79:Disconnect()
			end
			p_u_71.Text = p_u_75(p_u_73)
			if p_u_76 then
				p_u_76()
			end
		end
	end)
	return function()
		-- upvalues: (ref) v_u_79
		if v_u_79 then
			v_u_79:Disconnect()
			v_u_79 = nil
		end
	end
end
return v_u_7