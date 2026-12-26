local v1 = {
	["group"] = "LobbyBodies",
	["run"] = nil,
	["dev"] = nil,
	["run"] = table.freeze({
		["onSpeed"] = 10,
		["offSpeed"] = 7,
		["forward"] = 0.5,
		["maxRise"] = 6,
		["probe"] = 4,
		["speedRate"] = 12,
		["stillBelow"] = 0.5,
		["movedAbove"] = 4,
		["teleport"] = 120,
		["blendS"] = 0.15,
		["lean"] = 12,
		["head"] = 0,
		["twist"] = 6,
		["arms"] = nil,
		["legs"] = nil,
		["dip"] = 0.4,
		["studsPerCycle"] = 6.2,
		["minHz"] = 1.6,
		["maxHz"] = 4,
		["nearStuds"] = 150,
		["lodStuds"] = 60,
		["lodFrames"] = 3,
		["arms"] = table.freeze({
			["forward"] = 75,
			["back"] = 62
		}),
		["legs"] = table.freeze({
			["swing"] = 52,
			["bias"] = -2
		})
	}),
	["dev"] = table.freeze({
		["rigName"] = "DevRunner",
		["ahead"] = 12,
		["across"] = 14,
		["speed"] = 16.8
	})
}
return table.freeze(v1)