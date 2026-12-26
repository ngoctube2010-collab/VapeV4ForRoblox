local v1 = require("./Hollowmere")
local v2 = require("./Pit")
local v3 = require("./DustwaterBlockers")
local v4 = table.clone(v1.scatter.propReach)
v4.BonePile = 3
local v5 = require("./DustwaterTerrain")
local v6 = {}
for _, v7 in v5.mesas do
	local v8 = v7.edge
	local v9 = v7.rx
	local v10 = v7.rz
	local v11 = 1 - v8 / math.min(v9, v10)
	local v12 = (1 + v11) / 2
	local v13 = v7.rx
	local v14 = v7.rz
	local v15 = math.max(v13, v14)
	local v16 = v7.yaw or 0
	local v17 = math.rad(v16)
	local v18 = math.cos(v17)
	local v19 = math.sin(v17)
	local v20 = {}
	local v21 = {}
	for v22 = 0, 24 do
		local v23 = v22 / 24 * 3.141592653589793 * 2
		local v24 = math.cos(v23) * v7.rx * v12
		local v25 = math.sin(v23) * v7.rz * v12
		local v26 = v7.x + v24 * v18 + v25 * v19
		table.insert(v20, v26)
		local v27 = v7.z - v24 * v19 + v25 * v18
		table.insert(v21, v27)
	end
	local v28 = {
		["xs"] = v20,
		["zs"] = v21,
		["r"] = (1 - v11) / 2 * v15 + (v7.noise or 0) * v15 + 2
	}
	table.insert(v6, v28)
end
local v29 = v5.canyons[1]
local v30 = v29.half + v29.wall / 2
for _, v31 in { -1, 1 } do
	local v32 = {}
	local v33 = {}
	for v34 = 1, #v29.xs do
		local v35 = v34 - 1
		local v36 = math.max(v35, 1)
		local v37 = v34 + 1
		local v38 = #v29.xs
		local v39 = math.min(v37, v38)
		local v40 = v29.xs[v39] - v29.xs[v36]
		local v41 = v29.zs[v39] - v29.zs[v36]
		local v42 = v40 * v40 + v41 * v41
		local v43 = math.sqrt(v42)
		local v44 = v29.xs[v34] - v41 / v43 * v30 * v31
		table.insert(v32, v44)
		local v45 = v29.zs[v34] + v40 / v43 * v30 * v31
		table.insert(v33, v45)
	end
	local v46 = {
		["xs"] = v32,
		["zs"] = v33,
		["r"] = v29.wall / 2 + 1
	}
	table.insert(v6, v46)
end
local v47 = table.clone(v1.wall)
v47.culvert = nil
local v48 = {
	["id"] = "dustwater",
	["name"] = "DUSTWATER",
	["stage"] = "complete",
	["size"] = 1035,
	["half"] = 517.5,
	["seed"] = "dustwater",
	["version"] = 1,
	["wind"] = nil,
	["terrain"] = nil,
	["zones"] = nil,
	["landmarks"] = nil,
	["looks"] = nil,
	["chests"] = nil,
	["blockers"] = nil,
	["counted"] = nil,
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
		["towardDeg"] = 260
	},
	["terrain"] = v5,
	["zones"] = require("./DustwaterZones"),
	["landmarks"] = require("./DustwaterLandmarks"),
	["looks"] = require("./DustwaterLooks"),
	["chests"] = {
		["standard"] = require("./DustwaterChests").standard,
		["vaultLuck"] = v1.chests.vaultLuck
	},
	["blockers"] = v3,
	["counted"] = v3.counted,
	["pit"] = v2,
	["emitters"] = require("./DustwaterEmitters"),
	["spawns"] = require("./DustwaterSpawns"),
	["eggs"] = require("./DustwaterEggs"),
	["targets"] = {
		["parts"] = nil,
		["glass"] = 10,
		["sightClear"] = 0.63,
		["sightMid"] = 0.6,
		["streetRun"] = 150,
		["pool"] = 400,
		["poolPerZone"] = 25,
		["zonesMin"] = 7,
		["indoor"] = nil,
		["buildMs"] = 2500,
		["parts"] = {
			["total"] = 8200,
			["landmarks"] = 1250,
			["glass"] = 10,
			["zips"] = 0,
			["blockers"] = 1700,
			["nature"] = 1400,
			["hazards"] = 900
		},
		["indoor"] = {
			["landmark"] = 12,
			["standard"] = 16
		}
	},
	["bounds"] = {
		["min"] = { -517.5, -30, -517.5 },
		["max"] = { 517.5, 160, 517.5 }
	},
	["wall"] = v47,
	["centre"] = {
		["x"] = 0,
		["y"] = 8,
		["z"] = 0,
		["yaw"] = 0,
		["zone"] = "town",
		["name"] = "THE SQUARE",
		["pad"] = nil,
		["pad"] = {
			["flat"] = 32,
			["blend"] = 30,
			["paint"] = "Ground"
		}
	},
	["plates"] = v1.plates,
	["climb"] = v1.climb
}
local v49 = {
	["cell"] = 13.8,
	["clearCentre"] = 40,
	["wallMargin"] = 14,
	["chestClear"] = 6,
	["chestBack"] = nil,
	["propGap"] = nil,
	["propReach"] = nil,
	["props"] = nil,
	["reach"] = nil,
	["landmarkClear"] = nil,
	["corridors"] = nil,
	["shore"] = nil,
	["fixed"] = nil,
	["chestBack"] = v1.scatter.chestBack,
	["propGap"] = v1.scatter.propGap,
	["propReach"] = v4,
	["props"] = {
		["town"] = "Crate",
		["railyard"] = "Crate",
		["dunes"] = "BoulderS",
		["flats"] = "BoulderS",
		["canyon"] = "BoulderS",
		["mine"] = "Crate",
		["mesas"] = "BoulderS",
		["boneyard"] = "BonePile",
		["ranch"] = "HayBale",
		["oasis"] = "Bush"
	},
	["reach"] = {
		["Acacia"] = 17.6,
		["BonePile"] = 2.9,
		["BoulderL"] = 7.5,
		["BoulderM"] = 4.8,
		["BoulderS"] = 3.1,
		["Bush"] = 2.8,
		["Cactus"] = 5.4,
		["CactusStump"] = 1.7,
		["DeadTree"] = 5,
		["DesertScrub"] = 1.2,
		["Flowers"] = 2,
		["PalmM"] = 8,
		["SaltCrustL"] = 6.3,
		["SaltCrustM"] = 4.3,
		["SaltCrustS"] = 2.9
	},
	["landmarkClear"] = {
		["Stagecoach"] = 20,
		["Mission"] = 30,
		["Windpump"] = 16,
		["MesaLadder"] = 20,
		["TinCans"] = 13,
		["ExpressSafe"] = 18
	},
	["corridors"] = v6,
	["shore"] = {
		["kind"] = "Reeds",
		["tint"] = "oasis",
		["maxDepth"] = 0.8,
		["lake"] = nil,
		["lake"] = {
			["count"] = 30,
			["qFrom"] = 0.94,
			["qTo"] = 1.02
		}
	},
	["fixed"] = {
		{
			["kind"] = "Acacia",
			["x"] = 236.85,
			["z"] = 251.84,
			["yaw"] = 30,
			["tint"] = "oasis"
		},
		{
			["kind"] = "Acacia",
			["x"] = 245.62,
			["z"] = 260.61,
			["yaw"] = 150,
			["tint"] = "oasis"
		},
		{
			["kind"] = "Acacia",
			["x"] = 251.84,
			["z"] = 236.85,
			["yaw"] = 340,
			["tint"] = "oasis"
		},
		{
			["kind"] = "Acacia",
			["x"] = 255.66,
			["z"] = 240.67,
			["yaw"] = 100,
			["tint"] = "oasis"
		},
		{
			["kind"] = "Acacia",
			["x"] = -176,
			["z"] = 430,
			["yaw"] = 70,
			["tint"] = "dry"
		},
		{
			["kind"] = "Acacia",
			["x"] = -80,
			["z"] = 385,
			["yaw"] = 200,
			["tint"] = "dry"
		},
		{
			["kind"] = "Acacia",
			["x"] = 118,
			["z"] = 379,
			["yaw"] = 320,
			["tint"] = "dry"
		},
		{
			["kind"] = "Acacia",
			["x"] = -23,
			["z"] = 286,
			["yaw"] = 140,
			["tint"] = "dry"
		}
	}
}
v48.scatter = v49
v48.forage = {
	["bushKinds"] = nil,
	["treeKinds"] = nil,
	["hides"] = true,
	["hideUp"] = 1,
	["climbs"] = true,
	["min"] = nil,
	["bushKinds"] = { "Bush", "PricklyPear", "DesertScrub" },
	["treeKinds"] = { "PalmM", "Acacia" },
	["min"] = {
		["bush"] = 40,
		["tree"] = 30,
		["zones"] = 7
	}
}
return v48