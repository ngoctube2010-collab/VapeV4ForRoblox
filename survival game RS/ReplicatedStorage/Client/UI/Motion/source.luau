local v_u_1 = game:GetService("GuiService")
local v_u_2 = game:GetService("TweenService")
local v_u_3 = require(script.Parent.Theme)
local v_u_4 = {}
local v_u_5 = false
local function v6()
	-- upvalues: (ref) v_u_5, (copy) v_u_1
	v_u_5 = v_u_1.ReducedMotionEnabled
	v_u_1:GetPropertyChangedSignal("ReducedMotionEnabled"):Connect(function()
		-- upvalues: (ref) v_u_5, (ref) v_u_1
		v_u_5 = v_u_1.ReducedMotionEnabled
	end)
end
pcall(v6)
local v_u_7 = false
function v_u_4.enabled() -- name: enabled
	-- upvalues: (ref) v_u_5, (ref) v_u_7
	local v8 = not v_u_5
	if v8 then
		v8 = not v_u_7
	end
	return v8
end
function v_u_4.setPlain(p9) -- name: setPlain
	-- upvalues: (ref) v_u_7
	v_u_7 = p9
end
local v_u_10 = {}
local v_u_11 = false
function v_u_4.devFreeze(p12) -- name: devFreeze
	-- upvalues: (ref) v_u_11, (copy) v_u_10
	if p12 ~= v_u_11 then
		v_u_11 = p12
		for _, v13 in v_u_10 do
			for _, v14 in v13 do
				if p12 then
					v14.tween:Pause()
				else
					v14.tween:Play()
				end
			end
		end
	end
end
local function v_u_22(p15, p16) -- name: cancelOverlap
	-- upvalues: (copy) v_u_10
	local v17 = v_u_10[p15]
	if v17 then
		for v18 in p16 do
			local v19 = v17[v18]
			if not v19 then
				continue
			end
			local v20 = v_u_10[p15]
			if v20 then
				for _, v21 in v19.props do
					if v20[v21] ~= v19 then
						continue
					end
					v20[v21] = nil
				end
				if next(v20) == nil then
					v_u_10[p15] = nil
				end
			end
			v19.tween:Cancel()
		end
	end
end
function v_u_4.cancel(p23) -- name: cancel
	-- upvalues: (copy) v_u_10
	local v24 = v_u_10[p23]
	if v24 then
		local v25 = {}
		for _, v26 in v24 do
			if table.find(v25, v26) then
				continue
			end
			table.insert(v25, v26)
		end
		for _, v27 in v25 do
			local v28 = v_u_10[p23]
			if v28 then
				for _, v29 in v27.props do
					if v28[v29] ~= v27 then
						continue
					end
					v28[v29] = nil
				end
				if next(v28) == nil then
					v_u_10[p23] = nil
				end
			end
			v27.tween:Cancel()
		end
	end
end
function v_u_4.set(p30, p31) -- name: set
	-- upvalues: (copy) v_u_22
	v_u_22(p30, p31)
	for v32, v33 in p31 do
		p30[v32] = v33
	end
end
function v_u_4.to(p_u_34, p35, p36, p37, p38) -- name: to
	-- upvalues: (ref) v_u_5, (ref) v_u_7, (copy) v_u_4, (copy) v_u_22, (copy) v_u_2, (copy) v_u_10, (ref) v_u_11
	if v_u_5 or (v_u_7 or (p35 <= 0 or not p_u_34:IsDescendantOf(game))) then
		v_u_4.set(p_u_34, p36)
		return nil
	end
	v_u_22(p_u_34, p36)
	local v39 = v_u_2:Create(p_u_34, TweenInfo.new(p35, p37 or Enum.EasingStyle.Quint, p38 or Enum.EasingDirection.Out), p36)
	local v40 = {}
	local v41 = v_u_10[p_u_34]
	if not v41 then
		v41 = {}
		v_u_10[p_u_34] = v41
	end
	local v_u_42 = {
		["tween"] = v39,
		["props"] = v40
	}
	for v43 in p36 do
		table.insert(v40, v43)
		v41[v43] = v_u_42
	end
	v39.Completed:Once(function()
		-- upvalues: (copy) p_u_34, (copy) v_u_42, (ref) v_u_10
		local v44 = p_u_34
		local v45 = v_u_42
		local v46 = v_u_10[v44]
		if v46 then
			for _, v47 in v45.props do
				if v46[v47] ~= v45 then
					continue
				end
				v46[v47] = nil
			end
			if next(v46) == nil then
				v_u_10[v44] = nil
			end
		end
	end)
	p_u_34.Destroying:Once(function()
		-- upvalues: (ref) v_u_10, (copy) p_u_34
		v_u_10[p_u_34] = nil
	end)
	if not v_u_11 then
		v39:Play()
	end
	return v39
end
function v_u_4.delay(p48, p49) -- name: delay
	return task.delay(p48, p49)
end
function v_u_4.slamIn(p50, p51, p52, p53) -- name: slamIn
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	p50.Scale = p52 or 1.85
	v_u_4.to(p50, v_u_3.Motion.Slam, {
		["Scale"] = p53 or 1
	}, Enum.EasingStyle.Back)
	if p51 then
		p51.GroupTransparency = 1
		v_u_4.to(p51, v_u_3.Motion.Fast, {
			["GroupTransparency"] = 0
		}, Enum.EasingStyle.Quad)
	end
end
function v_u_4.pop(p54, p55) -- name: pop
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	p54.Scale = p55 or 1.18
	v_u_4.to(p54, v_u_3.Motion.Medium, {
		["Scale"] = 1
	}, Enum.EasingStyle.Back)
end
function v_u_4.slideIn(p56, p57, p58, p59) -- name: slideIn
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	p56.Position = p57 + UDim2.fromOffset(p58.X, p58.Y)
	v_u_4.to(p56, v_u_3.Motion.Slide, {
		["Position"] = p57
	}, Enum.EasingStyle.Quint)
	if p59 then
		p59.GroupTransparency = 1
		v_u_4.to(p59, v_u_3.Motion.Fast, {
			["GroupTransparency"] = 0
		}, Enum.EasingStyle.Quad)
	end
end
function v_u_4.fadeOut(p60, p61, p_u_62) -- name: fadeOut
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v63 = v_u_4.to(p60, p61 or v_u_3.Motion.Slow, {
		["GroupTransparency"] = 1
	}, Enum.EasingStyle.Quad)
	if p_u_62 then
		if v63 then
			v63.Completed:Once(function(p64)
				-- upvalues: (copy) p_u_62
				if p64 == Enum.PlaybackState.Completed then
					p_u_62()
				end
			end)
		else
			p_u_62()
		end
	else
		return
	end
end
return v_u_4