local v1 = 0.5
local v2 = 0
local v_u_3 = 1.100004070842896
local v_u_4 = {}
for _ = 1, 60 do
	local v5 = v2 + (v1 - v2) / 3
	local v6 = v1 - (v1 - v2) / 3
	local v7 = 6.283185307179586 * v5
	local v8 = math.sin(v7) * (1 - v5) * (1 - v5)
	local v9 = 6.283185307179586 * v6
	if v8 < math.sin(v9) * (1 - v6) * (1 - v6) then
		v2 = v5
	else
		v1 = v6
	end
end
local v10 = (v2 + v1) / 2
local v11 = 6.283185307179586 * v10
local v_u_12 = math.sin(v11) * (1 - v10) * (1 - v10)
function v_u_4.peak(p13) -- name: peak
	-- upvalues: (copy) v_u_3
	local v14 = p13.popFrom
	local v15 = p13.popFrom + (1 - p13.popFrom) * v_u_3
	return math.max(1, v14, v15)
end
function v_u_4.stage(p16, p17) -- name: stage
	-- upvalues: (copy) v_u_4
	local v18 = p16.w
	local v19 = p16.h
	local v20 = math.min(v18, v19)
	local v21 = p17.least * p16.slot
	local v22 = p17.share * v20
	local v23 = p17.most
	local v24 = math.max(v23, v21)
	local v25 = math.clamp(v22, v21, v24)
	local v26 = v_u_4.peak(p17)
	local v27 = p16.cross - p17.crossClear
	local v28 = p16.top + p17.gap
	local v29 = v27 - v28
	local v30 = math.max(v29, 0)
	local v31 = v30 / v26
	local v32 = math.min(v25, v31)
	if v21 <= v32 then
		return {
			["x"] = p16.x,
			["y"] = v28 + v30 / 2,
			["size"] = v32
		}
	end
	local v33 = v27 - p16.top
	local v34 = math.max(v33, 0) / v26
	local v35 = math.min(v21, v34)
	return {
		["x"] = p16.x,
		["y"] = v27 - v35 * v26 / 2,
		["size"] = v35
	}
end
function v_u_4.duration(p36) -- name: duration
	return p36.holdS + p36.glideS + p36.settleS
end
function v_u_4.pose(p37, p38, p39, p40, p41) -- name: pose
	-- upvalues: (copy) v_u_4, (copy) v_u_12
	if v_u_4.duration(p40) <= p37 then
		return p39.x, p39.y, p39.size, "done"
	elseif p41 then
		if p37 < p40.holdS then
			return p38.x, p38.y, p38.size, "hold"
		else
			return p39.x, p39.y, p39.size, "done"
		end
	else
		if p37 < p40.popS then
			local v42 = math.max(p37, 0)
			local v43 = p40.popS
			local v44 = v42 / math.max(v43, 1e-6)
			local v45 = math.clamp(v44, 0, 1) - 1
			local v46 = v45 * 2.70158 * v45 * v45 + 1 + v45 * 1.70158 * v45
			local v47 = p40.popFrom + (1 - p40.popFrom) * v46
			return p38.x, p38.y, p38.size * v47, "pop"
		end
		if p37 < p40.holdS then
			return p38.x, p38.y, p38.size, "hold"
		end
		local v48 = p40.holdS + p40.glideS
		if p37 >= v48 then
			local v49 = p37 - v48
			local v50 = p40.settleS
			local v51 = v49 / math.max(v50, 1e-6)
			local v52 = p39.x
			local v53 = p39.y
			local v54 = p39.size
			local v55 = p40.settle
			local v56 = math.clamp(v51, 0, 1)
			local v57 = 6.283185307179586 * v56
			return v52, v53, v54 * (1 - v55 * (math.sin(v57) * (1 - v56) * (1 - v56)) / v_u_12), "settle"
		end
		local v58 = p37 - p40.holdS
		local v59 = p40.glideS
		local v60 = v58 / math.max(v59, 1e-6)
		local v61 = math.clamp(v60, 0, 1)
		local v62
		if v61 < 0.5 then
			v62 = v61 * 4 * v61 * v61
		else
			local v63 = v61 * -2 + 2
			v62 = 1 - v63 * v63 * v63 / 2
		end
		local v64 = p38.x + (p39.x - p38.x) * v62
		local v65 = p38.y + (p39.y - p38.y) * v62
		local v66 = p38.size
		local v67 = p39.size
		local v68 = p38.size
		return v64, v65, v66 * (v67 / math.max(v68, 1e-6)) ^ v62, "glide"
	end
end
function v_u_4.covers(p69) -- name: covers
	return (p69 == "pop" or p69 == "hold") and true or p69 == "glide"
end
function v_u_4.rings(p70, p71, p72) -- name: rings
	local v73 = 0
	for v74 = 0, p72.pulses - 1 do
		local v75 = v74 * p72.pulseEveryS
		if p70 >= v75 or v75 > p71 then
			continue
		end
		v73 = v73 + 1
	end
	local v76 = p72.holdS + p72.glideS
	if p72.landRing and (p70 < v76 and v76 <= p71) then
		v73 = v73 + 1
	end
	return v73
end
return v_u_4