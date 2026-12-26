local v_u_1 = require("../Config/PatchNotes")
local v_u_2 = {}
local v_u_3 = v_u_1.mark .. "."
local v_u_4 = v_u_1.due .. "."
local v_u_5 = v_u_1.auto
local v_u_6 = v_u_1.key
local v_u_7 = v_u_1.panel
local v_u_8 = v_u_1.notify
function v_u_2.validId(p9) -- name: validId
	-- upvalues: (copy) v_u_1
	local v10
	if type(p9) == "string" and (#p9 > 0 and #p9 <= v_u_1.idMax) then
		v10 = string.match(p9, "^%l[%l%d]*$") ~= nil
	else
		v10 = false
	end
	return v10
end
function v_u_2.newest(p11) -- name: newest
	-- upvalues: (copy) v_u_1
	return (p11 or v_u_1.updates)[1]
end
function v_u_2.find(p12, p13) -- name: find
	-- upvalues: (copy) v_u_1
	if type(p12) ~= "string" then
		return nil
	end
	for _, v14 in p13 or v_u_1.updates do
		if v14.id ~= p12 then
			continue
		end
		return v14
	end
	return nil
end
function v_u_2.markId(p15) -- name: markId
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	if type(p15) == "string" then
		local v16 = #v_u_3
		if string.sub(p15, 1, v16) == v_u_3 then
			local v17 = #v_u_3 + 1
			local v18 = string.sub(p15, v17)
			local v19
			if type(v18) == "string" and (#v18 > 0 and #v18 <= v_u_1.idMax) then
				v19 = string.match(v18, "^%l[%l%d]*$") ~= nil
			else
				v19 = false
			end
			if v19 then
				return v18
			else
				return nil
			end
		end
	end
	return nil
end
function v_u_2.status(p20, p21) -- name: status
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v22 = p21 or v_u_1.updates
	local v23 = v22[1]
	local v24 = "None"
	for _, v25 in p20 or {} do
		local v26 = v_u_2.markId(v25)
		if v26 == nil then
			continue
		end
		if v_u_2.find(v26, v22) == nil then
			return "Later"
		end
		if v23 and v26 == v23.id then
			v24 = "Current"
		else
			if v24 ~= "None" then
				continue
			end
			v24 = "Older"
		end
	end
	return v24
end
function v_u_2.returning(p27, p28, p29) -- name: returning
	if p27.due == true then
		return true
	end
	local v30 = p27.games
	local v31
	if type(v30) == "number" then
		v31 = v30 > 0
	else
		v31 = false
	end
	if type(p29) ~= "number" or p29 <= 0 then
		if not v31 then
			local v32 = p27.since
			if type(v32) == "number" and v32 > 0 then
				v31 = v32 < p28
			else
				v31 = false
			end
		end
		return v31
	end
	local v33 = math.min(p29, p28)
	local v34 = p27.since
	local v35
	if type(v34) == "number" and v34 > 0 then
		v35 = v34 < v33
	else
		v35 = false
	end
	if not v35 then
		local v36 = p27.lastAt
		local v37
		if type(v36) == "number" and v36 > 0 then
			v37 = v36 < v33
		else
			v37 = false
		end
		if not v37 then
			local v38 = p27.owned
			local v39
			if type(v38) == "number" and v38 > 0 then
				v39 = v38 < v33
			else
				v39 = false
			end
			if not v39 then
				if v31 then
					v31 = p27.lastAt == 0
				end
				return v31
			end
		end
	end
	return true
end
function v_u_2.decide(p40, p41) -- name: decide
	return (p40 == "Current" or p40 == "Later") and "Skip" or ((p40 == "Older" or p41) and "Show" or "Silent")
end
function v_u_2.writeMark(p42, p43, p44) -- name: writeMark
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
	local v45 = p44 or v_u_1.updates
	local v46 = v45[1]
	if v46 == nil or p43 ~= v46.id then
		return false
	end
	local v47 = v_u_2.status(p42, v45)
	if v47 == "Current" or v47 == "Later" then
		return false
	end
	for v48 = #p42, 1, -1 do
		if v_u_2.markId(p42[v48]) == nil and v_u_2.dueId(p42[v48]) == nil then
			continue
		end
		table.remove(p42, v48)
	end
	local v49 = v_u_3 .. v46.id
	table.insert(p42, v49)
	return true
end
function v_u_2.dueMark(p50) -- name: dueMark
	-- upvalues: (copy) v_u_4
	return v_u_4 .. p50
end
function v_u_2.dueId(p51) -- name: dueId
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	if type(p51) == "string" then
		local v52 = #v_u_4
		if string.sub(p51, 1, v52) == v_u_4 then
			local v53 = #v_u_4 + 1
			local v54 = string.sub(p51, v53)
			local v55
			if type(v54) == "string" and (#v54 > 0 and #v54 <= v_u_1.idMax) then
				v55 = string.match(v54, "^%l[%l%d]*$") ~= nil
			else
				v55 = false
			end
			if v55 then
				return v54
			else
				return nil
			end
		end
	end
	return nil
end
function v_u_2.isDue(p56, p57) -- name: isDue
	-- upvalues: (copy) v_u_4
	if p56 == nil or p57 == nil then
		return false
	else
		return table.find(p56, v_u_4 .. p57) ~= nil
	end
end
function v_u_2.writeDue(p58, p59, p60) -- name: writeDue
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_4
	local v61 = p60 or v_u_1.updates
	local v62 = v61[1]
	if v62 == nil or (p59 ~= v62.id or v_u_2.isDue(p58, v62.id)) then
		return false
	end
	local v63 = v_u_2.status(p58, v61)
	if v63 == "Current" or v63 == "Later" then
		return false
	end
	for v64 = #p58, 1, -1 do
		if v_u_2.dueId(p58[v64]) == nil then
			continue
		end
		table.remove(p58, v64)
	end
	local v65 = v_u_4 .. v62.id
	table.insert(p58, v65)
	return true
end
function v_u_2.dueChange(p_u_66) -- name: dueChange
	-- upvalues: (copy) v_u_2
	return function(p67)
		-- upvalues: (ref) v_u_2, (copy) p_u_66
		v_u_2.writeDue(p67.marks, p_u_66)
	end
end
function v_u_2.ownedSince(p68) -- name: ownedSince
	local v69 = 0
	if type(p68) ~= "table" then
		return v69
	end
	for _, v70 in p68 do
		local v71
		if type(v70) == "table" then
			v71 = v70.at
		else
			v71 = nil
		end
		if type(v71) ~= "number" or (v71 <= 0 or v69 ~= 0 and v71 >= v69) then
			continue
		end
		v69 = v71
	end
	return v69
end
function v_u_2.markChange(p_u_72) -- name: markChange
	-- upvalues: (copy) v_u_2
	return function(p73)
		-- upvalues: (ref) v_u_2, (copy) p_u_72
		v_u_2.writeMark(p73.marks, p_u_72)
	end
end
function v_u_2.wire(p74, p75) -- name: wire
	-- upvalues: (copy) v_u_1
	local v76 = {}
	local v77
	if p74 then
		local v78
		if type(p74) == "string" and (#p74 > 0 and #p74 <= v_u_1.idMax) then
			v78 = string.match(p74, "^%l[%l%d]*$") ~= nil
		else
			v78 = false
		end
		v77 = not v78 and "" or p74
	else
		v77 = ""
	end
	v76.a = v77
	if p75 == true then
		v76.n = true
	end
	return v76
end
function v_u_2.parse(p79) -- name: parse
	-- upvalues: (copy) v_u_1
	if type(p79) ~= "table" then
		return nil
	end
	local v80 = p79.a
	if type(v80) ~= "string" then
		return nil
	end
	local v81 = {}
	if v80 == "" then
		v80 = nil
	else
		local v82
		if type(v80) == "string" and (#v80 > 0 and #v80 <= v_u_1.idMax) then
			v82 = string.match(v80, "^%l[%l%d]*$") ~= nil
		else
			v82 = false
		end
		if not v82 then
			v80 = nil
		end
	end
	v81.auto = v80
	if p79.n == true then
		v81.notify = true
	end
	return v81
end
function v_u_2.action(p83, p84, p85) -- name: action
	-- upvalues: (copy) v_u_8
	if p83 == true and v_u_8.enabled then
		return p85 == true and "wait" or (p84 == true and "notify" or nil)
	else
		return nil
	end
end
function v_u_2.lines(p86, p87, p88) -- name: lines
	local v89 = {}
	for _, v90 in p86.lines do
		local v91
		if p88 == nil or v90.untilAt == nil then
			v91 = false
		else
			v91 = v90.untilAt <= p88
		end
		if v90.only ~= nil and v90.only ~= p87 or v91 then
			continue
		end
		table.insert(v89, v90)
	end
	return v89
end
function v_u_2.escape(p92) -- name: escape
	local v93 = string.gsub(p92, "&", "&amp;")
	local v94 = string.gsub(v93, "<", "&lt;")
	local v95 = string.gsub(v94, ">", "&gt;")
	return string.gsub(v95, "\"", "&quot;")
end
function v_u_2.rich(p96, p97) -- name: rich
	-- upvalues: (copy) v_u_2
	local v98 = ("<font color=\"%*\">%*</font>"):format(p97.head, (v_u_2.escape(p96.head)))
	if p96.text == "" then
		return v98
	else
		return ("%*  <font color=\"%*\">%*</font>"):format(v98, p97.text, (v_u_2.escape(p96.text)))
	end
end
function v_u_2.quiet(p99, p100, p101) -- name: quiet
	if p100 then
		return nil
	else
		return p99 or p101
	end
end
function v_u_2.due(p102, p103, p104) -- name: due
	-- upvalues: (copy) v_u_5
	if p103 == nil or p104 == nil then
		return false
	end
	local v105
	if p102 - p103 >= v_u_5.afterCoverS then
		v105 = p102 - p104 >= v_u_5.quietS
	else
		v105 = false
	end
	return v105
end
function v_u_2.keyPlace(p106, p107, p108) -- name: keyPlace
	-- upvalues: (copy) v_u_6
	local v109 = p106.settingsFace
	local v110 = p106.settings
	local v111 = v109.h
	local v112 = v111 + math.max(0, p108) + v_u_6.padRight
	local v113 = v_u_6.gap
	if p107.touch then
		local v114 = v110.w - v109.w
		v113 = math.max(v113, v114)
	end
	local v115 = {
		["x"] = v109.x + v109.w + v113,
		["y"] = v109.y,
		["w"] = v112,
		["h"] = v111
	}
	local v116 = {
		["x"] = v115.x,
		["y"] = v115.y,
		["w"] = v115.w,
		["h"] = v115.h
	}
	if p107.touch then
		local v117 = v110.h
		local v118 = math.max(v111, v117)
		local v119 = v115.x - (v110.w - v109.w) / 2
		local v120 = v110.x + v110.w
		local v121 = math.max(v119, v120)
		v116 = {
			["x"] = v121
		}
		local v122 = v115.y + (v111 - v118) / 2
		v116.y = math.max(v122, 0)
		v116.w = v115.x + v115.w - v121 + (v110.w - v109.w) / 2
		v116.h = v118
	end
	local v123 = p107.rightLimit or p107.w
	if v123 < v116.x + v116.w then
		local v124 = v115.w
		local v125 = v123 - v116.x
		v116.w = math.max(v124, v125)
	end
	return {
		["face"] = v115,
		["target"] = v116,
		["word"] = {
			["x"] = v115.x + v111,
			["y"] = v115.y,
			["w"] = math.max(0, p108),
			["h"] = v111
		}
	}
end
function v_u_2.panel(p126) -- name: panel
	-- upvalues: (copy) v_u_7
	local v127 = v_u_7.margin
	local v128 = v_u_7.width
	local v129 = p126.safeW - 2 * v127
	local v130 = math.max(0, v129)
	local v131 = math.min(v128, v130)
	local v132 = p126.safeH - 2 * v127
	local v133 = p126.safeH * v_u_7.heightShare
	local v134 = math.min(v132, v133)
	local v135 = v_u_7.titleBand + 2 * v_u_7.padding
	local v136 = math.max(v135, v134)
	return {
		["x"] = (p126.safeW - v131) / 2,
		["y"] = v127,
		["w"] = v131,
		["maxH"] = v136
	}
end
function v_u_2.top(p137, p138) -- name: top
	-- upvalues: (copy) v_u_7
	local v139 = v_u_7.margin
	local v140 = (p137.safeH - p138) / 2
	return math.max(v139, v140)
end
return v_u_2