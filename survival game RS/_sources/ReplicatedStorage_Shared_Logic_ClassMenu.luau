local v_u_1 = require("../Config/RolesUi")
local v_u_2 = require("./DeckText")
local v_u_3 = require("./Economy")
local v4 = require("../Config/Economy")
local v_u_5 = require("../Config/Roles")
local v_u_6 = require("./RolesText")
local v_u_7 = v_u_1.menu
local v_u_8 = v_u_7.text
local v_u_9 = v_u_1.deck.text.limited
local v_u_10 = v_u_1.deck.text.crate
local v_u_11 = v4.level.max
local v_u_12 = v_u_5.startLevel
local v_u_13 = v_u_1.colors.coin
local v_u_39 = {
	["order"] = function(p14, p15) -- name: order
		-- upvalues: (copy) v_u_7, (copy) v_u_5, (copy) v_u_2, (copy) v_u_6
		local v16 = {}
		local v17 = {}
		for _, v18 in v_u_7.order do
			for _, v19 in v_u_5.list do
				if v16[v19.id] or (v_u_2.rarity(v19.id) ~= v18 or not v_u_6.shown(p14, v19.id, p15)) then
					continue
				end
				v16[v19.id] = true
				local v20 = v19.id
				table.insert(v17, v20)
			end
		end
		for _, v21 in v_u_5.list do
			if v16[v21.id] or not v_u_6.shown(p14, v21.id, p15) then
				continue
			end
			local v22 = v21.id
			table.insert(v17, v22)
		end
		return v17
	end,
	["crateWords"] = function(p23, p24) -- name: crateWords
		-- upvalues: (copy) v_u_10
		if not p24 then
			return p23
		end
		local v25 = table.clone(p23)
		v25.price = v_u_10.free
		v25.note = v_u_10.freeNote
		v25.forSale = true
		return v25
	end,
	["about"] = function(p26) -- name: about
		-- upvalues: (copy) v_u_7, (copy) v_u_5
		local v27 = v_u_7.about[p26]
		if v27 then
			return v27
		end
		local v28 = v_u_5.def(p26)
		return not v28 and "" or v28.line
	end,
	["ends"] = function(p29, p30) -- name: ends
		-- upvalues: (copy) v_u_6, (copy) v_u_2
		if v_u_6.limited(p30) and v_u_6.levelOf(p29, p30) == nil then
			return v_u_2.endsAt(p29, p30)
		else
			return nil
		end
	end,
	["next"] = function(p31, p32, p33) -- name: next
		-- upvalues: (copy) v_u_39, (copy) v_u_2, (copy) v_u_6, (copy) v_u_12, (copy) v_u_11, (copy) v_u_8
		local v34 = v_u_39.ends(p31, p32)
		if v34 and p33 then
			return v_u_2.endsIn(v34, p33), false
		end
		local v35 = v_u_6.levelOf(p31, p32)
		local v36
		if v35 == nil then
			v36 = v_u_2.isCards(p31) and 1 or v_u_12
		elseif v_u_11 <= v35 then
			v36 = nil
		else
			v36 = v35 + 1
		end
		if v36 == nil then
			return v_u_8.top, false
		end
		local v37 = v_u_6.ladder(p31, p32)[v36]
		if v37 == nil then
			return v_u_8.top, false
		end
		local v38 = v37.unlockText
		return v_u_6.fill(v_u_8.next, {
			["N"] = v36,
			["WHAT"] = v38 or (v37.more or v37.text)
		}), v38 ~= nil
	end
}
local function v_u_50(p40, p41, p42) -- name: cardsBar
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_8, (copy) v_u_6
	local v43 = v_u_2.progress(p40, p41)
	local v44
	if v43.soon and not v43.owned then
		if p42 then
			v44 = v_u_2.bar(p40, p41)
		else
			v44 = v43.count
		end
	elseif p42 then
		if v43.soon then
			v44 = v_u_1.deck.text.detail.soon
		else
			v44 = v_u_2.bar(p40, p41)
		end
	elseif v43.max then
		v44 = v_u_8.max
	else
		local v45 = {}
		local v46 = v43.have
		v45.N = v_u_6.number((math.max(0, v46)))
		local v47 = v43.need
		v45.M = v_u_6.number((math.max(0, v47)))
		local v48 = v_u_6.fill
		local v49
		if v43.owned then
			v49 = v_u_8.cards
		else
			v49 = v_u_8.cardsLocked
		end
		v44 = v48(v49, v45)
	end
	return {
		["share"] = nil,
		["words"] = nil,
		["color"] = nil,
		["ready"] = false,
		["full"] = nil,
		["coin"] = false,
		["price"] = false,
		["limited"] = nil,
		["share"] = v43.share,
		["words"] = v44,
		["color"] = v_u_2.rarityColor(v43.rarity),
		["full"] = v43.max or v43.soon,
		["limited"] = v43.rarity == "LIMITED" and true or nil
	}
end
local function v_u_61(p51, p52, p53) -- name: robuxBar
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_2, (copy) v_u_1
	local v54 = v_u_6.price(p51, p52).robux or 0
	local v55 = v_u_6.number((math.max(0, v54)))
	local v56 = v_u_6.limited(p52)
	local v57 = {
		["share"] = 1,
		["words"] = nil,
		["color"] = nil,
		["ready"] = false,
		["full"] = true,
		["coin"] = false,
		["price"] = true,
		["limited"] = nil
	}
	local v58 = v_u_6.fill
	local v59
	if p53 then
		if v56 then
			v59 = v_u_8.pass
		else
			v59 = v_u_8.premium
		end
	else
		v59 = v_u_8.robux
	end
	v57.words = v58(v59, {
		["N"] = v55
	})
	local v60
	if v56 then
		v60 = v_u_2.rarityColor("LIMITED")
	else
		v60 = v_u_1.premium.gold
	end
	v57.color = v60
	v57.limited = v56 and true or nil
	return v57
end
local function v_u_84(p62, p63, p64) -- name: coinsBar
	-- upvalues: (copy) v_u_6, (copy) v_u_13, (copy) v_u_11, (copy) v_u_8, (copy) v_u_3, (copy) v_u_61
	local v65 = v_u_6.price(p62, p63)
	local v66 = v65.level
	local v67 = p62.coins
	local v68 = math.floor(v67)
	local v69 = math.max(0, v68)
	if v66 then
		if v_u_11 <= v66 then
			return {
				["share"] = 1,
				["words"] = nil,
				["color"] = nil,
				["ready"] = false,
				["full"] = true,
				["coin"] = false,
				["price"] = false,
				["words"] = v_u_8.max,
				["color"] = v_u_13
			}
		end
		local v70 = v_u_3.levelCost(v66 + 1)
		local v71 = v70 <= v69
		local v72 = math.min(v69, v70)
		if p64 then
			local v73 = v_u_6.fill(v_u_8.coinsTo, {
				["N"] = v_u_6.number((math.max(0, v72))),
				["M"] = v_u_6.number((math.max(0, v70))),
				["L"] = v66 + 1
			})
			local v74 = v72 / math.max(v70, 1)
			return {
				["share"] = nil,
				["words"] = nil,
				["color"] = nil,
				["ready"] = nil,
				["full"] = false,
				["coin"] = true,
				["price"] = false,
				["share"] = math.clamp(v74, 0, 1),
				["words"] = v73,
				["color"] = v_u_13,
				["ready"] = v71
			}
		end
		if v71 then
			return {
				["share"] = 1,
				["words"] = nil,
				["color"] = nil,
				["ready"] = true,
				["full"] = false,
				["coin"] = false,
				["price"] = false,
				["words"] = v_u_8.levelUp,
				["color"] = v_u_13
			}
		end
		local v75 = v_u_6.fill(v_u_8.coins, {
			["N"] = v_u_6.number((math.max(0, v69))),
			["M"] = v_u_6.number((math.max(0, v70)))
		})
		local v76 = v69 / v70
		return {
			["share"] = nil,
			["words"] = nil,
			["color"] = nil,
			["ready"] = false,
			["full"] = false,
			["coin"] = true,
			["price"] = false,
			["share"] = math.clamp(v76, 0, 1),
			["words"] = v75,
			["color"] = v_u_13
		}
	else
		local v77 = v65.coins
		if not v77 then
			return v_u_61(p62, p63, p64)
		end
		local v78 = v77 <= v69
		local v79 = math.min(v69, v77)
		if p64 then
			local v80 = v_u_6.fill(v_u_8.coinsUnlock, {
				["N"] = v_u_6.number((math.max(0, v79))),
				["M"] = v_u_6.number((math.max(0, v77)))
			})
			local v81 = v79 / math.max(v77, 1)
			return {
				["share"] = nil,
				["words"] = nil,
				["color"] = nil,
				["ready"] = nil,
				["full"] = false,
				["coin"] = true,
				["price"] = false,
				["share"] = math.clamp(v81, 0, 1),
				["words"] = v80,
				["color"] = v_u_13,
				["ready"] = v78
			}
		end
		if v78 then
			return {
				["share"] = 1,
				["words"] = nil,
				["color"] = nil,
				["ready"] = true,
				["full"] = false,
				["coin"] = false,
				["price"] = false,
				["words"] = v_u_8.unlock,
				["color"] = v_u_13
			}
		end
		local v82 = v_u_6.fill(v_u_8.coins, {
			["N"] = v_u_6.number((math.max(0, v69))),
			["M"] = v_u_6.number((math.max(0, v77)))
		})
		local v83 = v69 / v77
		return {
			["share"] = nil,
			["words"] = nil,
			["color"] = nil,
			["ready"] = false,
			["full"] = false,
			["coin"] = true,
			["price"] = false,
			["share"] = math.clamp(v83, 0, 1),
			["words"] = v82,
			["color"] = v_u_13
		}
	end
end
local function v_u_88(p85, p86, p87) -- name: barOf
	-- upvalues: (copy) v_u_6, (copy) v_u_61, (copy) v_u_2, (copy) v_u_50, (copy) v_u_84
	if v_u_6.offered(p85, p86) and v_u_6.levelOf(p85, p86) == nil then
		return v_u_61(p85, p86, p87)
	elseif v_u_2.isCards(p85) then
		return v_u_50(p85, p86, p87)
	else
		return v_u_84(p85, p86, p87)
	end
end
function v_u_39.tile(p89, p90, p91) -- name: tile
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_2, (copy) v_u_39, (copy) v_u_8, (copy) v_u_88
	local v92 = v_u_5.def(p90)
	local v93 = ("ClassMenu.tile: unknown class %*"):format(p90)
	assert(v92, v93)
	local v94 = v_u_6.levelOf(p89, p90)
	local v95 = v94 ~= nil
	local v96
	if v95 then
		v96 = v_u_6.equipped(p89) == p90
	else
		v96 = v95
	end
	local v97 = v_u_2.rarity(p90)
	local v98 = v96 and "equipped" or (v95 and "owned" or "locked")
	local v99
	if p91 then
		v99 = v_u_39.ends(p89, p90)
	else
		v99 = nil
	end
	local v100 = {
		["id"] = p90,
		["name"] = v92.name,
		["icon"] = v92.icon,
		["art"] = v92.art,
		["rarity"] = v97,
		["color"] = v_u_2.rarityColor(v97),
		["premium"] = v92.premium == true,
		["state"] = v98,
		["owned"] = v95,
		["equipped"] = v96,
		["locked"] = not v95,
		["level"] = v94
	}
	local v101
	if v94 then
		v101 = v_u_6.fill(v_u_8.level, {
			["N"] = v94
		})
	elseif v99 and p91 then
		v101 = v_u_2.endsIn(v99, p91, true)
	else
		v101 = v_u_8.locked
	end
	v100.sub = v101
	v100.ends = v99
	v100.bar = v_u_88(p89, p90, false)
	local v102 = v95 and not v96
	if v102 then
		v102 = not v_u_2.isCards(p89)
	end
	v100.playable = v102
	return v100
end
function v_u_39.actions(p103, p104, p105) -- name: actions
	-- upvalues: (copy) v_u_2, (copy) v_u_6
	local v106
	if v_u_2.isCards(p103) then
		v106 = v_u_2.actions(p103, p104, p105)
	else
		v106 = v_u_6.actions(p103, p104, p105)
	end
	local v107 = {}
	for _, v108 in v106 do
		if v108.kind == "level" and not v108.primary then
			continue
		end
		table.insert(v107, v108)
	end
	return v107
end
function v_u_39.detail(p109, p110, p111, p112) -- name: detail
	-- upvalues: (copy) v_u_39, (copy) v_u_6, (copy) v_u_11, (copy) v_u_2, (copy) v_u_9, (copy) v_u_8, (copy) v_u_88
	local v113 = v_u_39.tile(p109, p110)
	local v114, v115 = v_u_39.next(p109, p110, p112)
	local v116 = v_u_6.limited(p110)
	if v116 then
		v116 = v113.level == nil
	end
	local v117
	if v113.level == nil then
		v117 = false
	else
		v117 = v_u_11 <= v113.level
	end
	local v118 = {
		["id"] = p110,
		["name"] = v113.name,
		["icon"] = v113.icon,
		["art"] = v113.art,
		["rarity"] = v113.rarity,
		["rarityName"] = v_u_2.rarityName(v113.rarity),
		["color"] = v113.color,
		["premium"] = v113.premium,
		["cards"] = v_u_2.isCards(p109),
		["owned"] = v113.owned,
		["equipped"] = v113.equipped,
		["locked"] = v113.locked,
		["level"] = v113.level,
		["sub"] = v113.sub,
		["about"] = v_u_39.about(p110)
	}
	local v119
	if v117 then
		v119 = nil
	elseif v116 and v_u_6.offered(p109, p110) then
		v119 = v_u_9.passCaption
	elseif v116 then
		v119 = v_u_9.caption
	else
		v119 = v_u_8.caption
	end
	v118.caption = v119
	v118.bar = v_u_88(p109, p110, true)
	v118.next = v114
	v118.nextSpecial = v115
	local v120
	if p112 then
		v120 = v_u_39.ends(p109, p110)
	else
		v120 = nil
	end
	v118.ends = v120
	v118.keys = v_u_39.actions(p109, p110, p111)
	return v118
end
return v_u_39