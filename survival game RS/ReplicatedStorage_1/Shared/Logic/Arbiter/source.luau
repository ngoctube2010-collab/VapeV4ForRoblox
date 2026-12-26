local v_u_1 = require("../Config/Arbiter")
local v_u_2 = {}
local v_u_3 = v_u_1.glide
local v_u_4 = v_u_1.lock
local v_u_5 = v_u_1.missiles
local v_u_6 = v_u_5.blast
local v_u_7 = v_u_1.view
function v_u_2.canUse(p8) -- name: canUse
	-- upvalues: (copy) v_u_1
	if p8.alive then
		if p8.frozen then
			return false, "Frozen"
		elseif p8.handsUp then
			return false, "Truce"
		elseif table.find(v_u_1.phases, p8.phase) == nil then
			return false, "Phase"
		elseif p8.phase == "countdown" and (p8.phaseLeftS or (1 / 0)) < v_u_1.countdownSpareS then
			return false, "Late"
		elseif p8.flying then
			return false, "Busy"
		else
			return true, nil
		end
	else
		return false, "Dead"
	end
end
function v_u_2.flightEnd(p9) -- name: flightEnd
	-- upvalues: (copy) v_u_1
	local v10 = p9.startAt + v_u_1.ascendS + v_u_1.flightS
	local v11 = p9.flightEndAt
	if v11 == nil then
		return v10
	else
		return math.min(v11, v10)
	end
end
function v_u_2.stageAt(p12, p13) -- name: stageAt
	-- upvalues: (copy) v_u_1
	if p13 < p12.startAt + v_u_1.ascendS then
		return "ascend"
	end
	local v14 = p12.startAt + v_u_1.ascendS + v_u_1.flightS
	local v15 = p12.flightEndAt
	if v15 ~= nil then
		v14 = math.min(v15, v14)
	end
	return p13 < v14 and "fly" or (p13 < v14 + v_u_1.descendS and "descend" or (p13 < v14 + v_u_1.descendS + v_u_1.graceS and "grace" or "done"))
end
function v_u_2.boundsOf(p16) -- name: boundsOf
	return {
		["minX"] = p16.min[1],
		["maxX"] = p16.max[1],
		["minZ"] = p16.min[3],
		["maxZ"] = p16.max[3]
	}
end
function v_u_2.clampXZ(p17, p18, p19) -- name: clampXZ
	-- upvalues: (copy) v_u_3
	local v20 = v_u_3.inset
	local v21 = p19.minX + v20
	local v22 = p19.maxX - v20
	local v23 = p19.minZ + v20
	local v24 = p19.maxZ - v20
	if v22 < v21 then
		v21 = (p19.minX + p19.maxX) / 2
		v22 = (p19.minX + p19.maxX) / 2
	end
	if v24 < v23 then
		v23 = (p19.minZ + p19.maxZ) / 2
		v24 = (p19.minZ + p19.maxZ) / 2
	end
	return math.clamp(p17, v21, v22), math.clamp(p18, v23, v24)
end
function v_u_2.glide(p25, p26, p27, p28, p29, p30, p31, p32) -- name: glide
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	if p29 ~= p29 or p30 ~= p30 then
		p29 = 0
		p30 = 0
	end
	local v33 = p29 * p29 + p30 * p30
	local v34 = math.sqrt(v33)
	if v34 > 1 then
		p29 = p29 / v34
		p30 = p30 / v34
		v34 = 1
	end
	local v35 = p29 * v_u_3.speed
	local v36 = p30 * v_u_3.speed
	local v37
	if v34 > 0.05 then
		v37 = v_u_3.accel
	else
		v37 = v_u_3.brake
	end
	local v38 = v35 - p27
	local v39 = v36 - p28
	local v40 = v38 * v38 + v39 * v39
	local v41 = math.sqrt(v40)
	local v42 = v37 * math.max(p31, 0)
	if v41 > v42 and v41 >= 1e-9 then
		v35 = p27 + v38 / v41 * v42
		v36 = p28 + v39 / v41 * v42
	end
	local v43 = p25 + v35 * p31
	local v44 = p26 + v36 * p31
	local v45, v46
	if p32 then
		v45, v46 = v_u_2.clampXZ(v43, v44, p32)
		v35 = v45 ~= v43 and 0 or v35
		v36 = v46 ~= v44 and 0 or v36
	else
		v46 = v44
		v45 = v43
	end
	return v45, v46, v35, v36
end
function v_u_2.height(p47, p48, p49) -- name: height
	-- upvalues: (copy) v_u_1
	local v50 = p48 + v_u_1.altitude
	local v51 = p48 + v_u_1.minClear
	if p47 < v50 then
		local v52 = p47 + v_u_1.climbRate * p49
		p47 = math.min(v50, v52)
	elseif v50 < p47 then
		local v53 = p47 - v_u_1.climbRate * p49
		p47 = math.max(v50, v53)
	end
	return math.max(p47, v51)
end
function v_u_2.viewPitch(p54) -- name: viewPitch
	-- upvalues: (copy) v_u_7
	local v55 = v_u_7.pitchMin
	local v56 = math.rad(v55)
	local v57 = v_u_7.pitchMax
	local v58 = math.rad(v57)
	return math.clamp(p54, v56, v58)
end
function v_u_2.offCentre(p59, p60) -- name: offCentre
	local v61 = p59.x * p59.x + p59.y * p59.y + p59.z * p59.z
	local v62 = math.sqrt(v61)
	local v63 = p60.x * p60.x + p60.y * p60.y + p60.z * p60.z
	local v64 = math.sqrt(v63)
	if v62 < 1e-9 or v64 < 1e-9 then
		return 180
	end
	local v65 = (p59.x * p60.x + p59.y * p60.y + p59.z * p60.z) / (v62 * v64)
	local v66 = math.clamp(v65, -1, 1)
	local v67 = math.acos(v66)
	return math.deg(v67)
end
function v_u_2.pickLock(p68, p69) -- name: pickLock
	-- upvalues: (copy) v_u_4
	local v70 = nil
	local v71 = nil
	for _, v72 in p68 do
		if v72.deg > v_u_4.coneDeg then
			continue
		end
		if v70 == nil or (v72.deg < v70.deg or v72.deg == v70.deg and v72.ref < v70.ref) then
			v70 = v72
		end
		if p69 == nil or v72.ref ~= p69 then
			continue
		end
		v71 = v72
	end
	if v71 == nil or (v70 == nil or v71.deg - v70.deg >= v_u_4.stickDeg) then
		if v70 then
			return v70.ref
		else
			return nil
		end
	else
		return v71.ref
	end
end
function v_u_2.settled(p73, p74) -- name: settled
	-- upvalues: (copy) v_u_4
	return p74 - p73 >= v_u_4.settleS - 1e-9
end
function v_u_2.canFire(p75) -- name: canFire
	-- upvalues: (copy) v_u_2, (copy) v_u_5
	if p75.flying then
		if p75.ammo <= 0 then
			return false, "Empty"
		elseif p75.lockRef == nil then
			return false, "NoLock"
		elseif v_u_2.settled(p75.lockAt, p75.t) then
			if p75.t - p75.lastFireAt < v_u_5.cadenceS - 0.05 then
				return false, "TooFast"
			else
				return true, nil
			end
		else
			return false, "NotSettled"
		end
	else
		return false, "NotFlying"
	end
end
local function v_u_93(p76, p77, p78) -- name: turn
	local v79 = p76.x * p77.x + p76.y * p77.y + p76.z * p77.z
	local v80 = math.clamp(v79, -1, 1)
	local v81 = math.acos(v80)
	if v81 <= p78 or v81 < 1e-6 then
		return p77
	end
	local v82 = p77.x - p76.x * v80
	local v83 = p77.y - p76.y * v80
	local v84 = p77.z - p76.z * v80
	local v85 = v82 * v82 + v83 * v83 + v84 * v84
	local v86 = math.sqrt(v85)
	if v86 < 1e-9 then
		v82 = -p76.z
		v84 = p76.x
		local v87 = v82 * v82 + v84 * v84
		v86 = math.sqrt(v87)
		if v86 < 1e-9 then
			v82 = 1
			v86 = 1
			v83 = 0
			v84 = 0
		else
			v83 = 0
		end
	end
	local v88 = v82 / v86
	local v89 = v83 / v86
	local v90 = v84 / v86
	local v91 = math.cos(p78)
	local v92 = math.sin(p78)
	return {
		["x"] = p76.x * v91 + v88 * v92,
		["y"] = p76.y * v91 + v89 * v92,
		["z"] = p76.z * v91 + v90 * v92
	}
end
function v_u_2.homing(p94, p95, p96, p97, p98) -- name: homing
	-- upvalues: (copy) v_u_5, (copy) v_u_93
	if v_u_5.igniteS <= p97 then
		local v99 = p95.x * p95.x + p95.y * p95.y + p95.z * p95.z
		local v100 = math.sqrt(v99)
		local v101 = v100 > 1e-6 and {
			["x"] = p95.x / v100,
			["y"] = p95.y / v100,
			["z"] = p95.z / v100
		} or {
			["x"] = 0,
			["y"] = -1,
			["z"] = 0
		}
		local v102 = {
			["x"] = p96.x - p94.x,
			["y"] = p96.y - p94.y,
			["z"] = p96.z - p94.z
		}
		local v103 = v102.x * v102.x + v102.y * v102.y + v102.z * v102.z
		local v104 = math.sqrt(v103)
		if v104 > 1e-6 then
			local v105 = v_u_93
			local v106 = {
				["x"] = v102.x / v104,
				["y"] = v102.y / v104,
				["z"] = v102.z / v104
			}
			local v107 = v_u_5.turnDeg
			v101 = v105(v101, v106, math.rad(v107) * p98)
		end
		local v108 = v_u_5.speed
		local v109 = v100 + v_u_5.accel * p98
		local v110 = math.min(v108, v109)
		p95 = {
			["x"] = v101.x * v110,
			["y"] = v101.y * v110,
			["z"] = v101.z * v110
		}
	end
	return {
		["x"] = p94.x + p95.x * p98,
		["y"] = p94.y + p95.y * p98,
		["z"] = p94.z + p95.z * p98
	}, p95
end
function v_u_2.splash(p111) -- name: splash
	-- upvalues: (copy) v_u_6
	local v112 = v_u_6.centre
	local v113
	if p111 == p111 and v_u_6.radius >= p111 then
		if p111 <= v_u_6.core then
			v113 = 1
		else
			local v114 = p111 - v_u_6.core
			local v115 = v_u_6.radius - v_u_6.core
			local v116 = v114 / math.max(v115, 1e-6)
			v113 = 1 + (v_u_6.edge / v_u_6.centre - 1) * v116
		end
	else
		v113 = 0
	end
	return v112 * v113
end
function v_u_2.push(p117) -- name: push
	-- upvalues: (copy) v_u_6
	local v118
	if p117 == p117 and v_u_6.radius >= p117 then
		if p117 <= v_u_6.core then
			v118 = 1
		else
			local v119 = p117 - v_u_6.core
			local v120 = v_u_6.radius - v_u_6.core
			local v121 = v119 / math.max(v120, 1e-6)
			v118 = 1 + (v_u_6.edge / v_u_6.centre - 1) * v121
		end
	else
		v118 = 0
	end
	return v_u_6.pushH * v118, v_u_6.pushUp * v118
end
function v_u_2.droneDamage(p122) -- name: droneDamage
	-- upvalues: (copy) v_u_1
	return (p122 ~= p122 or p122 <= 0) and 0 or p122 * v_u_1.projectileMult
end
function v_u_2.beepHz(p123, p124) -- name: beepHz
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	local v125 = v_u_1.warning
	local v126
	if p123 == nil then
		v126 = 0
	else
		local v127 = v_u_4.settleS
		local v128 = p123 / math.max(v127, 1e-6)
		local v129 = math.clamp(v128, 0, 1)
		v126 = v125.beepFromHz + (v125.beepToHz - v125.beepFromHz) * 0.5 * v129
	end
	if p124 ~= nil then
		local v130 = v125.beepFarStuds
		local v131 = p124 / math.max(v130, 1e-6)
		local v132 = 1 - math.clamp(v131, 0, 1)
		local v133 = v125.beepFromHz + (v125.beepToHz - v125.beepFromHz) * (v132 * 0.5 + 0.5)
		v126 = math.max(v126, v133)
	end
	return v126
end
function v_u_2.clearOf(p134, p135, p_u_136, p_u_137, p_u_138, p139, p140) -- name: clearOf
	-- upvalues: (copy) v_u_1
	local v_u_141 = v_u_1.brackets.gap
	local v_u_142 = {}
	local function v155(p143, p144) -- name: exits
		-- upvalues: (copy) p_u_138, (copy) p_u_136, (copy) v_u_141, (copy) p_u_137, (copy) v_u_142
		for _, v145 in p_u_138 do
			local v146
			if v145.x - p_u_136 - v_u_141 < p143 and (p143 < v145.x + v145.w + p_u_136 + v_u_141 and v145.y - p_u_137 - v_u_141 < p144) then
				v146 = p144 < v145.y + v145.h + p_u_137 + v_u_141
			else
				v146 = false
			end
			if not v146 then
				continue
			end
			local v147 = v_u_142
			local v148 = { v145.x - p_u_136 - v_u_141, p144 }
			table.insert(v147, v148)
			local v149 = v_u_142
			local v150 = { v145.x + v145.w + p_u_136 + v_u_141, p144 }
			table.insert(v149, v150)
			local v151 = v_u_142
			local v152 = { p143, v145.y - p_u_137 - v_u_141 }
			table.insert(v151, v152)
			local v153 = v_u_142
			local v154 = { p143, v145.y + v145.h + p_u_137 + v_u_141 }
			table.insert(v153, v154)
		end
	end
	v155(p134, p135)
	if #v_u_142 == 0 then
		return p134, p135, false
	end
	for v156 = 1, #v_u_142 do
		local v157 = v_u_142[v156]
		local v158 = v157[1]
		local v159 = v157[2]
		for _, v160 in p_u_138 do
			local v161
			if v160.x - p_u_136 - v_u_141 < v158 and (v158 < v160.x + v160.w + p_u_136 + v_u_141 and v160.y - p_u_137 - v_u_141 < v159) then
				v161 = v159 < v160.y + v160.h + p_u_137 + v_u_141
			else
				v161 = false
			end
			if not v161 then
				continue
			end
			v162 = false
		end
		local v162 = true
		if v162 then
			break
		end
		v155(v157[1], v157[2])
	end
	local v163 = { (1 / 0), (1 / 0), (1 / 0) }
	local v164 = { nil, nil, nil }
	for _, v165 in v_u_142 do
		local v166 = v165[1] - p134
		local v167 = math.abs(v166)
		local v168 = v165[2] - p135
		local v169 = v167 + math.abs(v168)
		local v170 = v165[1]
		local v171 = v165[2]
		local v172
		if v170 == p134 then
			v172 = true
		elseif p_u_136 <= v170 then
			v172 = v170 <= p139 - p_u_136
		else
			v172 = false
		end
		local v173
		if v171 == p135 then
			v173 = true
		elseif p_u_137 <= v171 then
			v173 = v171 <= p140 - p_u_137
		else
			v173 = false
		end
		local v174
		if v172 and v173 then
			local v175 = v165[1]
			local v176 = v165[2]
			for _, v177 in p_u_138 do
				local v178
				if v177.x - p_u_136 - v_u_141 < v175 and (v175 < v177.x + v177.w + p_u_136 + v_u_141 and v177.y - p_u_137 - v_u_141 < v176) then
					v178 = v176 < v177.y + v177.h + p_u_137 + v_u_141
				else
					v178 = false
				end
				if not v178 then
					continue
				end
				v179 = false
			end
			local v179 = true
			if v179 then
				v174 = 1
			else
				v174 = 2
			end
		else
			v174 = 3
		end
		for v180 = v174, 3 do
			if v169 >= v163[v180] then
				continue
			end
			v163[v180] = v169
			v164[v180] = v165
		end
	end
	local v181 = v164[1] or (v164[2] or v164[3])
	return v181[1], v181[2], true
end
function v_u_2.clockText(p182) -- name: clockText
	local v183
	if p182 == p182 then
		local v184 = p182 + 0.999
		local v185 = math.floor(v184)
		v183 = math.max(0, v185)
	else
		v183 = 0
	end
	return string.format("%d:%02d", v183 // 60, v183 % 60)
end
function v_u_2.pipAt(p186) -- name: pipAt
	-- upvalues: (copy) v_u_1
	local v187 = v_u_1.pips
	local v188 = math.floor(p186)
	local v189 = math.max(1, v188) - 1
	return v189 % v187.perRow * (v187.w + v187.gapX), v189 // v187.perRow * (v187.h + v187.gapY)
end
function v_u_2.pipsLabelY(p190) -- name: pipsLabelY
	-- upvalues: (copy) v_u_1
	local v191 = v_u_1.pips
	local v192 = math.max(p190, 1) / v191.perRow
	local v193 = math.ceil(v192)
	local v194 = math.max(1, v193)
	return v194 * v191.h + (v194 - 1) * v191.gapY + v_u_1.pips.labelGap
end
function v_u_2.pipsHeight(p195) -- name: pipsHeight
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	return v_u_2.pipsLabelY(p195) + v_u_1.pips.label
end
function v_u_2.missilesPanel(p196, p197) -- name: missilesPanel
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v198 = v_u_1.pips
	local v199 = v_u_1.overlay
	return {
		["x"] = p196 - v199.edge - v198.panelW,
		["y"] = v199.top,
		["w"] = v198.panelW,
		["h"] = v_u_2.pipsHeight(p197) + 2 * v198.pad
	}
end
function v_u_2.fireKey(p200) -- name: fireKey
	-- upvalues: (copy) v_u_1
	local v201 = v_u_1.overlay.fire
	local v202 = p200.x + p200.w - v201.right
	local v203 = p200.y + p200.h - v201.bottom
	return {
		["x"] = v202 - v201.size - v201.ring,
		["y"] = v203 - v201.size - v201.ring,
		["w"] = v201.size + 2 * v201.ring,
		["h"] = v201.size + 2 * v201.ring
	}
end
return v_u_2