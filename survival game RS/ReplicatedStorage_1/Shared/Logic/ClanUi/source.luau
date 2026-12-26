local v_u_1 = require("../Config/Clan")
local v_u_2 = require("../Config/ClanRules")
require("../Types/Clan")
local v_u_3 = require("./ClanWeek")
local v_u_4 = require("../Config/ClanUi")
local v_u_5 = require("./NameTag")
local v_u_6 = require("./RolesText")
local v_u_7 = v_u_4.words
local v_u_115 = {
	["fill"] = function(p8, p9) -- name: fill
		-- upvalues: (copy) v_u_6
		return v_u_6.fill(p8, p9)
	end,
	["short"] = function(p10) -- name: short
		-- upvalues: (copy) v_u_6
		local v11
		if p10 == p10 then
			local v12 = math.floor(p10)
			v11 = math.max(0, v12)
		else
			v11 = 0
		end
		if v11 < 10000 then
			return v_u_6.number(v11)
		elseif v11 < 1000000 then
			local v13 = v11 / 100
			local v14 = math.floor(v13)
			if v14 % 10 == 0 then
				return ("%*K"):format(v14 // 10)
			else
				return string.format("%d.%dK", v14 // 10, v14 % 10)
			end
		else
			local v15 = v11 / 100000
			local v16 = math.floor(v15)
			if v16 % 10 == 0 then
				return ("%*M"):format(v16 // 10)
			else
				return string.format("%d.%dM", v16 // 10, v16 % 10)
			end
		end
	end,
	["manager"] = function(p17) -- name: manager
		return p17 == "owner" and true or p17 == "admin"
	end,
	["actions"] = function(p18, p19, p20) -- name: actions
		local v21 = {
			["promote"] = false,
			["demote"] = false,
			["kick"] = false
		}
		if p20.userId == p19 or p20.role == "owner" then
			return v21
		else
			return p18 == "owner" and {
				["promote"] = nil,
				["demote"] = nil,
				["kick"] = true,
				["promote"] = p20.role == "member",
				["demote"] = p20.role == "admin"
			} or (p18 == "admin" and {
				["promote"] = false,
				["demote"] = false,
				["kick"] = nil,
				["kick"] = p20.role == "member"
			} or v21)
		end
	end,
	["unseen"] = function(p22, p23, p24) -- name: unseen
		local v25 = 0
		for _, v26 in p22 do
			if v26.kind ~= nil or (p23 >= v26.at or v26.from == p24) then
				continue
			end
			v25 = v25 + 1
		end
		return v25
	end,
	["joinRun"] = function(p27) -- name: joinRun
		-- upvalues: (copy) v_u_115, (copy) v_u_7
		local v28 = #p27
		if v28 <= 1 then
			local v29 = v_u_115.fill
			local v30 = v_u_7.chatJoined
			local v31 = {}
			local v32 = p27[1] or ""
			v31.NAME = string.upper(v_u_115.cut(v32, 20))
			return v29(v30, v31)
		elseif v28 == 2 then
			local v33 = v_u_115.fill
			local v34 = v_u_7.chatJoinedTwo
			local v35 = {}
			local v36 = p27[1]
			v35.A = string.upper(v_u_115.cut(v36, 20))
			local v37 = p27[2]
			v35.B = string.upper(v_u_115.cut(v37, 20))
			return v33(v34, v35)
		else
			local v38 = v_u_115.fill
			local v39 = v_u_7.chatJoinedMore
			local v40 = {}
			local v41 = p27[v28]
			v40.NAME = string.upper(v_u_115.cut(v41, 20))
			local v42 = v28 - 1
			v40.N = tostring(v42)
			return v38(v39, v40)
		end
	end,
	["chatRuns"] = function(p43) -- name: chatRuns
		-- upvalues: (copy) v_u_115
		local v_u_44 = {}
		local v_u_45 = {}
		local function v58() -- name: flush
			-- upvalues: (ref) v_u_45, (copy) v_u_44, (ref) v_u_115
			local v46 = #v_u_45
			if v46 ~= 0 then
				local v47 = {}
				for v48, v49 in v_u_45 do
					v47[v49.from] = v48
				end
				local v50 = {}
				for v51, v52 in v_u_45 do
					if v47[v52.from] ~= v51 then
						continue
					end
					local v53 = v52.name
					table.insert(v50, v53)
				end
				local v54 = v_u_45[v46]
				local v55 = v_u_44
				local v56 = {
					["kind"] = "joins",
					["first"] = nil,
					["last"] = nil,
					["text"] = nil,
					["first"] = v_u_45[1],
					["last"] = v54
				}
				local v57
				if #v50 == 1 then
					v57 = v54.text
				else
					v57 = v_u_115.joinRun(v50)
				end
				v56.text = v57
				table.insert(v55, v56)
				v_u_45 = {}
			end
		end
		local v59 = v_u_45
		for _, v60 in p43 do
			if v60.kind == nil then
				v58()
				local v61 = {
					["kind"] = "chat",
					["first"] = nil,
					["last"] = nil,
					["text"] = nil,
					["first"] = v60,
					["last"] = v60,
					["text"] = v60.text
				}
				table.insert(v_u_44, v61)
			else
				table.insert(v59, v60)
			end
		end
		v58()
		return v_u_44
	end,
	["trimLog"] = function(p62, p63) -- name: trimLog
		-- upvalues: (copy) v_u_2
		local v64 = 0
		local v65 = {}
		local v66 = 0
		for v67 = #p62, 1, -1 do
			if p62[v67].kind == nil then
				if v66 >= p63 then
					continue
				end
				v66 = v66 + 1
				v65[v67] = true
			else
				if v64 >= v_u_2.chat.history.joins then
					continue
				end
				v64 = v64 + 1
				v65[v67] = true
			end
		end
		if v66 + v64 == #p62 then
			return p62
		end
		local v68 = {}
		for v69, v70 in p62 do
			if not v65[v69] then
				continue
			end
			table.insert(v68, v70)
		end
		return v68
	end,
	["dot"] = function(p71, p72) -- name: dot
		if p71 == nil then
			return false
		end
		if p71.id == nil then
			return #p71.invites > 0
		end
		local v73 = p71.chatOk
		if v73 then
			v73 = p72 > 0
		end
		return v73
	end,
	["points"] = function(p74) -- name: points
		-- upvalues: (copy) v_u_115, (copy) v_u_7, (copy) v_u_6
		local v75 = v_u_115.fill
		local v76 = v_u_7.points
		local v77 = {}
		local v78 = v_u_6.number
		local v79
		if p74 == p74 then
			local v80 = math.floor(p74)
			v79 = math.max(0, v80)
		else
			v79 = 0
		end
		v77.N = v78(v79)
		return v75(v76, v77)
	end,
	["duration"] = function(p81) -- name: duration
		local v82 = math.floor(p81)
		local v83 = math.max(0, v82)
		local v84 = v83 // 86400
		local v85 = v83 % 86400 // 3600
		local v86 = v83 % 3600 // 60
		if v84 > 0 then
			return ("%*D %*H"):format(v84, v85)
		elseif v85 > 0 then
			return ("%*H %*M"):format(v85, v86)
		elseif v86 > 0 then
			return ("%*M %*S"):format(v86, v83 % 60)
		else
			return ("%*S"):format(v83)
		end
	end,
	["countdown"] = function(p87) -- name: countdown
		local v88 = math.floor(p87)
		local v89 = math.max(0, v88)
		local v90 = v89 // 86400
		local v91 = v89 % 86400 // 3600
		local v92 = v89 % 3600 // 60
		if v90 > 0 then
			return ("%*D %*H %*M"):format(v90, v91, v92)
		elseif v91 > 0 then
			return ("%*H %*M %*S"):format(v91, v92, v89 % 60)
		elseif v92 > 0 then
			return ("%*M %*S"):format(v92, v89 % 60)
		else
			return ("%*S"):format(v89)
		end
	end,
	["rules"] = function() -- name: rules
		-- upvalues: (copy) v_u_1, (copy) v_u_115, (copy) v_u_7
		local v93 = v_u_1.points
		return v_u_115.fill(v_u_7.battleRules, {
			["KILL"] = v93.kill,
			["PLACE"] = v93.place[1],
			["CAP"] = v93.cap
		})
	end,
	["battle"] = function(p94, p95) -- name: battle
		-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_7, (copy) v_u_6, (copy) v_u_115
		local v96 = v_u_1.points.cap
		local v97, v98, v99, v100
		if p94 then
			v97 = p94.open
			v98 = p94.startsAt
			v99 = p94.endsAt
			v100 = ((not v97 or (v99 == nil or v99 > p95)) and true or false) and not v97
			if v100 then
				if v98 == nil then
					v100 = false
				else
					v100 = v98 <= p95
				end
			end
		else
			v100 = false
			v98 = nil
			v97 = nil
			v99 = nil
		end
		if p94 == nil or v100 then
			local v101 = v_u_3.window(p95)
			v97 = v101.open
			v98 = v101.startsAt
			v99 = v101.endsAt
		end
		local v102
		if p94 and not v100 then
			local v103 = p94.mine
			v102 = math.clamp(v103, 0, v96)
		else
			v102 = 0
		end
		local v104
		if p94 and (not v100 and p94.total == p94.total) then
			local v105 = p94.total
			local v106 = math.floor(v105)
			v104 = math.max(0, v106)
		else
			v104 = 0
		end
		local v107 = {
			["live"] = nil,
			["title"] = "",
			["sub"] = nil,
			["total"] = nil,
			["mine"] = nil,
			["capped"] = nil,
			["countdown"] = "",
			["totalPoints"] = nil,
			["live"] = v97,
			["sub"] = v_u_7.battleWindow,
			["total"] = v_u_6.number(v104),
			["mine"] = ("%*/%*"):format(v102, v96),
			["capped"] = v96 <= v102,
			["totalPoints"] = not v97 and 0 or v104
		}
		if v97 then
			v107.title = v_u_7.battleLive
			if v99 then
				v107.sub = v_u_115.fill(v_u_7.battleEnds, {
					["T"] = v_u_115.countdown(v99 - p95)
				})
				v107.countdown = v_u_115.countdown(v99 - p95)
				return v107
			end
		else
			local v108 = v98 or v_u_3.window(p95).startsAt
			v107.title = v_u_115.fill(v_u_7.battleNext, {
				["T"] = v_u_115.duration(v108 - p95)
			})
			v107.countdown = v_u_115.countdown(v108 - p95)
		end
		return v107
	end,
	["tag"] = function(p109, p110) -- name: tag
		-- upvalues: (copy) v_u_7, (copy) v_u_4, (copy) v_u_115
		local v111 = p109.role == "owner"
		local v112 = p109.tag
		if not v112 or v112 == "" then
			return #p109.members < v_u_4.tagMembers and {
				["kind"] = "locked",
				["text"] = nil,
				["text"] = v_u_115.fill(v_u_7.tagAt, {
					["N"] = v_u_4.tagMembers
				})
			} or (v111 and {
				["kind"] = "set",
				["text"] = nil,
				["key"] = nil,
				["text"] = v_u_7.noTag,
				["key"] = v_u_7.setTag
			} or {
				["kind"] = "none",
				["text"] = nil,
				["text"] = v_u_7.noTag
			})
		end
		local v113 = {
			["kind"] = "chip",
			["text"] = nil,
			["key"] = nil,
			["text"] = v112
		}
		local v114
		if v111 and (p109.tagAt == nil and true or p109.tagAt <= p110) then
			v114 = v_u_7.changeTag
		else
			v114 = nil
		end
		v113.key = v114
		return v113
	end
}
local v_u_116 = v_u_1.levels
function v_u_115.levelName(p117) -- name: levelName
	-- upvalues: (copy) v_u_115, (copy) v_u_7, (copy) v_u_116, (copy) v_u_1
	local v118 = v_u_115.fill
	local v119 = v_u_7.levelName
	local v120 = {
		["N"] = p117
	}
	local v121 = v_u_116[p117]
	local v122
	if v121 then
		v122 = v121.colour
	else
		v122 = v_u_1.defaultColour
	end
	v120.COLOUR = v122
	return v118(v119, v120)
end
function v_u_115.level(p123) -- name: level
	-- upvalues: (copy) v_u_3, (copy) v_u_116, (copy) v_u_1, (copy) v_u_115, (copy) v_u_7, (copy) v_u_6
	local v124 = p123.level
	local v125 = math.max(1, v124) + 1
	local v126 = v_u_3.price(p123.level, v125)
	if v126 == nil then
		return nil
	end
	local v127 = v_u_116[v125]
	local v128
	if v127 then
		v128 = v127.colour
	else
		v128 = v_u_1.defaultColour
	end
	return {
		["level"] = v125,
		["price"] = v126,
		["colour"] = v128,
		["affordable"] = v126 <= p123.points,
		["label"] = v_u_115.fill(v_u_7.levelUp, {
			["P"] = v_u_6.number(v126)
		}),
		["name"] = v_u_115.levelName(v125),
		["key"] = v_u_115.fill(v_u_7.levelKey, {
			["COLOUR"] = v128
		})
	}
end
function v_u_115.ladder(p129) -- name: ladder
	-- upvalues: (copy) v_u_1, (copy) v_u_116, (copy) v_u_7, (copy) v_u_115, (copy) v_u_6
	local v130 = p129.level
	local v131 = math.floor(v130)
	local v132 = math.max(1, v131)
	local v133 = {}
	for v134 = 1, v_u_1.maxLevel do
		local v135 = v_u_116[v134]
		local v136
		if v135 then
			v136 = v135.price
		else
			v136 = nil
		end
		local v137 = v134 < v132 and "had" or (v134 == v132 and "now" or (v134 == v132 + 1 and "next" or "later"))
		local v138
		if v137 == "now" then
			v138 = v_u_7.levelNow
		elseif v137 == "had" then
			v138 = v_u_7.levelHad
		elseif v137 == "later" and v136 then
			v138 = v_u_115.fill(v_u_7.levelAfter, {
				["P"] = v_u_6.number(v136),
				["N"] = v134 - 1
			})
		elseif v136 then
			v138 = v_u_115.points(v136)
		else
			v138 = v_u_7.levelHad
		end
		local v139 = {
			["level"] = v134
		}
		local v140 = v_u_116[v134]
		local v141
		if v140 then
			v141 = v140.colour
		else
			v141 = v_u_1.defaultColour
		end
		v139.colour = v141
		v139.name = v_u_115.levelName(v134)
		v139.state = v137
		v139.price = v136
		v139.line = v138
		local v142
		if v137 == "next" and v136 ~= nil then
			v142 = v136 <= p129.points
		else
			v142 = false
		end
		v139.affordable = v142
		table.insert(v133, v139)
	end
	return v133
end
function v_u_115.rewardRows(p143, p144) -- name: rewardRows
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_115, (copy) v_u_7, (copy) v_u_6
	local v145 = {}
	local v146 = v_u_1.rewards
	local v147
	if p143 then
		v147 = v_u_3.reward(p143, p144)
	else
		v147 = nil
	end
	local v148 = not v147 and 0 or v147.row
	for v149, v150 in v146 do
		local v151
		if v150.count == 1 then
			v151 = v_u_1.words.crate
		else
			v151 = v_u_1.words.crates
		end
		local v152
		if v149 == #v146 then
			v152 = v_u_115.fill(v_u_7.rewardTop, {
				["P"] = v_u_6.number(v150.total),
				["N"] = v_u_1.topRanks
			})
		else
			v152 = v_u_115.fill(v_u_7.rewardAt, {
				["P"] = v_u_6.number(v150.total)
			})
		end
		local v153 = {
			["at"] = v152,
			["gets"] = v_u_115.fill(v_u_7.rewardCrate, {
				["N"] = v150.count,
				["CRATE"] = v151[v150.tier] or string.upper(v150.tier)
			}),
			["reached"] = v149 == v148
		}
		table.insert(v145, v153)
	end
	return v145
end
local v_u_154 = {
	"JAN",
	"FEB",
	"MAR",
	"APR",
	"MAY",
	"JUN",
	"JUL",
	"AUG",
	"SEP",
	"OCT",
	"NOV",
	"DEC"
}
function v_u_115.stamp(p155, p156) -- name: stamp
	-- upvalues: (copy) v_u_154
	if p155.year ~= p156.year or (p155.month ~= p156.month or p155.day ~= p156.day) then
		return ("%* %*"):format(v_u_154[p155.month] or "?", p155.day)
	end
	local v157 = p155.hour % 12
	return string.format("%d:%02d %s", v157 == 0 and 12 or v157, p155.min, p155.hour < 12 and "AM" or "PM")
end
function v_u_115.nameOk(p158) -- name: nameOk
	-- upvalues: (copy) v_u_2
	local v159 = utf8.len((string.gsub(string.gsub(p158, "^%s+", ""), "%s+$", "")))
	local v160
	if v159 == nil or v_u_2.name.min > v159 then
		v160 = false
	else
		v160 = v159 <= v_u_2.name.max
	end
	return v160
end
function v_u_115.tagOk(p161) -- name: tagOk
	-- upvalues: (copy) v_u_2
	local v162 = string.upper((string.gsub(string.gsub(p161, "^%s+", ""), "%s+$", "")))
	local v163
	if #v162 == v_u_2.tagLength then
		v163 = string.match(v162, "^[A-Z0-9]+$") ~= nil
	else
		v163 = false
	end
	return v163
end
function v_u_115.clean(p164) -- name: clean
	return string.gsub(string.gsub(p164, "^%s+", ""), "%s+$", "")
end
function v_u_115.cut(p165, p166) -- name: cut
	local v167, v168 = utf8.len(p165)
	if v167 == nil then
		local v169 = (v168 or 1) - 1
		p165 = string.sub(p165, 1, v169)
		v167 = utf8.len(p165) or 0
	end
	local v170 = math.floor(p166)
	local v171 = math.max(0, v170)
	if v167 <= v171 then
		return p165
	end
	local v172 = (utf8.offset(p165, v171 + 1) or #p165 + 1) - 1
	return string.sub(p165, 1, v172)
end
function v_u_115.chatText(p173) -- name: chatText
	-- upvalues: (copy) v_u_115, (copy) v_u_2
	local v174 = v_u_115.cut(string.gsub(string.gsub(p173, "^%s+", ""), "%s+$", ""), v_u_2.chat.maxLength)
	return string.gsub(string.gsub(v174, "^%s+", ""), "%s+$", "")
end
function v_u_115.seenWait(p175, p176, p177) -- name: seenWait
	-- upvalues: (copy) v_u_4
	if p177 then
		return 0
	end
	local v178 = p175 + v_u_4.menu.seenEveryS - p176
	return math.max(0, v178)
end
function v_u_115.reason(p179) -- name: reason
	-- upvalues: (copy) v_u_4
	local v180 = v_u_4.reasons
	return v180[p179 or "Error"] or v180.Error
end
function v_u_115.yourRank(p181, p182) -- name: yourRank
	-- upvalues: (copy) v_u_6, (copy) v_u_115, (copy) v_u_7
	local v183 = v_u_6.number
	local v184
	if p182 == p182 then
		local v185 = math.floor(p182)
		v184 = math.max(0, v185)
	else
		v184 = 0
	end
	local v186 = v183(v184)
	if type(p181) == "number" and (p181 >= 1 and p181 == math.floor(p181)) then
		return v_u_115.fill(v_u_7.yourRank, {
			["R"] = p181,
			["N"] = v186
		})
	else
		return v_u_115.fill(v_u_7.yourClan, {
			["N"] = v186
		})
	end
end
function v_u_115.openLine(p187) -- name: openLine
	-- upvalues: (copy) v_u_115, (copy) v_u_7, (copy) v_u_6, (copy) v_u_2
	local v188 = v_u_115.fill
	local v189 = v_u_7.openRow
	local v190 = {}
	local v191 = p187.members
	local v192 = v_u_6.number
	local v193
	if v191 == v191 then
		local v194 = math.floor(v191)
		v193 = math.max(0, v194)
	else
		v193 = 0
	end
	v190.N = v192(v193)
	v190.MAX = v_u_2.seats
	local v195 = p187.level
	v190.L = math.max(1, v195)
	return v188(v189, v190)
end
function v_u_115.cardHead(p196) -- name: cardHead
	-- upvalues: (copy) v_u_115, (copy) v_u_7
	local v197 = v_u_115.fill
	local v198
	if p196.open then
		v198 = v_u_7.cardOpen
	else
		v198 = v_u_7.cardClosed
	end
	local v199 = {}
	local v200 = p196.level
	v199.L = math.max(1, v200)
	return v197(v198, v199)
end
function v_u_115.cardLine(p201) -- name: cardLine
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_115
	local v202 = v_u_7.roles[p201.role] or ""
	local v203 = v_u_6.name(p201.class)
	local v204 = v_u_115.fill
	local v205 = v_u_7.cardLine
	local v206 = {
		["ROLE"] = v202,
		["CLASS"] = v203 == "" and "" or ("%* \194\183 "):format(v203)
	}
	local v207 = p201.wins
	local v208 = v_u_6.number
	local v209
	if v207 == v207 then
		local v210 = math.floor(v207)
		v209 = math.max(0, v210)
	else
		v209 = 0
	end
	v206.W = v208(v209)
	local v211 = p201.kills
	local v212 = v_u_6.number
	local v213
	if v211 == v211 then
		local v214 = math.floor(v211)
		v213 = math.max(0, v214)
	else
		v213 = 0
	end
	v206.K = v212(v213)
	return v204(v205, v206)
end
local v_u_215 = v_u_1.colours
function v_u_115.colourKey(p216) -- name: colourKey
	-- upvalues: (copy) v_u_215, (copy) v_u_1
	local v217
	if type(p216) == "string" then
		v217 = string.upper(p216)
	else
		v217 = nil
	end
	if v217 and v_u_215[v217] then
		return v217
	else
		return v_u_1.defaultColour
	end
end
function v_u_115.ink(p218) -- name: ink
	-- upvalues: (copy) v_u_215, (copy) v_u_115
	return v_u_215[v_u_115.colourKey(p218)].ink
end
function v_u_115.gradient(p219) -- name: gradient
	-- upvalues: (copy) v_u_215, (copy) v_u_115
	local v220 = v_u_215[v_u_115.colourKey(p219)]
	local v221 = v220.gradient
	if v221 == nil or #v221 < 2 then
		return nil, 0
	end
	local v222 = 0
	local v223 = {}
	for _, v224 in v221 do
		local v225 = v224.at
		local v226 = v224.hex
		if type(v225) ~= "number" or (v225 ~= v225 or (v225 < v222 or v225 > 1)) then
			return nil, 0
		end
		local v227
		if type(v226) == "string" then
			v227 = string.match(v226, "^#%x%x%x%x%x%x$") ~= nil
		else
			v227 = false
		end
		if not v227 then
			return nil, 0
		end
		local v228 = {
			["at"] = v225,
			["hex"] = string.upper(v226)
		}
		table.insert(v223, v228)
		v222 = v225
	end
	if v223[1].at == 0 and v223[#v223].at == 1 then
		return v223, v220.rotation or 90
	else
		return nil, 0
	end
end
function v_u_115.sample(p229, p230) -- name: sample
	local v231 = p230 ~= p230 and 0 or math.clamp(p230, 0, 1)
	local v232 = p229[1]
	local v233 = p229[#p229]
	for v234 = 2, #p229 do
		if v231 > p229[v234].at then
			continue
		end
		v232 = p229[v234 - 1]
		v233 = p229[v234]
	end
	local v235 = v233.at - v232.at
	local v236
	if v235 > 0 then
		local v237 = (v231 - v232.at) / v235
		v236 = math.clamp(v237, 0, 1)
	else
		v236 = 1
	end
	local v238 = v232.hex
	local v239 = string.sub(v238, 2, 3)
	local v240 = tonumber(v239, 16) or 0
	local v241 = string.sub(v238, 4, 5)
	local v242 = tonumber(v241, 16) or 0
	local v243 = string.sub(v238, 6, 7)
	local v244 = tonumber(v243, 16) or 0
	local v245 = v233.hex
	local v246 = string.sub(v245, 2, 3)
	local v247 = tonumber(v246, 16) or 0
	local v248 = string.sub(v245, 4, 5)
	local v249 = tonumber(v248, 16) or 0
	local v250 = string.sub(v245, 6, 7)
	local v251 = tonumber(v250, 16) or 0
	local v252 = string.format
	local v253 = v240 + (v247 - v240) * v236 + 0.5
	local v254 = math.floor(v253)
	local v255 = v242 + (v249 - v242) * v236 + 0.5
	local v256 = math.floor(v255)
	local v257 = v244 + (v251 - v244) * v236 + 0.5
	return v252("#%02X%02X%02X", v254, v256, (math.floor(v257)))
end
function v_u_115.inks(p258, p259) -- name: inks
	-- upvalues: (copy) v_u_115
	local v260 = v_u_115.gradient(p258)
	if v260 == nil then
		return nil
	end
	local v261 = math.floor(p259)
	local v262 = math.max(1, v261)
	local v263 = {}
	for v264 = 1, v262 do
		local v265 = v_u_115.sample
		local v266 = v262 == 1 and 0.5 or (v264 - 1) / (v262 - 1)
		table.insert(v263, v265(v260, v266))
	end
	return v263
end
function v_u_115.rich(p267, p268, p269) -- name: rich
	-- upvalues: (copy) v_u_5, (copy) v_u_115
	if p268 == nil or p268 == "" then
		return v_u_5.rich(p267, nil, nil)
	end
	local v270 = utf8.len(p268)
	local v271
	if v270 then
		v271 = v_u_115.inks(p269, v270)
	else
		v271 = nil
	end
	if v271 == nil then
		return v_u_5.rich(p267, p268, v_u_115.ink(p269))
	end
	local v272 = string.find(p267, p268, 1, true)
	if v272 == nil then
		return v_u_5.rich(p267, nil, nil)
	end
	local v273 = {}
	local v274 = v_u_5.rich
	local v275 = v272 - 1
	__set_list(v273, 1, {v274(string.sub(p267, 1, v275), nil, nil)})
	local v276 = 0
	for _, v277 in utf8.codes(p268) do
		v276 = v276 + 1
		local v278 = ("<font color=\"%*\">%*</font>"):format(v271[v276], (v_u_5.rich(utf8.char(v277), nil, nil)))
		table.insert(v273, v278)
	end
	local v279 = v_u_5.rich
	local v280 = v272 + #p268
	local v281 = string.sub(p267, v280)
	table.insert(v273, v279(v281, nil, nil))
	return table.concat(v273)
end
return table.freeze(v_u_115)