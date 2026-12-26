local v1 = {
	["name"] = "Cactus",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 1008,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"63805A",
		"4A6444",
		"7A966E",
		"E9D9A8"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trunk",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 152,
	["triangles"] = 252,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.185, -1.288, -1.185 },
	["hi"] = { 1.185, 15.5, 1.185 },
	["areas"] = { 159.985, 25.792, 55.795 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 7.106, 0 },
			["size"] = { 2.3, 16.788, 2.3 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 440,
	["triangles"] = 756,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.4189, 5.4, -1.2546 },
	["hi"] = { 5.2652, 15.83, 1.9474 },
	["areas"] = {
		136.48,
		14.854,
		30.784,
		3.341
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				2.215,
				6.2,
				-0.21,
				0.9955,
				0,
				0.0943,
				0,
				1,
				0,
				-0.0943,
				0,
				0.9955
			},
			["size"] = { 5.25, 1.6, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 4.43, 8.4, -0.42 },
			["size"] = { 1.6, 6, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-1.832,
				8.8,
				0.591,
				-0.9517,
				0,
				-0.3071,
				0,
				1,
				0,
				0.3071,
				0,
				-0.9517
			},
			["size"] = { 4.57, 1.44, 1.44 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -3.664, 10.39, 1.182 },
			["size"] = { 1.44, 4.62, 1.44 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 15.5,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 1.388,
	["canopyBase"] = 5.4,
	["canopyRadius"] = 5.25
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
			0,
			2.8,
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
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			15.5,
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