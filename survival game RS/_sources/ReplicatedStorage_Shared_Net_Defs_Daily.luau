local v1 = {
	["domain"] = "Daily",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Claimed"] = "Claimed",
		["Changed"] = "Changed"
	}
}
local v2 = {
	["DailyGet"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Wire?) ; the player\'s state now (the menu opening, the client\'s start, its countdown done) ; NotReady while the records are not read [DailyService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["DailyClaim"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(step: integer 1..7, the day the menu shows) -> (ok, reason?, { k = \'crate\' | \'chest\' | \'coins\', n = amount, id?, t = tier?, s = step } | Wire?) ; checks in order: BadRequest (a step not 1..7), NotReady (no living body, the records not read), TooFar (the root beyond Config/Daily.reach of the pedestal), Claimed (the next claim waits: its Wire third), Changed (not the day the server would give: its Wire third), then the grant\'s own Busy, Locked, Offline, Full, NotReady (Known answers Claimed) [DailyService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["DailyState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Wire | false) ; the player\'s state whenever it changed (the records read, a claim, the next claim ready, a variant decided), only to that player [DailyService]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1