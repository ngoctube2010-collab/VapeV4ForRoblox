local v_u_1 = require("../Config/ClanRules")
require("../Types/Clan")
local v_u_2 = {}
local v_u_3 = {
	["owner"] = 1,
	["admin"] = 2,
	["member"] = 3
}
function v_u_2.cleanName(p4) -- name: cleanName
	-- upvalues: (copy) v_u_1
	if type(p4) == "string" and #p4 <= 64 then
		local v5 = string.gsub(p4, "%s+", " ")
		local v6 = string.gsub(v5, "^ ", "")
		local v7 = string.gsub(v6, " $", "")
		if #v7 < v_u_1.name.min or #v7 > v_u_1.name.max then
			return nil, "BadName"
		elseif string.find(v7, "[^%w %-_\'%.]") then
			return nil, "BadName"
		elseif string.find(v7, "%w") then
			return v7, nil
		else
			return nil, "BadName"
		end
	else
		return nil, "BadName"
	end
end
function v_u_2.cleanTag(p8) -- name: cleanTag
	-- upvalues: (copy) v_u_1
	if type(p8) == "string" then
		local v9 = string.upper(p8)
		if #v9 == v_u_1.tagLength and not string.find(v9, "[^A-Z0-9]") then
			return v9, nil
		else
			return nil, "BadTag"
		end
	else
		return nil, "BadTag"
	end
end
function v_u_2.language(p10) -- name: language
	return type(p10) == "string" and (string.match(string.lower(p10), "^(%a%a%a?)") or "en") or "en"
end
function v_u_2.new(p11, p12, p13, p14, p15, p16) -- name: new
	local v17 = {
		["v"] = 1,
		["id"] = nil,
		["name"] = nil,
		["owner"] = nil,
		["members"] = nil,
		["invites"] = nil,
		["lang"] = nil,
		["created"] = nil,
		["find"] = false,
		["level"] = 1,
		["points"] = 0,
		["id"] = p11,
		["name"] = p12,
		["owner"] = p13
	}
	local v18 = {
		[tostring(p13)] = {
			["role"] = "owner",
			["at"] = nil,
			["name"] = nil,
			["at"] = p16,
			["name"] = p14
		}
	}
	v17.members = v18
	v17.invites = {}
	v17.lang = p15
	v17.created = p16
	return v17
end
function v_u_2.count(p19) -- name: count
	local v20 = 0
	for _ in p19.members do
		v20 = v20 + 1
	end
	return v20
end
function v_u_2.roleOf(p21, p22) -- name: roleOf
	local v23 = p21.members[tostring(p22)]
	if v23 then
		return v23.role
	else
		return nil
	end
end
function v_u_2.can(p24, p25, p26, p27) -- name: can
	-- upvalues: (copy) v_u_2
	local v28 = v_u_2.roleOf(p24, p25)
	if v28 == nil then
		return false, "NotInClan"
	elseif p26 == "invite" or (p26 == "open" or p26 == "spend") then
		local v29 = v28 == "owner" and true or v28 == "admin"
		if v28 == "member" then
			return v29, "NotAllowed"
		else
			return v29, nil
		end
	elseif p26 == "tag" or p26 == "role" then
		if v28 ~= "owner" then
			return false, "NotAllowed"
		end
		if p26 == "role" then
			if p27 == nil or p27 == p25 then
				return false, "NotAllowed"
			end
			if v_u_2.roleOf(p24, p27) == nil then
				return false, "NotFound"
			end
		end
		return true, nil
	elseif p26 == "kick" then
		if p27 == nil or p27 == p25 then
			return false, "NotAllowed"
		else
			local v30 = v_u_2.roleOf(p24, p27)
			if v30 == nil then
				return false, "NotFound"
			elseif v28 == "owner" then
				return true, nil
			elseif v28 == "admin" and v30 == "member" then
				return true, nil
			else
				return false, "NotAllowed"
			end
		end
	else
		return false, "NotAllowed"
	end
end
function v_u_2.shownTag(p31) -- name: shownTag
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if p31 == nil or p31.tag == nil then
		return nil
	elseif v_u_2.count(p31) >= v_u_1.tagMembers then
		return p31.tag
	else
		return nil
	end
end
function v_u_2.tagNext(p32) -- name: tagNext
	-- upvalues: (copy) v_u_1
	local v33 = p32.tagAt
	if p32.tag == nil or v33 == nil then
		return nil
	else
		return v33 + v_u_1.tagEveryS
	end
end
function v_u_2.tagReady(p34, p35, p36) -- name: tagReady
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v37, v38 = v_u_2.can(p34, p35, "tag")
	if v37 then
		if v_u_2.count(p34) < v_u_1.tagMembers then
			return false, "TooFew"
		else
			local v39 = v_u_2.tagNext(p34)
			if v39 and p36 < v39 then
				return false, "TooSoon"
			else
				return true, nil
			end
		end
	else
		return false, v38
	end
end
function v_u_2.setTag(p40, p41, p42, p43) -- name: setTag
	-- upvalues: (copy) v_u_2
	if p40.tag == p42 then
		return true, nil, nil
	end
	local v44, v45 = v_u_2.tagReady(p40, p41, p43)
	if not v44 then
		return false, v45, nil
	end
	local v46 = p40.tag
	p40.tag = p42
	p40.tagAt = p43
	return true, nil, v46
end
function v_u_2.addMember(p47, p48, p49, p50) -- name: addMember
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v51 = tostring(p48)
	if p47.members[v51] then
		p47.invites[v51] = nil
		return true, nil
	else
		if v_u_2.count(p47) ~= 0 then
			local v52 = p47.members
			local v53 = p47.owner
			if v52[tostring(v53)] ~= nil then
				p47.invites[v51] = nil
				if v_u_2.count(p47) >= v_u_1.seats then
					return false, "Full"
				end
				p47.members[v51] = {
					["role"] = "member",
					["at"] = nil,
					["name"] = nil,
					["at"] = p50,
					["name"] = p49
				}
				local v54 = p47.kicked
				if v54 then
					v54[v51] = nil
				end
				if v_u_2.count(p47) >= v_u_1.seats then
					p47.find = false
				end
				return true, nil
			end
		end
		return false, "Gone"
	end
end
function v_u_2.isOpen(p55) -- name: isOpen
	local v56
	if p55.find == true then
		v56 = p55.findAt == nil
	else
		v56 = false
	end
	return v56
end
function v_u_2.barred(p57, p58, p59) -- name: barred
	local v60 = p57.kicked
	local v61
	if type(v60) == "table" then
		v61 = v60[tostring(p58)]
	else
		v61 = nil
	end
	local v62
	if type(v61) == "number" then
		v62 = p59 < v61
	else
		v62 = false
	end
	return v62
end
function v_u_2.join(p63, p64, p65, p66) -- name: join
	-- upvalues: (copy) v_u_2
	if p63.members[tostring(p64)] then
		return true, nil
	elseif v_u_2.isOpen(p63) then
		if v_u_2.barred(p63, p64, p66) then
			return false, "Kicked"
		else
			return v_u_2.addMember(p63, p64, p65, p66)
		end
	else
		return false, "Closed"
	end
end
local function v_u_76(p67, p68) -- name: heir
	local v69 = (1 / 0)
	local v70 = (1 / 0)
	local v71 = nil
	for v72, v73 in p67.members do
		local v74 = tonumber(v72)
		if not v74 or v74 == p68 then
			continue
		end
		local v75 = v73.role == "admin" and 1 or 2
		if v75 >= v69 and (v75 ~= v69 or v73.at >= v70) and (v75 ~= v69 or (v73.at ~= v70 or (v71 == nil or v74 >= v71))) then
			continue
		end
		v70 = v73.at
		v71 = v74
		v69 = v75
	end
	return v71
end
function v_u_2.removeMember(p77, p78) -- name: removeMember
	-- upvalues: (copy) v_u_2, (copy) v_u_76
	local v79 = tostring(p78)
	local v80 = p77.members[v79]
	if v80 == nil then
		return false, nil, v_u_2.count(p77) == 0
	end
	local v81 = (v80.role == "owner" or p77.owner == p78) and v_u_76(p77, p78)
	if v81 then
		p77.members[tostring(v81)].role = "owner"
		p77.owner = v81
	end
	p77.members[v79] = nil
	return true, v81, v_u_2.count(p77) == 0
end
function v_u_2.kick(p82, p83, p84, p85) -- name: kick
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v86, v87 = v_u_2.can(p82, p83, "kick", p84)
	if not v86 then
		return false, v87
	end
	p82.members[tostring(p84)] = nil
	local v88 = p82.kicked
	local v_u_89 = type(v88) ~= "table" and {} or p82.kicked
	local v90 = {}
	for v91, v92 in v_u_89 do
		if type(v92) == "number" and v92 > p85 then
			if v91 == tostring(p84) then
				continue
			end
			table.insert(v90, v91)
		else
			v_u_89[v91] = nil
		end
	end
	table.sort(v90, function(p93, p94)
		-- upvalues: (copy) v_u_89
		return v_u_89[p93] > v_u_89[p94]
	end)
	for v95 = v_u_1.kickedMost, #v90 do
		v_u_89[v90[v95]] = nil
	end
	v_u_89[tostring(p84)] = p85 + v_u_1.kickedS
	p82.kicked = v_u_89
	return true, nil
end
function v_u_2.setRole(p96, p97, p98, p99) -- name: setRole
	-- upvalues: (copy) v_u_2
	if p99 ~= "admin" and (p99 ~= "member" and p99 ~= "owner") then
		return false, "BadRequest"
	end
	local v100, v101 = v_u_2.can(p96, p97, "role", p98)
	if not v100 then
		return false, v101
	end
	local v102 = p96.members[tostring(p98)]
	if p99 == "owner" then
		p96.members[tostring(p97)].role = "admin"
		v102.role = "owner"
		p96.owner = p98
	else
		v102.role = p99
	end
	return true, nil
end
function v_u_2.prune(p103, p104) -- name: prune
	for v105, v106 in p103.invites do
		if type(v106) == "table" then
			local v107 = v106.exp
			if type(v107) == "number" and v106.exp > p104 then
				continue
			end
		end
		p103.invites[v105] = nil
	end
end
function v_u_2.open(p108, p109) -- name: open
	local v110 = 0
	local v111 = 0
	for _, v112 in p108.invites do
		if p109 >= v112.exp then
			continue
		end
		v110 = v110 + 1
		if not v112.find then
			continue
		end
		v111 = v111 + 1
	end
	return v110, v111
end
function v_u_2.friendRoom(p113, p114) -- name: friendRoom
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v115, v116 = v_u_2.open(p113, p114)
	local v117 = v_u_1.invites.maxOpen - (v115 - v116)
	return math.max(0, v117)
end
function v_u_2.findRoom(p118, p119) -- name: findRoom
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local _, v120 = v_u_2.open(p118, p119)
	local v121 = v_u_1.seats - v_u_2.count(p118) - v120
	return math.max(0, v121)
end
function v_u_2.invite(p122, p123, p124, p125, p126) -- name: invite
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	v_u_2.prune(p122, p126)
	local v127 = p125 == "find"
	local v128 = {}
	local v129
	if v127 then
		v129 = v_u_1.invites.findS
	else
		v129 = v_u_1.invites.friendS
	end
	local v130 = p126 + v129
	for _, v131 in p123 do
		local v132 = tostring(v131)
		local v133
		if v127 then
			v133 = v_u_2.findRoom(p122, p126)
		else
			v133 = v_u_2.friendRoom(p122, p126)
		end
		if v133 <= 0 then
			break
		end
		if p122.members[v132] ~= nil or p122.invites[v132] ~= nil then
			continue
		end
		p122.invites[v132] = {
			["at"] = p126,
			["exp"] = v130,
			["by"] = p124,
			["find"] = v127,
			["how"] = p125
		}
		table.insert(v128, v131)
	end
	return v128
end
function v_u_2.ordered(p134) -- name: ordered
	-- upvalues: (copy) v_u_3
	local v135 = {}
	for v136, v137 in p134.members do
		local v138 = tonumber(v136)
		if not v138 then
			continue
		end
		table.insert(v135, {
			["userId"] = v138,
			["member"] = v137
		})
	end
	table.sort(v135, function(p139, p140)
		-- upvalues: (ref) v_u_3
		local v141 = v_u_3[p139.member.role] or 3
		local v142 = v_u_3[p140.member.role] or 3
		if v141 == v142 then
			if p139.member.at == p140.member.at then
				return p139.userId < p140.userId
			else
				return p139.member.at < p140.member.at
			end
		else
			return v141 < v142
		end
	end)
	return v135
end
function v_u_2.newUser() -- name: newUser
	return {
		["v"] = 1,
		["invites"] = nil,
		["invites"] = {}
	}
end
function v_u_2.asUser(p143) -- name: asUser
	-- upvalues: (copy) v_u_2
	if type(p143) ~= "table" then
		return v_u_2.newUser()
	end
	local v144 = p143.invites
	if type(v144) ~= "table" then
		p143.invites = {}
	end
	if p143.clan ~= nil then
		local v145 = p143.clan
		if type(v145) ~= "string" then
			p143.clan = nil
		end
	end
	p143.v = 1
	return p143
end
function v_u_2.asClan(p146) -- name: asClan
	if type(p146) ~= "table" then
		return nil
	end
	if p146.gone ~= true then
		local v147 = p146.id
		if type(v147) == "string" then
			local v148 = p146.members
			if type(v148) == "table" then
				local v149 = p146.invites
				if type(v149) ~= "table" then
					p146.invites = {}
				end
				if p146.kicked ~= nil then
					local v150 = p146.kicked
					if type(v150) ~= "table" then
						p146.kicked = nil
					end
				end
				p146.groups = nil
				return p146
			end
		end
	end
	return nil
end
function v_u_2.pruneUser(p151, p152) -- name: pruneUser
	for v153, v154 in p151.invites do
		if type(v154) == "table" then
			local v155 = v154.exp
			if type(v155) == "number" and v154.exp > p152 then
				continue
			end
		end
		p151.invites[v153] = nil
	end
end
function v_u_2.offer(p_u_156, p157, p158, p159) -- name: offer
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if p_u_156.clan ~= nil then
		return false
	end
	v_u_2.pruneUser(p_u_156, p159)
	p_u_156.invites[p157] = p158
	local v160 = {}
	for v161 in p_u_156.invites do
		table.insert(v160, v161)
	end
	if #v160 > v_u_1.invites.perPlayer then
		table.sort(v160, function(p162, p163)
			-- upvalues: (copy) p_u_156
			return p_u_156.invites[p162].at > p_u_156.invites[p163].at
		end)
		for v164 = v_u_1.invites.perPlayer + 1, #v160 do
			p_u_156.invites[v160[v164]] = nil
		end
	end
	return p_u_156.invites[p157] ~= nil
end
function v_u_2.invitesOf(p165, p166) -- name: invitesOf
	-- upvalues: (copy) v_u_1
	local v167 = {}
	if p165 == nil then
		return v167
	end
	for v168, v169 in p165.invites do
		if type(v169) ~= "table" then
			continue
		end
		local v170 = v169.exp
		if type(v170) ~= "number" or p166 >= v169.exp then
			continue
		end
		local v171 = {
			["clanId"] = v168,
			["name"] = v169.name
		}
		local v172
		if v169.members >= v_u_1.tagMembers then
			v172 = v169.tag
		else
			v172 = nil
		end
		v171.tag = v172
		v171.colour = v169.colour
		v171.members = v169.members
		v171.from = v169.from
		v171.find = v169.find == true
		v171.expiresAt = v169.exp
		table.insert(v167, v171)
	end
	table.sort(v167, function(p173, p174)
		if p173.expiresAt == p174.expiresAt then
			return p173.clanId < p174.clanId
		else
			return p173.expiresAt > p174.expiresAt
		end
	end)
	return v167
end
function v_u_2.view(p175) -- name: view
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v176 = p175.record
	local v177 = p175.now
	local v178 = p175.chat
	local v179 = {
		["id"] = nil,
		["colour"] = nil,
		["level"] = 1,
		["points"] = 0,
		["members"] = nil,
		["seats"] = nil,
		["sent"] = 0,
		["invites"] = nil,
		["find"] = false,
		["chat"] = nil,
		["chatOk"] = nil,
		["chatSeenAt"] = nil,
		["chatRev"] = nil,
		["battle"] = nil,
		["colour"] = p175.colour or "GRAY",
		["members"] = {},
		["seats"] = v_u_1.seats,
		["invites"] = v_u_2.invitesOf(p175.user, v177),
		["chat"] = v178,
		["chatOk"] = v178 == "ok"
	}
	local v180
	if p175.user then
		local v181 = p175.user.seen
		v180 = type(v181) ~= "number" and 0 or p175.user.seen
	else
		v180 = 0
	end
	v179.chatSeenAt = v180
	v179.chatRev = p175.chatRev or 0
	v179.battle = p175.battle
	if v176 ~= nil then
		local v182 = v176.members
		local v183 = p175.userId
		if v182[tostring(v183)] ~= nil then
			v179.id = v176.id
			v179.name = v176.name
			v179.tag = v_u_2.shownTag(v176)
			v179.claimed = v176.tag
			v179.tagAt = v_u_2.tagNext(v176)
			local v184 = v176.level
			v179.level = type(v184) ~= "number" and 1 or v176.level
			local v185 = v176.points
			v179.points = type(v185) ~= "number" and 0 or v176.points
			v179.role = v_u_2.roleOf(v176, p175.userId)
			local v186, v187 = v_u_2.open(v176, v177)
			v179.sent = v186 - v187
			v179.find = v_u_2.isOpen(v176)
			v179.language = v176.lang
			local v188 = p175.online or {}
			local v189 = p175.weekPoints or {}
			local v190 = {}
			for _, v191 in v_u_2.ordered(v176) do
				local v192 = {
					["userId"] = v191.userId,
					["name"] = v191.member.name,
					["role"] = v191.member.role,
					["since"] = v191.member.at,
					["weekPoints"] = v189[v191.userId] or 0,
					["online"] = v188[v191.userId] == true
				}
				table.insert(v190, v192)
			end
			v179.members = v190
			return v179
		end
	end
	return v179
end
return table.freeze(v_u_2)