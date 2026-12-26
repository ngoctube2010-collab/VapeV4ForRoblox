local v1 = {
	["domain"] = "Moderation",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["BadRequest"] = "BadRequest",
		["NotFound"] = "NotFound",
		["TooFast"] = "TooFast",
		["NotAdmin"] = "NotAdmin",
		["Self"] = "Self",
		["Bot"] = "Bot",
		["Admin"] = "Admin",
		["Already"] = "Already",
		["TryLater"] = "TryLater",
		["NotBanned"] = "NotBanned",
		["NoAppeal"] = "NoAppeal",
		["InMatch"] = "InMatch",
		["NotCards"] = "NotCards"
	}
}
local v2 = {
	["ModState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(state: Types/Moderation.State) to the player once their record was asked for, and when whether they are an admin changes [MODERATION]",
		["places"] = { "lobby", "arena" }
	},
	["ModNotice"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(text: string, tone: \"Friendly\" | \"Neutral\" | \"Hazard\" | \"Hostile\", chat: boolean) a line to show: an admin command\'s reply ; chat true: a system chat message (RBXSystem), else a toast [MODERATION]",
		["places"] = { "lobby", "arena" }
	},
	["ModTargets"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, targets: { Types/Moderation.Target }) ; the REPORT panel\'s WHO list: arena, the match\'s other contestants, bots included (killer, watched, alive, fallen); lobby, this server\'s other players; (fix round) to an admin, each player\'s `top` reason, the BAN sheet\'s pick [MODERATION]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModReport"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(subject: number | \"killer\", reason: Types/Moderation.Reason, from: \"card\" | \"spectate\" | \"settings\") -> (ok, reason?) ; checks in order: the types BadRequest ; \"killer\" is the caller\'s last killer in this match, a ref a contestant of this match (arena) or a player here (lobby) NotFound ; the caller\'s own Self ; 10 an hour per reporter in this server TooFast ; once per reporter per subject in 24 h Already (a bot\'s in this server\'s memory, then (true) and dropped: its answers are a player\'s) ; the subject\'s record written TryLater [MODERATION]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 0.2
		},
		["places"] = { "lobby", "arena" }
	},
	["ModBan"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(target: number, length: \"1d\" | \"7d\" | \"perm\", reason: Types/Moderation.Reason) -> (ok, reason?) ; the spectate confirm sheet\'s BAN NOW and the panel\'s BAN ; checks in order: an admin NotAdmin ; the types BadRequest ; a contestant of this match or a player here (the panel: any UserId > 0) NotFound ; a bot Bot ; an admin Admin ; written TryLater [MODERATION]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModUnban"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(userId: number) -> (ok, reason?) ; the panel\'s UNBAN ; checks: an admin NotAdmin ; a UserId > 0 BadRequest ; a ban in force NotBanned ; written TryLater ; clearedAt = now, UnbanAsync if the record has `platform` [MODERATION]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModList"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(kind: \"reports\" | \"appeals\" | \"bans\", cursor: \"first\" | \"next\") -> (ok, reason?, page: Types/Moderation.Page?) ; pages of Config/Moderation.list.page rows from the kind\'s ordered index (the server keeps the admin\'s pages for list.keepPagesS) ; NotAdmin, BadRequest, TryLater [MODERATION]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["ModDecide"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(userId: number, decision: \"lift\" | \"uphold\") -> (ok, reason?) ; the panel\'s LIFT and UPHOLD on an open appeal ; NotAdmin, BadRequest, NoAppeal, TryLater [MODERATION]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModClear"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(userId: number) -> (ok, reason?) ; the panel\'s CLEAR: clearedAt = now, the review index row removed ; NotAdmin, BadRequest, TryLater [MODERATION]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModCommand"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(text: string of 1-200 characters) -> (ok, reason?, reply: string) ; an admin\'s chat command as typed (/ban, /unban, /mod, /reports, /appeals: the client\'s TextChatCommands), parsed by Logic/ModCommand and acted on here ; the reply is the line the client shows as a system message ; NotAdmin, BadRequest [MODERATION]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModPlayers"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, rows: { Types/Moderation.PlayerRow }) ; the PLAYER tab\'s WHO list: this server\'s players (never a bot), the caller first, each with their queue tier and cards ; NotAdmin [ADMIN]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 0.5
		},
		["places"] = { "lobby", "arena" }
	},
	["ModSetTier"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(userId: number, tier: number) -> (ok, reason?) ; SET QUEUE TIER: checks in order: an admin NotAdmin ; a UserId > 0 and a whole tier 0..3 (0: tier 0.9) BadRequest ; a player here NotFound ; not mid-match (arena) InMatch ; one write per player at a time TooFast ; the bracket record written (Platform/Brackets.set) TryLater. The next queue join names the new tier [ADMIN]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 0.2
		},
		["places"] = { "lobby", "arena" }
	},
	["ModResetCards"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(userId: number) -> (ok, reason?) ; RESET CARDS (after the panel\'s confirm sheet): checks in order: an admin NotAdmin ; a UserId > 0 BadRequest ; a player here NotFound ; their cards record read and writable TryLater ; a cards account NotCards ; not mid-match or queued for one InMatch ; one write per player at a time TooFast ; the backup (sg_cards_reset_v1) written first, then the reset (Logic/CardsData.reset) TryLater [ADMIN]",
		["rate"] = {
			["n"] = 1,
			["perS"] = 0.1
		},
		["places"] = { "lobby", "arena" }
	},
	["ModStats"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(period: \"24h\" | \"7d\") -> (ok, reason?, stats: Types/Moderation.Stats?) ; the STATS tab: the requeue counts by lane and placement (Platform/Services/RequeueService.read) ; NotAdmin, BadRequest, TryLater [ADMIN]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 0.2
		},
		["places"] = { "lobby", "arena" }
	}
}
v1.remotes = v2
return v1