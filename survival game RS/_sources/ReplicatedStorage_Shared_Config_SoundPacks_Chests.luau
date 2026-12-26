require("../../Types/Sounds")
local v1 = {
	["id"] = 9114036511,
	["finish"] = 0.6,
	["fade"] = 0.2
}
local v2 = {
	["id"] = 9126073001,
	["start"] = 0.1,
	["finish"] = 0.8,
	["fade"] = 0.3
}
local v3 = {
	["id"] = 9117973587,
	["start"] = 0.083,
	["finish"] = 0.23,
	["fade"] = 0.06
}
local v4 = {
	["id"] = 9116723367,
	["start"] = 0.028,
	["finish"] = 0.275
}
local v5 = {
	["id"] = 9125635650,
	["gain"] = 0.78,
	["start"] = 0.45,
	["finish"] = 2.2,
	["fade"] = 0.6
}
local v6 = {
	["id"] = 9125635045,
	["gain"] = 1.29,
	["start"] = 0.35,
	["finish"] = 2.2,
	["fade"] = 0.6
}
local v7 = {
	["id"] = 9125484526,
	["start"] = 0.1,
	["finish"] = 2,
	["fade"] = 0.6
}
local v8 = {
	["id"] = 1841209502,
	["finish"] = 2.6,
	["fade"] = 1
}
local v9 = {
	["id"] = 9116395089,
	["finish"] = 1.6,
	["fade"] = 0.3
}
local v10 = {
	["id"] = 9116545335,
	["gain"] = 3,
	["start"] = 1.8,
	["finish"] = 2.05,
	["fade"] = 0.05
}
local v11 = {
	["id"] = 9118616114,
	["finish"] = 0.3,
	["fade"] = 0.1
}
local v12 = {
	["id"] = 9113535217,
	["start"] = 0.018,
	["finish"] = 0.2
}
local v13 = {
	["id"] = 9118619798,
	["start"] = 0.12,
	["finish"] = 0.5,
	["fade"] = 0.15
}
local v14 = {
	["id"] = 9114156391,
	["start"] = 0.35,
	["finish"] = 1,
	["fade"] = 0.3
}
local v15 = {
	["id"] = 9120296924,
	["gain"] = 2.5,
	["finish"] = 1.45,
	["fade"] = 0.15
}
local v16 = {
	["ChestRise"] = {
		["alias"] = "RevealRare",
		["pitch"] = 1.1,
		["volume"] = 0.7,
		["group"] = "UI",
		["cooldown"] = 0.3,
		["voices"] = 1
	},
	["ChestBump"] = {
		["alias"] = "LootPop",
		["pitch"] = 0.85,
		["volume"] = 0.35,
		["group"] = "UI",
		["cooldown"] = 0.2,
		["voices"] = 1
	},
	["ChestLand"] = {
		["alias"] = "LargeChestClose",
		["pitch"] = 0.85,
		["volume"] = 0.9,
		["group"] = "UI",
		["voices"] = 1,
		["cooldown"] = 0.3
	}
}
local v17 = {
	["takes"] = nil,
	["pitch"] = 1.1,
	["volume"] = 0.8,
	["pitchVariance"] = 0.01,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.08,
	["layers"] = nil,
	["takes"] = { v3 },
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 1.15,
			["delay"] = 0.02,
			["takes"] = { v4 }
		}
	}
}
v16.ChestKnock = v17
v16.ChestShake = {
	["alias"] = "ChestCreak",
	["pitch"] = 1.05,
	["volume"] = 0.8,
	["group"] = "UI",
	["cooldown"] = 0.3,
	["voices"] = 1
}
local v18 = {
	["alias"] = "LargeChestOpen",
	["volume"] = 1,
	["group"] = "UI",
	["cooldown"] = 0.3,
	["voices"] = 1,
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 1.2,
			["delay"] = nil,
			["takes"] = {
				{
					["id"] = 9114156391,
					["start"] = 0.2,
					["finish"] = 1,
					["fade"] = 0.25
				}
			}
		},
		{
			["takes"] = nil,
			["volume"] = 0.35,
			["pitch"] = 1.2,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.35,
			["pitch"] = 1.15,
			["delay"] = 0.05,
			["takes"] = { v5, v6 }
		}
	}
}
v16.ChestBurst = v18
local v19 = {
	["alias"] = "ChestBurst",
	["layers"] = nil,
	["layers"] = {
		{
			["alias"] = "RevealRare",
			["volume"] = 0.5,
			["pitch"] = 1.66,
			["delay"] = 0.08,
			["pitchVariance"] = 0
		},
		{
			["takes"] = nil,
			["volume"] = 0.3,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v7 }
		}
	}
}
v16.ChestBurstBig = v19
local v20 = {
	["alias"] = "ChestBurstBig",
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.45,
			["pitch"] = 1,
			["delay"] = 0.08,
			["takes"] = { v8 }
		}
	}
}
v16.CrateBurst = v20
v16.CardDeal = {
	["alias"] = "RevealFlip",
	["pitch"] = 1.15,
	["volume"] = 0.45,
	["group"] = "UI",
	["cooldown"] = 0.08,
	["voices"] = 2
}
v16.CardCommon = {
	["alias"] = "RevealCommon",
	["volume"] = 0.8,
	["group"] = "UI",
	["cooldown"] = 0.08,
	["voices"] = 2,
	["layers"] = nil,
	["layers"] = {
		{
			["alias"] = "RevealUncommon",
			["volume"] = 0.45,
			["pitch"] = 1.245,
			["delay"] = nil,
			["pitchVariance"] = 0
		}
	}
}
local v21 = {
	["alias"] = "RevealRare",
	["volume"] = 1.3,
	["group"] = "UI",
	["cooldown"] = 0.08,
	["voices"] = 2,
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.35,
			["pitch"] = 0.971,
			["delay"] = 0.04,
			["takes"] = { v2 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.12,
			["pitch"] = 1.3,
			["delay"] = nil,
			["takes"] = { v1 }
		}
	}
}
v16.CardRare = v21
local v22 = {
	["alias"] = "RevealEpic",
	["volume"] = 1,
	["group"] = "UI",
	["cooldown"] = 0.08,
	["voices"] = 2,
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.3,
			["pitch"] = 1.2,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 1,
			["pitch"] = 1,
			["delay"] = 0.05,
			["takes"] = { v9 }
		}
	}
}
v16.CardEpic = v22
local v23 = {
	["alias"] = "RevealLegendary",
	["volume"] = 1.1,
	["group"] = "UI",
	["cooldown"] = 0.08,
	["voices"] = 1,
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.25,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v7 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 1,
			["delay"] = 0.04,
			["takes"] = { v5, v6 }
		}
	}
}
v16.CardLegendary = v23
local v24 = {
	["takes"] = nil,
	["volume"] = 0.8,
	["pitch"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 1,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 9114364576,
			["start"] = 1,
			["finish"] = 2.25,
			["fade"] = 0.05
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.45,
			["pitch"] = 1.25,
			["delay"] = 0.25,
			["takes"] = {
				{
					["id"] = 9117882918,
					["start"] = 0.6,
					["finish"] = 1.85,
					["fade"] = 0.1
				}
			}
		}
	}
}
v16.CardBuildUp = v24
v16.CardCount = {
	["takes"] = nil,
	["volume"] = 0.5,
	["pitch"] = 1.66,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 4,
	["cooldown"] = 0.03,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 9114133892,
			["start"] = 0.28,
			["finish"] = 0.55,
			["fade"] = 0.06
		},
		{
			["id"] = 9114133893,
			["gain"] = 1.03,
			["start"] = 0.425,
			["finish"] = 0.695,
			["fade"] = 0.06
		},
		{
			["id"] = 9114133612,
			["gain"] = 1.45,
			["start"] = 0.09,
			["finish"] = 0.36,
			["fade"] = 0.06
		}
	},
	["layers"] = {
		{
			["alias"] = "RevealTick",
			["volume"] = 0.4,
			["pitch"] = 1.2,
			["delay"] = nil,
			["pitchVariance"] = 0
		}
	}
}
local v25 = {
	["alias"] = "RevealRare",
	["volume"] = 1.4,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.1,
	["layers"] = nil,
	["layers"] = {
		{
			["alias"] = "RevealRare",
			["volume"] = 0.5,
			["pitch"] = 3.32,
			["delay"] = 0.07,
			["pitchVariance"] = 0
		},
		{
			["takes"] = nil,
			["volume"] = 0.3,
			["pitch"] = 0.971,
			["delay"] = 0.04,
			["takes"] = { v2 }
		}
	}
}
v16.CardCountEnd = v25
local v26 = {
	["alias"] = "CardCountEnd",
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.25,
			["pitch"] = 1.2,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.4,
			["pitch"] = 1.15,
			["delay"] = 0.03,
			["takes"] = { v5, v6 }
		}
	}
}
v16.CardCountBig = v26
v16.CardFill = {
	["alias"] = "RevealTick",
	["pitch"] = 1.3,
	["volume"] = 0.3,
	["group"] = "UI",
	["cooldown"] = 0.05,
	["voices"] = 2
}
local v27 = {
	["takes"] = nil,
	["volume"] = 0.85,
	["pitch"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 0.3,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 1839997962,
			["finish"] = 1.3,
			["fade"] = 0.4
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.7,
			["pitch"] = 1.1,
			["delay"] = nil,
			["takes"] = { v15 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.45,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v3 }
		}
	}
}
v16.CardUnlock = v27
local v28 = {
	["takes"] = nil,
	["volume"] = 0.8,
	["pitch"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 0.3,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 1841173505,
			["finish"] = 2,
			["fade"] = 0.5
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 1.1,
			["delay"] = nil,
			["takes"] = { v15 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.45,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v3 }
		}
	}
}
v16.CardUnlockMagic = v28
local v29 = {
	["takes"] = nil,
	["volume"] = 0.8,
	["pitch"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 0.3,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 1841499238,
			["finish"] = 3,
			["fade"] = 1.2
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 0.95,
			["delay"] = nil,
			["takes"] = { v3 }
		},
		{
			["alias"] = "RevealEpic",
			["volume"] = 1,
			["pitch"] = 1.66,
			["delay"] = 0.03,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealLegendary",
			["volume"] = 0.9,
			["pitch"] = 3.32,
			["delay"] = 0.12,
			["pitchVariance"] = 0
		},
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 0.971,
			["delay"] = 0.05,
			["takes"] = { v2 }
		}
	}
}
v16.CardUnlockSting = v29
local v30 = {
	["takes"] = nil,
	["volume"] = 0.7,
	["pitch"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.4,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 9047024402,
			["finish"] = 1.7,
			["fade"] = 0.6
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 1.1,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["alias"] = "HeadshotDing",
			["volume"] = 0.7,
			["pitch"] = 1.031,
			["delay"] = nil,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealRare",
			["volume"] = 1.3,
			["pitch"] = 1.66,
			["delay"] = 0.06,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealRare",
			["volume"] = 1.3,
			["pitch"] = 2.49,
			["delay"] = 0.16,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealEpic",
			["volume"] = 1.4,
			["pitch"] = 3.32,
			["delay"] = 0.26,
			["pitchVariance"] = 0
		},
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 1.1,
			["delay"] = 0.05,
			["takes"] = { v5 }
		}
	}
}
v16.LevelUpFanfare = v30
local v31 = {
	["alias"] = "RevealRare",
	["volume"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.4,
	["priority"] = true,
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.55,
			["pitch"] = 1.1,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["alias"] = "HeadshotDing",
			["volume"] = 0.6,
			["pitch"] = 1.031,
			["delay"] = nil,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealRare",
			["volume"] = 1,
			["pitch"] = 2.49,
			["delay"] = 0.1,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealLegendary",
			["volume"] = 1,
			["pitch"] = 3.32,
			["delay"] = 0.2,
			["pitchVariance"] = 0
		},
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 1.1,
			["delay"] = 0.03,
			["takes"] = { v5, v6 }
		},
		{
			["takes"] = nil,
			["volume"] = 1.2,
			["pitch"] = 1,
			["delay"] = 0.08,
			["takes"] = { v9 }
		}
	}
}
v16.LevelUpChimes = v31
local v32 = {
	["takes"] = nil,
	["volume"] = 1,
	["pitch"] = 0.8,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.4,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = {
		{
			["id"] = 9114559553,
			["finish"] = 0.3,
			["fade"] = 0.1
		}
	},
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 0.9,
			["delay"] = nil,
			["takes"] = { v10 }
		},
		{
			["takes"] = nil,
			["volume"] = 1,
			["pitch"] = 0.9,
			["delay"] = nil,
			["takes"] = { v11 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 0.85,
			["delay"] = nil,
			["takes"] = { v12 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.35,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.45,
			["pitch"] = 1.3,
			["delay"] = 0.02,
			["takes"] = { v14 }
		}
	}
}
v16.LevelUpStamp = v32
local v33 = {
	["takes"] = nil,
	["volume"] = 0.75,
	["pitch"] = 0.85,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.4,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = { v10 },
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 0.85,
			["delay"] = nil,
			["takes"] = {
				{
					["id"] = 9116640400,
					["gain"] = 1.17,
					["start"] = 1.348,
					["finish"] = 1.56
				}
			}
		},
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 0.75,
			["delay"] = nil,
			["takes"] = { v4 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.6,
			["pitch"] = 0.8,
			["delay"] = nil,
			["takes"] = { v12 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.4,
			["pitch"] = 1.1,
			["delay"] = nil,
			["takes"] = { v1 }
		}
	}
}
v16.LevelUpClank = v33
local v34 = {
	["takes"] = nil,
	["volume"] = 0.65,
	["pitch"] = 0.85,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.4,
	["priority"] = true,
	["layers"] = nil,
	["takes"] = { v13 },
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 1,
			["pitch"] = 0.8,
			["delay"] = nil,
			["takes"] = { v11 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.8,
			["pitch"] = 0.7,
			["delay"] = nil,
			["takes"] = { v12 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.5,
			["pitch"] = 0.9,
			["delay"] = nil,
			["takes"] = { v1 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.3,
			["pitch"] = 1.2,
			["delay"] = 0.03,
			["takes"] = { v14 }
		}
	}
}
v16.LevelUpThump = v34
v16.CardLevelUp = {
	["alias"] = "LevelUpStamp",
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.4,
	["priority"] = true
}
local v35 = {
	["alias"] = "CardLevelUp",
	["voices"] = 1,
	["cooldown"] = 0.6,
	["layers"] = nil,
	["layers"] = {
		{
			["takes"] = nil,
			["volume"] = 0.35,
			["pitch"] = 1,
			["delay"] = nil,
			["takes"] = { v7 }
		},
		{
			["takes"] = nil,
			["volume"] = 0.4,
			["pitch"] = 0.8,
			["delay"] = 0.03,
			["takes"] = { v13 }
		}
	}
}
v16.CardLevelUpBig = v35
v16.ChestSummary = {
	["takes"] = nil,
	["volume"] = 0.55,
	["pitch"] = 1,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 1,
	["layers"] = nil,
	["takes"] = { v8 },
	["layers"] = {
		{
			["alias"] = "RevealLegendary",
			["volume"] = 1.1,
			["pitch"] = 1.66,
			["delay"] = nil,
			["pitchVariance"] = 0
		},
		{
			["alias"] = "RevealLegendary",
			["volume"] = 0.9,
			["pitch"] = 3.32,
			["delay"] = 0.12,
			["pitchVariance"] = 0
		}
	}
}
return v16