local v1 = {
	["domain"] = "Clan",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["InClan"] = "InClan",
		["NotInClan"] = "NotInClan",
		["BadName"] = "BadName",
		["BadTag"] = "BadTag",
		["Filtered"] = "Filtered",
		["TagTaken"] = "TagTaken",
		["TooFew"] = "TooFew",
		["TooSoon"] = "TooSoon",
		["Full"] = "Full",
		["TooMany"] = "TooMany",
		["Expired"] = "Expired",
		["Gone"] = "Gone",
		["ChatOff"] = "ChatOff",
		["Muted"] = "Muted",
		["Offline"] = "Offline",
		["NoPoints"] = "NoPoints",
		["Closed"] = "Closed",
		["Kicked"] = "Kicked"
	}
}
local v2 = {
	["ClanGet"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Types/Clan.ClanView?) ; the player\'s clan now (the client\'s start, the menu opening) ; NotReady while the records are not read [CL-A ClanService]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanCreate"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ name: string }) -> (ok, reason?, clanId?) ; a new clan, the caller its owner (free); its language and chat groups the owner\'s ; BadRequest, NotReady, InClan, BadName, Filtered, Offline [CL-A]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 10
		},
		["places"] = { "lobby" }
	},
	["ClanTag"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ tag: string }) -> (ok, reason?) ; the owner claims or changes the tag (any case in, stored uppercase), unique, filtered ; BadRequest, NotInClan, NotAllowed (not the owner), TooFew (< 5 members), BadTag, Filtered, TagTaken, TooSoon, Offline [CL-A]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanLeave"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; leave the clan; the owner\'s goes to the longest-standing admin, else member; the last member\'s deletes it (its tag freed) ; NotInClan, Offline [CL-A]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanKick"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ userId: number }) -> (ok, reason?) ; owner: any member; admin: members only; (review fix) the kicked player may not join the clan by OPEN for 7 days (an invite still brings them back) ; BadRequest, NotInClan, NotFound (not a member), NotAllowed, Offline [CL-A]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanRole"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ userId: number, role: \'admin\' | \'member\' | \'owner\' }) -> (ok, reason?) ; the owner promotes, demotes, or hands the clan over (\'owner\': the old owner becomes an admin) ; BadRequest, NotInClan, NotFound, NotAllowed, Offline [CL-A]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanInvite"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ userIds: { number } }) -> (ok, reason?, sent: number?) ; owner/admin invites up to 40 players (online or not: kept 30 days on their record, shown on their next join, live where they are): their Roblox friends, or (2026-12-19) players in this lobby server now; players in a clan or already invited are skipped ; BadRequest, NotInClan, NotAllowed (none of them a friend or here), Full, TooMany, Offline [CL-A]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanInviteAnswer"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ clanId: string, accept: boolean }) -> (ok, reason?) ; ACCEPT joins (one clan per player), DECLINE drops it ; BadRequest, NotReady, InClan, Expired, Gone, Full, Offline [CL-A]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanFriends"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ online: { number }?, inGame: { number }? }?) -> (ok, reason?, { Types/Clan.ClanFriend }?) ; INVITE PLAYERS\' FRIENDS: the player\'s Roblox friends, at most 200, those who played SG first (in SG now, online, the newest last visit, by name), then the rest (online, by name) (Logic/ClanInvitees); `online` and `inGame` the client\'s GetFriendsOnlineAsync ids (at most 200 each; only friends kept) ; BadRequest, NotInClan, Offline (the friends list did not load) [CL-A]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 10
		},
		["places"] = { "lobby" }
	},
	["ClanLobby"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, { Types/Clan.ClanLobbyRow }?) ; (2026-12-19) INVITE PLAYERS\' IN THIS LOBBY: every other player in this lobby server with INVITE or why not (in your clan, invited, in a clan) ; NotInClan, NotReady, Offline [CL-A]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanOpen"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ on: boolean }) -> (ok, reason?) ; (2026-12-19) OPEN on or off (owner/admin, whatever their chat state): an open clan is listed for players without a clan, who join it directly; it stays open whoever is online, and closes by itself at 30 ; BadRequest, NotInClan, NotAllowed, Full, Gone, Offline [CL-A]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 3
		},
		["places"] = { "lobby" }
	},
	["ClanOpenList"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, { Types/Clan.ClanOpenRow }?) ; (2026-12-19) OPEN CLANS for a player without a clan: their language first, by members (most first), then the other languages; full clans skipped; at most 50 (Config/ClanRules.open; read at most every 30 s a lobby) ; NotReady, InClan, Offline [CL-A]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 10
		},
		["places"] = { "lobby" }
	},
	["ClanJoin"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ clanId: string }) -> (ok, reason?) ; (2026-12-19) a player without a clan joins an OPEN clan (no invite; one clan per player; `clanId` 32 lowercase hex) ; BadRequest, NotReady, InClan, Closed (not open), Kicked (kicked from it within 7 days), Full, Gone, TooFast (one at a time; a clan this lobby has not shown, 6 a minute), Offline [CL-A]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanInfo"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ clanId: string }) -> (ok, reason?, Types/Clan.ClanInfo?) ; (2026-12-19) THE CLAN CARD: any clan\'s members (role, wins, kills, class as their lobbies last wrote them) and totals, for any player (the record read at most every 60 s a lobby; `clanId` 32 lowercase hex) ; BadRequest, NotReady, Gone, TooFast (a clan this lobby has not shown, 6 a minute), Offline [CL-A]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanChat"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ text: string }) -> (ok, reason?) ; a clan chat message (1-200 characters, broadcast-filtered); it reaches each member in the experience whose chat groups share one with the sender\'s, and each member safe with the sender, as ClanChatMsg (the sender\'s own too); the sender\'s pairs with the members present and able to chat with them are marked safe (user ids only, never a chat group id: build/clans/PLAN.md R19, R20) ; BadRequest, NotInClan, NotReady, ChatOff, Muted, Offline [CL-A]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanChatLog"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ before: number?, peek: boolean? }?) -> (ok, reason?, { Types/Clan.ClanChatMsg }?, older: number?, newest: number?) ; a page of the clan\'s history (30 days, the newest 300; Config/ClanRules.chat.history) this player may see (R20: they sent it; its sender is in the experience now and shares a chat group with them; the pair is marked safe; R19\'s lines: they are in its audience), oldest first: the newest page, or the one before `before` (ms); `older` the next older page\'s `before` (nil: none older); each text filtered for this player (2026-12-19: a join line, `kind` \"join\", is the game\'s words, shown to all, never filtered). `peek`: no rows, only `newest`, the newest line\'s `at` they may see that is not theirs (the CLANS key\'s dot; nothing filtered) ; BadRequest, NotInClan, NotReady, ChatOff, Muted, Offline [CL-A]",
		["rate"] = {
			["n"] = 6,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanChatSeen"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ at: number }) -> (ok, reason?) ; the newest message\'s `at` the player saw (the CHAT tab open): kept on their record (ClanState.chatSeenAt), for the CLANS button\'s dot ; BadRequest [CL-A]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanLevel"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ level: number }) -> (ok, reason?) ; owner/admin buys the next LEVEL with clan points (2 WHITE 5,000; 3 BLUE 15,000) [CL-B, through ClanService.update]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanBoard"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Types/Clan.ClanBoard?) ; the weekend\'s top clans and the player\'s own [CL-B]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 5
		},
		["places"] = { "lobby" }
	},
	["ClanState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Types/Clan.ClanView) ; the player\'s clan whenever it changed (the join, any roster, tag, role, invite, open, level or points change; R20: chatRev, the members they are safe with), only to that player [CL-A]",
		["places"] = { "lobby" }
	},
	["ClanChatMsg"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Types/Clan.ClanChatMsg) ; a new clan chat message this player may see (both may chat; the sender\'s chat groups, fresh, share one with theirs, or (R20) the pair is marked safe); (2026-12-19) or a system line (`kind` \"join\": a member joined, the game\'s words in `text`) to every member whose chat is on [CL-A]",
		["places"] = { "lobby" }
	},
	["ClanNotice"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Types/Clan.ClanNotice) ; a one-off toast (invited, joined, kicked, ...) [CL-A; CL-B may send level, paid]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1