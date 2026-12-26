local v1 = {
	["name"] = "KitStairs",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 728,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3F4347",
		"5C6166",
		"7A4B34",
		"B8902F",
		"5C3826"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Flight",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 224,
	["triangles"] = 392,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.15, 0.0573, -8.08 },
	["hi"] = { 3.15, 12.4427, 8.3264 },
	["areas"] = {
		[2] = 301.218,
		[3] = 39.186
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				5.94,
				0.2,
				-1,
				0,
				0,
				0,
				0.8,
				-0.6,
				0,
				-0.6,
				-0.8
			},
			["size"] = { 6, 0.9, 19 }
		}
	}
}
local v4 = {
	["name"] = "Rails",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 192,
	["triangles"] = 336,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.16, 0, -8.1 },
	["hi"] = { 3.16, 15.664, 8.1 },
	["areas"] = {
		[1] = 21.627,
		[4] = 22.883,
		[5] = 22.883
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-3.06,
				7.8,
				0,
				-1,
				0,
				0,
				0,
				0.8,
				-0.6,
				0,
				-0.6,
				-0.8
			},
			["size"] = { 0.3, 3.6, 20 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				3.06,
				7.8,
				0,
				-1,
				0,
				0,
				0,
				0.8,
				-0.6,
				0,
				-0.6,
				-0.8
			},
			["size"] = { 0.3, 3.6, 20 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "foot",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-8,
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
		["name"] = "top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			12,
			8,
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