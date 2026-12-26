local v1 = {
	{
		["xs"] = { 0, 7.3, 51.3 },
		["zs"] = { -92, -196.7, -295.4 }
	},
	{
		["xs"] = { 65, 140, 185.6 },
		["zs"] = { -65, -140, -237.8 }
	},
	{
		["xs"] = { 92, 192, 247.2 },
		["zs"] = { 0, 0, 17.9 }
	},
	{
		["xs"] = { 65, 140, 236.6 },
		["zs"] = { 65, 140, 181 }
	},
	{
		["xs"] = {
			0,
			3.7,
			-28.7,
			-27.6
		},
		["zs"] = {
			92,
			197.9,
			297.8,
			330
		}
	},
	{
		["xs"] = {
			-65,
			-141.4,
			-237.4,
			-278.4
		},
		["zs"] = {
			65,
			141.4,
			186.2,
			230
		}
	},
	{
		["xs"] = {
			-92,
			-198,
			-299.5,
			-359.5
		},
		["zs"] = {
			0,
			0,
			36.9,
			36.9
		}
	},
	{
		["xs"] = {
			-65,
			-140,
			-185.6,
			-213.9
		},
		["zs"] = {
			-65,
			-140,
			-237.8,
			-266.1
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 4,
		["xs"] = {
			245,
			260,
			304,
			330
		},
		["zs"] = {
			-70,
			-60,
			-60,
			-50
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 3,
		["xs"] = {
			250,
			262,
			306,
			330
		},
		["zs"] = {
			70,
			75,
			75,
			70
		}
	},
	{
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 5,
		["xs"] = {
			330,
			322,
			325,
			325,
			335,
			330
		},
		["zs"] = {
			-185,
			-120,
			-50,
			70,
			160,
			215
		}
	}
}
for _, v15 in (function() -- name: ring
	local v2 = {}
	local v3 = {}
	for v4 = 0, 24 do
		local v5 = v4 % 2 == 0 and 245 or 255
		local v6 = v4 * 15
		local v7 = math.rad(v6)
		local v8 = v5 * math.sin(v7) * 10 + 0.5
		local v9 = math.floor(v8) / 10
		table.insert(v2, v9)
		local v10 = -v5 * math.cos(v7) * 10 + 0.5
		local v11 = math.floor(v10) / 10
		table.insert(v3, v11)
	end
	local v12 = {}
	for v13 = 1, 23, 2 do
		local v14 = {
			["xs"] = { v2[v13], v2[v13 + 1], v2[v13 + 2] },
			["zs"] = { v3[v13], v3[v13 + 1], v3[v13 + 2] }
		}
		table.insert(v12, v14)
	end
	return v12
end)() do
	table.insert(v1, v15)
end
table.insert(v1, {
	["xs"] = nil,
	["zs"] = nil,
	["street"] = false,
	["xs"] = { 185.6, 258.7 },
	["zs"] = { -237.8, -306 }
})
local v16 = {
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
	["materials"] = nil,
	["base"] = nil,
	["calm"] = nil,
	["hills"] = nil,
	["plateau"] = nil,
	["level"] = 4,
	["lake"] = nil,
	["stream"] = nil,
	["creek"] = nil,
	["marsh"] = nil,
	["paths"] = nil,
	["path"] = nil,
	["beds"] = nil,
	["cliffSlope"] = 0.95,
	["cliffDither"] = 0.25,
	["ditherWavelength"] = 14,
	["patchWavelength"] = 40,
	["patchDither"] = 0.16,
	["borderJitter"] = 14,
	["seed"] = "rootfall",
	["genVersion"] = 1,
	["materials"] = {
		"Grass",
		"LeafyGrass",
		"Ground",
		"Mud",
		"Sand",
		"Rock",
		"Slate",
		"Asphalt",
		"Pavement",
		"Concrete",
		"Cobblestone",
		"Brick"
	},
	["base"] = {
		["y"] = 8,
		["rim"] = 10,
		["rimFrom"] = 300,
		["rimTo"] = 511.75,
		["wave"] = nil,
		["ripple"] = nil,
		["wallDamp"] = 40,
		["wall"] = 517.5,
		["wave"] = {
			["amp"] = 1.2,
			["wavelength"] = 172.5,
			["octaves"] = 3,
			["gain"] = 0.5
		},
		["ripple"] = {
			["amp"] = 0.4,
			["wavelength"] = 43.7
		}
	},
	["calm"] = {
		{
			["x"] = 0,
			["z"] = 0,
			["inner"] = 120,
			["outer"] = 200,
			["factor"] = 0.1
		}
	},
	["hills"] = {
		{
			["id"] = "gardens",
			["x"] = -340,
			["z"] = -330,
			["radius"] = 110,
			["height"] = 14,
			["core"] = 0.35
		},
		{
			["id"] = "temple_mound",
			["x"] = 0,
			["z"] = 390,
			["radius"] = 70,
			["height"] = 4,
			["core"] = 0.4
		}
	},
	["plateau"] = {
		["topY"] = 38,
		["noise"] = 1,
		["noiseWavelength"] = 51.75,
		["west0"] = 180,
		["west1"] = 250,
		["edgeZ"] = -200,
		["edgeNoise"] = 4,
		["edgeWavelength"] = 80.5,
		["gentle"] = 70,
		["cliff"] = 8,
		["cliffFrom"] = 250,
		["cliffTo"] = 290
	},
	["lake"] = {
		["x"] = 350,
		["z"] = 340,
		["ra"] = 105,
		["rb"] = 85,
		["depth"] = 10,
		["beach"] = 1,
		["inner"] = 0.6,
		["outSlope"] = 0.9,
		["noise"] = 0.04,
		["noiseWavelength"] = 80.5
	},
	["stream"] = {
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 10,
		["bed"] = 0,
		["bank"] = 2.5,
		["outSlope"] = 0.4,
		["xs"] = {
			285,
			284,
			282,
			284,
			288,
			300,
			322
		},
		["zs"] = {
			-190,
			-100,
			0,
			100,
			180,
			250,
			300
		}
	},
	["creek"] = {
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 5,
		["level"] = 36,
		["bed"] = 33,
		["bank"] = 1.4,
		["outSlope"] = 0.9,
		["xs"] = {
			300,
			296,
			290,
			286
		},
		["zs"] = {
			-516.5,
			-420,
			-300,
			-212
		}
	},
	["marsh"] = {
		["x"] = -340,
		["z"] = 340,
		["inner"] = 110,
		["outer"] = 170,
		["y"] = 5.2,
		["pools"] = nil,
		["pools"] = {
			["wavelength"] = 58,
			["threshold"] = 0.08,
			["full"] = 0.32,
			["depth"] = 3
		}
	},
	["paths"] = v1,
	["path"] = {
		["half"] = 6,
		["edge"] = 2,
		["sink"] = 0.25,
		["material"] = "Asphalt",
		["overgrowth"] = nil,
		["overgrowth"] = {
			["material"] = "LeafyGrass",
			["share"] = 0.22,
			["wavelength"] = 26
		}
	},
	["beds"] = {
		["stream"] = "Cobblestone",
		["streamBank"] = "Cobblestone",
		["lakeShallow"] = "Sand",
		["lakeDeep"] = "Mud",
		["marsh"] = "Mud",
		["creek"] = "Rock"
	}
}
return v16