local v1 = {
	["name"] = "WoodenSpear",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 344,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"6A4E36",
		"4F3A28",
		"B49A6A",
		"8A6C4C",
		"2E2622"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shaft",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 147,
	["triangles"] = 266,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.115, -0.1153, -3.3513 },
	["hi"] = { 0.115, 0.115, 2.3 },
	["areas"] = { 3.019, 0.155, 0.715 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				-0.55,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 5.6, 0.166, 0.166 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0,
				0.12,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.6, 0.215, 0.215 }
		}
	}
}
local v4 = {
	["name"] = "Point",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 36,
	["triangles"] = 78,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.084, -0.084, -4.25 },
	["hi"] = { 0.084, 0.084, -3.03 },
	["areas"] = {
		[4] = 0.212,
		[5] = 0.244
	},
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				0,
				-3.19,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.32, 0.167, 0.167 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				0,
				-3.8,
				0,
				0,
				-1,
				0,
				1,
				0,
				1,
				0,
				0
			},
			["size"] = { 0.9, 0.086, 0.086 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Grip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			0,
			-1,
			0,
			0,
			0,
			0,
			-1,
			0,
			-1,
			0
		}
	},
	{
		["name"] = "Support",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-1.45,
			-1,
			0,
			0,
			0,
			0,
			-1,
			0,
			-1,
			0
		}
	},
	{
		["name"] = "Tip",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-4.25,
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
		["name"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-4.25,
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