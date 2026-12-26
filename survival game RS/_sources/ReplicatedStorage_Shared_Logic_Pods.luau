local v_u_1 = require("./Hash")
local v_u_2 = {}
local v_u_3 = {
	["waiting"] = 1,
	["arrival"] = 2,
	["launch"] = 3,
	["live"] = 4,
	["countdown"] = 5,
	["deathmatch"] = 6
}
function v_u_2.laneOf(p4) -- name: laneOf
	if p4.queue == "solo" then
		return p4.tier0 == true and "tier0" or (p4.rookie == true and "rookie" or (p4.tier2 == true and "tier2" or nil))
	else
		return nil
	end
end
function v_u_2.laneCfg(p5, p6, p7) -- name: laneCfg
	local v8 = p5.lanes[p6]
	if v8 == nil then
		return nil
	end
	local v9 = p5.maxPods
	local v10 = math.max(2, v9)
	local v11 = {}
	local v12 = v8.podHumans
	local v13 = math.floor(v12)
	v11.podHumans = math.max(1, v13)
	local v14 = v8.maxPods
	local v15 = math.floor(v14)
	v11.maxPods = math.clamp(v15, 2, v10)
	v11.spacing = p5.spacing
	v11.refStride = p5.refStride
	v11.botsRefBase = p7
	return v11
end
function v_u_2.count(p16, p17) -- name: count
	local v18
	if type(p16) == "number" and p16 == p16 then
		local v19 = math.floor(p16)
		v18 = math.max(0, v19)
	else
		v18 = 0
	end
	local v20 = p17.podHumans
	local v21 = v18 / math.max(1, v20)
	local v22 = math.ceil(v21)
	local v23 = p17.maxPods
	local v24 = math.max(2, v23)
	return math.clamp(v22, 2, v24)
end
function v_u_2.originZ(p25, p26) -- name: originZ
	local v27
	if type(p25) == "number" and p25 >= 1 then
		v27 = p25 == math.floor(p25)
	else
		v27 = false
	end
	assert(v27, "Pods.originZ: k is a pod id (1, 2, ...)")
	if p25 == 1 then
		return 0
	end
	local v28
	if p25 % 2 == 0 then
		v28 = p25 // 2
	else
		v28 = -((p25 - 1) // 2)
	end
	return v28 * p26
end
function v_u_2.refBase(p29, p30, p31) -- name: refBase
	return p30 - p31 * (p29 - 1)
end
function v_u_2.podOfRef(p32, p33, p34) -- name: podOfRef
	if type(p32) == "number" and (p32 == p32 and p32 < 0) then
		local v35 = (-p32 - 1) / p33
		local v36 = math.floor(v35)
		if v36 >= 1 and v36 <= p34 then
			return v36
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_2.seedOf(p37, p38) -- name: seedOf
	-- upvalues: (copy) v_u_1
	if p38 == 1 then
		return p37
	else
		return 1 + v_u_1.fork(v_u_1.root(tostring(p37), 1), "pod", p38) % 2147483646
	end
end
local function v_u_53(p39, p40, p41) -- name: bestFit
	local v42 = table.create(p40)
	for v43 = 1, p40 do
		v42[v43] = {}
	end
	for _, v44 in p39 do
		local v45 = #v44
		local v46 = nil
		for v47, v48 in v42 do
			if #v48 + v45 > p41 or v46 ~= nil and #v48 <= #v42[v46] then
				continue
			end
			v46 = v47
		end
		if v46 == nil then
			for v49, v50 in v42 do
				if v46 ~= nil and #v50 >= #v42[v46] then
					continue
				end
				v46 = v49
			end
		end
		local v51 = v42[v46]
		for _, v52 in v44 do
			table.insert(v51, v52)
		end
	end
	return v42
end
local function v_u_77(p54, p55) -- name: twoWay
	local v56 = 0
	for _, v57 in p54 do
		v56 = v56 + #v57
	end
	local v58 = { 0 }
	for v59, v60 in p54 do
		local v61 = #v60
		for v62 = v56, v61, -1 do
			if v58[v62] ~= nil or v58[v62 - v61] == nil then
				continue
			end
			v58[v62] = v59
		end
	end
	local v63 = v56 - p55
	local v64 = (1 / 0)
	local v65 = nil
	for v66 = math.max(0, v63), math.min(p55, v56) do
		local v67 = v66 * 2 - v56
		local v68 = math.abs(v67)
		if v58[v66] == nil or v68 >= v64 then
			continue
		end
		v65 = v66
		v64 = v68
	end
	if v65 == nil then
		return nil
	end
	local v69 = {}
	while v65 > 0 do
		local v70 = v58[v65]
		v69[v70] = true
		v65 = v65 - #p54[v70]
	end
	local v71 = v69[1] == true
	local v72 = {
		{},
		{}
	}
	for v73, v74 in p54 do
		local v75
		if v69[v73] == true == v71 then
			v75 = v72[1]
		else
			v75 = v72[2]
		end
		for _, v76 in v74 do
			table.insert(v75, v76)
		end
	end
	return v72
end
function v_u_2.plan(p78, p79) -- name: plan
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_53, (copy) v_u_77
	local v_u_80 = {}
	local v81 = {}
	for _, v82 in p78.roster do
		local v83
		if type(v82) == "number" and v82 > 0 then
			v83 = v82 == math.floor(v82)
		else
			v83 = false
		end
		if not v83 or v_u_80[v82] ~= nil then
			continue
		end
		table.insert(v81, v82)
		v_u_80[v82] = #v81
	end
	local v84 = p78.parties
	local v85 = {}
	local v86 = {}
	for _, v87 in v81 do
		local v88
		if v84 then
			v88 = v84[v87]
		else
			v88 = nil
		end
		if type(v88) == "string" and v88 ~= "" then
			local v89 = v86[v88]
			if v89 == nil then
				v89 = {}
				v86[v88] = v89
				table.insert(v85, v89)
			end
			table.insert(v89, v87)
		else
			table.insert(v85, { v87 })
		end
	end
	local v90 = p78.seed
	local v91 = v_u_1.root(tostring(v90), 1)
	local v_u_92 = {}
	for _, v93 in v85 do
		v_u_92[v93] = v_u_1.fork(v91, "party", v93[1])
	end
	table.sort(v85, function(p94, p95)
		-- upvalues: (copy) v_u_92
		if #p94 == #p95 then
			if v_u_92[p94] == v_u_92[p95] then
				return p94[1] < p95[1]
			else
				return v_u_92[p94] < v_u_92[p95]
			end
		else
			return #p94 > #p95
		end
	end)
	local v96 = #v81
	local v97 = v_u_2.count(v96, p79)
	local v98 = v96 / v97
	local v_u_99 = math.ceil(v98)
	local v_u_100 = table.create(v97)
	for v101 = 1, v97 do
		v_u_100[v101] = {}
	end
	local function v107(p102) -- name: fewest
		-- upvalues: (ref) v_u_100
		local v103 = (1 / 0)
		local v104 = nil
		for v105, v106 in v_u_100 do
			if #v106 >= v103 or not p102(v105) then
				continue
			end
			v103 = #v106
			v104 = v105
		end
		return v104
	end
	for _, v108 in v85 do
		local v_u_109 = #v108
		local v111 = v107(function(p110)
			-- upvalues: (ref) v_u_100, (copy) v_u_109, (copy) v_u_99
			return #v_u_100[p110] + v_u_109 <= v_u_99
		end)
		if v111 == nil then
			v111 = v107(function()
				return true
			end)
			if #v_u_100[v111] > 0 and #v_u_100 < p79.maxPods then
				table.insert(v_u_100, {})
				v111 = #v_u_100
			end
		end
		local v112 = v_u_100[v111]
		for _, v113 in v108 do
			table.insert(v112, v113)
		end
	end
	local v114 = 0
	for _, v115 in v_u_100 do
		local v116 = #v115
		v114 = math.max(v114, v116)
	end
	if p79.podHumans < v114 then
		local v117 = v_u_53(v85, #v_u_100, p79.podHumans)
		local v118 = 0
		for _, v119 in v117 do
			local v120 = #v119
			v118 = math.max(v118, v120)
		end
		local v121 = 0
		for _, v122 in v_u_100 do
			local v123 = #v122
			v121 = math.max(v121, v123)
		end
		if v118 < v121 then
			v_u_100 = v117
		end
	end
	if #v_u_100 == 2 then
		local v124 = 0
		for _, v125 in v_u_100 do
			local v126 = #v125
			v124 = math.max(v124, v126)
		end
		if p79.podHumans < v124 then
			local v127 = v_u_77(v85, p79.podHumans)
			if v127 ~= nil then
				v_u_100 = v127
			end
		end
	end
	local v128 = p79.botsRefBase or -p79.refStride
	local v129 = {
		["pods"] = {},
		["podOf"] = {}
	}
	for _, v130 in v_u_100 do
		if #v130 == 0 then
			continue
		end
		table.sort(v130, function(p131, p132)
			-- upvalues: (copy) v_u_80
			return v_u_80[p131] < v_u_80[p132]
		end)
		local v133 = #v129.pods + 1
		local v134 = v129.pods
		local v135 = {
			["id"] = v133,
			["originZ"] = v_u_2.originZ(v133, p79.spacing),
			["refBase"] = v_u_2.refBase(v133, v128, p79.refStride),
			["humans"] = v130,
			["seed"] = v_u_2.seedOf(p78.seed, v133)
		}
		table.insert(v134, v135)
		for _, v136 in v130 do
			v129.podOf[v136] = v133
		end
	end
	return v129
end
function v_u_2.mirrorOrder(p137, p138) -- name: mirrorOrder
	-- upvalues: (copy) v_u_1
	local v139 = nil
	for _, v140 in p137.pods do
		if v140.id ~= p138 then
			continue
		end
		v139 = v140
	end
	if v139 == nil then
		return {}
	end
	local v141 = v139.seed
	local v142 = v_u_1.root(tostring(v141), 1)
	local v_u_143 = {}
	local v144 = {}
	for _, v145 in p137.pods do
		if v145.id == p138 then
			continue
		end
		for _, v146 in v145.humans do
			if v_u_143[v146] ~= nil then
				continue
			end
			v_u_143[v146] = v_u_1.fork(v142, "mirror", v146)
			table.insert(v144, v146)
		end
	end
	table.sort(v144, function(p147, p148)
		-- upvalues: (copy) v_u_143
		if v_u_143[p147] == v_u_143[p148] then
			return p147 < p148
		else
			return v_u_143[p147] < v_u_143[p148]
		end
	end)
	return v144
end
function v_u_2.beat(p149) -- name: beat
	-- upvalues: (copy) v_u_3
	local v150 = #p149 > 0
	local v151 = {}
	local v152 = {}
	local v153 = {}
	local v154 = {}
	local v155 = 0
	local v156 = "waiting"
	for _, v157 in p149 do
		for _, v158 in v157.present do
			if v151[v158] then
				continue
			end
			v151[v158] = true
			table.insert(v152, v158)
		end
		for _, v159 in v157.alive do
			if v153[v159] then
				continue
			end
			v153[v159] = true
			table.insert(v154, v159)
		end
		if v157.ended then
			break
		end
		v150 = false
		local v160 = v157.phase == "ended" and "deathmatch" or v157.phase
		local v161 = v_u_3[v160] or 1
		if v155 >= v161 then
			break
		end
		if v_u_3[v160] then
			v156 = v160
			v155 = v161
		else
			v155 = v161
			v156 = "waiting"
		end
	end
	if v150 then
		return "ended", v152, v154
	else
		return v156, v152, v154
	end
end
function v_u_2.merge(p_u_162) -- name: merge
	local v_u_163 = p_u_162.reports
	local v164 = p_u_162.teams
	local v165 = {}
	for v166 in v_u_163 do
		table.insert(v165, v166)
	end
	table.sort(v165, function(p167, p168)
		-- upvalues: (copy) p_u_162, (copy) v_u_163
		local v169 = p_u_162.endedAt[p167]
		if type(v169) ~= "number" then
			local v170 = v_u_163[p167].endedAt
			v169 = type(v170) ~= "number" and 0 or v170
		end
		local v171 = p_u_162.endedAt[p168]
		if type(v171) ~= "number" then
			local v172 = v_u_163[p168].endedAt
			v171 = type(v172) ~= "number" and 0 or v172
		end
		if v169 == v171 then
			return p167 < p168
		else
			return v169 < v171
		end
	end)
	local v173 = {}
	local v174 = {}
	local v175 = nil
	for _, v176 in v165 do
		local v177 = v_u_163[v176]
		for _, v178 in v177.placements or {} do
			local v179 = table.clone(v178)
			local v180
			if v164 then
				v180 = v164[v178.userId]
			else
				v180 = nil
			end
			if v180 ~= nil then
				v179.team = v180
			end
			table.insert(v173, v179)
		end
		local v181 = v177.winnerUserIds
		if type(v181) == "table" and #v181 > 0 then
			for _, v182 in v181 do
				table.insert(v174, v182)
			end
		else
			local v183 = v177.winnerUserId
			if type(v183) == "number" then
				local v184 = v177.winnerUserId
				table.insert(v174, v184)
			end
		end
		local v185 = v177.endedAt
		local v186
		if type(v185) == "number" then
			v186 = v177.endedAt
		else
			v186 = p_u_162.endedAt[v176]
		end
		if type(v186) ~= "number" or v175 ~= nil and v175 >= v186 then
			break
		end
		v175 = v186
	end
	local v187 = v174[1]
	for _, v188 in v174 do
		if v188 <= 0 then
			continue
		end
		v187 = v188
	end
	local v189 = {
		["winnerUserId"] = v187
	}
	if #v174 <= 0 then
		v174 = nil
	end
	v189.winnerUserIds = v174
	v189.placements = v173
	v189.endedAt = v175 or 0
	return v189
end
function v_u_2.settle(p190, p191, p192, p193) -- name: settle
	for _, v194 in p191 do
		if not v194 then
			continue
		end
		return "collapse"
	end
	local v195 = #p190
	if v195 == 0 then
		return "collapse"
	end
	local v196 = true
	for v197 = 1, v195 do
		if p190[v197] == true then
			continue
		end
		v196 = false
	end
	return v196 and "release" or (p193 <= p192 and "collapse" or "wait")
end
return v_u_2