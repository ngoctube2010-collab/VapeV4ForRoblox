require("../Types/Party")
local v_u_1 = {}
local function v_u_2() -- name: changes
	return {
		["order"] = {},
		["seen"] = {},
		["notices"] = {}
	}
end
local function v_u_9(p3, p4, p5, p6) -- name: touch
	if not p3.seen[p4] then
		p3.seen[p4] = true
		local v7 = p3.order
		table.insert(v7, p4)
		p3.notices[p4] = {}
	end
	if p5 and p6 then
		local v8 = p3.notices[p4]
		table.insert(v8, {
			["kind"] = p5,
			["other"] = p6
		})
	end
end
local function v_u_17(p10) -- name: list
	local v11 = {}
	for _, v12 in p10.order do
		local v13 = p10.notices[v12]
		local v14 = {
			["userId"] = v12,
			["notice"] = v13[1]
		}
		table.insert(v11, v14)
		for v15 = 2, #v13 do
			local v16 = {
				["userId"] = v12,
				["notice"] = v13[v15]
			}
			table.insert(v11, v16)
		end
	end
	return v11
end
function v_u_1.new(p18, p19) -- name: new
	return {
		["cfg"] = p18,
		["newId"] = p19,
		["parties"] = {},
		["partyOf"] = {},
		["outgoing"] = {},
		["incoming"] = {},
		["cooldowns"] = {},
		["pressed"] = {}
	}
end
local v_u_20 = table.freeze({})
local function v_u_27(p21, p22) -- name: drop
	for _, v23 in { p21.outgoing, p21.incoming } do
		local v24
		if v23 == p21.outgoing then
			v24 = p22.from
		else
			v24 = p22.to
		end
		local v25 = v23[v24]
		if not v25 then
			continue
		end
		local v26 = table.find(v25, p22)
		if v26 then
			table.remove(v25, v26)
		end
		if #v25 ~= 0 then
			continue
		end
		v23[v24] = nil
	end
end
local function v_u_39(p28, p29, p30) -- name: pending
	-- upvalues: (copy) v_u_20
	local v31 = {}
	local v32 = p28.partyOf[p29]
	local v33
	if v32 then
		v33 = p28.parties[v32]
	else
		v33 = nil
	end
	for _, v34 in not v33 and { p29 } or v33.members do
		for _, v35 in p28.outgoing[v34] or v_u_20 do
			local v36
			if v35 == nil then
				v36 = false
			else
				v36 = p30 < v35.expiresAt
			end
			if not v36 then
				continue
			end
			table.insert(v31, v35)
		end
	end
	table.sort(v31, function(p37, p38)
		if p37.at == p38.at then
			return p37.from < p38.from
		else
			return p37.at < p38.at
		end
	end)
	return v31
end
local function v_u_46(p40, p41, p42) -- name: withdrawAll
	-- upvalues: (copy) v_u_20, (copy) v_u_27
	for _, v43 in table.clone(p40.outgoing[p41] or v_u_20) do
		v_u_27(p40, v43)
		local v44 = v43.to
		if p42.seen[v44] then
			continue
		end
		p42.seen[v44] = true
		local v45 = p42.order
		table.insert(v45, v44)
		p42.notices[v44] = {}
	end
end
local function v_u_53(p47, p48, p49) -- name: closeIfFull
	-- upvalues: (copy) v_u_46, (copy) v_u_20, (copy) v_u_27, (copy) v_u_9
	local v50
	if p48 == nil then
		v50 = false
	else
		v50 = #p48.members >= p47.cfg.maxSize
	end
	if v50 then
		for _, v51 in p48.members do
			v_u_46(p47, v51, p49)
			for _, v52 in table.clone(p47.incoming[v51] or v_u_20) do
				v_u_27(p47, v52)
				v_u_9(p49, v52.from, "closed", v51)
			end
		end
	end
end
local function v_u_60(p54, p55, p56, p57) -- name: settle
	-- upvalues: (copy) v_u_46, (copy) v_u_20, (copy) v_u_27, (copy) v_u_9
	if not p56 then
		v_u_46(p54, p55, p57)
	end
	local v58 = p54.partyOf[p55]
	for _, v59 in table.clone(p54.incoming[p55] or v_u_20) do
		v_u_27(p54, v59)
		if p54.partyOf[v59.from] == v58 then
			continue
		end
		v_u_9(p57, v59.from, "closed", p55)
	end
end
local function v_u_67(p61, p62, p63, p64, p65) -- name: form
	-- upvalues: (copy) v_u_9, (copy) v_u_60, (copy) v_u_53
	local v66 = {
		["id"] = p62,
		["members"] = { p63, p64 }
	}
	p61.parties[p62] = v66
	p61.partyOf[p63] = p62
	p61.partyOf[p64] = p62
	v_u_9(p65, p63, "formed", p64)
	v_u_9(p65, p64, "formed", p63)
	v_u_60(p61, p64, false, p65)
	v_u_60(p61, p63, true, p65)
	v_u_53(p61, v66, p65)
end
local function v_u_75(p68, p69, p70, p71, p72) -- name: enter
	-- upvalues: (copy) v_u_9, (copy) v_u_60, (copy) v_u_53
	for _, v73 in p69.members do
		v_u_9(p72, v73, "joined", p70)
	end
	local v74 = p69.members
	table.insert(v74, p70)
	p68.partyOf[p70] = p69.id
	v_u_9(p72, p70, "entered", p71)
	v_u_60(p68, p70, false, p72)
	v_u_53(p68, p69, p72)
end
local function v_u_84(p76, p77, p78, p79, p80) -- name: join
	-- upvalues: (copy) v_u_27, (copy) v_u_67, (copy) v_u_75
	v_u_27(p76, p79)
	local v81 = p76.partyOf[p77]
	local v82
	if v81 then
		v82 = p76.parties[v81]
	else
		v82 = nil
	end
	if not v82 then
		local v83 = p76.partyOf[p78]
		if v83 then
			v82 = p76.parties[v83]
		else
			v82 = nil
		end
	end
	if v82 == nil then
		v_u_67(p76, p76.newId(), p77, p78, p80)
		return
	elseif p76.partyOf[p77] == v82.id then
		v_u_75(p76, v82, p78, p77, p80)
	else
		v_u_75(p76, v82, p77, p78, p80)
	end
end
local function v_u_92(p85, p86) -- name: depart
	local v87 = p85.partyOf[p86]
	local v88
	if v87 then
		v88 = p85.parties[v87]
	else
		v88 = nil
	end
	p85.partyOf[p86] = nil
	if v88 == nil then
		return nil
	end
	local v89 = table.find(v88.members, p86)
	if v89 then
		table.remove(v88.members, v89)
	end
	local v90 = table.clone(v88.members)
	if #v90 <= 1 then
		p85.parties[v88.id] = nil
		for _, v91 in v90 do
			p85.partyOf[v91] = nil
		end
	end
	return v90
end
local function v_u_98(p93, p94, p95) -- name: tellRest
	-- upvalues: (copy) v_u_9
	local v96 = #p94 == 1 and "partnerLeft" or "memberLeft"
	for _, v97 in p94 do
		v_u_9(p93, v97, v96, p95)
	end
end
local function v_u_148(p99, p100, p101, p102, p103, p104) -- name: send
	-- upvalues: (copy) v_u_2, (copy) v_u_20, (copy) v_u_84, (copy) v_u_17, (copy) v_u_39, (copy) v_u_27, (copy) v_u_9
	if p100 == p101 then
		return false, "Self", {}
	end
	local v105 = p99.partyOf[p100]
	local v106
	if v105 then
		v106 = p99.parties[v105]
	else
		v106 = nil
	end
	local v107 = p99.partyOf[p101]
	local v108
	if v107 then
		v108 = p99.parties[v107]
	else
		v108 = nil
	end
	if v106 and v108 then
		return false, p104 and "Full" or "Taken", {}
	end
	if v108 and not p104 then
		return false, "Taken", {}
	end
	local v109
	if v106 == nil then
		v109 = false
	else
		v109 = #v106.members >= p99.cfg.maxSize
	end
	if not v109 then
		local v110
		if v108 == nil then
			v110 = false
		else
			v110 = #v108.members >= p99.cfg.maxSize
		end
		if not v110 then
			local v111 = p99.partyOf[p100]
			local v112
			if v111 then
				v112 = p99.parties[v111]
			else
				v112 = nil
			end
			for _, v113 in not v112 and { p100 } or v112.members do
				if not p103(v113) then
					continue
				end
				v114 = true
			end
			local v114 = false
			if v114 then
				return false, "Queued", {}
			end
			local v115 = p99.partyOf[p101]
			local v116
			if v115 then
				v116 = p99.parties[v115]
			else
				v116 = nil
			end
			for _, v117 in not v116 and { p101 } or v116.members do
				if not p103(v117) then
					continue
				end
				v118 = true
			end
			local v118 = false
			if v118 then
				return false, "Busy", {}
			end
			local v119 = v_u_2()
			local v120 = p99.partyOf[p101]
			local v121
			if v120 then
				v121 = p99.parties[v120]
			else
				v121 = nil
			end
			for _, v122 in not v121 and { p101 } or v121.members do
				for _, v124 in p99.outgoing[v122] or v_u_20 do
					if v124.to ~= p100 then
						continue
					end
				end
				local v124 = nil
				if not v124 then
					break
				end
				local v125
				if v124 == nil then
					v125 = false
				else
					v125 = p102 < v124.expiresAt
				end
				if not v125 then
					break
				end
				v_u_84(p99, v122, p100, v124, v119)
				return true, nil, v_u_17(v119)
			end
			local v126 = p99.cooldowns[("%*:%*"):format(p100, p101)]
			if v126 and p102 < v126 then
				return false, "Cooldown", {}
			end
			for _, v128 in p99.outgoing[p100] or v_u_20 do
				if v128.to ~= p101 then
					continue
				end
			end
			local v128 = nil
			if v128 then
				local v129
				if v128 == nil then
					v129 = false
				else
					v129 = p102 < v128.expiresAt
				end
				if v129 then
					return true, nil, {}
				end
			end
			local v130 = 0
			local v131 = nil
			for _, v132 in p99.incoming[p101] or v_u_20 do
				local v133
				if v132 == nil then
					v133 = false
				else
					v133 = p102 < v132.expiresAt
				end
				if not v133 or v132.from == p100 then
					continue
				end
				v130 = v130 + 1
				if v131 ~= nil then
					continue
				end
				v131 = v132
			end
			local v134 = p99.cfg.maxIncoming <= v130
			if v134 and (v131 and p102 - v131.at < p99.cfg.dropGuardS) then
				return false, "TooMany", {}
			end
			local v135 = v_u_39(p99, p100, p102)
			local v136 = p99.cfg.maxSize
			local v137 = p99.partyOf[p100]
			local v138
			if v137 then
				v138 = p99.parties[v137]
			else
				v138 = nil
			end
			local v139 = v136 - #(not v138 and { p100 } or v138.members)
			local v140 = nil
			if not p104 and v139 <= #v135 then
				for _, v141 in v135 do
					if v141.from ~= p100 then
						continue
					end
					v140 = v141
				end
				if v140 == nil then
					return false, "Waiting", {}
				end
			end
			if v140 then
				v_u_27(p99, v140)
				local v142 = v140.to
				if not v119.seen[v142] then
					v119.seen[v142] = true
					local v143 = v119.order
					table.insert(v143, v142)
					v119.notices[v142] = {}
				end
			end
			if v128 then
				v_u_27(p99, v128)
			end
			if v134 and v131 then
				v_u_27(p99, v131)
				v_u_9(v119, v131.from, "expired", p101)
			end
			local v144 = {
				["from"] = p100,
				["to"] = p101,
				["at"] = p102,
				["expiresAt"] = p102 + p99.cfg.inviteTtlS
			}
			local v145 = p99.outgoing[p100] or {}
			table.insert(v145, v144)
			p99.outgoing[p100] = v145
			local v146 = p99.incoming[p101] or {}
			table.insert(v146, v144)
			p99.incoming[p101] = v146
			v_u_9(v119, p100, "sent", p101)
			if not v119.seen[p101] then
				v119.seen[p101] = true
				local v147 = v119.order
				table.insert(v147, p101)
				v119.notices[p101] = {}
			end
			return true, nil, v_u_17(v119)
		end
	end
	return false, "PartyFull", {}
end
function v_u_1.invite(p149, p150, p151, p152, p153) -- name: invite
	-- upvalues: (copy) v_u_148
	return v_u_148(p149, p150, p151, p152, p153, false)
end
function v_u_1.respond(p154, p155, p156, p157, p158, p159) -- name: respond
	-- upvalues: (copy) v_u_20, (copy) v_u_2, (copy) v_u_27, (copy) v_u_9, (copy) v_u_17, (copy) v_u_84
	for _, v161 in p154.outgoing[p156] or v_u_20 do
		if v161.to ~= p155 then
			continue
		end
	end
	local v161 = nil
	local v162 = p154.partyOf[p155]
	local v163
	if v162 then
		v163 = p154.parties[v162]
	else
		v163 = nil
	end
	local v164 = p154.partyOf[p156]
	local v165
	if v164 then
		v165 = p154.parties[v164]
	else
		v165 = nil
	end
	if p157 and (v163 and v165) then
		return false, v163 == v165 and "Taken" or "Full", {}
	end
	if v161 == nil then
		return false, "Expired", {}
	end
	local v166 = v_u_2()
	local v167
	if v161 == nil then
		v167 = false
	else
		v167 = p158 < v161.expiresAt
	end
	if not v167 then
		v_u_27(p154, v161)
		v_u_9(v166, p156, "expired", p155)
		if not v166.seen[p155] then
			v166.seen[p155] = true
			local v168 = v166.order
			table.insert(v168, p155)
			v166.notices[p155] = {}
		end
		return false, "Expired", v_u_17(v166)
	end
	if not p157 then
		v_u_27(p154, v161)
		p154.cooldowns[("%*:%*"):format(p156, p155)] = p158 + p154.cfg.declineCooldownS
		v_u_9(v166, p156, "declined", p155)
		if not v166.seen[p155] then
			v166.seen[p155] = true
			local v169 = v166.order
			table.insert(v169, p155)
			v166.notices[p155] = {}
		end
		return true, nil, v_u_17(v166)
	end
	local v170
	if v163 == nil then
		v170 = false
	else
		v170 = #v163.members >= p154.cfg.maxSize
	end
	if not v170 then
		local v171
		if v165 == nil then
			v171 = false
		else
			v171 = #v165.members >= p154.cfg.maxSize
		end
		if not v171 then
			local v172 = p154.partyOf[p155]
			local v173
			if v172 then
				v173 = p154.parties[v172]
			else
				v173 = nil
			end
			for _, v174 in not v173 and { p155 } or v173.members do
				if not p159(v174) then
					continue
				end
				v175 = true
			end
			local v175 = false
			if v175 then
				return false, "Queued", {}
			end
			local v176 = p154.partyOf[p156]
			local v177
			if v176 then
				v177 = p154.parties[v176]
			else
				v177 = nil
			end
			for _, v178 in not v177 and { p156 } or v177.members do
				if not p159(v178) then
					continue
				end
				v179 = true
			end
			local v179 = false
			if v179 then
				return false, "Busy", {}
			end
			v_u_84(p154, p156, p155, v161, v166)
			return true, nil, v_u_17(v166)
		end
	end
	v_u_27(p154, v161)
	if not v166.seen[p156] then
		v166.seen[p156] = true
		local v180 = v166.order
		table.insert(v180, p156)
		v166.notices[p156] = {}
	end
	if not v166.seen[p155] then
		v166.seen[p155] = true
		local v181 = v166.order
		table.insert(v181, p155)
		v166.notices[p155] = {}
	end
	return false, "PartyFull", v_u_17(v166)
end
function v_u_1.seat(p182, p183, p184, p185, _) -- name: seat
	-- upvalues: (copy) v_u_2, (copy) v_u_75, (copy) v_u_67, (copy) v_u_17
	if p184 == p185 then
		return false, "Self", {}
	end
	if p182.partyOf[p184] then
		return false, "Busy", {}
	end
	local v186
	if p183 then
		v186 = p182.parties[p183]
	else
		v186 = nil
	end
	if v186 == nil and p185 then
		local v187 = p182.partyOf[p185]
		if v187 then
			v186 = p182.parties[v187]
		else
			v186 = nil
		end
	end
	local v188
	if v186 == nil then
		v188 = false
	else
		v188 = #v186.members >= p182.cfg.maxSize
	end
	if v188 then
		return false, "Full", {}
	end
	local v189 = v_u_2()
	if v186 then
		local v190
		if p185 == nil then
			v190 = false
		else
			v190 = p182.partyOf[p185] == v186.id
		end
		local v191 = v_u_75
		if not v190 then
			p185 = v186.members[1]
		end
		v191(p182, v186, p184, p185, v189)
	else
		if not p185 then
			return false, "NotFound", {}
		end
		v_u_67(p182, p183 or p182.newId(), p185, p184, v189)
	end
	return true, nil, v_u_17(v189)
end
function v_u_1.leave(p192, p193, _, p194) -- name: leave
	-- upvalues: (copy) v_u_2, (copy) v_u_92, (copy) v_u_9, (copy) v_u_98, (copy) v_u_46, (copy) v_u_17
	if not p192.partyOf[p193] then
		if not p192.outgoing[p193] then
			return true, nil, {}
		end
		local v195 = v_u_2()
		if not v195.seen[p193] then
			v195.seen[p193] = true
			local v196 = v195.order
			table.insert(v196, p193)
			v195.notices[p193] = {}
		end
		v_u_46(p192, p193, v195)
		return true, nil, v_u_17(v195)
	end
	if p194(p193) then
		return false, "Queued", {}
	end
	local v197 = p192.partyOf[p193]
	local v198
	if v197 then
		v198 = p192.parties[v197]
	else
		v198 = nil
	end
	for _, v199 in not v198 and { p193 } or v198.members do
		if not p194(v199) then
			continue
		end
		v200 = true
	end
	local v200 = false
	if v200 then
		return false, "Busy", {}
	end
	local v201 = v_u_2()
	local v202 = v_u_92(p192, p193) or {}
	v_u_9(v201, p193, "left", v202[1] or p193)
	v_u_98(v201, v202, p193)
	v_u_46(p192, p193, v201)
	return true, nil, v_u_17(v201)
end
function v_u_1.remove(p203, p204, _) -- name: remove
	-- upvalues: (copy) v_u_2, (copy) v_u_92, (copy) v_u_98, (copy) v_u_46, (copy) v_u_20, (copy) v_u_27, (copy) v_u_9, (copy) v_u_17
	local v205 = v_u_2()
	local v206 = v_u_92(p203, p204)
	if v206 then
		v_u_98(v205, v206, p204)
	end
	v_u_46(p203, p204, v205)
	for _, v207 in table.clone(p203.incoming[p204] or v_u_20) do
		v_u_27(p203, v207)
		v_u_9(v205, v207.from, "closed", p204)
	end
	p203.pressed[p204] = nil
	local v208 = ("%*:"):format(p204)
	local v209 = (":%*"):format(p204)
	for v210 in table.clone(p203.cooldowns) do
		local v211 = #v208
		if string.sub(v210, 1, v211) ~= v208 then
			local v212 = -#v209
			if string.sub(v210, v212) ~= v209 then
				continue
			end
		end
		p203.cooldowns[v210] = nil
	end
	return v_u_17(v205)
end
function v_u_1.expire(p213, p214) -- name: expire
	-- upvalues: (copy) v_u_2, (copy) v_u_27, (copy) v_u_9, (copy) v_u_17
	local v215 = {}
	for _, v216 in p213.outgoing do
		for _, v217 in v216 do
			local v218
			if v217 == nil then
				v218 = false
			else
				v218 = p214 < v217.expiresAt
			end
			if v218 then
				continue
			end
			table.insert(v215, v217)
		end
	end
	table.sort(v215, function(p219, p220)
		if p219.at == p220.at then
			if p219.from == p220.from then
				return p219.to < p220.to
			else
				return p219.from < p220.from
			end
		else
			return p219.at < p220.at
		end
	end)
	local v221 = v_u_2()
	for _, v222 in v215 do
		v_u_27(p213, v222)
		v_u_9(v221, v222.from, "expired", v222.to)
		local v223 = v222.to
		if v221.seen[v223] then
			continue
		end
		v221.seen[v223] = true
		local v224 = v221.order
		table.insert(v224, v223)
		v221.notices[v223] = {}
	end
	for v225, v226 in table.clone(p213.cooldowns) do
		if v226 > p214 then
			continue
		end
		p213.cooldowns[v225] = nil
	end
	return v_u_17(v221)
end
function v_u_1.launchData(p227) -- name: launchData
	return ("sgp:%*"):format((string.format("%d", p227)))
end
function v_u_1.parseLaunch(p228) -- name: parseLaunch
	if type(p228) == "string" and #p228 <= 32 then
		if string.sub(p228, 1, 4) == "sgp:" then
			local v229 = string.match(string.sub(p228, 5), "^(%d+)$")
			if v229 == nil or #v229 > 16 then
				return nil
			else
				local v230 = tonumber(v229)
				if v230 == nil or (v230 < 1 or (v230 > 9007199254740992 or v230 % 1 ~= 0)) then
					return nil
				else
					return v230
				end
			end
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_1.pressed(p231, p232, p233) -- name: pressed
	p231.pressed[p232] = p233
end
function v_u_1.canLink(p234, p235, p236, p237, p238, p239, p240) -- name: canLink
	if p235 == p236 then
		return false, "Self"
	elseif p239 then
		if p234.partyOf[p235] then
			return false, "Full"
		else
			local v241 = p234.partyOf[p236]
			local v242
			if v241 then
				v242 = p234.parties[v241]
			else
				v242 = nil
			end
			local v243
			if v242 == nil then
				v243 = false
			else
				v243 = #v242.members >= p234.cfg.maxSize
			end
			if v243 then
				return false, "PartyFull"
			else
				local v244 = p234.partyOf[p235]
				local v245
				if v244 then
					v245 = p234.parties[v244]
				else
					v245 = nil
				end
				for _, v246 in not v245 and { p235 } or v245.members do
					if not p240(v246) then
						continue
					end
					v247 = true
				end
				local v247 = false
				if v247 then
					return false, "Queued"
				else
					local v248 = p234.partyOf[p236]
					local v249
					if v248 then
						v249 = p234.parties[v248]
					else
						v249 = nil
					end
					for _, v250 in not v249 and { p236 } or v249.members do
						if not p240(v250) then
							continue
						end
						v251 = true
					end
					local v251 = false
					if v251 then
						return false, "Busy"
					else
						local v252 = p234.pressed[p236]
						if v252 == nil or (p237 < v252 or p238 < p237 - v252) then
							return false, "Stale"
						else
							return true, nil
						end
					end
				end
			end
		end
	else
		return false, "NotFound"
	end
end
function v_u_1.link(p253, p254, p255, p256, p257, p258, p259, p260) -- name: link
	-- upvalues: (copy) v_u_1, (copy) v_u_148
	local v261, v262 = v_u_1.canLink(p253, p254, p255, p256, p257, p258, p259)
	if v261 then
		if p260 == true then
			return v_u_148(p253, p254, p255, p256, p259, true)
		else
			return false, "NotFriends", {}
		end
	else
		return false, v262, {}
	end
end
function v_u_1.partyId(p263, p264) -- name: partyId
	return p263.partyOf[p264]
end
function v_u_1.mates(p265, p266) -- name: mates
	local v267 = p265.partyOf[p266]
	local v268
	if v267 then
		v268 = p265.parties[v267]
	else
		v268 = nil
	end
	local v269 = {}
	if v268 then
		for _, v270 in v268.members do
			if v270 == p266 then
				continue
			end
			table.insert(v269, v270)
		end
	end
	return v269
end
function v_u_1.partner(p271, p272) -- name: partner
	-- upvalues: (copy) v_u_1
	return v_u_1.mates(p271, p272)[1]
end
function v_u_1.size(p273, p274) -- name: size
	local v275 = p273.partyOf[p274]
	local v276
	if v275 then
		v276 = p273.parties[v275]
	else
		v276 = nil
	end
	return #(not v276 and { p274 } or v276.members)
end
function v_u_1.view(p277, p278, p279) -- name: view
	-- upvalues: (copy) v_u_1, (copy) v_u_20
	local v280 = {}
	local v281 = p277.partyOf[p278]
	if v281 then
		local v282 = {
			["userId"] = p278,
			["name"] = p279(p278)
		}
		table.insert(v280, v282)
		for _, v283 in v_u_1.mates(p277, p278) do
			local v284 = {
				["userId"] = v283,
				["name"] = p279(v283)
			}
			table.insert(v280, v284)
		end
	end
	local v285 = (p277.outgoing[p278] or v_u_20)[1]
	local v286 = {}
	local v287 = {}
	local v288 = p277.partyOf[p278]
	local v289
	if v288 then
		v289 = p277.parties[v288]
	else
		v289 = nil
	end
	for _, v290 in not v289 and { p278 } or v289.members do
		for _, v291 in p277.outgoing[v290] or v_u_20 do
			table.insert(v287, v291)
		end
	end
	table.sort(v287, function(p292, p293)
		if p292.at == p293.at then
			if p292.from == p293.from then
				return p292.to < p293.to
			else
				return p292.from < p293.from
			end
		else
			return p292.at < p293.at
		end
	end)
	for _, v294 in v287 do
		local v295 = v294.to
		local v296 = {
			["userId"] = v295,
			["name"] = p279(v295),
			["expiresAt"] = v294.expiresAt,
			["by"] = v294.from
		}
		table.insert(v286, v296)
	end
	local v297 = {}
	for _, v298 in p277.incoming[p278] or v_u_20 do
		local v299 = v298.from
		local v300 = {
			["userId"] = v299,
			["name"] = p279(v299),
			["expiresAt"] = v298.expiresAt
		}
		table.insert(v297, v300)
	end
	local v301 = {
		["id"] = v281,
		["members"] = v280
	}
	local v302
	if v285 then
		local v303 = v285.to
		v302 = {
			["userId"] = v303,
			["name"] = p279(v303),
			["expiresAt"] = v285.expiresAt
		}
	else
		v302 = nil
	end
	v301.outgoing = v302
	v301.sent = v286
	v301.incoming = v297
	return v301
end
function v_u_1.notice(p304, p305) -- name: notice
	local v306 = p304.notice
	return v306 ~= nil and {
		["kind"] = v306.kind,
		["name"] = p305(v306.other)
	} or nil
end
return v_u_1