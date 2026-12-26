require("../../Types/Sounds")
local v1 = {
	["LobbyChestBurst"] = {
		["alias"] = "ChestBurst",
		["group"] = "SFX",
		["range"] = 70,
		["volume"] = 0.8,
		["voices"] = 3,
		["cooldown"] = 0.3,
		["priority"] = false
	},
	["LobbyCrateBurst"] = {
		["alias"] = "CrateBurst",
		["group"] = "SFX",
		["range"] = 90,
		["volume"] = 0.9,
		["voices"] = 2,
		["cooldown"] = 0.3,
		["priority"] = false
	},
	["LobbyChestOpen"] = {
		["alias"] = "ChestOpen",
		["group"] = "SFX",
		["range"] = 32,
		["volume"] = 0.4,
		["voices"] = 2,
		["cooldown"] = 0.3,
		["priority"] = false
	},
	["LobbyCardClick"] = {
		["alias"] = "CardDeal",
		["group"] = "SFX",
		["range"] = 26,
		["volume"] = 0.28,
		["pitch"] = 1.3,
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = false
	},
	["LobbyCardLegendary"] = {
		["alias"] = "CardLegendary",
		["group"] = "SFX",
		["range"] = 120,
		["volume"] = 1,
		["voices"] = 2,
		["cooldown"] = 0.5,
		["priority"] = false
	},
	["CrateHum"] = {
		["alias"] = "ChestGlow",
		["group"] = "SFX",
		["range"] = 45,
		["volume"] = 0.2,
		["priority"] = false
	},
	["CrateShine"] = {
		["takes"] = nil,
		["volume"] = 0.45,
		["group"] = "SFX",
		["range"] = 60,
		["voices"] = 1,
		["cooldown"] = 3,
		["priority"] = false,
		["takes"] = {
			{
				["id"] = 9125635650,
				["gain"] = 0.78,
				["start"] = 0.203,
				["finish"] = 1.815,
				["fade"] = 0.4
			},
			{
				["id"] = 9125635045,
				["gain"] = 1.29,
				["start"] = 0.078,
				["finish"] = 1.69,
				["fade"] = 0.4
			}
		}
	}
}
return v1