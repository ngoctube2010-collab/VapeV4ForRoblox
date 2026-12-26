require("../../Types/Sounds")
local v1 = {
	["Ignite"] = {
		["takes"] = nil,
		["volume"] = 1.1,
		["pitch"] = 1.1,
		["pitchVariance"] = 0.06,
		["range"] = 40,
		["voices"] = 3,
		["cooldown"] = 0.2,
		["takes"] = {
			{
				["id"] = 9114429740,
				["start"] = 0.25,
				["finish"] = 1.4,
				["fade"] = 0.3
			}
		}
	},
	["BurnLoop"] = {
		["takes"] = nil,
		["volume"] = 0.8,
		["range"] = 30,
		["looped"] = true,
		["voices"] = 4,
		["takes"] = {
			{
				["id"] = 9112780193,
				["start"] = 2,
				["finish"] = 30
			},
			{
				["id"] = 9112780438,
				["start"] = 2,
				["finish"] = 30
			}
		}
	},
	["DotTick"] = {
		["alias"] = "Hurt",
		["volume"] = 0.9,
		["pitch"] = 0.95
	},
	["BleedTick"] = {
		["alias"] = "DotTick",
		["volume"] = 0.8,
		["pitch"] = 0.78
	},
	["DartWhizz"] = {
		["alias"] = "ArrowWhizz",
		["pitch"] = 1.5,
		["volume"] = 0.6
	},
	["SpearWhizz"] = {
		["alias"] = "ArrowWhizz",
		["pitch"] = 0.7,
		["volume"] = 1.1
	},
	["BowLower"] = {
		["alias"] = "Nock",
		["pitch"] = 0.8,
		["volume"] = 0.6
	},
	["AmmoEmpty"] = {
		["alias"] = "Nock",
		["pitch"] = 1.7,
		["volume"] = 0.45
	},
	["BodyFall"] = {
		["alias"] = "LandHard",
		["pitch"] = 0.8,
		["volume"] = 1.6,
		["range"] = 70
	},
	["FallHurt"] = {
		["alias"] = "LandHard",
		["pitch"] = 0.75,
		["volume"] = 2.6
	},
	["BackstabHit"] = {
		["alias"] = "MeleeStabImpact",
		["pitch"] = 0.85,
		["volume"] = 1.6,
		["range"] = 60
	},
	["KillDing"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.5,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 7872622733
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 2.49
			}
		}
	},
	["KillStreak1"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.6,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 11665416738
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 2.49
			}
		}
	},
	["KillStreak2"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.6,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 11665417153
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 2.789
			}
		}
	},
	["KillStreak3"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.6,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 11665416681
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 3.113
			}
		}
	},
	["KillStreak4"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.6,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 11665416471
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 3.312
			}
		}
	},
	["KillStreak5"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.6,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 11665416322
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 3.511
			}
		}
	},
	["KillStreak6"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.6,
		["group"] = "UI",
		["voices"] = 2,
		["cooldown"] = 0.05,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 11665416397
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9114133892,
				["start"] = 0.28,
				["finish"] = 0.78,
				["fade"] = 0.18,
				["pitch"] = 3.735
			}
		}
	},
	["ArrowThwack"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["volume"] = 0.7,
		["group"] = "UI",
		["voices"] = 3,
		["cooldown"] = 0.03,
		["priority"] = true,
		["takes"] = {
			{
				["id"] = 6866062188
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9113997823,
				["finish"] = 0.3
			}
		}
	},
	["PlungeHit"] = {
		["alias"] = "LandHard",
		["pitch"] = 0.7,
		["volume"] = 2.4,
		["range"] = 80
	},
	["BowFull"] = {
		["alias"] = "Nock",
		["pitch"] = 1.35,
		["volume"] = 0.35,
		["group"] = "UI"
	},
	["TrapSet"] = {
		["alias"] = "Nock",
		["pitch"] = 0.55,
		["volume"] = 1,
		["range"] = 25
	},
	["TrapArm"] = {
		["alias"] = "Nock",
		["pitch"] = 1.3,
		["volume"] = 0.4,
		["group"] = "UI"
	},
	["TrapSnap"] = {
		["takes"] = nil,
		["fallbacks"] = nil,
		["pitch"] = 0.75,
		["volume"] = 1.6,
		["range"] = 60,
		["voices"] = 3,
		["takes"] = {
			{
				["id"] = 6955762535
			}
		},
		["fallbacks"] = {
			{
				["id"] = 9117969892,
				["start"] = 0.02,
				["finish"] = 0.3
			},
			{
				["id"] = 9117969990,
				["start"] = 0,
				["finish"] = 0.32
			}
		}
	},
	["FlareBoom"] = {
		["takes"] = nil,
		["volume"] = 0.5,
		["pitch"] = 0.85,
		["pitchVariance"] = 0.05,
		["range"] = 500,
		["voices"] = 3,
		["takes"] = {
			{
				["id"] = 9114361763,
				["start"] = 0,
				["finish"] = 1.05,
				["fade"] = 0.4
			},
			{
				["id"] = 9114361763,
				["gain"] = 0.86,
				["start"] = 1.38,
				["finish"] = 2.55,
				["fade"] = 0.4
			}
		}
	},
	["BushGrow"] = {
		["alias"] = "StepGrass",
		["pitch"] = 0.6,
		["volume"] = 1.4,
		["range"] = 30
	},
	["BushReveal"] = {
		["alias"] = "Whoosh",
		["pitch"] = 1.4,
		["volume"] = 0.5,
		["range"] = 25
	},
	["LeafPass"] = {
		["alias"] = "BushReveal",
		["pitch"] = 1.6,
		["volume"] = 0.35,
		["range"] = 30,
		["voices"] = 3,
		["cooldown"] = 0.08
	},
	["BuffHaste"] = {
		["takes"] = nil,
		["volume"] = 0.6,
		["pitch"] = 1.7,
		["pitchVariance"] = 0.05,
		["range"] = 40,
		["voices"] = 3,
		["cooldown"] = 0.2,
		["takes"] = {
			{
				["id"] = 9113069142,
				["start"] = 0.15,
				["finish"] = 0.6,
				["fade"] = 0.2
			}
		}
	},
	["BuffGuard"] = {
		["alias"] = "ArmourEquip",
		["pitch"] = 0.7,
		["volume"] = 0.9,
		["range"] = 35
	},
	["BuffShield"] = {
		["alias"] = "Glance",
		["pitch"] = 1.35,
		["volume"] = 0.55,
		["range"] = 35
	},
	["BuffCleanse"] = {
		["alias"] = "Glance",
		["pitch"] = 1.9,
		["volume"] = 0.4,
		["range"] = 30
	}
}
return v1