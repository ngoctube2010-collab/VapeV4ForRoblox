local v1 = {
	["domain"] = "Roles",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["NotOwned"] = "NotOwned",
		["Locked"] = "Locked",
		["Offline"] = "Offline",
		["Busy"] = "Busy",
		["Owned"] = "Owned",
		["RobuxOnly"] = "RobuxOnly",
		["CoinsOnly"] = "CoinsOnly",
		["NoCoins"] = "NoCoins",
		["StarterUsed"] = "StarterUsed",
		["NotForSale"] = "NotForSale",
		["Done"] = "Done",
		["Prompted"] = "Prompted"
	}
}
local v2 = {
	["RoleSelect"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string) -> (ok, reason?) ; checks in order: a string of 1-24 characters and a Config/Roles id BadRequest ; the profile is loaded NotReady ; owned (BAKER always; no free week since 2026-12-10) NotOwned ; not locked (the queue matched or teleporting, both places; arena a living seated contestant past the lid) Locked ; effect: Profile.select, the Player\'s `RoleNext`, RoleState [ROLES RoleService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["RoleBuy"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string, currency: \"coins\" | \"robux\") -> (ok, reason?) ; checks in order: the id and currency are known BadRequest (2026-12-10: \"starter\", the free pick\'s, is no longer known) ; loaded NotReady ; not locked (as RoleSelect\'s) Locked ; fresh (and, 2026-12-12, the account\'s A/B arm known: an older account whose cards record is unread or a newer release\'s) Offline ; no Robux prompt of this player\'s is out Busy ; not owned Owned ; (2026-12-18) a LIMITED class (SNOWMAN) only where Logic/Roles.limitedOffered offers its pass (a coins account, a cards account whose paid random items read restricted, before its end) NotForSale ; coins: the class has a coin price (not a premium class) RobuxOnly and coins >= price NoCoins ; robux: a premium class CoinsOnly, its pass id is not 0 NotForSale ; coins: the change and a flush, then (true) ; robux: the game pass prompt, then (true, \"Prompted\"), the class granted at PromptGamePassPurchaseFinished and at every join (UserOwnsGamePassAsync) (classes.md \194\1673.2, THE OWNER\'S PRICING 2026-12-04) [ROLES RoleService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["RoleLevelUp"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string, to: number) -> (ok, reason?) ; checks in order: the id is known and `to` a whole number 2..10 BadRequest ; loaded NotReady ; not locked (as RoleSelect\'s) Locked ; fresh and the arm known Offline ; owned NotOwned ; the current level is below `to` Done ; `to` is exactly the current level + 1 BadRequest ; coins >= Logic/Economy.levelCost(to) NoCoins ; `to` makes a double tap harmless (the second answers Done) [ROLES RoleService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["CoinBuy"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(packId: string) -> (ok, reason?) ; (2026-12-04, THE OWNER\'S PRICING item 3) a coin pack for Robux ; checks in order: a Config/Economy.coinPacks id BadRequest ; loaded NotReady ; not locked (as RoleSelect\'s) Locked ; fresh and the arm known Offline ; no Robux prompt of this player\'s is out Busy ; its productId is not 0 NotForSale ; then PromptProductPurchase and (true, \"Prompted\"); ProcessReceipt adds the pack\'s coins once per PurchaseId (Logic/Profile.grantPack), writes them, then PurchaseGranted [ROLES RoleService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["RoleState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Roles.RoleView ; on load and after every change of coins, roles or selection (2026-12-10: no free pick and no week\'s turn: `free`, `next` empty, `freeEndsAt` 0, `starter` false, kept for old clients) [ROLES RoleService]",
		["places"] = { "lobby", "arena" }
	},
	["RolePitch"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(act: \"shown\" | \"tap\", key: string?) ; the death card\'s pitch of the killer\'s class was drawn, or its key (Config/Analytics.pitchKeys) was tapped ; logged only against the pitch the server sent this player at their fall (the class, the state, the line are the server\'s own), shown once and each key once per pitch ; anything else is dropped ; (2026-12-19, lane A) \"shown\" with the key \"crate\": the row drew GET CHEST, and \"shown\" / \"tap\" with \"crate\" are the DeathChest funnel\'s ChestShown and ChestTapped whatever the pitch (an owned class\'s too) [analytics Platform/Analytics]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["MatchPayout"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Roles.Payout to the player, if present, when their match record is written (at the fall, held up to Config/Economy.holdMaxS while their own DoTs run; at the leave; at the team\'s end; at `ended`) [MATCH, through RoleService.recordMatch]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1