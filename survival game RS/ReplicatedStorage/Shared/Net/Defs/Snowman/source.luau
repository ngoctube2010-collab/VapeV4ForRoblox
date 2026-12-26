local v1 = {
	["domain"] = "Snowman",
	["remotes"] = nil
}
local v2 = {
	["SnowmanFx"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(fx: Types/Combat.SnowmanFx) to every player near the companion or its owner (Config/Snowman\'s reach): throw (it threw, at where it aimed), hit (it was hit, at the point), grow (its owner\'s kill: its scale now), melt (gone: its owner fell or left, at where it stood) [WINTER lane B: SnowmanService]; (2026-12-17, WINTER round 3) shard (its owner\'s kill: an ice shard flies from the victim\'s body `at` to it over `flightS`), grow also carries `kills` (its pieces); (2026-12-18, WINTER B SNOW) throw is sent at the release, one a volley, with `balls` (2-3; nil 1): the wind-up is the companion\'s ThrowAt attribute",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1