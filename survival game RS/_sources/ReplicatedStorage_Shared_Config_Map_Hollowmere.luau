local v1 = require("../Match")
local v2 = {
	["id"] = "hollowmere",
	["name"] = "HOLLOWMERE",
	["stage"] = "complete",
	["wind"] = nil,
	["size"] = 1035,
	["half"] = 517.5,
	["seed"] = "hollowmere",
	["version"] = 1,
	["terrain"] = nil,
	["zones"] = nil,
	["landmarks"] = nil,
	["chests"] = nil,
	["pit"] = nil,
	["emitters"] = nil,
	["blockers"] = nil,
	["spawns"] = nil,
	["eggs"] = nil,
	["bounds"] = nil,
	["wall"] = nil,
	["cornucopia"] = nil,
	["plates"] = nil,
	["climb"] = nil,
	["forage"] = nil,
	["boardwalk"] = nil,
	["scatter"] = nil,
	["wind"] = {
		["towardDeg"] = 35
	},
	["terrain"] = require("./HollowmereTerrain"),
	["zones"] = require("./HollowmereZones"),
	["landmarks"] = require("./HollowmereLandmarks"),
	["chests"] = require("./HollowmereChests"),
	["pit"] = require("./HollowmerePit"),
	["emitters"] = require("./HollowmereEmitters"),
	["blockers"] = require("./HollowmereBlockers"),
	["spawns"] = require("./HollowmereSpawns"),
	["eggs"] = require("./HollowmereEggs"),
	["bounds"] = {
		["min"] = { -517.5, -30, -517.5 },
		["max"] = { 517.5, 160, 517.5 }
	},
	["wall"] = {
		["inner"] = 517.5,
		["thickness"] = 8,
		["topY"] = 82,
		["panel"] = 50,
		["seamEvery"] = 16.6667,
		["ribs"] = nil,
		["plinth"] = nil,
		["coping"] = nil,
		["camerasEvery"] = 172.5,
		["speakersEvery"] = 345,
		["floodlightsEvery"] = 258.75,
		["towers"] = nil,
		["culvert"] = nil,
		["ribs"] = { 42, 64 },
		["plinth"] = {
			["height"] = 6,
			["out"] = 2,
			["pieces"] = 2,
			["barEvery"] = 7,
			["barWidth"] = 2.2
		},
		["coping"] = {
			["height"] = 2,
			["out"] = 1
		},
		["towers"] = {
			["size"] = 16,
			["topY"] = 96
		},
		["culvert"] = {
			["x"] = 416.3,
			["y"] = 44,
			["width"] = 12,
			["height"] = 7
		}
	}
}
local v3 = {
	["enabled"] = false,
	["x"] = 0,
	["y"] = 8,
	["z"] = 0,
	["yaw"] = 0,
	["pad"] = nil,
	["berm"] = nil,
	["court"] = nil,
	["pad"] = {
		["flat"] = 100,
		["blend"] = 40,
		["paintRings"] = nil,
		["paintRings"] = {
			{
				["inner"] = 0,
				["outer"] = 50,
				["material"] = "Concrete"
			},
			{
				["inner"] = 62,
				["outer"] = 81,
				["material"] = "Concrete"
			}
		}
	},
	["berm"] = {
		["height"] = 5.5,
		["inner"] = 52,
		["crest0"] = 64,
		["crest1"] = 82,
		["outer"] = 100
	}
}
local v4 = {
	["size"] = 60,
	["base"] = 0.35,
	["top"] = 0.25,
	["rim"] = 0.6,
	["lens"] = nil,
	["iris"] = nil,
	["pylons"] = nil,
	["eyeLight"] = nil,
	["eyePulseS"] = 6,
	["lens"] = {
		["d"] = 7,
		["h"] = 0.12
	},
	["iris"] = {
		["d"] = 3,
		["h"] = 0.14
	}
}
local v5 = {
	["at"] = 32.2,
	["base"] = nil,
	["shaft"] = nil,
	["band"] = nil,
	["beacon"] = 1.2,
	["cameraY"] = 16,
	["base"] = { 4, 1, 4 },
	["shaft"] = { 2.4, 18, 2.4 },
	["band"] = {
		["y"] = 12.5,
		["size"] = nil,
		["size"] = { 2.6, 1.2, 2.6 }
	}
}
v4.pylons = v5
v4.eyeLight = {
	["color"] = "#FF4A3D",
	["range"] = 24,
	["brightness"] = 2
}
v3.court = v4
v2.cornucopia = v3
v2.plates = {
	["count"] = nil,
	["radius"] = nil,
	["diameter"] = nil,
	["startDeg"] = nil,
	["feetY"] = 0.75,
	["paving"] = nil,
	["pairs"] = 12,
	["tube"] = nil,
	["startRaised"] = true,
	["count"] = v1.plates.count,
	["radius"] = v1.plates.radius,
	["diameter"] = v1.plates.diameter,
	["startDeg"] = 90 - 180 / v1.plates.count,
	["paving"] = {
		["inner"] = 64,
		["outer"] = 78,
		["thickness"] = 0.5,
		["halfDeg"] = 13.5,
		["edgeWidth"] = 0.6,
		["edgeInset"] = 0.15,
		["topUnderFeet"] = 0.19
	},
	["tube"] = {
		["diameter"] = 7.2,
		["height"] = 9,
		["collar"] = 0.4,
		["cap"] = 0.5,
		["light"] = 0.14,
		["riseS"] = 0.7,
		["sinkS"] = 0.9
	}
}
v2.climb = require("./Climb")
v2.forage = {
	["bushKinds"] = nil,
	["treeKinds"] = nil,
	["hides"] = true,
	["hideUp"] = 1,
	["climbs"] = true,
	["min"] = nil,
	["bushKinds"] = { "Bush" },
	["treeKinds"] = { "OakL", "OakM", "OakS" },
	["min"] = {
		["bush"] = 40,
		["tree"] = 30,
		["zones"] = 7
	}
}
v2.boardwalk = {
	["xs"] = nil,
	["zs"] = nil,
	["y"] = 5.6,
	["width"] = 3.2,
	["xs"] = {
		-271.4,
		-301.3,
		-333.5,
		-369.9
	},
	["zs"] = {
		280.6,
		310.5,
		345,
		381.5
	}
}
local v6 = {
	["cell"] = 13.8,
	["clearCentre"] = 104,
	["wallMargin"] = 14,
	["chestClear"] = 6,
	["reach"] = nil,
	["landmarkClear"] = nil,
	["corridors"] = nil,
	["fixed"] = nil,
	["shore"] = nil,
	["chestBack"] = 1.6,
	["propGap"] = 0.4,
	["propReach"] = nil,
	["props"] = nil,
	["reach"] = {
		["BirchM"] = 9.5,
		["Bush"] = 2.8,
		["DeadTree"] = 5,
		["GreatOak"] = 25.5,
		["OakL"] = 14.2,
		["OakM"] = 11.9,
		["OakS"] = 8.8,
		["PineL"] = 13.8,
		["PineM"] = 10.9,
		["PineS"] = 8.4,
		["WillowL"] = 15.4,
		["WillowM"] = 13,
		["WillowS"] = 10.2
	},
	["landmarkClear"] = {
		["Falls"] = 46,
		["Outpost"] = 64,
		["Amphitheatre"] = 40,
		["Barn"] = 22,
		["Farmstead"] = 22,
		["Mine"] = 20,
		["OldBridge"] = 18,
		["Footbridge"] = 12,
		["StiltHut"] = 14,
		["SunkenBoat"] = 8,
		["IslandShrine"] = 16,
		["Boathouse"] = 18,
		["RelayMast"] = 30,
		["BellHouse"] = 20
	},
	["corridors"] = {
		{
			["xs"] = nil,
			["zs"] = nil,
			["r"] = 5,
			["xs"] = {
				-271.4,
				-301.3,
				-333.5,
				-369.9
			},
			["zs"] = {
				280.6,
				310.5,
				345,
				381.5
			}
		}
	},
	["fixed"] = {
		{
			["kind"] = "OakM",
			["x"] = 401.95,
			["z"] = -43.15,
			["yaw"] = 20,
			["tint"] = "forest"
		},
		{
			["kind"] = "OakS",
			["x"] = 368,
			["z"] = -37.95,
			["yaw"] = 140,
			["tint"] = "forest"
		},
		{
			["kind"] = "OakL",
			["x"] = 394.45,
			["z"] = -70.15,
			["yaw"] = 260,
			["tint"] = "forest"
		},
		{
			["kind"] = "OakS",
			["x"] = 365.7,
			["z"] = -63.25,
			["yaw"] = 75,
			["tint"] = "forest"
		},
		{
			["kind"] = "Bush",
			["x"] = 396.75,
			["z"] = -36.25,
			["yaw"] = 10,
			["tint"] = "forest"
		},
		{
			["kind"] = "Bush",
			["x"] = 375.5,
			["z"] = -68.45,
			["yaw"] = 200,
			["tint"] = "forest"
		},
		{
			["kind"] = "Fern",
			["x"] = 380.4,
			["z"] = -34.15,
			["yaw"] = 90,
			["tint"] = "forest"
		}
	},
	["shore"] = {
		["kind"] = "Reeds",
		["tint"] = "marsh",
		["maxDepth"] = 0.8,
		["lake"] = nil,
		["stream"] = nil,
		["lake"] = {
			["count"] = 80,
			["qFrom"] = 0.94,
			["qTo"] = 1.02
		},
		["stream"] = {
			["every"] = 14,
			["from"] = -1,
			["to"] = 1.5
		}
	},
	["propReach"] = {
		["Bush"] = 2.8,
		["Stump"] = 1.6,
		["BoulderM"] = 4.8,
		["BoulderS"] = 3.1,
		["HayBale"] = 2.8,
		["Crate"] = 2,
		["Rubble"] = 3.4
	},
	["props"] = {
		["cornucopia"] = "Bush",
		["pinewood"] = "Stump",
		["falls"] = "BoulderM",
		["lake"] = "Bush",
		["goldfields"] = "HayBale",
		["outpost"] = "Crate",
		["fenmarsh"] = "Stump",
		["greyrock"] = "BoulderM",
		["ruins"] = "Rubble",
		["brookway"] = "BoulderS"
	}
}
v2.scatter = v6
return v2