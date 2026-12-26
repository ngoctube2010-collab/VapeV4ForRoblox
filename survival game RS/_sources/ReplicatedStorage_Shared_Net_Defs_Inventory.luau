local v1 = {
	["domain"] = "Inventory",
	["remotes"] = nil
}
local v2 = {
	["InventorySnapshot"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Inventory.InventoryState, whole, on every change",
		["places"] = { "arena" }
	},
	["InventoryWatch"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(ref: number, state: Types/Inventory.InventoryState?) to the spectators of that contestant (Loot/Watchers.of(ref)) on each change (coalesced per frame) and once when a watch begins ; a bot\'s state is InventoryService.botView\'s [LOOT]",
		["places"] = { "arena" }
	},
	["InventoryUpgraded"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ slots: { string }, items: { string } } ; v3 (the owner, 2026-11-18): ground loot the server took for you as you ran over it (PickupService\'s run-over: an upgrade, a new item into a free slot, ammo or food onto what you carry): each slot it changed (\'head\', \'body\', \'hotbar1\'..\'hotbar6\', \'pouch:<ammo kind>\') and the item now there, a parallel list (Logic/Inventory.gained) ; sent after the take, before its InventorySnapshot ; the HUD flashes exactly those slots (Logic/HudFlash) and its pop is the flight\'s (PickupFlight, sent just before it) [LOOT, the lead\'s delegate]",
		["places"] = { "arena" }
	},
	["PickupFlight"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ i: item id, t: Tier, c: CFrame, s: number, o: Vector3, u: ref, p: Vector3, h: true? } ; (2026-11-22, PICKUP) a ground item the server just took for a player as they walked over it (the run-over and ammo\'s walk-over, PickupService): how its model lay (`c` its pivot, `s` its scale), its floor spot `o`, its loot tier, the taker\'s ref and root `p`, `h` when the taker was hiding ; to the taker and to every player listening within Config/LootFlight.range of the item (Remotes.fireNear), sent after the take, before its InventoryUpgraded ; cosmetic: Chest/Flights draws a stand-in flying into the body and pops (Logic/LootFlight) [LOOT]",
		["places"] = { "arena" }
	},
	["InventorySelect"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(slot: number) ; 0 = empty hands",
		["rate"] = {
			["n"] = 40,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["InventorySwap"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(a: number, b: number, merge: boolean?) ; swap two hotbar slots ; v3 `merge` (the BAG only): with true and the same stackable item (food or tool) in both, as much of `a` as fits moves onto `b` (stack cap from Config/Items) and the rest stays in `a`; otherwise a plain swap ; a `merge` that is not a boolean or nil drops the request [LOOT]",
		["rate"] = {
			["n"] = 8,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["InventoryDrop"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(slot: number) ; drop that hotbar slot\'s stack at your feet (handled by PickupService)",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["InventoryUnwear"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(slot: \'head\'|\'body\') ; v3: drop the worn piece at your feet ; dropped unless one of the two strings, the body alive and not Frozen, and a piece worn there ; picking it up wears it again (the tap rule) [LOOT, PickupService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["InventoryAmmo"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(class: \'bow\'|\'blowgun\', kind: AmmoKind) ; pick the ammo that launcher fires",
		["rate"] = {
			["n"] = 6,
			["perS"] = 1
		},
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1