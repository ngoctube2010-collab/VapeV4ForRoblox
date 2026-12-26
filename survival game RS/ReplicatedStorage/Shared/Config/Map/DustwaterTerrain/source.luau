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
	["bulk"] = "Sandstone",
	["materials"] = nil,
	["base"] = nil,
	["calm"] = nil,
	["hills"] = nil,
	["highlands"] = nil,
	["mesas"] = nil,
	["canyons"] = nil,
	["level"] = 4,
	["lake"] = nil,
	["paths"] = nil,
	["path"] = nil,
	["beds"] = nil,
	["cliffSlope"] = 0.95,
	["cliffDither"] = 0.25,
	["ditherWavelength"] = 14,
	["patchWavelength"] = 40,
	["patchDither"] = 0.16,
	["borderJitter"] = 14,
	["seed"] = "dustwater",
	["genVersion"] = 1,
	["materials"] = {
		"Sand",
		"Sandstone",
		"Ground",
		"Rock",
		"Salt",
		"Mud",
		"Grass",
		"LeafyGrass",
		"Slate"
	},
	["base"] = {
		["y"] = 8,
		["rim"] = 18,
		["rimFrom"] = 280,
		["rimTo"] = 511.75,
		["wave"] = nil,
		["ripple"] = nil,
		["wallDamp"] = 40,
		["wall"] = 517.5,
		["wave"] = {
			["amp"] = 2,
			["wavelength"] = 200,
			["octaves"] = 3,
			["gain"] = 0.5
		},
		["ripple"] = {
			["amp"] = 0.5,
			["wavelength"] = 43.7
		}
	},
	["calm"] = {
		{
			["x"] = 0,
			["z"] = 0,
			["inner"] = 140,
			["outer"] = 210,
			["factor"] = 0.1
		}
	},
	["hills"] = {
		{
			["id"] = "boothill",
			["x"] = -240,
			["z"] = 230,
			["radius"] = 45,
			["height"] = 8,
			["core"] = 0.3
		},
		{
			["id"] = "ranch_rise",
			["x"] = 0,
			["z"] = 430,
			["radius"] = 70,
			["height"] = 3,
			["core"] = 0.4
		},
		{
			["id"] = "spoil1",
			["x"] = 84,
			["z"] = -326,
			["radius"] = 7,
			["height"] = 3,
			["core"] = 0.4
		},
		{
			["id"] = "spoil2",
			["x"] = 80,
			["z"] = -398,
			["radius"] = 7,
			["height"] = 3,
			["core"] = 0.4
		}
	},
	["highlands"] = {
		{
			["id"] = "dunes",
			["x"] = 340,
			["z"] = -340,
			["inner"] = 110,
			["outer"] = 200,
			["height"] = 2,
			["ridged"] = nil,
			["ridged"] = {
				["amp"] = 7,
				["wavelength"] = 64,
				["octaves"] = 2,
				["gain"] = 0.45
			}
		}
	},
	["mesas"] = {
		{
			["id"] = "M1",
			["x"] = -400,
			["z"] = -40,
			["rx"] = 70,
			["rz"] = 50,
			["yaw"] = 20,
			["height"] = 34,
			["edge"] = 8,
			["noise"] = 0.06,
			["noiseWavelength"] = 60
		},
		{
			["id"] = "M2",
			["x"] = -330,
			["z"] = 110,
			["rx"] = 40,
			["rz"] = 30,
			["yaw"] = -15,
			["height"] = 26,
			["edge"] = 6,
			["noise"] = 0.06,
			["noiseWavelength"] = 60
		},
		{
			["id"] = "M3",
			["x"] = -360,
			["z"] = -330,
			["rx"] = 85,
			["rz"] = 60,
			["yaw"] = 35,
			["height"] = 30,
			["edge"] = 10,
			["noise"] = 0.06,
			["noiseWavelength"] = 60
		},
		{
			["id"] = "M4",
			["x"] = 120,
			["z"] = -380,
			["rx"] = 22,
			["rz"] = 22,
			["yaw"] = 0,
			["height"] = 40,
			["edge"] = 5,
			["noise"] = 0.06,
			["noiseWavelength"] = 60
		},
		{
			["id"] = "M5",
			["x"] = 250,
			["z"] = 150,
			["rx"] = 26,
			["rz"] = 20,
			["yaw"] = 30,
			["height"] = 18,
			["edge"] = 5,
			["noise"] = 0.06,
			["noiseWavelength"] = 60
		}
	},
	["canyons"] = {
		{
			["id"] = "C1",
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 12,
			["depth"] = 16,
			["wall"] = 10,
			["taper"] = 70,
			["xs"] = {
				-280,
				-170,
				-60,
				60,
				170,
				260
			},
			["zs"] = {
				-260,
				-240,
				-270,
				-250,
				-230,
				-250
			}
		},
		{
			["id"] = "C2",
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 6,
			["depth"] = 5.5,
			["wall"] = 8,
			["taper"] = 40,
			["xs"] = {
				245,
				180,
				80,
				-40,
				-160,
				-260,
				-360
			},
			["zs"] = {
				340,
				300,
				320,
				300,
				280,
				300,
				260
			}
		}
	},
	["lake"] = {
		["x"] = 300,
		["z"] = 300,
		["ra"] = 45,
		["rb"] = 38,
		["depth"] = 6,
		["beach"] = 1,
		["inner"] = 0.5,
		["outSlope"] = 0.8,
		["noise"] = 0.05,
		["noiseWavelength"] = 60
	},
	["paths"] = {
		{
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 9,
			["xs"] = {
				-200,
				-100,
				0,
				100,
				200,
				300,
				400
			},
			["zs"] = {
				0,
				2,
				0,
				-2,
				0,
				6,
				4
			}
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 7,
			["xs"] = { 0, 0 },
			["zs"] = { 0, -112 }
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = { 0, 4, -4 },
			["zs"] = { -146, -190, -234 }
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = {
				-60,
				-170,
				-305,
				-295
			},
			["zs"] = {
				-60,
				-170,
				-230,
				-305
			}
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = { -200, -290 },
			["zs"] = { 0, -30 }
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = { -60, -160, -220 },
			["zs"] = { 60, 160, 215 }
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = { 0, 10, -10 },
			["zs"] = { 60, 230, 390 }
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = { 60, 160, 240 },
			["zs"] = { 60, 160, 245 }
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = {
				60,
				170,
				290,
				300
			},
			["zs"] = {
				-60,
				-170,
				-215,
				-310
			}
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = {
				4.6,
				8,
				8,
				26
			},
			["zs"] = {
				-287.6,
				-300,
				-355,
				-368
			}
		},
		{
			["xs"] = nil,
			["zs"] = nil,
			["street"] = false,
			["xs"] = {
				8,
				-60,
				-92,
				-105
			},
			["zs"] = {
				-302,
				-304,
				-325,
				-386
			}
		}
	},
	["path"] = {
		["half"] = 3.5,
		["edge"] = 1.6,
		["sink"] = 0.35,
		["material"] = "Ground"
	},
	["beds"] = {
		["lakeShallow"] = "Sand",
		["lakeDeep"] = "Mud",
		["wash"] = "Sand"
	}
}
return v1