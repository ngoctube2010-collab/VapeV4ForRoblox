local v1 = require("./Hollowmere")
local v2 = require("./Pit")
local v3 = require("./HoarfellLandmarks")
local v4 = require("./HoarfellSleds")
local v5 = require("./HoarfellTerrain")
local v6 = table.clone(v1.scatter.propReach)
local v7 = table.clone(v4.corridors)
for _, v8 in v5.canyons do
	local v9 = {
		["xs"] = v8.xs,
		["zs"] = v8.zs,
		["r"] = v8.half + v8.wall + 2
	}
	table.insert(v7, v9)
end
local v10 = table.clone(v1.wall)
v10.culvert = nil
local v11 = {
	["id"] = "hoarfell",
	["name"] = "ICY PEAKS",
	["stage"] = "complete",
	["size"] = 1035,
	["half"] = 517.5,
	["seed"] = "hoarfell",
	["version"] = 1,
	["wind"] = nil,
	["terrain"] = nil,
	["zones"] = nil,
	["landmarks"] = nil,
	["reserved"] = nil,
	["sleds"] = nil,
	["looks"] = nil,
	["chests"] = nil,
	["blockers"] = nil,
	["pit"] = nil,
	["emitters"] = nil,
	["spawns"] = nil,
	["eggs"] = nil,
	["targets"] = nil,
	["bounds"] = nil,
	["wall"] = nil,
	["centre"] = nil,
	["plates"] = nil,
	["climb"] = nil,
	["scatter"] = nil,
	["forage"] = nil,
	["wind"] = {
		["towardDeg"] = 35
	},
	["terrain"] = v5,
	["zones"] = require("./HoarfellZones"),
	["landmarks"] = v3.rows,
	["reserved"] = v3.sites,
	["sleds"] = v4,
	["looks"] = require("./HoarfellLooks"),
	["chests"] = {
		["standard"] = require("./HoarfellChests").standard,
		["vaultLuck"] = v1.chests.vaultLuck
	},
	["blockers"] = require("./HoarfellBlockers"),
	["pit"] = v2,
	["emitters"] = require("./HoarfellEmitters"),
	["spawns"] = require("./HoarfellSpawns"),
	["eggs"] = require("./HoarfellEggs"),
	["targets"] = {
		["parts"] = nil,
		["glass"] = 40,
		["sightClear"] = 0.63,
		["sightMid"] = 0.6,
		["pool"] = 400,
		["poolPerZone"] = 25,
		["zonesMin"] = 7,
		["indoor"] = nil,
		["buildMs"] = 2500,
		["parts"] = {
			["total"] = 12000,
			["landmarks"] = 2000,
			["glass"] = 40,
			["zips"] = 0,
			["blockers"] = 1800,
			["nature"] = 5400,
			["hazards"] = 0
		},
		["indoor"] = {
			["landmark"] = 12,
			["standard"] = 16
		}
	},
	["bounds"] = {
		["min"] = { -517.5, -30, -517.5 },
		["max"] = { 517.5, 180, 517.5 }
	},
	["wall"] = v10,
	["centre"] = {
		["x"] = 0,
		["y"] = 8,
		["z"] = 0,
		["yaw"] = 0,
		["zone"] = "basin",
		["name"] = "THE BASIN",
		["pad"] = nil,
		["pad"] = {
			["flat"] = 84,
			["blend"] = 36,
			["paint"] = "Glacier",
			["paintR"] = 36
		}
	},
	["plates"] = v1.plates,
	["climb"] = v1.climb,
	["scatter"] = {
		["cell"] = 13.8,
		["clearCentre"] = 90,
		["wallMargin"] = 14,
		["chestClear"] = 20,
		["chestBack"] = nil,
		["propGap"] = nil,
		["propReach"] = nil,
		["props"] = nil,
		["reach"] = nil,
		["landmarkClear"] = nil,
		["corridors"] = nil,
		["chestBack"] = v1.scatter.chestBack,
		["propGap"] = v1.scatter.propGap,
		["propReach"] = v6,
		["props"] = {
			["basin"] = "BoulderS",
			["runs"] = "BoulderM",
			["teeth"] = "BoulderM",
			["array"] = "BoulderS",
			["pinewall"] = "Stump",
			["kestrel"] = "Crate",
			["deepwood"] = "Stump",
			["glass"] = "Bush",
			["drifts"] = "BoulderS"
		},
		["reach"] = {
			["BoulderL"] = 7.5,
			["BoulderM"] = 4.8,
			["BoulderS"] = 3.1,
			["Bush"] = 2.8,
			["Crate"] = 2,
			["DeadTree"] = 5,
			["Log"] = 6,
			["Outcrop"] = 9,
			["PineL"] = 13.8,
			["PineM"] = 10.9,
			["PineS"] = 8.4,
			["Stump"] = 1.6
		},
		["landmarkClear"] = {
			["Hangar"] = 46,
			["Dome"] = 24,
			["ShieldPylon"] = 18,
			["TrenchLine"] = 12,
			["RadarArray"] = 32,
			["SledStation"] = 18,
			["IceRig"] = 22,
			["ListeningPost"] = 20,
			["Wreck"] = 32,
			["IceCave"] = 16,
			["DropPod"] = 16,
			["StashLocker"] = 8,
			["ColdStore"] = 28,
			["ColdStoreLever"] = 7,
			["Rink"] = 30,
			["RinkVault"] = 16,
			["Bunker"] = 22
		},
		["corridors"] = v7
	},
	["forage"] = {
		["bushKinds"] = nil,
		["treeKinds"] = nil,
		["hides"] = true,
		["hideUp"] = 1,
		["climbs"] = true,
		["min"] = nil,
		["bushKinds"] = { "Bush" },
		["treeKinds"] = {},
		["min"] = {
			["bush"] = 40,
			["tree"] = 30,
			["zones"] = 7
		}
	}
}
return v11