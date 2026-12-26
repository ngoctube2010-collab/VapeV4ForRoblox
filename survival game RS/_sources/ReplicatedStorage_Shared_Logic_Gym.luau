local v_u_1 = require("../Config/Cards")
local v_u_2 = require("./Cards")
local v3 = require("../Config/Economy")
local v4 = require("../Config/Gym")
local v5 = require("../Config/Profile")
local v_u_6 = require("../Config/Roles")
require("./Rng")
local v_u_7 = {}
local v_u_8 = v4.pay
local v_u_9 = v3.level.max
local v_u_10 = v_u_8.mark .. "."
local v_u_11 = v_u_8.coinKey
function v_u_7.dayOf(p12) -- name: dayOf
	local v13 = p12 / 86400
	return math.floor(v13)
end
function v_u_7.cycleS(p14) -- name: cycleS
	local v15 = p14.pace
	return v15.aliveS + v15.overheadS + v15.afterS
end
function v_u_7.perSecond(p16, p17) -- name: perSecond
	-- upvalues: (copy) v_u_7
	local v18
	if p17 == "cards" then
		v18 = p16.pace.cardsPerMatch
	else
		v18 = p16.pace.coinsPerMatch
	end
	return v18 / v_u_7.cycleS(p16)
end
function v_u_7.new(p19, p20, p21) -- name: new
	-- upvalues: (copy) v_u_7
	local v22 = v_u_7.dayOf(p21)
	local v23
	if p20 and p20.day == v22 then
		local v24 = p20.used
		local v25 = p19.boost.seconds
		v23 = math.clamp(v24, 0, v25)
	else
		v23 = 0
	end
	return {
		["rules"] = nil,
		["day"] = nil,
		["used"] = nil,
		["owed"] = 0,
		["arm"] = nil,
		["cardSerial"] = nil,
		["coinSerial"] = 0,
		["rules"] = p19,
		["day"] = v22,
		["used"] = v23,
		["cardSerial"] = not p20 and 0 or p20.serial
	}
end
function v_u_7.boosted(p26, p27) -- name: boosted
	-- upvalues: (copy) v_u_7
	local v28 = v_u_7.dayOf(p27)
	if p26.day < v28 then
		p26.day = v28
		p26.used = 0
	end
	return p26.used < p26.rules.boost.seconds
end
function v_u_7.step(p29, p30, p31, p32, p33) -- name: step
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	local v34 = v_u_7.dayOf(p32)
	if p29.day < v34 then
		p29.day = v34
		p29.used = 0
	end
	if p29.arm ~= p30 then
		p29.arm = p30
		p29.owed = 0
	end
	local v35
	if type(p31) == "number" and (p31 == p31 and p31 ~= (1 / 0)) then
		v35 = p31 ~= (-1 / 0)
	else
		v35 = false
	end
	if not v35 or p31 <= 0 then
		return 0
	end
	local v36 = p29.rules
	local v37 = v_u_8.maxStepS
	local v38 = math.min(p31, v37)
	local v39 = v36.boost.seconds - p29.used
	local v40 = math.clamp(v39, 0, v38)
	p29.used = p29.used + v40
	local v41 = v_u_7.perSecond(v36, p30)
	local v42
	if p33 == nil then
		v42 = 1
	else
		local v43
		if type(p33) == "number" and (p33 == p33 and p33 ~= (1 / 0)) then
			v43 = p33 ~= (-1 / 0)
		else
			v43 = false
		end
		v42 = not v43 and 1 or math.clamp(p33, 0, 8)
	end
	local v44 = v41 * v42
	p29.owed = p29.owed + v44 * (v40 * v36.boost.mult + (v38 - v40) * v36.after.mult)
	local v45 = p30 ~= "coins" and 1 or v_u_8.coinStep
	local v46 = p29.owed / v45 + 1e-9
	local v47 = math.floor(v46) * v45
	if v47 > 0 then
		local v48 = p29.owed - v47
		p29.owed = math.max(0, v48)
	end
	return v47
end
function v_u_7.progress(p49) -- name: progress
	-- upvalues: (copy) v_u_8
	local v50 = p49.arm ~= "coins" and 1 or v_u_8.coinStep
	local v51 = p49.owed
	local v52
	if type(v51) == "number" and (v51 == v51 and v51 ~= (1 / 0)) then
		v52 = v51 ~= (-1 / 0)
	else
		v52 = false
	end
	if not v52 or v51 <= 0 then
		return 0
	end
	local v53 = v51 / v50
	return math.clamp(v53, 0, 1)
end
function v_u_7.pace(p54, p55, p56, p57) -- name: pace
	-- upvalues: (copy) v_u_7, (copy) v_u_8
	local v58 = v_u_7.dayOf(p56)
	if p54.day < v58 then
		p54.day = v58
		p54.used = 0
	end
	local v59 = p55 ~= "coins" and 1 or v_u_8.coinStep
	if p54.arm == p55 then
		local v60 = p54.owed
		local v61
		if type(v60) == "number" and (v60 == v60 and v60 ~= (1 / 0)) then
			v61 = v60 ~= (-1 / 0)
		else
			v61 = false
		end
		if v61 and p54.owed >= v59 - 1e-9 then
			return 0
		end
	end
	local v62 = p54.rules
	local v63
	if p57 == nil then
		v63 = 1
	else
		local v64
		if type(p57) == "number" and (p57 == p57 and p57 ~= (1 / 0)) then
			v64 = p57 ~= (-1 / 0)
		else
			v64 = false
		end
		v63 = not v64 and 1 or math.clamp(p57, 0, 8)
	end
	local v65
	if p54.used < v62.boost.seconds then
		v65 = v62.boost.mult
	else
		v65 = v62.after.mult
	end
	return v_u_7.perSecond(v62, p55) * v65 * v63 / v59
end
local v_u_66 = v_u_1.rarity
local v_u_67 = v_u_1.chests
function v_u_7.chestOdds() -- name: chestOdds
	-- upvalues: (copy) v_u_8, (copy) v_u_67
	local v68 = 0
	local v69 = 0
	local v70 = 0
	for v71, v72 in v_u_8.tiers do
		local v73 = v_u_67[v71]
		v68 = v68 + v72 * v73.cards
		v69 = v69 + v72 * v73.epic.chance * v73.epic.count
		v70 = v70 + v72 * v73.legendary.chance * v73.legendary.count
	end
	return {
		["epic"] = v69 / v68,
		["legendary"] = v70 / v68
	}
end
function v_u_7.odds() -- name: odds
	-- upvalues: (copy) v_u_8
	return {
		["epic"] = v_u_8.odds.epic,
		["legendary"] = v_u_8.odds.legendary
	}
end
local v_u_74 = v_u_7.odds()
local function v_u_80(p75, p76) -- name: openOf
	-- upvalues: (copy) v_u_6, (copy) v_u_66, (copy) v_u_9
	local v77 = {}
	for _, v78 in v_u_6.ids do
		if v_u_66[v78] ~= p76 then
			continue
		end
		local v79 = p75[v78]
		if v79 ~= nil and v79 >= v_u_9 then
			continue
		end
		table.insert(v77, v78)
	end
	return v77
end
local function v_u_91(p81, p82, p83, p84) -- name: pickOwned
	-- upvalues: (copy) v_u_2
	local v85 = 0
	for _, v86 in p81 do
		v85 = v85 + v_u_2.weightOf(p82, v86, p84(v86))
	end
	if v85 <= 0 then
		return nil
	end
	local v87 = p83 * v85
	local v88 = nil
	for _, v89 in p81 do
		local v90 = v_u_2.weightOf(p82, v89, p84(v89))
		if v90 <= 0 then
			continue
		end
		v87 = v87 - v90
		if v87 < 0 then
			return v89
		end
		v88 = v89
	end
	return v88
end
local function v_u_92() -- name: even
	return 1
end
function v_u_7.rollCard(p93, p94) -- name: rollCard
	-- upvalues: (copy) v_u_74, (copy) v_u_91, (copy) v_u_80, (copy) v_u_92, (copy) v_u_1, (copy) v_u_6, (copy) v_u_66, (copy) v_u_9
	local v95 = p93:next()
	local v96 = p93:next()
	local v97 = p93:next()
	if v95 < v_u_74.epic then
		local v98 = v_u_91(v_u_80(p94, "EPIC"), p94, v96, v_u_92)
		if v98 then
			return v98
		end
	else
		local v99 = v95 < v_u_74.epic + v_u_74.legendary and v_u_91(v_u_80(p94, "LEGENDARY"), p94, v96, v_u_92)
		if v99 then
			return v99
		end
	end
	local v_u_100 = v_u_1.split.weights
	local v101 = {}
	for _, v102 in v_u_6.ids do
		if (v_u_100[v_u_66[v102]] or 0) <= 0 then
			continue
		end
		local v103 = p94[v102]
		if v103 ~= nil and v103 >= v_u_9 then
			continue
		end
		table.insert(v101, v102)
	end
	return v_u_91(v101, p94, v97, function(p104)
		-- upvalues: (copy) v_u_100, (ref) v_u_66
		return v_u_100[v_u_66[p104]] or 0
	end)
end
function v_u_7.serial(p105, p106) -- name: serial
	local v107
	if type(p105) == "number" and (p105 == p105 and p105 ~= (1 / 0)) then
		v107 = p105 ~= (-1 / 0)
	else
		v107 = false
	end
	local v108 = ((not v107 or p105 < 0) and 0 or math.floor(p105)) + 1
	local v109
	if type(p106) == "number" and (p106 == p106 and p106 ~= (1 / 0)) then
		v109 = p106 ~= (-1 / 0)
	else
		v109 = false
	end
	local v110 = ((not v109 or p106 < 0) and 0 or math.floor(p106)) * 10
	return math.max(v108, v110)
end
local function v_u_120(p111) -- name: parse
	-- upvalues: (copy) v_u_10
	local v112 = #v_u_10
	if string.sub(p111, 1, v112) ~= v_u_10 then
		return nil
	end
	local v113 = string.match
	local v114 = #v_u_10 + 1
	local v115, v116, v117 = v113(string.sub(p111, v114), "^(%d+)%.(%d+)%.(%d+)$")
	if v115 == nil then
		return nil
	end
	local v118 = {
		["day"] = tonumber(v115)
	}
	local v119 = tonumber(v116)
	v118.used = math.min(v119, 86400)
	v118.serial = tonumber(v117)
	return v118
end
function v_u_7.merge(p121, p122) -- name: merge
	local v123, v124
	if p121.day > p122.day then
		v123 = p121.day
		v124 = p121.used
	elseif p122.day > p121.day then
		v123 = p122.day
		v124 = p122.used
	else
		v123 = p121.day
		local v125 = p121.used
		local v126 = p122.used
		v124 = math.max(v125, v126)
	end
	local v127 = {
		["day"] = v123,
		["used"] = math.clamp(v124, 0, 86400)
	}
	local v128 = p121.serial
	local v129 = p122.serial
	v127.serial = math.max(v128, v129)
	return v127
end
function v_u_7.readMark(p130) -- name: readMark
	-- upvalues: (copy) v_u_120, (copy) v_u_7
	local v131 = {
		["day"] = 0,
		["used"] = 0,
		["serial"] = 0
	}
	for _, v132 in p130 do
		local v133 = v_u_120(v132)
		if not v133 then
			continue
		end
		v131 = v_u_7.merge(v131, v133)
	end
	return v131
end
function v_u_7.encodeMark(p134) -- name: encodeMark
	-- upvalues: (copy) v_u_10
	local v135 = string.format
	local v136 = "%s%d.%d.%d"
	local v137 = v_u_10
	local v138 = p134.day
	local v139
	if type(v138) == "number" and (v138 == v138 and v138 ~= (1 / 0)) then
		v139 = v138 ~= (-1 / 0)
	else
		v139 = false
	end
	local v140 = (not v139 or v138 < 0) and 0 or math.floor(v138)
	local v141 = p134.used
	local v142 = math.max(0, v141) - 1e-9
	local v143 = math.ceil(v142)
	local v144 = math.clamp(v143, 0, 86400)
	local v145 = p134.serial
	local v146
	if type(v145) == "number" and (v145 == v145 and v145 ~= (1 / 0)) then
		v146 = v145 ~= (-1 / 0)
	else
		v146 = false
	end
	return v135(v136, v137, v140, v144, (not v146 or v145 < 0) and 0 or math.floor(v145))
end
function v_u_7.writeMark(p147, p148) -- name: writeMark
	-- upvalues: (copy) v_u_7, (copy) v_u_120
	local v149 = v_u_7.merge(v_u_7.readMark(p147), p148)
	for v150 = #p147, 1, -1 do
		if v_u_120(p147[v150]) == nil then
			continue
		end
		table.remove(p147, v150)
	end
	local v151 = v_u_7.encodeMark
	table.insert(p147, v151(v149))
end
function v_u_7.markChange(p152) -- name: markChange
	-- upvalues: (copy) v_u_7
	local v_u_153 = {
		["day"] = p152.day,
		["used"] = p152.used,
		["serial"] = p152.serial
	}
	return function(p154)
		-- upvalues: (ref) v_u_7, (copy) v_u_153
		v_u_7.writeMark(p154.marks, v_u_153)
	end
end
function v_u_7.cardChange(p_u_155, p_u_156, p157) -- name: cardChange
	-- upvalues: (copy) v_u_66, (copy) v_u_7
	local v_u_158 = {
		["day"] = p157.day,
		["used"] = p157.used,
		["serial"] = p_u_155
	}
	return function(p159)
		-- upvalues: (ref) v_u_66, (copy) p_u_156, (copy) p_u_155, (ref) v_u_7, (copy) v_u_158
		if v_u_66[p_u_156] ~= nil and p_u_155 > v_u_7.readMark(p159.marks).serial then
			p159.have[p_u_156] = (p159.have[p_u_156] or 0) + 1
		end
		v_u_7.writeMark(p159.marks, v_u_158)
	end
end
function v_u_7.coinKey(p160) -- name: coinKey
	-- upvalues: (copy) v_u_11
	local v161 = "%*%*"
	local v162 = v_u_11
	local v163
	if type(p160) == "number" and (p160 == p160 and p160 ~= (1 / 0)) then
		v163 = p160 ~= (-1 / 0)
	else
		v163 = false
	end
	return v161:format(v162, (not v163 or p160 < 0) and 0 or math.floor(p160))
end
function v_u_7.coinSerial(p164) -- name: coinSerial
	-- upvalues: (copy) v_u_11
	local v165 = 0
	for _, v166 in p164 do
		local v167 = #v_u_11
		if string.sub(v166, 1, v167) ~= v_u_11 then
			continue
		end
		local v168 = string.match
		local v169 = #v_u_11 + 1
		local v170 = string.sub(v166, v169)
		local v171 = tonumber(v168(v170, "^(%d+)$"))
		if not v171 or v165 >= v171 then
			continue
		end
		v165 = v171
	end
	return v165
end
local v_u_172 = v5.maxCount
local v_u_173 = v3.receiptsKept
function v_u_7.coinChange(p_u_174, p_u_175) -- name: coinChange
	-- upvalues: (copy) v_u_7, (copy) v_u_172, (copy) v_u_11, (copy) v_u_173
	return function(p176)
		-- upvalues: (copy) p_u_174, (ref) v_u_7, (copy) p_u_175, (ref) v_u_172, (ref) v_u_11, (ref) v_u_173
		if p_u_174 > v_u_7.coinSerial(p176.receipts) and p_u_175 > 0 then
			local v177 = p_u_175
			local v178 = p176.coins + math.floor(v177)
			local v179 = v_u_172
			p176.coins = math.min(v178, v179)
			for v180 = #p176.receipts, 1, -1 do
				local v181 = p176.receipts[v180]
				local v182 = #v_u_11
				if string.sub(v181, 1, v182) ~= v_u_11 then
					continue
				end
				table.remove(p176.receipts, v180)
			end
			local v183 = p176.receipts
			local v184 = v_u_7.coinKey
			local v185 = p_u_174
			table.insert(v183, v184(v185))
			while v_u_173 < #p176.receipts do
				table.remove(p176.receipts, 1)
			end
		end
	end
end
return v_u_7