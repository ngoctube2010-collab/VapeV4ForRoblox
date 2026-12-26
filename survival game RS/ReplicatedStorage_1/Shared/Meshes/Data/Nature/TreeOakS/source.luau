local v1 = {
	["name"] = "TreeOakS",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 840,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFFFFF",
		"F6F8F2",
		"AFB8A6",
		"D3DACC"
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
	["lo"] = { -3.4388, -1.064, -0.8895 },
	["hi"] = { 2.9949, 9.1331, 1.1502 },
	["areas"] = { 56.648 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.095,
				4.94,
				-0.053,
				0.9999,
				-0.0158,
				0,
				0.0158,
				0.9998,
				0.0088,
				-0.0001,
				-0.0088,
				1
			},
			["size"] = { 1.152, 12.01, 1.152 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 392,
	["triangles"] = 756,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.7374, 6.9318, -4.1115 },
	["hi"] = { 7.4811, 13.1058, 4.5314 },
	["areas"] = {
		[2] = 264.261,
		[3] = 125.182,
		[4] = 166.334
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-3.626,
				9.295,
				1.059,
				-0.8904,
				0.0479,
				-0.4527,
				0.0803,
				0.9954,
				-0.0526,
				0.448,
				-0.0832,
				-0.8901
			},
			["size"] = { 5.671, 2.791, 4.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-1.813,
				10.999,
				1.028,
				-0.5531,
				-0.0336,
				-0.8324,
				-0.0219,
				0.9994,
				-0.0258,
				0.8328,
				0.004,
				-0.5535
			},
			["size"] = { 4.287, 2.407, 4.418 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-5.646,
				8.428,
				2.32,
				-0.9949,
				0.0626,
				0.0794,
				0.0515,
				0.9895,
				-0.135,
				-0.087,
				-0.1302,
				-0.9877
			},
			["size"] = { 3.823, 2.411, 3.584 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-4.3,
				9.713,
				-0.988,
				-0.499,
				0.0295,
				-0.8661,
				0.0822,
				0.9965,
				-0.0134,
				0.8627,
				-0.0779,
				-0.4997
			},
			["size"] = { 4.074, 2.395, 3.481 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				3.165,
				9.777,
				-0.757,
				-0.9444,
				-0.0917,
				-0.3157,
				-0.1023,
				0.9946,
				0.0171,
				0.3124,
				0.0484,
				-0.9487
			},
			["size"] = { 5.196, 3.081, 4.743 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				1.941,
				11.656,
				-1.119,
				-0.6232,
				-0.0054,
				-0.782,
				0.0288,
				0.9991,
				-0.0298,
				0.7815,
				-0.0411,
				-0.6225
			},
			["size"] = { 4.256, 2.672, 4.387 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				5.306,
				8.602,
				-1.184,
				-0.9879,
				-0.1444,
				-0.0572,
				-0.148,
				0.9869,
				0.0639,
				0.0473,
				0.0716,
				-0.9963
			},
			["size"] = { 3.884, 2.606, 3.813 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 13.12,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.699,
	["canopyBase"] = 6.89,
	["canopyRadius"] = 8.77,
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
			-0.0269,
			2.8,
			-0.015,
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
			13.1176,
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