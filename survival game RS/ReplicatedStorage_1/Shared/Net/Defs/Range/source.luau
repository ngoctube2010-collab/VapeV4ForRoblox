local v1 = {
	["domain"] = "Range",
	["remotes"] = nil
}
local v2 = {
	["RangeTake"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(rack: number) -> (ok, reason?, held?) ; a rack\'s prompt, or a tap / click on its item: take its item, swap yours for it, or put yours back (held: the item now in hand, \'\' none) ; an integer 1..#racks, the body alive, inside the ground, within Config/Range.rack.reach of the rack ; reasons: BadRequest, NotReady (no body), TooFar, Outside, Busy (matched or teleporting) [RANGE RangeService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["RangeAct"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(act: \'\'|\'draw\'|\'raise\'|\'aim\', pitch: number) ; a held pose begins or ends (a bow drawn, a spear raised, the blowgun at the lips): the server stamps the body\'s Act, ActAt and AimPitch (others\' third-person poses) and times a release or a throw from it ; dropped unless the act fits the held item [RANGE]",
		["rate"] = {
			["n"] = 12,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["RangeSwing"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ seq: number, item: string, look: Vector3, variant: 1|2, pitch: number }) ; a strike at its impact (also on a miss) ; the server picks the dummy or target from its own eye along `look` (Logic/RangeRules.meleePick), checks the cadence (Logic/Strike.ready) and line of sight, and answers everyone near with RangeHit [RANGE]",
		["rate"] = {
			["n"] = 10,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["RangeShoot"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "({ seq: number, item: string, origin: Vector3, dir: Vector3, draw: number, pitch: number }) ; a bow\'s release, a blowgun\'s puff or a spear\'s throw ; origin within Config/Range.server.originSlack of the head, dir a unit vector, the draw and the raise timed from RangeAct, the cadence ; the server flies it (Logic/Projectile, casting the ground\'s marks, the yard and the terrain) and a hit lands at its flight time (RangeHit) ; at most Config/Range.server.inFlight awaiting at once [RANGE]",
		["rate"] = {
			["n"] = 10,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["RangeHit"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ i: mark, n: amount, h: head, z: zone, s: seq, u: userId, p: Vector3, k: \'melee\'|\'arrow\'|\'dart\'|\'spear\', x: downed }) ; a hit a dummy or a target took, to clients near the ground: the flash and the wobble for everyone, the number for the attacker (who drew its own prediction for seq s) [RANGE]",
		["places"] = { "lobby" }
	},
	["RangeFx"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ u: userId, k: move key, i: item, t: server time, o: Vector3?, d: Vector3?, v: speed?, g: gravity? }) ; another\'s move for the third-person poses (swingA, swingB, thrust, release, puff, throw), a launch\'s cosmetic flight (o, d, v, g), or `vanish` (o: where a returned weapon goes) ; never to the player who made it [RANGE]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1