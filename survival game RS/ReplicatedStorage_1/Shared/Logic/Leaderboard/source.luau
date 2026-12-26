local v_u_34 = {
	["BOARDS"] = table.freeze({ "wins", "kills" }),
	["VIEW_VERSION"] = 1,
	["key"] = function(p1) -- name: key
		return "u_" .. string.format("%d", p1)
	end,
	["userOf"] = function(p2) -- name: userOf
		if type(p2) == "string" and string.sub(p2, 1, 2) == "u_" then
			local v3 = string.sub(p2, 3)
			if string.match(v3, "^[1-9]%d*$") and #v3 <= 16 then
				local v4 = tonumber(v3)
				if v4 == nil or (v4 <= 0 or v4 > 9007199254740992) then
					return nil
				else
					return v4
				end
			else
				return nil
			end
		else
			return nil
		end
	end,
	["count"] = function(p5, p6) -- name: count
		local v7
		if type(p5) == "number" and (p5 == p5 and (p5 ~= (1 / 0) and p5 ~= (-1 / 0))) then
			v7 = p5 % 1 == 0
		else
			v7 = false
		end
		if v7 then
			if p5 < 1 or p6 < p5 then
				return nil
			else
				return p5
			end
		else
			return nil
		end
	end,
	["totals"] = function(p8) -- name: totals
		local v9 = {}
		local v10 = p8.wins
		local v11
		if type(v10) == "number" and (v10 == v10 and (v10 ~= (1 / 0) and v10 ~= (-1 / 0))) then
			v11 = v10 % 1 == 0
		else
			v11 = false
		end
		v9.wins = (not v11 or v10 <= 0) and 0 or v10
		local v12 = p8.kills
		local v13
		if type(v12) == "number" and (v12 == v12 and (v12 ~= (1 / 0) and v12 ~= (-1 / 0))) then
			v13 = v12 % 1 == 0
		else
			v13 = false
		end
		v9.kills = (not v13 or v12 <= 0) and 0 or v12
		return v9
	end,
	["wants"] = function(p14, p15, p16) -- name: wants
		-- upvalues: (copy) v_u_34
		local v17 = {}
		local v18
		if type(p14) == "number" and (p14 == p14 and (p14 ~= (1 / 0) and p14 ~= (-1 / 0))) then
			v18 = p14 % 1 == 0
		else
			v18 = false
		end
		if not v18 or p14 <= 0 then
			return v17
		end
		for _, v19 in v_u_34.BOARDS do
			local v20 = p15[v19]
			local v21 = not p16 and 0 or p16[v19]
			local v22
			if type(v20) == "number" and (v20 == v20 and (v20 ~= (1 / 0) and v20 ~= (-1 / 0))) then
				v22 = v20 % 1 == 0
			else
				v22 = false
			end
			if not v22 or (v20 <= 0 or v21 >= v20) then
				continue
			end
			table.insert(v17, v19)
		end
		return v17
	end,
	["raise"] = function(p23, p24) -- name: raise
		local v25
		if type(p23) == "number" and (p23 == p23 and (p23 ~= (1 / 0) and p23 ~= (-1 / 0))) then
			v25 = p23 % 1 == 0
		else
			v25 = false
		end
		if v25 and p24 <= p23 then
			return nil
		else
			return p24
		end
	end,
	["entries"] = function(p26, p27) -- name: entries
		-- upvalues: (copy) v_u_34
		local v28 = {}
		if type(p26) ~= "table" then
			return v28
		end
		local v29 = {}
		for _, v30 in p26 do
			if type(v30) ~= "table" then
				continue
			end
			local v31 = v_u_34.userOf(v30.key)
			local v32 = v_u_34.count(v30.value, p27)
			if not (v31 and v32) then
				continue
			end
			local v33 = v29[v31]
			if v33 == nil then
				table.insert(v28, {
					["userId"] = v31,
					["value"] = v32
				})
				v29[v31] = #v28
			else
				if v28[v33].value >= v32 then
					continue
				end
				v28[v33].value = v32
			end
		end
		return v28
	end
}
local function v_u_37(p35, p36) -- name: before
	if p35.value == p36.value then
		return p35.userId < p36.userId
	else
		return p35.value > p36.value
	end
end
function v_u_34.merge(p38, p39, p40) -- name: merge
	-- upvalues: (copy) v_u_37
	local v41 = {}
	for _, v42 in p38 do
		local v43 = v41[v42.userId]
		if v43 ~= nil and v43 >= v42.value then
			continue
		end
		v41[v42.userId] = v42.value
	end
	for v44, v45 in p39 do
		if v44 <= 0 or v45 <= 0 then
			continue
		end
		local v46 = v41[v44]
		if v46 ~= nil and v46 >= v45 then
			continue
		end
		v41[v44] = v45
	end
	local v47 = {}
	for v48, v49 in v41 do
		table.insert(v47, {
			["userId"] = v48,
			["value"] = v49
		})
	end
	table.sort(v47, v_u_37)
	while p40 < #v47 do
		table.remove(v47)
	end
	return v47
end
function v_u_34.rank(p50) -- name: rank
	local v51 = {}
	for v55, v53 in p50 do
		local v54 = v51[v55 - 1]
		if v54 and v54.value == v53.value then
			local v55 = v54.rank
		end
		local v56 = {
			["rank"] = v55,
			["userId"] = v53.userId,
			["value"] = v53.value
		}
		table.insert(v51, v56)
	end
	return v51
end
function v_u_34.rankOf(p57, p58) -- name: rankOf
	for _, v59 in p57 do
		if v59.userId ~= p58 then
			continue
		end
		return v59
	end
	return nil
end
function v_u_34.short(p60) -- name: short
	local v61
	if type(p60) == "number" and (p60 == p60 and (p60 ~= (1 / 0) and p60 ~= (-1 / 0))) then
		v61 = p60 % 1 == 0
	else
		v61 = false
	end
	if v61 and p60 >= 0 then
		if p60 < 1000 then
			return string.format("%d", p60)
		elseif p60 < 1000000 then
			local v62 = p60 * 10 / 1000
			local v63 = math.floor(v62)
			if v63 < 100 then
				local v64 = v63 // 10
				local v65 = v63 % 10
				if v65 == 0 then
					return ("%*K"):format(v64)
				else
					return ("%*.%*K"):format(v64, v65)
				end
			else
				local v66 = p60 / 1000
				return ("%*K"):format((math.floor(v66)))
			end
		elseif p60 < 1000000000 then
			local v67 = p60 * 10 / 1000000
			local v68 = math.floor(v67)
			if v68 < 100 then
				local v69 = v68 // 10
				local v70 = v68 % 10
				if v70 == 0 then
					return ("%*M"):format(v69)
				else
					return ("%*.%*M"):format(v69, v70)
				end
			else
				local v71 = p60 / 1000000
				return ("%*M"):format((math.floor(v71)))
			end
		else
			local v72 = p60 * 10 / 1000000000
			local v73 = math.floor(v72)
			if v73 < 100 then
				local v74 = v73 // 10
				local v75 = v73 % 10
				if v75 == 0 then
					return ("%*B"):format(v74)
				else
					return ("%*.%*B"):format(v74, v75)
				end
			else
				local v76 = p60 / 1000000000
				return ("%*B"):format((math.floor(v76)))
			end
		end
	else
		return "0"
	end
end
function v_u_34.pacer(p77, p78) -- name: pacer
	return {
		["tokens"] = p77.burst,
		["at"] = p78
	}
end
function v_u_34.take(p79, p80, p81, p82) -- name: take
	local v83 = p80.perMinute / 60
	if p79.at < p81 then
		local v84 = p80.burst
		local v85 = p79.tokens + (p81 - p79.at) * v83
		p79.tokens = math.min(v84, v85)
		p79.at = p81
	end
	if p82 ~= nil and p82 <= p80.reserve then
		return false, p80.recheckS
	end
	if p79.tokens < 1 then
		return false, (1 - p79.tokens) / v83
	end
	p79.tokens = p79.tokens - 1
	return true, 0
end
function v_u_34.retryS(p86, p87, p88) -- name: retryS
	local v89 = p87.delaysS[p86]
	if v89 == nil then
		return nil
	else
		return v89 * (p87.jitter * (p88 * 2 - 1) + 1)
	end
end
function v_u_34.view(p90, p91, p92, p93) -- name: view
	-- upvalues: (copy) v_u_34
	local v94 = {}
	for _, v95 in v_u_34.BOARDS do
		local v96 = {}
		for v97, v98 in p90[v95] or {} do
			if p92 < v97 then
				break
			end
			local v99 = p91(v98.userId)
			local v100 = {
				["r"] = v98.rank,
				["id"] = v98.userId
			}
			local v101
			if v99 then
				v101 = v99.display
			else
				v101 = nil
			end
			v100.n = v101
			local v102
			if v99 then
				v102 = v99.user
			else
				v102 = nil
			end
			v100.u = v102
			v100.v = v98.value
			table.insert(v96, v100)
		end
		v94[v95] = v96
	end
	return {
		["v"] = v_u_34.VIEW_VERSION,
		["at"] = p93,
		["boards"] = v94
	}
end
local function v_u_108(p103, p104) -- name: shortText
	if type(p103) ~= "string" or p103 == "" then
		return nil
	end
	local v105 = utf8.len(p103)
	if v105 == nil then
		return nil
	end
	if v105 <= p104 then
		return p103
	end
	local v106 = utf8.offset(p103, p104 + 1)
	if not v106 then
		return p103
	end
	local v107 = v106 - 1
	return string.sub(p103, 1, v107)
end
function v_u_34.parseView(p109, p110, p111) -- name: parseView
	-- upvalues: (copy) v_u_34, (copy) v_u_108
	if type(p109) ~= "table" then
		return nil
	end
	if p109.v == v_u_34.VIEW_VERSION then
		local v112 = p109.at
		local v113
		if type(v112) == "number" and (v112 == v112 and (v112 ~= (1 / 0) and v112 ~= (-1 / 0))) then
			v113 = v112 % 1 == 0
		else
			v113 = false
		end
		if v113 then
			local v114 = p109.boards
			if type(v114) == "table" then
				local v115 = {}
				for _, v116 in v_u_34.BOARDS do
					local v117 = {}
					local v118 = p109.boards[v116]
					if type(v118) == "table" then
						for _, v119 in v118 do
							if p110 <= #v117 then
								break
							end
							if type(v119) ~= "table" then
								continue
							end
							local v120 = v_u_34.count(v119.r, p111)
							local v121 = v119.id
							local v122
							if type(v121) == "number" and (v121 == v121 and (v121 ~= (1 / 0) and v121 ~= (-1 / 0))) then
								v122 = v121 % 1 == 0
							else
								v122 = false
							end
							local v123
							if v122 and (v119.id > 0 and v119.id <= 9007199254740992) then
								v123 = v119.id
							else
								v123 = nil
							end
							local v124 = v_u_34.count(v119.v, p111)
							if not (v120 and (v123 and v124)) then
								continue
							end
							local v125 = {
								["r"] = v120,
								["id"] = v123,
								["n"] = v_u_108(v119.n, 32),
								["u"] = v_u_108(v119.u, 32),
								["v"] = v124
							}
							table.insert(v117, v125)
						end
					end
					v115[v116] = v117
				end
				return {
					["v"] = v_u_34.VIEW_VERSION,
					["at"] = p109.at,
					["boards"] = v115
				}
			end
		end
	end
	return nil
end
function v_u_34.layout(p126) -- name: layout
	local v127 = p126.facing[1]
	local v128 = p126.facing[2]
	local v129 = v127 * v127 + v128 * v128
	local v130 = math.sqrt(v129)
	if v130 < 1e-9 then
		v127 = 1
		v130 = 1
		v128 = 0
	end
	local v131 = v127 / v130
	local v132 = v128 / v130
	local v133 = -v131
	local v134 = p126.face
	local v135 = p126.at[1]
	local v136 = p126.at[2]
	local v137 = v134.width + p126.frame.bar * 2
	local v138 = p126.frame.depth
	local v139 = p126.header.depth
	local v140 = p126.footing.depth
	local v141 = math.max(v138, v139, v140)
	local v142 = v134.bottom + v134.height + p126.frame.bar + p126.header.height
	local v143 = v134.width / 2 - p126.legs.inset
	local v144 = v132
	local v145 = {}
	for _, v146 in { -1, 1 } do
		local v147 = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v135 + v132 * v143 * v146,
			["z"] = v136 + v133 * v143 * v146
		}
		table.insert(v145, v147)
	end
	local v148 = (v137 + 1) / 2
	local v149 = {}
	local v150 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v135 + v132 * v148 * -1 - v131 * 0,
		["z"] = v136 + v133 * v148 * -1 - v144 * 0
	}
	table.insert(v149, v150)
	local v151 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v135 + v132 * v148 * 1 - v131 * 0,
		["z"] = v136 + v133 * v148 * 1 - v144 * 0
	}
	table.insert(v149, v151)
	local v152 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v135 + v132 * v148 * 1 - v131 * v141,
		["z"] = v136 + v133 * v148 * 1 - v144 * v141
	}
	table.insert(v149, v152)
	local v153 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v135 + v132 * v148 * -1 - v131 * v141,
		["z"] = v136 + v133 * v148 * -1 - v144 * v141
	}
	table.insert(v149, v153)
	local v154 = (1 / 0)
	local v155 = (-1 / 0)
	local v156 = (1 / 0)
	local v157 = (-1 / 0)
	for _, v158 in v149 do
		local v159 = v158.x
		v154 = math.min(v154, v159)
		local v160 = v158.x
		v155 = math.max(v155, v160)
		local v161 = v158.z
		v156 = math.min(v156, v161)
		local v162 = v158.z
		v157 = math.max(v157, v162)
	end
	local v163 = {
		["centre"] = {
			["x"] = v135,
			["y"] = v134.bottom + v134.height / 2,
			["z"] = v136
		},
		["facing"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v131,
			["z"] = v144
		},
		["right"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v132,
			["z"] = v133
		},
		["width"] = v134.width,
		["height"] = v134.height,
		["bottom"] = v134.bottom,
		["top"] = v142,
		["depth"] = v141,
		["feet"] = v145,
		["bounds"] = {
			["at"] = {
				["x"] = (v154 + v155) / 2,
				["y"] = v142 / 2,
				["z"] = (v156 + v157) / 2
			},
			["size"] = {
				["x"] = v155 - v154,
				["y"] = v142,
				["z"] = v157 - v156
			}
		},
		["corners"] = v149
	}
	return v163
end
return v_u_34