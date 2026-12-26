require("./MeleeAssist")
local v_u_28 = {
	["on"] = function(p1, p2, p3) -- name: on
		if p1 ~= "touch" or p2 ~= "THIRD" and p2 ~= "FIRST" then
			p3 = false
		end
		return p3
	end,
	["fade"] = function(p4, p5) -- name: fade
		local v6 = p5.fade
		if v6 == nil or v6 >= 1 then
			return p4 <= p5.cone and 1 or 0
		end
		local v7 = p5.cone * math.clamp(v6, 0, 1)
		if p4 <= v7 then
			return 1
		end
		local v8 = p5.cone - p4
		local v9 = p5.cone - v7
		local v10 = v8 / math.max(v9, 1e-6)
		local v11 = math.clamp(v10, 0, 1)
		return v11 * v11 * (3 - v11 * 2)
	end,
	["spammed"] = function(p12, p13, p14) -- name: spammed
		if p13 == nil then
			return false
		end
		local v15 = p12 - p13
		local v16
		if v15 == v15 then
			v16 = v15 <= p14
		else
			v16 = false
		end
		return v16
	end,
	["rules"] = function(p17, p18, p19, p20, p21) -- name: rules
		return p18 and p19.classes[p17] or (p20[p17] or p21)
	end,
	["yawTo"] = function(p22, p23) -- name: yawTo
		local v24 = p23.x - p22.x
		local v25 = p23.z - p22.z
		if v24 * v24 + v25 * v25 < 1e-8 then
			return nil
		end
		local v26 = -v24
		local v27 = -v25
		return math.atan2(v26, v27)
	end
}
local function v_u_32(p29) -- name: unit
	local v30 = p29.x * p29.x + p29.y * p29.y + p29.z * p29.z
	local v31 = math.sqrt(v30)
	return v31 >= 1e-6 and v31 == v31 and {
		["x"] = p29.x / v31,
		["y"] = p29.y / v31,
		["z"] = p29.z / v31
	} or nil
end
local function v_u_48(p33, p34, p35) -- name: turn
	-- upvalues: (copy) v_u_32
	local v36 = p33.x * p34.x + p33.y * p34.y + p33.z * p34.z
	local v37 = math.clamp(v36, -1, 1)
	local v38 = math.acos(v37)
	local v39 = math.deg(v38)
	if v39 < 1e-6 then
		return p33
	end
	local v40 = p35 / v39
	local v41 = math.clamp(v40, 0, 1)
	local v42 = math.rad(v39)
	local v43 = math.sin(v42)
	local v44 = (1 - v41) * v42
	local v45 = math.sin(v44) / v43
	local v46 = v41 * v42
	local v47 = math.sin(v46) / v43
	return v_u_32({
		["x"] = p33.x * v45 + p34.x * v47,
		["y"] = p33.y * v45 + p34.y * v47,
		["z"] = p33.z * v45 + p34.z * v47
	}) or p33
end
function v_u_28.magnet(p49, p50, p51, p52) -- name: magnet
	-- upvalues: (copy) v_u_32, (copy) v_u_28, (copy) v_u_48
	local v53 = v_u_32(p50)
	if v53 == nil then
		return p50, nil
	end
	local v54 = (1 / 0)
	local v55 = nil
	local v56 = nil
	for v57, v58 in p51 do
		local v59 = {
			["x"] = v58.x - p49.x,
			["y"] = v58.y - p49.y,
			["z"] = v58.z - p49.z
		}
		local v60 = v59.x * v59.x + v59.y * v59.y + v59.z * v59.z
		local v61 = math.sqrt(v60)
		if v61 ~= v61 or (p52.range < v61 or v61 < 0.0001) then
			continue
		end
		local v62 = {
			["x"] = v59.x / v61,
			["y"] = v59.y / v61,
			["z"] = v59.z / v61
		}
		local v63 = v53.x * v62.x + v53.y * v62.y + v53.z * v62.z
		local v64 = math.clamp(v63, -1, 1)
		local v65 = math.acos(v64)
		local v66 = math.deg(v65)
		if v66 > p52.cone or v66 >= v54 then
			continue
		end
		v56 = v62
		v55 = v57
		v54 = v66
	end
	if v55 == nil or v56 == nil then
		return v53, nil
	end
	local v67 = p52.pull
	local v68 = v54 * math.clamp(v67, 0, 1)
	local v69 = p52.maxDeg
	return v_u_48(v53, v56, math.min(v68, v69) * v_u_28.fade(v54, p52)), v55
end
return v_u_28