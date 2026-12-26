local v1 = {
	["name"] = "Floodlight",
	["group"] = "Construct",
	["class"] = "kit",
	["triangles"] = 590,
	["hash"] = "2df3391131ba4d8c",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"565B62",
		"17181A",
		"07080A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Mount",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 148,
	["triangles"] = 254,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.8, -0.75, -2.4 },
	["hi"] = { 1.8, 0.75, 0 },
	["areas"] = { 14.431, 0.229, 0.782 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, -0.1 },
			["size"] = { 1.5, 1.5, 0.2 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, -1 },
			["size"] = { 0.6, 0.6, 1.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, -1.85 },
			["size"] = { 3.6, 0.4, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, -2.15 },
			["size"] = { 3.6, 0.5, 0.9 }
		}
	}
}
local v4 = {
	["name"] = "Housing",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 190,
	["triangles"] = 336,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.62, -1.2805, -4.1147 },
	["hi"] = { 1.62, 1.1451, -1.229 },
	["areas"] = {
		[1] = 29.902,
		[2] = 14.81,
		[4] = 8.574
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				-2.4,
				1,
				0,
				0,
				0,
				0.788,
				0.6157,
				0,
				-0.6157,
				0.788
			},
			["size"] = { 3, 2, 1.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.192,
				-3.844,
				1,
				0,
				0,
				0,
				0.788,
				0.6157,
				0,
				-0.6157,
				0.788
			},
			["size"] = { 3.1, 0.12, 0.64 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-1.5,
				0.015,
				-3.681,
				1,
				0,
				0,
				0,
				0.788,
				0.6157,
				0,
				-0.6157,
				0.788
			},
			["size"] = { 0.1, 0.42, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				1.5,
				0.015,
				-3.681,
				1,
				0,
				0,
				0,
				0.788,
				0.6157,
				0,
				-0.6157,
				0.788
			},
			["size"] = { 0.1, 0.42, 0.6 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["tilt"] = -38
}
v1.sockets = {
	{
		["name"] = "Lens",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			-0.4433,
			-2.9674,
			1,
			0,
			0,
			0,
			0.788,
			0.6157,
			0,
			-0.6157,
			0.788
		}
	}
}
return v1