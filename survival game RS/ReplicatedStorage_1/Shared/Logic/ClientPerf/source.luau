local v_u_1 = require("../Config/Analytics")
local v_u_2 = require("./AnalyticsBuckets")
local v3 = {}
local v_u_4 = v_u_1.clientPerf
local v_u_5 = {
	["phone"] = "phone",
	["tablet"] = "tablet",
	["computer"] = "computer",
	["console"] = "console"
}
local v_u_6 = {
	["Potato"] = "Potato",
	["Low"] = "Low",
	["Mid"] = "Mid",
	["High"] = "High"
}
function v3.window(p7) -- name: window
	-- upvalues: (copy) v_u_4
	local v8 = v_u_4.bins
	return {
		["openedAt"] = nil,
		["counts"] = nil,
		["frames"] = 0,
		["openedAt"] = p7,
		["counts"] = table.create(v8, 0)
	}
end
function v3.add(p9, p10) -- name: add
	-- upvalues: (copy) v_u_4
	local v11
	if type(p10) == "number" and (p10 == p10 and p10 ~= (1 / 0)) then
		v11 = p10 ~= (-1 / 0)
	else
		v11 = false
	end
	if v11 and p10 >= 0 then
		local v12 = p10 * 1000 / v_u_4.binMs
		local v13 = math.floor(v12) + 1
		local v14 = v_u_4.bins
		local v15 = math.clamp(v13, 1, v14)
		local v16 = p9.counts
		v16[v15] = v16[v15] + 1
		p9.frames = p9.frames + 1
	end
end
local function v_u_25(p17, p18) -- name: frameMs
	-- upvalues: (copy) v_u_4
	local v19 = p17.frames * p18
	local v20 = math.ceil(v19)
	local v21 = math.max(1, v20)
	local v22 = 0
	for v23, v24 in p17.counts do
		v22 = v22 + v24
		if v21 > v22 then
			continue
		end
		if v_u_4.bins <= v23 then
			return (v_u_4.bins - 1) * v_u_4.binMs
		else
			return (v23 - 0.5) * v_u_4.binMs
		end
	end
	return (v_u_4.bins - 1) * v_u_4.binMs
end
function v3.close(p26) -- name: close
	-- upvalues: (copy) v_u_4, (copy) v_u_25
	if p26.frames < v_u_4.minFrames then
		return nil, nil
	end
	local v27 = v_u_25(p26, 0.5)
	local v28 = v_u_4.maxFps
	local v29 = 1000 / math.max(v27, 0.001)
	local v30 = math.min(v28, v29)
	local v31 = v_u_25(p26, 1 - v_u_4.lowPercentile / 100)
	local v32 = v_u_4.maxFps
	local v33 = 1000 / math.max(v31, 0.001)
	local v34 = math.min(v32, v33)
	return v30, math.min(v34, v30)
end
function v3.device(p35, p36, p37) -- name: device
	return p35 == "computer" and "computer" or (p35 == "console" and "console" or (p37 < p36 and "tablet" or "phone"))
end
function v3.payload(p38, p39, p40, p41, p42) -- name: payload
	local v43 = {}
	local v44 = p38 * 10 + 0.5
	v43.fps = math.floor(v44) / 10
	local v45 = math.min(p39, p38) * 10 + 0.5
	v43.low = math.floor(v45) / 10
	local v46 = p40 + 0.5
	v43.memory = math.floor(v46)
	v43.device = p41
	v43.tier = p42
	return v43
end
function v3.check(p47) -- name: check
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_6
	if type(p47) == "table" then
		local v48 = rawget(p47, "fps")
		local v49 = rawget(p47, "low")
		local v50 = rawget(p47, "memory")
		local v51 = rawget(p47, "device")
		local v52 = rawget(p47, "tier")
		local v53
		if type(v48) == "number" and (v48 == v48 and v48 ~= (1 / 0)) then
			v53 = v48 ~= (-1 / 0)
		else
			v53 = false
		end
		if v53 and (v48 > 0 and v_u_4.maxFps >= v48) then
			local v54
			if type(v49) == "number" and (v49 == v49 and v49 ~= (1 / 0)) then
				v54 = v49 ~= (-1 / 0)
			else
				v54 = false
			end
			if v54 and (v49 > 0 and v48 >= v49) then
				local v55
				if type(v50) == "number" and (v50 == v50 and v50 ~= (1 / 0)) then
					v55 = v50 ~= (-1 / 0)
				else
					v55 = false
				end
				if v55 and (v50 >= 0 and v_u_4.maxMemoryMb >= v50) then
					local v56
					if type(v51) == "string" then
						v56 = v_u_5[v51]
					else
						v56 = nil
					end
					if v56 == nil then
						return nil, "Device"
					else
						local v57
						if type(v52) == "string" then
							v57 = v_u_6[v52]
						else
							v57 = nil
						end
						if v57 == nil then
							return nil, "Tier"
						else
							return {
								["fps"] = v48,
								["low"] = v49,
								["memory"] = v50,
								["device"] = v56,
								["tier"] = v57
							}, nil
						end
					end
				else
					return nil, "Memory"
				end
			else
				return nil, "Low"
			end
		else
			return nil, "Fps"
		end
	else
		return nil, "Shape"
	end
end
function v3.event(p58, p59) -- name: event
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v60 = v_u_1.scales
	local v61 = ("%*_%*"):format(p58.device, (string.lower(p58.tier)))
	local v62 = ("%*_%*"):format(v_u_2.bucket(p58.low, v60.perfLowFps), (v_u_2.bucket(p58.memory, v60.perfMemory)))
	local v63, v64 = v_u_2.fields("ClientPerf", v61, p59, v62)
	if v63 == nil then
		return nil, v64
	end
	local v65 = {}
	local v66 = p58.fps + 0.5
	v65.value = math.floor(v66)
	v65.fields = v63
	return v65, nil
end
function v3.due(p67, p68, p69) -- name: due
	return p67 == nil and true or p69 <= p68 - p67
end
return v3