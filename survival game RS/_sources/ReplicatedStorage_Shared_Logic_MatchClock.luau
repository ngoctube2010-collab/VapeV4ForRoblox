local v_u_1 = require("./Hash")
require("../Types/Match")
local v_u_2 = {
	["ORDER"] = table.freeze({
		"waiting",
		"arrival",
		"launch",
		"live",
		"countdown",
		"deathmatch",
		"ended"
	}),
	["COUNTS"] = table.freeze({
		["launch"] = 10,
		["countdown"] = 10
	})
}
local v_u_3 = {
	["launch"] = "launch",
	["live"] = "live",
	["countdown"] = "countdown",
	["deathmatch"] = "deathmatch",
	["ended"] = "ended"
}
local v_u_4 = {
	["launch"] = true,
	["live"] = true,
	["countdown"] = true,
	["deathmatch"] = true
}
local v_u_5 = {
	["count"] = 1,
	["restock"] = 2,
	["supplyWarn"] = 3,
	["supply"] = 4,
	["unfreeze"] = 5,
	["impatience"] = 6,
	["phaseEnd"] = 7
}
local v_u_6 = {
	"arrivalMaxS",
	"arrivalMinS",
	"launchS",
	"liveS",
	"restockAtS",
	"supplyAtS",
	"supplyWarnS",
	"countdownS",
	"pitFreezeS",
	"impatienceAfterS",
	"impatienceHpPerS",
	"endedS"
}
local v_u_7 = {
	["restockAtS"] = true,
	["supplyAtS"] = true
}
function v_u_2.resolve(p8, p9, p10) -- name: resolve
	-- upvalues: (copy) v_u_6, (copy) v_u_7
	local v11 = {}
	for _, v12 in v_u_6 do
		v11[v12] = p8[v12] or 0
	end
	if p9 then
		for _, v13 in v_u_6 do
			local v14 = p9[v13]
			if v_u_7[v13] and v14 == 0 then
				v14 = 0
			elseif type(v14) ~= "number" or (v14 ~= v14 or (v14 <= 0 or v14 == (1 / 0))) then
				v14 = nil
			end
			if not v14 then
				continue
			end
			v11[v13] = v14
		end
	end
	local v15
	if p10 then
		v15 = p10.liveS
		if type(v15) ~= "number" or (v15 ~= v15 or (v15 <= 0 or v15 == (1 / 0))) then
			v15 = nil
		end
	else
		v15 = nil
	end
	if v15 then
		v11.liveS = v15
	end
	if v11.restockAtS > 0 and v11.restockAtS >= v11.liveS then
		local v16 = v11.liveS * 0.5 * 10 + 0.5
		v11.restockAtS = math.floor(v16) / 10
	end
	if v11.supplyAtS > 0 and v11.supplyAtS >= v11.liveS then
		local v17 = v11.liveS * 0.5 * 10 + 0.5
		v11.supplyAtS = math.floor(v17) / 10
	end
	local v18 = v11.arrivalMinS
	local v19 = v11.arrivalMaxS
	v11.arrivalMinS = math.min(v18, v19)
	local v20 = v11.impatienceAfterS
	local v21 = v11.pitFreezeS
	v11.impatienceAfterS = math.max(v20, v21)
	return {
		["arrivalMaxS"] = v11.arrivalMaxS,
		["arrivalMinS"] = v11.arrivalMinS,
		["launchS"] = v11.launchS,
		["liveS"] = v11.liveS,
		["restockAtS"] = v11.restockAtS,
		["supplyAtS"] = v11.supplyAtS,
		["supplyWarnS"] = v11.supplyWarnS,
		["countdownS"] = v11.countdownS,
		["pitFreezeS"] = v11.pitFreezeS,
		["impatienceAfterS"] = v11.impatienceAfterS,
		["impatienceHpPerS"] = v11.impatienceHpPerS,
		["endedS"] = v11.endedS
	}
end
function v_u_2.next(p22) -- name: next
	-- upvalues: (copy) v_u_2
	local v23 = table.find(v_u_2.ORDER, p22)
	if v23 == nil or #v_u_2.ORDER <= v23 then
		return nil
	else
		return v_u_2.ORDER[v23 + 1]
	end
end
function v_u_2.length(p24, p25) -- name: length
	if p25 == "arrival" then
		return p24.arrivalMaxS
	elseif p25 == "launch" then
		return p24.launchS
	elseif p25 == "live" then
		return p24.liveS
	elseif p25 == "countdown" then
		return p24.countdownS
	elseif p25 == "deathmatch" then
		return p24.impatienceAfterS
	else
		return p25 ~= "ended" and 0 or p24.endedS
	end
end
local function v_u_32(p26, p27, p28, p29) -- name: counts
	for v30 = math.floor(p29), 1, -1 do
		local v31 = p28 - v30
		if v31 <= 0 then
			continue
		end
		table.insert(p26, {
			["kind"] = "count",
			["at"] = nil,
			["phase"] = nil,
			["count"] = nil,
			["at"] = v31,
			["phase"] = p27,
			["count"] = v30
		})
	end
end
function v_u_2.supplyWarnAt(p33) -- name: supplyWarnAt
	local v34 = p33.supplyAtS or 0
	if v34 <= 0 or p33.liveS <= v34 then
		return nil
	end
	local v35 = v34 - (p33.supplyWarnS or 0)
	local v36 = v34 * 0.5
	return math.max(v35, v36)
end
function v_u_2.compassAt(p37, p38) -- name: compassAt
	local v39 = math.max(p38, 0)
	if p37 <= 0 or p37 > v39 then
		return v39
	end
	local v40 = p37 * 0.5 * 10 + 0.5
	return math.floor(v40) / 10
end
function v_u_2.compassOpen(p41, p42, p43) -- name: compassOpen
	if p41 == "live" then
		return p43 - 1e-6 <= p42
	else
		return p41 == "countdown" and true or p41 == "deathmatch"
	end
end
function v_u_2.schedule(p44, p45, p46) -- name: schedule
	-- upvalues: (copy) v_u_2, (copy) v_u_32, (copy) v_u_5
	local v47 = p46 or v_u_2.COUNTS
	local v48 = {}
	if p45 == "launch" then
		local v49 = v_u_32
		local v50 = p44.launchS
		local v51 = v47.launch
		local v52 = p44.launchS
		v49(v48, p45, v50, (math.min(v51, v52)))
		local v53 = {
			["kind"] = "phaseEnd",
			["at"] = nil,
			["phase"] = nil,
			["next"] = "live",
			["at"] = p44.launchS,
			["phase"] = p45
		}
		table.insert(v48, v53)
	elseif p45 == "live" then
		if p44.restockAtS > 0 and p44.restockAtS < p44.liveS then
			local v54 = {
				["kind"] = "restock",
				["at"] = nil,
				["phase"] = nil,
				["at"] = p44.restockAtS,
				["phase"] = p45
			}
			table.insert(v48, v54)
		end
		local v55 = v_u_2.supplyWarnAt(p44)
		if v55 then
			table.insert(v48, {
				["kind"] = "supplyWarn",
				["at"] = nil,
				["phase"] = nil,
				["at"] = v55,
				["phase"] = p45
			})
			local v56 = {
				["kind"] = "supply",
				["at"] = nil,
				["phase"] = nil,
				["at"] = p44.supplyAtS,
				["phase"] = p45
			}
			table.insert(v48, v56)
		end
		local v57 = {
			["kind"] = "phaseEnd",
			["at"] = nil,
			["phase"] = nil,
			["next"] = "countdown",
			["at"] = p44.liveS,
			["phase"] = p45
		}
		table.insert(v48, v57)
	elseif p45 == "countdown" then
		local v58 = v_u_32
		local v59 = p44.countdownS
		local v60 = v47.countdown
		local v61 = p44.countdownS
		v58(v48, p45, v59, (math.min(v60, v61)))
		local v62 = {
			["kind"] = "phaseEnd",
			["at"] = nil,
			["phase"] = nil,
			["next"] = "deathmatch",
			["at"] = p44.countdownS,
			["phase"] = p45
		}
		table.insert(v48, v62)
	elseif p45 == "deathmatch" then
		v_u_32(v48, p45, p44.pitFreezeS, p44.pitFreezeS)
		local v63 = {
			["kind"] = "unfreeze",
			["at"] = nil,
			["phase"] = nil,
			["at"] = p44.pitFreezeS,
			["phase"] = p45
		}
		table.insert(v48, v63)
		local v64 = {
			["kind"] = "impatience",
			["at"] = nil,
			["phase"] = nil,
			["at"] = p44.impatienceAfterS,
			["phase"] = p45
		}
		table.insert(v48, v64)
	elseif p45 == "ended" then
		local v65 = {
			["kind"] = "phaseEnd",
			["at"] = nil,
			["phase"] = nil,
			["next"] = nil,
			["at"] = p44.endedS,
			["phase"] = p45
		}
		table.insert(v48, v65)
	end
	table.sort(v48, function(p66, p67)
		-- upvalues: (ref) v_u_5
		if p66.at == p67.at then
			return v_u_5[p66.kind] < v_u_5[p67.kind]
		else
			return p66.at < p67.at
		end
	end)
	return v48
end
function v_u_2.new(p68) -- name: new
	return {
		["rules"] = nil,
		["phase"] = "waiting",
		["phaseAt"] = 0,
		["endsAt"] = 0,
		["startedAt"] = 0,
		["restocked"] = false,
		["impatient"] = false,
		["pitFrozen"] = false,
		["pending"] = nil,
		["cursor"] = 1,
		["rules"] = p68,
		["pending"] = {}
	}
end
function v_u_2.enter(p69, p70, p71, p72) -- name: enter
	-- upvalues: (copy) v_u_2
	p69.phase = p70
	p69.phaseAt = p71
	local v73 = v_u_2.length(p69.rules, p70)
	p69.endsAt = v73 <= 0 and 0 or p71 + v73
	if p70 == "live" then
		p69.startedAt = p71
	end
	p69.pitFrozen = p70 == "deathmatch"
	if p70 == "deathmatch" then
		p69.impatient = false
	end
	local v74 = v_u_2.schedule(p69.rules, p70, p72)
	for _, v75 in v74 do
		v75.at = v75.at + p71
	end
	p69.pending = v74
	p69.cursor = 1
end
function v_u_2.step(p76, p77) -- name: step
	local v78 = p76.pending
	local v79 = {}
	while p76.cursor <= #v78 and v78[p76.cursor].at <= p77 do
		local v80 = v78[p76.cursor]
		p76.cursor = p76.cursor + 1
		if v80.kind == "restock" then
			p76.restocked = true
		elseif v80.kind == "unfreeze" then
			p76.pitFrozen = false
		elseif v80.kind == "impatience" then
			p76.impatient = true
			p76.endsAt = 0
		end
		table.insert(v79, v80)
	end
	return v79
end
function v_u_2.upcoming(p81) -- name: upcoming
	return p81.pending[p81.cursor]
end
function v_u_2.skip(p82, p83) -- name: skip
	if p83 > 0 then
		p82.phaseAt = p82.phaseAt - p83
		if p82.endsAt > 0 then
			p82.endsAt = p82.endsAt - p83
		end
		if p82.startedAt > 0 then
			p82.startedAt = p82.startedAt - p83
		end
		for v84 = p82.cursor, #p82.pending do
			local v85 = p82.pending[v84]
			v85.at = v85.at - p83
		end
	end
end
function v_u_2.elapsed(p86, p87) -- name: elapsed
	local v88 = p87 - p86.phaseAt
	return math.max(0, v88)
end
function v_u_2.left(p89, p90) -- name: left
	if p89.endsAt <= 0 then
		return 0
	end
	local v91 = p89.endsAt - p90
	return math.max(0, v91)
end
function v_u_2.quorum(p92, p93) -- name: quorum
	if type(p92) ~= "number" or (p92 ~= p92 or p92 < 1) then
		return 0
	end
	local v94 = math.floor(p92)
	local v95 = v94 * ((type(p93) ~= "number" or p93 ~= p93) and 1 or math.clamp(p93, 0, 1)) - 1e-9
	local v96 = math.ceil(v95)
	return math.clamp(v96, 1, v94)
end
function v_u_2.arrivalDue(p97, p98, p99, p100, p101) -- name: arrivalDue
	-- upvalues: (copy) v_u_2
	if p99 <= 0 then
		return false
	elseif p97.arrivalMaxS <= p98 then
		return true
	elseif p100 == nil or p98 < p97.arrivalMinS then
		return false
	else
		return v_u_2.quorum(p100, p101) <= p99
	end
end
function v_u_2.lateOpen(p102, p103, p104) -- name: lateOpen
	if p102 == "launch" then
		return true
	elseif p102 == "live" then
		return p103 < p104
	else
		return false
	end
end
function v_u_2.capWait(p105, p106, p107) -- name: capWait
	local v108 = table.clone(p105)
	local v109 = p106 - math.max(0, p107)
	local v110 = math.max(0, v109)
	local v111 = p105.arrivalMaxS
	v108.arrivalMaxS = math.min(v111, v110)
	local v112 = p105.arrivalMinS
	local v113 = v108.arrivalMaxS
	v108.arrivalMinS = math.min(v112, v113)
	return v108
end
function v_u_2.longWait(p114, p115) -- name: longWait
	-- upvalues: (copy) v_u_1
	return v_u_1.fork(v_u_1.root(p114, 1), "wait") % 1000 < p115 * 1000
end
function v_u_2.seatWindow(p116, p117, p118) -- name: seatWindow
	local v119 = p116 - p117
	local v120 = math.max(0, p118)
	return math.clamp(v119, 0, v120)
end
function v_u_2.lidCount(p121, p122) -- name: lidCount
	-- upvalues: (copy) v_u_2
	local v123 = v_u_2.COUNTS.launch
	local v124 = math.floor(p121)
	local v125 = math.min(v123, v124)
	local v126 = p121 - p122 + 0.5
	local v127 = math.floor(v126)
	local v128 = v125 - 1
	local v129 = math.max(1, v128)
	return math.clamp(v127, 1, v129)
end
function v_u_2.playing(p130) -- name: playing
	-- upvalues: (copy) v_u_4
	return v_u_4[p130] == true
end
function v_u_2.over(p131, p132, p133) -- name: over
	-- upvalues: (copy) v_u_4
	if not v_u_4[p131.phase] then
		return false
	end
	if p132 <= 0 then
		return true
	end
	if p132 > 1 then
		return false
	end
	if p133 >= 2 then
		return true
	end
	local v134
	if p131.phase == "deathmatch" then
		v134 = not p131.pitFrozen
	else
		v134 = false
	end
	return v134
end
function v_u_2.devPhase(p135) -- name: devPhase
	-- upvalues: (copy) v_u_3
	if type(p135) == "string" then
		return v_u_3[string.lower(p135)]
	else
		return nil
	end
end
function v_u_2.impatienceDamage(p136, p137) -- name: impatienceDamage
	return p136.impatienceHpPerS * math.max(p137, 0)
end
return v_u_2