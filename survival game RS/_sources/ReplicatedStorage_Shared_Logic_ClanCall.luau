local v_u_1 = require("./Clan")
local v2 = require("../Config/Clan")
require("../Types/Clan")
local v_u_3 = {}
local v_u_4 = v2.call
function v_u_3.fresh(p5, p6) -- name: fresh
	-- upvalues: (copy) v_u_4
	local v7
	if type(p5) == "number" then
		v7 = p6 - p5 <= v_u_4.optIn.freshS
	else
		v7 = false
	end
	return v7
end
local function v_u_14(p8, p9) -- name: cut
	local v10 = utf8.len(p8)
	if v10 == nil then
		return string.sub(p8, 1, p9)
	end
	if v10 <= p9 then
		return p8
	end
	local v11 = utf8.offset(p8, p9 + 1)
	local v12 = string.gsub
	local v13 = (v11 or #p8 + 1) - 1
	return v12(string.sub(p8, 1, v13), "%s+$", "")
end
function v_u_3.words(p15) -- name: words
	-- upvalues: (copy) v_u_1, (copy) v_u_14
	local v16 = p15.members
	local v17 = p15.owner
	local v18 = v16[tostring(v17)]
	local v19
	if v18 then
		local v20 = v18.name
		v19 = (type(v20) ~= "string" or v18.name == "") and "YOUR LEADER" or v18.name
	else
		v19 = "YOUR LEADER"
	end
	local v21 = v_u_1.shownTag(p15) or p15.name
	return v_u_14(v19, 20), v_u_14(v21, 20)
end
function v_u_3.name(p22) -- name: name
	-- upvalues: (copy) v_u_14
	return v_u_14(p22, 20)
end
function v_u_3.text(p23, p_u_24, p_u_25) -- name: text
	return string.gsub(p23, "{(%a+)}", function(p26)
		-- upvalues: (copy) p_u_24, (copy) p_u_25
		if p26 == "leader" then
			return p_u_24
		elseif p26 == "tag" then
			return p_u_25
		else
			return ("{%*}"):format(p26)
		end
	end)
end
function v_u_3.asCall(p27) -- name: asCall
	local v28 = {
		["j"] = {},
		["s"] = {}
	}
	if type(p27) ~= "table" then
		return v28
	end
	local v29 = p27.j
	if type(v29) == "table" then
		for v30, v31 in p27.j do
			if type(v30) ~= "string" or type(v31) ~= "number" then
				continue
			end
			v28.j[v30] = v31
		end
	end
	local v32 = p27.s
	if type(v32) == "table" then
		for v33, v34 in p27.s do
			if type(v33) ~= "string" or type(v34) ~= "table" then
				continue
			end
			local v35 = v34.a
			if type(v35) ~= "number" then
				continue
			end
			local v36 = v28.s
			local v37 = {
				["a"] = v34.a
			}
			local v38 = v34.l
			v37.l = type(v38) ~= "string" and "" or v34.l
			local v39 = v34.t
			v37.t = type(v39) ~= "string" and "" or v34.t
			v36[v33] = v37
		end
	end
	return v28
end
function v_u_3.markJoined(p40, p41, p42) -- name: markJoined
	-- upvalues: (copy) v_u_3
	local v43 = v_u_3.asCall(p40)
	local v44 = 0
	for _, v45 in p41 do
		local v46 = tostring(v45)
		if v45 <= 0 or v43.j[v46] ~= nil then
			continue
		end
		v43.j[v46] = p42
		v44 = v44 + 1
	end
	if v44 == 0 then
		return nil, 0
	else
		return v43, v44
	end
end
function v_u_3.claim(p47, p48, p49) -- name: claim
	-- upvalues: (copy) v_u_3
	local v50 = v_u_3.asCall(p47)
	local v51 = {}
	for _, v52 in p48 do
		local v53 = tostring(v52)
		if v52 <= 0 or (v50.s[v53] ~= nil or v50.j[v53] ~= nil) then
			continue
		end
		v50.s[v53] = {
			["a"] = p49.a,
			["l"] = p49.l,
			["t"] = p49.t
		}
		table.insert(v51, v52)
	end
	if #v51 == 0 then
		return nil, v51
	else
		return v50, v51
	end
end
function v_u_3.unclaim(p54, p55, p56) -- name: unclaim
	-- upvalues: (copy) v_u_3
	local v57 = v_u_3.asCall(p54)
	local v58 = 0
	for _, v59 in p55 do
		local v60 = tostring(v59)
		local v61 = v57.s[v60]
		if not v61 or v61.a ~= p56 then
			continue
		end
		v57.s[v60] = nil
		v58 = v58 + 1
	end
	if v58 == 0 then
		return nil
	else
		return v57
	end
end
function v_u_3.timing(p62, p63) -- name: timing
	-- upvalues: (copy) v_u_4
	return p62.open and (p63 >= p62.startsAt and p62.endsAt > p63) and (p63 < p62.startsAt + v_u_4.afterS and "early" or (p62.endsAt - v_u_4.stopS <= p63 and "late" or "go")) or "closed"
end
function v_u_3.plan(p64) -- name: plan
	-- upvalues: (copy) v_u_3
	local v65 = p64.record
	local v66 = {
		["why"] = "none",
		["due"] = nil,
		["leader"] = "",
		["tag"] = "",
		["due"] = {}
	}
	if v65 == nil then
		v66.why = "gone"
		return v66
	end
	local v67, v68 = v_u_3.words(v65)
	v66.leader = v67
	v66.tag = v68
	local v69 = v_u_3.timing(p64.window, p64.now)
	if v69 ~= "go" then
		v66.why = v69
		return v66
	end
	local v70 = not p64.tally and {} or p64.tally.m
	local v71 = {}
	for v72 in v65.members do
		local v73 = tonumber(v72)
		if not v73 or (v73 <= 0 or (v73 == v65.owner or ((v70[v72] or 0) > 0 or (p64.call.j[v72] ~= nil or (p64.call.s[v72] ~= nil or p64.here[v73]))))) then
			continue
		end
		table.insert(v71, v73)
	end
	table.sort(v71)
	local v74 = #v71
	local v75 = p64.most
	local v76 = math.max(0, v75)
	for v77 = 1, math.min(v74, v76) do
		local v78 = v66.due
		local v79 = v71[v77]
		table.insert(v78, v79)
	end
	v66.why = #v66.due > 0 and "go" or "none"
	return v66
end
function v_u_3.mapKey(p80, p81) -- name: mapKey
	return ("%*:%*"):format(p80, p81)
end
function v_u_3.bounds(p82) -- name: bounds
	return ("%*:"):format(p82), ("%*;"):format(p82)
end
function v_u_3.clanOf(p83, p84) -- name: clanOf
	local v85 = ("%*:"):format(p84)
	local v86 = #v85
	if string.sub(p83, 1, v86) ~= v85 or #p83 == #v85 then
		return nil
	end
	local v87 = #v85 + 1
	return string.sub(p83, v87)
end
local function v_u_93(p88) -- name: asLease
	if type(p88) ~= "table" then
		return nil
	end
	local v89 = {}
	local v90 = p88.u
	v89.u = type(v90) ~= "number" and 0 or p88.u
	local v91 = p88.j
	v89.j = type(v91) ~= "string" and "" or p88.j
	local v92 = p88.n
	v89.n = type(v92) ~= "number" and 0 or p88.n
	return v89
end
function v_u_3.register(p94) -- name: register
	-- upvalues: (copy) v_u_93
	return v_u_93(p94) == nil and {
		["u"] = 0,
		["j"] = "",
		["n"] = 0
	} or nil
end
function v_u_3.due(p95, p96, p97) -- name: due
	-- upvalues: (copy) v_u_93
	local v98 = v_u_93(p95)
	if v98 == nil then
		return true
	elseif p97 < v98.n then
		return false
	else
		return (v98.j == p96 or v98.j == "") and true or v98.u <= p97
	end
end
function v_u_3.take(p99, p100, p101, p102) -- name: take
	-- upvalues: (copy) v_u_3, (copy) v_u_93
	if not v_u_3.due(p99, p100, p101) then
		return nil
	end
	local v103 = v_u_93(p99)
	return {
		["u"] = p101 + p102,
		["j"] = p100,
		["n"] = not v103 and 0 or v103.n
	}
end
function v_u_3.release(p104, p105, p106) -- name: release
	-- upvalues: (copy) v_u_93
	local v107 = v_u_93(p104)
	return (not v107 or (v107.j == p105 or v107.j == "")) and {
		["u"] = 0,
		["j"] = "",
		["n"] = nil,
		["n"] = p106
	} or nil
end
function v_u_3.ready(p108) -- name: ready
	local v109
	if type(p108) == "string" then
		v109 = string.match(p108, "^%s*$") == nil
	else
		v109 = false
	end
	return v109
end
function v_u_3.trips(p110, p111) -- name: trips
	-- upvalues: (copy) v_u_4
	return (p110 == 401 or p110 == 403) and true or v_u_4.tripAfter <= p111
end
function v_u_3.url(p112, p113) -- name: url
	return string.gsub(p112, "{userId}", string.format("%d", p113))
end
function v_u_3.body(p114, p115, p116) -- name: body
	-- upvalues: (copy) v_u_4
	local v117 = {
		[v_u_4.params.leader] = {
			["stringValue"] = p115
		},
		[v_u_4.params.tag] = {
			["stringValue"] = p116
		}
	}
	local v118 = {
		["source"] = {
			["universe"] = ("universes/%*"):format((string.format("%d", p114)))
		}
	}
	local v119 = {
		["messageId"] = nil,
		["type"] = "MOMENT",
		["parameters"] = nil,
		["joinExperience"] = nil,
		["analyticsData"] = nil,
		["messageId"] = v_u_4.messageId,
		["parameters"] = v117,
		["joinExperience"] = {
			["launchData"] = v_u_4.launchData
		},
		["analyticsData"] = {
			["category"] = v_u_4.category
		}
	}
	v118.payload = v119
	return v118
end
function v_u_3.outcome(p120, p121, p122) -- name: outcome
	return p120 >= 200 and p120 < 300 and "sent" or (p120 == 400 and (p121 == "FAILED_PRECONDITION" and (type(p122) == "string" and string.find(string.lower(p122), "not opted in", 1, true) ~= nil)) and "unopted" or (p120 >= 400 and (p120 < 500 and p120 ~= 429) and "refused" or "failed"))
end
return table.freeze(v_u_3)