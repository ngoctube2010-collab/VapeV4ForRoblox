local v1 = {
	["domain"] = "Cards",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["NotCards"] = "NotCards",
		["Offline"] = "Offline",
		["Gone"] = "Gone",
		["NotOwned"] = "NotOwned",
		["NotEnough"] = "NotEnough",
		["Max"] = "Max",
		["Locked"] = "Locked",
		["Busy"] = "Busy",
		["NotForSale"] = "NotForSale",
		["Unavailable"] = "Unavailable",
		["Prompted"] = "Prompted"
	}
}
local v2 = {
	["CardsChest"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(progress: Types/Cards.Progress) to a cards (B) player: the chest their match will give as it stands, at the start, at every rise (a kill, a better place) and at the end [CARDS]",
		["places"] = { "lobby", "arena" }
	},
	["CardsOpened"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(opening: Types/Cards.Opening) to a cards (B) player: a chest opened (CardsOpen) or a crate granted (its receipt): the animation deals it; RoleState follows with the wallet; (v5) `before`, `gains` (every unlock and level its cards paid for, taken by the server), `first`, `played` [CARDS, ECONOMY]",
		["places"] = { "lobby", "arena" }
	},
	["CardsLeveled"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(leveled: Types/Cards.Leveled) to a cards (B) player: steps their cards paid for outside an opening (the v5 conversion once, `rules`; a level kept back while Locked, `cards`); RoleState follows [ECONOMY]",
		["places"] = { "lobby", "arena" }
	},
	["CardsShow"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(show: Types/Cards.Show) to the lobby\'s players within 120 studs of a cards player who just opened a chest or a crate (not to the opener): the chest drawn at their feet for everyone near to see; at most one per opener every 4 s and 8 a server every 4 s [LOBBYWORLD]",
		["places"] = { "lobby" }
	},
	["CardsOpen"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string) -> (ok, reason?) ; a string of 1-40 characters BadRequest ; the cards variant NotCards ; loaded and fresh Offline ; not matched, teleporting or alive past the lid Locked ; an unopened chest of the account with that id Gone ; opened once (its cards rolled when it was earned), CardsOpened at once and (v5.4) the record written behind, never waited on [CARDS]",
		["rate"] = {
			["n"] = 6,
			["perS"] = 2
		},
		["places"] = { "lobby", "arena" }
	},
	["CardsLevelUp"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(role: string) -> (ok, reason?) ; a Config/Roles id BadRequest ; the cards variant NotCards ; loaded and fresh Offline ; not matched, teleporting or alive past the lid Locked ; unlocked NotOwned ; below the top level Max ; the cards for the next level NotEnough ; spent and the level written (the arena: from the next match, as a coin level) ; (v5) kept bound for an older client only: the server levels a class by itself, so after a settle it answers NotEnough, and no B screen sends it [CARDS]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 2
		},
		["places"] = { "lobby", "arena" }
	},
	["CrateBuy"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; the cards variant NotCards ; loaded and fresh Offline ; (v5.1) Roblox\'s policy read and paid random items not restricted Unavailable ; no Robux prompt of theirs out Busy ; the product (first or again) has an id NotForSale ; PromptProductPurchase and (true, \"Prompted\"); ProcessReceipt (both places) grants the crate once per PurchaseId: rolled, written, then CardsOpened [CARDS]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["BracketState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(bracket: Types/Cards.Bracket) to every player (both variants): their queue bracket at the join and after each match\'s record; `moved` once when the match moved it [BRACKETS]",
		["places"] = { "lobby", "arena" }
	}
}
v1.remotes = v2
return v1