local v1 = table.freeze
local v2 = {
	["seats"] = 30,
	["tagMembers"] = 5,
	["name"] = nil,
	["tagLength"] = 4,
	["tagEveryS"] = 604800,
	["invites"] = nil,
	["createEveryS"] = 60,
	["kickedS"] = 604800,
	["kickedMost"] = 100,
	["open"] = nil,
	["pool"] = nil,
	["chat"] = nil,
	["stores"] = nil,
	["recheckS"] = 120,
	["notices"] = nil,
	["roles"] = nil,
	["name"] = table.freeze({
		["min"] = 3,
		["max"] = 20
	}),
	["invites"] = table.freeze({
		["maxOpen"] = 40,
		["friendS"] = 2592000,
		["findS"] = 600,
		["perPlayer"] = 20,
		["perRequest"] = 40,
		["friends"] = 200,
		["friendsRead"] = 1000,
		["friendsCacheS"] = 60,
		["playedCacheS"] = 600,
		["lastRead"] = 300,
		["batch"] = 100,
		["hintsMost"] = 200
	}),
	["open"] = table.freeze({
		["ttlS"] = 2592000,
		["refreshS"] = 21600,
		["rows"] = 50,
		["listCacheS"] = 30,
		["readMost"] = 200,
		["poolMost"] = 600,
		["poolKeepS"] = 600,
		["unknownPerMin"] = 6,
		["infoCacheS"] = 60,
		["statsEveryS"] = 3600
	}),
	["pool"] = table.freeze({
		["ttlS"] = 120,
		["refreshS"] = 60,
		["closeS"] = 10
	}),
	["chat"] = table.freeze({
		["maxLength"] = 200,
		["keep"] = 20,
		["most"] = 60,
		["ttlS"] = 21600,
		["perS"] = 1,
		["groups"] = 16,
		["storedGroups"] = 8,
		["audience"] = 60,
		["audienceCacheS"] = 10,
		["pollS"] = 10,
		["skewMs"] = 5000,
		["holdS"] = 25,
		["seenEveryS"] = 30,
		["joinAgainS"] = 21600,
		["joinCheckS"] = 3,
		["history"] = nil,
		["safeDays"] = 30,
		["safe"] = nil,
		["history"] = table.freeze({
			["keepS"] = 2592000,
			["most"] = 300,
			["maxBytes"] = 409600,
			["joins"] = 60,
			["page"] = 30,
			["flushS"] = 20,
			["jitterS"] = 10,
			["tries"] = 3,
			["closeS"] = 20,
			["cacheS"] = 15,
			["pruneEveryS"] = 3600
		}),
		["safe"] = table.freeze({
			["writeS"] = 120,
			["firstS"] = 20,
			["checkS"] = 60,
			["confirmS"] = 86400,
			["readS"] = 300,
			["most"] = 500,
			["tries"] = 3
		})
	}),
	["stores"] = table.freeze({
		["clans"] = "Clans",
		["here"] = "ClanHere",
		["open"] = "ClanOpen",
		["chatPrefix"] = "ClanChat_",
		["history"] = "ClanChat",
		["lastPlayed"] = "SgLastPlayed",
		["clanTopic"] = "clan:",
		["userTopic"] = "clanu:"
	}),
	["notices"] = table.freeze({
		["invited"] = "{NAME} INVITED YOU",
		["found"] = "{NAME} WANTS YOU",
		["kicked"] = "YOU WERE REMOVED FROM {NAME}",
		["role"] = "YOU ARE NOW {ROLE}",
		["owner"] = "THE CLAN IS YOURS",
		["tag"] = "TAG SET: {TAG}",
		["full"] = "THE CLAN IS FULL",
		["declined"] = "{NAME} DECLINED"
	}),
	["roles"] = table.freeze({
		["owner"] = "OWNER",
		["admin"] = "AN ADMIN",
		["member"] = "A MEMBER"
	})
}
return v1(v2)