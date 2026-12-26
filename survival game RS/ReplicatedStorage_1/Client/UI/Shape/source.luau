local v_u_1 = game:GetService("TweenService")
local v_u_2 = require(script.Parent.Construct.Layout)
local v_u_3 = require(script.Parent.Motion)
local v_u_4 = require(script.Parent.Scale)
local v_u_5 = require(script.Parent.Construct.Spec)
local v_u_6 = require(script.Parent.Theme)
local v7 = {}
local function v_u_21(p8) -- name: sequence
	local v9 = -1
	local v10 = {}
	for v11, v12 in p8 do
		local v13 = v12.t
		local v14 = math.clamp(v13, 0, 1)
		local v15 = v11 == 1 and 0 or v14
		if v15 <= v9 then
			v15 = v9 + 0.0001
		end
		local v16 = v15 > 1 and 1 or v15
		if v9 >= v16 then
			continue
		end
		local v17 = NumberSequenceKeypoint.new
		local v18 = v12.v
		table.insert(v10, v17(v16, v18))
		v9 = v16
	end
	if v9 < 1 then
		local v19 = NumberSequenceKeypoint.new
		local v20 = p8[#p8].v
		table.insert(v10, v19(1, v20))
	end
	return NumberSequence.new(v10)
end
function v7.inset(p22) -- name: inset
	-- upvalues: (copy) v_u_6
	return p22 * v_u_6.Slant
end
local function v_u_27(p23, p24, p25, p26) -- name: stopsFor
	return p23 == "Left" and {
		{
			["t"] = 0,
			["v"] = 1
		},
		{
			["t"] = nil,
			["v"] = 1,
			["t"] = p24 - p26
		},
		{
			["t"] = nil,
			["v"] = 0,
			["t"] = p24 + p26
		},
		{
			["t"] = 1,
			["v"] = 0
		}
	} or (p23 == "Right" and {
		{
			["t"] = 0,
			["v"] = 0
		},
		{
			["t"] = nil,
			["v"] = 0,
			["t"] = p25 - p26
		},
		{
			["t"] = nil,
			["v"] = 1,
			["t"] = p25 + p26
		},
		{
			["t"] = 1,
			["v"] = 1
		}
	} or {
		{
			["t"] = 0,
			["v"] = 1
		},
		{
			["t"] = nil,
			["v"] = 1,
			["t"] = p24 - p26
		},
		{
			["t"] = nil,
			["v"] = 0,
			["t"] = p24 + p26
		},
		{
			["t"] = nil,
			["v"] = 0,
			["t"] = p25 - p26
		},
		{
			["t"] = nil,
			["v"] = 1,
			["t"] = p25 + p26
		},
		{
			["t"] = 1,
			["v"] = 1
		}
	})
end
local function v_u_48(p28, p29, p30, p31, p32, p33, p34) -- name: cutFrame
	-- upvalues: (copy) v_u_6, (copy) v_u_21, (copy) v_u_27
	local v35 = p33 * v_u_6.Slant * (p30 < 0 and -1 or 1)
	local v36 = math.atan2(v35, p33)
	local v37 = math.cos(v36)
	local v38 = math.sin(v36)
	local v39 = math.abs(v37) <= 1e-6 and (1 / 0) or p31 / math.abs(v37)
	local v40 = math.abs(v38) <= 1e-6 and (1 / 0) or p32 / math.abs(v38)
	local v41 = math.min(v39, v40)
	local v42 = p31 / 2
	local v43 = p32 / 2
	local v44, v45
	if v35 >= 0 then
		local v46 = p34 + p33
		v44 = ((0 - v42) * v37 + (v46 - v43) * v38) / v41 + 0.5
		v45 = ((p31 - v42) * v37 + (p34 - v43) * v38) / v41 + 0.5
	else
		v44 = ((0 - v42) * v37 + (p34 - v43) * v38) / v41 + 0.5
		local v47 = p34 + p33
		v45 = ((p31 - v42) * v37 + (v47 - v43) * v38) / v41 + 0.5
	end
	p28.Rotation = math.deg(v36)
	p28.Transparency = v_u_21((v_u_27(p29, v44, v45, 0.6 / v41)))
end
function v7.panel(p_u_49, p50) -- name: panel
	-- upvalues: (copy) v_u_6, (copy) v_u_48
	local v51 = not (p50 and p50.cut) and "Both" or p50.cut
	local v52 = not (p50 and p50.lean) and 1 or p50.lean
	p_u_49:SetAttribute("SlantCut", v51)
	p_u_49:SetAttribute("SlantLean", v52)
	local v53 = p_u_49:FindFirstChild("Body")
	local v_u_54 = nil
	local v_u_55 = nil
	local function v62() -- name: refresh
		-- upvalues: (copy) p_u_49, (ref) v_u_55, (ref) v_u_54, (ref) v_u_6, (ref) v_u_48
		local v56 = p_u_49.AbsoluteSize
		local v57 = v56.X
		local v58 = v56.Y
		local v59 = p_u_49:GetAttribute("SlantCut") or "Both"
		if v59 == "None" or (v57 < 2 or v58 < 2) then
			v_u_55.Enabled = false
			v_u_54.Size = UDim2.fromScale(1, 1)
		else
			v_u_55.Enabled = true
			local v60 = 1.05 * v57 * v_u_6.Slant / v58
			local v61 = math.max(1, v60)
			v_u_54.Size = UDim2.fromScale(1, v61)
			v_u_48(v_u_55, v59, p_u_49:GetAttribute("SlantLean") or 1, v57, v58 * v61, v58, v58 * (v61 - 1) / 2)
		end
	end
	local v63
	if v53 and v53:IsA("Frame") then
		v_u_54 = v53
		local v64 = v_u_54
		local v65 = v64:FindFirstChild("Slant")
		if not (v65 and v65:IsA("UIGradient")) then
			v65 = Instance.new("UIGradient")
			v65.Name = "Slant"
			v65.Parent = v64
		end
		v_u_55 = v65
		v63 = v_u_54
	else
		p_u_49.ClipsDescendants = true
		v_u_54 = Instance.new("Frame")
		v_u_54.Name = "Body"
		v_u_54.AnchorPoint = Vector2.new(0, 0.5)
		v_u_54.Position = UDim2.fromScale(0, 0.5)
		v_u_54.Size = UDim2.fromScale(1, 1)
		v_u_54.BorderSizePixel = 0
		v_u_54.BackgroundColor3 = v_u_6.Color.Soot
		v_u_54.ZIndex = 0
		v_u_54.Parent = p_u_49
		local v66 = v_u_54
		local v67 = v66:FindFirstChild("Slant")
		if not (v67 and v67:IsA("UIGradient")) then
			v67 = Instance.new("UIGradient")
			v67.Name = "Slant"
			v67.Parent = v66
		end
		v_u_55 = v67
		p_u_49:GetPropertyChangedSignal("AbsoluteSize"):Connect(v62)
		v63 = v_u_54
	end
	v62()
	return v63
end
function v7.slant(p_u_68, p69, p_u_70, p71) -- name: slant
	-- upvalues: (copy) v_u_48, (copy) v_u_6, (copy) v_u_21, (copy) v_u_27
	local v72 = not (p69 and p69.cut) and "Both" or p69.cut
	local v73 = not (p69 and p69.lean) and 1 or p69.lean
	local v_u_74 = p71 or "Full"
	local v75 = p_u_68:FindFirstChild("Slant")
	local v_u_76 = p_u_68:FindFirstChild("Slant")
	if not (v_u_76 and v_u_76:IsA("UIGradient")) then
		v_u_76 = Instance.new("UIGradient")
		v_u_76.Name = "Slant"
		v_u_76.Parent = p_u_68
	end
	local function v90() -- name: refresh
		-- upvalues: (copy) p_u_68, (copy) p_u_70, (copy) v_u_76, (copy) v_u_74, (ref) v_u_48, (ref) v_u_6, (ref) v_u_21, (ref) v_u_27
		local v77 = p_u_68.AbsoluteSize
		local v78 = v77.X
		local v79 = v77.Y
		if p_u_70 then
			v77 = p_u_70.AbsoluteSize
		end
		local v80 = v77.X
		local v81 = v77.Y
		local v82 = p_u_68:GetAttribute("SlantCut") or "Both"
		local v83 = p_u_68:GetAttribute("SlantLean") or 1
		if v82 == "None" or (v78 < 2 or (v79 < 1 or v81 < 2)) then
			v_u_76.Enabled = false
			return
		else
			v_u_76.Enabled = true
			if v_u_74 == "Full" then
				v_u_48(v_u_76, v82, v83, v78, v79, v81, 0)
			else
				local v84 = v_u_74 ~= "Bottom" and 0 or v81 - v79
				local v85 = v81 * v_u_6.Slant * (v83 < 0 and -1 or 1)
				local v86 = (v84 + v79 / 2) / v81
				local v87 = math.abs(v85)
				local v88, v89
				if v85 >= 0 then
					v88 = v87 * (1 - v86) / v78
					v89 = (v80 - v87 * v86) / v78
				else
					v88 = v87 * v86 / v78
					v89 = (v80 - v87 * (1 - v86)) / v78
				end
				v_u_76.Rotation = 0
				v_u_76.Transparency = v_u_21((v_u_27(v82, v88, v89, 0.6 / v78)))
			end
		end
	end
	if not v75 then
		p_u_68:GetPropertyChangedSignal("AbsoluteSize"):Connect(v90)
		if p_u_70 then
			p_u_70:GetPropertyChangedSignal("AbsoluteSize"):Connect(v90)
		end
	end
	p_u_68:SetAttribute("SlantCut", v72)
	p_u_68:SetAttribute("SlantLean", v73)
	v90()
	return v_u_76
end
function v7.brackets(p91, p92) -- name: brackets
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_5
	local v93 = p92 or {}
	local v94 = p91:FindFirstChild("Brackets")
	if v94 then
		v94:Destroy()
	end
	local v95 = Instance.new("Frame")
	v95.Name = "Brackets"
	v95.BackgroundTransparency = 1
	v95.BorderSizePixel = 0
	v95.Size = UDim2.fromScale(1, 1)
	v95.ZIndex = v93.zIndex or p91.ZIndex + 1
	local v96 = v93.color or v_u_6.Color.ConstructInk
	for _, v97 in v_u_2.brackets(v93.stroke or v_u_5.brackets.stroke, v93.length or v_u_5.brackets.length, v93.inset or v_u_5.brackets.inset) do
		local v98 = Instance.new("Frame")
		v98.Name = v97.name
		v98.AnchorPoint = Vector2.new(v97.ax, v97.ay)
		v98.Position = UDim2.new(v97.ax, v97.ox, v97.ay, v97.oy)
		v98.Size = UDim2.fromOffset(v97.w, v97.h)
		v98.BackgroundColor3 = v96
		v98.BorderSizePixel = 0
		v98.ZIndex = v95.ZIndex
		v98.Parent = v95
	end
	v95.Parent = p91
	return v95
end
function v7.scanlines(p99, p100) -- name: scanlines
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_4, (copy) v_u_2, (copy) v_u_1
	if not v_u_3.enabled() then
		return {
			["root"] = nil,
			["destroy"] = nil,
			["destroy"] = function() -- name: destroy end
		}
	end
	local v_u_101 = p100 or {}
	local v_u_102 = v_u_5.scan
	local v_u_103 = v_u_101.height
	local v_u_104 = Instance.new("Frame")
	v_u_104.Name = "Scanlines"
	v_u_104.BackgroundTransparency = 1
	v_u_104.BorderSizePixel = 0
	v_u_104.Size = UDim2.fromScale(1, 1)
	v_u_104.ClipsDescendants = true
	v_u_104.Active = false
	v_u_104.ZIndex = v_u_101.zIndex or p99.ZIndex + 1
	local v_u_105 = 1 - (v_u_101.opacity or v_u_102.opacity)
	local v_u_106 = nil
	local function v116() -- name: build
		-- upvalues: (ref) v_u_106, (copy) v_u_104, (copy) v_u_103, (ref) v_u_4, (ref) v_u_2, (copy) v_u_101, (copy) v_u_102, (copy) v_u_105, (ref) v_u_1
		if v_u_106 then
			v_u_106:Cancel()
			v_u_106 = nil
		end
		v_u_104:ClearAllChildren()
		local v107 = v_u_103 and 1 or 1 / v_u_4.get()
		local v108 = v_u_103 or v_u_4.canvas().Y
		local v109, v110 = v_u_2.scanlineCount(v108, (v_u_101.pitch or v_u_102.pitch) * v107, v_u_102.maxLines)
		for v111 = 1, v109 do
			local v112 = Instance.new("Frame")
			v112.Name = "Line"
			v112.Position = UDim2.fromOffset(0, (v111 - 1) * v110)
			v112.Size = UDim2.new(1, 0, 0, v107)
			v112.BackgroundColor3 = Color3.new(0, 0, 0)
			v112.BackgroundTransparency = v_u_105
			v112.BorderSizePixel = 0
			v112.ZIndex = v_u_104.ZIndex
			v112.Parent = v_u_104
		end
		if v_u_101.sweep ~= false then
			local v113 = Instance.new("Frame")
			v113.Name = "Sweep"
			v113.Size = UDim2.new(1, 0, 0, v_u_102.sweepHeight)
			v113.Position = UDim2.fromOffset(0, -v_u_102.sweepHeight)
			v113.BackgroundColor3 = Color3.new(1, 1, 1)
			v113.BackgroundTransparency = 1 - v_u_102.sweepOpacity
			v113.BorderSizePixel = 0
			v113.ZIndex = v_u_104.ZIndex
			local v114 = Instance.new("UIGradient")
			v114.Rotation = 90
			v114.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) })
			v114.Parent = v113
			v113.Parent = v_u_104
			local v115 = v_u_1:Create(v113, TweenInfo.new(v_u_102.sweepPeriodS, Enum.EasingStyle.Linear, Enum.EasingDirection.In, -1), {
				["Position"] = UDim2.fromOffset(0, v108)
			})
			v115:Play()
			v_u_106 = v115
		end
	end
	v116()
	local v_u_117
	if v_u_103 == nil then
		local v_u_118 = v_u_4.Changed:Connect(v116)
		v_u_117 = function()
			-- upvalues: (copy) v_u_118
			v_u_118:Disconnect()
		end
	else
		v_u_117 = nil
	end
	v_u_104.Parent = p99
	return {
		["root"] = v_u_104,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_117, (ref) v_u_106, (copy) v_u_104
			if v_u_117 then
				v_u_117()
			end
			if v_u_106 then
				v_u_106:Cancel()
			end
			v_u_104:Destroy()
		end
	}
end
return v7