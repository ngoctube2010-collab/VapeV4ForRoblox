local v_u_22 = {
	["new"] = function(p1) -- name: new
		local v2 = math.floor(p1)
		local v3 = math.max(2, v2)
		return {
			["capacity"] = nil,
			["count"] = 0,
			["newest"] = 0,
			["times"] = nil,
			["xs"] = nil,
			["ys"] = nil,
			["zs"] = nil,
			["yaws"] = nil,
			["lowers"] = nil,
			["eyes"] = nil,
			["capacity"] = v3,
			["times"] = table.create(v3, 0),
			["xs"] = table.create(v3, 0),
			["ys"] = table.create(v3, 0),
			["zs"] = table.create(v3, 0),
			["yaws"] = table.create(v3, 0),
			["lowers"] = table.create(v3, 0),
			["eyes"] = table.create(v3, 0)
		}
	end,
	["push"] = function(p4, p5, p6, p7, p8, p9, p10, p11) -- name: push
		local v12
		if p4.count > 0 and p5 <= p4.times[p4.newest] then
			if p5 < p4.times[p4.newest] then
				return
			end
			v12 = p4.newest
		else
			v12 = p4.newest % p4.capacity + 1
			p4.newest = v12
			local v13 = p4.count + 1
			local v14 = p4.capacity
			p4.count = math.min(v13, v14)
		end
		p4.times[v12] = p5
		p4.xs[v12] = p6
		p4.ys[v12] = p7
		p4.zs[v12] = p8
		p4.yaws[v12] = p9 or 0
		p4.lowers[v12] = p10 or 0
		p4.eyes[v12] = p11 or 0
	end,
	["clear"] = function(p15) -- name: clear
		p15.count = 0
		p15.newest = 0
	end,
	["count"] = function(p16) -- name: count
		return p16.count
	end,
	["oldest"] = function(p17) -- name: oldest
		if p17.count > 0 then
			return p17.times[(p17.newest - p17.count + 1 - 1) % p17.capacity + 1]
		else
			return nil
		end
	end,
	["newest"] = function(p18) -- name: newest
		if p18.count > 0 then
			return p18.times[p18.newest]
		else
			return nil
		end
	end,
	["lerpAngle"] = function(p19, p20, p21) -- name: lerpAngle
		return p19 + ((p20 - p19 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * p21
	end
}
local function v_u_27(p23, p24, p25, p26) -- name: snapshot
	return {
		["time"] = p25,
		["x"] = p23.xs[p24],
		["y"] = p23.ys[p24],
		["z"] = p23.zs[p24],
		["yaw"] = p23.yaws[p24],
		["lower"] = p23.lowers[p24],
		["eye"] = p23.eyes[p24],
		["clamped"] = p26
	}
end
function v_u_22.sample(p28, p29) -- name: sample
	-- upvalues: (copy) v_u_27, (copy) v_u_22
	local v30 = p28.count
	if v30 == 0 then
		return nil
	end
	local v31 = (p28.newest - p28.count + 1 - 1) % p28.capacity + 1
	if p29 <= p28.times[v31] then
		return v_u_27(p28, v31, p29, p29 < p28.times[v31])
	end
	if p28.times[p28.newest] <= p29 then
		return v_u_27(p28, p28.newest, p29, p28.times[p28.newest] < p29)
	end
	local v32 = 1
	while v30 - v32 > 1 do
		local v33 = (v32 + v30) // 2
		if p28.times[(p28.newest - p28.count + v33 - 1) % p28.capacity + 1] <= p29 then
			v32 = v33
			v33 = v30
		end
		v30 = v33
	end
	local v34 = (p28.newest - p28.count + v32 - 1) % p28.capacity + 1
	local v35 = (p28.newest - p28.count + v30 - 1) % p28.capacity + 1
	local v36 = p28.times[v34]
	local v37 = p28.times[v35]
	local v38 = v36 >= v37 and 0 or (p29 - v36) / (v37 - v36)
	return {
		["time"] = nil,
		["x"] = nil,
		["y"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["lower"] = nil,
		["eye"] = nil,
		["clamped"] = false,
		["time"] = p29,
		["x"] = p28.xs[v34] + (p28.xs[v35] - p28.xs[v34]) * v38,
		["y"] = p28.ys[v34] + (p28.ys[v35] - p28.ys[v34]) * v38,
		["z"] = p28.zs[v34] + (p28.zs[v35] - p28.zs[v34]) * v38,
		["yaw"] = v_u_22.lerpAngle(p28.yaws[v34], p28.yaws[v35], v38),
		["lower"] = p28.lowers[v34] + (p28.lowers[v35] - p28.lowers[v34]) * v38,
		["eye"] = p28.eyes[v34] + (p28.eyes[v35] - p28.eyes[v34]) * v38
	}
end
function v_u_22.window(p39, p40, p41) -- name: window
	-- upvalues: (copy) v_u_22, (copy) v_u_27
	local v42 = {}
	local v43 = v_u_22.sample(p39, (math.min(p40, p41)))
	if v43 == nil then
		return v42
	end
	table.insert(v42, v43)
	local v44 = math.max(p40, p41)
	if v44 <= v43.time then
		return v42
	end
	for v45 = 1, p39.count do
		local v46 = (p39.newest - p39.count + v45 - 1) % p39.capacity + 1
		local v47 = p39.times[v46]
		if v43.time >= v47 or v47 >= v44 then
			continue
		end
		local v48 = v_u_27(p39, v46, v47, false)
		table.insert(v42, v48)
	end
	local v49 = v_u_22.sample(p39, v44)
	table.insert(v42, v49)
	return v42
end
function v_u_22.place(p50, p51, p52, p53) -- name: place
	local v54 = p50.yaw
	local v55 = math.cos(v54)
	local v56 = p50.yaw
	local v57 = math.sin(v56)
	return p50.x + p51 * v55 + p53 * v57, p50.y + p52, p50.z - p51 * v57 + p53 * v55
end
function v_u_22.path(p58, p59, p60, p61, p62, p63, p64) -- name: path
	-- upvalues: (copy) v_u_22
	local v65 = {}
	for _, v66 in v_u_22.window(p58, p59, p60) do
		local v67, v68, v69 = v_u_22.place(v66, p61, p62, p63)
		table.insert(v65, v67)
		table.insert(v65, v68)
		table.insert(v65, v69)
		if not p64 or v66.lower >= 0 then
			continue
		end
		table.insert(v65, v67)
		local v70 = v68 + v66.lower
		table.insert(v65, v70)
		table.insert(v65, v69)
	end
	return v65
end
function v_u_22.eyePath(p71, p72, p73, p74, p75, p76, p77) -- name: eyePath
	-- upvalues: (copy) v_u_22
	local v78 = 0
	for _, v79 in v_u_22.window(p71, p72 - math.max(0, p77), p73) do
		local v80 = v79.eye
		v78 = math.max(v78, v80)
	end
	local v81 = {}
	for _, v82 in v_u_22.window(p71, p72, p73) do
		local v83, v84, v85 = v_u_22.place(v82, p74, p75, p76)
		table.insert(v81, v83)
		table.insert(v81, v84)
		table.insert(v81, v85)
		if v78 <= 0 then
			continue
		end
		table.insert(v81, v83)
		local v86 = v84 - v78
		table.insert(v81, v86)
		table.insert(v81, v85)
	end
	return v81
end
function v_u_22.yawOf(p87, p88) -- name: yawOf
	local v89 = -p87
	local v90 = -p88
	return math.atan2(v89, v90)
end
return v_u_22