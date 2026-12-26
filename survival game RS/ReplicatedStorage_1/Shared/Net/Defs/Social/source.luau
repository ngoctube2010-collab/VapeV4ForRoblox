local v1 = {
	["domain"] = "Social",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Hidden"] = "Hidden",
		["Claimed"] = "Claimed",
		["NotDone"] = "NotDone",
		["NotSeen"] = "NotSeen"
	}
}
local v2 = {
	["SocialGet"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Wire?) ; the player\'s state now (the client\'s start, the menu opening) ; NotReady while the records are not read [SocialService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["SocialSeen"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Wire?) ; the menu showed: the account is marked asked (once ever; LIKE may then tick on a later real rejoin) ; NotReady (no living body, the records not read), TooFar (beyond Config/Social.reach of the pedestal), Hidden, Claimed [SocialService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["SocialFavorite"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(done: true) -> (ok, reason?, Wire?) ; Roblox\'s favorite prompt answered Success (or GetFavoriteAsync true) for the start place: kept ; BadRequest (not true), NotAllowed, NotReady, Hidden, Claimed, NotSeen (the menu never showed) [SocialService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["SocialClaim"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, { k = \'crate\' | \'coins\', n = amount, id?, t = tier? } | Wire?) ; checks in order: NotReady (no living body, the records not read), TooFar, Claimed, Hidden, NotDone (a step not ticked: its Wire third), then the grant\'s own Busy, Locked, Offline, Full, NotReady (Known answers Claimed) [SocialService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["SocialState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Wire | false) ; the player\'s state whenever it changed (the records read, Games, the menu seen, the favorite, the like earned at the join, the claim), only to that player [SocialService]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1