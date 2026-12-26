local v1 = {
	["name"] = "MinePortal",
	["group"] = "Cinematic",
	["class"] = "set",
	["triangles"] = 1352,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6F6A63",
		"55514B",
		"665040",
		"7A6248",
		"2E2B28",
		"503F30",
		"4A4642",
		"A48660"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Support",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 768,
	["triangles"] = 1352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.1867, 0, -7.45 },
	["hi"] = { 1.1867, 12.05, 7.45 },
	["areas"] = {
		23.446,
		10.852,
		213.685,
		24.616,
		49.495,
		48.896,
		2.56,
		6.296
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.25,
				-6.345,
				0.9945,
				0,
				-0.1045,
				0,
				1,
				0,
				0.1045,
				0,
				0.9945
			},
			["size"] = { 2.2, 0.5, 2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				5.4,
				-6.123,
				1,
				0,
				0,
				0,
				0.999,
				-0.0454,
				0,
				0.0454,
				0.999
			},
			["size"] = { 1.6, 9.81, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				9.025,
				-4.259,
				-1,
				0,
				0,
				0,
				0.6243,
				-0.7811,
				0,
				-0.7811,
				-0.6243
			},
			["size"] = { 0.85, 0.85, 3.592 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.25,
				6.345,
				0.9945,
				0,
				0.1045,
				0,
				1,
				0,
				-0.1045,
				0,
				0.9945
			},
			["size"] = { 2.2, 0.5, 2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				5.4,
				6.123,
				1,
				0,
				0,
				0,
				0.999,
				0.0454,
				0,
				-0.0454,
				0.999
			},
			["size"] = { 1.6, 9.81, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				9.025,
				4.259,
				1,
				0,
				0,
				0,
				0.6243,
				-0.7811,
				0,
				0.7811,
				0.6243
			},
			["size"] = { 0.85, 0.85, 3.592 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 11, 0 },
			["size"] = { 1.6, 1.4, 14.8 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Lantern",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			9.74,
			1.2,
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