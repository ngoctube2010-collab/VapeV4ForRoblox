local v1 = {
	["name"] = "TreeDead",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 320,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = { "E4DFD6", "F6F3EC" },
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trunk",
	["joint"] = nil,
	["tint"] = "Trunk",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 196,
	["triangles"] = 320,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.0951, -1.288, -3.9942 },
	["hi"] = { 3.5591, 15.968, 2.6341 },
	["areas"] = { 149.574, 6.582 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.22,
				6.106,
				0.142,
				0.9996,
				0.0298,
				0,
				-0.0298,
				0.9994,
				-0.0192,
				-0.0006,
				0.0192,
				0.9998
			},
			["size"] = { 1.268, 14.797, 1.268 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				1.656,
				9.2,
				-1.773,
				0.86,
				0.5103,
				0,
				-0.343,
				0.578,
				0.7404,
				0.3778,
				-0.6368,
				0.6721
			},
			["size"] = { 0.503, 5.882, 0.503 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-1.819,
				11.6,
				0.378,
				0.7599,
				-0.65,
				0,
				0.6455,
				0.7546,
				-0.1182,
				0.0768,
				0.0898,
				0.993
			},
			["size"] = { 0.456, 6.096, 0.456 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				1.522,
				13,
				1.234,
				0.8597,
				0.5109,
				0,
				-0.4429,
				0.7452,
				-0.4985,
				-0.2547,
				0.4285,
				0.8669
			},
			["size"] = { 0.409, 5.099, 0.409 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["height"] = 15.8,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.881,
	["canopyBase"] = 7.5,
	["canopyRadius"] = 4.82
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
			0.0652,
			2.8,
			0.042,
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
			15.8,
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