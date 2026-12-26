require("../Types/Roles")
local v1 = {
	{
		["item"] = "bread",
		["count"] = 1
	}
}
local v2 = {
	{
		["item"] = "bread",
		["count"] = 2
	}
}
local v3 = {
	{
		["item"] = "bread",
		["count"] = 2
	},
	{
		["item"] = "apple",
		["count"] = 2
	}
}
local v4 = {
	["bush"] = true,
	["tree"] = false,
	["cap"] = 12
}
local v5 = {
	["bush"] = true,
	["tree"] = true,
	["cap"] = 15
}
local function v7(p6) -- name: bowAndArrows
	return {
		{
			["item"] = "shortbow",
			["count"] = 1
		},
		{
			["item"] = "arrow",
			["count"] = nil,
			["count"] = p6
		}
	}
end
local v8 = {
	["arrow"] = 1.75,
	["barbed_arrow"] = 1.75,
	["fire_arrow"] = 1.75,
	["dart"] = 1.75,
	["venom_dart"] = 1.75
}
local v9 = {
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +2% \194\183 FAR SHOTS X1.14",
		["perks"] = {
			["bowMult"] = 1.02,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.14
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 8
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +3% \194\183 FAR SHOTS X1.15",
		["perks"] = {
			["bowMult"] = 1.03,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.15
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 8
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +4% \194\183 FAR SHOTS X1.16",
		["perks"] = {
			["bowMult"] = 1.04,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.16
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 8
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +5% \194\183 FAR SHOTS X1.17",
		["perks"] = {
			["bowMult"] = 1.05,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.17
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 8
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +6% \194\183 FAR SHOTS X1.19",
		["perks"] = {
			["bowMult"] = 1.06,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.19
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 8
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +6% \194\183 FAR SHOTS X1.20",
		["unlock"] = "PRONE",
		["perks"] = {
			["bowMult"] = 1.06,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.2
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 8
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +7% \194\183 FAR SHOTS X1.21",
		["perks"] = {
			["bowMult"] = 1.07,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.21
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 10
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +8% \194\183 FAR SHOTS X1.21",
		["perks"] = {
			["bowMult"] = 1.08,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.21
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 12
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +9% \194\183 FAR SHOTS X1.22",
		["perks"] = {
			["bowMult"] = 1.09,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.22
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 12
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +9% \194\183 FAR SHOTS X1.23",
		["perks"] = {
			["bowMult"] = 1.09,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.23
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 12
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +11% \194\183 FAR SHOTS X1.24",
		["perks"] = {
			["bowMult"] = 1.11,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.24
			}
		},
		["start"] = {
			{
				["item"] = "arrow",
				["count"] = 12
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +12% \194\183 FAR SHOTS X1.24",
		["unlock"] = "SHORTBOW",
		["perks"] = {
			["bowMult"] = 1.12,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.24
			}
		},
		["start"] = v7(12)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +13% \194\183 FAR SHOTS X1.26",
		["perks"] = {
			["bowMult"] = 1.13,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.26
			}
		},
		["start"] = v7(14)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +14% \194\183 FAR SHOTS X1.27",
		["perks"] = {
			["bowMult"] = 1.14,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.27
			}
		},
		["start"] = v7(16)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +15% \194\183 FAR SHOTS X1.28",
		["perks"] = {
			["bowMult"] = 1.15,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.28
			}
		},
		["start"] = v7(16)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +15% \194\183 FAR SHOTS X1.29",
		["perks"] = {
			["bowMult"] = 1.15,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.29
			}
		},
		["start"] = v7(16)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +16% \194\183 FAR SHOTS X1.30",
		["perks"] = {
			["bowMult"] = 1.16,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.3
			}
		},
		["start"] = v7(16)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +17% \194\183 FAR SHOTS X1.30",
		["unlock"] = "MARK",
		["perks"] = {
			["bowMult"] = 1.17,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["mark"] = 12,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.3
			}
		},
		["start"] = v7(16)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +19% \194\183 FAR SHOTS X1.33",
		["perks"] = {
			["bowMult"] = 1.19,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["mark"] = 12,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.33
			}
		},
		["start"] = v7(20)
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BOW DAMAGE +20% \194\183 FAR SHOTS X1.35",
		["perks"] = {
			["bowMult"] = 1.2,
			["bowRange"] = nil,
			["falcon"] = 0.35,
			["prone"] = true,
			["mark"] = 12,
			["bowRange"] = {
				["from"] = 20,
				["to"] = 100,
				["mult"] = 1.35
			}
		},
		["start"] = v7(24)
	}
}
local v10 = {
	{
		["item"] = "stone_dagger",
		["count"] = 1
	}
}
local v11 = {
	{
		["item"] = "iron_dagger",
		["count"] = 1
	}
}
local v12 = {
	["perS"] = 3,
	["seconds"] = 4
}
local v13 = {
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 16 \194\183 DAGGERS +2% \194\183 BEHIND X1.56",
		["perks"] = {
			["daggerMult"] = 1.02,
			["backstab"] = 1.56,
			["execute"] = 16
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 17 \194\183 DAGGERS +2% \194\183 BEHIND X1.58",
		["perks"] = {
			["daggerMult"] = 1.02,
			["backstab"] = 1.58,
			["execute"] = 17
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 18 \194\183 DAGGERS +3% \194\183 BEHIND X1.60",
		["perks"] = {
			["daggerMult"] = 1.03,
			["backstab"] = 1.6,
			["execute"] = 18
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 19 \194\183 DAGGERS +3% \194\183 BEHIND X1.62",
		["perks"] = {
			["daggerMult"] = 1.03,
			["backstab"] = 1.62,
			["execute"] = 19
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 20 \194\183 DAGGERS +3% \194\183 BEHIND X1.64",
		["perks"] = {
			["daggerMult"] = 1.03,
			["backstab"] = 1.64,
			["execute"] = 20
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 21 \194\183 DAGGERS +3% \194\183 BEHIND X1.65",
		["unlock"] = "STONE DAGGER",
		["perks"] = {
			["daggerMult"] = 1.03,
			["backstab"] = 1.65,
			["execute"] = 21
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 22 \194\183 DAGGERS +4% \194\183 BEHIND X1.68",
		["perks"] = {
			["daggerMult"] = 1.04,
			["backstab"] = 1.68,
			["execute"] = 22
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 23 \194\183 DAGGERS +4% \194\183 BEHIND X1.70",
		["perks"] = {
			["daggerMult"] = 1.04,
			["backstab"] = 1.7,
			["execute"] = 23
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 24 \194\183 DAGGERS +5% \194\183 BEHIND X1.72",
		["perks"] = {
			["daggerMult"] = 1.05,
			["backstab"] = 1.72,
			["execute"] = 24
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 25 \194\183 DAGGERS +5% \194\183 BEHIND X1.73",
		["perks"] = {
			["daggerMult"] = 1.05,
			["backstab"] = 1.73,
			["execute"] = 25
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 26 \194\183 DAGGERS +6% \194\183 BEHIND X1.75",
		["perks"] = {
			["daggerMult"] = 1.06,
			["backstab"] = 1.75,
			["execute"] = 26
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 27 \194\183 DAGGERS +6% \194\183 BEHIND X1.77",
		["unlock"] = "BLEED",
		["perks"] = {
			["daggerMult"] = 1.06,
			["backstab"] = 1.77,
			["bleed"] = nil,
			["execute"] = 27,
			["bleed"] = v12
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 28 \194\183 DAGGERS +7% \194\183 BEHIND X1.79",
		["perks"] = {
			["daggerMult"] = 1.07,
			["backstab"] = 1.79,
			["bleed"] = nil,
			["execute"] = 28,
			["bleed"] = v12
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 29 \194\183 DAGGERS +7% \194\183 BEHIND X1.80",
		["perks"] = {
			["daggerMult"] = 1.07,
			["backstab"] = 1.8,
			["bleed"] = nil,
			["execute"] = 29,
			["bleed"] = v12
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 30 \194\183 DAGGERS +8% \194\183 BEHIND X1.83",
		["perks"] = {
			["daggerMult"] = 1.08,
			["backstab"] = 1.83,
			["bleed"] = nil,
			["execute"] = 30,
			["bleed"] = v12
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 31 \194\183 DAGGERS +8% \194\183 BEHIND X1.85",
		["perks"] = {
			["daggerMult"] = 1.08,
			["backstab"] = 1.85,
			["bleed"] = nil,
			["execute"] = 31,
			["bleed"] = v12
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 32 \194\183 DAGGERS +9% \194\183 BEHIND X1.87",
		["perks"] = {
			["daggerMult"] = 1.09,
			["backstab"] = 1.87,
			["bleed"] = nil,
			["execute"] = 32,
			["bleed"] = v12
		},
		["start"] = v10
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 33 \194\183 DAGGERS +9% \194\183 BEHIND X1.88",
		["unlock"] = "IRON DAGGER",
		["perks"] = {
			["daggerMult"] = 1.09,
			["backstab"] = 1.88,
			["bleed"] = nil,
			["execute"] = 33,
			["bleed"] = v12
		},
		["start"] = v11
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 34 \194\183 DAGGERS +10% \194\183 BEHIND X1.90",
		["perks"] = {
			["daggerMult"] = 1.1,
			["backstab"] = 1.9,
			["bleed"] = nil,
			["execute"] = 34,
			["bleed"] = {
				["perS"] = 3.4,
				["seconds"] = 4
			}
		},
		["start"] = v11
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "EXECUTE 35 \194\183 DAGGERS +10% \194\183 BEHIND X1.92",
		["perks"] = {
			["daggerMult"] = 1.1,
			["backstab"] = 1.92,
			["bleed"] = nil,
			["execute"] = 35,
			["bleed"] = {
				["perS"] = 3.8,
				["seconds"] = 4
			}
		},
		["start"] = v11
	}
}
local v14 = {
	["mult"] = 1.29,
	["seconds"] = 3
}
local v15 = {
	{
		["item"] = "leather_tunic",
		["count"] = 1
	}
}
local v16 = {
	{
		["item"] = "leather_tunic",
		["count"] = 1
	},
	{
		["item"] = "leather_cap",
		["count"] = 1
	}
}
local function v21(p17) -- name: takenText
	local v18 = (1 - p17) * 1000 + 0.5
	local v19 = math.floor(v18) / 10
	local v20
	if v19 == math.floor(v19) then
		v20 = string.format("%d", v19)
	else
		v20 = string.format("%.1f", v19)
	end
	return ("DAMAGE TAKEN -%*%%"):format(v20)
end
local v22 = {}
local v23 = {
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +14%",
		["perks"] = {
			["foodMult"] = 1.14
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +18%",
		["perks"] = {
			["foodMult"] = 1.18
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +22%",
		["perks"] = {
			["foodMult"] = 1.22
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +26%",
		["perks"] = {
			["foodMult"] = 1.26
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +30%",
		["perks"] = {
			["foodMult"] = 1.3
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +33%",
		["unlock"] = "GOLDEN APPLE",
		["perks"] = {
			["foodMult"] = 1.33,
			["goldenApple"] = true
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +37%",
		["perks"] = {
			["foodMult"] = 1.37,
			["goldenApple"] = true
		},
		["start"] = v1
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +41%",
		["perks"] = {
			["foodMult"] = 1.41,
			["goldenApple"] = true
		},
		["start"] = v2
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +45%",
		["perks"] = {
			["foodMult"] = 1.45,
			["goldenApple"] = true
		},
		["start"] = v2
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +48%",
		["perks"] = {
			["foodMult"] = 1.48,
			["goldenApple"] = true
		},
		["start"] = v2
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +52%",
		["perks"] = {
			["foodMult"] = 1.52,
			["goldenApple"] = true
		},
		["start"] = v2
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +56%",
		["unlock"] = "FORAGE BUSHES",
		["perks"] = {
			["foodMult"] = 1.56,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v4
		},
		["start"] = v2
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +60%",
		["perks"] = {
			["foodMult"] = 1.6,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v4
		},
		["start"] = {
			{
				["item"] = "bread",
				["count"] = 2
			},
			{
				["item"] = "apple",
				["count"] = 1
			}
		}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +63%",
		["perks"] = {
			["foodMult"] = 1.63,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v4
		},
		["start"] = v3
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +67%",
		["perks"] = {
			["foodMult"] = 1.67,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v4
		},
		["start"] = v3
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +71%",
		["perks"] = {
			["foodMult"] = 1.71,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v4
		},
		["start"] = v3
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +75%",
		["perks"] = {
			["foodMult"] = 1.75,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v4
		},
		["start"] = v3
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +78%",
		["unlock"] = "FORAGE TREES",
		["perks"] = {
			["foodMult"] = 1.78,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v5
		},
		["start"] = v3
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +86%",
		["perks"] = {
			["foodMult"] = 1.86,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v5
		},
		["start"] = v3
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "FOOD HEALS +93%",
		["perks"] = {
			["foodMult"] = 1.93,
			["goldenApple"] = true,
			["forage"] = nil,
			["forage"] = v5
		},
		["start"] = v3
	}
}
local v24 = {
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +6% A KILL \194\183 UP TO +15%",
		["perks"] = {
			["sharp"] = {
				["perKill"] = 0.06,
				["max"] = 2.5,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +6% A KILL \194\183 UP TO +18%",
		["perks"] = {
			["sharp"] = {
				["perKill"] = 0.06,
				["max"] = 3,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +6% A KILL \194\183 UP TO +21%",
		["perks"] = {
			["sharp"] = {
				["perKill"] = 0.06,
				["max"] = 3.5,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +6% A KILL \194\183 UP TO +24%",
		["perks"] = {
			["sharp"] = {
				["perKill"] = 0.06,
				["max"] = 4,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +6% A KILL \194\183 UP TO +24%",
		["unlock"] = "BLOODED",
		["more"] = "A KILL HEALS 8",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 8,
			["sharp"] = {
				["perKill"] = 0.06,
				["max"] = 4,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +6% A KILL \194\183 UP TO +24%",
		["more"] = "A KILL HEALS 15",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.06,
				["max"] = 4,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +7% A KILL \194\183 UP TO +28%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.07,
				["max"] = 4,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +8% A KILL \194\183 UP TO +32%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.08,
				["max"] = 4,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +8% A KILL \194\183 UP TO +36%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.08,
				["max"] = 4.5,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +8% A KILL \194\183 UP TO +40%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.08,
				["max"] = 5,
				["start"] = 0
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +8% A KILL \194\183 UP TO +40%",
		["unlock"] = "HONED",
		["more"] = "+4% FROM THE LID",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.08,
				["max"] = 5,
				["start"] = 0.5
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +8% A KILL \194\183 UP TO +40%",
		["more"] = "START WITH 1 SHARP",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.08,
				["max"] = 5,
				["start"] = 1
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +8.5% A KILL \194\183 UP TO +42.5%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.085,
				["max"] = 5,
				["start"] = 1
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +45%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 15,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 5,
				["start"] = 1
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +49.5%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 19,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 5.5,
				["start"] = 1
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +54%",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 23,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 6,
				["start"] = 1
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +54%",
		["unlock"] = "RELENTLESS",
		["more"] = "A KILL: +29% SPEED FOR 1.5S",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 23,
			["killHaste"] = nil,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 6,
				["start"] = 1
			},
			["killHaste"] = {
				["mult"] = 1.29,
				["seconds"] = 1.5
			}
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +54%",
		["more"] = "A KILL: +29% SPEED FOR 3S",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 23,
			["killHaste"] = nil,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 6,
				["start"] = 1
			},
			["killHaste"] = v14
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +54%",
		["unlock"] = "THE WAR BLADE",
		["more"] = "IN YOUR CHESTS \194\183 1 IN 3.4K",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 23,
			["killHaste"] = nil,
			["warBlade"] = true,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 6,
				["start"] = 1
			},
			["killHaste"] = v14
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "BLADES +9% A KILL \194\183 UP TO +54%",
		["more"] = "IN YOUR CHESTS \194\183 1 IN 1.7K",
		["perks"] = {
			["sharp"] = nil,
			["killHeal"] = 23,
			["killHaste"] = nil,
			["warBlade"] = true,
			["sharp"] = {
				["perKill"] = 0.09,
				["max"] = 6,
				["start"] = 1
			},
			["killHaste"] = v14
		},
		["start"] = {}
	}
}
local v25 = {
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.02 \194\183 EXTRA CARD 9%",
		["perks"] = {
			["luckMult"] = 1.02,
			["extraCard"] = 0.09
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.03 \194\183 EXTRA CARD 12%",
		["perks"] = {
			["luckMult"] = 1.03,
			["extraCard"] = 0.12
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.04 \194\183 EXTRA CARD 15%",
		["perks"] = {
			["luckMult"] = 1.04,
			["extraCard"] = 0.15
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.05 \194\183 EXTRA CARD 18%",
		["perks"] = {
			["luckMult"] = 1.05,
			["extraCard"] = 0.18
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.07 \194\183 EXTRA CARD 22%",
		["perks"] = {
			["luckMult"] = 1.07,
			["extraCard"] = 0.22
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.08 \194\183 EXTRA CARD 26%",
		["unlock"] = "KEEN EARS",
		["perks"] = {
			["luckMult"] = 1.08,
			["extraCard"] = 0.26,
			["keenEars"] = 2.5
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.09 \194\183 EXTRA CARD 29%",
		["perks"] = {
			["luckMult"] = 1.09,
			["extraCard"] = 0.29,
			["keenEars"] = 2.5
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.09 \194\183 EXTRA CARD 32%",
		["perks"] = {
			["luckMult"] = 1.09,
			["extraCard"] = 0.32,
			["keenEars"] = 2.5
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.11 \194\183 EXTRA CARD 36%",
		["perks"] = {
			["luckMult"] = 1.11,
			["extraCard"] = 0.36,
			["keenEars"] = 2.5
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.12 \194\183 EXTRA CARD 39%",
		["perks"] = {
			["luckMult"] = 1.12,
			["extraCard"] = 0.39,
			["keenEars"] = 2.5
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.13 \194\183 EXTRA CARD 42%",
		["perks"] = {
			["luckMult"] = 1.13,
			["extraCard"] = 0.42,
			["keenEars"] = 2.5
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.14 \194\183 EXTRA CARD 45%",
		["unlock"] = "FULL QUIVERS",
		["perks"] = {
			["luckMult"] = 1.14,
			["extraCard"] = 0.45,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.16 \194\183 EXTRA CARD 49%",
		["perks"] = {
			["luckMult"] = 1.16,
			["extraCard"] = 0.49,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.17 \194\183 EXTRA CARD 53%",
		["perks"] = {
			["luckMult"] = 1.17,
			["extraCard"] = 0.53,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.18 \194\183 EXTRA CARD 56%",
		["perks"] = {
			["luckMult"] = 1.18,
			["extraCard"] = 0.56,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.18 \194\183 EXTRA CARD 59%",
		["perks"] = {
			["luckMult"] = 1.18,
			["extraCard"] = 0.59,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.20 \194\183 EXTRA CARD 61%",
		["perks"] = {
			["luckMult"] = 1.2,
			["extraCard"] = 0.61,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.21 \194\183 EXTRA CARD 63%",
		["unlock"] = "SCAVENGE",
		["perks"] = {
			["luckMult"] = 1.21,
			["extraCard"] = 0.63,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["scavenge"] = 8,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.22 \194\183 EXTRA CARD 66%",
		["perks"] = {
			["luckMult"] = 1.22,
			["extraCard"] = 0.66,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["scavenge"] = 8,
			["counts"] = v8
		},
		["start"] = {}
	},
	{
		["perks"] = nil,
		["start"] = nil,
		["text"] = "CHEST LUCK X1.23 \194\183 EXTRA CARD 68%",
		["perks"] = {
			["luckMult"] = 1.23,
			["extraCard"] = 0.68,
			["keenEars"] = 2.5,
			["counts"] = nil,
			["scavenge"] = 8,
			["counts"] = v8
		},
		["start"] = {}
	}
}
for v26 = 1, 20 do
	local v27 = (1 - (0.04 + (v26 - 2) / 300)) * 1000 + 0.5
	local v28 = math.floor(v27) / 1000
	local v29 = {
		["perks"] = {
			["taken"] = v28,
			["rest"] = v26 >= 18 and 6 or (v26 >= 12 and 8 or nil)
		}
	}
	local v30
	if v26 >= 6 then
		v30 = v16
	else
		v30 = v15
	end
	v29.start = v30
	v29.text = v21(v28)
	v29.unlock = v26 == 6 and "LEATHER CAP" or (v26 == 12 and "SECOND WIND" or (v26 == 18 and "QUICK MEND" or nil))
	v22[v26] = v29
end
local v31 = {}
for v32 = 1, 20 do
	local v33 = 75 + (v32 - 2) * 2.5 + 0.5
	local v34 = math.floor(v33) * 1.5 + 0.5
	local v35 = math.floor(v34)
	local v36 = v32 >= 11 and 6 or 5
	local v37 = {
		["perks"] = {
			["snowman"] = true,
			["snowmanHealth"] = nil,
			["snowmanDamage"] = nil,
			["snowmanChill"] = nil,
			["snowmanMend"] = nil,
			["snowmanRebuild"] = nil,
			["snowmanHealth"] = v35,
			["snowmanDamage"] = v36,
			["snowmanChill"] = v32 >= 6 and 1.6 or nil,
			["snowmanMend"] = v32 >= 12 and 4 or nil,
			["snowmanRebuild"] = v32 >= 18 and 40 or nil
		},
		["start"] = {},
		["text"] = ("SNOWMAN %* HP \194\183 %* DMG"):format(v35, v36),
		["unlock"] = v32 == 6 and "FROSTBITE" or (v32 == 12 and "REFREEZE" or (v32 == 18 and "REBUILD" or nil))
	}
	v31[v32] = v37
end
local v38 = {}
local v39 = {}
local v40 = {}
local v_u_41 = {}
local v42 = {}
local v43 = {}
local v44 = {}
for _, v45 in {
	{
		["id"] = "baker",
		["name"] = "BAKER",
		["line"] = "START FED. FOOD HEALS MORE.",
		["icon"] = "FOOD",
		["art"] = 75163660743605,
		["order"] = 1,
		["coins"] = 3000,
		["levels"] = nil,
		["levels"] = v23
	},
	{
		["id"] = "hunter",
		["name"] = "HUNTER",
		["line"] = "BOWS HIT HARDER. A FALCON STRIKES TOO.",
		["icon"] = "BOW",
		["art"] = 88115880074553,
		["order"] = 2,
		["premium"] = true,
		["robux"] = nil,
		["levels"] = nil,
		["robux"] = {
			["kind"] = "pass",
			["id"] = 2109090617,
			["price"] = 399
		},
		["levels"] = v9
	},
	{
		["id"] = "assassin",
		["name"] = "ASSASSIN",
		["line"] = "EXECUTE THE WEAK. BEHIND, DEEPEST.",
		["icon"] = "DAGGER",
		["art"] = 106414521416658,
		["order"] = 3,
		["premium"] = true,
		["robux"] = nil,
		["levels"] = nil,
		["robux"] = {
			["kind"] = "pass",
			["id"] = 2110531501,
			["price"] = 399
		},
		["levels"] = v13
	},
	{
		["id"] = "fighter",
		["name"] = "FIGHTER",
		["line"] = "EVERY KILL SHARPENS YOUR BLADE.",
		["icon"] = "SWORD",
		["art"] = 104142963615968,
		["order"] = 4,
		["coins"] = 3000,
		["levels"] = nil,
		["levels"] = v24
	},
	{
		["id"] = "scavenger",
		["name"] = "SCAVENGER",
		["line"] = "MORE IN EVERY CHEST. RARER TOO.",
		["icon"] = "STAR",
		["art"] = 79463990821932,
		["order"] = 5,
		["coins"] = 3000,
		["levels"] = nil,
		["levels"] = v25
	},
	{
		["id"] = "tank",
		["name"] = "TANK",
		["line"] = "TAKES LESS DAMAGE. STARTS ARMOURED.",
		["icon"] = "VEST",
		["art"] = 126639934450751,
		["order"] = 6,
		["coins"] = 3000,
		["levels"] = nil,
		["levels"] = v22
	},
	{
		["id"] = "snowman",
		["name"] = "SNOWMAN",
		["line"] = "A SNOWMAN FOLLOWS YOU AND THROWS.",
		["icon"] = "STAR",
		["art"] = 97352603650596,
		["order"] = 7,
		["robux"] = nil,
		["levels"] = nil,
		["botWeight"] = 0,
		["robux"] = {
			["kind"] = "pass",
			["id"] = 2132498686,
			["price"] = 1250
		},
		["levels"] = v31
	}
} do
	local v46 = v38[v45.id] == nil
	local v47 = "duplicate role id " .. v45.id
	assert(v46, v47)
	v38[v45.id] = true
	table.insert(v40, v45)
	if v45.live == false then
		v39[v45.id] = v45
	else
		v_u_41[v45.id] = v45
		table.insert(v42, v45)
	end
end
local function v50(p48, p49) -- name: byOrder
	return p48.order < p49.order
end
table.sort(v42, v50)
table.sort(v40, v50)
for _, v51 in v42 do
	local v52 = v51.id
	table.insert(v43, v52)
end
for _, v53 in v40 do
	local v54 = v53.id
	table.insert(v44, v54)
end
local v_u_60 = {
	["launchedAt"] = 1796436669,
	["flushWaitS"] = 3,
	["service"] = nil,
	["sharpClasses"] = nil,
	["base"] = "baker",
	["startCoins"] = 3000,
	["startLevel"] = 2,
	["bots"] = nil,
	["forage"] = nil,
	["scavenge"] = nil,
	["list"] = nil,
	["byId"] = nil,
	["ids"] = nil,
	["every"] = nil,
	["everyIds"] = nil,
	["staged"] = nil,
	["service"] = {
		["passRetryS"] = nil,
		["priceCacheS"] = 600,
		["priceCheckS"] = 60,
		["settleStepS"] = 0.1,
		["passRetryS"] = { 2, 6, 15 }
	},
	["sharpClasses"] = { "sword", "dagger" },
	["bots"] = {
		["baseWeight"] = 2,
		["weight"] = 1.2,
		["robuxWeight"] = 0.8,
		["minLevel"] = 2,
		["levelDecay"] = 0.79,
		["rookieMax"] = 6,
		["coinsPerDay"] = 1200
	},
	["forage"] = {
		["rummageS"] = 1,
		["reach"] = 7,
		["slack"] = 1.5,
		["gapS"] = 1.5,
		["cancelStuds"] = 3,
		["bush"] = nil,
		["tree"] = nil,
		["goldenOneIn"] = 100,
		["bush"] = {
			{
				["item"] = "berries",
				["count"] = 2,
				["p"] = 0.5
			},
			{
				["item"] = "apple",
				["count"] = 1,
				["p"] = 0.25
			}
		},
		["tree"] = {
			{
				["item"] = "apple",
				["count"] = 1,
				["p"] = 0.45
			},
			{
				["item"] = "apple",
				["count"] = 2,
				["p"] = 0.2
			},
			{
				["item"] = "honeycomb",
				["count"] = 1,
				["p"] = 0.15
			}
		}
	},
	["scavenge"] = {
		["kinds"] = { "standard", "landmark", "cornucopia" }
	},
	["list"] = v42,
	["byId"] = v_u_41,
	["ids"] = v43,
	["every"] = v40,
	["everyIds"] = v44,
	["staged"] = v39,
	["def"] = function(p55) -- name: def
		-- upvalues: (copy) v_u_41
		if type(p55) == "string" then
			return v_u_41[p55]
		else
			return nil
		end
	end,
	["valid"] = function(p56) -- name: valid
		-- upvalues: (copy) v_u_60
		return v_u_60.def(p56) ~= nil
	end,
	["premium"] = function(p57) -- name: premium
		-- upvalues: (copy) v_u_60
		local v58 = v_u_60.def(p57)
		local v59
		if v58 == nil then
			v59 = false
		else
			v59 = v58.premium == true
		end
		return v59
	end
}
return v_u_60