local v_u_34 = {
	["ramp"] = function(p1, p2, p3) -- name: ramp
		local v4 = p1.width
		local v5 = p1.height
		local v6 = p1.direction
		local v7 = v6 == nil and 90 or v6
		local v8 = v4 / 2
		local v9 = v5 / 2
		if v7 == "Out" or v7 == "In" then
			local v10 = v4 / 2
			local v11 = math.max(v10, 1e-6)
			local v12 = v5 / 2
			local v13 = math.max(v12, 1e-6)
			local v14 = (p2 - v8) / v11
			local v15 = (p3 - v9) / v13
			local v16 = v14 * v14 + v15 * v15
			local v17 = math.sqrt(v16)
			local v18 = math.clamp(v17, 0, 1)
			if v7 == "Out" then
				return v18
			else
				return 1 - v18
			end
		else
			local v19 = math.rad(v7)
			local v20 = math.cos(v19)
			local v21 = math.sin(v19)
			local v22 = (math.abs(v20) * v4 + math.abs(v21) * v5) / 2
			if v22 <= 1e-9 then
				return 0
			end
			local v23 = ((p2 - v8) * v20 + (p3 - v9) * v21 + v22) / (v22 * 2)
			return math.clamp(v23, 0, 1)
		end
	end,
	["radius"] = function(p24, p25, p26) -- name: radius
		local v27 = p24.from or 0
		local v28 = p24.to or 1
		if p25 < v27 then
			return 0
		end
		local v29 = v28 - v27
		local v30
		if v29 <= 1e-9 then
			v30 = 1
		else
			local v31 = (p25 - v27) / v29
			v30 = math.clamp(v31, 0, 1)
		end
		local v32 = p24.curve or 1
		if v32 ~= 1 then
			v30 = v30 ^ v32
		end
		local v33 = p24.min or 0.06
		return p26 * (v33 + ((p24.max or 0.5) - v33) * v30)
	end
}
local function v_u_51(p35, p36, p37, p38, p39) -- name: roundedRoom
	local v40 = math.min(p35, p36) / 2
	local v41 = math.clamp(p37, 0, v40)
	local v42 = p38 - p35 / 2
	local v43 = math.abs(v42) - (p35 / 2 - v41)
	local v44 = p39 - p36 / 2
	local v45 = math.abs(v44) - (p36 / 2 - v41)
	local v46 = math.max(v43, 0)
	local v47 = math.max(v45, 0)
	local v48 = v46 * v46 + v47 * v47
	local v49 = math.sqrt(v48)
	local v50 = math.max(v43, v45)
	return v41 - (v49 + math.min(v50, 0))
end
local function v_u_69(p52, p53, p54) -- name: slantRoom
	local v55 = p52.slant or 0
	local v56 = p52.cut or "Both"
	if v55 <= 0 or v56 == "None" then
		return (1 / 0)
	end
	local v57 = p52.width
	local v58 = p52.height
	local v59 = (p52.lean or 1) < 0 and -1 or 1
	local v60
	if v58 > 0 then
		local v61 = p54 / v58
		v60 = math.clamp(v61, 0, 1)
	else
		v60 = 0
	end
	local v62
	if v59 > 0 then
		v62 = v55 * (1 - v60)
	else
		v62 = v55 * v60
	end
	local v63
	if v59 > 0 then
		v63 = v57 - v55 * v60
	else
		v63 = v57 - v55 * (1 - v60)
	end
	local v64 = v58 * v58 + v55 * v55
	local v65 = v58 / math.sqrt(v64)
	local v66 = (1 / 0)
	if v56 == "Both" or v56 == "Left" then
		local v67 = (p53 - v62) * v65
		v66 = math.min(v66, v67)
	end
	if v56 == "Both" or v56 == "Right" then
		local v68 = (v63 - p53) * v65
		v66 = math.min(v66, v68)
	end
	return v66
end
function v_u_34.room(p70, p71, p72) -- name: room
	-- upvalues: (copy) v_u_51, (copy) v_u_69
	local v73 = p70.width
	local v74 = p70.height
	local v75 = p70.inset or 0
	local v76 = v73 - p71
	local v77 = v74 - p72
	local v78 = math.min(p71, p72, v76, v77)
	if p70.corner and p70.corner > 0 then
		local v79 = v_u_51(v73, v74, p70.corner, p71, p72)
		v78 = math.min(v78, v79)
	end
	local v80 = v_u_69(p70, p71, p72)
	return math.min(v78, v80) - v75
end
local function v_u_105(p81, p82) -- name: lay
	-- upvalues: (copy) v_u_34
	local v83 = {}
	local v84 = p81.width
	local v85 = p81.height
	if v84 <= 0 or (v85 <= 0 or p82 <= 0) then
		return v83
	end
	local v86 = p81.grid == "Offset"
	local v87
	if v86 then
		v87 = p82 * 0.8660254037844386
	else
		v87 = p82
	end
	local v88 = v84 / p82 + 1e-9
	local v89 = math.floor(v88)
	local v90 = math.max(1, v89)
	local v91 = v85 / v87 + 1e-9
	local v92 = math.floor(v91)
	local v93 = math.max(1, v92)
	local v94 = (v84 - (v90 - 1) * p82) / 2
	local v95 = (v85 - (v93 - 1) * v87) / 2
	local v96 = p81.least or 0.5
	for v97 = 0, v93 - 1 do
		local v98 = v95 + v97 * v87
		local v99 = (not v86 or v97 % 2 ~= 1) and 0 or p82 / 2
		local v100
		if v99 > 0 then
			v100 = v90 - 1
		else
			v100 = v90
		end
		for v101 = 0, v100 - 1 do
			local v102 = v94 + v101 * p82 + v99
			local v103 = v_u_34.radius(p81, v_u_34.ramp(p81, v102, v98), p82)
			if v96 > v103 then
				continue
			end
			local v104 = v_u_34.room(p81, v102, v98)
			if v104 >= v103 then
				v104 = v103
			end
			if v96 > v104 then
				continue
			end
			table.insert(v83, {
				["x"] = v102,
				["y"] = v98,
				["r"] = v104
			})
		end
	end
	return v83
end
function v_u_34.layout(p106) -- name: layout
	-- upvalues: (copy) v_u_105
	local v107 = p106.pitch
	local v108 = p106.budget
	if v108 ~= nil and v108 < 1 then
		return {
			["dots"] = nil,
			["pitch"] = nil,
			["count"] = 0,
			["dots"] = {},
			["pitch"] = v107
		}
	end
	local v109 = v_u_105(p106, v107)
	if v108 ~= nil then
		local v110 = 0
		while v108 < #v109 and v110 < 8 do
			v110 = v110 + 1
			local v111 = #v109 / v108
			v107 = v107 * (math.sqrt(v111) * 1.02)
			v109 = v_u_105(p106, v107)
		end
		if v108 < #v109 then
			v109 = table.move(v109, 1, v108, 1, {})
		end
	end
	return {
		["dots"] = v109,
		["pitch"] = v107,
		["count"] = #v109
	}
end
function v_u_34.allow(p112, p113, p114, p115) -- name: allow
	local v116 = p114 - p113
	local v117 = math.max(0, v116)
	local v118 = math.max(0, p112)
	local v119 = math.min(v118, v117)
	return v119 < (p115 or 1) and 0 or math.floor(v119)
end
function v_u_34.alpha(p120, p121) -- name: alpha
	return 1 - (1 - math.clamp(p120, 0, 1)) * math.clamp(p121, 0, 1)
end
return v_u_34