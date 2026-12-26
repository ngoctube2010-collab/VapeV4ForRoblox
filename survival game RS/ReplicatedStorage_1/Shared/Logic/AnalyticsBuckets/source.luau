local v_u_1 = require("../Config/Analytics")
local v_u_13 = {
	["bucket"] = function(p2, p3) -- name: bucket
		local v4 = p3.labels
		if type(p2) ~= "number" or p2 ~= p2 then
			return v4[1]
		end
		local v5 = 1
		for v6, v7 in p3.edges do
			if v7 > p2 then
				continue
			end
			v5 = v6 + 1
		end
		return v4[v5]
	end,
	["cause"] = function(p8, p9) -- name: cause
		if p8 == nil then
			return "died_world"
		end
		local v10 = p8.by
		return type(v10) == "number" and (v10 ~= p9 and v10 ~= 0) and (v10 > 0 and "died_player" or "died_bot") or (p8.kind == "pit" and "died_pit" or "died_world")
	end,
	["outcome"] = function(p11) -- name: outcome
		-- upvalues: (copy) v_u_1
		if p11 ~= nil then
			local v12 = v_u_1.outcomes
			if table.find(v12, p11) ~= nil then
				return p11
			end
		end
		return "lost"
	end
}
local v_u_14 = {
	["waiting"] = "arena_arrival",
	["arrival"] = "arena_arrival",
	["launch"] = "arena_launch",
	["live"] = "arena_alive",
	["countdown"] = "arena_countdown",
	["deathmatch"] = "arena_pit"
}
local v_u_15 = {
	["launch"] = true,
	["live"] = true,
	["countdown"] = true,
	["deathmatch"] = true
}
function v_u_13.where(p16, p17, p18) -- name: where
	-- upvalues: (copy) v_u_14, (copy) v_u_15
	return p16 == "lobby" and (p18.queued and "lobby_queued" or (p18.gym == true and "lobby_gym" or (p18.back and "lobby_after" or "lobby_idle"))) or (p17 == "ended" and "arena_ended" or ((not p18.alive or (p17 == nil or not v_u_14[p17])) and ((p18.over or p17 ~= nil and v_u_15[p17]) and "arena_spectating" or "arena_arrival") or v_u_14[p17]))
end
function v_u_13.recent(p19, p20) -- name: recent
	-- upvalues: (copy) v_u_1, (copy) v_u_13
	local v21 = p19.failedAt
	if v21 ~= nil and p20 - v21 <= v_u_1.recentS then
		return "teleport_failed"
	end
	local v22 = p19.queuedAt
	if p19.queued and (not p19.matched and (v22 ~= nil and p20 - v22 > v_u_1.queueLongS)) then
		return "queue_long"
	end
	local v23 = p19.cancelledAt
	if not p19.queued and (v23 ~= nil and p20 - v23 <= v_u_1.recentS) then
		return "queue_cancel"
	end
	local v24 = p19.outcome
	return (v24 == nil or p19.requeued) and "none" or v_u_13.outcome(v24)
end
local v_u_25 = {
	["wait"] = "wait",
	["kills"] = "kills",
	["alive"] = "alive",
	["requeueWait"] = "requeue",
	["matches"] = "matches",
	["session"] = "session",
	["spawnWait"] = "spawn",
	["bots"] = "bots",
	["humans"] = "humans",
	["revengeLeft"] = "revengeLeft",
	["level"] = "level",
	["games"] = "games",
	["coinsLeft"] = "coinsLeft",
	["modPing"] = "modPing",
	["loadMs"] = "loadMs",
	["pods"] = "pods"
}
function v_u_13.vocabulary() -- name: vocabulary
	-- upvalues: (copy) v_u_1
	local v26 = v_u_1.scales
	local v27 = table.clone(v_u_1.outcomes)
	for _, v28 in v_u_1.recent do
		table.insert(v27, v28)
	end
	return {
		["where"] = table.clone(v_u_1.where),
		["recent"] = v27,
		["outcome"] = table.clone(v_u_1.outcomes),
		["queueEnd"] = table.clone(v_u_1.queueEnds),
		["via"] = table.clone(v_u_1.via),
		["place"] = table.clone(v_u_1.places),
		["wait"] = table.clone(v26.wait.labels),
		["kills"] = table.clone(v26.kills.labels),
		["alive"] = table.clone(v26.alive.labels),
		["requeueWait"] = table.clone(v26.requeue.labels),
		["matches"] = table.clone(v26.matches.labels),
		["session"] = table.clone(v26.session.labels),
		["chest"] = table.clone(v_u_1.chest),
		["combat"] = table.clone(v_u_1.combat),
		["cohort"] = table.clone(v_u_1.cohorts),
		["played"] = table.clone(v_u_1.played),
		["spawnWait"] = table.clone(v26.spawn.labels),
		["bots"] = table.clone(v26.bots.labels),
		["humans"] = table.clone(v26.humans.labels),
		["role"] = table.clone(v_u_1.roles),
		["level"] = table.clone(v26.level.labels),
		["how"] = table.clone(v_u_1.how),
		["changeWhere"] = table.clone(v_u_1.changeWhere),
		["owning"] = table.clone(v_u_1.owning),
		["paid"] = table.clone(v_u_1.paid),
		["games"] = table.clone(v26.games.labels),
		["coinsLeft"] = table.clone(v26.coinsLeft.labels),
		["map"] = table.clone(v_u_1.maps),
		["weather"] = table.clone(v_u_1.weathers),
		["mapStep"] = table.clone(v_u_1.mapSteps),
		["mapKind"] = table.clone(v_u_1.mapKinds),
		["egg"] = table.clone(v_u_1.eggs),
		["eggStep"] = table.clone(v_u_1.eggSteps),
		["pitchState"] = table.clone(v_u_1.pitchStates),
		["pitchLine"] = table.clone(v_u_1.pitchLines),
		["pitchKey"] = table.clone(v_u_1.pitchKeys),
		["pitchSale"] = table.clone(v_u_1.pitchSales),
		["revengeKind"] = table.clone(v_u_1.revengeKinds),
		["revengePhase"] = table.clone(v_u_1.revengePhases),
		["revengeAnswer"] = table.clone(v_u_1.revengeAnswers),
		["revengeEnd"] = table.clone(v_u_1.revengeEnds),
		["revengeChain"] = table.clone(v_u_1.revengeChains),
		["revengeWhy"] = table.clone(v_u_1.revengeWhys),
		["revengeLeft"] = table.clone(v26.revengeLeft.labels),
		["revengeArm"] = table.clone(v_u_1.revengeArms),
		["spender"] = table.clone(v_u_1.spenders),
		["robuxItem"] = table.clone(v_u_1.robuxItems),
		["firstCrateArm"] = table.clone(v_u_1.firstCrateArms),
		["firstCrateStep"] = table.clone(v_u_1.firstCrateSteps),
		["variant"] = table.clone(v_u_1.variants),
		["chestTier"] = table.clone(v_u_1.chestTiers),
		["chestSource"] = table.clone(v_u_1.chestSources),
		["cardSource"] = table.clone(v_u_1.cardSources),
		["crateKind"] = table.clone(v_u_1.crateKinds),
		["crateWhere"] = table.clone(v_u_1.crateWheres),
		["crateAnswer"] = table.clone(v_u_1.crateAnswers),
		["bracketMove"] = table.clone(v_u_1.bracketMoves),
		["bracketTier"] = table.clone(v_u_1.bracketTiers),
		["abDay"] = table.clone(v_u_1.abDays),
		["abProduct"] = table.clone(v_u_1.abProducts),
		["modKind"] = table.clone(v_u_1.modKinds),
		["modAct"] = table.clone(v_u_1.modActs),
		["modPing"] = table.clone(v26.modPing.labels),
		["modReason"] = table.clone(v_u_1.modReasons),
		["modSubject"] = table.clone(v_u_1.modSubjects),
		["modFrom"] = table.clone(v_u_1.modFroms),
		["modSource"] = table.clone(v_u_1.modSources),
		["modLength"] = table.clone(v_u_1.modLengths),
		["modDecision"] = table.clone(v_u_1.modDecisions),
		["adminAct"] = table.clone(v_u_1.adminActs),
		["adminTarget"] = table.clone(v_u_1.adminTargets),
		["queueLane"] = table.clone(v_u_1.queueLanes),
		["placeBucket"] = table.clone(v_u_1.placeBuckets),
		["waitArm"] = table.clone(v_u_1.waitArms),
		["waitStep"] = table.clone(v_u_1.waitSteps),
		["loadMs"] = table.clone(v26.loadMs.labels),
		["pods"] = table.clone(v26.pods.labels),
		["loadPhase"] = table.clone(v_u_1.loadPhases),
		["perfDevice"] = table.clone(v_u_1.perfDevices),
		["perfLow"] = table.clone(v_u_1.perfLows),
		["gymEnd"] = table.clone(v_u_1.gymEnds),
		["gymPump"] = table.clone(v_u_1.gymPumps)
	}
end
local v_u_29 = v_u_13.vocabulary()
local v_u_30 = {
	["level"] = { 1, v_u_1.topLevel },
	["games"] = { 0, (1 / 0) },
	["coinsLeft"] = { 0, (1 / 0) },
	["pods"] = { 1, (1 / 0) }
}
function v_u_13.word(p31, p32) -- name: word
	-- upvalues: (copy) v_u_29, (copy) v_u_25, (copy) v_u_30, (copy) v_u_13, (copy) v_u_1
	local v33 = v_u_29[p31]
	if v33 == nil then
		return nil
	else
		local v34 = v_u_25[p31]
		if v34 ~= nil then
			local v35
			if type(p32) == "number" and (p32 == p32 and p32 ~= (1 / 0)) then
				v35 = p32 ~= (-1 / 0)
			else
				v35 = false
			end
			if v35 then
				local v36 = v_u_30[p31]
				if v36 == nil or p32 % 1 == 0 and (p32 >= v36[1] and v36[2] >= p32) then
					return v_u_13.bucket(p32, v_u_1.scales[v34])
				else
					return nil
				end
			end
		end
		if type(p32) == "string" and table.find(v33, p32) ~= nil then
			return p32
		else
			return nil
		end
	end
end
function v_u_13.fields(p37, p38, p39, p40) -- name: fields
	-- upvalues: (copy) v_u_1, (copy) v_u_13
	local v41 = v_u_1.fields[p37]
	if v41 == nil then
		return nil, "UnknownEvent"
	end
	local v42 = { p38, p39, p40 }
	local v43 = {}
	for v44, v45 in v41 do
		local v46 = v_u_13.word(v45, v42[v44])
		if v46 == nil then
			return nil, ("BadField%*"):format(v44)
		end
		v43[v44] = v46
	end
	return v43, nil
end
function v_u_13.splitLoad(p47, p48, p49) -- name: splitLoad
	-- upvalues: (copy) v_u_13
	local v50
	if type(p47) == "number" and (p47 == p47 and p47 ~= (1 / 0)) then
		v50 = p47 ~= (-1 / 0)
	else
		v50 = false
	end
	if not v50 or p47 < 0 then
		return nil, "Ms"
	end
	local v51 = p48 == 0 and 1 or p48
	local v52, v53 = v_u_13.fields("SplitLoad", p47, v51, p49)
	if v52 == nil then
		return nil, v53
	end
	local v54 = {}
	local v55 = p47 + 0.5
	v54.value = math.floor(v55)
	v54.fields = v52
	return v54, nil
end
function v_u_13.gymEnd(p56, p57) -- name: gymEnd
	-- upvalues: (copy) v_u_1
	if not p56.leaving then
		return p56.stood and "stood" or "other"
	end
	if p57 then
		return "other"
	end
	if p56.locked then
		return "match"
	end
	local v58 = p56.idleS
	local v59 = p56.idleAge
	local v60
	if type(v58) == "number" and (v58 == v58 and v58 ~= (1 / 0)) then
		v60 = v58 ~= (-1 / 0)
	else
		v60 = false
	end
	if v60 then
		local v61
		if type(v59) == "number" and (v59 == v59 and v59 ~= (1 / 0)) then
			v61 = v59 ~= (-1 / 0)
		else
			v61 = false
		end
		if v61 and (v_u_1.gymSit.idleS <= v58 and (v59 >= 0 and v59 <= v_u_1.gymSit.idleFreshS)) then
			return "idle"
		end
	end
	return "quit"
end
function v_u_13.gymPump(p62, p63) -- name: gymPump
	-- upvalues: (copy) v_u_1
	local v64
	if type(p62) == "number" and (p62 == p62 and p62 ~= (1 / 0)) then
		v64 = p62 ~= (-1 / 0)
	else
		v64 = false
	end
	if v64 then
		local v65
		if type(p63) == "number" and (p63 == p63 and p63 ~= (1 / 0)) then
			v65 = p63 ~= (-1 / 0)
		else
			v65 = false
		end
		if v65 and (p62 > 0 and p63 > 0) then
			return math.min(p63, p62) / p62 >= v_u_1.gymSit.pumpMost and "most" or "some"
		end
	end
	return "none"
end
function v_u_13.sku(p66, p67, p68) -- name: sku
	-- upvalues: (copy) v_u_1
	local v69 = v_u_1.economy.rows[p66]
	if v69 == nil then
		return nil
	else
		local v70 = v69.sku
		if string.find(v70, "%", 1, true) then
			if string.find(v70, "%s", 1, true) then
				if p67 ~= nil then
					local v71 = v_u_1.roles
					if table.find(v71, p67) ~= nil then
						if string.find(v70, "%d", 1, true) then
							local v72
							if type(p68) == "number" and (p68 == p68 and p68 ~= (1 / 0)) then
								v72 = p68 ~= (-1 / 0)
							else
								v72 = false
							end
							local v73 = not v72 and 0 or p68
							if v73 % 1 == 0 and (v73 >= 2 and v_u_1.topLevel >= v73) then
								local v74 = v_u_1.skuPair
								local v75 = v73 / math.max(1, v74)
								local v76 = math.ceil(v75)
								if v76 < 2 then
									return nil
								else
									return string.format(v70, p67, v76)
								end
							else
								return nil
							end
						else
							return string.format(v70, p67)
						end
					end
				end
				return nil
			else
				local v77
				if type(p68) == "number" and (p68 == p68 and p68 ~= (1 / 0)) then
					v77 = p68 ~= (-1 / 0)
				else
					v77 = false
				end
				local v78 = not v77 and 0 or p68
				if v78 % 1 == 0 and (v78 >= 1 and v_u_1.packs >= v78) then
					return string.format(v70, v78)
				else
					return nil
				end
			end
		else
			return v70
		end
	end
end
function v_u_13.skus() -- name: skus
	-- upvalues: (copy) v_u_1, (copy) v_u_13
	local v79 = {}
	for v80, v81 in v_u_1.economy.rows do
		if string.find(v81.sku, "%", 1, true) then
			if string.find(v81.sku, "%s", 1, true) then
				for _, v82 in v_u_1.roles do
					if string.find(v81.sku, "%d", 1, true) then
						for v83 = 2, v_u_1.topLevel do
							local v84 = v_u_13.sku(v80, v82, v83)
							if not v84 then
								continue
							end
							v79[v84] = v81
						end
					else
						v79[v_u_13.sku(v80, v82)] = v81
					end
				end
			else
				for v85 = 1, v_u_1.packs do
					v79[v_u_13.sku(v80, nil, v85)] = v81
				end
			end
		else
			v79[v81.sku] = v81
		end
	end
	return v79
end
local v_u_86 = v_u_13.skus()
function v_u_13.economy(p87, p88, p89) -- name: economy
	-- upvalues: (copy) v_u_86
	local v90
	if type(p89) == "string" then
		v90 = v_u_86[p89]
	else
		v90 = nil
	end
	if v90 == nil then
		return false, "BadSku"
	elseif p87 == v90.flow then
		if p88 == v90.kind then
			return true, nil
		else
			return false, "BadKind"
		end
	else
		return false, "BadFlow"
	end
end
function v_u_13.path(p91) -- name: path
	-- upvalues: (copy) v_u_1
	if type(p91) == "string" then
		local v92 = v_u_1.roles
		if table.find(v92, p91) ~= nil then
			return string.format(v_u_1.progression.path, p91)
		end
	end
	return nil
end
return v_u_13