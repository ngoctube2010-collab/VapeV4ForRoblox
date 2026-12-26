local v1 = {
	["name"] = "TreeAcacia",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 624,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFFFFF",
		"F6F8F2",
		"D3DACC",
		"AFB8A6"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trunk",
	["joint"] = nil,
	["tint"] = "Trunk",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 84,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.4142, -1.792, -5.0477 },
	["hi"] = { 1.4142, 16.626, 5.845 },
	["areas"] = { 194.606 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.006,
				7.473,
				0.264,
				1,
				-0.0007,
				0,
				0.0007,
				0.9996,
				-0.0285,
				0,
				0.0285,
				0.9996
			},
			["size"] = { 2.107, 18.538, 2.107 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 280,
	["triangles"] = 540,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -11.5031, 14.141, -15.2763 },
	["hi"] = { 10.1187, 21.9011, 15.9454 },
	["areas"] = {
		[2] = 1305.937,
		[3] = 770.277,
		[4] = 304.757
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.583,
				17.633,
				-5.566,
				0.0892,
				-0.0041,
				0.996,
				-0.0033,
				1,
				0.0044,
				-0.996,
				-0.0037,
				0.0892
			},
			["size"] = { 18.167, 3.6, 15.13 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0.433,
				17.557,
				6.39,
				0.0047,
				-0.0001,
				-1,
				0.0164,
				0.9999,
				0,
				0.9999,
				-0.0164,
				0.0047
			},
			["size"] = { 18.995, 3.6, 14.327 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-6.577,
				20.4,
				0.459,
				-0.9998,
				-0.0181,
				-0.008,
				-0.0181,
				0.9998,
				0.0042,
				0.0079,
				0.0044,
				-1
			},
			["size"] = { 9.747, 2.8, 8.328 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				3.291,
				15.6,
				5.48,
				0.5453,
				0.0026,
				-0.8383,
				0.0056,
				1,
				0.0067,
				0.8382,
				-0.0083,
				0.5452
			},
			["size"] = { 10.245, 2.8, 9.813 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				3.64,
				20.4,
				-5.585,
				0.5202,
				-0.0017,
				0.854,
				0,
				1,
				0.002,
				-0.854,
				-0.001,
				0.5202
			},
			["size"] = { 10.697, 2.8, 8.263 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 21.91,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.241,
	["canopyBase"] = 14.14,
	["canopyRadius"] = 17.62,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Cut",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.6,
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
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			-0.0015,
			2.8,
			0.0632,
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
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			21.9056,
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
return v1