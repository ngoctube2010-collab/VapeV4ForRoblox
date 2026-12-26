require("../../Types/Sounds")
local v1 = {
	["PresentOpen"] = {
		["alias"] = "LootPop",
		["pitch"] = 0.8,
		["volume"] = 1.1,
		["range"] = 60,
		["group"] = "SFX",
		["cooldown"] = 0.3,
		["voices"] = 2,
		["layers"] = nil,
		["layers"] = {
			{
				["alias"] = "Whoosh",
				["volume"] = 0.35,
				["pitch"] = 1.9
			},
			{
				["alias"] = "LootShine",
				["volume"] = 0.6,
				["pitch"] = 2.2,
				["delay"] = 0.08
			}
		}
	}
}
return v1