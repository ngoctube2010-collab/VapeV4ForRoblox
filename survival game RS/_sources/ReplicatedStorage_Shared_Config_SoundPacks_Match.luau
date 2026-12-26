local v1 = require("../AssetIds")
require("../../Types/Sounds")
local v2 = {
	["LaunchHum"] = {
		["alias"] = "WallHum",
		["pitch"] = 0.6,
		["volume"] = 0.8,
		["group"] = "SFX"
	},
	["LaunchIris"] = {
		["alias"] = "DroneClaws",
		["pitch"] = 0.7,
		["volume"] = 0.9
	}
}
local v3 = {
	["takes"] = nil,
	["layers"] = nil,
	["volume"] = 2.2,
	["pitch"] = 1.2,
	["pitchVariance"] = 0.03,
	["takes"] = {
		{
			["id"] = 9125742111,
			["start"] = 1,
			["finish"] = 3.2,
			["fade"] = 1.2
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.35,
			["pitch"] = 1,
			["takes"] = {
				{
					["id"] = 9125484526,
					["start"] = 0.1,
					["finish"] = 1.4,
					["fade"] = 0.4
				}
			}
		}
	}
}
v2.LaunchWhoosh = v3
local v4 = {
	["takes"] = nil,
	["layers"] = nil,
	["volume"] = 1,
	["pitch"] = 0.6,
	["pitchVariance"] = 0,
	["takes"] = {
		{
			["id"] = 9114583503,
			["start"] = 0.08,
			["finish"] = 0.9,
			["fade"] = 0.15
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 0.7,
			["delay"] = 0.22,
			["takes"] = {
				{
					["id"] = 9116545335,
					["gain"] = 3,
					["start"] = 1.8,
					["finish"] = 2.05,
					["fade"] = 0.05
				}
			}
		},
		{
			["takes"] = nil,
			["volume"] = 0.7,
			["pitch"] = 0.9,
			["delay"] = 0.22,
			["takes"] = {
				{
					["id"] = 9125484367,
					["gain"] = 1,
					["start"] = 0.1,
					["finish"] = 2.5,
					["fade"] = 0.8
				}
			}
		}
	}
}
v2.PitWipe = v4
local v5 = {
	["takes"] = nil,
	["layers"] = nil,
	["volume"] = 0.5,
	["pitch"] = 0.75,
	["pitchVariance"] = 0,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 2,
	["takes"] = {
		{
			["id"] = 1837831782,
			["finish"] = 1.3,
			["fade"] = 0.8
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 1.6,
			["pitch"] = 1,
			["takes"] = {
				{
					["id"] = 9125484526,
					["start"] = 0.1,
					["finish"] = 1.6,
					["fade"] = 0.5
				}
			}
		}
	}
}
v2.ReleaseHit = v5
v2.SpectateStep = {
	["alias"] = "UiClick",
	["pitch"] = 1.15,
	["volume"] = 0.6
}
v2.DroneHover = {
	["alias"] = "WallHum",
	["pitch"] = 1.9,
	["volume"] = 0.5,
	["range"] = 140,
	["looped"] = true
}
v2.DroneClaws = {
	["takes"] = nil,
	["pitch"] = 1.35,
	["volume"] = 0.7,
	["range"] = 90,
	["voices"] = 3,
	["cooldown"] = 0.2,
	["takes"] = {
		{
			["id"] = 9114583503,
			["start"] = 0.08,
			["finish"] = 0.9,
			["fade"] = 0.15
		}
	}
}
v2.DroneGrab = {
	["takes"] = nil,
	["pitch"] = 1.25,
	["volume"] = 0.9,
	["range"] = 120,
	["voices"] = 3,
	["takes"] = {
		{
			["id"] = 9116545335,
			["gain"] = 3,
			["start"] = 1.8,
			["finish"] = 2.05,
			["fade"] = 0.05
		}
	}
}
v2.DroneWinch = {
	["takes"] = nil,
	["pitch"] = 1.2,
	["volume"] = 0.75,
	["range"] = 120,
	["takes"] = {
		{
			["id"] = 9114851400,
			["start"] = 0.05,
			["finish"] = 0.8,
			["fade"] = 0.1
		}
	}
}
v2.DroneDepart = {
	["takes"] = nil,
	["pitch"] = 1.15,
	["volume"] = 0.6,
	["range"] = 200,
	["voices"] = 3,
	["takes"] = {
		{
			["id"] = 9116991240,
			["start"] = 0.95,
			["finish"] = 3.6,
			["fade"] = 0.8
		}
	}
}
v2.SupplyHover = {
	["takes"] = nil,
	["pitch"] = 1.25,
	["volume"] = 0.9,
	["range"] = 320,
	["looped"] = true,
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = 9114504259,
			["start"] = 1,
			["finish"] = 34
		}
	}
}
v2.SupplyWinch = {
	["takes"] = nil,
	["pitch"] = 0.9,
	["volume"] = 0.9,
	["range"] = 220,
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = 9118971656,
			["start"] = 0.2,
			["finish"] = 3,
			["fade"] = 0.25
		}
	}
}
v2.SupplyLand = {
	["takes"] = nil,
	["pitch"] = 0.75,
	["volume"] = 1.2,
	["range"] = 360,
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = 9116673678,
			["gain"] = 0.3,
			["finish"] = 0.8,
			["fade"] = 0.2
		}
	}
}
v2.SupplyHiss = {
	["takes"] = nil,
	["pitch"] = 0.85,
	["volume"] = 1,
	["range"] = 260,
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = 9113052976,
			["finish"] = 2.2,
			["fade"] = 0.6
		}
	}
}
v2.SupplyRelease = {
	["takes"] = nil,
	["pitch"] = 0.85,
	["volume"] = 0.9,
	["range"] = 220,
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = 9119381686,
			["gain"] = 2.2,
			["start"] = 0.03,
			["finish"] = 0.4,
			["fade"] = 0.1
		}
	}
}
v2.SupplyDepart = {
	["takes"] = nil,
	["pitch"] = 1.1,
	["volume"] = 1,
	["range"] = 320,
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = 9116993507,
			["gain"] = 0.6,
			["start"] = 0.6,
			["finish"] = 4,
			["fade"] = 1.8
		}
	}
}
v2.RemainSting = {
	["takes"] = nil,
	["fallbacks"] = nil,
	["volume"] = 2.6,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 3,
	["priority"] = true,
	["takes"] = {
		{
			["id"] = 1845411462,
			["finish"] = 6,
			["fade"] = 2
		}
	},
	["fallbacks"] = {
		{
			["id"] = 9125484743,
			["gain"] = 0.5,
			["finish"] = 5.2,
			["fade"] = 1.5
		}
	}
}
v2.DuelSting = {
	["takes"] = nil,
	["fallbacks"] = nil,
	["volume"] = 0.8,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 3,
	["priority"] = true,
	["takes"] = {
		{
			["id"] = 1837950656,
			["finish"] = 4.5,
			["fade"] = 1.5
		}
	},
	["fallbacks"] = {
		{
			["id"] = 1837831782,
			["pitch"] = 0.8,
			["finish"] = 4.5,
			["fade"] = 1.2
		}
	}
}
v2.VictoryFanfare = {
	["takes"] = nil,
	["fallbacks"] = nil,
	["volume"] = 0.8,
	["group"] = "Music",
	["voices"] = 1,
	["cooldown"] = 4,
	["takes"] = {
		{
			["id"] = 6246476959
		}
	},
	["fallbacks"] = {
		{
			["id"] = 1837831782,
			["pitch"] = 1.25
		}
	}
}
local v6 = {
	["takes"] = nil,
	["volume"] = 0.6,
	["group"] = "Music",
	["voices"] = 1,
	["takes"] = {
		{
			["id"] = v1.victoryAnthem
		}
	}
}
v2.VictoryAnthem = v6
v2.VictorStamp = {
	["alias"] = "SpeakerTick",
	["pitch"] = 1.2,
	["volume"] = 0.7,
	["cooldown"] = 0.03,
	["voices"] = 4
}
v2.CelebrationRise = {
	["takes"] = nil,
	["volume"] = 1.8,
	["pitch"] = 0.9,
	["pitchVariance"] = 0.03,
	["takes"] = {
		{
			["id"] = 9125742111,
			["start"] = 1,
			["finish"] = 3,
			["fade"] = 1.2
		}
	}
}
v2.MateAsks = {
	["alias"] = "UiOpen",
	["pitch"] = 1.2
}
v2.RevengeTakeover = {
	["alias"] = "RevealSlam",
	["pitch"] = 0.8,
	["volume"] = 0.9,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 0.5
}
return v2