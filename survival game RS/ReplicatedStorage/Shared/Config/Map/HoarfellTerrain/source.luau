local v1 = require("./HoarfellSleds")
local v2 = {
	["x"] = -404,
	["z"] = -322,
	["yaw"] = 225
}
local v3 = v2.yaw
local v4 = math.rad(v3)
local v5 = v2.x + math.sin(v4) * 21
local v6 = v2.z + math.cos(v4) * 21
local v7 = {
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			-150,
			-260,
			-360,
			-392
		},
		["zs"] = {
			0,
			-14,
			-40,
			-52
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			-106,
			-200,
			-290,
			-330
		},
		["zs"] = {
			106,
			196,
			280,
			318
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			0,
			12,
			-8,
			-30
		},
		["zs"] = {
			150,
			250,
			330,
			372
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = { 106, 160, 175 },
		["zs"] = { 106, 170, 205 }
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			150,
			212,
			268,
			330
		},
		["zs"] = {
			0,
			-4,
			-18,
			-32
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			106,
			200,
			290,
			352
		},
		["zs"] = {
			-106,
			-196,
			-286,
			-352
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			-106,
			-200,
			-290,
			-350
		},
		["zs"] = {
			-106,
			-196,
			-284,
			-338
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			175,
			203,
			251,
			309,
			365,
			413,
			437,
			418,
			370,
			309,
			245,
			196
		},
		["zs"] = {
			205,
			183,
			168,
			166,
			181,
			216,
			275,
			340,
			388,
			410,
			404,
			384
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = { -290, -360, -440 },
		["zs"] = { 280, 266, 296 }
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = { -330, -300, -250 },
		["zs"] = { 318, 396, 440 }
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = {
			-300,
			-170,
			-60,
			0,
			60,
			170,
			300
		},
		["zs"] = {
			-390,
			-384,
			-394,
			-386,
			-394,
			-384,
			-390
		}
	}
}
for _, v8 in v1.runs do
	local v9 = {}
	local v10 = {}
	for v11 = #v8.xs, 1, -1 do
		local v12 = v8.xs[v11] + 20
		table.insert(v9, v12)
		local v13 = v8.zs[v11]
		table.insert(v10, v13)
	end
	table.insert(v7, {
		["xs"] = nil,
		["zs"] = nil,
		["street"] = false,
		["xs"] = v9,
		["zs"] = v10
	})
end
local v14 = {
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
		"Snow",
		"Glacier",
		"Ice",
		"Slate",
		"Rock",
		"Ground",
		"Sand",
		"Mud",
		"Concrete"
	},
	["base"] = {
		["y"] = 8,
		["rim"] = 12,
		["rimFrom"] = 300,
		["rimTo"] = 511.75,
		["wave"] = nil,
		["ripple"] = nil,
		["wallDamp"] = 40,
		["wall"] = 517.5,
		["wave"] = {
			["amp"] = 2.2,
			["wavelength"] = 180,
			["octaves"] = 3,
			["gain"] = 0.5
		},
		["ripple"] = {
			["amp"] = 0.6,
			["wavelength"] = 43.7
		}
	},
	["calm"] = {
		{
			["x"] = 0,
			["z"] = 0,
			["inner"] = 120,
			["outer"] = 220,
			["factor"] = 0.2
		},
		{
			["x"] = 350,
			["z"] = -30,
			["inner"] = 100,
			["outer"] = 160,
			["factor"] = 0.25
		},
		{
			["x"] = 290,
			["z"] = 300,
			["inner"] = 100,
			["outer"] = 180,
			["factor"] = 0.45
		}
	},
	["ridges"] = {
		{
			["id"] = "runs",
			["xs"] = nil,
			["zs"] = nil,
			["height"] = 44,
			["inner"] = 36,
			["outer"] = 250,
			["noise"] = 0.12,
			["noiseWavelength"] = 90,
			["xs"] = {
				-440,
				-300,
				-170,
				-60,
				60,
				170,
				300,
				440
			},
			["zs"] = {
				-372,
				-378,
				-384,
				-392,
				-392,
				-384,
				-378,
				-372
			}
		}
	},
	["hills"] = {
		{
			["id"] = "array",
			["x"] = 392,
			["z"] = -392,
			["radius"] = 120,
			["height"] = 7,
			["core"] = 0.5
		},
		{
			["id"] = "pinewall_n",
			["x"] = -420,
			["z"] = -150,
			["radius"] = 100,
			["height"] = 9,
			["core"] = 0.2
		},
		{
			["id"] = "pinewall_s",
			["x"] = -380,
			["z"] = 120,
			["radius"] = 90,
			["height"] = 7,
			["core"] = 0.2
		},
		{
			["id"] = "deepwood_w",
			["x"] = -150,
			["z"] = 390,
			["radius"] = 95,
			["height"] = 8,
			["core"] = 0.2
		},
		{
			["id"] = "deepwood_e",
			["x"] = 70,
			["z"] = 430,
			["radius"] = 80,
			["height"] = 6,
			["core"] = 0.25
		},
		{
			["id"] = "basin_swell",
			["x"] = -100,
			["z"] = 105,
			["radius"] = 40,
			["height"] = 3.5,
			["core"] = 0.3
		},
		{
			["id"] = "kestrel_s",
			["x"] = 300,
			["z"] = 190,
			["radius"] = 60,
			["height"] = 6,
			["core"] = 0.3
		},
		{
			["id"] = "kestrel_n",
			["x"] = 300,
			["z"] = -260,
			["radius"] = 60,
			["height"] = 6,
			["core"] = 0.3
		},
		{
			["id"] = "pinewall_c",
			["x"] = -260,
			["z"] = -80,
			["radius"] = 60,
			["height"] = 7,
			["core"] = 0.3
		},
		{
			["id"] = "deepwood_c",
			["x"] = -70,
			["z"] = 270,
			["radius"] = 55,
			["height"] = 6,
			["core"] = 0.3
		},
		{
			["id"] = "basin_se",
			["x"] = 150,
			["z"] = 120,
			["radius"] = 40,
			["height"] = 4,
			["core"] = 0.3
		}
	},
	["highlands"] = {
		{
			["id"] = "teeth",
			["x"] = -440,
			["z"] = -440,
			["inner"] = 60,
			["outer"] = 140,
			["height"] = 8,
			["ridged"] = nil,
			["ridged"] = {
				["amp"] = 3.5,
				["wavelength"] = 60,
				["octaves"] = 3,
				["gain"] = 0.5
			}
		},
		{
			["id"] = "drifts",
			["x"] = -380,
			["z"] = 380,
			["inner"] = 90,
			["outer"] = 170,
			["height"] = 2,
			["ridged"] = nil,
			["ridged"] = {
				["amp"] = 4,
				["wavelength"] = 70,
				["octaves"] = 2,
				["gain"] = 0.45
			}
		}
	},
	["mesas"] = {
		{
			["id"] = "icecave",
			["x"] = nil,
			["z"] = nil,
			["rx"] = 22,
			["rz"] = 20,
			["yaw"] = nil,
			["height"] = 10,
			["edge"] = 6,
			["noise"] = 0.04,
			["noiseWavelength"] = 30,
			["x"] = v5,
			["z"] = v6,
			["yaw"] = v2.yaw
		}
	},
	["cave"] = v2,
	["canyons"] = {
		{
			["id"] = "trench_n",
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 3.5,
			["depth"] = 4.5,
			["wall"] = 4,
			["taper"] = 16,
			["xs"] = {
				210,
				222,
				206,
				218
			},
			["zs"] = {
				-190,
				-130,
				-70,
				-18
			}
		},
		{
			["id"] = "trench_s",
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 3.5,
			["depth"] = 4.5,
			["wall"] = 4,
			["taper"] = 16,
			["xs"] = {
				218,
				206,
				222,
				208
			},
			["zs"] = {
				14,
				66,
				122,
				180
			}
		}
	},
	["grades"] = v1.grades,
	["level"] = 7,
	["lake"] = {
		["x"] = 290,
		["z"] = 300,
		["ra"] = 110,
		["rb"] = 80,
		["depth"] = 8,
		["beach"] = 0.6,
		["inner"] = 0.55,
		["outSlope"] = 0.25,
		["noise"] = 0.06,
		["noiseWavelength"] = 70,
		["frozen"] = true
	},
	["paths"] = v7,
	["path"] = {
		["half"] = 3.5,
		["edge"] = 1.6,
		["sink"] = 0.35,
		["material"] = "Ground"
	},
	["beds"] = {
		["lakeShallow"] = "Glacier",
		["lakeDeep"] = "Ice",
		["wash"] = "Ground",
		["run"] = "Glacier",
		["ice"] = "Ice",
		["iceDrift"] = nil,
		["iceDrift"] = {
			["material"] = "Snow",
			["share"] = 0.22
		}
	},
	["cliffSlope"] = 0.95,
	["cliffDither"] = 0.25,
	["ditherWavelength"] = 14,
	["patchWavelength"] = 40,
	["patchDither"] = 0.16,
	["borderJitter"] = 14,
	["seed"] = "hoarfell",
	["genVersion"] = 1
}
return v14