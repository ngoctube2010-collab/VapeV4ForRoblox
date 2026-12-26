local v1 = {
	["name"] = "IronbarkTonic",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 764,
	["hash"] = "3e19f2bf83be5892",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5E3E26",
		"7C5636",
		"3F2918",
		"B49A6A",
		"8E7850",
		"B48C5C",
		"8F6C44",
		"D9953A",
		"B0711F"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Flask",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 146,
	["triangles"] = 288,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.162, 0.25, -0.162 },
	["hi"] = { 0.162, 0.69, 0.162 },
	["areas"] = { 0.19, 0.08, 0.171 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.405,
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
			["size"] = { 0.31, 0.32, 0.32 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0.625,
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
			["size"] = { 0.13, 0.13, 0.13 }
		}
	}
}
local v4 = {
	["name"] = "Twine",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 138,
	["triangles"] = 264,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.172, 0.324, -0.172 },
	["hi"] = { 0.172, 0.655, 0.172 },
	["areas"] = {
		[4] = 0.26,
		[5] = 0.197
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0.48,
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
			["size"] = { 0.03, 0.344, 0.344 }
		}
	}
}
local v5 = {
	["name"] = "Cork",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 112,
	["triangles"] = 212,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.075, 0.66, -0.075 },
	["hi"] = { 0.0839, 0.797, 0.075 },
	["areas"] = {
		[6] = 0.038,
		[7] = 0.01,
		[8] = 0.041,
		[9] = 0.015
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				0.743,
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
			["size"] = { 0.105, 0.14, 0.14 }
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
			0.8,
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
			0.8,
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