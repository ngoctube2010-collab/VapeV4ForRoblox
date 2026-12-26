local v_u_1 = require("./Cards")
require("../Types/Cards")
local v_u_2 = require("../Config/Cards")
local v_u_3 = require("./Grants")
local v_u_4 = require("./Hash")
local v_u_5 = require("./Relevel")
local v_u_6 = require("../Config/Roles")
local v_u_7 = require("./Rng")
local v_u_8 = {
	["VERSION"] = 2,
	["MAX_RECEIPTS"] = 100,
	["MAX_SEEN"] = 100,
	["MAX_PENDING"] = 200,
	["MAX_ID"] = 100,
	["MAX_COUNT"] = 1000000000,
	["MAX_FUTURE"] = 16
}
local v_u_9 = nil
local v_u_10 = {
	["worn"] = true,
	["iron"] = true,
	["gilded"] = true,
	["construct"] = true
}
local v_u_11 = {
	["match"] = true,
	["crate"] = true
}
function v_u_8.key(p12) -- name: key
	-- upvalues: (copy) v_u_2
	return ("%*%*"):format(v_u_2.store.prefix, p12)
end
function v_u_8.new() -- name: new
	-- upvalues: (copy) v_u_8
	return {
		["v"] = nil,
		["variant"] = nil,
		["since"] = 0,
		["test"] = false,
		["have"] = nil,
		["levels"] = nil,
		["pending"] = nil,
		["seen"] = nil,
		["crates"] = 0,
		["legendary"] = 0,
		["receipts"] = nil,
		["opened"] = 0,
		["first"] = false,
		["marks"] = nil,
		["v"] = v_u_8.VERSION,
		["have"] = {},
		["levels"] = {},
		["pending"] = {},
		["seen"] = {},
		["receipts"] = {},
		["marks"] = {}
	}
end
local function v_u_17(p13) -- name: copyCards
	local v14 = {}
	for _, v15 in p13 do
		local v16 = {
			["role"] = v15.role,
			["count"] = v15.count
		}
		table.insert(v14, v16)
	end
	return v14
end
local function v_u_25(p18) -- name: copyChest
	-- upvalues: (copy) v_u_17, (copy) v_u_1
	local v19 = p18.future
	local v20
	if v19 then
		v20 = v19.cards
	else
		v20 = nil
	end
	local v21 = {
		["id"] = p18.id,
		["tier"] = p18.tier,
		["source"] = p18.source,
		["at"] = p18.at,
		["cards"] = v_u_17(p18.cards),
		["first"] = p18.first == true and true or nil
	}
	local v22
	if v_u_1.rarity(p18.played) == nil then
		v22 = nil
	else
		v22 = p18.played
	end
	v21.played = v22
	local v23
	if v19 then
		v23 = {}
		local v24
		if v20 then
			v24 = v_u_17(v20)
		else
			v24 = nil
		end
		v23.cards = v24
		v23.played = v19.played
	else
		v23 = nil
	end
	v21.future = v23
	return v21
end
function v_u_8.copy(p26) -- name: copy
	-- upvalues: (copy) v_u_25
	local v27 = {}
	for _, v28 in p26.pending do
		local v29 = v_u_25(v28)
		table.insert(v27, v29)
	end
	local v30 = p26.future
	return {
		["v"] = p26.v,
		["variant"] = p26.variant,
		["since"] = p26.since,
		["test"] = p26.test,
		["have"] = table.clone(p26.have),
		["levels"] = table.clone(p26.levels),
		["pending"] = v27,
		["seen"] = table.clone(p26.seen),
		["crates"] = p26.crates,
		["legendary"] = p26.legendary,
		["receipts"] = table.clone(p26.receipts),
		["opened"] = p26.opened,
		["first"] = p26.first,
		["marks"] = table.clone(p26.marks),
		["future"] = v30 and {
			["have"] = table.clone(v30.have),
			["levels"] = table.clone(v30.levels)
		} or nil
	}
end
local function v_u_37(p31, p32) -- name: idList
	-- upvalues: (copy) v_u_8
	local v33 = {}
	if type(p31) ~= "table" then
		return v33
	end
	local v34 = {}
	for _, v35 in p31 do
		local v36
		if type(v35) == "string" and #v35 > 0 then
			v36 = #v35 <= v_u_8.MAX_ID
		else
			v36 = false
		end
		if not v36 or v34[v35] then
			continue
		end
		v34[v35] = true
		table.insert(v33, v35)
	end
	while p32 < #v33 do
		table.remove(v33, 1)
	end
	return v33
end
local function v_u_50(p38, p39) -- name: readCards
	-- upvalues: (copy) v_u_8, (copy) v_u_1
	local v40 = {}
	local v41 = {}
	local v42 = 0
	if type(p38) == "table" then
		for _, v43 in p38 do
			if type(v43) ~= "table" then
				continue
			end
			local v44 = v43.role
			local v45 = v43.count
			local v46 = v_u_8.MAX_COUNT
			local v47
			if type(v45) == "number" and (v45 == v45 and (v45 >= 0 and v45 ~= (1 / 0))) then
				local v48 = math.floor(v45)
				v47 = math.min(v48, v46)
			else
				v47 = 0
			end
			if v_u_1.rarity(v44) == nil or v47 <= 0 then
				if not p39 then
					continue
				end
				local v49
				if type(v44) == "string" and (#v44 <= 24 and string.match(v44, "^%l[%l%d_]*$") ~= nil) then
					v49 = v_u_1.rarity(v44) == nil
				else
					v49 = false
				end
				if not v49 or (v47 <= 0 or (v47 ~= v45 or v42 >= v_u_8.MAX_FUTURE)) then
					continue
				end
				v42 = v42 + 1
				table.insert(v41, {
					["role"] = v44,
					["count"] = v47
				})
			else
				table.insert(v40, {
					["role"] = v44,
					["count"] = v47
				})
				table.insert(v41, {
					["role"] = v44,
					["count"] = v47
				})
			end
		end
		if v42 > 0 then
			return v40, v41
		else
			return v40, nil
		end
	else
		return v40, nil
	end
end
local function v_u_64(p51, p52, p53, p54) -- name: readCounts
	-- upvalues: (copy) v_u_1, (copy) v_u_8
	local v55 = {}
	local v56 = {}
	local v57 = {}
	if type(p51) == "table" then
		for v58, v59 in p51 do
			local v60
			if type(v59) == "number" and (v59 == v59 and (v59 >= 0 and v59 ~= (1 / 0))) then
				local v61 = math.floor(v59)
				v60 = math.min(v61, p52)
			else
				v60 = 0
			end
			if p53 > v60 or v60 <= 0 then
				continue
			end
			if v_u_1.rarity(v58) == nil then
				if not p54 then
					continue
				end
				local v62
				if type(v58) == "string" and (#v58 <= 24 and string.match(v58, "^%l[%l%d_]*$") ~= nil) then
					v62 = v_u_1.rarity(v58) == nil
				else
					v62 = false
				end
				if not v62 or v60 ~= v59 then
					continue
				end
				v56[v58] = v60
				table.insert(v57, v58)
			else
				v55[v58] = v60
			end
		end
		table.sort(v57)
		for v63 = v_u_8.MAX_FUTURE + 1, #v57 do
			v56[v57[v63]] = nil
		end
		if #v57 > 0 then
			return v55, v56
		else
			return v55, nil
		end
	else
		return v55, nil
	end
end
local function v_u_84(p65, p66) -- name: readPending
	-- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_11, (copy) v_u_50, (copy) v_u_1
	local v67 = {}
	if type(p65) ~= "table" then
		return v67
	end
	local v68 = {}
	local v69 = {
		["match"] = 0,
		["crate"] = 0
	}
	for _, v70 in p65 do
		if type(v70) ~= "table" then
			continue
		end
		local v71 = v70.id
		local v72
		if type(v71) == "string" and #v71 > 0 then
			v72 = #v71 <= v_u_8.MAX_ID
		else
			v72 = false
		end
		if not v72 or (v68[v70.id] or (v_u_10[v70.tier] ~= true or (v_u_11[v70.source] ~= true or v69[v70.source] >= v_u_8.MAX_PENDING))) then
			continue
		end
		v68[v70.id] = true
		local v73 = v70.source
		v69[v73] = v69[v73] + 1
		local v74, v75 = v_u_50(v70.cards, p66)
		local v76
		if p66 then
			local v77 = v70.played
			local v78
			if type(v77) == "string" and (#v77 <= 24 and string.match(v77, "^%l[%l%d_]*$") ~= nil) then
				v78 = v_u_1.rarity(v77) == nil
			else
				v78 = false
			end
			if v78 then
				v76 = v70.played
			else
				v76 = nil
			end
		else
			v76 = nil
		end
		local v79 = {
			["id"] = v70.id,
			["tier"] = v70.tier,
			["source"] = v70.source
		}
		local v80 = v70.at
		local v81
		if type(v80) == "number" and (v80 == v80 and (v80 >= 0 and v80 ~= (1 / 0))) then
			local v82 = math.floor(v80)
			v81 = math.min(v82, 1099511627776)
		else
			v81 = 0
		end
		v79.at = v81
		v79.cards = v74
		v79.first = v70.first == true and true or nil
		local v83
		if v_u_1.rarity(v70.played) == nil then
			v83 = nil
		else
			v83 = v70.played
		end
		v79.played = v83
		v79.future = (v75 or v76) and {
			["cards"] = v75,
			["played"] = v76
		} or nil
		table.insert(v67, v79)
	end
	return v67
end
local function v_u_104(p85) -- name: convertV4
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_2
	local v86 = {}
	for _, v87 in v_u_1.sorted(p85.have) do
		local v88 = v87.role
		local v89 = v_u_1.rarity(v88) or ""
		local v90 = p85.levels[v88] or 0
		local v91 = p85.have[v88] or 0
		if v91 <= 0 or v90 >= v_u_5.OLD_MAX then
			continue
		end
		local v92 = {
			["level"] = v90,
			["have"] = v91
		}
		while v90 < v_u_5.OLD_MAX do
			local v93 = v_u_2.v4
			local v94
			if v90 <= 0 then
				v94 = v93.unlock[v89] or 0
			elseif v_u_5.OLD_MAX <= v90 then
				v94 = 0
			else
				local v95 = v93.levels[v89]
				v94 = v95 and (v95[v90] or 0) or 0
			end
			if v94 <= 0 or v91 < v94 then
				break
			end
			v91 = v91 - v94
			v90 = v90 + 1
		end
		local v96 = v_u_2.v4
		local v97
		if v90 <= 0 then
			v97 = v96.unlock[v89] or 0
		elseif v_u_5.OLD_MAX <= v90 then
			v97 = 0
		else
			local v98 = v96.levels[v89]
			v97 = v98 and (v98[v90] or 0) or 0
		end
		local v99 = v_u_2.v5
		local v100
		if v90 <= 0 then
			v100 = v99.unlock[v89] or 0
		elseif v_u_5.OLD_MAX <= v90 then
			v100 = 0
		else
			local v101 = v99.levels[v89]
			v100 = v101 and (v101[v90] or 0) or 0
		end
		if v97 > 0 and v100 > 0 then
			v91 = (v91 * v100 + v97 - 1) // v97
		end
		if v90 >= 1 then
			p85.levels[v88] = v90
		end
		p85.have[v88] = v91
		table.insert(v86, {
			["role"] = v88,
			["from"] = v92,
			["to"] = {
				["level"] = v90,
				["have"] = v91
			}
		})
	end
	local v102 = p85.marks
	local v103 = v_u_2.v4.mark
	table.insert(v102, v103)
	return v86
end
function v_u_8.outdated(p105) -- name: outdated
	-- upvalues: (copy) v_u_8
	if type(p105) ~= "table" then
		return false
	end
	local v106 = p105.v
	local v107
	if type(v106) == "number" then
		v107 = v_u_8.VERSION <= v106
	else
		v107 = false
	end
	return not v107
end
function v_u_8.read(p108) -- name: read
	-- upvalues: (copy) v_u_8, (copy) v_u_64, (copy) v_u_5, (copy) v_u_1, (copy) v_u_84, (copy) v_u_37, (copy) v_u_2, (copy) v_u_104
	if p108 == nil then
		return v_u_8.new(), nil
	end
	if type(p108) ~= "table" then
		return v_u_8.new(), "not a table"
	end
	local v109 = p108.v
	if type(v109) == "number" and v_u_8.VERSION < v109 then
		return nil, "Newer"
	end
	local v110
	if type(v109) == "number" then
		v110 = v_u_8.VERSION <= v109
	else
		v110 = false
	end
	local v111 = not v110
	local v112 = p108.variant
	local v113 = not v111
	local v114 = v_u_64
	local v115 = p108.levels
	local v116
	if v111 then
		v116 = v_u_5.OLD_MAX
	else
		v116 = v_u_1.MAX_LEVEL
	end
	local v117, v118 = v114(v115, v116, 1, v113)
	local v119, v120 = v_u_64(p108.have, v_u_8.MAX_COUNT, 0, v113)
	local v121 = {
		["v"] = v_u_8.VERSION
	}
	if v112 ~= "cards" and v112 ~= "coins" then
		v112 = nil
	end
	v121.variant = v112
	local v122 = p108.since
	local v123
	if type(v122) == "number" and (v122 == v122 and (v122 >= 0 and v122 ~= (1 / 0))) then
		local v124 = math.floor(v122)
		v123 = math.min(v124, 1099511627776)
	else
		v123 = 0
	end
	v121.since = v123
	v121.test = p108.test == true
	v121.have = v119
	v121.levels = v117
	v121.pending = v_u_84(p108.pending, v113)
	v121.seen = v_u_37(p108.seen, v_u_8.MAX_SEEN)
	local v125 = p108.crates
	local v126 = v_u_8.MAX_COUNT
	local v127
	if type(v125) == "number" and (v125 == v125 and (v125 >= 0 and v125 ~= (1 / 0))) then
		local v128 = math.floor(v125)
		v127 = math.min(v128, v126)
	else
		v127 = 0
	end
	v121.crates = v127
	local v129 = p108.legendary
	local v130 = v_u_8.MAX_COUNT
	local v131
	if type(v129) == "number" and (v129 == v129 and (v129 >= 0 and v129 ~= (1 / 0))) then
		local v132 = math.floor(v129)
		v131 = math.min(v132, v130)
	else
		v131 = 0
	end
	v121.legendary = v131
	v121.receipts = v_u_37(p108.receipts, v_u_8.MAX_RECEIPTS)
	local v133 = p108.opened
	local v134 = v_u_8.MAX_COUNT
	local v135
	if type(v133) == "number" and (v133 == v133 and (v133 >= 0 and v133 ~= (1 / 0))) then
		local v136 = math.floor(v133)
		v135 = math.min(v136, v134)
	else
		v135 = 0
	end
	v121.opened = v135
	v121.first = p108.first == true
	v121.marks = v_u_37(p108.marks, 20)
	v121.future = (v120 or v118) and {
		["have"] = v120 or {},
		["levels"] = v118 or {}
	} or nil
	if v111 then
		if v121.variant == "cards" and table.find(v121.marks, v_u_2.v4.mark) == nil then
			v_u_104(v121)
		end
		v_u_5.cards(v121.levels, v121.have)
		v_u_8.mark(v121, v_u_5.MARK)
		for v137, v138 in v121.have do
			if v138 > 0 then
				continue
			end
			v121.have[v137] = nil
		end
	end
	return v121, nil
end
function v_u_8.encode(p139) -- name: encode
	-- upvalues: (copy) v_u_25, (copy) v_u_8
	local v140 = {}
	for _, v141 in p139.pending do
		local v142 = v_u_25(v141)
		local v143 = v142.future
		if v143 then
			v142.future = nil
			v142.cards = v143.cards or v142.cards
			v142.played = v142.played or v143.played
		end
		table.insert(v140, v142)
	end
	local v144 = table.clone(p139.have)
	local v145 = table.clone(p139.levels)
	local v146 = p139.future
	if v146 then
		for v147, v148 in v146.have do
			v144[v147] = v144[v147] or v148
		end
		for v149, v150 in v146.levels do
			v145[v149] = v145[v149] or v150
		end
	end
	return {
		["v"] = v_u_8.VERSION,
		["variant"] = p139.variant,
		["since"] = p139.since,
		["test"] = p139.test,
		["have"] = v144,
		["levels"] = v145,
		["pending"] = v140,
		["seen"] = table.clone(p139.seen),
		["crates"] = p139.crates,
		["legendary"] = p139.legendary,
		["receipts"] = table.clone(p139.receipts),
		["opened"] = p139.opened,
		["first"] = p139.first,
		["marks"] = table.clone(p139.marks)
	}
end
function v_u_8.decide(p151, p152, p153, p154) -- name: decide
	-- upvalues: (copy) v_u_2
	if p151.variant ~= nil or p152 ~= "cards" and p152 ~= "coins" then
		return false
	end
	p151.variant = p152
	local v155
	if type(p153) == "number" and (p153 == p153 and (p153 >= 0 and p153 ~= (1 / 0))) then
		local v156 = math.floor(p153)
		v155 = math.min(v156, 1099511627776)
	else
		v155 = 0
	end
	p151.since = v155
	p151.test = p154 == true
	if p152 == "cards" and table.find(p151.marks, v_u_2.v4.mark) == nil then
		local v157 = p151.marks
		local v158 = v_u_2.v4.mark
		table.insert(v157, v158)
	end
	return true
end
function v_u_8.earn(p159, p160, p161) -- name: earn
	-- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_11, (copy) v_u_25
	local v162 = p160.id
	local v163
	if type(v162) == "string" and #v162 > 0 then
		v163 = #v162 <= v_u_8.MAX_ID
	else
		v163 = false
	end
	if not v163 or (v_u_10[p160.tier] ~= true or v_u_11[p160.source] ~= true) then
		return false
	end
	local v164 = p160.id
	local v165
	if table.find(p159.seen, v164) == nil then
		for _, v166 in p159.pending do
			if v166.id ~= v164 then
				continue
			end
			v165 = true
		end
		v165 = false
	else
		v165 = true
	end
	if not v165 then
		local v167 = p159.pending
		local v168 = p160.source
		local v169 = 0
		for _, v170 in v167 do
			if v170.source ~= v168 then
				continue
			end
			v169 = v169 + 1
		end
		if v_u_8.MAX_PENDING > v169 then
			local v171 = v_u_25(p160)
			if p161 then
				p159.first = true
				v171.first = true
			end
			local v172 = p159.pending
			table.insert(v172, v171)
			local v173 = p159.seen
			local v174 = p160.id
			table.insert(v173, v174)
			while #p159.seen > v_u_8.MAX_SEEN do
				table.remove(p159.seen, 1)
			end
			return true
		end
	end
	return false
end
function v_u_8.matchId(p175) -- name: matchId
	local v176 = "m5.%*"
	local v177
	if type(p175) == "number" and (p175 == p175 and (p175 >= 0 and p175 ~= (1 / 0))) then
		local v178 = math.floor(p175)
		v177 = math.min(v178, 1099511627776)
	else
		v177 = 0
	end
	return v176:format(v177)
end
function v_u_8.earnMatch(p179, p180) -- name: earnMatch
	-- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_7, (copy) v_u_1, (copy) v_u_2
	if p179.variant == "cards" then
		local v181 = p180.id
		local v182
		if type(v181) == "string" and #v181 > 0 then
			v182 = #v181 <= v_u_8.MAX_ID
		else
			v182 = false
		end
		if v182 and v_u_10[p180.tier] == true then
			local v183 = p180.id
			local v184
			if table.find(p179.seen, v183) == nil then
				for _, v185 in p179.pending do
					if v185.id ~= v183 then
						continue
					end
					v184 = true
				end
				v184 = false
			else
				v184 = true
			end
			if not v184 then
				local v186 = v_u_7.new(p180.seed)
				local v187 = not p179.first
				local v188 = {
					["played"] = p180.played,
					["levels"] = p179.levels,
					["held"] = v_u_8.pityHave(p179)
				}
				local v189
				if v187 then
					v189 = p180.common == true
				else
					v189 = v187
				end
				local v190
				if v187 then
					v190 = v_u_1.rollFirst(v186, p179.levels, v189)
				else
					v190 = v_u_1.rollMatch(v186, p180.tier, v188)
				end
				local v191
				if v187 then
					v191 = nil
				else
					v191 = v_u_1.share(p180.tier, v188)
				end
				local v192 = v_u_8.earn(p179, {
					["id"] = nil,
					["tier"] = nil,
					["source"] = "match",
					["at"] = nil,
					["cards"] = nil,
					["played"] = nil,
					["id"] = p180.id,
					["tier"] = p180.tier,
					["at"] = p180.at,
					["cards"] = v190,
					["played"] = v191
				}, v187)
				if v192 and v189 then
					v_u_8.mark(p179, v_u_2.firstMatchTest.mark)
				end
				return v192
			end
		end
	end
	return false
end
function v_u_8.find(p193, p194) -- name: find
	-- upvalues: (copy) v_u_8
	local v195
	if type(p194) == "string" and #p194 > 0 then
		v195 = #p194 <= v_u_8.MAX_ID
	else
		v195 = false
	end
	if not v195 then
		return nil
	end
	for _, v196 in p193.pending do
		if v196.id ~= p194 then
			continue
		end
		return v196
	end
	return nil
end
function v_u_8.legacy(p197) -- name: legacy
	local v198
	if p197.source == "match" and p197.first ~= true then
		v198 = string.match(p197.id, "^m%d+$") ~= nil
	else
		v198 = false
	end
	return v198
end
function v_u_8.reroll(p199, p200, p201) -- name: reroll
	-- upvalues: (copy) v_u_8, (copy) v_u_1, (copy) v_u_7
	local v202 = v_u_8.find(p199, p200)
	if v202 == nil or not v_u_8.legacy(v202) then
		return nil
	else
		return v_u_1.rollMatch(v_u_7.new(p201), v202.tier, {
			["played"] = v202.played,
			["levels"] = p199.levels,
			["held"] = v_u_8.pityHave(p199)
		})
	end
end
function v_u_8.converted(p203) -- name: converted
	-- upvalues: (copy) v_u_2
	return (p203.v >= 2 or p203.variant ~= "cards") and true or table.find(p203.marks, v_u_2.v4.mark) ~= nil
end
function v_u_8.migrate(p204) -- name: migrate
	-- upvalues: (copy) v_u_8
	if v_u_8.converted(p204) then
		return nil, nil
	else
		return v_u_8.settle(p204)
	end
end
function v_u_8.settle(p205, p206) -- name: settle
	-- upvalues: (copy) v_u_6, (copy) v_u_1
	if p205.variant ~= "cards" then
		return nil, {}
	end
	local v207 = {}
	for _, v208 in v_u_6.ids do
		if p206 ~= nil and table.find(p206, v208) ~= nil then
			continue
		end
		table.insert(v207, v208)
	end
	return nil, v_u_1.autoLevel(p205.have, p205.levels, v207, true)
end
local function v_u_220(p209, p210) -- name: holdLater
	-- upvalues: (copy) v_u_1, (copy) v_u_8
	local v211 = p210.future
	local v212
	if v211 then
		v212 = v211.cards
	else
		v212 = nil
	end
	if v212 ~= nil then
		for _, v213 in v212 do
			if v_u_1.rarity(v213.role) ~= nil then
				continue
			end
			local v214 = p209.future or {
				["have"] = {},
				["levels"] = {}
			}
			local v215 = 0
			for _ in v214.have do
				v215 = v215 + 1
			end
			if v214.have[v213.role] == nil and v215 >= v_u_8.MAX_FUTURE then
				break
			end
			local v216 = v214.have
			local v217 = v213.role
			local v218 = (v214.have[v213.role] or 0) + v213.count
			local v219 = v_u_8.MAX_COUNT
			v216[v217] = math.min(v218, v219)
			p209.future = v214
		end
	end
end
function v_u_8.open(p221, p222, p223) -- name: open
	-- upvalues: (copy) v_u_8, (copy) v_u_50, (copy) v_u_220, (copy) v_u_1, (copy) v_u_17, (copy) v_u_3
	local v224
	if type(p222) == "string" and #p222 > 0 then
		v224 = #p222 <= v_u_8.MAX_ID
	else
		v224 = false
	end
	if not v224 then
		return nil, nil
	end
	for v225, v226 in p221.pending do
		if v226.id ~= p222 then
			continue
		end
		local v227
		if p223 == nil or not v_u_8.legacy(v226) then
			v227 = v226.cards
		else
			v227 = v_u_50(p223)
		end
		local v228 = {}
		for _, v229 in v227 do
			local v230 = v229.role
			table.insert(v228, v230)
		end
		local v231, v232 = v_u_8.settle(p221, v228)
		table.remove(p221.pending, v225)
		if v227 == v226.cards then
			v_u_220(p221, v226)
		end
		local v233 = {}
		for _, v234 in v227 do
			local v235 = p221.levels[v234.role] or 0
			v233[v234.role] = {
				["have"] = p221.have[v234.role] or 0,
				["need"] = v_u_1.need(v234.role, v235),
				["level"] = v235
			}
		end
		local v236 = v226.played
		if v227 ~= v226.cards then
			v236 = v_u_1.share(v226.tier, {
				["played"] = v226.played,
				["levels"] = p221.levels
			})
		end
		local v237, v238, v239 = v_u_1.apply(p221.have, p221.levels, v227)
		local v240 = p221.opened + 1
		local v241 = v_u_8.MAX_COUNT
		p221.opened = math.min(v240, v241)
		local v242 = {
			["id"] = v226.id,
			["tier"] = v226.tier,
			["source"] = v226.source,
			["cards"] = v_u_17(v227),
			["unlocked"] = v237,
			["after"] = v238,
			["before"] = v233,
			["gains"] = v239
		}
		local v243
		if v226.first == true then
			v243 = true
		elseif v_u_3.sourceOf(v226.id) then
			v243 = false
		else
			v243 = nil
		end
		v242.first = v243
		v242.played = v236
		return v242, (v231 ~= nil or #v232 > 0) and {
			["converted"] = v231,
			["gains"] = v232
		} or nil
	end
	return nil, nil
end
function v_u_8.levelUp(p244, p245, p246) -- name: levelUp
	-- upvalues: (copy) v_u_1
	if v_u_1.rarity(p245) == nil or type(p246) ~= "number" then
		return false, "BadRequest"
	else
		return v_u_1.levelUp(p244.have, p244.levels, p245, p246)
	end
end
function v_u_8.known(p247, p248) -- name: known
	return table.find(p247.receipts, p248) ~= nil
end
function v_u_8.grantCrate(p249, p250, p251) -- name: grantCrate
	-- upvalues: (copy) v_u_8, (copy) v_u_1, (copy) v_u_25
	local v252
	if type(p250) == "string" and #p250 > 0 then
		v252 = #p250 <= v_u_8.MAX_ID
	else
		v252 = false
	end
	if v252 then
		local v253 = p251.id
		local v254
		if type(v253) == "string" and #v253 > 0 then
			v254 = #v253 <= v_u_8.MAX_ID
		else
			v254 = false
		end
		if v254 and p251.source == "crate" then
			if v_u_8.known(p249, p250) then
				return "Known"
			end
			local v255 = p249.receipts
			table.insert(v255, p250)
			while #p249.receipts > v_u_8.MAX_RECEIPTS do
				table.remove(p249.receipts, 1)
			end
			local v256 = p249.crates + 1
			local v257 = v_u_8.MAX_COUNT
			p249.crates = math.min(v256, v257)
			local v258 = p249.legendary + v_u_1.legendaryIn(p251.cards)
			local v259 = v_u_8.MAX_COUNT
			p249.legendary = math.min(v258, v259)
			local v260 = p251.id
			local v261
			if table.find(p249.seen, v260) == nil then
				for _, v262 in p249.pending do
					if v262.id ~= v260 then
						continue
					end
					v261 = true
				end
				v261 = false
			else
				v261 = true
			end
			if not v261 then
				local v263 = p249.pending
				local v264 = v_u_25(p251)
				table.insert(v263, v264)
				local v265 = p249.seen
				local v266 = p251.id
				table.insert(v265, v266)
				while #p249.seen > v_u_8.MAX_SEEN do
					table.remove(p249.seen, 1)
				end
			end
			return "Granted"
		end
	end
	return "BadRequest"
end
function v_u_8.pityHave(p267) -- name: pityHave
	-- upvalues: (copy) v_u_2, (copy) v_u_8, (copy) v_u_1
	local v268 = {}
	for v269 in v_u_2.rarity do
		v268[v269] = p267.have[v269] or 0
	end
	for _, v270 in p267.pending do
		if v_u_8.legacy(v270) then
			continue
		end
		for _, v271 in v270.cards do
			if v_u_1.rarity(v271.role) ~= "LEGENDARY" then
				continue
			end
			v268[v271.role] = (v268[v271.role] or 0) + v271.count
		end
	end
	return v268
end
function v_u_8.grantCrateRoll(p272, p273, p274) -- name: grantCrateRoll
	-- upvalues: (copy) v_u_8, (copy) v_u_1, (copy) v_u_7, (ref) v_u_9
	local v275
	if type(p273) == "string" and #p273 > 0 then
		v275 = #p273 <= v_u_8.MAX_ID
	else
		v275 = false
	end
	if v275 then
		local v276 = p274.id
		local v277
		if type(v276) == "string" and #v276 > 0 then
			v277 = #v276 <= v_u_8.MAX_ID
		else
			v277 = false
		end
		if v277 then
			if v_u_8.known(p272, p273) then
				return "Known"
			end
			local v278 = v_u_1.rollCrate(v_u_7.new(p274.seed), {
				["levels"] = p272.levels,
				["have"] = v_u_8.pityHave(p272),
				["crates"] = p272.crates
			})
			local v279, v280, v281 = v_u_8.limitedRoll(p272, v278, p274.seed, p274.at)
			local v282 = v_u_8.grantCrate(p272, p273, {
				["id"] = nil,
				["tier"] = "construct",
				["source"] = "crate",
				["at"] = nil,
				["cards"] = nil,
				["id"] = p274.id,
				["at"] = p274.at,
				["cards"] = v279
			})
			if v282 == "Granted" then
				v_u_9(p272, v280, v281)
			end
			return v282
		end
	end
	return "BadRequest"
end
function v_u_8.granted(p283, p284, p285) -- name: granted
	-- upvalues: (copy) v_u_8
	local v286 = v_u_8.known(p283, p284)
	if not v286 then
		if table.find(p283.marks, p284) == nil then
			if table.find(p283.seen, p285) ~= nil then
				return true
			end
			for _, v287 in p283.pending do
				if v287.id ~= p285 then
					continue
				end
				return true
			end
			v286 = false
		else
			v286 = true
		end
	end
	return v286
end
function v_u_8.grantFree(p288, p289) -- name: grantFree
	-- upvalues: (copy) v_u_8, (copy) v_u_10, (copy) v_u_7, (copy) v_u_1, (ref) v_u_9, (copy) v_u_25
	if p288.variant == "cards" then
		local v290 = p289.receipt
		local v291
		if type(v290) == "string" and #v290 > 0 then
			v291 = #v290 <= v_u_8.MAX_ID
		else
			v291 = false
		end
		if v291 then
			local v292 = p289.id
			local v293
			if type(v292) == "string" and #v292 > 0 then
				v293 = #v292 <= v_u_8.MAX_ID
			else
				v293 = false
			end
			if v293 then
				if p289.kind ~= "chest" and (p289.kind ~= "crate" or v_u_10[p289.tier] ~= true) then
					return "BadRequest"
				end
				if v_u_8.granted(p288, p289.receipt, p289.id) then
					return "Known"
				end
				local v294 = v_u_7.new(p289.seed)
				local v295 = nil
				local v296 = nil
				local v297
				if p289.kind == "chest" then
					local v298 = v_u_1.rollCrate(v294, {
						["levels"] = p288.levels,
						["have"] = v_u_8.pityHave(p288),
						["crates"] = p288.crates
					})
					local v299
					v299, v295, v296 = v_u_8.limitedRoll(p288, v298, p289.seed, p289.at)
					v297 = {
						["id"] = nil,
						["tier"] = "construct",
						["source"] = "crate",
						["at"] = nil,
						["cards"] = nil,
						["id"] = p289.id,
						["at"] = p289.at,
						["cards"] = v299
					}
				else
					local v300 = {
						["played"] = p289.played,
						["levels"] = p288.levels,
						["held"] = v_u_8.pityHave(p288)
					}
					local v301 = v_u_1.rollMatch(v294, p289.tier, v300)
					local v302 = v_u_1.share(p289.tier, v300)
					v297 = {
						["id"] = nil,
						["tier"] = nil,
						["source"] = "match",
						["at"] = nil,
						["cards"] = nil,
						["played"] = nil,
						["id"] = p289.id,
						["tier"] = p289.tier,
						["at"] = p289.at,
						["cards"] = v301,
						["played"] = v302
					}
				end
				local v303 = p288.pending
				local v304 = v297.source
				local v305 = 0
				for _, v306 in v303 do
					if v306.source ~= v304 then
						continue
					end
					v305 = v305 + 1
				end
				if v_u_8.MAX_PENDING <= v305 then
					return "Full"
				end
				local v307 = p288.receipts
				local v308 = p289.receipt
				table.insert(v307, v308)
				while #p288.receipts > v_u_8.MAX_RECEIPTS do
					table.remove(p288.receipts, 1)
				end
				if p289.once then
					v_u_8.mark(p288, p289.receipt)
				end
				v_u_9(p288, v295, v296)
				local v309 = p288.pending
				local v310 = v_u_25(v297)
				table.insert(v309, v310)
				local v311 = p288.seen
				local v312 = v297.id
				table.insert(v311, v312)
				while #p288.seen > v_u_8.MAX_SEEN do
					table.remove(p288.seen, 1)
				end
				return "Granted"
			end
		end
	end
	return "BadRequest"
end
function v_u_8.grantPass(p313, p314) -- name: grantPass
	-- upvalues: (copy) v_u_1, (copy) v_u_6
	if v_u_1.rarity(p314) == nil or p313.levels[p314] ~= nil then
		return false
	end
	p313.levels[p314] = v_u_6.startLevel
	return true
end
function v_u_8.mark(p315, p316) -- name: mark
	-- upvalues: (copy) v_u_8
	local v317
	if type(p316) == "string" and #p316 > 0 then
		v317 = #p316 <= v_u_8.MAX_ID
	else
		v317 = false
	end
	if not v317 or table.find(p315.marks, p316) ~= nil then
		return false
	end
	local v318 = p315.marks
	table.insert(v318, p316)
	return true
end
function v_u_8.limitedN(p319, p320) -- name: limitedN
	-- upvalues: (copy) v_u_1
	local v321 = v_u_1.limitedRow(p320)
	if v321 == nil then
		return 0
	end
	local v322 = 0
	for _, v323 in p319.marks do
		local v324 = string.match(v323, "^" .. v321.mark .. "%.(%d+)$")
		local v325
		if v324 then
			v325 = tonumber(v324)
		else
			v325 = nil
		end
		local v326
		if v325 == nil then
			v326 = nil
		else
			local v327 = math.floor(v325)
			local v328 = v321.guarantee - 1
			local v329 = math.max(0, v328)
			v326 = math.clamp(v327, 0, v329)
		end
		if not v326 or v322 >= v326 then
			continue
		end
		v322 = v326
	end
	return v322
end
function v_u_8.limitedHeld(p330, p331) -- name: limitedHeld
	-- upvalues: (copy) v_u_1
	if not v_u_1.isLimited(p331) then
		return false
	end
	if p330.levels[p331] ~= nil or (p330.have[p331] or 0) > 0 then
		return true
	end
	for _, v332 in p330.pending do
		for _, v333 in v332.cards do
			if v333.role ~= p331 or v333.count <= 0 then
				continue
			end
			return true
		end
	end
	return false
end
v_u_9 = function(p334, p335, p336)
	-- upvalues: (copy) v_u_1
	local v337 = v_u_1.limitedRow(p335)
	if v337 ~= nil and p336 ~= nil then
		local v338 = math.floor(p336)
		local v339 = v337.guarantee - 1
		local v340 = math.max(0, v339)
		local v341 = math.clamp(v338, 0, v340)
		for v342 = #p334.marks, 1, -1 do
			local v343 = p334.marks[v342]
			local v344 = string.match(v343, "^" .. v337.mark .. "%.(%d+)$")
			local v345
			if v344 then
				v345 = tonumber(v344)
			else
				v345 = nil
			end
			local v346
			if v345 == nil then
				v346 = nil
			else
				local v347 = math.floor(v345)
				local v348 = v337.guarantee - 1
				local v349 = math.max(0, v348)
				v346 = math.clamp(v347, 0, v349)
			end
			if v346 == nil then
				continue
			end
			v341 = math.max(v341, v346)
			table.remove(p334.marks, v342)
		end
		local v350 = p334.marks
		local v351 = ("%*.%*"):format(v337.mark, v341)
		table.insert(v350, v351)
	end
end
function v_u_8.limitedState(p352, p353) -- name: limitedState
	-- upvalues: (copy) v_u_1, (copy) v_u_8
	if p352.variant ~= "cards" then
		return nil
	end
	for _, v354 in v_u_1.LIMITED do
		local v355 = v_u_1.limitedRow(v354)
		if not v355 or (not v_u_1.limitedOpen(v354, p353) or v_u_8.limitedHeld(p352, v354)) then
			continue
		end
		return {
			["role"] = v354,
			["n"] = v_u_8.limitedN(p352, v354),
			["of"] = v355.guarantee,
			["endsAt"] = v355.endsAt
		}
	end
	return nil
end
function v_u_8.limitedRoll(p356, p357, p358, p359) -- name: limitedRoll
	-- upvalues: (copy) v_u_1, (copy) v_u_8, (copy) v_u_7, (copy) v_u_4
	if p356.variant ~= "cards" then
		return p357, nil, nil
	end
	for _, v360 in v_u_1.LIMITED do
		local v361 = v_u_1.limitedRow(v360)
		if not (v361 and v_u_1.limitedOpen(v360, p359)) then
			continue
		end
		local v362 = v_u_8.limitedHeld(p356, v360)
		local v363 = p356.levels[v360]
		if v362 and (v363 ~= nil and v_u_1.MAX_LEVEL <= v363) then
			continue
		end
		local v364 = v_u_8.limitedN(p356, v360)
		local v365 = v_u_7.new(v_u_4.fork(v_u_4.root(string.format("%.0f", p358), v_u_1.VERSION), (("limited:%*"):format(v360)))):next()
		local v366
		if v362 then
			v366 = v_u_1.limitedAgain(v365, v361)
		else
			v366 = v_u_1.limitedFinds(v365, v364, v361)
		end
		if v366 then
			local v367 = {}
			for _, v368 in p357 do
				v367[v368.role] = (v367[v368.role] or 0) + v368.count
			end
			v367[v360] = (v367[v360] or 0) + (v362 and 1 or v_u_1.limitedCount(v360))
			return v_u_1.sorted(v367), v360, nil
		elseif v362 then
			return p357, v360, nil
		else
			return p357, v360, v364 + 1
		end
	end
	return p357, nil, nil
end
function v_u_8.owned(p369) -- name: owned
	-- upvalues: (copy) v_u_1
	return v_u_1.owned(p369.levels)
end
function v_u_8.wallet(p370, p371, p372, p373) -- name: wallet
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3, (copy) v_u_8
	local v374 = {}
	local v375 = {}
	for v376 in v_u_2.rarity do
		v374[v376] = p370.have[v376] or 0
		v375[v376] = v_u_1.need(v376, p370.levels[v376] or 0)
	end
	local v377 = {}
	for _, v378 in p370.pending do
		local v379 = {
			["id"] = v378.id,
			["tier"] = v378.tier,
			["source"] = v378.source,
			["at"] = v378.at
		}
		local v380
		if v378.first == true then
			v380 = true
		elseif v_u_3.sourceOf(v378.id) then
			v380 = false
		else
			v380 = nil
		end
		v379.first = v380
		v379.played = v378.played
		table.insert(v377, v379)
	end
	local v381 = {
		["have"] = v374,
		["need"] = v375,
		["pending"] = v377,
		["crate"] = {
			["robux"] = p371.robux,
			["forSale"] = p371.forSale
		},
		["opened"] = p370.opened,
		["crates"] = p370.crates,
		["pityHave"] = v_u_8.pityHave(p370)
	}
	local v382
	if p372 == nil then
		v382 = nil
	else
		v382 = v_u_8.limitedState(p370, p372)
	end
	v381.limited = v382
	v381.firstCrate = p373 == true and true or nil
	v381.firstCommon = (p373 == true or table.find(p370.marks, v_u_2.firstMatchTest.mark) ~= nil) and true or nil
	return v381
end
function v_u_8.reset(p383) -- name: reset
	-- upvalues: (copy) v_u_8
	if p383.variant ~= "cards" then
		return false
	end
	local v384 = v_u_8.new()
	local v385 = v384.pending
	for _, v386 in p383.pending do
		if v386.source ~= "crate" then
			continue
		end
		table.insert(v385, v386)
	end
	p383.have = v384.have
	p383.levels = v384.levels
	p383.pending = v385
	p383.opened = v384.opened
	p383.first = v384.first
	p383.future = v384.future
	return true
end
function v_u_8.summary(p387) -- name: summary
	local v388 = 0
	local v389 = 0
	local v390 = 0
	for _, v391 in p387.levels do
		if v391 <= 0 then
			continue
		end
		v388 = v388 + 1
		v389 = math.max(v389, v391)
	end
	for _, v392 in p387.have do
		v390 = v390 + v392
	end
	local v393 = {
		["classes"] = v388,
		["top"] = v389,
		["cards"] = v390,
		["pending"] = #p387.pending
	}
	local v394 = 0
	for _, v395 in p387.pending do
		if v395.source ~= "crate" then
			continue
		end
		v394 = v394 + 1
	end
	v393.kept = v394
	return v393
end
return v_u_8