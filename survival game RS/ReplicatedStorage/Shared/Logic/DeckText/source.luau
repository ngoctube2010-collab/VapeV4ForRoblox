local v_u_1 = require("../Config/Cards")
require("../Types/Cards")
local v_u_2 = require("../Config/RolesUi")
local v3 = require("../Config/Economy")
local v_u_4 = require("../Config/Roles")
require("../Types/Roles")
local v_u_5 = require("./RolesText")
local v_u_6 = require("./UpdateClock")
local v_u_7 = v_u_2.deck
local v_u_8 = v_u_7.text
local v_u_9 = v3.level.max
local v_u_10 = {
	["COMMON"] = 1,
	["RARE"] = 2,
	["EPIC"] = 3,
	["LEGENDARY"] = 4,
	["LIMITED"] = 5
}
local v_u_11 = {
	["worn"] = true,
	["iron"] = true,
	["gilded"] = true,
	["construct"] = true
}
local v_u_12 = {
	"COMMON",
	"RARE",
	"EPIC",
	"LEGENDARY",
	"LIMITED"
}
local v_u_13 = v_u_8.limited
local v_u_65 = {
	["isCards"] = function(p14) -- name: isCards
		local v15
		if p14 == nil then
			v15 = false
		else
			v15 = p14.variant == "cards"
		end
		return v15
	end,
	["crateOffered"] = function(p16) -- name: crateOffered
		-- upvalues: (copy) v_u_65
		if not v_u_65.isCards(p16) then
			return false
		end
		local v17 = p16.cards
		return v17 == nil and true or v17.crate.offered ~= false
	end,
	["wallet"] = function(p18) -- name: wallet
		-- upvalues: (copy) v_u_4, (copy) v_u_11, (copy) v_u_1, (copy) v_u_65
		local v19 = type(p18) ~= "table" and {} or p18
		local function v25(p20) -- name: counts
			-- upvalues: (ref) v_u_4
			local v21 = {}
			if type(p20) == "table" then
				for v22, v23 in p20 do
					if not v_u_4.valid(v22) or (type(v23) ~= "number" or v23 ~= v23) then
						continue
					end
					local v24 = math.floor(v23)
					v21[v22] = math.max(0, v24)
				end
			end
			return v21
		end
		local v26 = {}
		local v27 = v19.pending
		if type(v27) == "table" then
			for _, v28 in v19.pending do
				if type(v28) ~= "table" then
					continue
				end
				local v29 = v28.id
				if type(v29) ~= "string" or not v_u_11[v28.tier] then
					continue
				end
				local v30 = {
					["id"] = v28.id,
					["tier"] = v28.tier,
					["source"] = v28.source == "crate" and "crate" or "match"
				}
				local v31 = v28.at
				v30.at = (type(v31) ~= "number" or v31 ~= v31) and 0 or v31
				local v32 = v28.first
				local v33
				if type(v32) == "boolean" then
					v33 = v28.first
				else
					v33 = nil
				end
				v30.first = v33
				local v34 = v28.played
				local v35
				if type(v34) == "string" and v_u_4.valid(v28.played) then
					v35 = v28.played
				else
					v35 = nil
				end
				v30.played = v35
				table.insert(v26, v30)
			end
		end
		local v36 = v19.crate
		local v37 = type(v36) ~= "table" and {} or v19.crate
		local v38 = v_u_1.products.first
		local v39 = {
			["have"] = v25(v19.have),
			["need"] = v25(v19.need),
			["pending"] = v26
		}
		local v40 = {}
		local v41 = v37.robux
		local v42
		if type(v41) == "number" and v37.robux > 0 then
			v42 = v37.robux
		else
			v42 = v38.robux
		end
		v40.robux = v42
		local v43 = v37.forSale
		local v44
		if type(v43) == "boolean" then
			v44 = v37.forSale
		else
			v44 = v38.productId ~= 0
		end
		v40.forSale = v44
		local v45 = v37.offered
		local v46
		if type(v45) == "boolean" then
			v46 = v37.offered
		else
			v46 = nil
		end
		v40.offered = v46
		v39.crate = v40
		local v47 = v19.opened
		local v48 = (type(v47) ~= "number" or v47 ~= v47) and 0 or v47
		local v49 = math.floor(v48)
		v39.opened = math.max(0, v49)
		local v50 = v19.crates
		local v51
		if type(v50) == "number" and v19.crates == v19.crates then
			local v52 = v19.crates
			local v53 = math.floor(v52)
			v51 = math.max(0, v53)
		else
			v51 = nil
		end
		v39.crates = v51
		local v54 = v19.pityHave
		local v55
		if type(v54) == "table" then
			v55 = v25(v19.pityHave)
		else
			v55 = nil
		end
		v39.pityHave = v55
		v39.limited = v_u_65.readLimited(v19.limited)
		v39.firstCrate = v19.firstCrate == true and true or nil
		v39.firstCommon = v19.firstCommon == true and true or nil
		return v39
	end,
	["readLimited"] = function(p56) -- name: readLimited
		-- upvalues: (copy) v_u_1
		if type(p56) ~= "table" then
			return nil
		end
		local v57 = p56.role
		local v58 = p56.n
		local v59 = p56.of
		local v60 = p56.endsAt
		if type(v57) ~= "string" or (v_u_1.rarity[v57] ~= "LIMITED" or (type(v58) ~= "number" or (type(v59) ~= "number" or (type(v60) ~= "number" or (v58 ~= v58 or (v59 ~= v59 or v59 < 1)))))) then
			return nil
		end
		local v61 = math.floor(v59)
		local v62 = {
			["role"] = v57
		}
		local v63 = math.floor(v58)
		local v64 = v61 - 1
		v62.n = math.clamp(v63, 0, v64)
		v62.of = v61
		v62.endsAt = v60
		return v62
	end
}
local v_u_66 = v_u_65.wallet(nil)
function v_u_65.rarity(p67) -- name: rarity
	-- upvalues: (copy) v_u_1, (copy) v_u_10
	local v68 = v_u_1.rarity[p67]
	return not (v68 and v_u_10[v68]) and "COMMON" or v68
end
local function v_u_74(p69) -- name: rarityRow
	-- upvalues: (copy) v_u_1
	local v70 = v_u_1.ui.rarity
	local v71
	if type(v70) == "table" then
		v71 = v70[p69]
	else
		v71 = nil
	end
	if type(v71) == "table" then
		local v72 = v71.name
		if type(v72) == "string" then
			local v73 = v71.color
			if type(v73) == "string" then
				return v71
			end
		end
	end
	return {
		["name"] = nil,
		["color"] = "#A9B0B8",
		["name"] = p69
	}
end
function v_u_65.rarityName(p75) -- name: rarityName
	-- upvalues: (copy) v_u_74
	return v_u_74(p75).name
end
function v_u_65.rarityColor(p76) -- name: rarityColor
	-- upvalues: (copy) v_u_74
	return v_u_74(p76).color
end
function v_u_65.limitedOf(p77, p78) -- name: limitedOf
	-- upvalues: (copy) v_u_66
	if p77 == nil then
		return nil
	else
		local v79 = (p77.cards or v_u_66).limited
		if v79 and v79.role == p78 then
			return v79
		else
			return nil
		end
	end
end
local function v_u_82(p80, p81) -- name: limitedProgress
	-- upvalues: (copy) v_u_5, (copy) v_u_65, (copy) v_u_13
	if v_u_5.levelOf(p80, p81) == nil then
		return v_u_65.limitedOf(p80, p81) == nil and {
			["id"] = nil,
			["rarity"] = "LIMITED",
			["owned"] = false,
			["level"] = nil,
			["have"] = 0,
			["need"] = 0,
			["share"] = 1,
			["ready"] = false,
			["soon"] = true,
			["max"] = false,
			["count"] = nil,
			["id"] = p81,
			["count"] = v_u_13.found
		} or nil
	else
		return nil
	end
end
function v_u_65.progress(p83, p84) -- name: progress
	-- upvalues: (copy) v_u_5, (copy) v_u_82, (copy) v_u_66, (copy) v_u_9, (copy) v_u_65, (copy) v_u_1, (copy) v_u_8
	local v85
	if v_u_5.limited(p84) then
		v85 = v_u_82(p83, p84)
	else
		v85 = nil
	end
	if v85 then
		return v85
	end
	local v86 = p83.cards or v_u_66
	local v87 = v_u_5.levelOf(p83, p84)
	local v88
	if v87 == nil then
		v88 = false
	else
		v88 = v_u_9 <= v87
	end
	local v89 = v86.have[p84] or 0
	local v90 = v88 or v86.need[p84]
	if not v90 then
		local v91 = v_u_65.rarity(p84)
		if v87 == nil then
			local v92 = v_u_1.unlock[v91]
			v90 = (type(v92) ~= "number" or v92 ~= v92) and 0 or v92
		else
			local v93 = v_u_1.levels[v91]
			if type(v93) == "table" then
				local v94 = v93[v87]
				v90 = (type(v94) ~= "number" or v94 ~= v94) and 0 or v94
			else
				v90 = 0
			end
		end
	end
	local v95 = v87 ~= nil and not v88
	if v95 then
		if v90 > 0 then
			v95 = v90 <= v89
		else
			v95 = false
		end
	end
	local v96
	if v88 then
		v96 = 1
	elseif v90 > 0 then
		local v97 = v89 / v90
		v96 = math.clamp(v97, 0, 1)
	else
		v96 = 0
	end
	local v98
	if v88 then
		v98 = v_u_8.picker.max
	else
		v98 = v_u_5.fill(v_u_8.picker.count, {
			["N"] = v_u_5.number(v89),
			["M"] = v_u_5.number(v90)
		})
	end
	return {
		["id"] = nil,
		["rarity"] = nil,
		["owned"] = nil,
		["level"] = nil,
		["have"] = nil,
		["need"] = nil,
		["share"] = nil,
		["ready"] = false,
		["soon"] = nil,
		["max"] = nil,
		["count"] = nil,
		["id"] = p84,
		["rarity"] = v_u_65.rarity(p84),
		["owned"] = v87 ~= nil,
		["level"] = v87,
		["have"] = v89,
		["need"] = v90,
		["share"] = v96,
		["soon"] = v95,
		["max"] = v88,
		["count"] = v98
	}
end
function v_u_65.card(p99, p100) -- name: card
	-- upvalues: (copy) v_u_5, (copy) v_u_65
	local v101 = table.clone(v_u_5.card(p99, p100))
	local v102 = v_u_65.progress(p99, p100)
	local v103 = v102.owned
	if v103 then
		v103 = v_u_5.equipped(p99) == p100
	end
	v101.state = v103 and "equipped" or (v102.owned and "owned" or "locked")
	v101.chip = v102.count
	v101.coin = false
	v101.robuxOnly = false
	v101.playable = false
	v101.owned = v102.owned
	v101.pips = v102.level or 0
	return v101, {
		["rarity"] = v102.rarity,
		["name"] = v_u_65.rarityName(v102.rarity),
		["color"] = v_u_65.rarityColor(v102.rarity),
		["progress"] = v102
	}
end
function v_u_65.order(p104, p105) -- name: order
	-- upvalues: (copy) v_u_12, (copy) v_u_4, (copy) v_u_5, (copy) v_u_10, (copy) v_u_65
	local v106 = {}
	for _, v107 in { true, false } do
		for v108 = 1, #v_u_12 do
			for _, v109 in v_u_4.list do
				if v_u_5.levelOf(p104, v109.id) ~= nil ~= v107 or (v_u_10[v_u_65.rarity(v109.id)] ~= v108 or not v_u_5.shown(p104, v109.id, p105)) then
					continue
				end
				local v110 = v109.id
				table.insert(v106, v110)
			end
		end
	end
	return v106
end
function v_u_65.owns(p111, p112) -- name: owns
	-- upvalues: (copy) v_u_5, (copy) v_u_8
	local v113 = v_u_5.shownIds(p111, p112)
	local v114 = 0
	for _, v115 in v113 do
		if v_u_5.levelOf(p111, v115) == nil then
			continue
		end
		v114 = v114 + 1
	end
	if v114 == 0 then
		return v_u_8.picker.first
	else
		return v_u_5.fill(v_u_8.picker.owns, {
			["N"] = v114,
			["OF"] = #v113
		})
	end
end
function v_u_65.actions(p116, p117, p118) -- name: actions
	-- upvalues: (copy) v_u_4, (copy) v_u_65, (copy) v_u_8, (copy) v_u_5, (copy) v_u_2, (copy) v_u_82
	local v119 = v_u_4.def(p117)
	local v120 = ("DeckText.actions: unknown class %*"):format(p117)
	assert(v119, v120)
	local v121 = p118 == true and true or p116.locked
	local v122 = not v121
	if v122 then
		v122 = not p116.busy
	end
	local v123 = v_u_65.progress(p116, p117)
	local v124 = {}
	local v125 = v_u_8.detail
	local v126 = v_u_65.crateOffered(p116) and {
		["kind"] = "coins",
		["label"] = nil,
		["enabled"] = nil,
		["coin"] = false,
		["primary"] = false,
		["to"] = nil,
		["label"] = v125.crate,
		["enabled"] = v122
	} or nil
	local v127 = v_u_5.fill
	local v128 = v125.need
	local v129 = {}
	local v130 = v_u_5.number
	local v131 = v123.need - v123.have
	v129.N = v130((math.max(0, v131)))
	local v132 = v127(v128, v129)
	if v123.owned then
		if v_u_5.equipped(p116) == p117 then
			local v133 = {
				["kind"] = "equip",
				["label"] = nil,
				["enabled"] = false,
				["coin"] = false,
				["primary"] = false,
				["to"] = nil,
				["label"] = v_u_2.text.detail.equipped
			}
			table.insert(v124, v133)
		else
			local v134 = {
				["kind"] = "equip",
				["label"] = nil,
				["enabled"] = nil,
				["coin"] = false,
				["primary"] = false,
				["to"] = nil,
				["label"] = v_u_2.text.detail.equip,
				["enabled"] = not v121
			}
			table.insert(v124, v134)
		end
		if v123.max then
			local v135 = {
				["kind"] = "level",
				["label"] = nil,
				["enabled"] = false,
				["coin"] = false,
				["primary"] = false,
				["to"] = nil,
				["label"] = v125.maxLevel
			}
			table.insert(v124, v135)
			if v126 then
				table.insert(v124, v126)
				return v124
			end
		elseif v123.soon then
			local v136 = {
				["kind"] = "level",
				["label"] = nil,
				["enabled"] = false,
				["coin"] = false,
				["primary"] = false,
				["to"] = nil,
				["label"] = v125.soon,
				["to"] = v123.level + 1
			}
			table.insert(v124, v136)
			if v126 then
				table.insert(v124, v126)
				return v124
			end
		else
			local v137 = {
				["kind"] = "level",
				["label"] = nil,
				["enabled"] = false,
				["coin"] = false,
				["primary"] = false,
				["to"] = nil,
				["label"] = v132,
				["to"] = v123.level + 1
			}
			table.insert(v124, v137)
			if v126 then
				table.insert(v124, v126)
			end
		end
		return v124
	end
	local v138
	if v_u_5.limited(p117) then
		v138 = v_u_82(p116, p117)
	else
		v138 = nil
	end
	if v138 then
		v132 = v123.count
	end
	table.insert(v124, {
		["kind"] = "level",
		["label"] = nil,
		["enabled"] = false,
		["coin"] = false,
		["primary"] = false,
		["to"] = nil,
		["label"] = v132
	})
	if v_u_5.offered(p116, p117) then
		for _, v139 in v_u_5.actions(p116, p117, p118) do
			if v139.kind ~= "robux" then
				continue
			end
			table.insert(v124, v139)
		end
	end
	if v126 then
		table.insert(v124, v126)
	end
	return v124
end
function v_u_65.bar(p140, p141) -- name: bar
	-- upvalues: (copy) v_u_65, (copy) v_u_8, (copy) v_u_5, (copy) v_u_82, (copy) v_u_13
	local v142 = v_u_65.progress(p140, p141)
	local v143 = v_u_8.detail
	local v144
	if v_u_5.limited(p141) then
		v144 = v_u_82(p140, p141)
	else
		v144 = nil
	end
	if v144 then
		return v_u_13.foundLong
	end
	if v142.max then
		return v143.maxLevel
	end
	local v145 = {
		["N"] = v_u_5.number(v142.have),
		["M"] = v_u_5.number(v142.need)
	}
	if v142.level == nil then
		return v_u_5.fill(v143.unlock, v145)
	end
	v145.L = v142.level + 1
	return v_u_5.fill(v143.level, v145)
end
function v_u_65.short(p146, p147) -- name: short
	-- upvalues: (copy) v_u_65, (copy) v_u_5, (copy) v_u_82, (copy) v_u_8
	local v148 = v_u_65.progress(p146, p147)
	local v149
	if v_u_5.limited(p147) then
		v149 = v_u_82(p146, p147)
	else
		v149 = nil
	end
	if v149 then
		return v148.count
	elseif v148.max then
		return v_u_8.detail.maxLevel
	else
		return v_u_5.fill(v_u_8.detail.short, {
			["N"] = v_u_5.number(v148.have),
			["M"] = v_u_5.number(v148.need)
		})
	end
end
function v_u_65.ladder(p150, p151) -- name: ladder
	-- upvalues: (copy) v_u_5
	local v152 = v_u_5.ladder(p150, p151)
	for _, v153 in v152 do
		v153.cost = nil
	end
	return v152
end
function v_u_65.panel(p154, p155, p156) -- name: panel
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_8, (copy) v_u_65, (copy) v_u_82
	local v157 = p155 or v_u_5.equipped(p154)
	if v157 == "" then
		v157 = v_u_4.base
	end
	local v158 = v_u_4.def(v157)
	local v159 = ("DeckText.panel: unknown class %*"):format(v157)
	assert(v158, v159)
	local v160 = table.clone(v_u_5.panel(p154, v158.id, p156))
	local v161 = v_u_8.panel
	local v162 = v_u_65.progress(p154, v158.id)
	local v163 = {
		["NAME"] = v158.name,
		["N"] = v162.level or 1,
		["M"] = (v162.level or 1) + 1,
		["RARITY"] = v_u_65.rarityName(v162.rarity)
	}
	v160.key = nil
	v160.have = v162.have
	local v164
	if v162.max then
		v164 = nil
	else
		v164 = v162.need
	end
	v160.need = v164
	v160.share = v162.share
	if v162.max then
		v160.state = "max"
		v160.title = v_u_5.fill(v_u_5.levelText(v161.max, v158.id), v163)
		v160.progress = v161.maxLevel
	elseif v162.owned then
		v160.state = "level"
		v160.title = v_u_5.fill(v161.level, v163)
		v160.progress = v_u_5.fill(v161.progress, {
			["N"] = v_u_5.number(v162.have),
			["M"] = v_u_5.number(v162.need)
		})
	else
		v160.state = "unlock"
		v160.level = 1
		v160.title = v_u_5.fill(v161.locked, v163)
		local v165 = v158.id
		local v166
		if v_u_5.limited(v165) then
			v166 = v_u_82(p154, v165)
		else
			v166 = nil
		end
		local v167
		if v166 then
			v167 = v162.count
		else
			v167 = v_u_5.fill(v161.progress, {
				["N"] = v_u_5.number(v162.have),
				["M"] = v_u_5.number(v162.need)
			})
		end
		v160.progress = v167
	end
	v160.ready = false
	return v160
end
function v_u_65.pitch(p168, p169, p170) -- name: pitch
	-- upvalues: (copy) v_u_5, (copy) v_u_8, (copy) v_u_65, (copy) v_u_66, (copy) v_u_82
	local v171 = table.clone(v_u_5.pitch(p168, p169, p170))
	local v172 = v_u_8.pitch
	local v173 = p170 ~= true and not p168.locked and true or false
	if v173 then
		v173 = not p168.busy
	end
	local v174 = v_u_65.progress(p168, v171.id)
	local v175 = (p168.cards or v_u_66).crate
	local v176 = v171.id
	local v177
	if v_u_5.limited(v176) then
		v177 = v_u_82(p168, v176)
	else
		v177 = nil
	end
	local v178
	if v177 then
		v178 = v174.count
	elseif v174.max then
		v178 = v_u_5.fill(v172.max, {
			["L"] = v174.level
		})
	elseif v174.owned then
		v178 = v_u_5.fill(v172.level, {
			["L"] = v174.level,
			["N"] = v_u_5.number(v174.have),
			["M"] = v_u_5.number(v174.need)
		})
	else
		v178 = v_u_5.fill(v172.toward, {
			["N"] = v_u_5.number(v174.have),
			["M"] = v_u_5.number(v174.need)
		})
	end
	v171.state = v174.owned and "own" or "buy"
	local v179 = v_u_5.limited(v171.id) and not v174.owned
	if v179 then
		v179 = v_u_65.limitedOf(p168, v171.id) == nil
	end
	v171.key = v175.forSale and (v_u_65.crateOffered(p168) and not v179) and {
		["kind"] = "crate",
		["label"] = nil,
		["caption"] = nil,
		["enabled"] = nil,
		["label"] = v_u_5.fill(v172.crate, {
			["N"] = v_u_5.number(v175.robux)
		}),
		["caption"] = v178,
		["enabled"] = v173
	} or nil
	local v180 = v174.owned
	if v180 then
		v180 = v171.key == nil
	end
	v171.yours = v180
	return v171
end
function v_u_65.chip(p181) -- name: chip
	-- upvalues: (copy) v_u_66, (copy) v_u_8
	local v182 = (p181.cards or v_u_66).crate
	return {
		["label"] = v_u_8.chip.label,
		["robux"] = v182.robux,
		["forSale"] = v182.forSale
	}
end
function v_u_65.percent(p183) -- name: percent
	if p183 >= 1 then
		return "100"
	end
	if p183 <= 0 then
		return "0"
	end
	local v184 = p183 * 100 + 0.5
	local v185 = math.floor(v184)
	return v185 < 1 and "<1" or (v185 >= 100 and ">99" or tostring(v185))
end
function v_u_65.crate(p186) -- name: crate
	-- upvalues: (copy) v_u_8, (copy) v_u_66, (copy) v_u_1, (copy) v_u_5
	local v187 = v_u_8.crate
	local v188
	if p186 then
		v188 = p186.cards or v_u_66
	else
		v188 = v_u_66
	end
	local v189 = v_u_1.products.first
	local v190 = v_u_1.products.again
	local v191 = v188.crate.robux
	local v192 = v_u_1.crate
	local v193 = (type(v192) ~= "table" and {} or v_u_1.crate).cards
	local v194 = (type(v193) ~= "number" or v193 ~= v193) and 0 or v193
	return {
		["title"] = v187.title,
		["price"] = v_u_5.fill(v187.buy, {
			["N"] = v_u_5.number(v191)
		}),
		["robux"] = v191,
		["forSale"] = v188.crate.forSale,
		["note"] = v191 > v189.robux and "" or v_u_5.fill(v187.first, {
			["N"] = v_u_5.number(v190.robux)
		}),
		["headline"] = v194 <= 0 and "" or v_u_5.fill(v187.headline, {
			["N"] = v_u_5.number(v194)
		})
	}
end
function v_u_65.limitedBar(p195) -- name: limitedBar
	-- upvalues: (copy) v_u_65, (copy) v_u_66
	if p195 == nil or not v_u_65.isCards(p195) then
		return nil
	else
		return v_u_65.limitedWords((p195.cards or v_u_66).limited)
	end
end
function v_u_65.limitedWords(p196) -- name: limitedWords
	-- upvalues: (copy) v_u_5, (copy) v_u_13
	if p196 == nil then
		return nil
	end
	local v197 = v_u_5.name(p196.role)
	local v198 = p196.n >= p196.of - 1
	local v199 = {
		["role"] = p196.role
	}
	local v200
	if v198 then
		v200 = v_u_5.fill(v_u_13.barNext, {
			["NAME"] = v197
		})
	else
		v200 = v_u_5.fill(v_u_13.bar, {
			["NAME"] = v197,
			["N"] = p196.n,
			["M"] = p196.of
		})
	end
	v199.words = v200
	local v201 = p196.n
	local v202 = p196.of
	local v203 = v201 / math.max(1, v202)
	v199.share = math.clamp(v203, 0, 1)
	v199.next = v198
	return v199
end
function v_u_65.endsAt(p204, p205) -- name: endsAt
	-- upvalues: (copy) v_u_65, (copy) v_u_1
	local v206 = v_u_65.limitedOf(p204, p205)
	if v206 then
		return v206.endsAt
	end
	local v207 = v_u_1.limited[p205]
	if v207 then
		local v208 = v207.endsAt
		if type(v208) == "number" then
			return v207.endsAt
		end
	end
	return nil
end
function v_u_65.timeLeft(p209, p210) -- name: timeLeft
	-- upvalues: (copy) v_u_6, (copy) v_u_5, (copy) v_u_13
	local v211 = v_u_6.left(p209, p210)
	local v212 = v_u_6.parts(v211)
	local v213 = {
		["D"] = v212[1],
		["H"] = v_u_6.figure(v212[2]),
		["M"] = v_u_6.figure(v212[3]),
		["S"] = v_u_6.figure(v212[4])
	}
	local v214 = v_u_5.fill
	local v215
	if v212[1] > 0 then
		v215 = v_u_13.days
	else
		v215 = v_u_13.hours
	end
	return v214(v215, v213)
end
function v_u_65.endsIn(p216, p217, p218) -- name: endsIn
	-- upvalues: (copy) v_u_5, (copy) v_u_13, (copy) v_u_65
	local v219 = v_u_5.fill
	local v220
	if p218 then
		v220 = v_u_13.endsShort
	else
		v220 = v_u_13.ends
	end
	return v219(v220, {
		["T"] = v_u_65.timeLeft(p216, p217)
	})
end
function v_u_65.reason(p221, p222) -- name: reason
	-- upvalues: (copy) v_u_7, (copy) v_u_5
	return v_u_7.reasons[p221 or ""] or v_u_5.reason(p221, p222)
end
function v_u_65.leveled(p223) -- name: leveled
	-- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_5
	if type(p223) == "table" then
		local v224 = v_u_7.toasts
		local v225 = p223.reason == "rules" and {
			["text"] = v224.rules.text,
			["sub"] = v224.rules.sub
		} or nil
		local v226 = {}
		local v227 = {}
		local v228 = {}
		local v229 = p223.gains
		if type(v229) == "table" then
			for _, v230 in p223.gains do
				if type(v230) ~= "table" or not v_u_4.valid(v230.role) then
					continue
				end
				local v231 = v230.to
				if type(v231) ~= "number" then
					continue
				end
				local v232 = v230.role
				if v227[v232] == nil then
					table.insert(v226, v232)
				end
				local v233 = v227[v232] or 0
				local v234 = v230.to
				v227[v232] = math.max(v233, v234)
				if v230.from ~= 0 then
					continue
				end
				v228[v232] = true
			end
		end
		if #v226 == 0 then
			return v225, nil
		elseif #v226 > 1 then
			return v225, {
				["text"] = v224.levels.text,
				["sub"] = v_u_5.fill(v224.levels.sub, {
					["N"] = #v226
				})
			}
		else
			local v235 = v226[1]
			local v236 = {
				["NAME"] = v_u_5.name(v235),
				["L"] = v227[v235]
			}
			if v228[v235] then
				return v225, {
					["text"] = v224.unlocked.text,
					["sub"] = v_u_5.fill(v224.unlocked.sub, v236)
				}
			else
				return v225, {
					["text"] = v224.level.text,
					["sub"] = v_u_5.fill(v224.level.sub, v236)
				}
			end
		end
	else
		return nil, nil
	end
end
return v_u_65