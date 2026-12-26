require("./Types")
local v_u_21 = {
	["smoothstep"] = function(p1, p2, p3) -- name: smoothstep
		if p1 == p2 then
			return p3 < p1 and 0 or 1
		end
		local v4 = (p3 - p1) / (p2 - p1)
		return v4 <= 0 and 0 or (v4 >= 1 and 1 or v4 * v4 * (3 - v4 * 2))
	end,
	["lerp"] = function(p5, p6, p7) -- name: lerp
		return p5 + (p6 - p5) * p7
	end,
	["track"] = function(p8, p9, p10) -- name: track
		local v11
		if #p8 == #p9 then
			v11 = #p8 >= 2
		else
			v11 = false
		end
		assert(v11, "Geo.track: a polyline needs two or more points")
		local v12 = (1 / 0)
		local v13 = (-1 / 0)
		local v14 = (1 / 0)
		local v15 = (-1 / 0)
		for v16 = 1, #p8 do
			local v17 = p8[v16]
			v12 = math.min(v12, v17)
			local v18 = p8[v16]
			v13 = math.max(v13, v18)
			local v19 = p9[v16]
			v14 = math.min(v14, v19)
			local v20 = p9[v16]
			v15 = math.max(v15, v20)
		end
		return {
			["xs"] = p8,
			["zs"] = p9,
			["minX"] = v12 - p10,
			["maxX"] = v13 + p10,
			["minZ"] = v14 - p10,
			["maxZ"] = v15 + p10,
			["reach"] = p10
		}
	end
}
local function v_u_40(p22, p23, p24, p25) -- name: nearest
	local v26 = (1 / 0)
	local v27 = 0
	local v28 = 0
	for v29 = 1, #p22 - 1 do
		local v30 = p22[v29]
		local v31 = p23[v29]
		local v32 = p22[v29 + 1] - v30
		local v33 = p23[v29 + 1] - v31
		local v34 = v32 * v32 + v33 * v33
		local v35 = v34 <= 0 and 0 or ((p24 - v30) * v32 + (p25 - v31) * v33) / v34
		local v36 = v35 < 0 and 0 or (v35 > 1 and 1 or v35)
		local v37 = v30 + v32 * v36 - p24
		local v38 = v31 + v33 * v36 - p25
		local v39 = v37 * v37 + v38 * v38
		if v39 >= v26 then
			continue
		end
		v28 = v36
		v27 = v29
		v26 = v39
	end
	return math.sqrt(v26), v27, v28
end
function v_u_21.distance(p41, p42, p43) -- name: distance
	-- upvalues: (copy) v_u_40
	if p42 < p41.minX or (p41.maxX < p42 or (p43 < p41.minZ or p41.maxZ < p43)) then
		return (1 / 0), 0, 0
	else
		return v_u_40(p41.xs, p41.zs, p42, p43)
	end
end
v_u_21.nearest = v_u_40
function v_u_21.length(p44, p45) -- name: length
	local v46 = 0
	for v47 = 1, #p44 - 1 do
		local v48 = p44[v47 + 1] - p44[v47]
		local v49 = p45[v47 + 1] - p45[v47]
		local v50 = v48 * v48 + v49 * v49
		v46 = v46 + math.sqrt(v50)
	end
	return v46
end
function v_u_21.along(p51, p52, p53) -- name: along
	local v54 = math.max(0, p53)
	for v55 = 1, #p51 - 1 do
		local v56 = p51[v55 + 1] - p51[v55]
		local v57 = p52[v55 + 1] - p52[v55]
		local v58 = v56 * v56 + v57 * v57
		local v59 = math.sqrt(v58)
		if v54 <= v59 or v55 == #p51 - 1 then
			local v60
			if v59 > 0 then
				local v61 = v54 / v59
				v60 = math.min(v61, 1)
			else
				v60 = 0
			end
			local v62 = v59 <= 0 and 1 or v56 / v59
			local v63 = v59 <= 0 and 0 or v57 / v59
			return p51[v55] + v56 * v60, p52[v55] + v57 * v60, v62, v63
		end
		v54 = v54 - v59
	end
	return p51[1], p52[1], 1, 0
end
function v_u_21.toWorld(p64, p65, p66, p67, p68) -- name: toWorld
	local v69 = math.rad(p66)
	local v70 = math.cos(v69)
	local v71 = math.sin(v69)
	return p64 + p67 * v70 + p68 * v71, p65 - p67 * v71 + p68 * v70
end
function v_u_21.toLocal(p72, p73, p74, p75, p76) -- name: toLocal
	local v77 = math.rad(p74)
	local v78 = math.cos(v77)
	local v79 = math.sin(v77)
	local v80 = p75 - p72
	local v81 = p76 - p73
	return v80 * v78 - v81 * v79, v80 * v79 + v81 * v78
end
function v_u_21.boxDistance(p82, p83, p84, p85, p86, p87, p88) -- name: boxDistance
	-- upvalues: (copy) v_u_21
	local v89, v90 = v_u_21.toLocal(p84, p85, p88, p82, p83)
	local v91 = math.abs(v89) - p86
	local v92 = math.max(v91, 0)
	local v93 = math.abs(v90) - p87
	local v94 = math.max(v93, 0)
	local v95 = v92 * v92 + v94 * v94
	return math.sqrt(v95)
end
function v_u_21.inBox(p96, p97, p98, p99, p100, p101, p102) -- name: inBox
	-- upvalues: (copy) v_u_21
	local v103, v104 = v_u_21.toLocal(p98, p99, p102, p96, p97)
	local v105
	if math.abs(v103) <= p100 then
		v105 = math.abs(v104) <= p101
	else
		v105 = false
	end
	return v105
end
function v_u_21.squircle(p106, p107) -- name: squircle
	local v108 = math.abs(p106)
	local v109 = math.abs(p107)
	return (v108 ^ 4 + v109 ^ 4) ^ 0.25
end
function v_u_21.yawToward(p110, p111, p112, p113) -- name: yawToward
	local v114 = -(p112 - p110)
	local v115 = -(p113 - p111)
	local v116 = math.atan2(v114, v115)
	return math.deg(v116)
end
return v_u_21