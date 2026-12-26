require("../../Types/Sounds")
local v1 = {
	["MapSwitchThrow"] = {
		["takes"] = nil,
		["volume"] = 1.3,
		["pitch"] = 0.85,
		["range"] = 90,
		["voices"] = 2,
		["cooldown"] = 0.3,
		["takes"] = {
			{
				["id"] = 9116640400,
				["gain"] = 1.17,
				["start"] = 1.348,
				["finish"] = 1.56
			}
		}
	},
	["MapLampOn"] = {
		["takes"] = nil,
		["volume"] = 1,
		["range"] = 120,
		["voices"] = 3,
		["cooldown"] = 0.2,
		["takes"] = {
			{
				["id"] = 9118131995,
				["gain"] = 2.5,
				["start"] = 0,
				["finish"] = 0.35,
				["fade"] = 0.1
			}
		}
	},
	["MapVaultOpen"] = {
		["takes"] = nil,
		["volume"] = 1.6,
		["pitch"] = 0.7,
		["range"] = 200,
		["voices"] = 1,
		["cooldown"] = 2,
		["takes"] = {
			{
				["id"] = 9126282061,
				["gain"] = 0.76,
				["start"] = 0.5,
				["finish"] = 3.2,
				["fade"] = 0.4
			}
		}
	},
	["MapSlabGrind"] = {
		["takes"] = nil,
		["volume"] = 1.2,
		["pitch"] = 0.62,
		["range"] = 80,
		["voices"] = 1,
		["cooldown"] = 1,
		["takes"] = {
			{
				["id"] = 9113807062,
				["start"] = 0.6,
				["finish"] = 1.05,
				["fade"] = 0.15
			}
		}
	},
	["MapGrateOpen"] = {
		["takes"] = nil,
		["volume"] = 1.2,
		["pitch"] = 0.8,
		["range"] = 70,
		["voices"] = 1,
		["cooldown"] = 1,
		["takes"] = {
			{
				["id"] = 9116669163,
				["gain"] = 0.88,
				["start"] = 0,
				["finish"] = 0.2
			}
		}
	},
	["MapTubeRise"] = {
		["takes"] = nil,
		["volume"] = 1,
		["pitch"] = 1.1,
		["range"] = 140,
		["voices"] = 1,
		["cooldown"] = 1,
		["takes"] = {
			{
				["id"] = 9117882918,
				["start"] = 0,
				["finish"] = 3.5,
				["fade"] = 0.3
			}
		}
	},
	["MapTubeSink"] = {
		["takes"] = nil,
		["volume"] = 0.9,
		["pitch"] = 0.75,
		["range"] = 140,
		["voices"] = 1,
		["cooldown"] = 1,
		["takes"] = {
			{
				["id"] = 9117882918,
				["start"] = 0,
				["finish"] = 2.2,
				["fade"] = 0.4
			}
		}
	},
	["MapEyeOpen"] = {
		["alias"] = "MapLampOn",
		["pitch"] = 0.6,
		["volume"] = 1.4,
		["range"] = 160,
		["voices"] = 1,
		["cooldown"] = 2
	},
	["MapClimb"] = {
		["alias"] = "LadderStep",
		["volume"] = 1.2,
		["pitch"] = 0.9,
		["range"] = 50,
		["voices"] = 2,
		["cooldown"] = 0.2
	},
	["MapPry"] = {
		["alias"] = "MapGrateOpen",
		["pitch"] = 0.95,
		["range"] = 70
	}
}
local v2 = {
	["alias"] = "StepDirt",
	["pitch"] = 0.7,
	["volume"] = 1.4,
	["range"] = 60,
	["layers"] = nil,
	["layers"] = {
		{
			["alias"] = "LandHard",
			["volume"] = 0.7,
			["pitch"] = 0.55
		},
		{
			["takes"] = nil,
			["volume"] = 0.8,
			["pitch"] = 0.8,
			["delay"] = 0.02,
			["takes"] = {
				{
					["id"] = 9118619798,
					["start"] = 0.12,
					["finish"] = 0.5,
					["fade"] = 0.15
				}
			}
		}
	}
}
v1.MapDig = v2
v1.MapDigLand = {
	["takes"] = nil,
	["volume"] = 1.1,
	["pitch"] = 0.85,
	["range"] = 50,
	["voices"] = 2,
	["cooldown"] = 0.2,
	["takes"] = {
		{
			["id"] = 9118616114,
			["finish"] = 0.3,
			["fade"] = 0.1
		}
	}
}
v1.MapCabinet = {
	["alias"] = "MapGrateOpen",
	["pitch"] = 1.15,
	["range"] = 60
}
v1.MapUnseal = {
	["alias"] = "MapVaultOpen",
	["pitch"] = 1.25,
	["volume"] = 1.1,
	["range"] = 70,
	["cooldown"] = 1
}
v1.MapLockerPing = {
	["takes"] = nil,
	["volume"] = 0.55,
	["pitch"] = 2.3,
	["range"] = 80,
	["group"] = "SFX",
	["voices"] = 1,
	["cooldown"] = 1,
	["takes"] = {
		{
			["id"] = 9119992841,
			["start"] = 13.2,
			["finish"] = 13.42,
			["fade"] = 0.05
		}
	}
}
v1.MapCrowCaw = {
	["alias"] = "CrowCaw",
	["volume"] = 0.75,
	["range"] = 150,
	["voices"] = 2,
	["cooldown"] = 1.5
}
v1.GlassShatter = {
	["takes"] = nil,
	["volume"] = 1.2,
	["pitch"] = 1.3,
	["pitchVariance"] = 0.1,
	["range"] = 120,
	["voices"] = 4,
	["cooldown"] = 0.05,
	["takes"] = {
		{
			["id"] = 9113632278,
			["start"] = 0.15,
			["finish"] = 0.45
		},
		{
			["id"] = 9113632248,
			["gain"] = 1.29,
			["start"] = 0.03,
			["finish"] = 0.32
		}
	}
}
v1.ZipMount = {
	["alias"] = "MapGrateOpen",
	["pitch"] = 1.25,
	["volume"] = 1.1,
	["range"] = 60,
	["voices"] = 2,
	["cooldown"] = 0.2
}
v1.ZipRun = {
	["alias"] = "WallHum",
	["pitch"] = 1.6,
	["volume"] = 0.6,
	["range"] = 40,
	["group"] = "SFX",
	["voices"] = 2
}
v1.ZipLand = {
	["alias"] = "LandHard",
	["pitch"] = 1.05,
	["volume"] = 1.6,
	["range"] = 70,
	["voices"] = 2,
	["cooldown"] = 0.2
}
v1.PrickSting = {
	["alias"] = "DartHit",
	["pitch"] = 1.7,
	["volume"] = 0.6,
	["range"] = 30,
	["voices"] = 3,
	["cooldown"] = 0.2
}
v1.MapClockChime = {
	["alias"] = "DeathToll",
	["pitch"] = 1.25,
	["volume"] = 1.1,
	["range"] = 200,
	["group"] = "SFX",
	["voices"] = 1,
	["cooldown"] = 10
}
v1.MapBellToll = {
	["alias"] = "DeathToll",
	["pitch"] = 0.85,
	["volume"] = 1.3,
	["range"] = 300,
	["group"] = "SFX",
	["voices"] = 1,
	["cooldown"] = 10
}
v1.MapChimes = {
	["alias"] = "ArrowHitMetal",
	["pitch"] = 1.8,
	["volume"] = 0.5,
	["range"] = 90,
	["voices"] = 2,
	["cooldown"] = 0.3
}
v1.MapTramBuzz = {
	["takes"] = nil,
	["volume"] = 0.8,
	["pitch"] = 0.55,
	["pitchVariance"] = 0.05,
	["range"] = 100,
	["voices"] = 1,
	["cooldown"] = 1,
	["takes"] = {
		{
			["id"] = 9119992841,
			["start"] = 10,
			["finish"] = 10.22
		},
		{
			["id"] = 9119992841,
			["start"] = 7.3,
			["finish"] = 7.52
		}
	}
}
v1.MapTelegraph = {
	["alias"] = "Nock",
	["pitch"] = 2.2,
	["volume"] = 0.5,
	["range"] = 80,
	["voices"] = 2,
	["cooldown"] = 0.08
}
v1.MapWinchCreak = {
	["alias"] = "PineCreak",
	["pitch"] = 0.4,
	["volume"] = 0.9,
	["range"] = 90,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.MapWindHowl = {
	["takes"] = nil,
	["volume"] = 1.6,
	["pitch"] = 0.8,
	["range"] = 120,
	["group"] = "Ambience",
	["voices"] = 1,
	["cooldown"] = 4,
	["takes"] = {
		{
			["id"] = 9113286969,
			["gain"] = 0.65,
			["start"] = 2,
			["finish"] = 6,
			["fade"] = 1
		}
	}
}
v1.MapSealWarn = {
	["alias"] = "MapVaultOpen",
	["pitch"] = 0.45,
	["range"] = 400,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.MapSealOpen = {
	["alias"] = "MapVaultOpen",
	["pitch"] = 0.6,
	["range"] = 600,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.MapStoneMoan = {
	["alias"] = "MapWindHowl",
	["pitch"] = 0.55,
	["volume"] = 0.8,
	["range"] = 90,
	["voices"] = 1,
	["cooldown"] = 4
}
v1.ColdStoreLever = {
	["alias"] = "MapSwitchThrow",
	["pitch"] = 0.7,
	["volume"] = 1.5,
	["range"] = 80,
	["voices"] = 1,
	["cooldown"] = 1
}
v1.ColdStoreKlaxon = {
	["alias"] = "PitSiren",
	["pitch"] = 0.9,
	["volume"] = 1,
	["range"] = 140,
	["group"] = "SFX",
	["voices"] = 1,
	["cooldown"] = 4
}
v1.ColdStoreDoor = {
	["alias"] = "MapVaultOpen",
	["pitch"] = 0.55,
	["volume"] = 1.6,
	["range"] = 160,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.ColdStoreLamp = {
	["alias"] = "MapLampOn",
	["pitch"] = 0.8,
	["volume"] = 1.2,
	["range"] = 90,
	["voices"] = 2,
	["cooldown"] = 0.2
}
v1.ColdStoreHum = {
	["alias"] = "WallHum",
	["pitch"] = 0.5,
	["volume"] = 0.7,
	["range"] = 36
}
v1.ColdStoreKnock = {
	["alias"] = "MapGrateOpen",
	["pitch"] = 0.5,
	["volume"] = 0.6,
	["range"] = 60,
	["voices"] = 1,
	["cooldown"] = 4
}
v1.RinkSeat = {
	["alias"] = "ArrowHitMetal",
	["pitch"] = 2.1,
	["volume"] = 0.8,
	["range"] = 90,
	["voices"] = 3,
	["cooldown"] = 0.2
}
v1.RinkWrong = {
	["alias"] = "MapSwitchThrow",
	["pitch"] = 0.5,
	["volume"] = 1,
	["range"] = 60,
	["voices"] = 2,
	["cooldown"] = 0.4
}
v1.RinkBump = {
	["alias"] = "ArrowHitStone",
	["pitch"] = 0.6,
	["volume"] = 0.8,
	["range"] = 60,
	["voices"] = 3,
	["cooldown"] = 0.1
}
v1.RinkHome = {
	["alias"] = "Whoosh",
	["pitch"] = 0.8,
	["volume"] = 0.8,
	["range"] = 60,
	["voices"] = 3,
	["cooldown"] = 0.1
}
v1.RinkReset = {
	["alias"] = "MapSwitchThrow",
	["pitch"] = 1.3,
	["volume"] = 1,
	["range"] = 60,
	["voices"] = 1,
	["cooldown"] = 0.5
}
v1.RinkCrack = {
	["alias"] = "GlassShatter",
	["pitch"] = 0.6,
	["volume"] = 1.4,
	["range"] = 160,
	["voices"] = 2,
	["cooldown"] = 0.5
}
v1.RinkVaultOpen = {
	["alias"] = "MapVaultOpen",
	["pitch"] = 0.85,
	["range"] = 140,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.RinkGroan = {
	["alias"] = "PineCreak",
	["pitch"] = 0.32,
	["volume"] = 0.9,
	["range"] = 110,
	["voices"] = 1,
	["cooldown"] = 4
}
v1.BunkerKey = {
	["alias"] = "ArbiterLockBeep",
	["pitch"] = 2.1,
	["volume"] = 0.45,
	["cooldown"] = 0.03
}
v1.BunkerAccept = {
	["alias"] = "MapLockerPing",
	["pitch"] = 2.8,
	["volume"] = 1.1,
	["range"] = 60,
	["voices"] = 2,
	["cooldown"] = 0.3
}
v1.BunkerBuzz = {
	["alias"] = "MapTramBuzz",
	["pitch"] = 0.42,
	["volume"] = 1.2,
	["range"] = 60,
	["voices"] = 2,
	["cooldown"] = 0.25
}
v1.BunkerDoor = {
	["alias"] = "MapVaultOpen",
	["pitch"] = 0.95,
	["volume"] = 1.3,
	["range"] = 160,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.OreCartRoll = {
	["alias"] = "MapSlabGrind",
	["pitch"] = 1.45,
	["volume"] = 1,
	["range"] = 80,
	["voices"] = 1,
	["cooldown"] = 1
}
v1.OreCartStop = {
	["alias"] = "ArrowHitMetal",
	["pitch"] = 0.45,
	["volume"] = 0.8,
	["range"] = 60,
	["voices"] = 1,
	["cooldown"] = 0.5
}
v1.OreCartBump = {
	["alias"] = "MapSwitchThrow",
	["pitch"] = 0.5,
	["volume"] = 1.6,
	["range"] = 100,
	["voices"] = 1,
	["cooldown"] = 1
}
v1.OreCartLamp = {
	["alias"] = "MapLampOn",
	["pitch"] = 0.9,
	["volume"] = 1.2,
	["range"] = 100,
	["voices"] = 1,
	["cooldown"] = 0.5
}
v1.OreCartRocks = {
	["alias"] = "MapSlabGrind",
	["pitch"] = 0.45,
	["volume"] = 1.5,
	["range"] = 120,
	["voices"] = 1,
	["cooldown"] = 2
}
v1.BellRing = {
	["alias"] = "DeathToll",
	["pitch"] = 1.5,
	["volume"] = 0.9,
	["range"] = 160,
	["group"] = "SFX",
	["voices"] = 4,
	["cooldown"] = 0.05
}
v1.BellLamp = {
	["alias"] = "MapLampOn",
	["pitch"] = 1.3,
	["volume"] = 1.1,
	["range"] = 90,
	["voices"] = 2,
	["cooldown"] = 0.1
}
v1.BellWrong = {
	["alias"] = "MapSwitchThrow",
	["pitch"] = 0.45,
	["volume"] = 1.4,
	["range"] = 90,
	["voices"] = 1,
	["cooldown"] = 0.5
}
v1.BellSolve = {
	["alias"] = "DeathToll",
	["pitch"] = 0.95,
	["volume"] = 1.3,
	["range"] = 200,
	["group"] = "SFX",
	["voices"] = 1,
	["cooldown"] = 2
}
v1.BellDoor = {
	["alias"] = "MapSlabGrind",
	["pitch"] = 0.7,
	["volume"] = 1.4,
	["range"] = 120,
	["voices"] = 1,
	["cooldown"] = 2
}
return v1