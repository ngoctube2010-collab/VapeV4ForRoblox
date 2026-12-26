require("../../Types/Sounds")
local v1 = {
	["SnowballThrow"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.9,
		["pitchVariance"] = 0.08,
		["range"] = 60,
		["voices"] = 4,
		["cooldown"] = 0.08,
		["takes"] = {
			{
				["id"] = 8165640372
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9119692283,
				["finish"] = 0.44,
				["pitch"] = 1.25
			}
		}
	}
}
local v2 = {
	["takes"] = nil,
	["fallbacks"] = nil,
	["layers"] = nil,
	["volume"] = 1.1,
	["pitchVariance"] = 0.1,
	["range"] = 70,
	["voices"] = 5,
	["cooldown"] = 0.04,
	["priority"] = true,
	["takes"] = {
		{
			["id"] = 8165640209
		}
	},
	["fallbacks"] = {
		{
			["id"] = 9114658419,
			["gain"] = 1.26,
			["start"] = 0.1,
			["finish"] = 0.6,
			["fade"] = 0.15
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.45,
			["pitch"] = 1.15,
			["takes"] = {
				{
					["id"] = 9114658419,
					["start"] = 0.1,
					["finish"] = 0.5,
					["fade"] = 0.12
				}
			}
		}
	}
}
v1.SnowballHit = v2
v1.SnowballWhizz = {
	["alias"] = "Whoosh",
	["pitch"] = 1.5,
	["volume"] = 0.5,
	["range"] = 6,
	["voices"] = 2,
	["cooldown"] = 0.2
}
return v1