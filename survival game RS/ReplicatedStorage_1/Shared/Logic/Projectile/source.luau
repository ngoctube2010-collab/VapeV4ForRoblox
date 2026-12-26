local v_u_72 = {
	["position"] = function(p1, p2, p3, p4, p5, p6, p7, p8, p9) -- name: position
		local v10 = p7 * p9
		return p1 + p4 * v10, p2 + p5 * v10 - p8 * 0.5 * p9 * p9, p3 + p6 * v10
	end,
	["velocity"] = function(p11, p12, p13, p14, p15, p16) -- name: velocity
		return p11 * p14, p12 * p14 - p15 * p16, p13 * p14
	end,
	["segments"] = function(p17, p18, p19, p20, p21, p22, p23, p24, p25, p26, p27) -- name: segments
		-- upvalues: (copy) v_u_72
		local v28 = {}
		local v29, v30, v31 = v_u_72.position(p17, p18, p19, p20, p21, p22, p23, p24, p25)
		table.insert(v28, v29)
		table.insert(v28, v30)
		table.insert(v28, v31)
		if p26 <= p25 then
			return v28
		end
		local v32 = math.max(p27, 1e-9)
		local v33 = (p26 - p25) / v32 - 1e-9
		for v34 = 1, math.ceil(v33) - 1 do
			local v35 = p25 + v34 * v32
			local v36, v37, v38 = v_u_72.position(p17, p18, p19, p20, p21, p22, p23, p24, v35)
			table.insert(v28, v36)
			table.insert(v28, v37)
			table.insert(v28, v38)
		end
		local v39, v40, v41 = v_u_72.position(p17, p18, p19, p20, p21, p22, p23, p24, p26)
		table.insert(v28, v39)
		table.insert(v28, v40)
		table.insert(v28, v41)
		return v28
	end,
	["chords"] = function(p42, p43, p44) -- name: chords
		local v45 = { 0 }
		if p42 <= 0 then
			return v45
		end
		local v46 = p42 / math.max(p43, 1e-9) - 1e-9
		local v47 = math.ceil(v46)
		local v48 = math.floor(p44)
		local v49 = math.max(1, v48)
		local v50 = math.clamp(v47, 1, v49)
		for v51 = 1, v50 do
			local v52 = p42 * v51 / v50
			table.insert(v45, v52)
		end
		return v45
	end,
	["drop"] = function(p53, p54) -- name: drop
		return p53 * 0.5 * p54 * p54
	end,
	["timeTo"] = function(p55, p56, _, p57, p58) -- name: timeTo
		local v59 = p56 * p56 + p57 * p57
		local v60 = math.sqrt(v59) * p58
		return v60 < 1e-9 and (1 / 0) or math.max(p55, 0) / v60
	end,
	["dropAt"] = function(p61, p62, p63) -- name: dropAt
		-- upvalues: (copy) v_u_72
		local v64 = v_u_72.timeTo(p61, 1, 0, 0, p62)
		return v_u_72.drop(p63, v64), v64
	end,
	["pitchFor"] = function(p65, p66, p67, p68) -- name: pitchFor
		if p65 <= 1e-9 then
			return p66 >= 0 and 1.5707963267948966 or -1.5707963267948966
		end
		if p68 <= 1e-9 then
			return math.atan2(p66, p65)
		end
		local v69 = p67 * p67
		local v70 = v69 * v69 - p68 * (p68 * p65 * p65 + p66 * 2 * v69)
		if v70 < 0 then
			return nil
		end
		local v71 = (v69 - math.sqrt(v70)) / (p68 * p65)
		return math.atan(v71)
	end
}
local function v_u_87(p73, p74, p75) -- name: basis
	local v76, v77, v78
	if math.abs(p74) > 0.95 then
		v76 = 0
		v77 = 0
		v78 = 1
	else
		v76 = 1
		v77 = 0
		v78 = 0
	end
	local v79 = v76 * p75 - v77 * p74
	local v80 = v77 * p73 - v78 * p75
	local v81 = v78 * p74 - v76 * p73
	local v82 = v79 * v79 + v80 * v80 + v81 * v81
	local v83 = math.sqrt(v82)
	local v84 = v79 / v83
	local v85 = v80 / v83
	local v86 = v81 / v83
	return v84, v85, v86, p74 * v86 - p75 * v85, p75 * v84 - p73 * v86, p73 * v85 - p74 * v84
end
function v_u_72.spread(p88, p89, p90, p91, p92, p93) -- name: spread
	-- upvalues: (copy) v_u_87
	if p91 <= 0 then
		return p88, p89, p90
	end
	local v94 = math.rad(p91)
	local v95 = math.clamp(p92, 0, 1)
	local v96 = v94 * math.sqrt(v95)
	local v97 = 6.283185307179586 * p93
	local v98, v99, v100, v101, v102, v103 = v_u_87(p88, p89, p90)
	local v104 = math.sin(v96)
	local v105 = math.cos(v96)
	local v106 = math.cos(v97) * v104
	local v107 = math.sin(v97) * v104
	local v108 = p88 * v105 + v98 * v106 + v101 * v107
	local v109 = p89 * v105 + v99 * v106 + v102 * v107
	local v110 = p90 * v105 + v100 * v106 + v103 * v107
	local v111 = v108 * v108 + v109 * v109 + v110 * v110
	local v112 = math.sqrt(v111)
	return v108 / v112, v109 / v112, v110 / v112
end
function v_u_72.bowCone(p113, p114, p115, p116, p117, p118, p119) -- name: bowCone
	local v120 = p113 + p119 * (1 - math.clamp(p114, 0, 1))
	if p116 then
		v120 = v120 + p118
	elseif p115 then
		v120 = v120 + p117
	end
	return math.max(0, v120)
end
function v_u_72.claim(p121) -- name: claim
	-- upvalues: (copy) v_u_72
	local v122 = p121.hitT
	if v122 == v122 and (v122 >= 0 and p121.maxFlight >= v122) then
		local v123, v124, v125 = v_u_72.position(p121.ox, p121.oy, p121.oz, p121.dx, p121.dy, p121.dz, p121.speed, p121.gravity, v122)
		local v126 = p121.px - v123
		local v127 = p121.py - v124
		local v128 = p121.pz - v125
		local v129 = v126 * v126 + v127 * v127 + v128 * v128
		if math.sqrt(v129) > p121.arcSlack then
			return false, "Arc"
		else
			return true, nil
		end
	else
		return false, "Time"
	end
end
function v_u_72.nearestTime(p130, p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142) -- name: nearestTime
	-- upvalues: (copy) v_u_72
	local v143 = math.floor(p142 or 60)
	local v144 = math.max(4, v143)
	local v145 = (1 / 0)
	local v146 = 0
	for v147 = 0, v144 do
		local v148 = p138 * v147 / v144
		local v149, v150, v151 = v_u_72.position(p130, p131, p132, p133, p134, p135, p136, p137, v148)
		local v152 = p139 - v149
		local v153 = p140 - v150
		local v154 = p141 - v151
		local v155 = v152 * v152 + v153 * v153 + v154 * v154
		local v156 = math.sqrt(v155)
		if v156 >= v145 then
			continue
		end
		v146 = v148
		v145 = v156
	end
	local v157 = p138 / v144
	local v158 = v146 - v157
	local v159 = math.max(0, v158)
	local v160 = v146 + v157
	local v161 = math.min(p138, v160)
	for _ = 1, 24 do
		local v162 = v161 - (v161 - v159) * 0.6180339887498949
		local v163 = v159 + (v161 - v159) * 0.6180339887498949
		local v164, v165, v166 = v_u_72.position(p130, p131, p132, p133, p134, p135, p136, p137, v162)
		local v167 = p139 - v164
		local v168 = p140 - v165
		local v169 = p141 - v166
		local v170 = v167 * v167 + v168 * v168 + v169 * v169
		local v171 = math.sqrt(v170)
		local v172, v173, v174 = v_u_72.position(p130, p131, p132, p133, p134, p135, p136, p137, v163)
		local v175 = p139 - v172
		local v176 = p140 - v173
		local v177 = p141 - v174
		local v178 = v175 * v175 + v176 * v176 + v177 * v177
		if v171 < math.sqrt(v178) then
			v161 = v163
		else
			v159 = v162
		end
	end
	local v179 = (v159 + v161) / 2
	local v180, v181, v182 = v_u_72.position(p130, p131, p132, p133, p134, p135, p136, p137, v179)
	local v183 = p139 - v180
	local v184 = p140 - v181
	local v185 = p141 - v182
	local v186 = v183 * v183 + v184 * v184 + v185 * v185
	local v187 = math.sqrt(v186)
	if v187 < v145 then
		return v179, v187
	else
		return v146, v145
	end
end
return v_u_72