local v1 = {
	["name"] = "CaptainsSabre",
	["group"] = "Items",
	["class"] = "held",
	["triangles"] = 943,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E939A",
		"D5D8DC",
		"4E535B",
		"B08A45",
		"84672F",
		"684A32",
		"2E2622",
		"6E2F24",
		"8E3E2E"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Hilt",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 340,
	["triangles"] = 632,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.094, -0.6479, -0.3833 },
	["hi"] = { 0.094, 0.5112, 0.2 },
	["areas"] = {
		[4] = 0.572,
		[5] = 0.146,
		[6] = 0.461,
		[7] = 0.756
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0,
				-0.04,
				0.07,
				0,
				1,
				0,
				0.2516,
				0,
				-0.9678,
				-0.9678,
				0,
				-0.2516
			},
			["size"] = { 0.107, 0.083, 1.033 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 6,
			["cframe"] = {
				0,
				-0.025,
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
			["size"] = { 0.87, 0.154, 0.154 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, -0.54, 0 },
			["size"] = { 0.12, 0.218, 0.218 }
		}
	}
}
local v4 = {
	["name"] = "Blade",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 99,
	["triangles"] = 179,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.046, 0.5, -0.1528 },
	["hi"] = { 0.046, 3.7, 0.6225 },
	["areas"] = { 1.82, 0.487, 1.148 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 1.03, 0.038 },
			["size"] = { 0.08, 1.14, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.15, 0.187 },
			["size"] = { 0.08, 1.1, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 3.2, 0.458 },
			["size"] = { 0.08, 1, 0.3 }
		}
	}
}
local v5 = {
	["name"] = "Rag",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.08, -1.2121, -0.1258 },
	["hi"] = { 0.08, -0.55, 0.2456 },
	["areas"] = {
		[8] = 0.261,
		[9] = 0.251
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = { 0, -0.62, 0 },
			["size"] = { 0.16, 0.14, 0.16 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5})
v1.parts = v2
v1.meta = {
	["blade"] = 3.24
}
v1.sockets = {
	{
		["name"] = "Grip",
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
		["frame"] = nil,
		["frame"] = {
			0,
			-0.5,
			0,
			0,
			0,
			-1,
			0,
			1,
			0,
			1,
			0,
			0
		}
	},
	{
		["name"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			2.4,
			0.0523,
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
		["name"] = "Tip",
		["frame"] = nil,
		["frame"] = {
			0,
			3.7,
			0.62,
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
	}
}
return v1