require("../../Types/Sounds")
return {
	["RoleEquip"] = {
		["alias"] = "ArmourEquip",
		["pitch"] = 1.08,
		["group"] = "UI"
	},
	["RoleLevel"] = {
		["alias"] = "CardLevelUp",
		["group"] = "UI"
	},
	["RoleUnlock"] = {
		["alias"] = "RevealSlam",
		["volume"] = 0.8,
		["group"] = "UI"
	},
	["CoinTick"] = {
		["alias"] = "LootPop",
		["pitch"] = 1.5,
		["volume"] = 0.35,
		["group"] = "UI",
		["cooldown"] = 0.05,
		["voices"] = 2
	},
	["CoinPop"] = {
		["alias"] = "RevealUncommon",
		["pitch"] = 1.12,
		["volume"] = 0.7,
		["group"] = "UI",
		["cooldown"] = 0.3,
		["voices"] = 1
	}
}