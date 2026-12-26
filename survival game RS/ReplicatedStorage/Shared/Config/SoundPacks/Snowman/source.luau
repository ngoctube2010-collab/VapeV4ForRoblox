require("../../Types/Sounds")
local v1 = {
	["SnowmanThrow"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.85,
		["pitch"] = 0.86,
		["pitchVariance"] = 0.06,
		["range"] = 70,
		["group"] = "SFX",
		["voices"] = 3,
		["cooldown"] = 0.1,
		["takes"] = {
			{
				["id"] = 8165640372
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9119692283,
				["finish"] = 0.44,
				["pitch"] = 1.1
			},
			{
				["id"] = 9119692278,
				["gain"] = 0.47,
				["start"] = 0.23,
				["finish"] = 0.63,
				["pitch"] = 1.1
			}
		}
	},
	["SnowmanHit"] = {
		["takes"] = nil,
		["volume"] = 1.1,
		["pitch"] = 0.92,
		["pitchVariance"] = 0.1,
		["range"] = 80,
		["group"] = "SFX",
		["voices"] = 4,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 9114658419,
				["gain"] = 1.2,
				["start"] = 0.1,
				["finish"] = 0.55,
				["fade"] = 0.12
			}
		}
	},
	["SnowmanGrow"] = {
		["takes"] = nil,
		["layers"] = nil,
		["volume"] = 1,
		["pitch"] = 0.7,
		["pitchVariance"] = 0.04,
		["range"] = 90,
		["group"] = "SFX",
		["voices"] = 2,
		["cooldown"] = 0.2,
		["takes"] = {
			{
				["id"] = 9114658419,
				["gain"] = 1.3,
				["start"] = 0.05,
				["finish"] = 0.6,
				["fade"] = 0.15
			}
		},
		["layers"] = {
			{
				["alias"] = "RevealTick",
				["volume"] = 0.5,
				["pitch"] = 1.3,
				["delay"] = 0.05
			}
		}
	},
	["SnowmanMelt"] = {
		["takes"] = nil,
		["layers"] = nil,
		["volume"] = 1,
		["pitch"] = 0.55,
		["pitchVariance"] = 0.05,
		["range"] = 90,
		["group"] = "SFX",
		["voices"] = 2,
		["cooldown"] = 0.2,
		["takes"] = {
			{
				["id"] = 9114658419,
				["gain"] = 1.3,
				["finish"] = 0.9,
				["fade"] = 0.35
			}
		},
		["layers"] = {
			{
				["alias"] = "WaterExit",
				["volume"] = 0.35,
				["pitch"] = 0.75,
				["delay"] = 0.25
			}
		}
	},
	["SnowmanShard"] = {
		["takes"] = nil,
		["layers"] = nil,
		["volume"] = 0.55,
		["pitch"] = 2.2,
		["pitchVariance"] = 0.05,
		["range"] = 80,
		["group"] = "SFX",
		["voices"] = 2,
		["cooldown"] = 0.08,
		["takes"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.62,
				["fade"] = 0.15
			}
		},
		["layers"] = {
			{
				["alias"] = "SnowmanPoof",
				["volume"] = 0.45,
				["pitch"] = 1.6
			}
		}
	},
	["SnowmanPoof"] = {
		["takes"] = nil,
		["volume"] = 0.75,
		["pitch"] = 1.3,
		["pitchVariance"] = 0.12,
		["range"] = 60,
		["group"] = "SFX",
		["voices"] = 4,
		["cooldown"] = 0.06,
		["takes"] = {
			{
				["id"] = 9114658419,
				["start"] = 0.1,
				["finish"] = 0.4,
				["fade"] = 0.1
			}
		}
	}
}
return v1