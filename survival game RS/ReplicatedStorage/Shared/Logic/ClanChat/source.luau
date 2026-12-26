local v_u_1 = require("./ClanSafe")
local v_u_2 = require("../Config/ClanRules")
require("../Types/Clan")
local v_u_3 = require("../Config/ClanUi")
local v_u_4 = {}
local function v_u_10(p5) -- name: idList
	-- upvalues: (copy) v_u_2
	if type(p5) ~= "table" then
		return nil
	end
	local v6 = 0
	local v7 = {}
	local v8 = {}
	for _, v9 in p5 do
		v6 = v6 + 1
		if type(v9) ~= "string" then
			return nil
		end
		if v7[v9] or #v9 <= 0 then
			continue
		end
		v7[v9] = true
		table.insert(v8, v9)
	end
	if v6 ~= #p5 then
		return nil
	end
	table.sort(v8)
	while #v8 > v_u_2.chat.groups do
		table.remove(v8)
	end
	return v8
end
function v_u_4.groups(p11, p12) -- name: groups
	-- upvalues: (copy) v_u_10, (copy) v_u_4
	if type(p11) == "table" then
		local v13 = v_u_10(p11)
		if v13 then
			return v13
		else
			if p12 ~= nil then
				local v14 = p11[p12] or p11[tostring(p12)]
				if v14 ~= nil then
					return v_u_4.groups(v14, nil)
				end
			end
			local v15 = p11[1]
			if type(v15) == "table" then
				local v16 = v_u_10(v15)
				if v16 then
					return v16
				end
				local v17 = v15.ChatGroups or v15.chatGroups or (v15.Groups or v15.groups)
				if v17 ~= nil then
					return v_u_10(v17)
				end
			end
			local v18 = p11.ChatGroups or p11.chatGroups or (p11.Groups or p11.groups)
			if v18 == nil then
				return nil
			else
				return v_u_10(v18)
			end
		end
	else
		return nil
	end
end
function v_u_4.overlap(p19, p20) -- name: overlap
	if p19 == nil or p20 == nil then
		return false
	end
	local v21 = {}
	for _, v22 in p19 do
		v21[v22] = true
	end
	for _, v23 in p20 do
		if not v21[v23] then
			continue
		end
		return true
	end
	return false
end
local v_u_24 = {
	["ChatGroups"] = true,
	["chatGroups"] = true,
	["Groups"] = true,
	["groups"] = true
}
function v_u_4.redact(p25, p26) -- name: redact
	-- upvalues: (copy) v_u_24, (copy) v_u_4
	if type(p25) == "string" or type(p25) == "number" then
		return "#"
	end
	if type(p25) ~= "table" then
		return p25
	end
	local v27 = p26 or 0
	if v27 > 4 then
		return "{...}"
	end
	local v28 = #p25
	local v29 = 0
	local v30 = {}
	for v34, v32 in p25 do
		local v33
		if type(v34) == "number" and (v34 >= 1 and v34 <= v28) then
			v33 = v34 % 1 == 0
		else
			v33 = false
		end
		if not v33 and (type(v34) ~= "string" or not v_u_24[v34]) then
			v29 = v29 + 1
			local v34 = ("#%*"):format(v29)
		end
		v30[v34] = v_u_4.redact(v32, v27 + 1)
	end
	return v30
end
function v_u_4.cleanText(p35) -- name: cleanText
	-- upvalues: (copy) v_u_2
	if type(p35) == "string" and #p35 <= v_u_2.chat.maxLength * 4 then
		local v36 = string.gsub(p35, "[%c]", " ")
		local v37 = string.gsub(v36, "^%s+", "")
		local v38 = string.gsub(v37, "%s+$", "")
		local v39 = utf8.len(v38)
		if v39 == nil or (v39 < 1 or v_u_2.chat.maxLength < v39) then
			return nil, "BadRequest"
		else
			return v38, nil
		end
	else
		return nil, "BadRequest"
	end
end
local v_u_40 = {
	["join"] = "_j"
}
function v_u_4.key(p41, p42, p43) -- name: key
	-- upvalues: (copy) v_u_40
	local v44 = string.format
	local v45 = math.floor(p41)
	local v46 = v44("%014d_%d", math.max(0, v45), p42)
	if p43 then
		return v46 .. (v_u_40[p43] or "_s")
	else
		return v46
	end
end
function v_u_4.stored(p47) -- name: stored
	-- upvalues: (copy) v_u_2
	local v48 = table.clone(p47)
	table.sort(v48)
	while #v48 > v_u_2.chat.storedGroups do
		table.remove(v48)
	end
	return v48
end
function v_u_4.readers(p49) -- name: readers
	local v50 = {}
	if p49 == nil then
		return v50
	end
	for v51 in string.gmatch(p49, "[^,]+") do
		local v52 = tonumber(v51, 36)
		if type(v52) ~= "number" or (v52 <= 0 or (v52 % 1 ~= 0 or v52 >= 9007199254740992)) then
			v52 = nil
		end
		if not v52 then
			continue
		end
		table.insert(v50, v52)
	end
	return v50
end
function v_u_4.widen(p53, p54, p55) -- name: widen
	-- upvalues: (copy) v_u_2, (copy) v_u_4
	local v56 = {
		[p55] = true
	}
	local v57 = {}
	for _, v59 in v_u_4.readers(p53) do
		if type(v59) ~= "number" or (v59 <= 0 or (v59 % 1 ~= 0 or v59 >= 9007199254740992)) then
			local v59 = nil
		end
		if not v59 or (v56[v59] or #v57 >= v_u_2.chat.audience) then
			continue
		end
		v56[v59] = true
		table.insert(v57, v59)
	end
	for _, v61 in p54 do
		if type(v61) ~= "number" or (v61 <= 0 or (v61 % 1 ~= 0 or v61 >= 9007199254740992)) then
			local v61 = nil
		end
		if not v61 or (v56[v61] or #v57 >= v_u_2.chat.audience) then
			continue
		end
		v56[v61] = true
		table.insert(v57, v61)
	end
	table.sort(v57)
	local v62 = {}
	for _, v68 in v57 do
		local v64 = ""
		repeat
			local v65 = v68 % 36
			local v66 = v65 + 1
			local v67 = v65 + 1
			v64 = string.sub("0123456789abcdefghijklmnopqrstuvwxyz", v66, v67) .. v64
			local v68 = v68 // 36
		until v68 == 0
		table.insert(v62, v64)
	end
	return table.concat(v62, ",")
end
function v_u_4.audience(p69, p70) -- name: audience
	-- upvalues: (copy) v_u_4
	return v_u_4.widen("", p69, p70)
end
function v_u_4.reads(p71, p72) -- name: reads
	if type(p72) ~= "number" or (p72 <= 0 or (p72 % 1 ~= 0 or p72 >= 9007199254740992)) then
		p72 = nil
	end
	if p72 == nil or (p71 == nil or p71 == "") then
		return false
	end
	local v73 = string.find
	local v74 = "," .. p71 .. ","
	local v75 = ""
	local v76 = ","
	repeat
		local v77 = p72 % 36
		local v78 = v77 + 1
		local v79 = v77 + 1
		v75 = string.sub("0123456789abcdefghijklmnopqrstuvwxyz", v78, v79) .. v75
		p72 = p72 // 36
	until p72 == 0
	return v73(v74, v76 .. v75 .. ",", 1, true) ~= nil
end
function v_u_4.sees(p80, p81, p82, p83) -- name: sees
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	if p83 == nil and p81 ~= p80.reader then
		local v84 = p80.present[p81]
		if v84 ~= nil and p80.groups ~= nil then
			local v85 = p80.cut
			local v86 = v_u_1.verdict
			local v87 = p80.groups
			local v88 = false
			local v89
			if v85 == nil then
				v89 = false
			else
				v89 = v85[p81] == true
			end
			local v90 = v86(v87, v88, v84, v89)
			if v90 ~= nil then
				return v90, v90
			end
		end
		if v_u_1.safe(p80.pairs, p80.reader, p81, p80.now) then
			return true, nil
		else
			return v_u_4.reads(p82, p80.reader), nil
		end
	else
		return true, nil
	end
end
function v_u_4.entry(p91, p92, p93, p94, p95) -- name: entry
	-- upvalues: (copy) v_u_2
	local v96 = {
		["f"] = p91,
		["n"] = p92,
		["t"] = p93,
		["a"] = math.floor(p94)
	}
	if type(p95) == "string" and (p95 ~= "" and #p95 <= v_u_2.chat.audience * 12) then
		if string.find(p95, "[^0-9a-z,]") then
			p95 = nil
		end
	else
		p95 = nil
	end
	v96.w = p95
	return v96
end
local v_u_97 = {
	["join"] = "join"
}
function v_u_4.joined(p98, p99, p100) -- name: joined
	return {
		["f"] = nil,
		["n"] = nil,
		["a"] = nil,
		["k"] = "join",
		["f"] = p98,
		["n"] = p99,
		["a"] = math.floor(p100)
	}
end
function v_u_4.said(p101, p_u_102) -- name: said
	-- upvalues: (copy) v_u_3
	local v103 = p101 ~= "join" and "{NAME}" or v_u_3.words.chatJoined
	return string.gsub(v103, "{NAME}", function()
		-- upvalues: (copy) p_u_102
		return string.upper(p_u_102)
	end)
end
function v_u_4.asEntry(p104) -- name: asEntry
	-- upvalues: (copy) v_u_97, (copy) v_u_2
	if type(p104) ~= "table" then
		return nil
	end
	if p104.k == nil then
		local v105 = p104.f
		if type(v105) == "number" then
			local v106 = p104.n
			if type(v106) == "string" then
				local v107 = p104.t
				if type(v107) == "string" then
					local v108 = p104.a
					if type(v108) == "number" then
						local v109 = {
							["f"] = p104.f,
							["n"] = p104.n,
							["t"] = p104.t,
							["a"] = p104.a
						}
						local v110 = p104.w
						if type(v110) == "string" and (v110 ~= "" and #v110 <= v_u_2.chat.audience * 12) then
							if string.find(v110, "[^0-9a-z,]") then
								v110 = nil
							end
						else
							v110 = nil
						end
						v109.w = v110
						return v109
					end
				end
			end
		end
		return nil
	end
	local v111 = p104.k
	local v112
	if type(v111) == "string" then
		v112 = v_u_97[v111]
	else
		v112 = nil
	end
	if v112 ~= nil then
		local v113 = p104.f
		if type(v113) ~= "number" or (v113 <= 0 or (v113 % 1 ~= 0 or v113 >= 9007199254740992)) then
			v113 = nil
		end
		if v113 ~= nil then
			local v114 = p104.n
			local v115
			if type(v114) == "string" and #v114 >= 1 then
				v115 = #v114 <= 80
			else
				v115 = false
			end
			if v115 then
				local v116 = p104.a
				if type(v116) == "number" and (p104.a == p104.a and (p104.t == nil and p104.w == nil)) then
					return {
						["f"] = p104.f,
						["n"] = p104.n,
						["a"] = p104.a,
						["k"] = v112
					}
				end
			end
		end
	end
	return nil
end
function v_u_4.legacy(p117, p118) -- name: legacy
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v119 = {}
	for _, v120 in p117 do
		local v121 = v120.value
		if type(v121) ~= "table" or v121.g == nil then
			continue
		end
		local v122 = v_u_4.asEntry(v121)
		if not v122 then
			continue
		end
		local v123 = v_u_2.chat.ttlS
		local v124 = p118 - v122.a
		local v125 = v123 - math.max(0, v124) / 1000
		if v125 < 1 then
			continue
		end
		local v126 = {
			["key"] = v120.key,
			["ttlS"] = math.floor(v125)
		}
		table.insert(v119, v126)
	end
	return v119
end
function v_u_4.scrubbed(p127) -- name: scrubbed
	-- upvalues: (copy) v_u_4
	if type(p127) == "table" and p127.g ~= nil then
		return v_u_4.asEntry(p127)
	else
		return nil
	end
end
function v_u_4.wire(p128) -- name: wire
	-- upvalues: (copy) v_u_4
	local v129 = p128.k
	return v129 == nil and {
		["from"] = p128.f,
		["name"] = p128.n,
		["text"] = p128.t or "",
		["at"] = p128.a
	} or {
		["from"] = p128.f,
		["name"] = p128.n,
		["text"] = v_u_4.said(v129, p128.n),
		["at"] = p128.a,
		["kind"] = v129
	}
end
function v_u_4.kept(p130) -- name: kept
	return p130 >= 2
end
function v_u_4.trim(p131, p132) -- name: trim
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v133 = #p131
	local v134 = v_u_4.key(p132 - v_u_2.chat.holdS * 1000, 0)
	local v135 = 0
	for _, v136 in p131 do
		if v136 <= v134 then
			break
		end
		v135 = v135 + 1
	end
	local v137 = v_u_2.chat.keep
	local v138 = v_u_2.chat.most
	local v139 = {}
	for v140 = math.clamp(v135, v137, v138) + 1, v133 do
		local v141 = p131[v140]
		table.insert(v139, v141)
	end
	local v142 = {
		["remove"] = v139
	}
	local v143
	if v_u_2.chat.most <= v133 then
		v143 = p131[v133]
	else
		v143 = nil
	end
	v142.below = v143
	v142.again = v_u_2.chat.keep < v135
	return v142
end
function v_u_4.state(p144, p145) -- name: state
	return (p144 == nil or #p144 == 0) and "off" or (p145 and "ok" or "muted")
end
function v_u_4.mark(p146, p147) -- name: mark
	-- upvalues: (copy) v_u_4
	local v148 = v_u_4.key(p147.a, p147.f, p147.k)
	if p146[v148] ~= nil then
		return false
	end
	p146[v148] = p147.a
	return true
end
function v_u_4.pollFrom(p149) -- name: pollFrom
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	return v_u_4.key(p149 - v_u_2.chat.skewMs, 0)
end
function v_u_4.catchUp(p150, p151, p152) -- name: catchUp
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v153 = {}
	for _, v154 in p150 do
		local v155 = v_u_4.asEntry(v154.value)
		if not v155 then
			continue
		end
		table.insert(v153, v155)
	end
	table.sort(v153, function(p156, p157)
		if p156.a == p157.a then
			if p156.f == p157.f then
				return (p156.k or "") < (p157.k or "")
			else
				return p156.f < p157.f
			end
		else
			return p156.a < p157.a
		end
	end)
	local v158 = {}
	for _, v159 in v153 do
		local v160 = v159.a
		p152 = math.max(p152, v160)
		if not v_u_4.mark(p151, v159) then
			continue
		end
		table.insert(v158, v159)
	end
	local v161 = p152 - v_u_2.chat.skewMs
	for v162, v163 in p151 do
		if v163 >= v161 then
			continue
		end
		p151[v162] = nil
	end
	return v158, p152
end
local v_u_164 = v_u_2.chat.maxLength * 4
function v_u_4.line(p165, p166) -- name: line
	-- upvalues: (copy) v_u_4
	local v167 = p165.k
	return v167 == nil and {
		["i"] = v_u_4.key(p165.a, p165.f),
		["u"] = p165.f,
		["n"] = p165.n,
		["r"] = p166,
		["b"] = p165.t or "",
		["t"] = p165.a,
		["a"] = p165.w
	} or {
		["i"] = v_u_4.key(p165.a, p165.f, v167),
		["u"] = p165.f,
		["n"] = p165.n,
		["b"] = v_u_4.said(v167, p165.n),
		["t"] = p165.a,
		["k"] = v167
	}
end
local function v_u_176(p168, p169, p170) -- name: kindOfId
	-- upvalues: (copy) v_u_40, (copy) v_u_97, (copy) v_u_4
	local v171
	if type(p170) == "number" and (p170 > 0 and (p170 % 1 == 0 and p170 < 9007199254740992)) then
		v171 = p170
	else
		v171 = nil
	end
	if v171 == nil or math.abs(p169) >= 9007199254740992 then
		return nil
	end
	for v172, v173 in v_u_40 do
		local v174 = v_u_97[v172]
		if v174 == nil then
			continue
		end
		local v175 = -#v173
		if string.sub(p168, v175) ~= v173 or p168 ~= v_u_4.key(p169, p170, v174) then
			continue
		end
		return v174
	end
	return nil
end
function v_u_4.asLine(p177) -- name: asLine
	-- upvalues: (copy) v_u_97, (copy) v_u_176, (copy) v_u_164, (copy) v_u_4, (copy) v_u_2
	if type(p177) ~= "table" then
		return nil
	end
	local v178 = p177.i
	if type(v178) ~= "string" or #p177.i > 40 then
		return nil
	end
	local v179 = p177.u
	if type(v179) ~= "number" then
		return nil
	end
	local v180 = p177.t
	if type(v180) ~= "number" or p177.t ~= p177.t then
		return nil
	end
	local v181
	if p177.k == nil then
		v181 = v_u_176(p177.i, p177.t, p177.u)
	else
		local v182 = p177.k
		if type(v182) == "string" then
			v181 = v_u_97[v182]
		else
			v181 = nil
		end
	end
	if p177.k ~= nil or v181 ~= nil then
		if v181 == nil then
			return nil
		end
		local v183 = p177.u
		if type(v183) ~= "number" or (v183 <= 0 or (v183 % 1 ~= 0 or v183 >= 9007199254740992)) then
			v183 = nil
		end
		if v183 == nil then
			return nil
		end
		local v184 = p177.n
		local v185
		if type(v184) == "string" and #v184 >= 1 then
			v185 = #v184 <= 80
		else
			v185 = false
		end
		if not v185 then
			return nil
		end
		local v186 = p177.t
		if math.abs(v186) >= 9007199254740992 then
			return nil
		end
		if p177.b == nil then
			if p177.r == nil and (p177.a == nil and p177.i == v_u_4.key(p177.t, p177.u, v181)) then
				return {
					["i"] = p177.i,
					["u"] = p177.u,
					["n"] = p177.n,
					["b"] = v_u_4.said(v181, p177.n),
					["t"] = p177.t,
					["k"] = v181
				}
			end
		else
			local v187 = p177.b
			local v188
			if type(v187) == "string" then
				v188 = #v187 <= v_u_164
			else
				v188 = false
			end
			if not v188 then
				return nil
			end
			if p177.r == nil and (p177.a == nil and p177.i == v_u_4.key(p177.t, p177.u, v181)) then
				return {
					["i"] = p177.i,
					["u"] = p177.u,
					["n"] = p177.n,
					["b"] = v_u_4.said(v181, p177.n),
					["t"] = p177.t,
					["k"] = v181
				}
			end
		end
		return nil
	end
	local v189 = p177.n
	if type(v189) ~= "string" then
		return nil
	end
	local v190 = p177.b
	local v191
	if type(v190) == "string" then
		v191 = #v190 <= v_u_164
	else
		v191 = false
	end
	if not v191 then
		return nil
	end
	if p177.r == nil then
		v194 = {
			["i"] = p177.i,
			["u"] = p177.u,
			["n"] = p177.n,
			["r"] = p177.r,
			["b"] = p177.b,
			["t"] = p177.t
		}
		v195 = p177.a
		if type(v195) == "string" and (v195 ~= "" and #v195 <= v_u_2.chat.audience * 12) then
			if string.find(v195, "[^0-9a-z,]") then
				v195 = nil
			end
		else
			v195 = nil
		end
		v194.a = v195
		return v194
	end
	local v192 = p177.r
	local v193
	if type(v192) == "string" then
		v193 = #v192 <= v_u_164
	else
		v193 = false
	end
	if not v193 then
		return nil
	end
	local v194 = {
		["i"] = p177.i,
		["u"] = p177.u,
		["n"] = p177.n,
		["r"] = p177.r,
		["b"] = p177.b,
		["t"] = p177.t
	}
	local v195 = p177.a
	if type(v195) == "string" and (v195 ~= "" and #v195 <= v_u_2.chat.audience * 12) then
		if string.find(v195, "[^0-9a-z,]") then
			v195 = nil
		end
	else
		v195 = nil
	end
	v194.a = v195
	return v194
end
function v_u_4.lines(p196) -- name: lines
	-- upvalues: (copy) v_u_4
	local v197 = {}
	local v198 = false
	if type(p196) ~= "table" then
		return v197, v198
	end
	local v199 = p196.m
	if type(v199) ~= "table" then
		return v197, v198
	end
	for _, v200 in v199 do
		local v201 = v_u_4.asLine(v200)
		if not v201 then
			continue
		end
		table.insert(v197, v201)
		if v200.g == nil then
			continue
		end
		v198 = true
	end
	return v197, v198
end
local function v_u_204(p202, p203) -- name: older
	if p202.t == p203.t then
		return p202.i < p203.i
	else
		return p202.t < p203.t
	end
end
function v_u_4.merge(p205, p206, p207) -- name: merge
	-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_204
	local v208 = p206 - v_u_2.chat.history.keepS * 1000
	local v209 = {}
	for _, v210 in p205 do
		for _, v211 in v210 do
			if v208 > v211.t then
				continue
			end
			local v212 = v209[v211.i]
			if v212 == nil then
				v209[v211.i] = table.clone(v211)
			else
				local v213
				if v212.a == nil and v211.a == nil then
					v213 = nil
				else
					v213 = v_u_4.widen(v212.a, v_u_4.readers(v211.a), v212.u)
				end
				if v212.r == nil and v211.r ~= nil then
					v212 = table.clone(v211)
					v209[v211.i] = v212
				end
				if v213 == "" then
					v213 = nil
				end
				v212.a = v213
			end
		end
	end
	local v214 = {}
	for _, v215 in v209 do
		table.insert(v214, v215)
	end
	table.sort(v214, v_u_204)
	local v216 = v_u_2.chat.history
	local v217 = p207 or v216.maxBytes
	local v218 = false
	local v219 = 0
	local v220 = 0
	local v221 = {}
	local v222 = 0
	for v223 = #v214, 1, -1 do
		local v224 = v214[v223]
		if v224.k ~= nil or v218 then
			continue
		end
		if v216.most <= v219 then
			v218 = true
		else
			local v225 = v_u_4.size(v224)
			if v217 < v220 + v225 then
				v218 = true
			else
				v220 = v220 + v225
				v219 = v219 + 1
				v221[v224] = true
			end
		end
	end
	local v226 = false
	for v227 = #v214, 1, -1 do
		local v228 = v214[v227]
		if v228.k == nil or v226 then
			continue
		end
		if v216.joins <= v222 then
			v226 = true
		else
			local v229 = v_u_4.size(v228)
			if v217 < v220 + v229 then
				v226 = true
			else
				v220 = v220 + v229
				v222 = v222 + 1
				v221[v228] = true
			end
		end
	end
	if v219 + v222 == #v214 then
		return v214
	end
	local v230 = {}
	for _, v231 in v214 do
		if not v221[v231] then
			continue
		end
		table.insert(v230, v231)
	end
	return v230
end
function v_u_4.size(p232) -- name: size
	local v233 = p232.i
	local _, v234 = string.gsub(v233, "[\128-\255]", "")
	local _, v235 = string.gsub(v233, "[\"\\]", "")
	local v236 = #v233 + 2 * v234 + v235 + 3 + 64
	local v237 = p232.n
	local _, v238 = string.gsub(v237, "[\128-\255]", "")
	local _, v239 = string.gsub(v237, "[\"\\]", "")
	local v240 = v236 + (#v237 + 2 * v238 + v239 + 3)
	local v241 = p232.b
	local _, v242 = string.gsub(v241, "[\128-\255]", "")
	local _, v243 = string.gsub(v241, "[\"\\]", "")
	local v244 = v240 + (#v241 + 2 * v242 + v243 + 3)
	local v245
	if p232.r then
		local v246 = p232.r
		local _, v247 = string.gsub(v246, "[\128-\255]", "")
		local _, v248 = string.gsub(v246, "[\"\\]", "")
		v245 = #v246 + 2 * v247 + v248 + 3
	else
		v245 = 0
	end
	local v249 = v244 + v245
	local v250
	if p232.a then
		local v251 = p232.a
		local _, v252 = string.gsub(v251, "[\128-\255]", "")
		local _, v253 = string.gsub(v251, "[\"\\]", "")
		v250 = #v251 + 2 * v252 + v253 + 3
	else
		v250 = 0
	end
	local v254 = v249 + v250
	local v255
	if p232.k then
		local v256 = p232.k
		local _, v257 = string.gsub(v256, "[\128-\255]", "")
		local _, v258 = string.gsub(v256, "[\"\\]", "")
		v255 = #v256 + 2 * v257 + v258 + 3 + 4
	else
		v255 = 0
	end
	return v254 + v255
end
function v_u_4.marks(p259) -- name: marks
	-- upvalues: (copy) v_u_4, (copy) v_u_1
	return (type(p259) ~= "table" or v_u_4.buried(p259)) and {} or v_u_1.asPairs(p259.p)
end
function v_u_4.store(p260, p261, p262, p263) -- name: store
	-- upvalues: (copy) v_u_4, (copy) v_u_1, (copy) v_u_2
	if v_u_4.buried(p260) then
		return nil, false
	end
	local v264, v265 = v_u_4.lines(p260)
	local v266
	if type(p260) == "table" then
		v266 = p260.m
	else
		v266 = nil
	end
	local v267 = type(v266) == "table" and #v266 or 0
	local v268, v269 = v_u_1.apply(v_u_4.marks(p260), p263, p262 // 1000)
	local v270 = v_u_2.chat.history.maxBytes - 64 - v_u_1.size(v268)
	local v271 = v_u_4.merge({ v264, p261 }, p262, v270)
	local v272 = v269 or (v265 or ((#p261 > 0 or #v271 ~= #v264) and true or v267 ~= #v264))
	local v273 = {
		["v"] = 1,
		["m"] = nil,
		["m"] = v271
	}
	if next(v268) ~= nil then
		v273.p = v268
	end
	return v273, v272
end
function v_u_4.tomb() -- name: tomb
	return {
		["v"] = 1,
		["m"] = nil,
		["gone"] = true,
		["m"] = {}
	}
end
function v_u_4.buried(p274) -- name: buried
	local v275
	if type(p274) == "table" then
		v275 = p274.gone == true
	else
		v275 = false
	end
	return v275
end
function v_u_4.stale(p276, p277) -- name: stale
	-- upvalues: (copy) v_u_2
	local v278 = p277 - v_u_2.chat.history.keepS * 1000
	for _, v279 in p276 do
		if v279.t >= v278 then
			continue
		end
		return true
	end
	return false
end
function v_u_4.senders(p280, p281, p282) -- name: senders
	local v283 = {}
	local v284 = {}
	for _, v285 in p280 do
		if p282 ~= nil and v285.t >= p282 or (v285.k ~= nil or (v285.u == p281 or v283[v285.u])) then
			continue
		end
		v283[v285.u] = true
		local v286 = v285.u
		table.insert(v284, v286)
	end
	table.sort(v284)
	return v284
end
function v_u_4.page(p287, p288, p289, p290) -- name: page
	-- upvalues: (copy) v_u_4, (copy) v_u_204
	local v291 = {}
	local v292 = {}
	for _, v293 in p287 do
		if p289 ~= nil and v293.t >= p289 then
			continue
		end
		local v294, v295 = v_u_4.sees(p288, v293.u, v293.a, v293.k)
		if v295 ~= nil then
			v292[v293.u] = v295
		end
		if not v294 then
			continue
		end
		table.insert(v291, v293)
	end
	table.sort(v291, v_u_204)
	local v296 = math.floor(p290)
	local v297 = math.max(0, v296)
	local v298 = #v291 + 1
	local v299 = 0
	for v300 = #v291, 1, -1 do
		if v291[v300].k == nil then
			if v297 <= v299 then
				break
			end
			v299 = v299 + 1
		end
		v298 = v300
	end
	while v298 > 1 and (v298 <= #v291 and v291[v298 - 1].t == v291[v298].t) do
		v298 = v298 - 1
	end
	return table.move(v291, v298, #v291, 1, {}), v298 > 1, v292
end
function v_u_4.newest(p301, p302) -- name: newest
	-- upvalues: (copy) v_u_4
	local v303 = nil
	for _, v304 in p301 do
		if v304.k ~= nil or (v304.u == p302.reader or v303 ~= nil and v303 >= v304.t) or not v_u_4.sees(p302, v304.u, v304.a, v304.k) then
			continue
		end
		v303 = v304.t
	end
	return v303
end
function v_u_4.shown(p305, p306) -- name: shown
	-- upvalues: (copy) v_u_4
	local v307 = p305.k
	return v307 == nil and {
		["from"] = p305.u,
		["name"] = p305.n,
		["text"] = p306,
		["at"] = p305.t
	} or {
		["from"] = p305.u,
		["name"] = p305.n,
		["text"] = v_u_4.said(v307, p305.n),
		["at"] = p305.t,
		["kind"] = v307
	}
end
function v_u_4.announced(p308, p309, p310) -- name: announced
	-- upvalues: (copy) v_u_2
	local v311 = v_u_2.chat.joinAgainS * 1000
	local v312 = nil
	for _, v313 in p308 do
		if v313.k ~= "join" or (v313.u ~= p309 or (p310 - v313.t >= v311 or v312 ~= nil and v312 >= v313.t)) then
			continue
		end
		v312 = v313.t
	end
	return v312
end
return table.freeze(v_u_4)