require("../../Types/Sounds")
return {
	["VerdictQuake"] = {
		["alias"] = "LandHard",
		["pitch"] = 0.55,
		["volume"] = 1.4,
		["range"] = 150,
		["voices"] = 3,
		["cooldown"] = 0.08
	},
	["VerdictRumble"] = {
		["alias"] = "ArbiterBlast",
		["pitch"] = 2.2,
		["volume"] = 0.45,
		["range"] = 140,
		["voices"] = 3,
		["cooldown"] = 0.08
	},
	["HeartRevive"] = {
		["alias"] = "RevealHeartbeat",
		["pitch"] = 0.7,
		["volume"] = 1.6,
		["range"] = 260,
		["group"] = "SFX",
		["voices"] = 2,
		["cooldown"] = 0.2
	},
	["HeartSlam"] = {
		["alias"] = "RevealSlam",
		["pitch"] = 0.8,
		["volume"] = 1.3,
		["range"] = 300,
		["group"] = "SFX",
		["voices"] = 2
	},
	["HeartBlast"] = {
		["alias"] = "ArbiterBlast",
		["pitch"] = 1.3,
		["volume"] = 1.2,
		["range"] = 420,
		["voices"] = 2,
		["priority"] = true
	}
}