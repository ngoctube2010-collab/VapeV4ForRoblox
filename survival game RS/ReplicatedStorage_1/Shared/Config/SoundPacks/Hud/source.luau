require("../../Types/Sounds")
return {
	["HudTarget"] = {
		["alias"] = "UiHover",
		["pitch"] = 0.75,
		["volume"] = 0.9
	},
	["HudSwap"] = {
		["alias"] = "UiClick",
		["pitch"] = 0.82
	},
	["HudMenu"] = {
		["alias"] = "UiOpen",
		["pitch"] = 1.15,
		["volume"] = 0.45
	},
	["HudAmmo"] = {
		["alias"] = "UiHover",
		["pitch"] = 1.3
	},
	["BagOpen"] = {
		["alias"] = "UiOpen",
		["pitch"] = 0.95
	},
	["BagClose"] = {
		["alias"] = "UiClose"
	},
	["TrapKill"] = {
		["alias"] = "SpeakerStingerCountdown",
		["pitch"] = 1.12,
		["volume"] = 1,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.5,
		["priority"] = true
	}
}