local v1 = {
	["domain"] = "Relics",
	["remotes"] = nil
}
local v2 = {
	["RelicQuake"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ u: ref, o: Vector3, d: Vector3, n: number, s: number, t: number } to everyone within Config/Relics.look.quakeRange of o: contestant u\'s VERDICT sent a shockwave from o (on the ground) along the level unit d, n studs at s studs/s, at server time t [RELICS Combat/Quake]",
		["places"] = { "arena" }
	},
	["RelicRevive"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ u: ref, p: Vector3, t: number, e: number, r: number } to everyone: contestant u\'s CONSTRUCT HEART brought them back at p at server time t; no blow lands on them until e; every other player within r of p pushes their own body away (Logic/Relics.shove) [RELICS RelicService]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1