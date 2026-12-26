local v1 = {
	["name"] = "Beacon",
	["group"] = "Construct",
	["class"] = "dressing",
	["triangles"] = 110,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"565B62",
		"FFFFFF",
		"1C1D20"
	},
	["joints"] = {
		{
			["name"] = "Spin",
			["pivot"] = nil,
			["pivot"] = {
				0,
				0,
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
	["name"] = "Base",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 40,
	["triangles"] = 46,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.6, -1.1, -0.62 },
	["hi"] = { 0.6, 0.34, 0.9 },
	["areas"] = { 6.629, 1.534 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.17,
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
			["size"] = { 0.34, 1.117, 1.117 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.08, 0.14 },
			["size"] = { 1.2, 0.16, 1.52 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.63, 0.82 },
			["size"] = { 1.1, 0.94, 0.16 }
		}
	}
}
local v4 = {
	["name"] = "Core",
	["tint"] = "Light",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 12,
	["triangles"] = 12,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.3464, 0.3, -0.4 },
	["hi"] = { 0.3464, 1.1, 0.4 },
	["areas"] = {
		[3] = 1.92
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.7,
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
			["size"] = { 0.8, 0.76, 0.76 }
		}
	}
}
local v5 = {
	["name"] = "Shade",
	["joint"] = "Spin",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 35,
	["triangles"] = 52,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.5023, 0.36, -0.58 },
	["hi"] = { 0.52, 1.32, 0.58 },
	["areas"] = {
		[1] = 1.246,
		[2] = 0.458,
		[4] = 2.561
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				1.21,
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
			["size"] = { 0.22, 1.08, 1.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.73, 0.3 },
			["size"] = { 1, 0.74, 0.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Light",
		["frame"] = nil,
		["frame"] = {
			0,
			0.7,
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
	},
	{
		["name"] = "Wall",
		["frame"] = nil,
		["frame"] = {
			0,
			-0.63,
			0.9,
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