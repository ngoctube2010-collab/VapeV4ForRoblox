return {
	["fixed"] = {
		{
			["sound"] = "CaveBed",
			["range"] = 40,
			["at"] = "mine",
			["lx"] = 1.5,
			["ly"] = 4,
			["lz"] = 50.5
		},
		{
			["sound"] = "CaveBed",
			["range"] = 30,
			["at"] = "mine",
			["lx"] = 0,
			["ly"] = 4,
			["lz"] = 28
		},
		{
			["sound"] = "CaveBed",
			["range"] = 22,
			["at"] = "headframe",
			["lx"] = 0,
			["ly"] = -18,
			["lz"] = 0
		},
		{
			["sound"] = "CaveBed",
			["range"] = 24,
			["at"] = "butte",
			["lx"] = 0,
			["ly"] = 4,
			["lz"] = 0
		},
		{
			["sound"] = "CaveBed",
			["range"] = 30,
			["at"] = "pyramid",
			["lx"] = 0,
			["ly"] = 5,
			["lz"] = 0
		},
		{
			["sound"] = "CaveBed",
			["range"] = 16,
			["at"] = "pyramid",
			["lx"] = 0,
			["ly"] = 5,
			["lz"] = 20
		},
		{
			["sound"] = "CaveBed",
			["range"] = 12,
			["at"] = "sphinx",
			["lx"] = 0,
			["ly"] = 3,
			["lz"] = -7.5
		},
		{
			["sound"] = "WallHum",
			["range"] = 45,
			["at"] = "survey",
			["lx"] = 0,
			["ly"] = 4,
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
			["sound"] = "MapBellToll",
			["at"] = "chapel",
			["lx"] = 0,
			["ly"] = 30.6,
			["lz"] = -8,
			["every"] = nil,
			["every"] = { 40, 70 }
		},
		{
			["sound"] = "MapTelegraph",
			["at"] = "mailcar",
			["lx"] = 0,
			["ly"] = 5,
			["lz"] = 3,
			["every"] = nil,
			["every"] = { 5, 9 }
		},
		{
			["sound"] = "MapWinchCreak",
			["at"] = "headframe",
			["lx"] = 0,
			["ly"] = 27.2,
			["lz"] = 0,
			["every"] = nil,
			["every"] = { 6, 10 }
		},
		{
			["sound"] = "MapWindHowl",
			["at"] = "butte",
			["lx"] = 0,
			["ly"] = 3.5,
			["lz"] = -26,
			["every"] = nil,
			["every"] = { 6, 10 }
		},
		{
			["sound"] = "MapStoneMoan",
			["at"] = "sphinx",
			["lx"] = 0,
			["ly"] = 4,
			["lz"] = -13,
			["every"] = nil,
			["every"] = { 8, 14 }
		}
	},
	["lake"] = {
		["sound"] = "AmbLake",
		["range"] = 70,
		["count"] = 8,
		["q"] = 1.04
	},
	["walls"] = require("./HollowmereEmitters").walls
}