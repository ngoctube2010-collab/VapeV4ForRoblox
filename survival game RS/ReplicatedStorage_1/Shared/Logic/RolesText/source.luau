local v_u_1 = require("../Config/Cards")
local v_u_2 = require("../Config/RolesUi")
local v_u_3 = require("../Config/Economy")
local v_u_4 = require("./Economy")
local v_u_5 = require("../Config/Roles")
require("../Types/Roles")
local v_u_6 = require("./KillerClass")
local v_u_7 = require("./Roles")
local v_u_8 = v_u_2.text
local v_u_9 = v_u_3.level.max
local v_u_10 = v_u_5.base
local v_u_11 = v_u_5.startLevel
local v_u_64 = {
	["fill"] = function(p12, p_u_13) -- name: fill
		return string.gsub(p12, "{(%u[%u%d]*)}", function(p14)
			-- upvalues: (copy) p_u_13
			local v15 = p_u_13[p14]
			if v15 == nil then
				return ("{%*}"):format(p14)
			else
				return tostring(v15)
			end
		end)
	end,
	["number"] = function(p16) -- name: number
		local v17
		if p16 == p16 then
			local v18 = math.abs(p16)
			v17 = math.floor(v18)
		else
			v17 = 0
		end
		local v19 = tostring(v17)
		local v20 = string.reverse((string.gsub(string.reverse(v19), "(%d%d%d)", "%1,")))
		if string.sub(v20, 1, 1) == "," then
			v20 = string.sub(v20, 2)
		end
		if p16 < 0 then
			return "-" .. v20
		else
			return v20
		end
	end,
	["coins"] = function(p21) -- name: coins
		-- upvalues: (copy) v_u_64, (copy) v_u_2
		local v22
		if p21 == p21 then
			local v23 = math.floor(p21)
			v22 = math.max(0, v23)
		else
			v22 = 0
		end
		if v22 < 1000000 then
			return v_u_64.number(v22)
		end
		local v24 = v22 / 100000
		local v25 = math.floor(v24)
		local v26
		if v25 % 10 == 0 then
			local v27 = v25 // 10
			v26 = tostring(v27)
		else
			v26 = string.format("%d.%d", v25 // 10, v25 % 10)
		end
		return v_u_64.fill(v_u_2.coin.million, {
			["N"] = v26
		})
	end,
	["ordinal"] = function(p28) -- name: ordinal
		local v29 = math.floor(p28)
		local v30 = math.max(0, v29)
		local v31 = v30 % 100
		local v32
		if v31 < 11 or v31 > 13 then
			local v33 = v30 % 10
			v32 = v33 == 1 and "ST" or (v33 == 2 and "ND" or (v33 == 3 and "RD" or "TH"))
		else
			v32 = "TH"
		end
		return ("%*%*"):format(v30, v32)
	end,
	["clock"] = function(p34) -- name: clock
		local v35 = p34 ~= p34 and 0 or p34
		local v36 = math.floor(v35)
		local v37 = math.max(0, v36)
		return string.format("%d:%02d", v37 // 60, v37 % 60)
	end,
	["limited"] = function(p38) -- name: limited
		-- upvalues: (copy) v_u_1
		local v39
		if type(p38) == "string" then
			v39 = v_u_1.rarity[p38] == "LIMITED"
		else
			v39 = false
		end
		return v39
	end,
	["levelText"] = function(p40, _) -- name: levelText
		return p40
	end,
	["offered"] = function(p41, p42) -- name: offered
		-- upvalues: (copy) v_u_64
		local v43
		if p41 then
			v43 = p41.limitedOffer
		else
			v43 = nil
		end
		local v44 = v_u_64.limited(p42)
		if v44 then
			if v43 == nil then
				v44 = false
			else
				v44 = v43[p42] == true
			end
		end
		return v44
	end,
	["shown"] = function(p45, p46, p47) -- name: shown
		-- upvalues: (copy) v_u_64, (copy) v_u_5, (copy) v_u_1
		if v_u_64.limited(p46) then
			if p45 == nil then
				return false
			else
				local v48 = p45.owned[p46]
				if type(v48) == "number" then
					return true
				else
					local v49 = v_u_1.limited[p46]
					if v49 == nil or p47 ~= nil and v49.endsAt <= p47 then
						return false
					else
						return p45.variant == "cards" and true or v_u_64.offered(p45, p46)
					end
				end
			end
		else
			return v_u_5.def(p46) ~= nil
		end
	end,
	["shownIds"] = function(p50, p51) -- name: shownIds
		-- upvalues: (copy) v_u_5, (copy) v_u_64
		local v52 = {}
		for _, v53 in v_u_5.ids do
			if not v_u_64.shown(p50, v53, p51) then
				continue
			end
			table.insert(v52, v53)
		end
		return v52
	end,
	["name"] = function(p54) -- name: name
		-- upvalues: (copy) v_u_5
		local v55 = v_u_5.def(p54)
		return not v55 and "" or v55.name
	end,
	["levelOf"] = function(p56, p57) -- name: levelOf
		-- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_11, (copy) v_u_7
		local v58 = p56.owned[p57]
		if v_u_5.def(p57) == nil then
			return nil
		elseif type(v58) == "number" then
			return v_u_7.level(v58)
		elseif p57 == v_u_10 and p56.variant ~= "cards" then
			return v_u_11
		else
			return nil
		end
	end,
	["equipped"] = function(p59) -- name: equipped
		-- upvalues: (copy) v_u_5, (copy) v_u_64, (copy) v_u_7, (copy) v_u_10
		local v60 = v_u_5.def(p59.selected)
		local v61
		if v60 then
			v61 = v_u_64.levelOf(p59, v60.id)
		else
			v61 = nil
		end
		if v60 and v61 then
			return v60.id, v61, "owned"
		elseif p59.variant == "cards" then
			local v62, v63 = v_u_7.chooseCards(p59.owned, p59.selected, nil)
			if v62 then
				return v62, v63, "owned"
			else
				return "", 1, "none"
			end
		else
			return v_u_10, v_u_64.levelOf(p59, v_u_10) or 1, "owned"
		end
	end
}
local function v_u_68(p65) -- name: affordable
	-- upvalues: (copy) v_u_5, (copy) v_u_64, (copy) v_u_9, (copy) v_u_4
	for _, v66 in v_u_5.ids do
		local v67 = v_u_64.levelOf(p65, v66)
		if not v67 or (v67 >= v_u_9 or p65.coins < v_u_4.levelCost(v67 + 1)) then
			continue
		end
		return v66
	end
	return nil
end
local function v_u_71(p69) -- name: buyable
	-- upvalues: (copy) v_u_5, (copy) v_u_64
	for _, v70 in v_u_5.list do
		if not v70.coins or (v_u_64.levelOf(p69, v70.id) ~= nil or p69.coins < v70.coins) then
			continue
		end
		return v70.id
	end
	return nil
end
function v_u_64.key(p72, p73) -- name: key
	-- upvalues: (copy) v_u_8, (copy) v_u_64, (copy) v_u_2, (copy) v_u_5, (copy) v_u_71, (copy) v_u_68
	local v74
	if p73 and p73.locked == true then
		v74 = true
	elseif p72 == nil then
		v74 = false
	else
		v74 = p72.locked
	end
	if p72 == nil then
		return {
			["id"] = nil,
			["icon"] = nil,
			["art"] = 0,
			["label"] = nil,
			["title"] = nil,
			["sub"] = nil,
			["locked"] = nil,
			["label"] = v_u_8.key.label,
			["title"] = v_u_8.key.empty,
			["sub"] = not v74 and "" or v_u_8.key.locked,
			["locked"] = v74
		}
	else
		local v75, v76
		if p72.variant == "cards" then
			local _, _, v77 = v_u_64.equipped(p72)
			local v78 = p72.cards
			v75 = v77 == "none"
			if v78 == nil then
				v76 = false
			elseif #v78.pending > 0 then
				v76 = true
			else
				v76 = false
			end
		else
			v75 = false
			v76 = false
		end
		if v75 then
			local v79 = v_u_2.deck.text.none
			local v80 = {
				["id"] = nil,
				["icon"] = nil,
				["art"] = 0,
				["label"] = nil,
				["title"] = nil,
				["sub"] = nil,
				["locked"] = nil,
				["chest"] = nil,
				["label"] = v_u_8.key.label,
				["title"] = v79.title
			}
			local v81
			if v74 then
				v81 = v_u_8.key.locked
			elseif v76 then
				v81 = v79.open
			else
				v81 = v79.play
			end
			v80.sub = v81
			v80.locked = v74
			v80.chest = v_u_2.deck.noneChest.tier
			return v80
		else
			local v82, v83 = v_u_64.equipped(p72)
			local v84 = v_u_5.def(v82)
			local v85 = {
				["id"] = nil,
				["icon"] = nil,
				["art"] = nil,
				["label"] = nil,
				["title"] = nil,
				["sub"] = nil,
				["level"] = nil,
				["locked"] = false,
				["id"] = v82
			}
			local v86
			if v84 then
				v86 = v84.icon
			else
				v86 = nil
			end
			v85.icon = v86
			v85.art = not v84 and 0 or v84.art
			v85.label = v_u_8.key.label
			local v87
			if v84 then
				v87 = v84.name
			else
				v87 = v_u_8.key.empty
			end
			v85.title = v87
			v85.sub = v_u_64.fill(v_u_64.levelText(v_u_8.key.level, v82), {
				["N"] = v83
			})
			v85.level = v83
			if v74 then
				v85.sub = v_u_8.key.locked
				v85.locked = true
				return v85
			else
				local v88
				if p72.variant == "cards" then
					v88 = nil
				else
					v88 = v_u_71(p72) and "buy" or (v_u_68(p72) and "level" or nil)
				end
				if v88 then
					v85.badge = v88
					v85.badgeText = v_u_8.key.badges[v88]
				end
				return v85
			end
		end
	end
end
local function v_u_97(p89, p90) -- name: prices
	-- upvalues: (copy) v_u_5, (copy) v_u_64
	local v91 = v_u_5.def(p90)
	local v92 = p89.prices[p90]
	local v93
	if v91 then
		v93 = v91.robux
	else
		v93 = nil
	end
	local v94
	if v92 and v92.coins then
		v94 = v92.coins
	elseif v91 then
		v94 = v91.coins
	else
		v94 = nil
	end
	local v95
	if v93 == nil then
		v95 = nil
	elseif v92 and v92.robux then
		v95 = v92.robux
	else
		v95 = v93.price
	end
	local v96
	if v93 == nil then
		v96 = false
	elseif v92 then
		v96 = v92.forSale
	else
		v96 = v93.id ~= 0
	end
	if v_u_64.limited(p90) and not v_u_64.offered(p89, p90) then
		v96 = false
	end
	return v94, v95, v96
end
function v_u_64.price(p98, p99) -- name: price
	-- upvalues: (copy) v_u_5, (copy) v_u_64, (copy) v_u_97
	local v100 = v_u_5.def(p99)
	local v101 = v_u_64.levelOf(p98, p99)
	local v102, v103, v104 = v_u_97(p98, p99)
	local v105 = {
		["owned"] = v101 ~= nil,
		["level"] = v101
	}
	local v106
	if v100 == nil then
		v106 = false
	else
		v106 = v100.premium == true
	end
	v105.premium = v106
	local v107
	if v101 then
		v107 = nil
	else
		v107 = v102
	end
	v105.coins = v107
	if v101 then
		v103 = nil
	end
	v105.robux = v103
	if v101 ~= nil then
		v104 = false
	end
	v105.forSale = v104
	local v108
	if v101 == nil and v102 then
		local v109 = p98.coins
		local v110 = v102 - math.floor(v109)
		v108 = math.max(0, v110)
	else
		v108 = 0
	end
	v105.short = v108
	return v105
end
function v_u_64.order(p111, p112) -- name: order
	-- upvalues: (copy) v_u_5, (copy) v_u_64
	local v113 = {}
	for v114 = 1, 3 do
		for _, v115 in v_u_5.list do
			if not v_u_64.shown(p111, v115.id, p112) or (v_u_64.levelOf(p111, v115.id) ~= nil and 1 or (v115.premium == true and 3 or 2)) ~= v114 then
				continue
			end
			local v116 = v115.id
			table.insert(v113, v116)
		end
	end
	return v113
end
function v_u_64.owns(p117, p118) -- name: owns
	-- upvalues: (copy) v_u_64, (copy) v_u_8
	local v119 = v_u_64.shownIds(p117, p118)
	local v120 = 0
	for _, v121 in v119 do
		if v_u_64.levelOf(p117, v121) == nil then
			continue
		end
		v120 = v120 + 1
	end
	return v_u_64.fill(v_u_8.picker.owns, {
		["N"] = v120,
		["OF"] = #v119
	})
end
function v_u_64.unlockLine(p122) -- name: unlockLine
	-- upvalues: (copy) v_u_2, (copy) v_u_64, (copy) v_u_8
	return v_u_2.unlocks[p122] or v_u_64.fill(v_u_8.detail.unlocked, {
		["PERK"] = p122
	})
end
function v_u_64.specialLine(p123) -- name: specialLine
	-- upvalues: (copy) v_u_2, (copy) v_u_64, (copy) v_u_8
	local v124 = v_u_2.unlocks[p123]
	if v124 == nil then
		return v_u_64.unlockLine(p123)
	else
		return v_u_64.fill(v_u_8.detail.special, {
			["PERK"] = p123,
			["WHAT"] = v124
		})
	end
end
function v_u_64.specials(p125) -- name: specials
	-- upvalues: (copy) v_u_5, (copy) v_u_64
	local v126 = v_u_5.def(p125)
	local v127 = {}
	if v126 == nil then
		return v127
	end
	for v128, v129 in v126.levels do
		local v130 = v129.unlock
		if not v130 then
			continue
		end
		local v131 = {
			["name"] = v130,
			["level"] = v128,
			["line"] = v_u_64.unlockLine(v130)
		}
		table.insert(v127, v131)
	end
	return v127
end
function v_u_64.nextSpecial(p132, p133) -- name: nextSpecial
	-- upvalues: (copy) v_u_64
	local v134 = v_u_64.levelOf(p132, p133) or 1
	for _, v135 in v_u_64.specials(p133) do
		if v134 >= v135.level then
			continue
		end
		return v135
	end
	return nil
end
function v_u_64.perks(p136, p137) -- name: perks
	-- upvalues: (copy) v_u_64, (copy) v_u_8
	local v138 = {}
	for _, v139 in v_u_64.specials(p137) do
		local v140 = v139.name
		table.insert(v138, v140)
	end
	local v141 = table.concat(v138, v_u_8.detail.perkJoin)
	local v142 = v_u_64.nextSpecial(p136, p137)
	if v142 == nil then
		return {
			["list"] = nil,
			["chip"] = nil,
			["all"] = true,
			["list"] = v141,
			["chip"] = v_u_8.detail.allPerks
		}
	end
	local v143 = {
		["list"] = nil,
		["chip"] = nil,
		["name"] = nil,
		["what"] = nil,
		["level"] = nil,
		["all"] = false,
		["list"] = v141,
		["chip"] = v_u_64.fill(v_u_8.detail.nextPerk, {
			["N"] = v142.level
		}),
		["name"] = v142.name,
		["what"] = v142.line,
		["level"] = v142.level
	}
	return v143
end
function v_u_64.card(p144, p145) -- name: card
	-- upvalues: (copy) v_u_5, (copy) v_u_64, (copy) v_u_97, (copy) v_u_8
	local v146 = v_u_5.def(p145)
	local v147 = ("RolesText.card: unknown class %*"):format(p145)
	assert(v146, v147)
	local v148 = v_u_64.equipped(p144)
	local v149 = v_u_64.levelOf(p144, p145)
	local v150, v151 = v_u_97(p144, p145)
	local v152 = false
	local v153, v154
	if p145 == v148 then
		v153 = v_u_8.picker.equipped
		v154 = "equipped"
	elseif v149 then
		v153 = v_u_64.fill(v_u_64.levelText(v_u_8.picker.owned, p145), {
			["N"] = v149
		})
		v154 = "owned"
	elseif v150 then
		v153 = v_u_64.number(v150)
		v154 = "coins"
		v152 = true
	else
		v153 = v_u_64.fill(v_u_8.picker.robux, {
			["N"] = v_u_64.number(v151 or 0)
		})
		v154 = "robux"
	end
	local v155 = v_u_64.specials(p145)
	local v156 = {}
	for _, v157 in v155 do
		local v158 = v157.level
		table.insert(v156, v158)
	end
	local v159 = v_u_64.nextSpecial(p144, p145)
	local v160 = v155[#v155]
	local v161
	if v159 then
		v161 = v159.name
	else
		v161 = not v160 and "" or v160.name
	end
	local v162 = v159 ~= nil
	local v163 = {
		["id"] = p145,
		["name"] = v146.name,
		["line"] = v146.line,
		["icon"] = v146.icon,
		["art"] = v146.art,
		["state"] = v154,
		["chip"] = v153,
		["coin"] = v152,
		["playable"] = v154 == "owned",
		["premium"] = v146.premium == true
	}
	local v164
	if v146.coins == nil then
		v164 = v149 == nil
	else
		v164 = false
	end
	v163.robuxOnly = v164
	v163.owned = v149 ~= nil
	v163.pips = v149 or 0
	v163.perk = v161
	v163.perkNext = v162
	v163.breaks = v156
	return v163
end
local function v_u_170(p165, p166, p167, p168) -- name: action
	local v169 = p168 or {}
	return {
		["kind"] = p165,
		["label"] = p166,
		["enabled"] = p167,
		["coin"] = v169.coin == true,
		["primary"] = v169.primary == true,
		["currency"] = v169.currency,
		["to"] = v169.to
	}
end
function v_u_64.actions(p171, p172, p173) -- name: actions
	-- upvalues: (copy) v_u_5, (copy) v_u_64, (copy) v_u_97, (copy) v_u_170, (copy) v_u_8, (copy) v_u_9, (copy) v_u_4
	local v174 = v_u_5.def(p172)
	local v175 = ("RolesText.actions: unknown class %*"):format(p172)
	assert(v174, v175)
	local v176 = p173 == true and true or p171.locked
	local v177 = not v176
	if v177 then
		v177 = not p171.busy
	end
	local v178 = v_u_64.equipped(p171) == p172
	local v179 = v_u_64.levelOf(p171, p172)
	local v180, v181, v182 = v_u_97(p171, p172)
	local v183 = {}
	local v184 = v_u_170("coins", v_u_8.detail.getCoins, v177, {
		["coin"] = true
	})
	if not v179 then
		if v180 then
			local v185 = v180 <= p171.coins
			local v186 = v_u_170("buy", v_u_64.fill(v_u_8.detail.buy, {
				["N"] = v_u_64.number(v180)
			}), v177 and v185, {
				["coin"] = true,
				["primary"] = true,
				["currency"] = "coins"
			})
			table.insert(v183, v186)
			if not v185 then
				table.insert(v183, v184)
				return v183
			end
		elseif v181 then
			if v182 then
				local v187 = v_u_170("robux", v_u_64.fill(v_u_8.detail.buyRobux, {
					["N"] = v_u_64.number(v181)
				}), v177, {
					["currency"] = "robux",
					["primary"] = true
				})
				table.insert(v183, v187)
				return v183
			end
			local v188 = v_u_170("robux", v_u_8.detail.notForSale, false, {
				["currency"] = "robux"
			})
			table.insert(v183, v188)
		end
		return v183
	end
	if v178 then
		local v189 = v_u_170("equip", v_u_8.detail.equipped, false)
		table.insert(v183, v189)
	else
		local v190 = v_u_170("equip", v_u_8.detail.equip, not v176)
		table.insert(v183, v190)
	end
	if v_u_9 <= v179 then
		local v191 = v_u_170("level", v_u_8.detail.maxLevel, false)
		table.insert(v183, v191)
		return v183
	end
	local v192 = v179 + 1
	local v193 = v_u_4.levelCost(v192)
	if v193 <= p171.coins then
		local v194 = v_u_170("level", v_u_64.fill(v_u_8.detail.levelUp, {
			["N"] = v_u_64.number(v193)
		}), not v176, {
			["coin"] = true,
			["primary"] = true,
			["to"] = nil,
			["to"] = v192
		})
		table.insert(v183, v194)
		return v183
	end
	local v195 = {
		["N"] = v_u_64.number(v193 - p171.coins)
	}
	local v196 = v_u_170("level", v_u_64.fill(v_u_8.detail.need, v195), false, {
		["to"] = v192
	})
	table.insert(v183, v196)
	table.insert(v183, v184)
	return v183
end
function v_u_64.levelLine(p197) -- name: levelLine
	-- upvalues: (copy) v_u_64, (copy) v_u_8, (copy) v_u_7, (copy) v_u_9
	return v_u_64.fill(v_u_8.detail.level, {
		["N"] = v_u_7.level(p197),
		["MAX"] = v_u_9
	})
end
local function v_u_200(p198) -- name: stackWords
	-- upvalues: (copy) v_u_2, (copy) v_u_64
	local v199 = v_u_2.startItems[p198.item]
	if v199 == nil then
		return ("%* %*"):format(p198.count, (string.upper((string.gsub(p198.item, "_", " ")))))
	elseif p198.count == 1 then
		return v199.one
	else
		return v_u_64.fill(v199.many, {
			["N"] = p198.count
		})
	end
end
local function v_u_217(p201, p202) -- name: startLine
	-- upvalues: (copy) v_u_200, (copy) v_u_64, (copy) v_u_8
	local v203 = p201[p202]
	local v204 = {}
	local v205 = p201[p202 - 1]
	if v205 then
		for _, v206 in v205.start do
			v204[v206.item] = (v204[v206.item] or 0) + v206.count
		end
	end
	local v207 = {}
	for _, v208 in v203.start do
		v207[v208.item] = (v207[v208.item] or 0) + v208.count
	end
	local v209 = false
	for v210 in v204 do
		if v207[v210] ~= nil then
			continue
		end
		local v211
		if v203.unlock == nil then
			v211 = false
		else
			v211 = string.upper((string.gsub(v210, "_", " "))) == v203.unlock
		end
		if v211 then
			continue
		end
		v209 = true
	end
	local v212 = {}
	for _, v213 in v203.start do
		local v214 = v213.item
		local v215
		if v203.unlock == nil then
			v215 = false
		else
			v215 = string.upper((string.gsub(v214, "_", " "))) == v203.unlock
		end
		if v215 then
			continue
		end
		local v216 = v_u_200(v213)
		table.insert(v212, v216)
		if v204[v213.item] == v207[v213.item] then
			continue
		end
		v209 = true
	end
	if #v212 == 0 or not v209 then
		return nil
	else
		return v_u_64.fill(v_u_8.detail.startWith, {
			["ITEMS"] = table.concat(v212, v_u_8.detail.startJoin)
		})
	end
end
local v_u_218 = {
	["hunter"] = "FALCON"
}
function v_u_64.ladder(p219, p220) -- name: ladder
	-- upvalues: (copy) v_u_5, (copy) v_u_64, (copy) v_u_4, (copy) v_u_218, (copy) v_u_8, (copy) v_u_217
	local v221 = v_u_5.def(p220)
	local v222 = ("RolesText.ladder: unknown class %*"):format(p220)
	assert(v221, v222)
	local v223 = v_u_64.levelOf(p219, p220)
	local v224 = v223 or 0
	local v225 = {}
	for v226, v227 in v221.levels do
		local v228 = v226 < v224 and "reached" or (v226 == v224 and "current" or (v223 and v226 == v224 + 1 and "next" or "later"))
		local v229
		if v228 == "next" then
			v229 = v_u_64.number(v_u_4.levelCost(v226))
		else
			v229 = nil
		end
		local v230 = v227.unlock
		if not v230 then
			if v226 == 1 then
				v230 = v_u_218[p220]
			else
				v230 = nil
			end
		end
		local v231 = v227.more
		local v232 = nil
		if v230 and (v231 and v227.unlock) then
			v232 = v_u_64.fill(v_u_8.detail.special, {
				["PERK"] = v230,
				["WHAT"] = v231
			})
		elseif v230 then
			v232 = v_u_64.specialLine(v230)
		end
		local v233 = {
			["level"] = v226,
			["label"] = v_u_64.fill(v_u_8.detail.ladderLevel, {
				["N"] = v226
			}),
			["text"] = v227.text,
			["unlock"] = v230,
			["unlockText"] = v232,
			["more"] = v231,
			["startText"] = v_u_217(v221.levels, v226),
			["state"] = v228,
			["cost"] = v229
		}
		table.insert(v225, v233)
	end
	return v225
end
function v_u_64.ladderFocus(p234) -- name: ladderFocus
	local v235 = 1
	for _, v236 in p234 do
		if v236.state == "next" then
			return v236.level
		end
		if v236.state ~= "current" then
			continue
		end
		v235 = v236.level
	end
	return v235
end
function v_u_64.burst(p237, p238) -- name: burst
	-- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_64, (copy) v_u_8
	local v239 = v_u_5.def(p237)
	local v240
	if v239 then
		v240 = v239.levels[v_u_7.level(p238)]
	else
		v240 = nil
	end
	local v241
	if v240 then
		v241 = v240.unlock
	else
		v241 = nil
	end
	local v242 = {
		["level"] = v_u_64.fill(v_u_8.detail.burstLevel, {
			["N"] = v_u_7.level(p238)
		})
	}
	local v243
	if v241 then
		v243 = v_u_64.fill(v_u_8.detail.unlocked, {
			["PERK"] = v241
		})
	else
		v243 = nil
	end
	v242.unlock = v243
	return v242
end
function v_u_64.reason(p244, p245, p246) -- name: reason
	-- upvalues: (copy) v_u_2
	local v247 = p244 or "Error"
	return p246 and v_u_2.packReasons[v247] or (p245 and v_u_2.arenaReasons[v247] or (v_u_2.reasons[v247] or v_u_2.reasons.Error))
end
function v_u_64.toast(p248, p249) -- name: toast
	-- upvalues: (copy) v_u_8, (copy) v_u_64
	local v250 = v_u_8.toasts[p248]
	return {
		["text"] = v_u_64.fill(v250.text, p249),
		["sub"] = v_u_64.fill(v250.sub, p249)
	}
end
function v_u_64.classRow(p251, p252) -- name: classRow
	-- upvalues: (copy) v_u_8, (copy) v_u_64, (copy) v_u_2
	if p252 == true or p251.locked then
		return v_u_8.arena.locked
	end
	local v253
	if p251.variant == "cards" then
		local _, _, v254 = v_u_64.equipped(p251)
		local v255 = p251.cards
		v253 = v254 == "none"
		if v255 ~= nil then
			local _ = #v255.pending > 0
		end
	else
		v253 = false
	end
	if v253 then
		return v_u_2.deck.text.none.row
	end
	local v256, v257 = v_u_64.equipped(p251)
	return v_u_64.fill(v_u_64.levelText(v_u_8.arena.row, v256), {
		["NAME"] = v_u_64.name(v256),
		["N"] = v257
	})
end
function v_u_64.nextRow(p258) -- name: nextRow
	-- upvalues: (copy) v_u_64, (copy) v_u_2, (copy) v_u_8
	local v259, v260
	if p258.variant == "cards" then
		local _, _, v261 = v_u_64.equipped(p258)
		local v262 = p258.cards
		v259 = v261 == "none"
		if v262 == nil then
			v260 = false
		elseif #v262.pending > 0 then
			v260 = true
		else
			v260 = false
		end
	else
		v259 = false
		v260 = false
	end
	if v259 then
		local v263 = v_u_2.deck.text.none
		if v260 then
			return v263.nextOpen
		else
			return v263.next
		end
	else
		local v264, v265 = v_u_64.equipped(p258)
		return v_u_64.fill(v_u_64.levelText(v_u_8.arena.next, v264), {
			["NAME"] = v_u_64.name(v264),
			["N"] = v265
		})
	end
end
function v_u_64.payout(p266) -- name: payout
	-- upvalues: (copy) v_u_8, (copy) v_u_64
	local v267 = v_u_8.payout
	local v268
	if p266.kills == 1 then
		v268 = v267.kill
	else
		v268 = v_u_64.fill(v267.kills, {
			["N"] = p266.kills
		})
	end
	local v269 = {}
	if p266.forfeit then
		local v270 = {
			["left"] = ("%* \194\183 %*"):format(v267.forfeit, v268)
		}
		local v271 = p266.killCoins
		v270.right = v_u_64.fill(v267.plus, {
			["N"] = v_u_64.number(v271)
		})
		table.insert(v269, v270)
	else
		local v272 = {
			["left"] = v268
		}
		local v273 = p266.killCoins
		v272.right = v_u_64.fill(v267.plus, {
			["N"] = v_u_64.number(v273)
		})
		table.insert(v269, v272)
		local v274 = v_u_64.fill(v267.survived, {
			["T"] = v_u_64.clock(p266.aliveS)
		})
		local v275 = p266.aliveS - p266.activeS
		local v276 = math.max(0, v275)
		local v277 = math.floor(v276)
		if v277 >= 1 then
			v274 = v274 .. " \194\183 " .. v_u_64.fill(v267.idle, {
				["T"] = v_u_64.clock(v277)
			})
		end
		local v278 = {
			["left"] = v274
		}
		local v279 = p266.surviveCoins
		v278.right = v_u_64.fill(v267.plus, {
			["N"] = v_u_64.number(v279)
		})
		table.insert(v269, v278)
		local v280
		if p266.won then
			v280 = v267.victor
		else
			v280 = v_u_64.fill(v267.place, {
				["N"] = v_u_64.ordinal(p266.place),
				["OF"] = p266.of
			})
		end
		local v281 = {
			["left"] = v280
		}
		local v282 = p266.placeCoins
		v281.right = v_u_64.fill(v267.plus, {
			["N"] = v_u_64.number(v282)
		})
		table.insert(v269, v281)
	end
	return {
		["total"] = v_u_64.fill(v267.total, {
			["N"] = v_u_64.number(p266.total)
		}),
		["rows"] = v269
	}
end
function v_u_64.balance(p283) -- name: balance
	-- upvalues: (copy) v_u_64, (copy) v_u_8
	return v_u_64.fill(v_u_8.payout.balance, {
		["N"] = v_u_64.number(p283)
	})
end
function v_u_64.shop(p284) -- name: shop
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_64, (copy) v_u_8, (copy) v_u_5, (copy) v_u_10
	local v285 = {}
	local v286 = false
	for _, v287 in v_u_3.coinPacks do
		local v288
		if p284 and p284.packs then
			v288 = p284.packs[v287.id]
		else
			v288 = nil
		end
		local v289
		if v288 then
			v289 = v288.forSale
		else
			v289 = v287.productId ~= 0
		end
		local v290
		if v288 and v288.robux > 0 then
			v290 = v288.robux
		else
			v290 = v287.robux
		end
		local v291 = v_u_4.bonusPercent(v287)
		v286 = v286 or v289
		local v292 = {
			["id"] = v287.id,
			["coins"] = v_u_64.fill(v_u_8.shop.coins, {
				["N"] = v_u_64.number(v287.coins)
			})
		}
		local v293
		if v291 > 0 then
			v293 = v_u_64.fill(v_u_8.shop.bonus, {
				["N"] = v291
			})
		else
			v293 = nil
		end
		v292.bonus = v293
		v292.price = v_u_64.fill(v_u_8.shop.price, {
			["N"] = v_u_64.number(v290)
		})
		v292.forSale = v289
		v292.icon = v287.icon
		table.insert(v285, v292)
	end
	local v294 = {}
	for _, v295 in v_u_5.list do
		if not v295.coins or (v295.id == v_u_10 or p284 ~= nil and v_u_64.levelOf(p284, v295.id) ~= nil) then
			continue
		end
		local v296 = v295.name
		table.insert(v294, v296)
	end
	local v297
	if v286 then
		if #v294 == 0 then
			v297 = v_u_8.shop.subAll
		else
			local v298 = {
				["CLASSES"] = table.concat(v294, v_u_8.shop.classJoin)
			}
			v297 = v_u_64.fill(v_u_8.shop.sub, v298)
		end
	else
		v297 = v_u_8.shop.notForSale
	end
	return {
		["title"] = v_u_8.shop.title,
		["sub"] = v297,
		["tiles"] = v285
	}
end
function v_u_64.panel(p299, p300, p301) -- name: panel
	-- upvalues: (copy) v_u_64, (copy) v_u_10, (copy) v_u_5, (copy) v_u_2, (copy) v_u_11, (copy) v_u_97, (copy) v_u_9, (copy) v_u_4, (copy) v_u_8
	local v302 = p300 or v_u_64.equipped(p299)
	if v302 == "" then
		v302 = v_u_10
	end
	local v303 = v_u_5.def(v302)
	local v304 = ("RolesText.panel: unknown class %*"):format(v302)
	assert(v303, v304)
	local v_u_305 = v_u_2.panel.text
	local v306 = p301 == true and true or p299.locked
	local v307 = not v306
	if v307 then
		v307 = not p299.busy
	end
	local v308 = v_u_64.levelOf(p299, v303.id)
	local v309 = v308 or v_u_11
	local v310 = p299.coins
	local v311 = math.floor(v310)
	local v_u_312 = math.max(0, v311)
	local v313, v314, v315 = v_u_97(p299, v303.id)
	local v316 = nil
	local v317 = nil
	local function v319(p318) -- name: numbers
		-- upvalues: (copy) v_u_312, (ref) v_u_64, (copy) v_u_305
		if p318 <= v_u_312 then
			return v_u_64.fill(v_u_305.cost, {
				["M"] = v_u_64.number(p318)
			})
		else
			return v_u_64.fill(v_u_305.need, {
				["N"] = v_u_64.number(p318 - v_u_312)
			})
		end
	end
	local v320, v321, v322
	if v308 and v_u_9 <= v308 then
		v320 = v_u_64.fill(v_u_64.levelText(v_u_305.max, v303.id), {
			["NAME"] = v303.name,
			["N"] = v308
		})
		v321 = v_u_305.maxLevel
		v322 = "max"
	elseif v308 then
		v322 = "level"
		local v323 = v308 + 1
		v316 = v_u_4.levelCost(v323)
		v320 = v_u_64.fill(v_u_305.level, {
			["NAME"] = v303.name,
			["N"] = v308,
			["M"] = v323
		})
		v321 = v319(v316)
		if v316 <= v_u_312 then
			v317 = {
				["kind"] = "level",
				["label"] = nil,
				["enabled"] = nil,
				["to"] = nil,
				["label"] = v_u_305.levelUp,
				["enabled"] = not v306,
				["to"] = v323
			}
		end
	elseif v313 then
		v322 = "unlock"
		v320 = v_u_64.fill(v_u_305.unlock, {
			["NAME"] = v303.name
		})
		v321 = v319(v313)
		if v313 <= v_u_312 then
			v317 = {
				["kind"] = "buy",
				["label"] = nil,
				["enabled"] = nil,
				["currency"] = "coins",
				["label"] = v_u_305.unlockKey,
				["enabled"] = v307
			}
			v316 = v313
		else
			v316 = v313
		end
	else
		v322 = "robux"
		v320 = v_u_64.fill(v_u_305.premium, {
			["NAME"] = v303.name
		})
		local v324 = v_u_64.number(v314 or 0)
		if v315 then
			v321 = v_u_64.fill(v_u_305.robux, {
				["N"] = v324
			})
		else
			v321 = v_u_8.detail.notForSale
		end
		if v315 then
			v317 = {
				["kind"] = "robux",
				["label"] = nil,
				["enabled"] = nil,
				["currency"] = "robux",
				["label"] = v_u_64.fill(v_u_305.buyRobux, {
					["N"] = v324
				}),
				["enabled"] = v307
			}
		end
	end
	local v325 = nil
	if v322 ~= "max" then
		for v326 = v309 + 1, #v303.levels do
			local v327 = v303.levels[v326].unlock
			if not v327 then
				continue
			end
			v325 = {
				["name"] = v327,
				["level"] = v326,
				["label"] = v_u_64.fill(v_u_305.perk, {
					["PERK"] = v327,
					["N"] = v326
				}),
				["line"] = v_u_64.unlockLine(v327)
			}
		end
	end
	local v328 = {
		["id"] = v303.id,
		["name"] = v303.name,
		["icon"] = v303.icon,
		["art"] = v303.art,
		["premium"] = v303.premium == true,
		["state"] = v322,
		["level"] = v309,
		["title"] = v320,
		["have"] = v_u_312,
		["need"] = v316
	}
	local v329
	if v322 == "max" then
		v329 = 1
	elseif v316 and v316 > 0 then
		local v330 = v_u_312 / v316
		v329 = math.clamp(v330, 0, 1)
	else
		v329 = 0
	end
	v328.share = v329
	v328.progress = v321
	local v331
	if v317 == nil then
		v331 = false
	else
		v331 = v317.enabled
	end
	v328.ready = v331
	v328.perk = v325
	v328.key = v317
	return v328
end
function v_u_64.pitchState(p332, p333, _) -- name: pitchState
	-- upvalues: (copy) v_u_64, (copy) v_u_97
	if v_u_64.levelOf(p332, p333) ~= nil then
		return "own"
	end
	local v334 = v_u_97(p332, p333)
	if not v334 then
		return "buy"
	end
	local v335 = p332.coins
	return v334 <= math.floor(v335) and "unlock" or "need"
end
function v_u_64.pitch(p336, p337, p338) -- name: pitch
	-- upvalues: (copy) v_u_5, (copy) v_u_2, (copy) v_u_7, (copy) v_u_6, (copy) v_u_64, (copy) v_u_97
	local v339 = v_u_5.def(p337.role)
	local v340 = ("RolesText.pitch: unknown class %*"):format(p337.role)
	assert(v339, v340)
	local v341 = v_u_2.pitch
	local v342 = v341.text
	local v343 = v_u_7.level(p337.level)
	local v344 = v_u_6.line(p337, v341.nearHp)
	local v345 = {
		["NAME"] = v339.name,
		["N"] = v343,
		["HP"] = p337.hp,
		["E"] = p337.edge
	}
	local v346 = v339.id == "baker"
	local v347 = {}
	if v344 == "win" then
		local v348 = v_u_64.levelOf(p336, v339.id)
		if v348 == nil or v348 >= v343 then
			local v349
			if v346 then
				v349 = v342.winBaker
			else
				v349 = v342.win
			end
			table.insert(v347, v349)
		else
			local v350 = v_u_64.fill
			local v351
			if v346 then
				v351 = v342.winBakerLevel
			else
				v351 = v342.winLevel
			end
			table.insert(v347, v350(v351, v345))
		end
	elseif v344 == "edge" then
		local v352 = v_u_64.fill
		local v353
		if v346 then
			v353 = v342.edgeBaker
		else
			v353 = v342.edge
		end
		table.insert(v347, v352(v353, v345))
	elseif v344 == "near" then
		local v354 = v_u_64.fill
		local v355 = v342.near
		table.insert(v347, v354(v355, v345))
	end
	local v356 = v339.line
	table.insert(v347, v356)
	local v357 = v_u_64.pitchState(p336, v339.id, v343)
	local v358 = p338 ~= true and not p336.locked and true or false
	if v358 then
		v358 = not p336.busy
	end
	local v359, v360, v361 = v_u_97(p336, v339.id)
	local v362 = nil
	local v363
	if v357 == "unlock" then
		v363 = {
			["kind"] = "unlock",
			["label"] = nil,
			["enabled"] = nil,
			["currency"] = "coins",
			["label"] = v_u_64.fill(v342.unlock, {
				["N"] = v_u_64.number(v359 or 0)
			}),
			["enabled"] = v358
		}
	elseif v357 == "need" then
		v363 = {
			["kind"] = "coins",
			["label"] = nil,
			["caption"] = nil,
			["enabled"] = nil,
			["label"] = v342.coins
		}
		local v364 = v_u_64.fill
		local v365 = v342.need
		local v366 = {}
		local v367 = v_u_64.number
		local v368 = p336.coins
		local v369 = (v359 or 0) - math.floor(v368)
		v366.N = v367((math.max(0, v369)))
		v363.caption = v364(v365, v366)
		v363.enabled = v358
	else
		v363 = v357 == "buy" and v361 and {
			["kind"] = "buy",
			["label"] = nil,
			["enabled"] = nil,
			["currency"] = "robux",
			["label"] = v_u_64.fill(v342.buy, {
				["N"] = v_u_64.number(v360 or 0)
			}),
			["enabled"] = v358
		} or v362
	end
	return {
		["id"] = v339.id,
		["name"] = v339.name,
		["icon"] = v339.icon,
		["art"] = v339.art,
		["premium"] = v339.premium == true,
		["level"] = v343,
		["title"] = v_u_64.fill(v_u_64.levelText(v342.title, v339.id), v345),
		["line"] = v344,
		["lines"] = v347,
		["near"] = v344 == "near",
		["state"] = v357,
		["key"] = v363,
		["yours"] = v357 == "own"
	}
end
return v_u_64