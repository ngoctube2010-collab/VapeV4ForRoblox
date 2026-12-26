local v1 = {
	["domain"] = "Perf",
	["remotes"] = nil
}
local v2 = {
	["ClientPerf"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(sample: { fps: number, low: number, memory: number, device: \"phone\" | \"tablet\" | \"computer\" | \"console\", tier: \"Potato\" | \"Low\" | \"Mid\" | \"High\" }) one a Config/Analytics.clientPerf.everyS window of live, countdown or deathmatch: the window\'s median and low frame rate (fps), the client\'s memory (MB), its device class and quality tier. The server keeps one a player each minGapS, only while the player\'s pod\'s match is in one of clientPerf.phases, refuses anything outside Logic/ClientPerf.check (logged, never answered), and logs ClientPerf with the map its own [PERF]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 100
		},
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1