local v_u_1 = {}
local v2 = require("../Config/Map/Mechanics").glass.look
local v_u_3 = v2.trim
local v_u_4 = v2.sparkle
function v_u_1.trim(p5, p6, p7, p8) -- name: trim
	-- upvalues: (copy) v_u_3
	local v9 = {}
	if p5 <= 0 or p6 <= 0 then
		return v9
	end
	local v10 = v_u_3.rim.width
	local v11 = math.min(p5, p6) / 2
	local v12 = math.min(v10, v11)
	local v13 = p7 * 2 + 2 * v_u_3.rim.proud
	local v14 = {
		["kind"] = "rim",
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["roll"] = 0,
		["y"] = p6 - v12 / 2,
		["sx"] = p5 * 2,
		["sy"] = v12,
		["sz"] = v13
	}
	table.insert(v9, v14)
	local v15 = {
		["kind"] = "rim",
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["roll"] = 0,
		["y"] = -p6 + v12 / 2,
		["sx"] = p5 * 2,
		["sy"] = v12,
		["sz"] = v13
	}
	table.insert(v9, v15)
	local v16 = {
		["kind"] = "rim",
		["x"] = nil,
		["y"] = 0,
		["z"] = 0,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["roll"] = 0,
		["x"] = p5 - v12 / 2,
		["sx"] = v12,
		["sy"] = p6 * 2 - v12 * 2,
		["sz"] = v13
	}
	table.insert(v9, v16)
	local v17 = {
		["kind"] = "rim",
		["x"] = nil,
		["y"] = 0,
		["z"] = 0,
		["sx"] = nil,
		["sy"] = nil,
		["sz"] = nil,
		["roll"] = 0,
		["x"] = -p5 + v12 / 2,
		["sx"] = v12,
		["sy"] = p6 * 2 - v12 * 2,
		["sz"] = v13
	}
	table.insert(v9, v17)
	local v18 = p5 - v12
	local v19 = p6 - v12
	local v20 = v_u_3.glints
	local v21 = v20.angleDeg
	local v22 = math.rad(v21)
	local v23 = math.cos(v22)
	local v24 = math.abs(v23)
	local v25 = math.sin(v22)
	local v26 = math.abs(v25)
	local v27 = math.min(p5, p6) * 2
	local v28 = p7 * 2 + 2 * v20.proud
	local v29
	if p8 then
		v29 = -p6 + v20.over
	else
		v29 = nil
	end
	for _, v30 in v20.bars do
		local v31 = v30.x * p5
		local v32 = v30.y * p6
		local v33 = v30.width
		local v34 = v30.length * v27 / 2
		if v24 > 1e-6 then
			local v35 = (v18 - math.abs(v31) - v33 / 2 * v26) / v24
			v34 = math.min(v34, v35)
		end
		if v26 > 1e-6 then
			local v36 = (v19 - math.abs(v32) - v33 / 2 * v24) / v26
			v34 = math.min(v34, v36)
		end
		if v29 ~= nil then
			if v26 > 1e-6 then
				local v37 = (v32 - v29 - v33 / 2 * v24) / v26
				v34 = math.min(v34, v37)
			elseif v32 - v33 / 2 * v24 < v29 then
				continue
			end
		end
		if 2 * v34 <= v33 then
			continue
		end
		local v38 = {
			["kind"] = "glint",
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["sx"] = nil,
			["sy"] = nil,
			["sz"] = nil,
			["roll"] = nil,
			["x"] = v31,
			["y"] = v32,
			["sx"] = 2 * v34,
			["sy"] = v33,
			["sz"] = v28,
			["roll"] = v22
		}
		table.insert(v9, v38)
	end
	return v9
end
function v_u_1.budget(p39) -- name: budget
	-- upvalues: (copy) v_u_3
	return v_u_3.near[p39] or 0, v_u_3.max[p39] or 0
end
function v_u_1.viewHalf(p40, p41) -- name: viewHalf
	-- upvalues: (copy) v_u_3
	local v42 = math.clamp(p40, 1, 120) / 2
	local v43 = math.rad(v42)
	local v44 = math.tan(v43)
	local v45 = p41 <= 0 and 1.7777777777777777 or p41
	local v46 = v45 * v45 + 1
	local v47 = v44 * math.sqrt(v46)
	local v48 = math.atan(v47)
	local v49 = math.deg(v48) + v_u_3.view.marginDeg
	return math.min(180, v49)
end
function v_u_1.inView(p50, p51, p52, p53) -- name: inView
	if p51 <= p52 then
		return true
	end
	local v54 = math.clamp(p50, -1, 1)
	local v55 = math.acos(v54)
	local v56 = math.deg(v55)
	local v57 = math.max(p52, 0)
	local v58 = math.max(p51, 0.001)
	local v59 = math.atan2(v57, v58)
	return v56 <= p53 + math.deg(v59)
end
function v_u_1.pick(p_u_60, p61, p62, p63) -- name: pick
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	local v64 = {}
	if p61 <= 0 or p62 <= 0 then
		return v64
	end
	local v65 = v_u_3.hold.studs
	local v66 = v_u_3.hold.places
	local v67 = {}
	local v_u_68 = {}
	for v69, v70 in p_u_60 do
		if v70.d > p61 and (not v70.held or v70.d > p61 + v65) then
			continue
		end
		table.insert(v67, v69)
		v_u_68[v69] = v_u_1.inView(v70.ahead, v70.d, v70.radius, p63)
	end
	table.sort(v67, function(p71, p72)
		-- upvalues: (copy) v_u_68, (copy) p_u_60
		if v_u_68[p71] == v_u_68[p72] then
			local v73 = p_u_60[p71].d
			local v74 = p_u_60[p72].d
			if v73 == v74 then
				return p71 < p72
			else
				return v73 < v74
			end
		else
			return v_u_68[p71] == true
		end
	end)
	for v75, v76 in v67 do
		local v77 = p_u_60[v76]
		if (v75 > p62 or v77.d > p61) and (not v77.held or v75 > p62 + v66) then
			continue
		end
		table.insert(v64, v76)
	end
	return v64
end
function v_u_1.sparkles(p78, p79) -- name: sparkles
	-- upvalues: (copy) v_u_4
	if p79 then
		p79 = v_u_4.tiers[p78] == true
	end
	return p79
end
function v_u_1.sees(p80, p81, p82) -- name: sees
	-- upvalues: (copy) v_u_4
	local v83
	if p80 <= v_u_4.near then
		local v84 = v_u_4.coneDeg
		local v85 = math.rad(v84)
		if math.cos(v85) <= p81 then
			v83 = math.abs(p82) >= v_u_4.facing
		else
			v83 = false
		end
	else
		v83 = false
	end
	return v83
end
function v_u_1.sparkleAt(p86, p87, p88, p89) -- name: sparkleAt
	-- upvalues: (copy) v_u_4
	local v90 = p89 < 0 and -1 or 1
	local v91 = v_u_4.x * p86
	local v92 = v_u_4.y * p87
	local v93 = v_u_4.length
	local v94 = (p86 - math.abs(v91)) * 2
	local v95 = (p87 - math.abs(v92)) * 2
	local v96 = math.min(v93, v94, v95)
	local v97 = math.max(0, v96)
	return v91, v92, v90 * (p88 + v_u_4.proud), v97
end
function v_u_1.wait(p98) -- name: wait
	-- upvalues: (copy) v_u_4
	local v99 = v_u_4.everyS[1]
	return v99 + (v_u_4.everyS[2] - v99) * math.clamp(p98, 0, 1)
end
return v_u_1