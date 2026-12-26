local v1 = {
	["version"] = 3,
	["queue"] = "solo",
	["queues"] = {
		["solo"] = {
			["teamSize"] = 1
		},
		["duo"] = {
			["teamSize"] = 2
		},
		["rookie"] = {
			["teamSize"] = 1
		},
		["tier2"] = {
			["teamSize"] = 1
		},
		["tier0"] = {
			["teamSize"] = 1
		}
	},
	["partyMax"] = 4,
	["rookieLane"] = true,
	["rookieHumans"] = 4,
	["rookieCountdownS"] = 6,
	["tier2Lane"] = true,
	["tier2Humans"] = 12,
	["tier0Lane"] = true,
	["tier0Humans"] = 12,
	["lobbySize"] = 24,
	["autoStart"] = true,
	["startNowForAll"] = false,
	["autoStartSeconds"] = 180,
	["autoStartMinPlayers"] = 1,
	["earlyPlayers"] = 2,
	["earlyCountdownS"] = 45,
	["minPlayers"] = 10,
	["fillCountdownS"] = 30,
	["pollMs"] = {
		["queued"] = 2000,
		["countdown"] = 1000,
		["matched"] = 1000
	},
	["ticketLeaseS"] = 15,
	["leadGapMs"] = 1500,
	["bindFallbackS"] = 4,
	["launchByS"] = 20,
	["arriveByS"] = 45,
	["arrivalQuorum"] = 1,
	["bootDeadlineS"] = 90,
	["heartbeatS"] = 15,
	["lostAfterS"] = 60,
	["maxUsersPerJoin"] = 50,
	["serverIds"] = "code",
	["maxWaitS"] = 0,
	["regroupS"] = 3,
	["regionPools"] = false,
	["regionMinHumans"] = {
		["solo"] = 12,
		["tier2"] = 6,
		["rookie"] = 1,
		["duo"] = 0,
		["tier0"] = 1
	},
	["regionAlias"] = {},
	["test"] = {
		["autoStartSeconds"] = 3,
		["pollMs"] = 500,
		["leadGapMs"] = 0,
		["bindFallbackS"] = 1,
		["arriveByS"] = 10
	}
}
return v1