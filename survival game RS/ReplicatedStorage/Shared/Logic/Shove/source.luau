local v_u_1 = {}
local function v_u_8(p2, p3) -- name: walkOf
	local v4 = p2.wa * p2.wa + p2.wc * p2.wc
	local v5 = math.sqrt(v4)
	if v5 >= 0.1 then
		return p2.wa / v5, p2.wc / v5
	else
		local v6 = p2.va * p2.va + p2.vc * p2.vc
		local v7 = math.sqrt(v6)
		if v7 < p3 or v7 < 1e-6 then
			return nil, nil
		else
			return p2.va / v7, p2.vc / v7
		end
	end
end
function v_u_1.push(p9, p10, p11, p12) -- name: push
	-- upvalues: (copy) v_u_8
	local v13 = {
		["ap"] = 0,
		["an"] = 0,
		["cp"] = 0,
		["cn"] = 0
	}
	local v14 = {}
	for v15, v16 in p10 do
		local v17 = v16.y
		if math.abs(v17) > p9.hy + p11.band then
			continue
		end
		local v18, v19 = v_u_8(v16, p11.walk)
		if v18 == nil or v19 == nil then
			continue
		end
		local v20 = v16.a - p9.a
		local v21 = v16.c - p9.c
		if math.abs(v21) <= p9.hc + p11.half and math.abs(v20) >= p9.ha * 0.5 then
			local v22 = math.abs(v20) - p9.ha - p11.half
			local v23 = v20 < 0 and 1 or -1
			if v22 <= p11.reach and v18 * v23 >= p11.cone then
				local v24 = v23 > 0 and "ap" or "an"
				v13[v24] = v13[v24] + 1
				v14[v24] = v15
			end
		end
		if not p12 or (math.abs(v20) > p9.ha + p11.half or math.abs(v21) < p9.hc * 0.5) then
			continue
		end
		local v25 = math.abs(v21) - p9.hc - p11.half
		local v26 = v21 < 0 and 1 or -1
		if v25 > p11.reach or v19 * v26 < p11.cone then
			continue
		end
		local v27 = v26 > 0 and "cp" or "cn"
		v13[v27] = v13[v27] + 1
		v14[v27] = v15
	end
	local v28 = v13.ap - v13.an
	local v29 = v13.cp - v13.cn
	if v28 == 0 and v29 == 0 then
		return 0, 0, nil
	end
	if math.abs(v28) > math.abs(v29) then
		local v30 = v28 > 0 and "ap" or "an"
		return v28 > 0 and 1 or -1, 0, v14[v30]
	end
	if math.abs(v29) <= math.abs(v28) then
		return 0, 0, nil
	end
	local v31 = v29 > 0 and "cp" or "cn"
	return 0, v29 > 0 and 1 or -1, v14[v31]
end
function v_u_1.rail(p32, p33, p34, p35, p36, p37) -- name: rail
	if p33 == 0 or p33 < 0 and not p37 then
		return p32
	end
	local v38 = p32 + (p33 > 0 and 1 or -1) * p34 * p35
	return math.clamp(v38, 0, p36)
end
function v_u_1.key(p39, p40) -- name: key
	return ("%*:%*"):format(p39, p40)
end
function v_u_1.cell(p41, p42, p43, p44, p45, p46) -- name: cell
	-- upvalues: (copy) v_u_1
	if p44 == 0 == (p45 == 0) then
		return nil, nil
	else
		local v47 = p42 + (p44 > 0 and 1 or (p44 < 0 and -1 or 0))
		local v48 = p43 + (p45 > 0 and 1 or (p45 < 0 and -1 or 0))
		if v47 < 1 or (v48 < 1 or (p41.w < v47 or p41.h < v48)) then
			return nil, nil
		else
			local v49 = v_u_1.key(v47, v48)
			if p46[v49] or p41.blocked and table.find(p41.blocked, v49) then
				return nil, nil
			else
				return v47, v48
			end
		end
	end
end
function v_u_1.sweep(p50, p51, p52, p53) -- name: sweep
	local v54 = {}
	local v55 = math.min(p51, p52)
	local v56 = math.max(p51, p52)
	local v57 = p50.hc + p53.pad
	if p51 + 1e-6 < p52 then
		local v58 = {
			["a0"] = p51 + p50.ha,
			["a1"] = p52 + p50.ha + p53.pad,
			["c0"] = p50.c - v57,
			["c1"] = p50.c + v57,
			["y0"] = -p50.hy + p53.floor,
			["y1"] = p50.hy + p53.pad
		}
		table.insert(v54, v58)
	elseif p52 < p51 - 1e-6 then
		local v59 = {
			["a0"] = p52 - p50.ha - p53.pad,
			["a1"] = p51 - p50.ha,
			["c0"] = p50.c - v57,
			["c1"] = p50.c + v57,
			["y0"] = -p50.hy + p53.floor,
			["y1"] = p50.hy + p53.pad
		}
		table.insert(v54, v59)
	end
	local v60 = {
		["a0"] = nil,
		["a1"] = nil,
		["c0"] = nil,
		["c1"] = nil,
		["y0"] = nil,
		["y1"] = nil,
		["feet"] = true,
		["a0"] = v55 - p50.ha,
		["a1"] = v56 + p50.ha,
		["c0"] = p50.c - p50.hc,
		["c1"] = p50.c + p50.hc,
		["y0"] = p50.hy - p53.floor,
		["y1"] = p50.hy + p53.up
	}
	table.insert(v54, v60)
	return v54
end
function v_u_1.blocked(p61, p62, p63) -- name: blocked
	for v64, v65 in p62 do
		local v66 = v65.a - p63.r
		local v67 = v65.a + p63.r
		local v68 = v65.c - p63.r
		local v69 = v65.c + p63.r
		local v70 = v65.y - p63.below
		for _, v71 in p61 do
			local v72 = v65.y + p63.above
			if v71.feet then
				v72 = v70
			end
			if v71.a0 >= v67 or (v66 >= v71.a1 or (v71.c0 >= v69 or (v68 >= v71.c1 or (v71.y0 > v72 or v70 > v71.y1)))) then
				continue
			end
			return v64
		end
	end
	return nil
end
function v_u_1.done(p73, p74, p75) -- name: done
	return p74 - (p75 or 0.05) <= p73
end
return v_u_1