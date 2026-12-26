local v1 = {
	["domain"] = "Revenge",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Gone"] = "Gone",
		["Busy"] = "Busy",
		["Offline"] = "Offline",
		["NotForSale"] = "NotForSale",
		["Prompted"] = "Prompted",
		["Used"] = "Used",
		["Closed"] = "Closed"
	}
}
local v2 = {
	["RevengeOffer"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(offer: Types/Revenge.Offer) to a player another player killed (never a bot\'s kill, never a death with no killer), while the match is not over and the killer stands; its window is Config/Revenge.windowS from the death [REVENGE-CORE]",
		["places"] = { "arena" }
	},
	["RevengeState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(state: Types/Revenge.State) to the offer\'s player at every change: open, prompting, striking, done, closed with its reason ; (v5) closed Skipped after RevengeSkip ; and closed Credited for the player\'s last offer\'s id after it closed, when a later receipt is kept as a credit [REVENGE-CORE, POSTGAME]",
		["places"] = { "arena" }
	},
	["RevengeSkip"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string) -> (ok, reason?) ; a string of 1-40 characters BadRequest ; no offer of the player\'s by that id in this match (closed, unknown) or not sent yet (true, \"Closed\") ; prompting (false, \"Busy\") ; striking or done (false, \"Gone\") ; open: closed now (RevengeState closed Skipped), the fall\'s record written at once (MatchService.releaseHold) (true) [POSTGAME]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["RevengeBuy"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string) -> (ok, reason?) ; checks in order: a string of 1-40 characters BadRequest ; the player\'s open offer has that id, inside its window, the killer alive and in the server, the match not over Gone ; the profile loaded and fresh Offline ; no Robux prompt of theirs out Busy ; a stored credit: spent and the strike, (true, \"Used\") ; else the product (first or again) has an id NotForSale ; PromptProductPurchase and (true, \"Prompted\"); ProcessReceipt strikes once per PurchaseId, or keeps a credit when the strike can no longer happen [REVENGE-CORE]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["RevengeStrike"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(strike: Types/Revenge.Strike) to everyone: lightning killed the killer at `at`, the striker stands at `spawn` taking no damage until `untilT` (lightning excepted) [REVENGE-CORE]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1