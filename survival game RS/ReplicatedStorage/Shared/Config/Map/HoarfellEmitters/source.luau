local v1 = require("./HollowmereEmitters")
local v2 = {}
local v3 = {
	{
		["sound"] = "WallHum",
		["range"] = 60,
		["at"] = "pylon",
		["lx"] = 0,
		["ly"] = 6,
		["lz"] = 0
	},
	{
		["sound"] = "WallHum",
		["range"] = 45,
		["at"] = "radar",
		["lx"] = 0,
		["ly"] = 4,
		["lz"] = 0
	},
	{
		["sound"] = "WallHum",
		["range"] = 30,
		["at"] = "hangar",
		["lx"] = 0,
		["ly"] = 4,
		["lz"] = 20
	},
	{
		["sound"] = "CaveBed",
		["range"] = 30,
		["at"] = "icecave",
		["lx"] = 0,
		["ly"] = 4,
		["lz"] = 12
	},
	{
		["sound"] = "ColdStoreHum",
		["range"] = 36,
		["at"] = "coldstore",
		["lx"] = 0,
		["ly"] = 6,
		["lz"] = 2
	},
	{
		["sound"] = "PitDrone",
		["range"] = 220,
		["x"] = 2000,
		["y"] = 6,
		["z"] = 0
	},
	{
		["sound"] = "WallHum",
		["range"] = 80,
		["x"] = 2058,
		["y"] = 14,
		["z"] = 0
	},
	{
		["sound"] = "WallHum",
		["range"] = 80,
		["x"] = 1942,
		["y"] = 14,
		["z"] = 0
	}
}
local v4 = {
	{
		["sound"] = "ColdStoreKnock",
		["at"] = "coldstore",
		["lx"] = 0,
		["ly"] = 5,
		["lz"] = 8,
		["every"] = nil,
		["every"] = { 8, 14 }
	},
	{
		["sound"] = "RinkGroan",
		["at"] = "rinkvault",
		["lx"] = 0,
		["ly"] = 3,
		["lz"] = -6,
		["every"] = nil,
		["every"] = { 9, 16 }
	}
}
for _, v5 in require("./HoarfellLandmarks").rows do
	v2[v5.id] = true
end
local v6 = {}
for _, v7 in v3 do
	if v7.at ~= nil and not v2[v7.at] then
		continue
	end
	table.insert(v6, v7)
end
return {
	["fixed"] = v6,
	["tells"] = v4,
	["walls"] = v1.walls
}