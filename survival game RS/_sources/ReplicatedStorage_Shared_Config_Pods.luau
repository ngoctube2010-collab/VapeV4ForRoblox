local v1 = table.freeze({
	["rookie"] = table.freeze({
		["podHumans"] = 4,
		["maxPods"] = 6
	}),
	["tier2"] = table.freeze({
		["podHumans"] = 12,
		["maxPods"] = 2
	}),
	["tier0"] = table.freeze({
		["podHumans"] = 2,
		["maxPods"] = 10
	})
})
return table.freeze({
	["enabled"] = true,
	["podHumans"] = 4,
	["maxPods"] = 10,
	["lanes"] = nil,
	["spacing"] = 4096,
	["refStride"] = 1000,
	["decideByS"] = 8,
	["buildDeadlineS"] = 20,
	["viewWaitS"] = 30,
	["brainMs"] = 3,
	["botStreaming"] = "perPlayer",
	["lod"] = nil,
	["mirrors"] = nil,
	["telemetry"] = nil,
	["lanes"] = v1,
	["lod"] = table.freeze({
		["on"] = false,
		["nearStuds"] = 150,
		["farHz"] = 2
	}),
	["mirrors"] = table.freeze({
		["on"] = true,
		["retireOnLeave"] = false,
		["fetchTimeoutS"] = 8
	}),
	["telemetry"] = table.freeze({
		["everyS"] = 120
	})
})