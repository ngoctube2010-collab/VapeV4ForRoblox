local v1 = {
	["domain"] = "Arbiter",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Truce"] = "Truce",
		["Phase"] = "Phase",
		["Late"] = "Late",
		["Busy"] = "Busy",
		["NotHeld"] = "NotHeld",
		["Equip"] = "Equip",
		["Frozen"] = "Frozen",
		["NotFlying"] = "NotFlying",
		["Empty"] = "Empty",
		["NoLock"] = "NoLock",
		["NotSettled"] = "NotSettled"
	}
}
local v2 = {
	["ArbiterUse"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(slot: number) -> (ok, reason?) ; put on the Arbiter\'s Mask held in that hotbar slot (an integer 1..6) ; reasons in check order: BadRequest, Dead, Frozen, Truce, Phase, Late, Busy (Logic/Arbiter.canUse), NotHeld (not in hand in that slot), Equip (in hand less than Config/Arbiter.equipS) ; taken: the mask leaves the slot and the ascent begins [MASK ArbiterService]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ArbiterSteer"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(x: number, z: number) ; the pilot\'s glide input in the world\'s XZ (length <= 1; longer is cut to 1, NaN or anything else reads as 0) ; dropped unless the sender flies ; held until the next (or 0.5 s without one: the drone coasts to a stop) [MASK ArbiterService]",
		["rate"] = {
			["n"] = 30,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ArbiterLock"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(ref: number) ; the lock the pilot wants (0: none) ; taken only for a contestant the drone sees now and may lock (not a teammate); the lock\'s clock starts when the server takes it ; writes the flight\'s Lock / LockAt and the target\'s MissileLock [MASK ArbiterService]",
		["rate"] = {
			["n"] = 10,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ArbiterFire"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(ref: number) -> (ok, reason?) ; FIRE at the locked contestant ; reasons: BadRequest, NotFlying, Empty, NoLock (none, or not `ref`), NotSettled (locked under Config/Arbiter.lock.settleS ago), TooFast (missiles.cadenceS) ; a missile leaves the drone (ArbiterMissile) [MASK ArbiterService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["ArbiterSight"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ t: number, list: { { r: ref, p: Vector3, h: boolean?, m: boolean? } } } to the pilot, sightHz a second: every contestant the drone sees (their torso\'s server position; h: hands up, m: a teammate, never lockable) [MASK ArbiterService]",
		["places"] = { "arena" }
	},
	["ArbiterMissile"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ i: number, o: ref, r: ref, p: Vector3, v: Vector3, t: number } to everyone: missile i of pilot o left the drone at p with velocity v at server time t, homing on r [MASK ArbiterService]",
		["places"] = { "arena" }
	},
	["ArbiterTrack"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ t: number, list: { { i: number, p: Vector3, v: Vector3 } } } to everyone, missiles.trackHz a second while any flies: the server\'s missiles (clients steer their copies to them) [MASK]",
		["places"] = { "arena" }
	},
	["ArbiterBlast"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ i: number, o: ref, p: Vector3, t: number, hits: { { r: ref, a: number, k: boolean? } } } to everyone: missile i blew at p; each body it hurt (a: the damage applied, k: killed); a player hurt pushes their own body away from p (Logic/Arbiter.push) [MASK ArbiterService]",
		["places"] = { "arena" }
	},
	["ArbiterDroneHit"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ a: number, hp: number, p: Vector3, down: boolean? } to the player whose arrow, dart or spear met a drone: the hit marker and the number [MASK ArbiterService]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1