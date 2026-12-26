require("../../Types/Sounds")
local v1 = {
	["FloodlightClunk"] = {
		["alias"] = "LargeChestClose",
		["pitch"] = 0.62,
		["volume"] = 1.3,
		["range"] = 140
	},
	["AmbHighlandDay"] = {
		["alias"] = "AmbWind"
	},
	["AmbHighlandNight"] = {
		["alias"] = "AmbWind",
		["pitch"] = 0.8
	},
	["AmbRain"] = {
		["takes"] = nil,
		["volume"] = 2.4,
		["looped"] = true,
		["group"] = "Ambience",
		["voices"] = 2,
		["takes"] = {
			{
				["id"] = 9112852236,
				["start"] = 2,
				["finish"] = 34
			},
			{
				["id"] = 9112852458,
				["start"] = 2,
				["finish"] = 34
			}
		}
	},
	["AmbRainRoof"] = {
		["alias"] = "AmbRain",
		["pitch"] = 0.78,
		["volume"] = 2.2
	},
	["AmbJungleBirds"] = {
		["alias"] = "AmbForestBirds",
		["pitch"] = 1.1
	},
	["AmbRuinWind"] = {
		["alias"] = "AmbWind"
	},
	["AmbDesertWind"] = {
		["takes"] = nil,
		["volume"] = 3,
		["looped"] = true,
		["group"] = "Ambience",
		["voices"] = 2,
		["takes"] = {
			{
				["id"] = 9114057104,
				["gain"] = 1.55
			}
		}
	},
	["AmbTownWind"] = {
		["alias"] = "AmbDesertWind"
	},
	["AmbCanyonWind"] = {
		["alias"] = "AmbDesertWind",
		["pitch"] = 0.72
	},
	["ParrotChirp"] = {
		["alias"] = "BirdChirp",
		["pitch"] = 1.3
	},
	["RuinCreak"] = {
		["alias"] = "PineCreak",
		["pitch"] = 0.42,
		["volume"] = 0.5,
		["range"] = 140
	},
	["SignCreak"] = {
		["alias"] = "PineCreak",
		["pitch"] = 1.4,
		["volume"] = 0.5
	},
	["TumbleRustle"] = {
		["alias"] = "StepGrass",
		["pitch"] = 1.5,
		["volume"] = 0.35,
		["range"] = 40,
		["cooldown"] = 0.4
	},
	["VictoryBeam"] = {
		["alias"] = "Horn",
		["pitch"] = 1.3,
		["volume"] = 0.8
	},
	["ConfettiBurst"] = {
		["takes"] = nil,
		["pitch"] = 2.4,
		["volume"] = 0.32,
		["range"] = 120,
		["group"] = "Speakers",
		["takes"] = {
			{
				["id"] = 1837831782,
				["finish"] = 0.5,
				["fade"] = 0.2
			}
		}
	},
	["FireworkPop"] = {
		["takes"] = nil,
		["pitch"] = 1.8,
		["volume"] = 0.45,
		["range"] = 400,
		["voices"] = 3,
		["group"] = "Speakers",
		["takes"] = {
			{
				["id"] = 1837831782,
				["finish"] = 3,
				["fade"] = 0.8
			}
		}
	}
}
return v1