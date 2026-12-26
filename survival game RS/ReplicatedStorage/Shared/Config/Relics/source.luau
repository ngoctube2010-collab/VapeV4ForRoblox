local v1 = {
	["verdict"] = "verdict",
	["heart"] = nil,
	["look"] = nil,
	["sounds"] = nil,
	["heart"] = {
		["item"] = "construct_heart",
		["undyingS"] = 2.5,
		["shock"] = nil,
		["line"] = "spared",
		["fxRange"] = 900,
		["loud"] = 4,
		["shock"] = {
			["radius"] = 16,
			["horizontal"] = 78,
			["up"] = 36,
			["edge"] = 0.4
		}
	},
	["look"] = {
		["crimson"] = "#FF2D55",
		["white"] = "#FFF4F4",
		["rock"] = "#6B635A",
		["rockDark"] = "#463F38",
		["shardEvery"] = 1.5,
		["shardRise"] = 3.2,
		["shardWidth"] = 1.5,
		["riseS"] = 0.07,
		["holdS"] = 0.22,
		["sinkS"] = 0.45,
		["crackS"] = 1.2,
		["crackWidth"] = 0.5,
		["dustEvery"] = 4.5,
		["ownSkip"] = 3,
		["quakeRange"] = 220,
		["shakeStuds"] = 16,
		["flashS"] = 0.35,
		["ringS"] = 0.45,
		["columnHeight"] = 60,
		["columnS"] = 1.1,
		["lightRange"] = 26,
		["lightBrightness"] = 7,
		["fill"] = 0.5,
		["fillPulse"] = 0.25,
		["pulseHz"] = 3
	},
	["sounds"] = {
		["quake"] = "VerdictQuake",
		["quakeEnd"] = "VerdictRumble",
		["revive"] = "HeartRevive",
		["slam"] = "HeartSlam",
		["blast"] = "HeartBlast"
	}
}
return table.freeze(v1)