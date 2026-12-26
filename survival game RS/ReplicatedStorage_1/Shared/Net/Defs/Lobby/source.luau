local v1 = {
	["domain"] = "Lobby",
	["remotes"] = nil
}
local v2 = {
	["QueueJoin"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; lobby: PLAY (a party member\'s queues the whole party) ; arena: PLAY AGAIN (DESIGN \194\1676.10), a vote while your party is here (2026-12-21) ; reasons: Offline, AlreadyQueued, TooFast, PartnerBusy (lobby: your partner is not idle), Alive (arena: a living contestant of a running match), NotReady (arena: no gate yet) [BACKEND]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["QueueLeave"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() ; cancel the queue (no-op when idle); a duo unit or an arena pairing is cancelled for both [BACKEND]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["QueueStartNow"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; START NOW: launch the presser\'s forming lane with whoever is in it (testers, or everyone while the Worker\'s startNowForAll is on) ; reasons: NotAllowed, NotReady, Offline, TooFast [BACKEND]",
		["rate"] = {
			["n"] = 1,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["QueueStatus"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Queue.QueueStatus, on every change [BACKEND]",
		["places"] = { "lobby", "arena" }
	},
	["PartyInvite"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(userId: number) -> (ok, reason?) ; a finite integer 1..2^53 present in Players (or a Studio ghost 1001-1099), not self ; reasons: Self, NotFound, Full, Taken, Busy, Queued, Cooldown, TooMany [LOBBY]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["PartyRespond"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(fromUserId: number, accept: boolean) -> (ok, reason?) ; reasons: Expired, Full, Taken, Busy, Queued, BadRequest [LOBBY]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["PartyLeave"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() ; leave your party, or (lobby) withdraw your invite ; ignored while either member is joining, queued, matched, teleporting or offline ; arena (2026-12-21): out of the party you are here with: PLAY AGAIN and LEAVE are yours alone again [LOBBY; arena PartyService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["PartyVote"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Party.VoteView, to every member on every change (2026-12-21) ; the votes themselves are QueueJoin (again), MatchLeave (lobby) and QueueLeave (withdrawn) [arena PartyService]",
		["places"] = { "arena" }
	},
	["PartyState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Party.PartyView, on join and on every change touching the player [LOBBY]",
		["places"] = { "lobby" }
	},
	["PartyNotice"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Party.PartyNotice: a one-off toast line [LOBBY]",
		["places"] = { "lobby", "arena" }
	},
	["PartyFriendInvite"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() ; v3: the client is opening Roblox\'s friend invite ; the server records the time for this player (the 10-minute window in which a friend joining through LaunchData `sgp:<userId>` is partied with them; PLAN-v3 D16) [LOBBY PartyService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 10
		},
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1