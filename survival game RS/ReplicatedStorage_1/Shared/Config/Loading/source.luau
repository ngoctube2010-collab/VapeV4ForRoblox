return table.freeze({
	["maxS"] = 30,
	["watchGraceS"] = 4,
	["groundShare"] = 0.75,
	["streamTimeoutS"] = 12,
	["streamMaxS"] = 12,
	["footingMaxS"] = 6,
	["probes"] = nil,
	["tickS"] = 0.1,
	["lines"] = nil,
	["attributes"] = nil,
	["devHold"] = "DevLoadHold",
	["probes"] = table.freeze({
		["count"] = 8,
		["radius"] = 30,
		["above"] = 40,
		["depth"] = 160,
		["footS"] = 9
	}),
	["lines"] = table.freeze({
		["arena"] = "PREPARING THE ARENA",
		["stream"] = "LOADING %s",
		["seat"] = "TAKING YOUR PLATE",
		["ready"] = "PROCEED"
	}),
	["attributes"] = table.freeze({
		["stage"] = "LoadStage",
		["share"] = "LoadShare",
		["line"] = "LoadLine",
		["ready"] = "LoadReady",
		["lifted"] = "CoverLifted"
	})
})