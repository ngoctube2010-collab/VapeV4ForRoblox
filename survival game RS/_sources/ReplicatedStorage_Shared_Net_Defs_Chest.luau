local v1 = {
	["domain"] = "Chest",
	["remotes"] = nil
}
local v2 = {
	["ChestOpen"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(chestId: string) -> (ok, reason?, Types/Chest.ChestOpen?) ; reasons: BadRequest, NotFound, NotReady, TooFar, Claimed, Empty, Locked, Dead, Frozen",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ChestTake"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(chestId: string, index: number, item: string?, slot: number?) -> (ok, reason?) ; index 0 = TAKE UPGRADES (DESIGN \194\1673.5) ; a tapped card (index >= 1) names the item the client shows (BadRequest without it) ; v3 `slot`: optional integer 1..Config/Inventory.hotbarSlots for a tapped or dragged hotbar item (index >= 1, not armour, not ammo; ignored for those and for index 0): the item goes exactly there, onto a same-item stack as far as it fits (the rest stays on the card), into an empty slot, or in place of what is there, which goes into the card\'s place (ChestSync.changed) ; a non-integer or out-of-range slot answers BadRequest ; reasons: NotYet, Taken, TooFar, NotFound, Full, None (nothing qualified), Changed (the card holds another item now: another viewer\'s take put theirs there), Empty (a chest whose last card is taken is marked empty, so later takes answer Empty) [LOOT]",
		["rate"] = {
			["n"] = 10,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ChestPut"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(chestId: string, from: number, index: number) -> (ok, reason?) ; v3: put your hotbar slot (from 1..6) or worn piece (7 HEAD, 8 BODY) onto the taken card `index` of a chest whose panel you have open (your own opener session, never a spectator\'s watch) ; checks in order: types (string <= 64, integers) BadRequest ; chest exists NotFound ; your session open and the reveal\'s server minimum passed NotYet ; alive Dead ; not frozen Frozen ; head within Config/Reveal.keepRange TooFar ; index a taken card NotTaken ; the slot holds something Empty ; the stack becomes that card, untaken (Loot.cardFor), synced through ChestSync.changed ; worn armour leaves the body (settle) ; a chest marked empty reopens (state open, or revealing while a claim holds; show(record); ChestWorld) ; the Cornucopia restock replaces put cards like any other [LOOT]",
		["rate"] = {
			["n"] = 6,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["Forage"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(spotId: string) -> (ok, reason?, find?) ; a BAKER\'s FORAGE on a `Forage`-tagged spot (its `ForageId`) ; checks in order: a BAKER of level 6+ NotAllowed ; alive Dead ; not frozen, `live` or the countdown Frozen ; a string <= 64 naming a tagged spot with a known ForageKind NotFound ; level 9+ for a tree NotAllowed ; within Config/Roles.forage.reach + slack TooFar and in sight Blocked ; not foraged by you this match Done and under your cap Cap ; forage.gapS since your last (and no rummage of yours running) TooFast ; then the invoke yields through the rummage (forage.rummageS, walking x0.6, no sprint): dying or a new body Dead, frozen Frozen, a blow (never a DoT tick) or moving forage.cancelStuds Cancelled, the spot gone NotFound, out of reach at its end TooFar (none of these marks the spot or counts) ; a finished rummage marks the spot foraged and counts, rolls, and answers (true) for nothing or (true, nil, find) with find = { item: string, count: number, golden: true? } (a GOLDEN APPLE in place of the find) ; the find arrives through InventoryService.give (PickupFlight from the spot, InventoryUpgraded), whole at your feet when it would knock a weapon, a tool or a better food out of a full hotbar [LOOT ForageService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ChestScavenge"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(chestId: string) -> (ok, reason?, Types/Chest.ChestOpen?) ; a SCAVENGER\'s one card from an ordinary chest someone else opened first ; checks in order: a string <= 64 BadRequest ; the chest exists NotFound ; a SCAVENGER of level 9+ NotAllowed ; alive, not frozen Dead, Frozen ; an ordinary kind (Config/Roles.scavenge.kinds: standard, landmark, cornucopia) Kind ; state open or empty (revealing Claimed, closed Closed) ; its first opener is not you Yours ; not scavenged by you Done and under your cap this match Cap ; head within Tuning.chest.reach TooFar and in sight Blocked, as ChestOpen checks ; effect: roll 1 card at the kind\'s own luck (no minTier, floorTier, class luck or extra card), append it, claim the chest for that card\'s reveal, answer the panel [LOOT ChestService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ChestClose"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(chestId: string) ; the viewer closed the panel (ends the claim early once the reveal is over)",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ChestSync"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Chest.ChestSync to every viewer of that chest",
		["places"] = { "arena" }
	},
	["ChestWatch"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Chest.ChestWatch to the spectators of the watched contestant (Loot/Watchers.of(ref)): open when they open or reopen a chest (or a watch begins while their panel is open), sync with every ChestSync of a chest they view, close when they stop ; bots: open at their loot, close at Reveal.totalSeconds + 1.0 ; the client ignores a ref other than the one it spectates [LOOT]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1