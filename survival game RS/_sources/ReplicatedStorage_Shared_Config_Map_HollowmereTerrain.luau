local v1 = {
	["voxel"] = 4,
	["regionStuds"] = 128,
	["regions"] = 9,
	["half"] = 576,
	["extent"] = 520,
	["floorY"] = -24,
	["steps"] = 255,
	["drawLift"] = 2,
	["surfaceDepth"] = 4,
	["soilDepth"] = 12,
	["bulk"] = "Slate",
	["materials"] = {
		"Grass",
		"LeafyGrass",
		"Ground",
		"Mud",
		"Sand",
		"Rock",
		"Slate",
		"Limestone",
		"Basalt",
		"Sandstone",
		"Concrete",
		"Cobblestone"
	},
	["base"] = {
		["y"] = 8,
		["rim"] = 14,
		["rimFrom"] = 264.5,
		["rimTo"] = 511.75,
		["wave"] = nil,
		["ripple"] = nil,
		["wallDamp"] = 40,
		["wall"] = 517.5,
		["wave"] = {
			["amp"] = 2.4,
			["wavelength"] = 172.5,
			["octaves"] = 3,
			["gain"] = 0.5
		},
		["ripple"] = {
			["amp"] = 0.7,
			["wavelength"] = 43.7
		}
	},
	["calm"] = {
		{
			["x"] = 0,
			["z"] = 0,
			["inner"] = 126.5,
			["outer"] = 207,
			["factor"] = 0.15
		},
		{
			["x"] = 333.5,
			["z"] = 322,
			["inner"] = 103.5,
			["outer"] = 184,
			["factor"] = 0.35
		},
		{
			["x"] = 0,
			["z"] = 385.25,
			["inner"] = 46,
			["outer"] = 103.5,
			["factor"] = 0.4
		}
	},
	["hills"] = {
		{
			["id"] = "pinewood_east",
			["x"] = 80.5,
			["z"] = -322,
			["radius"] = 92,
			["height"] = 7,
			["core"] = 0.15
		},
		{
			["id"] = "pinewood_west",
			["x"] = -80.5,
			["z"] = -402.5,
			["radius"] = 80.5,
			["height"] = 9,
			["core"] = 0.15
		},
		{
			["id"] = "pinewood_ridge",
			["x"] = -11.5,
			["z"] = -460,
			["radius"] = 80.5,
			["height"] = 6,
			["core"] = 0.2
		},
		{
			["id"] = "ruins_mound",
			["x"] = -345,
			["z"] = -345,
			["radius"] = 103.5,
			["height"] = 5,
			["core"] = 0.3
		},
		{
			["id"] = "mine_hill",
			["x"] = -385.25,
			["z"] = -46,
			["radius"] = 80.5,
			["height"] = 26,
			["core"] = 0.15
		},
		{
			["id"] = "lookout_rise",
			["x"] = -396.75,
			["z"] = 86.25,
			["radius"] = 51.75,
			["height"] = 6,
			["core"] = 0.2
		},
		{
			["id"] = "goldfields_knoll",
			["x"] = 402.5,
			["z"] = 379.5,
			["radius"] = 69,
			["height"] = 4,
			["core"] = 0.3
		},
		{
			["id"] = "outpost_bank",
			["x"] = -103.5,
			["z"] = 437,
			["radius"] = 69,
			["height"] = 5,
			["core"] = 0.2
		}
	},
	["highlands"] = {
		{
			["id"] = "greyrock",
			["x"] = -379.5,
			["z"] = 0,
			["inner"] = 115,
			["outer"] = 218.5,
			["height"] = 13,
			["ridged"] = nil,
			["ridged"] = {
				["amp"] = 9,
				["wavelength"] = 97.75,
				["octaves"] = 3,
				["gain"] = 0.5
			}
		}
	},
	["plateau"] = {
		["topY"] = 46,
		["noise"] = 1.2,
		["noiseWavelength"] = 51.75,
		["west0"] = 120.75,
		["west1"] = 201.25,
		["edgeZ"] = -195.1,
		["edgeNoise"] = 4,
		["edgeWavelength"] = 80.5,
		["gentle"] = 63.25,
		["cliff"] = 6,
		["cliffFrom"] = 195.5,
		["cliffTo"] = 247.25
	},
	["level"] = 4,
	["lake"] = {
		["x"] = 345,
		["z"] = -63.25,
		["ra"] = 126.5,
		["rb"] = 135.7,
		["depth"] = 14,
		["beach"] = 1.2,
		["inner"] = 0.6,
		["outSlope"] = 0.9,
		["noise"] = 0.045,
		["noiseWavelength"] = 80.5,
		["island"] = nil,
		["pool"] = nil,
		["island"] = {
			["x"] = 385.25,
			["z"] = -51.75,
			["radius"] = 34.5,
			["flat"] = 0.62,
			["top"] = 8.6,
			["noise"] = 0.8
		},
		["pool"] = {
			["x"] = 343,
			["z"] = -189.1,
			["radius"] = 20,
			["depth"] = 5
		}
	},
	["stream"] = {
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 7,
		["bed"] = 1.2,
		["bank"] = 1.2,
		["outSlope"] = 0.8,
		["xs"] = {
			276,
			247.25,
			195.5,
			132.25,
			69,
			0,
			-69,
			-138,
			-207,
			-276,
			-316.25
		},
		["zs"] = {
			23,
			63.25,
			120.75,
			189.75,
			241.5,
			267.95,
			279.45,
			287.5,
			301.3,
			324.3,
			345
		}
	},
	["creek"] = {
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 5,
		["level"] = 44,
		["bed"] = 41,
		["bank"] = 1.4,
		["outSlope"] = 0.9,
		["xs"] = {
			416.3,
			404.8,
			379.5,
			356.5,
			346.15,
			343
		},
		["zs"] = {
			-516.5,
			-448.5,
			-368,
			-287.5,
			-230,
			-203.1
		}
	},
	["marsh"] = {
		["x"] = -333.5,
		["z"] = 333.5,
		["inner"] = 120.75,
		["outer"] = 189.75,
		["y"] = 5.2,
		["pools"] = nil,
		["pools"] = {
			["wavelength"] = 48.3,
			["threshold"] = 0.1,
			["full"] = 0.34,
			["depth"] = 3.4
		}
	},
	["fields"] = {
		{
			["x"] = 293.25,
			["z"] = 379.5,
			["hx"] = 39.1,
			["hz"] = 27.6,
			["yaw"] = 8
		},
		{
			["x"] = 442.75,
			["z"] = 270.25,
			["hx"] = 29.9,
			["hz"] = 34.5,
			["yaw"] = 0
		},
		{
			["x"] = 189.75,
			["z"] = 373.75,
			["hx"] = 27.6,
			["hz"] = 23,
			["yaw"] = -6
		}
	},
	["furrow"] = {
		["every"] = 6,
		["width"] = 1.6
	},
	["paths"] = {
		{
			["xs"] = {
				0,
				-5.75,
				-28.75,
				-46
			},
			["zs"] = {
				-88,
				-195.5,
				-301.3,
				-365.5
			}
		},
		{
			["xs"] = { 62, 172.5, 271 },
			["zs"] = { -62, -138, -179.1 }
		},
		{
			["xs"] = {
				172.5,
				161,
				207,
				289.3
			},
			["zs"] = {
				-138,
				-207,
				-262.2,
				-242.75
			}
		},
		{
			["xs"] = { 88, 172.5, 219.95 },
			["zs"] = { 0, 9.2, 17.25 }
		},
		{
			["xs"] = {
				62,
				158.7,
				247.25,
				345.75
			},
			["zs"] = {
				62,
				158.7,
				266.8,
				232.1
			}
		},
		{
			["xs"] = { 345.75, 392.2 },
			["zs"] = { 232.1, 347.7 }
		},
		{
			["xs"] = { 0, 0, 0 },
			["zs"] = { 88, 267.95, 348.4 }
		},
		{
			["xs"] = { -62, -184, -270.25 },
			["zs"] = { 62, 189.75, 281.75 }
		},
		{
			["xs"] = { -88, -207, -308.3 },
			["zs"] = { 0, -11.5, -44 }
		},
		{
			["xs"] = { -207, -307.3 },
			["zs"] = { -11.5, -20.4 }
		},
		{
			["xs"] = { -62, -195.5, -307 },
			["zs"] = { -62, -195.5, -307 }
		}
	},
	["path"] = {
		["half"] = 4,
		["edge"] = 1.6,
		["sink"] = 0.35
	},
	["cliffSlope"] = 0.95,
	["cliffDither"] = 0.25,
	["ditherWavelength"] = 14,
	["patchWavelength"] = 40,
	["patchDither"] = 0.16,
	["borderJitter"] = 14,
	["seed"] = "hollowmere",
	["genVersion"] = 1
}
return v1