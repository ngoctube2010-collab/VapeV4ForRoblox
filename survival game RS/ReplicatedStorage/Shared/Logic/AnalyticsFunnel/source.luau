local v_u_1 = require("../Config/Analytics")
local v_u_2 = require("./AnalyticsBuckets")
local v_u_3 = require("./AnalyticsCarry")
local v_u_4 = {}
local v_u_5 = v_u_1.step
local v_u_6 = v_u_1.onboard
local v_u_7 = v_u_1.events
local v_u_8 = v_u_1.scales
local v_u_9 = v_u_1.firstTime
local v_u_10 = v_u_1.firstActions
local v_u_11 = {
	["joining"] = true,
	["pairing"] = true,
	["queued"] = true,
	["matched"] = true,
	["teleporting"] = true,
	["offline"] = true
}
local v_u_12 = {
	["matchOver"] = true,
	["left"] = true,
	["cancelled"] = true
}
function v_u_4.new(p13, p14, p15, p16, p17, p18) -- name: new
	-- upvalues: (copy) v_u_5
	local v19
	if p16 then
		v19 = p16.session
	else
		v19 = nil
	end
	local v20
	if v19 == nil then
		v20 = 0
	elseif p13 == "arena" then
		v20 = v_u_5.matched
	else
		v20 = v_u_5.matchOver
	end
	local v21 = {
		["place"] = p13,
		["joinedAt"] = p14
	}
	local v22
	if p16 then
		v22 = p16.since
	else
		v22 = math.floor(p15)
	end
	v21.since = v22
	v21.matches = not p16 and 0 or p16.matches
	local v23
	if p16 then
		v23 = p16.onboarding
	else
		v23 = nil
	end
	v21.onboarding = v23
	v21.session = v19
	v21.step = v20
	v21.queued = false
	v21.matched = false
	v21.refused = false
	v21.queuedAt = nil
	v21.cancelledAt = nil
	v21.failedAt = nil
	v21.teleportAt = nil
	v21.back = false
	v21.leftSpawn = false
	v21.gym = false
	v21.arrived = false
	v21.inMatch = false
	v21.alive = false
	v21.over = false
	v21.liveAt = nil
	v21.chest = false
	v21.combat = false
	v21.hit = false
	v21.pending = false
	v21.resulted = false
	v21.kills = 0
	v21.provisional = nil
	v21.bots = nil
	v21.humans = nil
	v21.map = nil
	v21.weather = nil
	local v24
	if p16 then
		v24 = p16.outcome
	else
		v24 = nil
	end
	v21.outcome = v24
	v21.overAt = nil
	local v25
	if p16 then
		v25 = p16.requeued
	else
		v25 = false
	end
	v21.requeued = v25
	v21.first = false
	local v26
	if p17 then
		local v27 = p15 - p17.rise
		v26 = p14 - math.max(0, v27)
	else
		v26 = nil
	end
	v21.riseAt = v26
	v21.timeStep = not p17 and 0 or p17.step
	v21.opened = false
	v21.looted = false
	v21.mapFirst = p13 == "lobby" and p18 and {
		["map"] = nil,
		["kind"] = nil,
		["step"] = 2,
		["map"] = p18.map,
		["kind"] = p18.kind
	} or nil
	return v21
end
local function v_u_34(p28, p29, p30, p31) -- name: funnel
	-- upvalues: (copy) v_u_1
	local v32 = p28.session
	if v32 ~= nil and p30 > p28.step then
		p28.step = p30
		local v33 = {
			["kind"] = "funnel",
			["funnel"] = nil,
			["session"] = nil,
			["step"] = nil,
			["name"] = nil,
			["fields"] = nil,
			["funnel"] = v_u_1.match.name,
			["session"] = v32,
			["step"] = p30,
			["name"] = v_u_1.match.steps[p30],
			["fields"] = p31
		}
		table.insert(p29, v33)
	end
end
local function v_u_44(p35, p36, p37, p38, p39, p40) -- name: event
	local v41 = {
		["kind"] = "event",
		["name"] = nil,
		["value"] = nil,
		["fields"] = nil,
		["name"] = p36
	}
	local v42 = (p37 ~= p37 and 0 or p37) + 0.5
	local v43 = math.floor(v42)
	v41.value = math.max(0, v43)
	v41.fields = { p38, p39, p40 }
	table.insert(p35, v41)
end
local function v_u_51(p45, p46, p47) -- name: firstTimeTo
	-- upvalues: (copy) v_u_9
	local v48 = #v_u_9.steps
	local v49 = math.min(p47, v48)
	while p45.timeStep < v49 do
		p45.timeStep = p45.timeStep + 1
		local v50 = {
			["kind"] = "funnel",
			["funnel"] = nil,
			["session"] = nil,
			["step"] = nil,
			["name"] = nil,
			["funnel"] = v_u_9.name,
			["session"] = v_u_9.session,
			["step"] = p45.timeStep,
			["name"] = v_u_9.steps[p45.timeStep]
		}
		table.insert(p46, v50)
	end
end
local function v_u_70(p52, p53, p54, p55, p56, p57) -- name: firstEnd
	-- upvalues: (copy) v_u_10, (copy) v_u_2, (copy) v_u_8
	if not p52.first then
		return
	end
	p52.first = false
	local v58 = p52.riseAt or p52.liveAt
	if p52.liveAt == nil or v58 == nil then
		return
	end
	local v59 = {
		true,
		p52.opened,
		p52.looted,
		p52.combat
	}
	local v60 = 0
	for v61, v62 in v59 do
		if not v62 then
			break
		end
		v60 = v61
	end
	if v60 == #v59 then
		local v63 = p57 ~= p57 and 0 or math.floor(p57)
		local v64 = v_u_10.kills
		v60 = v60 + math.clamp(v63, 0, v64)
	end
	local v65 = v_u_2.bucket
	local v66 = p54 - v58
	local v67 = v65(math.max(0, v66), v_u_8.alive)
	for v68 = 1, v60 do
		local v69 = {
			["kind"] = "funnel",
			["funnel"] = nil,
			["session"] = nil,
			["step"] = nil,
			["name"] = nil,
			["fields"] = nil,
			["funnel"] = v_u_10.name,
			["session"] = v_u_10.session,
			["step"] = v68,
			["name"] = v_u_10.steps[v68],
			["fields"] = { p55, v67, p56 }
		}
		table.insert(p53, v69)
	end
end
function v_u_4.joined(p71, p72, p73, p74) -- name: joined
	-- upvalues: (copy) v_u_12, (copy) v_u_5, (copy) v_u_34, (copy) v_u_6, (copy) v_u_1, (copy) v_u_51
	if p71.place == "lobby" then
		if p73 == nil or not v_u_12[p73] then
			p71.mapFirst = nil
		else
			p71.back = true
			if p71.outcome ~= nil and not p71.requeued then
				p71.overAt = p71.joinedAt
				return
			end
		end
	else
		p71.arrived = true
		if p71.session == nil and p74 ~= nil then
			p71.session = p74
			p71.step = v_u_5.matched
		end
		v_u_34(p71, p72, v_u_5.arrived)
		local v75 = v_u_6.arrivedArena
		local v76 = p71.onboarding
		if v76 ~= nil and v75 > v76 then
			p71.onboarding = v75
			local v77 = {
				["kind"] = "onboarding",
				["step"] = nil,
				["name"] = nil,
				["step"] = v75,
				["name"] = v_u_1.onboarding[v75]
			}
			table.insert(p72, v77)
		end
		if p71.place == "arena" and (p71.onboarding ~= nil and p71.matches <= 0) then
			if p71.riseAt ~= nil then
				return
			end
			p71.first = true
			v_u_51(p71, p72, 1)
		end
	end
end
function v_u_4.firstSession(p78, p79) -- name: firstSession
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_51
	if p78.onboarding == nil then
		p78.onboarding = 0
		if p78.place == "lobby" then
			local v80 = v_u_6.joined
			local v81 = p78.onboarding
			if v81 ~= nil then
				if v80 > v81 then
					p78.onboarding = v80
					local v82 = {
						["kind"] = "onboarding",
						["step"] = nil,
						["name"] = nil,
						["step"] = v80,
						["name"] = v_u_1.onboarding[v80]
					}
					table.insert(p79, v82)
				end
			end
		elseif p78.arrived then
			local v83 = v_u_6.arrivedArena
			local v84 = p78.onboarding
			if v84 ~= nil and v83 > v84 then
				p78.onboarding = v83
				local v85 = {
					["kind"] = "onboarding",
					["step"] = nil,
					["name"] = nil,
					["step"] = v83,
					["name"] = v_u_1.onboarding[v83]
				}
				table.insert(p79, v85)
			end
			if p78.place == "arena" and (p78.onboarding ~= nil and p78.matches <= 0) then
				if p78.riseAt ~= nil then
					return
				end
				p78.first = true
				v_u_51(p78, p79, 1)
			end
		end
	end
end
function v_u_4.watchesSpawn(p86) -- name: watchesSpawn
	local v87
	if p86.place == "lobby" and p86.onboarding ~= nil then
		v87 = not p86.leftSpawn
	else
		v87 = false
	end
	return v87
end
function v_u_4.leftSpawn(p88, p89, p90) -- name: leftSpawn
	-- upvalues: (copy) v_u_4, (copy) v_u_44, (copy) v_u_7, (copy) v_u_6, (copy) v_u_2, (copy) v_u_8
	if v_u_4.watchesSpawn(p88) then
		p88.leftSpawn = true
		local v91 = p90 - p88.joinedAt
		v_u_44(p89, v_u_7.leftSpawn, v91, (p88.onboarding or 0) >= v_u_6.pressedPlay and "after_play" or "before_play", v_u_2.bucket(v91, v_u_8.spawn), v_u_2.bucket(p88.matches, v_u_8.matches))
	end
end
function v_u_4.queue(p92, p93, p94, p95, p96) -- name: queue
	-- upvalues: (copy) v_u_11, (copy) v_u_44, (copy) v_u_7, (copy) v_u_2, (copy) v_u_8, (copy) v_u_1, (copy) v_u_5, (copy) v_u_34, (copy) v_u_6
	if v_u_11[p94] and not p92.queued then
		if p92.overAt ~= nil and not p92.requeued then
			local v97 = p95 - p92.overAt
			v_u_44(p93, v_u_7.requeue, v97, p92.place == "arena" and "play_again" or "lobby_play", v_u_2.outcome(p92.outcome), v_u_2.bucket(v97, v_u_8.requeue))
		end
		if p92.outcome ~= nil then
			p92.requeued = true
		end
		local v98 = p92.mapFirst
		if v98 ~= nil and v98.step == 2 then
			local v99 = p95 - (p92.overAt or p92.joinedAt)
			local v100 = math.max(0, v99)
			v98.step = 3
			local v101 = v_u_2.word("map", v98.map)
			if v101 ~= nil then
				v_u_44(p93, v_u_7.mapFirst, v100, v101, v_u_1.mapSteps[3], v98.kind)
			end
		end
		if p92.step >= v_u_5.matchOver then
			v_u_34(p92, p93, v_u_5.requeued)
		end
		if (p92.onboarding or 0) >= v_u_6.finishedMatch then
			local v102 = v_u_6.queuedAgain
			local v103 = p92.onboarding
			if v103 ~= nil and v102 > v103 then
				p92.onboarding = v102
				local v104 = {
					["kind"] = "onboarding",
					["step"] = nil,
					["name"] = nil,
					["step"] = v102,
					["name"] = v_u_1.onboarding[v102]
				}
				table.insert(p93, v104)
			end
		else
			local v105 = v_u_6.pressedPlay
			local v106 = p92.onboarding
			if v106 ~= nil and v105 > v106 then
				p92.onboarding = v105
				local v107 = {
					["kind"] = "onboarding",
					["step"] = nil,
					["name"] = nil,
					["step"] = v105,
					["name"] = v_u_1.onboarding[v105]
				}
				table.insert(p93, v107)
			end
		end
		p92.session = p96()
		p92.step = 0
		v_u_34(p92, p93, v_u_5.queued)
		p92.queued = true
		p92.matched = false
		p92.refused = false
		p92.queuedAt = p95
		p92.back = false
		return
	elseif p92.queued then
		if (p94 == "matched" or p94 == "teleporting") and not p92.matched then
			p92.matched = true
			v_u_34(p92, p93, v_u_5.matched)
			local v108 = v_u_6.matchFound
			local v109 = p92.onboarding
			if v109 ~= nil and v108 > v109 then
				p92.onboarding = v108
				local v110 = {
					["kind"] = "onboarding",
					["step"] = nil,
					["name"] = nil,
					["step"] = v108,
					["name"] = v_u_1.onboarding[v108]
				}
				table.insert(p93, v110)
			end
			local v111 = p95 - (p92.queuedAt or p95)
			v_u_44(p93, v_u_7.queueWait, v111, "matched", v_u_2.bucket(v111, v_u_8.wait), p92.place)
			return
		elseif p94 == "failed" then
			if p92.matched then
				p92.failedAt = p95
				p92.teleportAt = nil
			else
				p92.refused = true
			end
		else
			if p94 == "idle" then
				if p92.matched then
					if p92.teleportAt ~= nil then
						p92.teleportAt = nil
						p92.failedAt = p95
					end
				else
					local v112 = p92.refused and "failed" or "cancelled"
					local v113 = p95 - (p92.queuedAt or p95)
					v_u_44(p93, v_u_7.queueWait, v113, v112, v_u_2.bucket(v113, v_u_8.wait), p92.place)
					if not p92.refused then
						p92.cancelledAt = p95
					end
				end
				p92.queued = false
			end
			return
		end
	else
		return
	end
end
function v_u_4.phase(p114, p115, p116, p117, p118, p119) -- name: phase
	-- upvalues: (copy) v_u_34, (copy) v_u_5, (copy) v_u_2, (copy) v_u_8, (copy) v_u_6, (copy) v_u_1, (copy) v_u_51
	if p118 and not p114.over then
		if p119 ~= nil and (p116 == "launch" or p116 == "live") then
			p114.bots = p119.bots
			p114.humans = p119.humans
			p114.map = p119.map
			p114.weather = p119.weather
		end
		if (p116 == "launch" or p116 == "live") and not p114.inMatch then
			p114.matches = p114.matches + 1
		end
		if p116 == "launch" then
			p114.inMatch = true
			p114.alive = true
		elseif p116 == "live" then
			p114.inMatch = true
			p114.alive = true
			p114.liveAt = p117
			local v120 = p114.bots
			v_u_34(p114, p115, v_u_5.launched, v120 ~= nil and { v_u_2.bucket(v120, v_u_8.bots) } or nil)
			local v121 = v_u_6.roseFromTube
			local v122 = p114.onboarding
			if v122 ~= nil and v121 > v122 then
				p114.onboarding = v121
				local v123 = {
					["kind"] = "onboarding",
					["step"] = nil,
					["name"] = nil,
					["step"] = v121,
					["name"] = v_u_1.onboarding[v121]
				}
				table.insert(p115, v123)
			end
			if p114.first and p114.riseAt == nil then
				p114.riseAt = p117
				v_u_51(p114, p115, 2)
			end
		end
	else
		return
	end
end
function v_u_4.chest(p124, _) -- name: chest
	if p124.alive and p124.liveAt ~= nil then
		p124.chest = true
	end
end
function v_u_4.combat(p125, _, p126) -- name: combat
	if p125.alive and p125.liveAt ~= nil then
		p125.combat = true
		if p126 then
			p125.hit = true
		end
	end
end
function v_u_4.viewedChest(p127, _) -- name: viewedChest
	if p127.alive and p127.liveAt ~= nil then
		p127.opened = true
	end
end
function v_u_4.gained(p128, _) -- name: gained
	if p128.alive and p128.liveAt ~= nil then
		p128.looted = true
	end
end
function v_u_4.played(p129, p130, p131, p132) -- name: played
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_44, (copy) v_u_7
	local v133 = v_u_2.word("map", p131)
	if v133 == nil or (type(p132) ~= "string" or (table.find(v_u_1.mapKinds, p132) == nil or (p129.place ~= "arena" or (p129.liveAt == nil or (not p129.alive or p129.over))))) then
		return false
	end
	local v134 = p129.mapFirst
	if v134 ~= nil and v134.map == v133 then
		return false
	end
	local v135 = {
		["map"] = nil,
		["kind"] = nil,
		["step"] = 0,
		["map"] = v133,
		["kind"] = p132
	}
	p129.mapFirst = v135
	local v136 = p129.matches
	v135.step = 1
	local v137 = v_u_2.word("map", v135.map)
	if v137 ~= nil then
		v_u_44(p130, v_u_7.mapFirst, v136, v137, v_u_1.mapSteps[1], v135.kind)
	end
	return true
end
function v_u_4.timing(p138) -- name: timing
	-- upvalues: (copy) v_u_9
	local v139
	if p138.riseAt == nil then
		v139 = false
	else
		v139 = p138.timeStep < #v_u_9.steps
	end
	return v139
end
function v_u_4.tick(p140, p141, p142) -- name: tick
	-- upvalues: (copy) v_u_9, (copy) v_u_51, (copy) v_u_4
	local v143 = p140.riseAt
	if v143 == nil then
		return false
	end
	local v144 = p142 - v143
	local v145 = p140.timeStep
	for v146, v147 in v_u_9.at do
		if v147 > v144 then
			continue
		end
		local v148 = v146 + 2
		v145 = math.max(v145, v148)
	end
	v_u_51(p140, p141, v145)
	return v_u_4.timing(p140)
end
function v_u_4.leaving(p149, p150, p151, p152, p153) -- name: leaving
	-- upvalues: (copy) v_u_70
	if not p149.over then
		v_u_70(p149, p150, p151, p152 and "server_closing" or "quit", "none", p153)
	end
end
local function v_u_163(p154, p155, p156, p157) -- name: result
	-- upvalues: (copy) v_u_44, (copy) v_u_7, (copy) v_u_2, (copy) v_u_8
	p154.resulted = true
	p154.pending = false
	local v158
	if p154.liveAt then
		local v159 = (p154.overAt or p154.liveAt) - p154.liveAt
		v158 = math.max(0, v159)
	else
		v158 = 0
	end
	v_u_44(p155, v_u_7.matchResult, p156, v_u_2.outcome(p154.outcome), v_u_2.bucket(p157, v_u_8.kills), v_u_2.bucket(v158, v_u_8.alive))
	local v160 = p154.bots
	if v160 ~= nil then
		v_u_44(p155, v_u_7.matchBots, v160, v_u_2.outcome(p154.outcome), v_u_2.bucket(v160, v_u_8.bots), v_u_2.bucket(p154.humans or 0, v_u_8.humans))
	end
	local v161 = v_u_2.word("map", p154.map)
	if v161 ~= nil then
		v_u_44(p155, v_u_7.matchMap, v158, v161, v_u_2.outcome(p154.outcome), v_u_2.bucket(p157, v_u_8.kills))
	end
	local v162 = v_u_2.word("weather", p154.weather)
	if v162 ~= nil then
		v_u_44(p155, v_u_7.matchWeather, p156, v162, v_u_2.outcome(p154.outcome), v_u_2.bucket(v158, v_u_8.alive))
	end
end
function v_u_4.over(p164, p165, p166, p167, p168, p169, p170) -- name: over
	-- upvalues: (copy) v_u_4, (copy) v_u_2, (copy) v_u_34, (copy) v_u_5, (copy) v_u_6, (copy) v_u_1, (copy) v_u_70, (copy) v_u_44, (copy) v_u_7, (copy) v_u_163
	if p164.over then
		v_u_4.placed(p164, p165, p168, p169)
		return
	else
		p164.over = true
		p164.alive = false
		p164.outcome = v_u_2.outcome(p167)
		p164.overAt = p166
		p164.requeued = false
		p164.kills = p169
		v_u_34(p164, p165, v_u_5.matchOver)
		local v171 = v_u_6.finishedMatch
		local v172 = p164.onboarding
		if v172 ~= nil and v171 > v172 then
			p164.onboarding = v171
			local v173 = {
				["kind"] = "onboarding",
				["step"] = nil,
				["name"] = nil,
				["step"] = v171,
				["name"] = v_u_1.onboarding[v171]
			}
			table.insert(p165, v173)
		end
		v_u_70(p164, p165, p166, "finished", p164.outcome, p169)
		local v174 = p164.liveAt
		local v175 = p164.mapFirst
		if v175 ~= nil and (v175.step == 1 and v174 ~= nil) then
			local v176 = p166 - v174
			local v177 = math.max(0, v176)
			v175.step = 2
			local v178 = v_u_2.word("map", v175.map)
			if v178 ~= nil then
				v_u_44(p165, v_u_7.mapFirst, v177, v178, v_u_1.mapSteps[2], v175.kind)
			end
		end
		if v174 ~= nil then
			local v179 = v_u_44
			local v180 = v_u_7.matchActions
			local v181 = p166 - v174
			v179(p165, v180, math.max(0, v181), p164.chest and "yes" or "no", p164.hit and "dealt" or (p164.combat and "took" or "none"), p164.onboarding == nil and "returning" or "first")
		end
		if p168 == nil or p168 <= 0 then
			p164.pending = true
			if p170 == nil or p170 <= 0 then
				p170 = nil
			end
			p164.provisional = p170
		else
			v_u_163(p164, p165, p168, p169)
		end
	end
end
function v_u_4.placed(p182, p183, p184, p185) -- name: placed
	-- upvalues: (copy) v_u_163
	if p182.over and (not p182.resulted and (p184 ~= nil and p184 > 0)) then
		v_u_163(p182, p183, p184, p185)
	end
end
function v_u_4.settle(p186, p187) -- name: settle
	-- upvalues: (copy) v_u_163
	if p186.pending and not p186.resulted then
		v_u_163(p186, p187, p186.provisional or 1, p186.kills)
	end
end
function v_u_4.resetMatch(p188) -- name: resetMatch
	p188.inMatch = false
	p188.alive = false
	p188.over = false
	p188.liveAt = nil
	p188.chest = false
	p188.combat = false
	p188.hit = false
	p188.pending = false
	p188.resulted = false
	p188.kills = 0
	p188.provisional = nil
	p188.bots = nil
	p188.humans = nil
	p188.map = nil
	p188.weather = nil
	p188.opened = false
	p188.looted = false
	if p188.mapFirst ~= nil and p188.mapFirst.step == 1 then
		p188.mapFirst = nil
	end
	if p188.riseAt ~= nil then
		p188.first = false
	end
end
function v_u_4.teleportStarted(p189, p190) -- name: teleportStarted
	p189.teleportAt = p190
end
function v_u_4.teleportFailed(p191, p192) -- name: teleportFailed
	p191.teleportAt = nil
	p191.failedAt = p192
end
function v_u_4.teleported(p193, p194) -- name: teleported
	-- upvalues: (copy) v_u_1
	local v195 = p193.teleportAt
	local v196
	if v195 == nil then
		v196 = false
	else
		v196 = p194 - v195 <= v_u_1.teleportGraceS
	end
	return v196
end
function v_u_4.carry(p197, p198, p199) -- name: carry
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_3
	local v200
	if p198 == "arena" then
		if p197.step == v_u_5.matched then
			v200 = p197.session
		else
			v200 = nil
		end
	elseif p197.step >= v_u_5.matchOver and p197.step < v_u_5.requeued then
		v200 = p197.session
	else
		v200 = nil
	end
	local v201 = p197.onboarding
	if v201 ~= nil and #v_u_1.onboarding <= v201 then
		v201 = nil
	end
	local v202 = v_u_3.encode
	local v203 = {
		["session"] = v200,
		["matches"] = p197.matches
	}
	local v204
	if p197.since >= 1000000000 then
		v204 = p197.since
	else
		v204 = math.floor(p199)
	end
	v203.since = v204
	v203.onboarding = v201
	v203.outcome = p197.outcome
	v203.requeued = p197.requeued
	return v202(v203)
end
function v_u_4.carryFirst(p205, p206, p207) -- name: carryFirst
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v208 = p205.riseAt
	if v208 == nil or not v_u_4.timing(p205) then
		return nil
	end
	local v209 = v_u_3.encodeFirst
	local v210 = {}
	local v211 = p207 - (p206 - v208) + 0.5
	v210.rise = math.floor(v211)
	v210.step = p205.timeStep
	return v209(v210)
end
function v_u_4.carryMap(p212, p213) -- name: carryMap
	-- upvalues: (copy) v_u_3
	local v214 = p212.mapFirst
	if p213 == "lobby" and (v214 ~= nil and v214.step == 2) then
		return v_u_3.encodeMap({
			["map"] = v214.map,
			["kind"] = v214.kind
		})
	else
		return nil
	end
end
function v_u_4.leave(p215, p216, p217, p218, p219, p220) -- name: leave
	-- upvalues: (copy) v_u_44, (copy) v_u_7, (copy) v_u_2, (copy) v_u_8
	if p215.queued and not p215.matched then
		local v221 = p217 - (p215.queuedAt or p217)
		v_u_44(p216, v_u_7.queueWait, v221, "left", v_u_2.bucket(v221, v_u_8.wait), p215.place)
	end
	local v222 = v_u_2.bucket(p215.matches, v_u_8.matches)
	v_u_44(p216, v_u_7.leave, p217 - p215.joinedAt, v_u_2.where(p215.place, p219, p215), p220 and "server_closing" or v_u_2.recent(p215, p217), v222)
	local v223 = p218 - p215.since
	local v224 = math.max(0, v223)
	v_u_44(p216, v_u_7.sessionMatches, p215.matches, v222, v_u_2.bucket(v224, v_u_8.session), p215.place)
end
function v_u_4.coins(p225, p226, p227, p228, p229, p230) -- name: coins
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v231
	if type(p227) == "number" and (p227 == p227 and (p227 ~= (1 / 0) and p227 ~= (-1 / 0))) then
		local v232 = p227 + 0.5
		v231 = math.floor(v232)
	else
		v231 = nil
	end
	if v231 == nil or v231 < 0 then
		return false, "Amount"
	end
	if v231 == 0 then
		return false, "Zero"
	end
	local v233
	if type(p228) == "number" and (p228 == p228 and (p228 ~= (1 / 0) and p228 ~= (-1 / 0))) then
		local v234 = p228 + 0.5
		v233 = math.floor(v234)
	else
		v233 = nil
	end
	if v233 == nil or v233 < 0 then
		return false, "Balance"
	end
	local v235, v236 = v_u_2.economy(p226, p229, p230)
	if not v235 then
		return false, v236
	end
	local v237 = {
		["kind"] = "economy",
		["name"] = nil,
		["flow"] = nil,
		["currency"] = nil,
		["value"] = nil,
		["balance"] = nil,
		["transaction"] = nil,
		["name"] = p230,
		["flow"] = p226,
		["currency"] = v_u_1.economy.currency,
		["value"] = v231,
		["balance"] = v233,
		["transaction"] = p229
	}
	table.insert(p225, v237)
	return true, nil
end
function v_u_4.roleEvent(p238, p239, p240, p241, p242, p243) -- name: roleEvent
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_44
	if type(p239) ~= "string" or not (table.find(v_u_1.roleEvents, p239) or (table.find(v_u_1.pitchEvents, p239) or (table.find(v_u_1.revengeEvents, p239) or (table.find(v_u_1.cardsEvents, p239) or (table.find(v_u_1.modEvents, p239) or (table.find(v_u_1.statEvents, p239) or (table.find(v_u_1.spendEvents, p239) or (table.find(v_u_1.firstCrateEvents, p239) or (table.find(v_u_1.perfEvents, p239) or table.find(v_u_1.gymEvents, p239)))))))))) then
		return false, "UnknownEvent"
	end
	local v244
	if type(p240) == "number" and (p240 == p240 and (p240 ~= (1 / 0) and p240 ~= (-1 / 0))) then
		local v245 = p240 + 0.5
		v244 = math.floor(v245)
	else
		v244 = nil
	end
	if v244 == nil or v244 < 0 then
		return false, "Value"
	end
	local v246, v247 = v_u_2.fields(p239, p241, p242, p243)
	if v246 == nil then
		return false, v247
	end
	v_u_44(p238, p239, v244, v246[1], v246[2], v246[3])
	return true, nil
end
function v_u_4.mapSecret(p248, p249, p250, p251, p252) -- name: mapSecret
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_44
	local v253
	if type(p252) == "number" and (p252 == p252 and (p252 ~= (1 / 0) and p252 ~= (-1 / 0))) then
		local v254 = p252 + 0.5
		v253 = math.floor(v254)
	else
		v253 = nil
	end
	if v253 == nil or v253 < 0 then
		return false, "Value"
	end
	local v255 = v_u_1.events.mapSecret
	local v256, v257 = v_u_2.fields(v255, p249, p250, p251)
	if v256 == nil then
		return false, v257
	end
	v_u_44(p248, v255, v253, v256[1], v256[2], v256[3])
	return true, nil
end
function v_u_4.progress(p258, p259, p260) -- name: progress
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v261 = v_u_2.path(p259)
	if v261 == nil then
		return false, "BadRole"
	end
	if type(p260) ~= "number" or (p260 % 1 ~= 0 or (p260 < 1 or v_u_1.topLevel < p260)) then
		return false, "BadLevel"
	end
	local v262 = {
		["kind"] = "progression",
		["name"] = nil,
		["step"] = nil,
		["label"] = nil,
		["name"] = v261,
		["step"] = p260,
		["label"] = string.format(v_u_1.progression.levelName, p260)
	}
	table.insert(p258, v262)
	return true, nil
end
return v_u_4