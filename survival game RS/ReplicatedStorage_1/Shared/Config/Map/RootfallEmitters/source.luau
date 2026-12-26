return {
	["fixed"] = {
		{
			["sound"] = "AmbWaterfall",
			["range"] = 160,
			["at"] = "cascade",
			["lx"] = 0,
			["ly"] = 2,
			["lz"] = 3
		},
		{
			["sound"] = "AmbWaterfall",
			["range"] = 80,
			["at"] = "cascade",
			["lx"] = 0,
			["ly"] = 34,
			["lz"] = -7
		},
		{
			["sound"] = "CaveBed",
			["range"] = 30,
			["at"] = "underpass",
			["lx"] = 0,
			["ly"] = -6,
			["lz"] = 0
		},
		{
			["sound"] = "CaveBed",
			["range"] = 20,
			["at"] = "underpass",
			["lx"] = 8.6,
			["ly"] = -8,
			["lz"] = 0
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
	},
	["tells"] = {
		{
			["sound"] = "MapClockChime",
			["at"] = "clocktower",
			["lx"] = 0,
			["ly"] = 31.5,
			["lz"] = 0,
			["every"] = nil,
			["every"] = { 45, 75 }
		},
		{
			["sound"] = "MapChimes",
			["at"] = "fig",
			["lx"] = -2,
			["ly"] = 28.5,
			["lz"] = -5,
			["every"] = nil,
			["every"] = { 4, 8 }
		},
		{
			["sound"] = "MapTramBuzz",
			["at"] = "tram",
			["lx"] = 0,
			["ly"] = 8.56,
			["lz"] = 6.91,
			["every"] = nil,
			["every"] = { 3, 6 }
		}
	},
	["stream"] = {
		["sound"] = "AmbStream",
		["range"] = 45,
		["every"] = 70
	},
	["creek"] = {
		["sound"] = "AmbStream",
		["range"] = 40,
		["every"] = 80
	},
	["lake"] = {
		["sound"] = "AmbLake",
		["range"] = 80,
		["count"] = 10,
		["q"] = 1.04
	},
	["walls"] = require("./HollowmereEmitters").walls
}