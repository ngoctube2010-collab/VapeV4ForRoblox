local v1 = {
	["domain"] = "Present",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Claimed"] = "Claimed",
		["Ended"] = "Ended"
	}
}
local v2 = {
	["PresentClaim"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Types/Cards.PresentGift | Types/Cards.PresentState?) ; the gift: { id } the crate to open at once (OpeningController.open), or { coins } a coins account was given ; checks in order: Ended (past Config/Present\'s end), NotReady (no living body, the records not read), TooFar (the root beyond Config/Present\'s reach of the tree), Claimed (today\'s was given: its PresentState third), then the grant\'s own Busy, Locked, Offline, Full, NotReady (Known answers Claimed) [WINTER lane F: PresentService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["PresentState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Types/Cards.PresentState) ; the player\'s present whenever it changed (the records read, a claim, the next day\'s present ready, the tree gone), only to that player [WINTER lane F: PresentService]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1