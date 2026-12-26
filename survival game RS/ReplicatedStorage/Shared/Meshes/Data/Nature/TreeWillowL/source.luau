local v1 = {
	["name"] = "TreeWillowL",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 860,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"E6E4DE",
		"F8FCE6",
		"D8E0C2",
		"B4BE9E"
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
	["vertices"] = 60,
	["triangles"] = 104,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.0759, -1.792, -4.7745 },
	["hi"] = { 3.5545, 18.4024, 2.4636 },
	["areas"] = { 218.151 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.415,
				7.764,
				-0.149,
				0.9991,
				-0.0433,
				0,
				0.0433,
				0.9989,
				0.0156,
				-0.0007,
				-0.0156,
				0.9999
			},
			["size"] = { 2.067, 19.133, 2.067 }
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
	["lo"] = { -14.2292, 10.4491, -14.2136 },
	["hi"] = { 13.055, 23.6326, 10.1625 },
	["areas"] = {
		[2] = 763.254,
		[3] = 1267.177,
		[4] = 150.16
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-5.532,
				19.46,
				1.202,
				-0.9982,
				-0.0296,
				-0.0513,
				-0.0336,
				0.9962,
				0.08,
				0.0488,
				0.0816,
				-0.9955
			},
			["size"] = { 11.743, 4.319, 10.374 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				3.959,
				19.224,
				2.54,
				0.7958,
				-0.056,
				-0.6029,
				0.0721,
				0.9974,
				0.0026,
				0.6012,
				-0.0455,
				0.7978
			},
			["size"] = { 11.761, 3.939, 10.25 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-0.85,
				17.756,
				-5.387,
				0.3299,
				0.0248,
				0.9437,
				-0.1278,
				0.9916,
				0.0187,
				-0.9353,
				-0.1268,
				0.3303
			},
			["size"] = { 12.395, 4.275, 11.313 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.498,
				21.58,
				-0.179,
				-0.643,
				0.0644,
				-0.7631,
				0.0751,
				0.997,
				0.0208,
				0.7621,
				-0.0439,
				-0.6459
			},
			["size"] = { 11.02, 3.12, 9.86 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-11.402,
				14.927,
				1.301,
				0.0168,
				0.4583,
				-0.8886,
				0,
				0.8887,
				0.4584,
				0.9999,
				-0.0077,
				0.015
			},
			["size"] = { 9.181, 5.611, 3.48 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				9.525,
				15.684,
				4.436,
				0.3225,
				-0.384,
				0.8652,
				0,
				0.914,
				0.4057,
				-0.9466,
				-0.1308,
				0.2947
			},
			["size"] = { 8.701, 3.929, 3.48 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				-0.823,
				13.457,
				-11.584,
				-1,
				-0.0019,
				0.0039,
				0,
				0.9017,
				0.4324,
				-0.0044,
				0.4324,
				-0.9017
			},
			["size"] = { 9.335, 5.177, 3.48 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 23.65,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.271,
	["canopyBase"] = 10.37,
	["canopyRadius"] = 15.35,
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
			-0.0758,
			2.8,
			-0.0272,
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
			23.6518,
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