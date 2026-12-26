local v_u_1 = require("./Spec")
local v_u_53 = {
	["fit"] = function(p2, p3, p4, p5, p6) -- name: fit
		if p4 <= 0 or p5 <= 0 then
			return 1
		end
		local v7 = (p2 - p6 * 2) / p4
		local v8 = (p3 - p6 * 2) / p5
		local v9 = math.min(v7, v8, 1)
		return math.max(v9, 0.1)
	end,
	["cardArea"] = function(p10, p11, p12, p13, p14) -- name: cardArea
		local v15 = p12.top + p13 + p14
		local v16 = {
			["x"] = p12.left,
			["y"] = v15
		}
		local v17 = p10 - p12.left - p12.right
		v16.w = math.max(v17, 0)
		local v18 = p11 - v15 - p12.bottom
		v16.h = math.max(v18, 0)
		return v16
	end,
	["addressWidth"] = function(p19, p20) -- name: addressWidth
		-- upvalues: (copy) v_u_1
		local v21 = v_u_1.address
		local v22 = v21.padLeft + math.max(p19, 0) + v21.fitSlack + v21.padRight
		local v23 = math.ceil(v22)
		local v24 = v21.minWidth
		local v25 = math.max(v23, v24)
		local v26 = v21.width
		local v27 = math.min(v25, v26, p20)
		return math.max(v27, 0)
	end,
	["chipStacks"] = function(p28, p29, p30, p31) -- name: chipStacks
		return p28 < p29 + (p30 + p31) * 2
	end,
	["wrapLines"] = function(p32, p33, p34) -- name: wrapLines
		if p32 == "" then
			return 0
		end
		local v35 = p33 / math.max(p34, 1e-6)
		local v36 = math.floor(v35)
		local v37 = math.max(1, v36)
		local v38 = 0
		local v39 = 1
		for v40 in string.gmatch(p32, "%S+") do
			local v41 = utf8.len(v40) or #v40
			local v42
			if v38 == 0 then
				v42 = v41
			else
				v42 = v38 + 1 + v41
			end
			if v42 <= v37 then
				v38 = v42
			else
				if v38 > 0 then
					v39 = v39 + 1
				end
				v39 = v39 + (v41 - 1) // v37
				v38 = (v41 - 1) % v37 + 1
			end
		end
		return v39
	end,
	["cameraDistance"] = function(p43, p44, p45) -- name: cameraDistance
		local v46 = math.clamp(p44, 1, 170) / 2
		local v47 = math.rad(v46)
		return p43 * p45 / math.sin(v47)
	end,
	["scanlineCount"] = function(p48, p49, p50) -- name: scanlineCount
		if p48 <= 0 or p49 <= 0 then
			return 0, math.max(p49, 1)
		else
			local v51 = p48 / p49
			local v52 = math.ceil(v51)
			if v52 <= p50 then
				return v52, p49
			else
				return p50, p48 / p50
			end
		end
	end
}
local v_u_54 = {
	{
		["name"] = "TL",
		["ax"] = 0,
		["ay"] = 0
	},
	{
		["name"] = "TR",
		["ax"] = 1,
		["ay"] = 0
	},
	{
		["name"] = "BR",
		["ax"] = 1,
		["ay"] = 1
	},
	{
		["name"] = "BL",
		["ax"] = 0,
		["ay"] = 1
	}
}
function v_u_53.brackets(p55, p56, p57) -- name: brackets
	-- upvalues: (copy) v_u_54
	local v58 = {}
	for _, v59 in v_u_54 do
		local v60 = v59.ax == 0 and 1 or -1
		local v61 = v59.ay == 0 and 1 or -1
		local v62 = {
			["name"] = ("%*_H"):format(v59.name),
			["ax"] = v59.ax,
			["ay"] = v59.ay,
			["w"] = p56,
			["h"] = p55,
			["ox"] = p57 * v60,
			["oy"] = p57 * v61
		}
		table.insert(v58, v62)
		local v63 = {
			["name"] = ("%*_V"):format(v59.name),
			["ax"] = v59.ax,
			["ay"] = v59.ay,
			["w"] = p55,
			["h"] = p56 - p55,
			["ox"] = p57 * v60,
			["oy"] = (p57 + p55) * v61
		}
		table.insert(v58, v63)
	end
	return v58
end
function v_u_53.shutter(p64) -- name: shutter
	-- upvalues: (copy) v_u_1
	local v65 = v_u_1.motion
	if p64 < 0 then
		return {
			["wipe"] = 0,
			["opacity"] = 1,
			["done"] = false
		}
	end
	if p64 < v65.shutterWipeS then
		return {
			["wipe"] = nil,
			["opacity"] = 1,
			["done"] = false,
			["wipe"] = p64 / v65.shutterWipeS
		}
	end
	local v66 = (p64 - v65.shutterWipeS) / v65.shutterFlickerS
	return v65.shutterFlickers * 2 - 1e-9 <= v66 and {
		["wipe"] = 1,
		["opacity"] = 1,
		["done"] = true
	} or {
		["wipe"] = 1,
		["opacity"] = nil,
		["done"] = false,
		["opacity"] = math.floor(v66) % 2 ~= 0 and 1 or v65.shutterFlickerOpacity
	}
end
function v_u_53.wipeStops(p67) -- name: wipeStops
	return p67 <= 0 and {
		{
			["t"] = 0,
			["v"] = 1
		},
		{
			["t"] = 1,
			["v"] = 1
		}
	} or (p67 >= 0.998 and {
		{
			["t"] = 0,
			["v"] = 0
		},
		{
			["t"] = 1,
			["v"] = 0
		}
	} or {
		{
			["t"] = 0,
			["v"] = 0
		},
		{
			["t"] = nil,
			["v"] = 0,
			["t"] = p67
		},
		{
			["t"] = nil,
			["v"] = 1,
			["t"] = p67 + 0.002
		},
		{
			["t"] = 1,
			["v"] = 1
		}
	})
end
function v_u_53.overlaps(p68, p69, p70) -- name: overlaps
	local v71
	if p68.x < p69.x + p69.w + p70 and (p69.x < p68.x + p68.w + p70 and p68.y < p69.y + p69.h + p70) then
		v71 = p69.y < p68.y + p68.h + p70
	else
		v71 = false
	end
	return v71
end
function v_u_53.clearArea(p72, p73, p74, p_u_75, p_u_76) -- name: clearArea
	-- upvalues: (copy) v_u_53
	if p73 == nil then
		return p72
	end
	local function v83(p77) -- name: placed
		-- upvalues: (copy) p_u_76, (ref) v_u_53, (copy) p_u_75
		local v78, v79 = p_u_76(p77)
		local v80 = v_u_53.fit(p77.w, p77.h, v78, v79, p_u_75)
		local v81 = v78 * v80
		local v82 = v79 * v80
		return {
			["x"] = p77.x + (p77.w - v81) / 2,
			["y"] = p77.y + (p77.h - v82) / 2,
			["w"] = v81,
			["h"] = v82
		}, v80
	end
	local v84 = v83(p72)
	if not v_u_53.overlaps(v84, p73, p74) then
		return p72
	end
	local v85 = p72.x
	local v86 = p73.x + p73.w + p74
	local v87 = math.max(v85, v86)
	local v88 = p72.y
	local v89 = p73.y + p73.h + p74
	local v90 = math.max(v88, v89)
	local v91 = (-1 / 0)
	local v92 = nil
	for _, v93 in {
		{
			["x"] = v87,
			["y"] = p72.y,
			["w"] = p72.x + p72.w - v87,
			["h"] = p72.h
		},
		{
			["x"] = p72.x,
			["y"] = v90,
			["w"] = p72.w,
			["h"] = p72.y + p72.h - v90
		}
	} do
		if v93.w <= p_u_75 * 2 or v93.h <= p_u_75 * 2 then
			continue
		end
		local _, v94 = v83(v93)
		if v91 >= v94 then
			continue
		end
		v92 = v93
		v91 = v94
	end
	return v92 or p72
end
return v_u_53