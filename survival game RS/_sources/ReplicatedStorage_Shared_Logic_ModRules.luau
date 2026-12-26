local v_u_1 = require("../Config/Anticheat")
local v_u_2 = require("../Config/Moderation")
local v_u_3 = require("./Hash")
local v_u_4 = require("./ModData")
require("../Types/Moderation")
local v_u_43 = {
	["REACH"] = "reach",
	["rules"] = function() -- name: rules
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		local v5 = {
			["keep"] = table.clone(v_u_2.keep),
			["report"] = {
				["reasons"] = table.clone(v_u_2.report.reasons),
				["movement"] = table.clone(v_u_2.report.movement),
				["perSubjectHours"] = v_u_2.report.perSubjectHours,
				["perHour"] = v_u_2.report.perHour,
				["credible"] = table.clone(v_u_2.report.credible)
			},
			["auto"] = {
				["enabled"] = v_u_2.auto.enabled,
				["windowDays"] = v_u_2.auto.windowDays,
				["severeMatches"] = v_u_2.auto.severeMatches,
				["reporters"] = v_u_2.auto.reporters,
				["lengths"] = table.clone(v_u_2.auto.lengths),
				["reason"] = v_u_2.auto.reason
			},
			["appeal"] = table.clone(v_u_2.appeal),
			["severe"] = table.clone(v_u_1.severe),
			["reachBan"] = {
				["auto"] = v_u_1.reachBan.auto,
				["severeClaims"] = v_u_1.reachBan.severeClaims,
				["reasons"] = table.clone(v_u_1.reachBan.reasons)
			}
		}
		return v5
	end,
	["credible"] = function(p6, p7, p8) -- name: credible
		local v9
		if p8.report.credible.games <= p6 then
			v9 = p8.report.credible.ageDays <= p7
		else
			v9 = false
		end
		return v9
	end,
	["report"] = function(p10, p11, p12, p13) -- name: report
		-- upvalues: (copy) v_u_4
		local v14 = p12 - p13.report.perSubjectHours * 3600
		for _, v15 in p10.reports do
			if v15.by ~= p11.by or v14 >= v15.at then
				continue
			end
			return false, "Already"
		end
		local v16 = p10.reports
		local v17 = table.clone
		table.insert(v16, v17(p11))
		v_u_4.capReports(p10.reports, p13.keep.reports, p13.report.movement)
		return true, nil
	end,
	["flag"] = function(p18, p19, p20, p21) -- name: flag
		local v22 = table.clone(p19)
		if v22.at <= 0 then
			v22.at = p20
		end
		for v23, v24 in p18.flags do
			if v24.m ~= v22.m then
				continue
			end
			local v25 = v24.at
			local v26 = v22.at
			v22.at = math.min(v25, v26)
			p18.flags[v23] = v22
			return
		end
		local v27 = p18.flags
		table.insert(v27, v22)
		local v28 = p18.flags
		local v29 = p21.keep.flags
		while v29 < #v28 do
			table.remove(v28, 1)
		end
	end,
	["severe"] = function(p30, p31) -- name: severe
		return p30.fu + p30.hc >= p31.severe.flyIncidents and true or p30.hv >= p31.severe.hoverS
	end,
	["severeReach"] = function(p32, p33) -- name: severeReach
		return (p32.re or 0) >= p33.reachBan.severeClaims
	end,
	["active"] = function(p34, p35) -- name: active
		local v36 = p34.ban
		if v36 and (v36.untilAt == 0 or p35 < v36.untilAt) then
			return v36
		else
			return nil
		end
	end,
	["id"] = function(...) -- name: id
		-- upvalues: (copy) v_u_3, (copy) v_u_2
		local v37 = v_u_3.digest()
		for v38 = 1, select("#", ...) do
			local v39 = select(v38, ...)
			if type(v39) == "number" then
				v_u_3.num(v37, v39)
			else
				v_u_3.str(v37, v39)
			end
		end
		local v40 = string.upper
		local v41 = v_u_3.hex(v37)
		local v42 = v_u_2.ban.idChars
		return v40((string.sub(v41, 1, v42)))
	end
}
local function v_u_50(p44, p45, p46) -- name: snapshot
	-- upvalues: (copy) v_u_43
	local v47 = v_u_43.evidence(p44, p46)
	local v48 = v_u_43.active(p44, p45)
	if v47.items ~= 0 or not (v48 and v48.ev) then
		return {
			["severe"] = v47.severe,
			["reach"] = v47.reach,
			["suspect"] = v47.suspect,
			["worst"] = v47.worst,
			["hoverS"] = v47.hoverS,
			["speed"] = v47.speed,
			["noclip"] = v47.noclip,
			["rejects"] = v47.rejects,
			["reporters"] = v47.reporters,
			["reasons"] = v47.reasons
		}
	end
	local v49 = table.clone(v48.ev)
	v49.reasons = table.clone(v49.reasons)
	return v49
end
function v_u_43.ban(p51, p52, p53, p54, p55) -- name: ban
	-- upvalues: (copy) v_u_50, (copy) v_u_43, (copy) v_u_2
	local v56 = v_u_50(p51, p53, p55 or v_u_43.rules())
	local v57 = p51.ban
	if v57 then
		local v58
		if v57.untilAt == 0 or v57.untilAt > p53 then
			v58 = p53
		else
			v58 = v57.untilAt
		end
		v57.endedAt = v58
		local v59 = p51.history
		table.insert(v59, v57)
		local v60 = p51.history
		local v61 = v_u_2.keep.history
		while v61 < #v60 do
			table.remove(v60, 1)
		end
	end
	local v62 = p52.seconds
	local v63 = math.floor(v62)
	local v64 = math.max(0, v63)
	local v65 = {
		["id"] = nil,
		["at"] = nil,
		["untilAt"] = nil,
		["reason"] = nil,
		["note"] = nil,
		["by"] = nil,
		["src"] = nil,
		["appeal"] = nil,
		["ev"] = nil,
		["endedAt"] = nil,
		["id"] = p54,
		["at"] = p53,
		["untilAt"] = v64 == 0 and 0 or p53 + v64,
		["reason"] = p52.reason,
		["note"] = p52.note,
		["by"] = p52.by,
		["src"] = p52.src,
		["ev"] = v56
	}
	p51.ban = v65
	p51.clearedAt = p53
	p51.notice = nil
	return v65
end
local function v_u_80(p66, p67, p68, p69, p70) -- name: meets
	local v71 = p67 - p68.auto.windowDays * 86400
	local v72 = p66.clearedAt
	local v73 = math.max(v71, v72)
	local v74 = {}
	local v75 = 0
	for _, v76 in p66.flags do
		if v73 >= v76.at or (v74[v76.m] or not p69(v76, p68)) then
			continue
		end
		v74[v76.m] = true
		v75 = v75 + 1
	end
	if v75 < p68.auto.severeMatches then
		return false
	end
	local v77 = {}
	local v78 = 0
	for _, v79 in p66.reports do
		if v73 >= v79.at or (not v79.c or (v77[v79.by] or table.find(p70, v79.r) == nil)) then
			continue
		end
		v77[v79.by] = true
		v78 = v78 + 1
	end
	return p68.auto.reporters <= v78
end
function v_u_43.autoBan(p81, p82, p83, p84, p85) -- name: autoBan
	-- upvalues: (copy) v_u_43, (copy) v_u_80
	if not p83.auto.enabled or (p84 or v_u_43.active(p81, p82) ~= nil) then
		return nil
	end
	local v86
	if v_u_80(p81, p82, p83, v_u_43.severe, p83.report.movement) then
		v86 = p83.auto.reason
	else
		if not (p83.reachBan.auto and v_u_80(p81, p82, p83, v_u_43.severeReach, p83.reachBan.reasons)) then
			return nil
		end
		v86 = v_u_43.REACH
	end
	local v87 = p83.auto.lengths
	local v88 = p81.autoBans + 1
	local v89 = #v87
	local v90 = v87[math.min(v88, v89)] or 0
	local v91 = v_u_43.ban(p81, {
		["seconds"] = nil,
		["reason"] = nil,
		["by"] = 0,
		["src"] = "auto",
		["note"] = nil,
		["seconds"] = v90,
		["reason"] = v86
	}, p82, p85 or v_u_43.id("auto", p82, p81.autoBans, #p81.flags, #p81.reports), p83)
	p81.autoBans = p81.autoBans + 1
	return v91
end
function v_u_43.view(p92, p93, p94, p95) -- name: view
	-- upvalues: (copy) v_u_43, (copy) v_u_80
	local v96 = v_u_43.active(p92, p93)
	if v96 == nil then
		local v97 = p94 ~= nil and not (p94.reachBan.auto or p95)
		if v97 then
			v97 = v_u_80(p92, p93, p94, v_u_43.severeReach, p94.reachBan.reasons)
		end
		return nil, v97
	end
	local v98 = v96.appeal
	local v99 = v98 and v98.state == "open" and "open" or (v98 and v98.state == "upheld" and "upheld" or "none")
	local v100 = v96.reason
	local v101 = v96.src == "auto" and (v100 == v_u_43.REACH and "autoReach" or "auto") or v100
	return {
		["id"] = v96.id,
		["reason"] = v101,
		["at"] = v96.at,
		["untilAt"] = v96.untilAt,
		["appeal"] = v99
	}, false
end
function v_u_43.expire(p102, p103) -- name: expire
	-- upvalues: (copy) v_u_2
	local v104 = p102.ban
	if v104 == nil or (v104.untilAt == 0 or p103 < v104.untilAt) then
		return false
	end
	v104.endedAt = v104.untilAt
	local v105 = p102.history
	table.insert(v105, v104)
	local v106 = p102.history
	local v107 = v_u_2.keep.history
	while v107 < #v106 do
		table.remove(v106, 1)
	end
	p102.ban = nil
	p102.platform = nil
	return true
end
function v_u_43.appeal(p108, p109, p110, p111) -- name: appeal
	-- upvalues: (copy) v_u_43
	local v112 = v_u_43.active(p108, p110)
	if v112 == nil then
		return false, "NotBanned"
	else
		local v113 = v112.appeal
		if v113 then
			local v114 = false
			if v113.state == "upheld" then
				return v114, "Denied"
			else
				return v114, "Already"
			end
		else
			local v115 = string.gsub(string.gsub(p109, "^%s+", ""), "%s+$", "")
			local v116 = utf8.len(v115) or #v115
			if v116 < p111.appeal.min then
				return false, "Short"
			end
			if p111.appeal.max < v116 then
				return false, "BadRequest"
			end
			v112.appeal = {
				["at"] = nil,
				["text"] = nil,
				["state"] = "open",
				["by"] = nil,
				["decidedAt"] = nil,
				["at"] = p110,
				["text"] = v115
			}
			return true, nil
		end
	end
end
function v_u_43.lift(p117, _, p118) -- name: lift
	-- upvalues: (copy) v_u_2
	local v119 = p117.ban
	if v119 == nil then
		return false
	end
	v119.endedAt = p118
	if v119.src == "auto" then
		local v120 = p117.autoBans - 1
		p117.autoBans = math.max(0, v120)
	end
	local v121 = p117.history
	table.insert(v121, v119)
	local v122 = p117.history
	local v123 = v_u_2.keep.history
	while v123 < #v122 do
		table.remove(v122, 1)
	end
	p117.ban = nil
	p117.clearedAt = p118
	p117.platform = nil
	return true
end
function v_u_43.decide(p124, p125, p126, p127) -- name: decide
	-- upvalues: (copy) v_u_43
	if p125 ~= "lift" and p125 ~= "uphold" then
		return false, "BadRequest"
	end
	local v128 = v_u_43.active(p124, p127)
	local v129
	if v128 then
		v129 = v128.appeal
	else
		v129 = nil
	end
	if v129 == nil or v129.state ~= "open" then
		return false, "NoAppeal"
	end
	v129.by = p126
	v129.decidedAt = p127
	if p125 == "lift" then
		v129.state = "lifted"
		v_u_43.lift(p124, p126, p127)
	else
		v129.state = "upheld"
	end
	return true, nil
end
function v_u_43.clear(p130, p131) -- name: clear
	local v132 = p130.clearedAt
	p130.clearedAt = math.max(v132, p131)
end
function v_u_43.prune(p133, p134, p135) -- name: prune
	-- upvalues: (copy) v_u_4
	local v136 = p135.keep
	local v137 = p134 - v136.flagDays * 86400
	local v138 = {}
	for _, v139 in p133.flags do
		if v137 >= v139.at then
			continue
		end
		table.insert(v138, v139)
	end
	local v140 = v136.flags
	while v140 < #v138 do
		table.remove(v138, 1)
	end
	p133.flags = v138
	local v141 = p134 - v136.reportDays * 86400
	local v142 = {}
	for _, v143 in p133.reports do
		if v141 >= v143.at then
			continue
		end
		table.insert(v142, v143)
	end
	v_u_4.capReports(v142, v136.reports, p135.report.movement)
	p133.reports = v142
	local v144 = p133.history
	local v145 = v136.history
	while v145 < #v144 do
		table.remove(v144, 1)
	end
end
function v_u_43.evidence(p146, p147) -- name: evidence
	-- upvalues: (copy) v_u_43
	local v148 = p146.clearedAt
	local v149 = {
		["lastAt"] = 0,
		["items"] = 0,
		["severe"] = 0,
		["fly"] = 0,
		["hoverS"] = 0,
		["speed"] = 0,
		["noclip"] = 0,
		["rejects"] = 0,
		["reach"] = 0,
		["suspect"] = 0,
		["worst"] = 0,
		["reporters"] = 0,
		["reasons"] = nil,
		["reasons"] = {}
	}
	local v150 = {}
	for _, v151 in p146.flags do
		if v148 >= v151.at then
			continue
		end
		local v152 = v149.lastAt
		local v153 = v151.at
		v149.lastAt = math.max(v152, v153)
		v149.items = v149.items + 1
		if not v150[v151.m] and v_u_43.severe(v151, p147) then
			v150[v151.m] = true
			v149.severe = v149.severe + 1
		end
		v149.fly = v149.fly + (v151.fu + v151.hc)
		v149.hoverS = v149.hoverS + v151.hv
		v149.speed = v149.speed + v151.sp
		v149.noclip = v149.noclip + v151.nc
		v149.rejects = v149.rejects + (v151.br + v151.cr + v151.rx)
		v149.reach = v149.reach + (v151.re or 0)
		v149.suspect = v149.suspect + (v151.rs or 0)
		local v154 = v149.worst
		local v155 = v151.rw or 0
		v149.worst = math.max(v154, v155)
	end
	local v156 = v149.hoverS * 10 + 0.5
	v149.hoverS = math.floor(v156) / 10
	local v157 = {}
	local v158 = {}
	for _, v159 in p146.reports do
		if v148 >= v159.at then
			continue
		end
		local v160 = v149.lastAt
		local v161 = v159.at
		v149.lastAt = math.max(v160, v161)
		v149.items = v149.items + 1
		if not v157[v159.by] then
			v157[v159.by] = true
			v149.reporters = v149.reporters + 1
		end
		local v162 = ("%*:%*"):format(v159.r, v159.by)
		if v158[v162] then
			continue
		end
		v158[v162] = true
		v149.reasons[v159.r] = (v149.reasons[v159.r] or 0) + 1
	end
	local v163 = p146.ban
	if v163 then
		local v164 = v149.lastAt
		local v165 = v163.at
		v149.lastAt = math.max(v164, v165)
		if v163.appeal then
			local v166 = v149.lastAt
			local v167 = v163.appeal.at
			v149.lastAt = math.max(v166, v167)
		end
	end
	return v149
end
function v_u_43.topReason(p168, p169) -- name: topReason
	-- upvalues: (copy) v_u_43
	local v170 = v_u_43.evidence(p168, p169).reasons
	local v171 = 0
	local v172 = nil
	for _, v173 in p169.report.reasons do
		local v174 = v170[v173] or 0
		if v171 >= v174 then
			continue
		end
		v172 = v173
		v171 = v174
	end
	return v172
end
function v_u_43.underRate(p175, p176, p177) -- name: underRate
	local v178 = p176 - 3600
	local v179 = 1
	while v179 <= #p175 do
		if p175[v179] <= v178 then
			table.remove(p175, v179)
		else
			v179 = v179 + 1
		end
	end
	return #p175 < p177.report.perHour
end
function v_u_43.lengthOf(p180) -- name: lengthOf
	if p180.untilAt == 0 then
		return 0
	end
	local v181 = p180.untilAt - p180.at
	return math.max(0, v181)
end
function v_u_43.modReason(p182) -- name: modReason
	-- upvalues: (copy) v_u_2
	local v183 = v_u_2.analytics.reasons
	return v183[p182] or v183.other
end
function v_u_43.modLength(p184) -- name: modLength
	-- upvalues: (copy) v_u_2
	if p184 <= 0 then
		return v_u_2.analytics.perm
	end
	for _, v185 in v_u_2.analytics.lengths do
		if v185.fromS > p184 then
			continue
		end
		return v185.word
	end
	return v_u_2.analytics.lengths[#v_u_2.analytics.lengths].word
end
return v_u_43