local v1 = {
	{
		["id"] = "1841460294",
		["name"] = "Celestial Aurora",
		["lengthS"] = 182,
		["gain"] = 0.7
	},
	{
		["id"] = "1841460132",
		["name"] = "Porcelain Forest a",
		["lengthS"] = 157,
		["gain"] = 0.7
	},
	{
		["id"] = "1841459950",
		["name"] = "Frost Flowers a",
		["lengthS"] = 180,
		["gain"] = 1.2
	},
	{
		["id"] = "1841460391",
		["name"] = "Stellar Dendrites",
		["lengthS"] = 186,
		["gain"] = 1
	},
	{
		["id"] = "9043447494",
		["name"] = "Snowfall",
		["lengthS"] = 167,
		["gain"] = 1.4
	}
}
for _, v2 in v1 do
	table.freeze(v2)
end
local v3 = table.freeze({
	["group"] = "Music",
	["volume"] = 0.175,
	["firstS"] = nil,
	["gapS"] = nil,
	["onS"] = nil,
	["avoid"] = 2,
	["fadeInS"] = 4,
	["fadeOutS"] = 5,
	["offFadeS"] = 1.2,
	["loadWaitS"] = 15,
	["tracks"] = nil,
	["firstS"] = table.freeze({
		["min"] = 12,
		["max"] = 30
	}),
	["gapS"] = table.freeze({
		["min"] = 60,
		["max"] = 120
	}),
	["onS"] = table.freeze({
		["min"] = 1.5,
		["max"] = 3
	}),
	["tracks"] = table.freeze(v1)
})
local v4 = table.freeze
local v5 = {
	["folder"] = "IntakeWinter",
	["hall"] = "Intake",
	["snow"] = nil,
	["ice"] = nil,
	["caps"] = nil,
	["icicles"] = nil,
	["drifts"] = nil,
	["trees"] = nil,
	["snowfall"] = nil,
	["snow"] = table.freeze({
		["color"] = "#F2F6F8",
		["material"] = "Snow"
	}),
	["ice"] = table.freeze({
		["color"] = "#CFEAF4",
		["material"] = "Ice",
		["transparency"] = 0.15
	}),
	["caps"] = table.freeze({
		["minTop"] = 2.5,
		["minFace"] = 0.24,
		["minArea"] = 0.3,
		["level"] = 0.96,
		["thick"] = nil,
		["inset"] = 0.04,
		["sky"] = 120,
		["ends"] = 10,
		["perTier"] = nil,
		["skipMaterials"] = nil,
		["maxTransparency"] = 0.5,
		["thick"] = table.freeze({
			["share"] = 0.3,
			["min"] = 0.12,
			["max"] = 0.6
		}),
		["perTier"] = table.freeze({
			["High"] = 420,
			["Mid"] = 300,
			["Low"] = 160,
			["Potato"] = 0
		}),
		["skipMaterials"] = table.freeze({ "Glass", "Neon", "ForceField" })
	}),
	["icicles"] = table.freeze({
		["minHigh"] = 6,
		["minLong"] = 8,
		["every"] = nil,
		["length"] = nil,
		["width"] = 0.42,
		["thick"] = 0.22,
		["clear"] = 2.5,
		["perTier"] = nil,
		["seed"] = 1225,
		["every"] = table.freeze({
			["min"] = 1.1,
			["max"] = 2.2
		}),
		["length"] = table.freeze({
			["min"] = 0.7,
			["max"] = 2.4
		}),
		["perTier"] = table.freeze({
			["High"] = 260,
			["Mid"] = 150,
			["Low"] = 60,
			["Potato"] = 0
		})
	}),
	["drifts"] = table.freeze({
		["seed"] = 2412,
		["fence"] = nil,
		["every"] = nil,
		["off"] = nil,
		["radius"] = nil,
		["height"] = nil,
		["meadow"] = 70,
		["meadowOut"] = nil,
		["trees"] = 0.7,
		["treeOff"] = nil,
		["perTier"] = nil,
		["shares"] = nil,
		["fence"] = table.freeze({
			["x"] = 120,
			["z"] = 75,
			["gate"] = 26
		}),
		["every"] = table.freeze({
			["min"] = 7,
			["max"] = 13
		}),
		["off"] = table.freeze({
			["min"] = 1.2,
			["max"] = 3.2
		}),
		["radius"] = table.freeze({
			["min"] = 1.6,
			["max"] = 3.4
		}),
		["height"] = table.freeze({
			["min"] = 0.5,
			["max"] = 1
		}),
		["meadowOut"] = table.freeze({
			["min"] = 8,
			["max"] = 110
		}),
		["treeOff"] = table.freeze({
			["min"] = 1.4,
			["max"] = 2.3
		}),
		["perTier"] = table.freeze({
			["High"] = 260,
			["Mid"] = 160,
			["Low"] = 70,
			["Potato"] = 0
		}),
		["shares"] = table.freeze({
			["fence"] = 0.45,
			["trees"] = 0.25,
			["meadow"] = 0.3
		})
	}),
	["trees"] = table.freeze({
		["PineM"] = "snow",
		["PineL"] = "snow",
		["PineS"] = "snow"
	}),
	["snowfall"] = table.freeze({
		["texture"] = "rbxasset://textures/whiteCircle.png",
		["color"] = "#F2F6F8",
		["size"] = nil,
		["transparency"] = nil,
		["speed"] = nil,
		["windDeg"] = 20,
		["windYawDeg"] = 35,
		["rotSpeed"] = 90,
		["above"] = 26,
		["size2"] = 72,
		["life"] = 5.5,
		["rate"] = nil,
		["stepS"] = 0.25,
		["recentre"] = 10,
		["roof"] = 60,
		["belowY"] = -6,
		["size"] = table.freeze({ 0.1, 0.2 }),
		["transparency"] = table.freeze({ 0.25, 0.35, 1 }),
		["speed"] = table.freeze({ 5, 7 }),
		["rate"] = table.freeze({
			["High"] = 34,
			["Mid"] = 22,
			["Low"] = 12,
			["Potato"] = 0
		})
	})
}
local v6 = {
	["music"] = v3,
	["dressing"] = v4(v5)
}
return table.freeze(v6)