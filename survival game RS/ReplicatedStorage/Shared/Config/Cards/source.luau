local v1 = {
	["ab"] = nil,
	["policy"] = nil,
	["rarity"] = nil,
	["limited"] = nil,
	["limitedDev"] = "DevLimitedOffset",
	["products"] = nil,
	["store"] = nil,
	["bracketStore"] = nil,
	["unlock"] = nil,
	["levels"] = nil,
	["v5"] = nil,
	["v4"] = nil,
	["chests"] = nil,
	["rise"] = nil,
	["split"] = nil,
	["owned"] = 3.5,
	["firstChest"] = nil,
	["firstMatchTest"] = nil,
	["crate"] = nil,
	["pity"] = nil,
	["grants"] = nil,
	["service"] = nil,
	["unbox"] = nil,
	["ui"] = nil,
	["brackets"] = nil,
	["ab"] = {
		["mode"] = "policy",
		["share"] = 0.5,
		["salt"] = "sg-cards-ab-2026-12-11",
		["enabled"] = true
	},
	["policy"] = {
		["retryS"] = nil,
		["laterS"] = 30,
		["devAttribute"] = "DevPaidRandomRestricted",
		["retryS"] = { 1, 3, 8 }
	},
	["rarity"] = {
		["baker"] = "COMMON",
		["scavenger"] = "RARE",
		["fighter"] = "EPIC",
		["hunter"] = "LEGENDARY",
		["assassin"] = "LEGENDARY",
		["tank"] = "COMMON",
		["snowman"] = "LIMITED"
	},
	["limited"] = {
		["snowman"] = {
			["endsAt"] = 1798790400,
			["p"] = 0.1895,
			["guarantee"] = 4,
			["mark"] = "snow",
			["again"] = 0.14285714285714285
		}
	},
	["products"] = {
		["first"] = {
			["productId"] = 3743440678,
			["robux"] = 99
		},
		["again"] = {
			["productId"] = 3743440720,
			["robux"] = 399
		}
	},
	["store"] = {
		["name"] = "sg_cards_v1",
		["prefix"] = "c_"
	},
	["bracketStore"] = {
		["name"] = "sg_bracket_v1",
		["prefix"] = "b_"
	},
	["unlock"] = {
		["COMMON"] = 1,
		["RARE"] = 1,
		["EPIC"] = 1,
		["LEGENDARY"] = 1,
		["LIMITED"] = 1
	},
	["levels"] = {
		["COMMON"] = {
			5,
			5,
			5,
			30,
			30,
			72,
			73,
			197,
			198,
			395,
			395,
			690,
			690,
			1037,
			1038,
			1432,
			1433,
			1875,
			1875
		},
		["RARE"] = {
			5,
			4,
			5,
			23,
			23,
			65,
			65,
			167,
			168,
			335,
			335,
			587,
			588,
			880,
			880,
			1215,
			1215,
			1592,
			1593
		},
		["EPIC"] = {
			2,
			1,
			2,
			8,
			8,
			19,
			19,
			51,
			52,
			102,
			103,
			180,
			180,
			270,
			270,
			372,
			373,
			490,
			490
		},
		["LEGENDARY"] = {
			1,
			1,
			1,
			5,
			5,
			13,
			14,
			35,
			35,
			70,
			70,
			122,
			123,
			185,
			185,
			255,
			255,
			332,
			333
		},
		["LIMITED"] = {
			1,
			1,
			1,
			2,
			2,
			3,
			3,
			4,
			4,
			5,
			5,
			6,
			6,
			7,
			7,
			8,
			8,
			9,
			9
		}
	}
}
local v2 = {
	["unlock"] = nil,
	["levels"] = nil,
	["mark"] = "lv20",
	["unlock8"] = nil,
	["unlock"] = {
		["COMMON"] = 20,
		["RARE"] = 55,
		["EPIC"] = 6,
		["LEGENDARY"] = 6
	},
	["levels"] = {
		["COMMON"] = {
			10,
			60,
			145,
			395,
			790,
			1380,
			2075,
			2865,
			3750
		},
		["RARE"] = {
			9,
			46,
			130,
			335,
			670,
			1175,
			1760,
			2430,
			3185
		},
		["EPIC"] = {
			3,
			16,
			38,
			103,
			205,
			360,
			540,
			745,
			980
		},
		["LEGENDARY"] = {
			2,
			10,
			27,
			70,
			140,
			245,
			370,
			510,
			665
		}
	},
	["unlock8"] = {
		["COMMON"] = 15,
		["RARE"] = 50,
		["EPIC"] = 4,
		["LEGENDARY"] = 5
	}
}
v1.v5 = v2
local v3 = {
	["unlock"] = nil,
	["levels"] = nil,
	["mark"] = "rules5",
	["unlock"] = {
		["COMMON"] = 20,
		["RARE"] = 60,
		["EPIC"] = 24,
		["LEGENDARY"] = 6
	},
	["levels"] = {
		["COMMON"] = {
			11,
			69,
			173,
			452,
			900,
			1570,
			2350,
			3250,
			4250
		},
		["RARE"] = {
			10,
			55,
			143,
			369,
			735,
			1285,
			1925,
			2660,
			3475
		},
		["EPIC"] = {
			8,
			47,
			127,
			323,
			630,
			1100,
			1645,
			2275,
			2975
		},
		["LEGENDARY"] = {
			8,
			43,
			117,
			297,
			575,
			1005,
			1505,
			2080,
			2720
		}
	}
}
v1.v4 = v3
local v4 = {
	["worn"] = {
		["order"] = 1,
		["points"] = 0,
		["cards"] = 7,
		["played"] = nil,
		["epic"] = nil,
		["legendary"] = nil,
		["newLegendary"] = nil,
		["played"] = {
			["COMMON"] = 4,
			["RARE"] = 4,
			["EPIC"] = 1,
			["LEGENDARY"] = 1
		},
		["epic"] = {
			["chance"] = 0.07142857142857142,
			["count"] = 1
		},
		["legendary"] = {
			["chance"] = 0.025,
			["count"] = 1
		},
		["newLegendary"] = {
			["chance"] = 0.002380952380952381,
			["count"] = 1
		}
	},
	["iron"] = {
		["order"] = 2,
		["points"] = 2,
		["cards"] = 8,
		["played"] = nil,
		["epic"] = nil,
		["legendary"] = nil,
		["newLegendary"] = nil,
		["played"] = {
			["COMMON"] = 4,
			["RARE"] = 4,
			["EPIC"] = 2,
			["LEGENDARY"] = 1
		},
		["epic"] = {
			["chance"] = 0.08333333333333333,
			["count"] = 1
		},
		["legendary"] = {
			["chance"] = 0.027777777777777776,
			["count"] = 1
		},
		["newLegendary"] = {
			["chance"] = 0.002631578947368421,
			["count"] = 1
		}
	},
	["gilded"] = {
		["order"] = 3,
		["points"] = 4,
		["cards"] = 18,
		["played"] = nil,
		["epic"] = nil,
		["legendary"] = nil,
		["newLegendary"] = nil,
		["played"] = {
			["COMMON"] = 9,
			["RARE"] = 9,
			["EPIC"] = 3,
			["LEGENDARY"] = 2
		},
		["epic"] = {
			["chance"] = 0.1111111111111111,
			["count"] = 2
		},
		["legendary"] = {
			["chance"] = 0.03333333333333333,
			["count"] = 1
		},
		["newLegendary"] = {
			["chance"] = 0.0031746031746031746,
			["count"] = 1
		}
	},
	["construct"] = {
		["order"] = 4,
		["points"] = 7,
		["cards"] = 21,
		["played"] = nil,
		["epic"] = nil,
		["legendary"] = nil,
		["newLegendary"] = nil,
		["played"] = {
			["COMMON"] = 11,
			["RARE"] = 11,
			["EPIC"] = 4,
			["LEGENDARY"] = 3
		},
		["epic"] = {
			["chance"] = 0.14285714285714285,
			["count"] = 2
		},
		["legendary"] = {
			["chance"] = 0.045454545454545456,
			["count"] = 1
		},
		["newLegendary"] = {
			["chance"] = 0.004347826086956522,
			["count"] = 1
		}
	}
}
v1.chests = v4
v1.rise = {
	["kill"] = 1,
	["places"] = nil,
	["win"] = 1,
	["forfeit"] = "worn",
	["places"] = {
		{
			["top"] = 0.5,
			["points"] = 1
		},
		{
			["top"] = 0.25,
			["points"] = 1
		},
		{
			["top"] = 0.125,
			["points"] = 1
		}
	}
}
v1.split = {
	["weights"] = {
		["COMMON"] = 6,
		["RARE"] = 3
	}
}
v1.firstChest = {
	["role"] = "baker",
	["extra"] = 1,
	["weights"] = nil,
	["weights"] = {
		["COMMON"] = 6,
		["RARE"] = 3,
		["EPIC"] = 0.25,
		["LEGENDARY"] = 0
	}
}
v1.firstMatchTest = {
	["key"] = "firstMatchCrate",
	["retryS"] = 8,
	["dev"] = "DevFirstCrateArm",
	["mark"] = "fcB",
	["words"] = nil,
	["pulse"] = nil,
	["words"] = {
		["equip"] = "EQUIP",
		["equipped"] = "EQUIPPED",
		["again"] = "PLAY AGAIN",
		["unlocked"] = "{NAME} UNLOCKED"
	},
	["pulse"] = {
		["scale"] = 1.22,
		["swellS"] = 0.35,
		["periodS"] = 0.7
	}
}
v1.crate = {
	["cards"] = 315,
	["stacks"] = nil,
	["stacks"] = {
		{
			["rarity"] = "COMMON",
			["count"] = 77,
			["chance"] = 1
		},
		{
			["rarity"] = "COMMON",
			["count"] = 77,
			["chance"] = 1
		},
		{
			["rarity"] = "COMMON",
			["count"] = 78,
			["chance"] = 1
		},
		{
			["rarity"] = "RARE",
			["count"] = 58,
			["chance"] = 1
		},
		{
			["rarity"] = "EPIC",
			["count"] = 25,
			["chance"] = 1
		},
		{
			["rarity"] = "LEGENDARY",
			["count"] = 2,
			["most"] = 4,
			["chance"] = 1,
			["pool"] = "owned"
		},
		{
			["rarity"] = "LEGENDARY",
			["count"] = 1,
			["chance"] = 0.6666666666666666,
			["pool"] = "new"
		}
	}
}
v1.pity = {
	["crate"] = 3
}
v1.grants = {
	["sources"] = nil,
	["once"] = nil,
	["keyMax"] = 40,
	["coinsPerCard"] = 7.8002,
	["round"] = 10,
	["chestCards"] = 317,
	["sources"] = {
		"daily",
		"sewer",
		"social",
		"present",
		"clan"
	},
	["once"] = {
		["sewer"] = true,
		["social"] = true
	}
}
v1.service = {
	["saveDelayS"] = 3,
	["retryS"] = 20,
	["retries"] = 3
}
v1.unbox = {
	["topic"] = "SgUnbox",
	["gapS"] = 3,
	["queue"] = 4,
	["seenS"] = 120,
	["retryS"] = nil,
	["words"] = nil,
	["retryS"] = { 1, 3, 8 },
	["words"] = {
		["lead"] = "{NAME} UNBOXED THE",
		["tail"] = "!"
	}
}
local v5 = {}
local v6 = {
	["COMMON"] = {
		["name"] = "COMMON",
		["color"] = "#A9B0B8"
	},
	["RARE"] = {
		["name"] = "RARE",
		["color"] = "#4F9BEA"
	},
	["EPIC"] = {
		["name"] = "EPIC",
		["color"] = "#A35BE6"
	},
	["LEGENDARY"] = {
		["name"] = "LEGENDARY",
		["color"] = "#E8B53A"
	},
	["LIMITED"] = {
		["name"] = "LIMITED",
		["color"] = "#9FD8FF",
		["gradient"] = nil,
		["gradient"] = { "#9FD8FF", "#FFB3DA" }
	}
}
v5.rarity = v6
local v7 = {
	["order"] = nil,
	["tiers"] = nil,
	["crate"] = nil,
	["model"] = nil,
	["em"] = 0.56,
	["rise"] = nil,
	["tile"] = nil,
	["reveal"] = nil,
	["odds"] = nil,
	["lobby"] = nil,
	["words"] = nil,
	["reasons"] = nil,
	["askS"] = 8,
	["askAgain"] = nil,
	["sounds"] = nil,
	["order"] = {
		"worn",
		"iron",
		"gilded",
		"construct"
	},
	["tiers"] = {
		["worn"] = {
			["name"] = "WORN CRATE",
			["short"] = "WORN",
			["color"] = "#B89C7A",
			["body"] = "#7A5536",
			["dark"] = "#4A3322",
			["band"] = "#5E544A",
			["trim"] = "#8C7A62",
			["lock"] = "#6F665C"
		},
		["iron"] = {
			["name"] = "IRON CRATE",
			["short"] = "IRON",
			["color"] = "#C9D3DC",
			["body"] = "#5E4834",
			["dark"] = "#33271C",
			["band"] = "#A9B3BD",
			["trim"] = "#D5DCE2",
			["lock"] = "#8F99A3"
		},
		["gilded"] = {
			["name"] = "GILDED CRATE",
			["short"] = "GILDED",
			["color"] = "#F2C14E",
			["body"] = "#6B2E25",
			["dark"] = "#3C1712",
			["band"] = "#E8B53A",
			["trim"] = "#FFE7A3",
			["lock"] = "#E8B53A",
			["gem"] = "#4F9BEA"
		},
		["construct"] = {
			["name"] = "CONSTRUCT CRATE",
			["short"] = "CONSTRUCT",
			["color"] = "#FF5B4F",
			["body"] = "#1A1A1E",
			["dark"] = "#0A0A0B",
			["band"] = "#ECEBE6",
			["trim"] = "#E5322D",
			["lock"] = "#E5322D"
		}
	},
	["crate"] = {
		["name"] = "CARD CHEST",
		["color"] = "#E8B53A",
		["body"] = "#7A4E2B",
		["dark"] = "#4A2E18",
		["band"] = "#E8B53A",
		["trim"] = "#FFD66B",
		["lock"] = "#E8B53A",
		["cards"] = nil,
		["cards"] = { "#4F9BEA", "#E8B53A", "#A35BE6" }
	}
}
local v8 = {
	["names"] = nil,
	["times"] = nil,
	["lights"] = nil,
	["lining"] = nil,
	["glows"] = nil,
	["rings"] = 16,
	["rays"] = nil,
	["rayW"] = nil,
	["rayAlpha"] = nil,
	["sparks"] = 6,
	["view"] = nil,
	["animated"] = nil,
	["names"] = {
		["worn"] = "CrateWorn",
		["iron"] = "CrateIron",
		["gilded"] = "CrateGilded",
		["construct"] = "CrateConstruct",
		["crate"] = "CardChest"
	},
	["times"] = {
		["land"] = 0.26,
		["fall"] = 2.6,
		["settleS"] = 0.75,
		["crouchS"] = 0.22,
		["restS"] = 0.6,
		["idleS"] = 1.6
	},
	["lights"] = {
		["worn"] = {
			["color"] = "#FFE2A8",
			["seam"] = "#FFF2D6",
			["peak"] = 0.85,
			["rest"] = 0.5,
			["flash"] = 0.7,
			["leak"] = 0
		},
		["iron"] = {
			["color"] = "#E4EEF7",
			["seam"] = "#F6FAFF",
			["peak"] = 0.9,
			["rest"] = 0.55,
			["flash"] = 0.8,
			["leak"] = 0
		},
		["gilded"] = {
			["color"] = "#FFCF4D",
			["seam"] = "#FFF5CC",
			["peak"] = 1,
			["rest"] = 0.62,
			["flash"] = 1,
			["leak"] = 0
		},
		["construct"] = {
			["color"] = "#FF6A5C",
			["seam"] = "#FF8E82",
			["peak"] = 0.7,
			["rest"] = 0.4,
			["flash"] = 0.55,
			["leak"] = 0
		},
		["crate"] = {
			["color"] = "#6A46FF",
			["seam"] = "#6A46FF",
			["peak"] = 1,
			["rest"] = 0.72,
			["flash"] = 1,
			["leak"] = 0.4,
			["core"] = "#C9BCFF"
		}
	},
	["lining"] = {
		["shut"] = "#7A58DA",
		["lit"] = "#6A46FF"
	},
	["glows"] = {
		["iron"] = {
			["color"] = "#C9D6E2",
			["alpha"] = 0.86
		},
		["gilded"] = {
			["color"] = "#FFC94A",
			["alpha"] = 0.72
		},
		["construct"] = {
			["color"] = "#FF5B4F",
			["alpha"] = 0.88
		},
		["crate"] = {
			["color"] = "#7F5CFF",
			["alpha"] = 0.5,
			["core"] = "#E4DCFF"
		}
	},
	["rays"] = {
		{
			["a"] = -34,
			["l"] = 0.62,
			["x"] = -0.5,
			["z"] = 0.2
		},
		{
			["a"] = -21,
			["l"] = 0.84,
			["x"] = -0.3,
			["z"] = -0.15
		},
		{
			["a"] = -9,
			["l"] = 1,
			["x"] = -0.1,
			["z"] = 0.1
		},
		{
			["a"] = 9,
			["l"] = 0.94,
			["x"] = 0.12,
			["z"] = -0.12
		},
		{
			["a"] = 21,
			["l"] = 0.8,
			["x"] = 0.32,
			["z"] = 0.15
		},
		{
			["a"] = 34,
			["l"] = 0.6,
			["x"] = 0.52,
			["z"] = -0.2
		}
	},
	["rayW"] = { 0.12, 0.58 },
	["rayAlpha"] = { 0.2, 0.5, 0.8 },
	["view"] = {
		["fov"] = 26,
		["fill"] = 0.84,
		["elev"] = 23,
		["side"] = 0.62,
		["ambient"] = "#A4A2AC",
		["light"] = "#FFF8EC",
		["direction"] = nil,
		["direction"] = { -0.55, -1, 0.75 }
	},
	["animated"] = {
		["High"] = 2,
		["Mid"] = 2,
		["Low"] = 1,
		["Potato"] = 0
	}
}
v7.model = v8
v7.rise = {
	["riseS"] = 0.55,
	["glowS"] = 0.8,
	["ring"] = 1.9
}
local v9 = {
	["words"] = nil,
	["big"] = nil,
	["row"] = nil,
	["key"] = nil,
	["motion"] = nil,
	["waitS"] = 12,
	["endCutoffS"] = 6,
	["target"] = 56,
	["targetPt"] = 44,
	["targetMax"] = 96,
	["chatPad"] = 6,
	["chatPollS"] = 0.25,
	["words"] = {
		["open"] = "TAP TO OPEN",
		["wait"] = "ONE MOMENT",
		["team"] = "WHEN YOUR TEAM IS OUT",
		["opened"] = "OPENED",
		["kept"] = "OPEN IT LATER",
		["late"] = "OPEN IT IN THE LOBBY",
		["key"] = "OPEN CRATE"
	},
	["big"] = {
		["iconShort"] = 150,
		["iconTall"] = 200,
		["nameSize"] = nil,
		["hintSize"] = nil,
		["gap"] = nil,
		["nameSize"] = { 20, 24 },
		["hintSize"] = { 16, 18 },
		["gap"] = { 4, 6 }
	},
	["row"] = {
		["icon"] = 68
	},
	["key"] = {
		["height"] = 56,
		["icon"] = 44,
		["textSize"] = 18
	},
	["motion"] = {
		["dropFrom"] = 40,
		["dropS"] = 0.3,
		["bounce"] = 1.15,
		["bobAmp"] = 4,
		["bobS"] = 2,
		["glowLow"] = 0.35,
		["glowHigh"] = 0.6,
		["glowS"] = 1.6,
		["wiggleEveryS"] = 3,
		["wiggleDeg"] = 4,
		["wiggleS"] = 0.4,
		["fade"] = 0.45
	}
}
v7.tile = v9
local v10 = {
	["titleSize"] = 26,
	["titleMin"] = 20,
	["subSize"] = 15,
	["hintSize"] = 15,
	["tapOpen"] = {
		["size"] = 24,
		["h"] = 32,
		["gap"] = 6
	},
	["pulse"] = {
		["amp"] = 0.06,
		["periodS"] = 1.1
	},
	["head"] = 52,
	["hint"] = 24,
	["gap"] = 10,
	["addressGap"] = 8,
	["corner"] = {
		["w"] = 88,
		["h"] = 40,
		["text"] = 16,
		["target"] = 56
	},
	["keys"] = {
		["h"] = 56,
		["w"] = 176,
		["gap"] = 12,
		["text"] = 18
	},
	["chest"] = {
		["size"] = 168,
		["min"] = 72,
		["tight"] = 40,
		["readyShare"] = 0.85,
		["deal"] = 130,
		["dealShare"] = 0.45,
		["mouth"] = 0.3,
		["view"] = nil,
		["view"] = {
			["overscan"] = 1.7,
			["lift"] = 0.25,
			["holdHz"] = 20
		}
	},
	["badge"] = {
		["size"] = 34,
		["text"] = 18
	},
	["card"] = {
		["w"] = 176,
		["h"] = 252,
		["grow"] = 1.45,
		["min"] = 104,
		["text"] = 15,
		["name"] = 20,
		["count"] = 34,
		["countMin"] = 22,
		["bar"] = 10,
		["pill"] = nil,
		["stamp"] = 34,
		["stampW"] = 1.4,
		["pill"] = {
			["w"] = 54,
			["h"] = 26
		}
	},
	["summary"] = {
		["w"] = 132,
		["h"] = 188,
		["min"] = 96,
		["grow"] = 1.6,
		["gap"] = 12,
		["name"] = 16,
		["count"] = 24,
		["bar"] = 8,
		["staggerS"] = 0.04
	},
	["mini"] = {
		["w"] = 36,
		["h"] = 50
	},
	["dropS"] = 0.35,
	["flyS"] = 0.4,
	["landS"] = 0.12,
	["bob"] = {
		["units"] = 3,
		["periodS"] = 1.6
	},
	["wind"] = {
		["worn"] = 0.8,
		["iron"] = 0.9,
		["gilded"] = 1,
		["construct"] = 1.1,
		["crate"] = 1.4,
		["momentS"] = 2.5
	},
	["shake"] = {
		["degrees"] = 9,
		["studs"] = 5,
		["hz"] = 18,
		["pulseS"] = 0.45,
		["pitch"] = nil,
		["lid"] = 0.15,
		["pitch"] = { 1, 1.15 }
	},
	["burstS"] = 0.45,
	["jumpS"] = 0.08,
	["bloom"] = {
		["discs"] = 6,
		["from"] = 0.5,
		["to"] = 1.4,
		["alpha"] = 0.72,
		["bloomS"] = 0.55
	},
	["burstLook"] = {
		["crate"] = {
			["color"] = "#7F5CFF"
		},
		["construct"] = {
			["alpha"] = 0.8,
			["rays"] = 10,
			["sparks"] = 12
		}
	},
	["rays"] = 14,
	["rayW"] = { 30, 10 },
	["rayReach"] = { 0.9, 2.6 },
	["ringW"] = 12,
	["sparks"] = 18,
	["sparkSize"] = { 8, 16 },
	["sparkReach"] = { 1.1, 2.4 },
	["sparkFall"] = 70
}
local v11 = {
	["riseS"] = 0.22,
	["hold"] = nil,
	["beams"] = 8,
	["beamSpin"] = 40,
	["epicRays"] = 6,
	["beam"] = nil,
	["epicBeam"] = nil,
	["hold"] = {
		["COMMON"] = 0,
		["RARE"] = 0.25,
		["EPIC"] = 0.6,
		["LEGENDARY"] = 1.25,
		["LIMITED"] = 1.6
	},
	["beam"] = {
		["w"] = 22,
		["reach"] = nil,
		["alpha"] = nil,
		["reach"] = { 1.05, 1.75 },
		["alpha"] = { 0.45, 0.1 }
	},
	["epicBeam"] = {
		["w"] = 14,
		["reach"] = nil,
		["alpha"] = nil,
		["reach"] = { 0.8, 1.2 },
		["alpha"] = { 0.55, 0.3 }
	}
}
v10.emerge = v11
v10.flipS = 0.24
v10.popS = 0.15
v10.count = {
	["baseS"] = 0.25,
	["perCardS"] = 0.035,
	["minS"] = 0.3,
	["maxS"] = 0.9,
	["ease"] = 1.4
}
v10.pour = {
	["min"] = 20,
	["baseS"] = 0.9,
	["perDoubleS"] = 0.65,
	["maxS"] = 3.2,
	["ease"] = 1.4,
	["perS"] = 60,
	["most"] = 180,
	["live"] = 64,
	["flightS"] = 0.5,
	["arc"] = 70,
	["spread"] = 52,
	["fadeS"] = 0.1
}
v10.counter = {
	["size"] = 64,
	["min"] = 40,
	["pop"] = 1.3,
	["popS"] = 0.12,
	["fadeS"] = 0.45
}
v10.pile = {
	["most"] = 12,
	["step"] = 2.6,
	["drop"] = 2.2,
	["turn0"] = 1.5,
	["turn"] = 1.5
}
v10.shower = {
	["n"] = 24,
	["s"] = 0.7,
	["reach"] = nil,
	["fall"] = 50,
	["spin"] = 90,
	["spinStep"] = 25,
	["reach"] = { 0.55, 1.2 }
}
v10.moment = {
	["most"] = 3,
	["swell"] = 0.14,
	["discs"] = 5,
	["reach"] = 1.9,
	["fxS"] = 0.7,
	["rays"] = 10,
	["rayW"] = 18,
	["unlockS"] = 2.2,
	["levelS"] = 1.3,
	["nextS"] = 1.2,
	["maxS"] = 1.6,
	["capS"] = 4.5,
	["lockS"] = nil,
	["emptyAt"] = 0.6,
	["turnS"] = 0.22,
	["slamS"] = 0.18,
	["lockS"] = {
		["unlock"] = 1,
		["level"] = 0.6
	}
}
v10.tick = {
	["cooldownS"] = 0.04
}
v10.leaveS = 0.18
v10.restLockS = 0.25
v10.idleHintS = 1
v10.summaryS = 0.35
v10.closeLockS = 0.4
v10.light = {
	["holdScale"] = 0.6,
	["live"] = 10,
	["perS"] = 12
}
v10.plain = {
	["momentS"] = 0.25
}
v10.dim = 0
v10.darkDim = 0
v7.reveal = v10
local v12 = {
	["key"] = {
		["w"] = 72,
		["h"] = 32,
		["text"] = 15,
		["alpha"] = 0.35,
		["stroke"] = 1.5,
		["target"] = 56
	},
	["sheet"] = {
		["w"] = 560,
		["head"] = 36,
		["heads"] = 22,
		["row"] = 32,
		["note"] = 22,
		["pad"] = 10,
		["tight"] = nil,
		["scroll"] = nil,
		["emblem"] = 24,
		["title"] = 18,
		["name"] = 16,
		["text"] = 15,
		["minPx"] = 12,
		["rareBelow"] = 0.1,
		["tight"] = {
			["head"] = 34,
			["heads"] = 18,
			["row"] = 25,
			["note"] = 20
		},
		["scroll"] = {
			["bar"] = 5,
			["alpha"] = 0.3,
			["cue"] = 22,
			["least"] = 3
		}
	},
	["words"] = {
		["title"] = "ODDS \194\183 {NAME}",
		["crate"] = "ODDS \194\183 {NAME} \194\183 {N}+ CARDS",
		["class"] = "CLASS",
		["chance"] = "CHANCE",
		["avg"] = "AVG CARDS",
		["all"] = "100%",
		["pct"] = "{P}%",
		["rare"] = "1 IN {N}",
		["sure"] = "SURE",
		["max"] = "MAX LEVEL",
		["about"] = "~{N}",
		["pity"] = "BY YOUR {ORD} CHEST, A LEGENDARY CLASS IS YOURS",
		["rarity"] = "RARITY",
		["fresh"] = "A NEW CLASS: {P}",
		["owned"] = "CLASSES YOU OWN ARE {N}X AS LIKELY",
		["limitedFirst"] = "{NAME}: CERTAIN BY YOUR {ORD} CHEST \194\183 {WHEN}",
		["limitedNext"] = "{NAME}: CERTAIN IN THIS CHEST \194\183 {WHEN}",
		["limitedOwned"] = "{NAME}: MORE CARDS IN CARD CHESTS \194\183 {WHEN}",
		["limitedElse"] = "{NAME}: ONLY IN CARD CHESTS \194\183 {WHEN}",
		["leaves"] = "LEAVES IN {LEFT}",
		["untilDate"] = "UNTIL {DATE}",
		["yours"] = "YOURS: {CLASSES}",
		["newOnes"] = "NEW: {CLASSES}",
		["range"] = "{A}-{B}"
	}
}
v7.odds = v12
v7.lobby = {
	["gap"] = 12,
	["icon"] = 30,
	["textSize"] = 18,
	["offerDelayS"] = 2.5
}
v7.words = {
	["open"] = "OPEN",
	["opened"] = "OPENED",
	["wait"] = "ONE MOMENT",
	["lobby"] = "OPEN IT IN THE LOBBY",
	["done"] = "DONE",
	["later"] = "LATER",
	["next"] = "OPEN NEXT \194\183 {N} LEFT",
	["nextOne"] = "OPEN NEXT",
	["first"] = "YOUR FIRST CRATE",
	["tapOpen"] = "TAP TO OPEN",
	["unlocked"] = "UNLOCKED",
	["toUnlock"] = "{H} / {N}",
	["toLevel"] = "{H} / {N}",
	["top"] = "MAX LEVEL",
	["count"] = "x{N}",
	["chests"] = "CRATES",
	["waitingMany"] = "{N} CRATES WAITING",
	["earned"] = "{NAME} EARNED",
	["openIt"] = "OPEN IT AFTER THE MATCH",
	["tap"] = "TAP",
	["skip"] = "SKIP",
	["oddsKey"] = "ODDS",
	["levelUp"] = "LEVEL UP",
	["level"] = "LV {L}",
	["total"] = "{N} CARDS",
	["ribbonNew"] = "NEW",
	["ribbonUp"] = "+{N} LV",
	["ribbonNewUp"] = "NEW \194\183 +{N} LV",
	["newClass"] = "NEW CLASS",
	["levelTo"] = "LEVEL {L}",
	["more"] = "+{N}"
}
v7.reasons = {
	["Gone"] = "ALREADY OPENED",
	["NotCards"] = "NO CRATES ON THIS ACCOUNT",
	["Offline"] = "YOUR RECORD IS UNAVAILABLE \194\183 TRY AGAIN SOON",
	["NotReady"] = "ONE MOMENT",
	["TooFast"] = "ONE MOMENT",
	["Busy"] = "FINISH YOUR PURCHASE FIRST",
	["BadRequest"] = "SOMETHING WENT WRONG",
	["Error"] = "SOMETHING WENT WRONG",
	["Late"] = "ONE MOMENT",
	["LateLobby"] = "TRY AGAIN SOON",
	["Locked"] = "YOUR CRATE IS KEPT \194\183 OPEN IT LATER"
}
v7.askAgain = {
	["waitS"] = 0.5,
	["tries"] = 3
}
v7.sounds = {
	["rise"] = "ChestRise",
	["bump"] = "ChestBump",
	["land"] = "ChestLand",
	["knock"] = "ChestKnock",
	["knockStep"] = 1.06,
	["shake"] = "ChestShake",
	["burst"] = "ChestBurst",
	["bursts"] = nil,
	["deal"] = "CardDeal",
	["build"] = "CardBuildUp",
	["buildS"] = 1.25,
	["buildStopS"] = 0.15,
	["rarity"] = nil,
	["rarityPitch"] = nil,
	["count"] = nil,
	["fill"] = "CardFill",
	["unlock"] = "CardUnlock",
	["levelUp"] = "CardLevelUp",
	["levelUpBig"] = "CardLevelUpBig",
	["levelStep"] = 1,
	["summary"] = "ChestSummary",
	["duck"] = "opening",
	["lobby"] = nil,
	["bursts"] = {
		["worn"] = "ChestBurst",
		["iron"] = "ChestBurst",
		["gilded"] = "ChestBurstBig",
		["construct"] = "ChestBurstBig",
		["crate"] = "CrateBurst"
	},
	["rarity"] = {
		["COMMON"] = "CardCommon",
		["RARE"] = "CardRare",
		["EPIC"] = "CardEpic",
		["LEGENDARY"] = "CardLegendary",
		["LIMITED"] = "CardLegendary"
	},
	["rarityPitch"] = {
		["LIMITED"] = 1.122462048309373
	},
	["count"] = {
		["name"] = "CardCount",
		["endName"] = "CardCountEnd",
		["bigName"] = "CardCountBig",
		["bigAt"] = 50,
		["steps"] = 7,
		["stepsBig"] = 12,
		["hz"] = 18,
		["hzLight"] = 10,
		["base"] = 0.35,
		["perDecade"] = 0.55,
		["minS"] = 0.4,
		["maxS"] = 2.2
	},
	["lobby"] = {
		["burst"] = "LobbyChestBurst",
		["crate"] = "LobbyCrateBurst",
		["legendary"] = "LobbyCardLegendary",
		["hum"] = "CrateHum",
		["shine"] = "CrateShine"
	}
}
v5.chest = v7
v1.ui = v5
local v13 = {
	["tiers"] = 3,
	["top"] = 3,
	["firstTop"] = 1,
	["poorInRow"] = 2,
	["seedWon"] = 3,
	["debutKills"] = 5,
	["debutTier"] = 3,
	["computerStart"] = 2,
	["startTest"] = nil,
	["podTest"] = nil,
	["saveDelayS"] = 3,
	["retryS"] = 20,
	["retries"] = 3,
	["ui"] = nil,
	["startTest"] = {
		["key"] = "computerStartRookie",
		["rookie"] = 1,
		["retryS"] = 2,
		["waitS"] = 4,
		["pollS"] = 0.1,
		["dev"] = "DevStartRookie"
	},
	["podTest"] = {
		["key"] = "newStartPods",
		["tier"] = 0,
		["retryS"] = 2,
		["waitS"] = 4,
		["pollS"] = 0.1,
		["dev"] = "DevStartPods",
		["ladder"] = nil,
		["ladder"] = {
			{
				["kills"] = 5,
				["tier"] = 3
			},
			{
				["kills"] = 3,
				["tier"] = 2
			},
			{
				["kills"] = 0,
				["tier"] = 1
			}
		}
	},
	["ui"] = {
		["showChip"] = false,
		["showLine"] = false,
		["chip"] = nil,
		["chipSize"] = nil,
		["up"] = "PROMOTED TO TIER %d",
		["down"] = "DEMOTED TO TIER %d",
		["lineS"] = 6,
		["chip"] = { "TIER 1", "TIER 2", "TIER 3" },
		["chipSize"] = {
			["width"] = 70,
			["height"] = 20,
			["textSize"] = 14,
			["inset"] = 8
		}
	}
}
v1.brackets = v13
return v1