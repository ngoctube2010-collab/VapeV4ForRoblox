local v1 = {
	["domain"] = "Map",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["TooFar"] = "TooFar",
		["Blocked"] = "Blocked",
		["Dead"] = "Dead",
		["Frozen"] = "Frozen",
		["Wrong"] = "Wrong",
		["Open"] = "Open",
		["Cooldown"] = "Cooldown"
	}
}
local v2 = {
	["MapCue"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(name: string, position: Vector3) ; a Config/Sounds name played at a point (a switch, the vault door, a slab, a grate, the launch tubes); MapService fires it to all, AmbienceController plays it",
		["places"] = { "arena" }
	},
	["MapZipDrop"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; let go of the zip line this body rides (its `Zip`) where it is now ; NotRiding, TooEarly (the ride\'s first 0.3 s), Off (the body is farther than zip.tolerance from its line) [MAP Map/Zips]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["MapKeypad"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(padId: string, code: string) -> (ok, reason?) ; a code entered on a keypad\'s panel (THE BUNKER\'s) ; BadRequest (padId not a short id, code not exactly Config/Map/HoarfellEggs.keypad.digits digits as a string), NotFound (no such pad on this map), Dead, Frozen, TooFar, Blocked, Wrong, Open, Cooldown [MAP Map/Eggs, Map/Eggs/Bunker]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1