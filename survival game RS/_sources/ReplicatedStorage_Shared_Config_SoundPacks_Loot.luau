require("../../Types/Sounds")
local v1 = {
	["RevealLift"] = {
		["alias"] = "RevealFlip",
		["pitch"] = 0.72,
		["volume"] = 0.9
	},
	["RevealCross"] = {
		["alias"] = "RevealTick",
		["volume"] = 1.15
	},
	["RevealRise"] = {
		["alias"] = "RevealSwell",
		["group"] = "UI"
	},
	["ChestTakeAll"] = {
		["alias"] = "PickUp",
		["pitch"] = 0.95,
		["volume"] = 1.1,
		["group"] = "UI"
	},
	["ChestTap"] = {
		["alias"] = "ChestCreak",
		["pitch"] = 1.35,
		["volume"] = 0.8,
		["cooldown"] = 0.2
	},
	["FindBeam"] = {
		["alias"] = "RevealSlam",
		["group"] = "SFX",
		["range"] = 160,
		["volume"] = 0.7,
		["pitch"] = 0.85
	},
	["LootSpill"] = {
		["alias"] = "Drop",
		["pitch"] = 0.8,
		["volume"] = 1.2,
		["range"] = 60,
		["group"] = "SFX",
		["voices"] = 2
	},
	["LootLand"] = {
		["alias"] = "Drop",
		["pitch"] = 1.05,
		["volume"] = 0.35,
		["range"] = 40,
		["group"] = "SFX",
		["voices"] = 4,
		["cooldown"] = 0.03
	},
	["AuraChime"] = {
		["alias"] = "RevealRare",
		["volume"] = 0.55,
		["range"] = 60,
		["group"] = "SFX"
	},
	["ForageRustle"] = {
		["alias"] = "BushReveal",
		["pitch"] = 1.15,
		["volume"] = 0.45,
		["range"] = 20,
		["group"] = "SFX",
		["cooldown"] = 0.3
	},
	["LootPop"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["pitch"] = 1,
		["pitchVariance"] = 0,
		["volume"] = 0.6,
		["range"] = 30,
		["group"] = "SFX",
		["cooldown"] = 0.03,
		["voices"] = 4,
		["takes"] = {
			{
				["id"] = 6768578304
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9113820130,
				["gain"] = 0.91,
				["start"] = 0.033,
				["finish"] = 0.185,
				["pitch"] = 1.4
			},
			{
				["id"] = 9113819357,
				["gain"] = 1,
				["start"] = 0.058,
				["finish"] = 0.22,
				["pitch"] = 1.4
			}
		}
	},
	["LootShine"] = {
		["takes"] = nil,
		["pitch"] = 2.49,
		["pitchVariance"] = 0,
		["volume"] = 0.4,
		["range"] = 30,
		["group"] = "SFX",
		["cooldown"] = 0.05,
		["voices"] = 2,
		["takes"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.58,
				["fade"] = 0.15
			}
		}
	}
}
return v1