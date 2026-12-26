local v1 = {
	["name"] = "MetalSpear",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 420,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"4F3A28",
		"3E2E20",
		"8A6646",
		"3C4046",
		"737980",
		"CDD2D7",
		"585D64"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Shaft",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 140,
	["triangles"] = 252,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.112, -0.112, -3.3008 },
	["hi"] = { 0.112, 0.112, 2.3 },
	["areas"] = { 3.009, 0.155, 0.699 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				-0.525,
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
			["size"] = { 5.55, 0.167, 0.167 }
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
			["size"] = { 0.62, 0.211, 0.211 }
		}
	}
}
local v4 = {
	["name"] = "Head",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 90,
	["triangles"] = 168,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.23, -0.1068, -4.55 },
	["hi"] = { 0.23, 0.1068, -3.1 },
	["areas"] = {
		[4] = 0.297,
		[5] = 0.05,
		[6] = 0.118,
		[7] = 0.444
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 0, -4.05 },
			["size"] = { 0.414, 0.08, 1 }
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
			-4.55,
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
			-4.55,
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