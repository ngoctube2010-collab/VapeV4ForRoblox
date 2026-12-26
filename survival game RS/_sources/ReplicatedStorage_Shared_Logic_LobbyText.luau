local v_u_1 = require("../Config/Lobby")
require("../Types/Party")
require("../Types/Queue")
local v_u_2 = require("./QueueFill")
local v_u_155 = {
	["clock"] = function(p3) -- name: clock
		local v4
		if p3 == p3 then
			local v5 = math.floor(p3)
			v4 = math.max(0, v5)
		else
			v4 = 0
		end
		local v6 = v4 // 3600
		local v7 = v4 % 3600 // 60
		local v8 = v4 % 60
		if v6 > 0 then
			return string.format("%d:%02d:%02d", v6, v7, v8)
		else
			return string.format("%d:%02d", v7, v8)
		end
	end,
	["countdown"] = function(p9) -- name: countdown
		-- upvalues: (copy) v_u_155
		if p9 ~= p9 then
			return v_u_155.clock(0)
		end
		local v10 = v_u_155.clock
		local v11 = p9 - 1e-6
		local v12 = math.ceil(v11)
		return v10((math.max(0, v12)))
	end,
	["ordinal"] = function(p13) -- name: ordinal
		local v14
		if p13 == p13 then
			local v15 = math.floor(p13)
			v14 = math.max(0, v15)
		else
			v14 = 0
		end
		local v16 = v14 % 100
		local v17 = "TH"
		if v16 < 11 or v16 > 13 then
			local v18 = v14 % 10
			v17 = v18 == 1 and "ST" or (v18 == 2 and "ND" or (v18 == 3 and "RD" or v17))
		end
		return ("%*%*"):format(v14, v17)
	end,
	["shown"] = function(p19, p20) -- name: shown
		-- upvalues: (copy) v_u_2
		local v21 = p19.forming
		local v22
		if v21 == v21 then
			local v23 = math.floor(v21)
			v22 = math.max(0, v23)
		else
			v22 = 0
		end
		local v24 = p19.fillFrom
		local v25 = p19.startsAt
		if v24 == nil or (v25 == nil or (v24 <= 0 or v25 <= v24)) then
			return v22
		else
			local v26 = p19.state
			if v26 == "matched" or v26 == "teleporting" then
				local v27 = p19.need
				local v28
				if v27 == v27 then
					local v29 = math.floor(v27)
					v28 = math.max(0, v29)
				else
					v28 = 0
				end
				return math.max(v22, v28)
			elseif v26 == "queued" then
				return v_u_2.shown(v22, p19.need, v24, v25, p20, v_u_2.seed(v24, v25), nil, p19.fillFloor)
			else
				return v22
			end
		end
	end,
	["pillParts"] = function(p30, p31, p32) -- name: pillParts
		-- upvalues: (copy) v_u_1, (copy) v_u_155
		local v33 = p30.state
		local v34 = p30.reason
		local v35
		if p30.state == "failed" and (p32 ~= nil and v34 ~= nil) then
			v35 = p32[v34] == true
		else
			v35 = false
		end
		if v35 then
			return {
				["lead"] = ("%* \194\183 REJOINING"):format(p30.reason)
			}
		end
		local v36 = p30.queue ~= "duo" and "" or v_u_1.hud.pill.duoPrefix
		if v33 ~= "queued" then
			if v33 == "offline" then
				return {
					["lead"] = ("%*MATCHMAKING OFFLINE \194\183 RETRYING"):format(v36)
				}
			end
			if v33 ~= "matched" then
				return nil
			end
			if p30.fillFrom == nil then
				return {
					["lead"] = "CONTESTANTS SELECTED"
				}
			end
			local v37 = v_u_155.shown(p30, p31)
			local v38 = p30.need
			local v39
			if v38 == v38 then
				local v40 = math.floor(v38)
				v39 = math.max(0, v40)
			else
				v39 = 0
			end
			return {
				["lead"] = "CONTESTANTS",
				["count"] = nil,
				["tail"] = "\194\183 SELECTED",
				["have"] = nil,
				["need"] = nil,
				["count"] = ("%*/%*"):format(v37, v39),
				["have"] = v37,
				["need"] = v39
			}
		end
		local v41 = v_u_155.shown(p30, p31)
		local v42 = p30.need
		local v43
		if v42 == v42 then
			local v44 = math.floor(v42)
			v43 = math.max(0, v44)
		else
			v43 = 0
		end
		local v45 = p30.startsAt
		if v45 and v45 > 0 then
			local v46 = v_u_155.countdown(v45 - p31)
			local v47 = ("%*CONTESTANTS"):format(v36)
			local v48 = ("LAUNCH IN %*"):format(v46)
			return {
				["lead"] = v47,
				["count"] = ("%*/%*"):format(v41, v43),
				["tail"] = ("\194\183 %*"):format(v48),
				["have"] = v41,
				["need"] = v43
			}
		end
		local v49 = p30.queuedAt
		local v50 = not v49 and 0 or p31 - v49
		local v51 = ("%*FINDING CONTESTANTS"):format(v36)
		local v52 = v_u_155.clock(v50)
		return {
			["lead"] = v51,
			["count"] = ("%*/%*"):format(v41, v43),
			["tail"] = ("\194\183 %*"):format(v52),
			["have"] = v41,
			["need"] = v43
		}
	end,
	["pill"] = function(p53, p54, p55) -- name: pill
		-- upvalues: (copy) v_u_155
		local v56 = v_u_155.pillParts(p53, p54, p55)
		if v56 == nil then
			return nil
		end
		local v57 = v56.lead
		if v56.count then
			v57 = ("%* %*"):format(v57, v56.count)
		end
		if v56.tail then
			v57 = ("%* %*"):format(v57, v56.tail)
		end
		return v57
	end,
	["drop"] = function(p58, p59, p60, p61) -- name: drop
		-- upvalues: (copy) v_u_1, (copy) v_u_155
		local v62 = p61 or v_u_1.hud.drop
		if p58 == nil or (p58.state ~= "queued" or p59.state ~= "queued") then
			return nil
		end
		if (p58.queue or "solo") ~= (p59.queue or "solo") then
			return nil
		end
		local v63 = p58.startsAt
		local v64 = p59.startsAt
		if v63 == nil or (v64 == nil or (v63 <= 0 or (v64 <= 0 or v63 - v62.minJumpS < v64))) then
			return nil
		end
		local v_u_65 = v_u_155.secondsLeft(v64, p60)
		if v_u_65 <= 0 then
			return nil
		end
		local v66 = v_u_155.fill(v62.text, nil, v_u_155.shown(p59, p60))
		return string.gsub(v66, "{S}", function()
			-- upvalues: (copy) v_u_65
			local v67 = v_u_65
			return tostring(v67)
		end)
	end,
	["filled"] = function(p68, p69, p70, p71, p72) -- name: filled
		-- upvalues: (copy) v_u_1, (copy) v_u_155
		local v73 = p71 or v_u_1.hud.drop
		local v74 = p68.fillFrom
		local v75 = p68.startsAt
		local v76 = p68.state
		if p69 == nil or v76 ~= "queued" and v76 ~= "matched" or (v74 == nil or (v75 == nil or v74 <= 0)) then
			return nil
		end
		local v77 = p68.need
		local v78
		if v77 == v77 then
			local v79 = math.floor(v77)
			v78 = math.max(0, v79)
		else
			v78 = 0
		end
		if v78 <= 0 or (v75 <= v74 or p70 <= p69) then
			return nil
		end
		if v78 <= v_u_155.shown(p72 or p68, p69) or v_u_155.shown(p68, p70) < v78 then
			return nil
		end
		local v_u_80 = v76 == "matched" and 1 or v_u_155.secondsLeft(v75, p70)
		if v_u_80 <= 0 then
			return nil
		end
		local v81 = v_u_155.fill(v73.text, nil, v78)
		return string.gsub(v81, "{S}", function()
			-- upvalues: (copy) v_u_80
			local v82 = v_u_80
			return tostring(v82)
		end)
	end,
	["view"] = function(p83, p84, p85, p86, p87) -- name: view
		-- upvalues: (copy) v_u_1, (copy) v_u_155
		local v88 = p83.state
		local v89 = v_u_1.hud.play
		local v90 = p83.partnerName
		local v91 = {
			["play"] = "show",
			["playLabel"] = nil,
			["pill"] = nil,
			["parts"] = nil,
			["tone"] = "Neutral",
			["cancel"] = false,
			["startNow"] = false,
			["card"] = nil,
			["stats"] = true,
			["toast"] = nil,
			["classLocked"] = nil,
			["duoWith"] = nil
		}
		local v92
		if p87 == true then
			v92 = v89.duo
		else
			v92 = v89.text
		end
		v91.playLabel = v92
		v91.classLocked = v88 == "matched" and true or v88 == "teleporting"
		local v93
		if (p83.mates or 0) > 1 then
			v93 = v_u_1.hud.card.party
		elseif (p83.queue == "duo" or p83.partner ~= nil) and (type(v90) == "string" and v90 ~= "") then
			v93 = v_u_155.name(v90, v_u_1.hud.invite.nameMax)
		else
			v93 = nil
		end
		v91.duoWith = v93
		local v94 = p83.reason
		local v95
		if p83.state == "failed" and (p86 ~= nil and v94 ~= nil) then
			v95 = p86[v94] == true
		else
			v95 = false
		end
		if v95 then
			v91.play = "hide"
			v91.stats = false
			v91.parts = v_u_155.pillParts(p83, p84, p86)
			local v96 = v91.parts
			local v97
			if v96 == nil then
				v97 = nil
			else
				v97 = v96.lead
				if v96.count then
					v97 = ("%* %*"):format(v97, v96.count)
				end
				if v96.tail then
					v97 = ("%* %*"):format(v97, v96.tail)
				end
			end
			v91.pill = v97
			v91.tone = "Hostile"
			v91.cancel = true
			return v91
		end
		if v88 == "idle" or v88 == "failed" then
			if p85 then
				local v98 = v89.joining
				v91.play = "busy"
				v91.playLabel = v98
			end
			if v88 == "failed" then
				v91.toast = p83.reason or "TRANSFER FAILED"
			end
			return v91
		end
		if v88 == "joining" then
			local v99 = v89.joining
			v91.play = "busy"
			v91.playLabel = v99
			return v91
		end
		v91.play = "hide"
		v91.stats = false
		v91.parts = v_u_155.pillParts(p83, p84)
		local v100 = v91.parts
		local v101
		if v100 == nil then
			v101 = nil
		else
			v101 = v100.lead
			if v100.count then
				v101 = ("%* %*"):format(v101, v100.count)
			end
			if v100.tail then
				v101 = ("%* %*"):format(v101, v100.tail)
			end
		end
		v91.pill = v101
		if v88 == "queued" then
			v91.tone = "Scan"
			v91.cancel = true
			v91.startNow = p83.canStart == true
			return v91
		end
		if v88 == "offline" then
			v91.tone = "Hazard"
			v91.cancel = true
			return v91
		end
		if v88 ~= "matched" then
			if v88 == "teleporting" then
				v91.card = "transfer"
			end
			return v91
		end
		v91.tone = "Scan"
		v91.card = "selected"
		v91.pill = nil
		v91.parts = nil
		return v91
	end,
	["stats"] = function(p102) -- name: stats
		local v103 = "WINS %* \194\183 KILLS %* \194\183 GAMES %*"
		local v104 = p102.wins
		local v105
		if v104 == v104 then
			local v106 = math.floor(v104)
			v105 = math.max(0, v106)
		else
			v105 = 0
		end
		local v107 = p102.kills
		local v108
		if v107 == v107 then
			local v109 = math.floor(v107)
			v108 = math.max(0, v109)
		else
			v108 = 0
		end
		local v110 = p102.games
		local v111
		if v110 == v110 then
			local v112 = math.floor(v110)
			v111 = math.max(0, v112)
		else
			v111 = 0
		end
		return v103:format(v105, v108, v111)
	end,
	["last"] = function(p113) -- name: last
		-- upvalues: (copy) v_u_155
		local v114 = p113.lastPlace
		local v115
		if v114 == v114 then
			local v116 = math.floor(v114)
			v115 = math.max(0, v116)
		else
			v115 = 0
		end
		if v115 <= 0 then
			return nil
		elseif v115 == 1 then
			return "LAST TRIAL: VICTOR"
		else
			local v117 = p113.lastOf
			local v118
			if v117 == v117 then
				local v119 = math.floor(v117)
				v118 = math.max(0, v119)
			else
				v118 = 0
			end
			if v118 > 0 then
				return ("LAST TRIAL: %* OF %*"):format(v_u_155.ordinal(v115), v118)
			else
				return ("LAST TRIAL: %*"):format((v_u_155.ordinal(v115)))
			end
		end
	end,
	["timeOfDay"] = function(p120) -- name: timeOfDay
		local v121
		if p120 == p120 then
			local v122 = math.floor(p120)
			v121 = math.max(0, v122)
		else
			v121 = 0
		end
		local v123 = v121 % 86400
		return string.format("%02d:%02d:%02d", v123 // 3600, v123 % 3600 // 60, v123 % 60)
	end,
	["screen"] = function(p124, p125, p126) -- name: screen
		-- upvalues: (copy) v_u_2, (copy) v_u_155
		local v127 = 1
		local v128 = p124.need
		local v129
		if v128 == v128 then
			local v130 = math.floor(v128)
			v129 = math.max(0, v130)
		else
			v129 = 0
		end
		local v131 = math.max(v127, v129)
		local v132 = p124.forming
		local v133
		if v132 == v132 then
			local v134 = math.floor(v132)
			v133 = math.max(0, v134)
		else
			v133 = 0
		end
		local v135 = math.min(v133, v131)
		local v136 = p124.fillFrom or 0
		local v137 = p124.online
		if v137 then
			if v136 > 0 then
				v137 = v136 < p124.startsAt
			else
				v137 = false
			end
		end
		if v137 then
			v135 = v_u_2.shown(v135, v131, v136, p124.startsAt, p125, v_u_2.seed(v136, p124.startsAt), nil, p124.fillFloor)
		end
		local v138
		if v137 then
			v138 = ("%* %*"):format(p126.queued, v135)
		else
			local v139 = "%* %* \194\183 %* %*"
			local v140 = p126.present
			local v141 = p124.present
			local v142
			if v141 == v141 then
				local v143 = math.floor(v141)
				v142 = math.max(0, v143)
			else
				v142 = 0
			end
			local v144 = p126.queued
			local v145 = p124.queued
			local v146
			if v145 == v145 then
				local v147 = math.floor(v145)
				v146 = math.max(0, v147)
			else
				v146 = 0
			end
			v138 = v139:format(v140, v142, v144, v146)
		end
		local v148 = v138 .. " \194\183 "
		if not p124.online then
			return {
				["count"] = nil,
				["caption"] = nil,
				["status"] = nil,
				["hall"] = nil,
				["tone"] = "Hazard",
				["fill"] = 0,
				["count"] = ("--/%*"):format(v131),
				["caption"] = p126.offline,
				["status"] = v148 .. p126.offline,
				["hall"] = v138
			}
		end
		local v149 = string.format("%02d/%d", v135, v131)
		local v150 = p126.waiting
		local v151 = "Neutral"
		if p124.startsAt > 0 and p125 < p124.startsAt then
			v150 = ("%* %*"):format(p126.launch, (v_u_155.countdown(p124.startsAt - p125)))
			v151 = "Hazard"
		elseif v137 and v131 <= v135 then
			v150 = p126.selected or p126.forming
			v151 = "Scan"
		elseif v135 > 0 then
			v150 = p126.forming
			v151 = "Scan"
		end
		return {
			["count"] = v149,
			["caption"] = v150,
			["status"] = v148 .. p126.online,
			["hall"] = v138,
			["tone"] = v151,
			["fill"] = v135 / v131
		}
	end,
	["reason"] = function(p152, p153) -- name: reason
		return not (p152 and p153[p152]) and (p153.Error or "SOMETHING WENT WRONG") or p153[p152]
	end,
	["pulse"] = function(p154) -- name: pulse
		return p154.upgrade == true and "class" or (p154.solo == true and ((p154.others or 0) > 0 or p154.friends == true) and "party" or nil)
	end
}
local v_u_156 = {
	["idle"] = true,
	["failed"] = true
}
function v_u_155.name(p157, p158) -- name: name
	local v159 = string.upper(p157)
	local v160 = utf8.len(v159)
	if v160 == nil then
		if p158 >= #v159 then
			return v159
		end
		local v161 = string.sub(v159, 1, p158)
		return string.gsub(v161, "%s+$", "") .. "\226\128\166"
	end
	if v160 <= p158 then
		return v159
	end
	local v162 = (utf8.offset(v159, p158 + 1) or #v159 + 1) - 1
	local v163 = string.sub(v159, 1, v162)
	return string.gsub(v163, "%s+$", "") .. "\226\128\166"
end
function v_u_155.count(p164) -- name: count
	local v165 = p164 ~= p164 and 0 or p164
	local v166 = math.floor(v165)
	local v167 = math.max(0, v166)
	if v167 < 1000 then
		return tostring(v167)
	end
	local v168 = v167 // 1000
	return ("%*K"):format((math.min(v168, 99)))
end
local function v_u_178(p169, p170) -- name: registerBefore
	local v171 = p169.wins ~= nil
	if v171 == (p170.wins ~= nil) then
		local v172 = p169.wins or 0
		local v173 = p170.wins or 0
		if v172 == v173 then
			local v174 = p169.games or 0
			local v175 = p170.games or 0
			if v174 == v175 then
				local v176 = string.upper(p169.name)
				local v177 = string.upper(p170.name)
				if v176 == v177 then
					return p169.userId < p170.userId
				else
					return v176 < v177
				end
			else
				return v174 < v175
			end
		else
			return v173 < v172
		end
	else
		return v171
	end
end
function v_u_155.register(p179, p180, p181, p182) -- name: register
	-- upvalues: (copy) v_u_1, (copy) v_u_178, (copy) v_u_155
	local v183 = p182 or v_u_1.screenText.register
	local v184 = v183.rows * v183.columns
	local v185 = table.clone(p179)
	table.sort(v185, v_u_178)
	local v186 = #v185
	local v187 = {}
	local v188 = 0
	for v189, v190 in v185 do
		local v191 = v190.wins
		if v191 == nil then
			v187[v189] = ""
		else
			if v189 == 1 or v185[v189 - 1].wins ~= v191 then
				v188 = v189
			end
			v187[v189] = tostring(v188)
		end
	end
	local v192 = nil
	for v193, v194 in v185 do
		if p180 == nil or v194.userId ~= p180 then
			continue
		end
		v192 = v193
	end
	local v195 = {}
	if v186 <= v184 then
		for v196 = 1, v186 do
			local v197 = v185[v196]
			local v198 = v196 == v192
			local v199 = v197.wins == nil and "\226\128\147" or v_u_155.count(v197.wins)
			local v200 = {
				["rank"] = v187[v196],
				["name"] = v_u_155.name(v197.name, v183.nameMax),
				["wins"] = v199,
				["me"] = v198
			}
			table.insert(v195, v200)
		end
		return {
			["rows"] = nil,
			["label"] = nil,
			["page"] = 1,
			["pages"] = 1,
			["total"] = nil,
			["rows"] = v195,
			["total"] = v186
		}
	end
	local v201 = {}
	for v202 = 1, v186 do
		if v202 == v192 then
			continue
		end
		table.insert(v201, v202)
	end
	if v192 then
		v184 = v184 - 1
	end
	local v203 = #v201 / v184
	local v204 = math.ceil(v203)
	local v205 = (p181 ~= p181 and 0 or p181) / v183.pageS
	local v206 = math.floor(v205) % v204 + 1
	local v207 = (v206 - 1) * v184 + 1
	local v208 = v206 * v184
	local v209 = #v201
	local v210 = {}
	for v211 = v207, math.min(v208, v209) do
		local v212 = v201[v211]
		table.insert(v210, v212)
	end
	local v213 = v210[1]
	local v214 = v210[#v210]
	local v215
	if v192 == nil or v213 >= v192 then
		v215 = false
	else
		v215 = v192 < v214
	end
	if v192 ~= nil and (v215 or (v192 == v213 - 1 or v192 == v214 + 1)) then
		table.insert(v210, v192)
		table.sort(v210)
		v215 = true
	end
	for _, v216 in v210 do
		local v217 = v185[v216]
		local v218 = v216 == v192
		local v219 = v217.wins == nil and "\226\128\147" or v_u_155.count(v217.wins)
		local v220 = {
			["rank"] = v187[v216],
			["name"] = v_u_155.name(v217.name, v183.nameMax),
			["wins"] = v219,
			["me"] = v218
		}
		table.insert(v195, v220)
	end
	if v192 ~= nil and not v215 then
		local v221 = v185[v192]
		local _ = v192 == v192
		local v222 = v221.wins == nil and "\226\128\147" or v_u_155.count(v221.wins)
		local v223 = v187[v192] == "" and "" or (" \194\183 #%*"):format(v187[v192])
		local v224 = {
			["rank"] = "",
			["name"] = nil,
			["wins"] = nil,
			["me"] = true,
			["name"] = ("%*%*"):format(v183.you, v223),
			["wins"] = v222
		}
		table.insert(v195, v224)
	end
	return {
		["rows"] = v195,
		["label"] = ("%*-%* %* %*"):format(v210[1], v210[#v210], v183.of, v186),
		["page"] = v206,
		["pages"] = v204,
		["total"] = v186
	}
end
function v_u_155.secondsLeft(p225, p226) -- name: secondsLeft
	local v227 = p225 - p226
	return (v227 ~= v227 or v227 <= 0) and 0 or math.ceil(v227)
end
function v_u_155.fill(p228, p_u_229, p_u_230) -- name: fill
	if p_u_229 ~= nil then
		p228 = string.gsub(p228, "{NAME}", function()
			-- upvalues: (copy) p_u_229
			return p_u_229
		end)
	end
	if p_u_230 ~= nil then
		p228 = string.gsub(p228, "{N}", function()
			-- upvalues: (copy) p_u_230
			local v231 = p_u_230
			return tostring(v231)
		end)
	end
	return p228
end
local function v_u_234(p232) -- name: sentOf
	local v233 = p232.sent
	return v233 == nil and (p232.outgoing and { p232.outgoing } or {}) or v233
end
local function v_u_247(p235, p236) -- name: circlesOf
	-- upvalues: (copy) v_u_1, (copy) v_u_234
	local v237 = v_u_1.party.maxSize - 1
	local v238 = math.max(1, v237)
	local v239 = v_u_1.party.inviteTtlS
	local v240 = {}
	if p235 ~= nil then
		if p235.id ~= nil then
			for v241 = 2, #p235.members do
				local v242 = p235.members[v241]
				local v243 = {
					["kind"] = "member",
					["userId"] = nil,
					["name"] = nil,
					["userId"] = v242.userId,
					["name"] = v242.name
				}
				table.insert(v240, v243)
			end
		end
		for _, v244 in v_u_234(p235) do
			local v245 = {
				["kind"] = "invited",
				["userId"] = nil,
				["name"] = nil,
				["share"] = nil,
				["userId"] = v244.userId,
				["name"] = v244.name
			}
			local v246 = (v244.expiresAt - p236) / v239
			v245.share = math.clamp(v246, 0, 1)
			table.insert(v240, v245)
		end
	end
	while v238 < #v240 do
		table.remove(v240)
	end
	while #v240 < v238 do
		table.insert(v240, {
			["kind"] = "free"
		})
	end
	return v240
end
function v_u_155.partySlot(p248, p249) -- name: partySlot
	-- upvalues: (copy) v_u_1, (copy) v_u_247, (copy) v_u_155, (copy) v_u_234
	local v250 = v_u_1.hud.slot.words
	local v251 = v_u_1.party.inviteTtlS
	local v252 = v_u_247(p248, p249)
	local v253 = {
		["mode"] = "solo",
		["title"] = nil,
		["sub"] = nil,
		["compactTitle"] = nil,
		["compactSub"] = nil,
		["badge"] = nil,
		["circles"] = nil,
		["title"] = v250.title,
		["sub"] = v250.sub,
		["compactTitle"] = v250.title,
		["compactSub"] = v250.compactSub,
		["badge"] = p248 and #p248.incoming or 0,
		["circles"] = v252
	}
	if p248 == nil then
		return v253
	end
	local v254 = p248.members[2]
	if p248.id ~= nil and v254 ~= nil then
		local v255 = #p248.members - 1
		return v255 == 1 and {
			["mode"] = "partner",
			["title"] = nil,
			["sub"] = nil,
			["compactTitle"] = nil,
			["compactSub"] = nil,
			["badge"] = 0,
			["partner"] = nil,
			["circles"] = nil,
			["title"] = v_u_155.name(v254.name, v250.nameMax),
			["sub"] = v250.partnerSub,
			["compactTitle"] = v_u_155.name(v254.name, v250.compactNameMax),
			["compactSub"] = v250.compactPartnerSub,
			["partner"] = v254.userId,
			["circles"] = v252
		} or {
			["mode"] = "partner",
			["title"] = nil,
			["sub"] = nil,
			["compactTitle"] = nil,
			["compactSub"] = nil,
			["badge"] = 0,
			["partner"] = nil,
			["circles"] = nil,
			["title"] = v_u_155.fill(v250.partyTitle, nil, #p248.members),
			["sub"] = v_u_155.fill(v250.partySub, v_u_155.name(v254.name, v250.compactNameMax), v255 - 1),
			["compactTitle"] = v250.compactPartyTitle,
			["compactSub"] = v_u_155.fill(v250.compactPartySub, nil, #p248.members),
			["partner"] = v254.userId,
			["circles"] = v252
		}
	end
	local v256 = v_u_234(p248)
	local v257 = v256[1]
	if v257 == nil then
		return v253
	end
	local v258 = v_u_155.secondsLeft(v257.expiresAt, p249)
	local v259 = #v256 > 1
	local v260 = {
		["mode"] = "invited",
		["title"] = nil,
		["sub"] = nil,
		["compactTitle"] = nil,
		["compactSub"] = nil,
		["badge"] = nil,
		["share"] = nil,
		["circles"] = nil,
		["title"] = v250.invited
	}
	local v261
	if v259 then
		v261 = v_u_155.fill(v250.invitedManySub, nil, #v256)
	else
		v261 = v_u_155.fill(v250.invitedSub, v_u_155.name(v257.name, v250.nameMax), v258)
	end
	v260.sub = v261
	v260.compactTitle = v250.invited
	local v262
	if v259 then
		v262 = v_u_155.fill(v250.invitedManySub, nil, #v256)
	else
		v262 = v_u_155.name(v257.name, v250.compactNameMax)
	end
	v260.compactSub = v262
	v260.badge = #p248.incoming
	local v263 = (v257.expiresAt - p249) / v251
	v260.share = math.clamp(v263, 0, 1)
	v260.circles = v252
	return v260
end
function v_u_155.sortContestants(p264, p_u_265, p266, p_u_267) -- name: sortContestants
	local v_u_268 = {}
	if p266 then
		for _, v269 in p266 do
			v_u_268[v269] = true
		end
	end
	local v270 = table.clone(p264)
	table.sort(v270, function(p271, p272)
		-- upvalues: (copy) p_u_265, (copy) p_u_267, (copy) v_u_268
		local v273 = p_u_265(p271)
		local v274 = p_u_265(p272)
		local v275 = (p_u_267 == nil or v273.userId ~= p_u_267) and (v_u_268[v273.userId] and 1 or 2) or 0
		local v276 = (p_u_267 == nil or v274.userId ~= p_u_267) and (v_u_268[v274.userId] and 1 or 2) or 0
		if v275 == v276 then
			local v277 = string.upper(v273.name)
			local v278 = string.upper(v274.name)
			if v277 == v278 then
				return v273.userId < v274.userId
			else
				return v277 < v278
			end
		else
			return v275 < v276
		end
	end)
	return v270
end
function v_u_155.slotTap(p279) -- name: slotTap
	return p279.partnered and "partner" or (p279.incoming > 0 and "invites" or (p279.others <= 0 and p279.canInvite and "invite" or "panel"))
end
function v_u_155.partyRow(p280, p281, p282) -- name: partyRow
	-- upvalues: (copy) v_u_1, (copy) v_u_156, (copy) v_u_234, (copy) v_u_155
	local v283 = v_u_1.hud.panel.labels
	local v284 = p281.partyId
	if v284 ~= nil and v284 ~= "" then
		return {
			["kind"] = "inParty",
			["label"] = nil,
			["enabled"] = false,
			["label"] = v283.inParty
		}
	end
	local v285 = p281.queueState
	if v285 ~= nil and not v_u_156[v285] then
		return {
			["kind"] = "inQueue",
			["label"] = nil,
			["enabled"] = false,
			["label"] = v283.inQueue
		}
	end
	for _, v286 in v_u_234(p280.view) do
		if v286.userId ~= p281.userId then
			continue
		end
		return {
			["kind"] = "invited",
			["label"] = nil,
			["enabled"] = false,
			["label"] = v_u_155.fill(v283.invited, nil, v_u_155.secondsLeft(v286.expiresAt, p282))
		}
	end
	return v_u_156[p280.state] and {
		["kind"] = "invite",
		["label"] = nil,
		["enabled"] = true,
		["label"] = v283.invite
	} or {
		["kind"] = "locked",
		["label"] = nil,
		["enabled"] = false,
		["label"] = v283.invite
	}
end
function v_u_155.partyLocked(p287) -- name: partyLocked
	-- upvalues: (copy) v_u_156
	return not v_u_156[p287]
end
function v_u_155.notice(p288, p289) -- name: notice
	-- upvalues: (copy) v_u_1, (copy) v_u_155
	local v290 = v_u_1.party.notices[p288]
	if v290 == nil then
		return nil
	end
	local v291 = v_u_155.name(p289, v_u_1.hud.invite.nameMax)
	local v292 = v290.sub
	local v293 = {
		["text"] = v_u_155.fill(v290.title, v291)
	}
	local v294
	if v292 then
		v294 = v_u_155.fill(v292, v291)
	else
		v294 = nil
	end
	v293.sub = v294
	v293.tone = v290.tone
	return v293
end
return v_u_155