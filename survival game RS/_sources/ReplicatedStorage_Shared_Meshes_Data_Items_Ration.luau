local v1 = {
	["name"] = "Ration",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 624,
	["hash"] = "2f9ad97ea3162a39",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"F2F0EA",
		"8E8D88",
		"C9C8C2",
		"1C1D20",
		"3B3F44",
		"6E747B",
		"E5322D"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Case",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 240,
	["triangles"] = 432,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.3125, 0.3, -0.2201 },
	["hi"] = { 0.3125, 0.689, 0.2201 },
	["areas"] = {
		1.281,
		0.353,
		0.277,
		0.123
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.48,
				0,
				0.9781,
				0,
				0.2079,
				0,
				1,
				0,
				-0.2079,
				0,
				0.9781
			},
			["size"] = { 0.58, 0.36, 0.34 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.675,
				0,
				0.9781,
				0,
				0.2079,
				0,
				1,
				0,
				-0.2079,
				0,
				0.9781
			},
			["size"] = { 0.5, 0.03, 0.26 }
		}
	}
}
local v4 = {
	["name"] = "Band",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 84,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 0.0998, 0.294, -0.2084 },
	["hi"] = { 0.2327, 0.616, 0.1377 },
	["areas"] = {
		[5] = 0.286,
		[6] = 0.005
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0.166,
				0.48,
				-0.035,
				0.9781,
				0,
				0.2079,
				0,
				1,
				0,
				-0.2079,
				0,
				0.9781
			},
			["size"] = { 0.08, 0.36, 0.38 }
		}
	}
}
local v5 = {
	["name"] = "Tab",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 56,
	["triangles"] = 108,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { 0.0572, 0.681, -0.1468 },
	["hi"] = { 0.2066, 0.703, -0.0413 },
	["areas"] = {
		[7] = 0.024
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = {
				0.124,
				0.7,
				-0.088,
				0.9781,
				0,
				0.2079,
				0,
				1,
				0,
				-0.2079,
				0,
				0.9781
			},
			["size"] = { 0.14, 0.03, 0.1 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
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
	},
	{
		["name"] = "Support",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			-0.3,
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
		["name"] = "Mouth",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.69,
			0,
			1,
			0,
			0,
			0,
			0,
			-1,
			0,
			1,
			0
		}
	},
	{
		["name"] = "Head",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.69,
			-0.15,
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