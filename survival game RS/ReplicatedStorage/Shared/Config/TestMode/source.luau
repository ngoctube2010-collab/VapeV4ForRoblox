local v1 = table.freeze
local v2 = {
	["groupId"] = 776424660,
	["folder"] = "SgTest",
	["commands"] = nil,
	["chest"] = nil,
	["crate"] = nil,
	["snowballs"] = nil,
	["map"] = nil,
	["resetKickS"] = 2,
	["resetSettleS"] = 3,
	["words"] = nil,
	["reasons"] = nil,
	["commands"] = table.freeze({
		["lobby"] = table.freeze({
			["chest"] = "/chest",
			["coins"] = "/coins",
			["unlock"] = "/unlock",
			["reset"] = "/reset",
			["map"] = "/map"
		}),
		["arena"] = table.freeze({
			["class"] = "/class",
			["snowballs"] = "/snowballs",
			["map"] = "/map"
		})
	}),
	["chest"] = table.freeze({
		["source"] = "daily",
		["keyPrefix"] = "sgtest-"
	}),
	["crate"] = table.freeze({
		["prefix"] = "sgtest-crate-",
		["retryS"] = nil,
		["retryS"] = table.freeze({ 3, 10, 30 })
	}),
	["snowballs"] = table.freeze({
		["item"] = "snowball",
		["count"] = 16
	}),
	["map"] = table.freeze({
		["store"] = "sg_testmode_v1",
		["key"] = "map",
		["devAttribute"] = "DevTestMap"
	}),
	["words"] = table.freeze({
		["notMember"] = "TEST COMMANDS ARE FOR HOOK INC",
		["failed"] = "THAT DID NOT WORK \194\183 TRY AGAIN",
		["chest"] = "CARD CHEST GIVEN",
		["chestCoins"] = "A COINS ACCOUNT \194\183 +%d COINS",
		["chestRefused"] = "NO CHEST \194\183 %s",
		["coins"] = "COINS \194\183 %d",
		["coinsUse"] = "USE /COINS 0-%d",
		["unlock"] = "EVERY CLASS OWNED",
		["unlockAlready"] = "YOU OWN EVERY CLASS",
		["unlockSome"] = "%d CLASSES NOT UNLOCKED \194\183 TRY AGAIN",
		["resetLocked"] = "NOT WHILE MATCHED",
		["reset"] = "RECORDS WIPED \194\183 REJOINING",
		["resetKick"] = "RESET DONE \194\183 REJOIN HOOK TEST",
		["resetFailed"] = "RESET FAILED \194\183 TRY AGAIN",
		["class"] = "CLASS \194\183 %s",
		["classUse"] = "USE /CLASS %s",
		["snowballs"] = "+%d SNOWBALLS",
		["snowballsAway"] = "NOT IN THE MATCH",
		["snowballsFull"] = "NO ROOM FOR SNOWBALLS",
		["map"] = "HOOK TEST MAP \194\183 %s",
		["mapDefault"] = "HOOK TEST MAP \194\183 %s \194\183 DEFAULT",
		["mapShow"] = "%s \194\183 %s",
		["mapSet"] = "HOOK TEST MAP \194\183 %s \194\183 %s",
		["mapLobby"] = "FROM THE NEXT MATCH",
		["mapArena"] = "NEXT MATCH",
		["mapUse"] = "USE /MAP %s OR RANDOM",
		["mapSep"] = ", ",
		["mapFailed"] = "MAP NOT SAVED \194\183 TRY AGAIN",
		["mapUnread"] = "MAP NOT READ \194\183 TRY AGAIN"
	}),
	["reasons"] = table.freeze({
		["NotReady"] = "NOT READY",
		["Offline"] = "RECORD OFFLINE",
		["Busy"] = "BUSY",
		["Locked"] = "MATCHED",
		["Known"] = "ALREADY GIVEN",
		["Full"] = "TOO MANY UNOPENED",
		["BadRequest"] = "BAD REQUEST"
	})
}
return v1(v2)