require("../../Types/Sounds")
local v1 = {
	["ArbiterAscend"] = {
		["takes"] = nil,
		["volume"] = 1.1,
		["range"] = 320,
		["voices"] = 2,
		["takes"] = {
			{
				["id"] = 9043335401,
				["finish"] = 2.2,
				["fade"] = 0.4
			}
		}
	},
	["ArbiterHover"] = {
		["alias"] = "DroneHover",
		["pitch"] = 1.35,
		["volume"] = 0.8,
		["range"] = 300,
		["looped"] = true
	},
	["ArbiterLaunch"] = {
		["takes"] = nil,
		["pitch"] = 1.35,
		["volume"] = 1.3,
		["range"] = 420,
		["voices"] = 4,
		["cooldown"] = 0.1,
		["takes"] = {
			{
				["id"] = 9112780743,
				["start"] = 14,
				["finish"] = 15.1,
				["fade"] = 0.3
			}
		}
	},
	["ArbiterMissile"] = {
		["takes"] = nil,
		["pitch"] = 1.6,
		["volume"] = 1,
		["range"] = 220,
		["looped"] = true,
		["takes"] = {
			{
				["id"] = 9112780743,
				["start"] = 14,
				["finish"] = 19
			}
		}
	},
	["ArbiterBlast"] = {
		["takes"] = nil,
		["volume"] = 2,
		["range"] = 600,
		["voices"] = 4,
		["cooldown"] = 0.04,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 9119382515,
				["start"] = 0.29,
				["finish"] = 3
			},
			{
				["id"] = 9119382493,
				["start"] = 0.6,
				["finish"] = 3.4
			}
		}
	},
	["ArbiterDown"] = {
		["alias"] = "ArbiterBlast",
		["pitch"] = 0.7,
		["volume"] = 1.4,
		["range"] = 700
	},
	["ArbiterDroneHit"] = {
		["alias"] = "ArrowHitMetal",
		["volume"] = 1.2,
		["range"] = 300,
		["priority"] = true
	},
	["ArbiterLockBeep"] = {
		["takes"] = nil,
		["pitch"] = 1.7,
		["volume"] = 0.75,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 9119992841,
				["start"] = 10,
				["finish"] = 10.22
			}
		}
	},
	["ArbiterLocked"] = {
		["alias"] = "ArbiterLockBeep",
		["pitch"] = 2.4,
		["volume"] = 0.6
	},
	["RevealSecret"] = {
		["alias"] = "RevealLegendary",
		["pitch"] = 2.49,
		["volume"] = 1.7,
		["priority"] = true
	}
}
return v1