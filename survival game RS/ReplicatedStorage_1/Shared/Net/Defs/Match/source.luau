local v1 = {
	["domain"] = "Match",
	["remotes"] = nil
}
local v2 = {
	["MatchAddress"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.Address: the Construct speaks (chime, caption bar, chat line)",
		["places"] = { "arena" }
	},
	["MatchFeed"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.FeedLine to everyone",
		["places"] = { "arena" }
	},
	["MatchCompass"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.CompassTarget to one player, 4 Hz",
		["places"] = { "arena" }
	},
	["MatchResult"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.Result when you fall or the match ends",
		["places"] = { "arena" }
	},
	["MatchKill"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.KillNote to the killer (a player) once per kill, after the death is stamped ; a trap kill credits the trap\'s owner [MATCH]",
		["places"] = { "arena" }
	},
	["MatchTeam"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.TeamInfo to each seated player when the seating ends (and after a Studio restart) [MATCH]",
		["places"] = { "arena" }
	},
	["MatchMate"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Match.MateState to each player with a partner, on change at most 4 Hz plus every 1 s (< 60 bytes; the client validates the numbers) [MATCH CompassService]",
		["places"] = { "arena" }
	},
	["MatchLeave"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(alive: boolean?) ; a player who is out returns to the lobby now (a vote while their party is here) ; exactly true: one still fighting leaves too, a forfeit (the top-left key, 2026-12-21)",
		["rate"] = {
			["n"] = 1,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["SpectateNext"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(step: number) ; +1 / -1 through the living",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["SpectateTarget"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(ref: number?, name: string?) ; who you watch now (the server moved your ReplicationFocus)",
		["places"] = { "arena" }
	},
	["ClanInviteKiller"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; the caller\'s last killer this match, resolved by the server (never a name or an id from the client), invited to the caller\'s clan, once a fall ; NoKiller (none, a teammate), Used (pressed for this fall), NotInClan, NotAllowed (not the owner or an admin), Full (30), InClan (the killer is in a clan), TooMany (40 open), Gone, Offline (the store, or the killer\'s record, did not answer: nothing sent) ; a bot killer answers as a player would from the clan\'s record (true, or its refusals) and nothing is written ; a player\'s invite goes through Platform/Clans/Invites (how kill), seen at their next lobby join [KillInviteService, Config/DeathInvite]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1