local v1 = require("./Hollowmere")
local v2 = require("./Pit")
local v3 = require("./RootfallLandmarks")
local v4 = require("./RootfallZips")
local v_u_5 = {}
local v6 = {}
for _, v7 in v3 do
	v_u_5[v7.id] = v7
end
for _, v10 in v4.resolve(v3, function(p8)
	-- upvalues: (copy) v_u_5
	local v9 = v_u_5[p8]
	return v9.x, 0, v9.z, v9.yaw
end) do
	local v11 = {
		["xs"] = nil,
		["zs"] = nil,
		["r"] = 10,
		["xs"] = { v10.ax, v10.bx },
		["zs"] = { v10.az, v10.bz }
	}
	table.insert(v6, v11)
end
local v12 = table.clone(v1.wall)
v12.culvert = {
	["x"] = 300,
	["y"] = 36,
	["width"] = 12,
	["height"] = 7
}
local v13 = {
	["id"] = "rootfall",
	["name"] = "ROOTFALL",
	["stage"] = "complete",
	["size"] = 1035,
	["half"] = 517.5,
	["seed"] = "rootfall",
	["version"] = 1,
	["wind"] = nil,
	["terrain"] = nil,
	["zones"] = nil,
	["landmarks"] = nil,
	["zips"] = nil,
	["looks"] = nil,
	["chests"] = nil,
	["blockers"] = nil,
	["pit"] = nil,
	["emitters"] = nil,
	["spawns"] = nil,
	["eggs"] = nil,
	["underwaterKinds"] = nil,
	["targets"] = nil,
	["bounds"] = nil,
	["wall"] = nil,
	["centre"] = nil,
	["plates"] = nil,
	["climb"] = nil,
	["scatter"] = nil,
	["forage"] = nil,
	["wind"] = {
		["towardDeg"] = 120
	},
	["terrain"] = require("./RootfallTerrain"),
	["zones"] = require("./RootfallZones"),
	["landmarks"] = v3,
	["zips"] = v4,
	["looks"] = require("./RootfallLooks"),
	["chests"] = {
		["standard"] = require("./RootfallChests").standard,
		["vaultLuck"] = v1.chests.vaultLuck
	},
	["blockers"] = require("./RootfallBlockers"),
	["pit"] = v2,
	["emitters"] = require("./RootfallEmitters"),
	["spawns"] = require("./RootfallSpawns"),
	["eggs"] = require("./RootfallEggs"),
	["underwaterKinds"] = { "SunkenTram" },
	["targets"] = {
		["parts"] = nil,
		["glass"] = 120,
		["sightClear"] = 0.6,
		["sightMid"] = 0.6,
		["streetRun"] = 150,
		["pool"] = 400,
		["poolPerZone"] = 25,
		["zonesMin"] = 6,
		["indoor"] = nil,
		["buildMs"] = 2500,
		["parts"] = {
			["total"] = 10300,
			["landmarks"] = 1450,
			["glass"] = 120,
			["zips"] = 100,
			["blockers"] = 2400,
			["nature"] = 3050,
			["hazards"] = 0
		},
		["indoor"] = {
			["landmark"] = 8,
			["standard"] = 16
		}
	},
	["bounds"] = {
		["min"] = { -517.5, -30, -517.5 },
		["max"] = { 517.5, 160, 517.5 }
	},
	["wall"] = v12
}
local v14 = {
	["x"] = 0,
	["y"] = 8,
	["z"] = 0,
	["yaw"] = 0,
	["zone"] = "plaza",
	["name"] = "THE PLAZA",
	["pad"] = nil,
	["berm"] = nil,
	["pad"] = {
		["flat"] = 100,
		["blend"] = 40,
		["paintRings"] = nil,
		["paintRings"] = {
			{
				["inner"] = 0,
				["outer"] = 50,
				["material"] = "Pavement"
			},
			{
				["inner"] = 62,
				["outer"] = 81,
				["material"] = "Pavement"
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
v13.centre = v14
v13.plates = v1.plates
v13.climb = v1.climb
local v15 = {
	["cell"] = 13.8,
	["clearCentre"] = 104,
	["wallMargin"] = 14,
	["chestClear"] = 6,
	["chestBack"] = nil,
	["propGap"] = nil,
	["reach"] = nil,
	["propReach"] = nil,
	["props"] = nil,
	["landmarkClear"] = nil,
	["corridors"] = nil,
	["shore"] = nil,
	["chestBack"] = v1.scatter.chestBack,
	["propGap"] = v1.scatter.propGap,
	["reach"] = {
		["Bush"] = 2.8,
		["DeadTree"] = 5,
		["Kapok"] = 21.2,
		["OakL"] = 14.2,
		["OakM"] = 11.9,
		["PalmL"] = 11.8,
		["PalmM"] = 8,
		["Redwood"] = 13.6,
		["WillowL"] = 15.4,
		["WillowS"] = 10.2
	},
	["propReach"] = v1.scatter.propReach,
	["props"] = {
		["plaza"] = "Bush",
		["stacks"] = "Rubble",
		["heights"] = "BoulderS",
		["market"] = "Crate",
		["canal"] = "Crate",
		["lagoon"] = "Bush",
		["temple"] = "Rubble",
		["rootworks"] = "Stump",
		["station"] = "Crate",
		["gardens"] = "Bush"
	},
	["landmarkClear"] = {
		["Array"] = 36,
		["ZipTower"] = 22,
		["ZipPylon"] = 14
	},
	["corridors"] = v6,
	["shore"] = {
		["kind"] = "Reeds",
		["tint"] = "jungle",
		["maxDepth"] = 0.8,
		["lake"] = nil,
		["stream"] = nil,
		["lake"] = {
			["count"] = 40,
			["qFrom"] = 0.94,
			["qTo"] = 1.02
		},
		["stream"] = {
			["every"] = 18,
			["from"] = -1,
			["to"] = 1.5
		}
	}
}
v13.scatter = v15
v13.forage = {
	["bushKinds"] = nil,
	["treeKinds"] = nil,
	["hides"] = true,
	["hideUp"] = 1,
	["climbs"] = true,
	["min"] = nil,
	["bushKinds"] = { "Bush" },
	["treeKinds"] = {
		"PalmL",
		"PalmM",
		"Kapok",
		"OakL",
		"OakM"
	},
	["min"] = {
		["bush"] = 40,
		["tree"] = 30,
		["zones"] = 7
	}
}
return v13