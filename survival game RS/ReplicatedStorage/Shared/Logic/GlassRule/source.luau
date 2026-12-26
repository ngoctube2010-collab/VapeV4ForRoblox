local v_u_1 = {}
local v_u_2 = require("../Config/Map/Mechanics").glass
local v_u_3 = v_u_2.melee
local v_u_4 = v_u_2.body
local v_u_5 = v_u_2.landing
function v_u_1.pane(p6, p7, p8, p9, p10, p11, p12, p13, p14, p15, p16, p17, p18, p19, p20, p21) -- name: pane
	return p9 <= p7 and p9 <= p8 and {
		["kind"] = p6,
		["x"] = p10,
		["y"] = p11,
		["z"] = p12,
		["nx"] = p15,
		["ny"] = p18,
		["nz"] = p21,
		["ux"] = p13,
		["uy"] = p16,
		["uz"] = p19,
		["vx"] = p14,
		["vy"] = p17,
		["vz"] = p20,
		["hu"] = p7 / 2,
		["hv"] = p8 / 2,
		["ht"] = p9 / 2
	} or (p7 <= p8 and {
		["kind"] = p6,
		["x"] = p10,
		["y"] = p11,
		["z"] = p12,
		["nx"] = p13,
		["ny"] = p16,
		["nz"] = p19,
		["ux"] = p15,
		["uy"] = p18,
		["uz"] = p21,
		["vx"] = p14,
		["vy"] = p17,
		["vz"] = p20,
		["hu"] = p9 / 2,
		["hv"] = p8 / 2,
		["ht"] = p7 / 2
	} or {
		["kind"] = p6,
		["x"] = p10,
		["y"] = p11,
		["z"] = p12,
		["nx"] = p14,
		["ny"] = p17,
		["nz"] = p20,
		["ux"] = p13,
		["uy"] = p16,
		["uz"] = p19,
		["vx"] = p15,
		["vy"] = p18,
		["vz"] = p21,
		["hu"] = p7 / 2,
		["hv"] = p9 / 2,
		["ht"] = p8 / 2
	})
end
function v_u_1.flat(p22, p23, p24, p25, p26, p27, p28, p29, p30, p31, p32, p33, p34) -- name: flat
	-- upvalues: (copy) v_u_2
	local v35 = p27 * p31 - p28 * p30
	local v36 = p28 * p29 - p26 * p31
	local v37 = p26 * p30 - p27 * p29
	local v38 = (p34 or v_u_2.look.thickness) / 2
	return {
		["kind"] = p22,
		["x"] = p23,
		["y"] = p24,
		["z"] = p25,
		["nx"] = p26,
		["ny"] = p27,
		["nz"] = p28,
		["ux"] = p29,
		["uy"] = p30,
		["uz"] = p31,
		["vx"] = v35,
		["vy"] = v36,
		["vz"] = v37,
		["hu"] = p32 / 2,
		["hv"] = p33 / 2,
		["ht"] = v38
	}
end
local function v_u_46(p39, p40, p41, p42) -- name: local3
	local v43 = p40 - p39.x
	local v44 = p41 - p39.y
	local v45 = p42 - p39.z
	return v43 * p39.nx + v44 * p39.ny + v45 * p39.nz, v43 * p39.ux + v44 * p39.uy + v45 * p39.uz, v43 * p39.vx + v44 * p39.vy + v45 * p39.vz
end
function v_u_1.distance(p47, p48, p49, p50) -- name: distance
	-- upvalues: (copy) v_u_46
	local v51, v52, v53 = v_u_46(p47, p48, p49, p50)
	local v54 = math.abs(v51) - p47.ht
	local v55 = math.max(0, v54)
	local v56 = math.abs(v52) - p47.hu
	local v57 = math.max(0, v56)
	local v58 = math.abs(v53) - p47.hv
	local v59 = math.max(0, v58)
	local v60 = v55 * v55 + v57 * v57 + v59 * v59
	return math.sqrt(v60)
end
function v_u_1.onPane(p61, p62, p63, p64, p65) -- name: onPane
	-- upvalues: (copy) v_u_2, (copy) v_u_46
	local v66 = p65 or v_u_2.shot.slack
	local v67, v68, v69 = v_u_46(p61, p62, p63, p64)
	local v70
	if math.abs(v67) <= p61.ht + v66 and math.abs(v68) <= p61.hu + v66 then
		v70 = math.abs(v69) <= p61.hv + v66
	else
		v70 = false
	end
	return v70
end
function v_u_1.blast(p71, p72, p73, p74, p75) -- name: blast
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v76 = p75 or v_u_2.blast.radius
	local v77 = {}
	for v78, v79 in p71 do
		if v_u_1.distance(v79, p72, p73, p74) > v76 then
			continue
		end
		table.insert(v77, v78)
	end
	return v77
end
function v_u_1.swing(p80, p81, p82, p83, p84, p85, p86, p87) -- name: swing
	-- upvalues: (copy) v_u_3, (copy) v_u_46
	local v88 = p84 * p84 + p85 * p85
	local v89 = math.sqrt(v88)
	if v89 < 1e-9 or p86 <= 0 then
		return nil, (1 / 0)
	end
	local v90 = p84 / v89
	local v91 = p85 / v89
	local v92 = p82 + v_u_3.lift
	local v93
	if p87 then
		v93 = v_u_3.narrowWidth
	else
		v93 = v_u_3.width
	end
	local v94 = v93 / 2
	local v95 = v_u_3.height / 2
	local v96 = -v91
	local v97 = v90
	local v98 = (1 / 0)
	local v99 = (1 / 0)
	local v100 = nil
	for v101, v102 in p80 do
		local v103 = v97 * v102.nx + v91 * v102.nz
		if math.abs(v103) < 1e-6 then
			continue
		end
		local v104 = ((v102.x - p81) * v102.nx + (v102.y - v92) * v102.ny + (v102.z - p83) * v102.nz) / v103
		if v104 < 0 then
			continue
		end
		local v105 = v104 - v102.ht / math.abs(v103)
		local v106 = math.max(v105, 0)
		if p86 < v106 then
			continue
		end
		local _, v107, v108 = v_u_46(v102, p81 + v97 * v104, v92, p83 + v91 * v104)
		local v109 = v96 * v102.ux + v90 * v102.uz
		local v110 = math.abs(v109) * v94
		local v111 = v102.uy
		local v112 = v110 + math.abs(v111) * v95
		local v113 = v96 * v102.vx + v90 * v102.vz
		local v114 = math.abs(v113) * v94
		local v115 = v102.vy
		local v116 = v114 + math.abs(v115) * v95
		if math.abs(v107) > v102.hu + v112 or math.abs(v108) > v102.hv + v116 then
			continue
		end
		local v117 = math.abs(v107) - v102.hu
		local v118 = math.max(0, v117)
		local v119 = math.abs(v108) - v102.hv
		local v120 = v118 + math.max(0, v119)
		local v121 = v106 < v98 - 0.05
		local v122 = v106 - v98
		local v123
		if math.abs(v122) <= 0.05 then
			v123 = v120 < v99
		else
			v123 = false
		end
		if not (v121 or v123) then
			continue
		end
		v100 = v101
		v99 = v120
		v98 = v106
	end
	return v100, v98
end
function v_u_1.track() -- name: track
	return {
		["at"] = nil,
		["vx"] = nil,
		["vz"] = nil,
		["rush"] = nil,
		["head"] = 0,
		["count"] = 0,
		["at"] = {},
		["vx"] = {},
		["vz"] = {},
		["rush"] = {}
	}
end
function v_u_1.sample(p124, p125, p126, p127, p128) -- name: sample
	-- upvalues: (copy) v_u_4
	local v129 = v_u_4.keep
	local v130 = p124.head % v129 + 1
	p124.head = v130
	p124.at[v130] = p125
	p124.vx[v130] = p126
	p124.vz[v130] = p127
	p124.rush[v130] = p128
	local v131 = p124.count + 1
	p124.count = math.min(v131, v129)
end
local function v_u_139(p132, p133, p134) -- name: eachRecent
	-- upvalues: (copy) v_u_4
	local v135 = v_u_4.keep
	for v136 = 0, p132.count - 1 do
		local v137 = (p132.head - 1 - v136) % v135 + 1
		local v138 = p133 - p132.at[v137]
		if v138 > v_u_4.windowS + 0.001 or v138 < -0.001 then
			continue
		end
		p134(v137)
	end
end
function v_u_1.near(p140, p141, p142, p143) -- name: near
	-- upvalues: (copy) v_u_46, (copy) v_u_4
	local v144, v145, v146 = v_u_46(p140, p141, p142, p143)
	local v147
	if math.abs(v144) - p140.ht <= v_u_4.near and math.abs(v145) <= p140.hu + v_u_4.grow then
		v147 = math.abs(v146) <= p140.hv + v_u_4.grow
	else
		v147 = false
	end
	return v147
end
function v_u_1.inward(p_u_148, p_u_149, p150, p151, p152, p153) -- name: inward
	-- upvalues: (copy) v_u_46, (copy) v_u_139
	local v154 = v_u_46(p_u_148, p151, p152, p153)
	local v_u_155 = v154 > 1e-9 and -1 or (v154 < -1e-9 and 1 or 0)
	local v_u_156 = 0
	v_u_139(p_u_149, p150, function(p157)
		-- upvalues: (copy) p_u_149, (copy) p_u_148, (copy) v_u_155, (ref) v_u_156
		local v158 = p_u_149.vx[p157] * p_u_148.nx + p_u_149.vz[p157] * p_u_148.nz
		local v159
		if v_u_155 == 0 then
			v159 = math.abs(v158)
		else
			v159 = v_u_155 * v158
		end
		if v_u_156 < v159 then
			v_u_156 = v159
		end
	end)
	return v_u_156
end
function v_u_1.rushed(p_u_160, p161) -- name: rushed
	-- upvalues: (copy) v_u_139
	local v_u_162 = false
	v_u_139(p_u_160, p161, function(p163)
		-- upvalues: (copy) p_u_160, (ref) v_u_162
		if p_u_160.rush[p163] then
			v_u_162 = true
		end
	end)
	return v_u_162
end
function v_u_1.rams(p164, p165, p166, p167, p168, p169) -- name: rams
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	local v170 = p164.kind == "wall" and (v_u_1.near(p164, p167, p168, p169) and v_u_1.rushed(p165, p166))
	if v170 then
		v170 = v_u_1.inward(p164, p165, p166, p167, p168, p169) >= v_u_4.minInward
	end
	return v170
end
function v_u_1.ram(p171, p172, p173, p174, p175, p176) -- name: ram
	-- upvalues: (copy) v_u_1, (copy) v_u_46
	local v177 = (1 / 0)
	local v178 = nil
	for v179, v180 in p171 do
		if not v_u_1.rams(v180, p172, p173, p174, p175, p176) then
			continue
		end
		local v181 = v_u_46(v180, p174, p175, p176)
		local v182 = math.abs(v181)
		if v182 >= v177 then
			continue
		end
		v178 = v179
		v177 = v182
	end
	return v178
end
function v_u_1.lands(p183, p184) -- name: lands
	-- upvalues: (copy) v_u_5
	local v185
	if p183 == "skylight" then
		v185 = v_u_5.minSpeed <= p184
	else
		v185 = false
	end
	return v185
end
function v_u_1.impact(p186, p187) -- name: impact
	-- upvalues: (copy) v_u_5
	local v188 = 2 * (p187 or v_u_5.gravity) * math.max(p186, 0)
	return math.sqrt(v188)
end
function v_u_1.shot(p189) -- name: shot
	-- upvalues: (copy) v_u_2
	return v_u_2.shot.kinds[p189] == true
end
function v_u_1.ready(p190, p191) -- name: ready
	-- upvalues: (copy) v_u_2
	return p190 == nil and true or p191 - p190 >= v_u_2.rateS - 0.001
end
return v_u_1