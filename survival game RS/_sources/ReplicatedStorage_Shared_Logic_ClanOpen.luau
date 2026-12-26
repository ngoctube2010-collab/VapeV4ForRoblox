local v_u_1 = require("./Clan")
local v_u_2 = require("../Config/ClanRules")
require("../Types/Clan")
local v_u_3 = v_u_2.open
local v_u_4 = {
	["owner"] = 1,
	["admin"] = 2,
	["member"] = 3
}
local v_u_5 = {
	["GRAY"] = true,
	["WHITE"] = true,
	["BLUE"] = true,
	["GOLD"] = true,
	["SILVER"] = true,
	["BRONZE"] = true
}
local v_u_41 = {
	["listed"] = function(p6) -- name: listed
		-- upvalues: (copy) v_u_1, (copy) v_u_2
		if p6 ~= nil and v_u_1.isOpen(p6) then
			local v7 = p6.members
			local v8 = p6.owner
			if v7[tostring(v8)] ~= nil then
				local v9 = 0
				for _ in p6.members do
					v9 = v9 + 1
				end
				local v10
				if v9 > 0 then
					v10 = v9 < v_u_2.seats
				else
					v10 = false
				end
				return v10
			end
		end
		return false
	end,
	["key"] = function(p11, p12) -- name: key
		return ("%*:%*"):format(p11, p12)
	end,
	["bounds"] = function(p13) -- name: bounds
		return ("%*:"):format(p13), ("%*;"):format(p13)
	end,
	["entry"] = function(p14, p15, p16) -- name: entry
		-- upvalues: (copy) v_u_2
		local v17 = 0
		for _ in p14.members do
			v17 = v17 + 1
		end
		local v18 = {
			["n"] = p14.name
		}
		local v19
		if p14.tag == nil or v_u_2.tagMembers > v17 then
			v19 = nil
		else
			v19 = p14.tag
		end
		v18.t = v19
		v18.c = p15
		v18.m = v17
		local v20 = p14.level
		v18.l = type(v20) ~= "number" and 1 or p14.level
		v18.at = p16
		return v18
	end,
	["same"] = function(p21, p22) -- name: same
		if p21 == nil or p22 == nil then
			return p21 == p22
		end
		local v23
		if p21.n == p22.n and (p21.t == p22.t and (p21.c == p22.c and p21.m == p22.m)) then
			v23 = p21.l == p22.l
		else
			v23 = false
		end
		return v23
	end,
	["due"] = function(p24, p25) -- name: due
		-- upvalues: (copy) v_u_3
		return p24 == nil and true or p25 - p24 >= v_u_3.refreshS
	end,
	["row"] = function(p26) -- name: row
		-- upvalues: (copy) v_u_2, (copy) v_u_5
		local v27 = p26.key
		local v28 = p26.value
		if type(v27) ~= "string" or type(v28) ~= "table" then
			return nil
		end
		local v29, v30 = string.match(v27, "^(%a%a%a?):(%w+)$")
		if v29 == nil or v30 == nil then
			return nil
		end
		local v31 = v28.m
		local v32 = (type(v31) ~= "number" or (v31 ~= v31 or (v31 <= 0 or v31 >= 9007199254740992))) and 0 or math.floor(v31)
		local v33 = v28.n
		if type(v33) ~= "string" or (v28.n == "" or (v32 <= 0 or v_u_2.seats <= v32)) then
			return nil
		end
		local v34 = v28.c
		local v35 = (type(v34) ~= "string" or not v_u_5[v28.c]) and "GRAY" or v28.c
		local v36 = {
			["clanId"] = v30,
			["name"] = v28.n
		}
		local v37 = v28.t
		local v38
		if type(v37) == "string" and v_u_2.tagMembers <= v32 then
			v38 = v28.t
		else
			v38 = nil
		end
		v36.tag = v38
		v36.colour = v35
		v36.members = v32
		local v39 = v28.l
		local v40 = (type(v39) ~= "number" or (v39 ~= v39 or (v39 <= 0 or v39 >= 9007199254740992))) and 0 or math.floor(v39)
		v36.level = math.max(1, v40)
		v36.lang = v29
		return v36
	end
}
local function v_u_44(p42, p43) -- name: byMembers
	if p42.members == p43.members then
		if p42.name == p43.name then
			return p42.clanId < p43.clanId
		else
			return p42.name < p43.name
		end
	else
		return p42.members > p43.members
	end
end
function v_u_41.start(p45, p46) -- name: start
	local v47 = p46 ~= p46 and 0 or p46
	local v48 = math.clamp(v47, 0, 0.999999)
	if p45 then
		local v49 = string.format
		local v50 = v48 * 4294967296
		return ("%*:%*"):format(p45, (v49("%08x", (math.floor(v50)))))
	end
	local v51 = v48 * 26
	local v52 = math.floor(v51)
	local v53 = (v48 * 26 - v52) * 26
	local v54 = math.floor(v53)
	local v55 = v52 + 97
	local v56 = math.clamp(v54, 0, 25) + 97
	return string.char(v55, v56) .. ":"
end
function v_u_41.absorb(p57, p58, p59, p60, p61) -- name: absorb
	local v62
	if p59 <= #p58 and #p58 > 0 then
		v62 = p58[#p58].key
		if type(v62) ~= "string" then
			v62 = nil
		end
	else
		v62 = nil
	end
	for v63 in p57 do
		local v64
		if v62 then
			v64 = v63 <= v62
		else
			v64 = p61 == nil and true or v63 < p61
		end
		if p60 ~= nil and p60 >= v63 or not v64 then
			continue
		end
		p57[v63] = nil
	end
	for _, v65 in p58 do
		if type(v65) ~= "table" then
			continue
		end
		local v66 = v65.key
		if type(v66) ~= "string" then
			continue
		end
		p57[v65.key] = v65
	end
	return v62
end
function v_u_41.trim(p67, p68) -- name: trim
	-- upvalues: (copy) v_u_41, (copy) v_u_44
	local v69 = {}
	local v70 = {}
	for v71, v72 in p67 do
		local v73 = v_u_41.row(v72)
		if v73 == nil then
			p67[v71] = nil
		else
			table.insert(v69, v73)
			v70[v73] = v71
		end
	end
	if #v69 > p68 then
		table.sort(v69, v_u_44)
		for v74 = p68 + 1, #v69 do
			p67[v70[v69[v74]]] = nil
		end
	end
end
function v_u_41.list(p75, p76, p_u_77) -- name: list
	-- upvalues: (copy) v_u_41, (copy) v_u_44, (copy) v_u_3
	local v_u_78 = {}
	local function v84(p79, p80) -- name: rows
		-- upvalues: (ref) v_u_41, (copy) v_u_78, (copy) p_u_77, (ref) v_u_44
		local v81 = {}
		for _, v82 in p79 do
			local v83 = v_u_41.row(v82)
			if not v83 or v_u_78[v83.clanId] or v83.lang == p_u_77 ~= p80 then
				continue
			end
			v_u_78[v83.clanId] = true
			table.insert(v81, v83)
		end
		table.sort(v81, v_u_44)
		return v81
	end
	local v85 = v84(p75, true)
	for _, v86 in v84(p76, false) do
		table.insert(v85, v86)
	end
	while #v85 > v_u_3.rows do
		table.remove(v85)
	end
	return v85
end
function v_u_41.statsDue(p87, p88, p89) -- name: statsDue
	-- upvalues: (copy) v_u_3
	if p87.c ~= p88.c then
		return true
	end
	if p87.w == p88.w and p87.k == p88.k then
		return false
	end
	local v90 = p87.s
	return v90 == nil and true or p89 - v90 >= v_u_3.statsEveryS
end
function v_u_41.info(p91, p92) -- name: info
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_41
	local v93 = 0
	local v94 = 0
	local v95 = {}
	for v96, v97 in p91.members do
		local v98 = tonumber(v96)
		if not v98 or type(v97) ~= "table" then
			continue
		end
		local v99 = v97.w
		local v100 = (type(v99) ~= "number" or (v99 ~= v99 or (v99 <= 0 or v99 >= 9007199254740992))) and 0 or math.floor(v99)
		local v101 = v97.k
		local v102 = (type(v101) ~= "number" or (v101 ~= v101 or (v101 <= 0 or v101 >= 9007199254740992))) and 0 or math.floor(v101)
		v93 = v93 + v100
		v94 = v94 + v102
		local v103 = v97.role ~= "owner" and v97.role ~= "admin" and "member" or v97.role
		local v104 = {
			["userId"] = v98
		}
		local v105 = v97.name
		v104.name = type(v105) ~= "string" and "" or v97.name
		v104.role = v103
		v104.wins = v100
		v104.kills = v102
		local v106 = v97.c
		local v107
		if type(v106) == "string" and v97.c ~= "" then
			v107 = v97.c
		else
			v107 = nil
		end
		v104.class = v107
		table.insert(v95, v104)
	end
	table.sort(v95, function(p108, p109)
		-- upvalues: (ref) v_u_4
		local v110 = v_u_4[p108.role] or 3
		local v111 = v_u_4[p109.role] or 3
		if v110 == v111 then
			if p108.wins == p109.wins then
				if p108.kills == p109.kills then
					return p108.userId < p109.userId
				else
					return p108.kills > p109.kills
				end
			else
				return p108.wins > p109.wins
			end
		else
			return v110 < v111
		end
	end)
	local v112 = #v95
	local v113 = {
		["clanId"] = p91.id,
		["name"] = p91.name
	}
	local v114
	if p91.tag == nil or v_u_2.tagMembers > v112 then
		v114 = nil
	else
		v114 = p91.tag
	end
	v113.tag = v114
	v113.colour = p92
	local v115 = p91.level
	local v116 = (type(v115) ~= "number" or (v115 ~= v115 or (v115 <= 0 or v115 >= 9007199254740992))) and 0 or math.floor(v115)
	v113.level = math.max(1, v116)
	v113.open = v_u_41.listed(p91)
	v113.count = v112
	v113.seats = v_u_2.seats
	v113.wins = v93
	v113.kills = v94
	v113.members = v95
	return v113
end
return table.freeze(v_u_41)