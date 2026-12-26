local v1 = {
	["name"] = "WallCamera",
	["group"] = "Construct",
	["class"] = "dressing",
	["triangles"] = 278,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"565B62",
		"1C1D20",
		"ECEBE6",
		"07080A",
		"FFFFFF"
	},
	["joints"] = {
		{
			["name"] = "Yaw",
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.66,
				-2.45,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		},
		{
			["name"] = "Pitch",
			["parent"] = "Yaw",
			["pivot"] = nil,
			["pivot"] = {
				0,
				-1.22,
				0,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		}
	}
}
local v2 = {}
local v3 = {
	["name"] = "Mount",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 36,
	["triangles"] = 52,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.65, -0.8, -2.7 },
	["hi"] = { 0.65, 1.5, 0 },
	["areas"] = { 11.068 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.35, -0.12 },
			["size"] = { 1.3, 2.3, 0.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.9, -1.45 },
			["size"] = { 0.46, 0.46, 2.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.085,
				-0.985,
				1,
				0,
				0,
				0,
				0.7695,
				-0.6387,
				0,
				0.6387,
				0.7695
			},
			["size"] = { 0.3, 0.22, 1.988 }
		}
	}
}
local v4 = {
	["name"] = "Yoke",
	["joint"] = "Yaw",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 45,
	["triangles"] = 70,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.14, -1.28, -0.36 },
	["hi"] = { 1.14, 0.02, 0.36 },
	["areas"] = { 6.16, 0.941 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				-0.12,
				0,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.28, 0.67, 0.67 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.36, 0 },
			["size"] = { 2.26, 0.18, 0.56 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -1.07, -0.82, 0 },
			["size"] = { 0.14, 0.92, 0.56 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 1.07, -0.82, 0 },
			["size"] = { 0.14, 0.92, 0.56 }
		}
	}
}
local v5 = {
	["name"] = "Head",
	["joint"] = "Pitch",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 85,
	["triangles"] = 146,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.97, -0.66, -2.43 },
	["hi"] = { 0.97, 0.8, 1.13 },
	["areas"] = {
		[1] = 20.457,
		[3] = 8.053,
		[4] = 14.564,
		[5] = 0.337
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, -0.45 },
			["size"] = { 1.72, 1.32, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.74, -0.68 },
			["size"] = { 1.94, 0.12, 3.5 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				-0.06,
				-2.15,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 0.34, 0.819, 0.819 }
		}
	}
}
local v6 = {
	["name"] = "Tally",
	["joint"] = "Pitch",
	["tint"] = "Light",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 8,
	["triangles"] = 10,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 0.41, 0.3, -2.03 },
	["hi"] = { 0.59, 0.42, -1.97 },
	["areas"] = {
		[6] = 0.058
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = { 0.5, 0.36, -2 },
			["size"] = { 0.18, 0.12, 0.06 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Lens",
		["joint"] = "Pitch",
		["frame"] = nil,
		["frame"] = {
			0,
			-0.62,
			-4.77,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	},
	{
		["name"] = "Tally",
		["joint"] = "Pitch",
		["frame"] = nil,
		["frame"] = {
			0.5,
			-0.2,
			-4.49,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	}
}
return v1