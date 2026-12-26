local v1 = {
	["name"] = "JunglePalmL",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 492,
	["hash"] = "59b1478c4e6b385b",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"FFFFFF",
		"C8C2B8",
		"B3BFA0",
		"F6FBE6",
		"D6E0C2",
		"B9AE9C"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Trunk",
	["joint"] = nil,
	["tint"] = "Trunk",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 92,
	["triangles"] = 148,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.7446, -0.8112, -1.6897 },
	["hi"] = { 4.477, 24.099, 0.7446 },
	["areas"] = {
		[1] = 96.858,
		[2] = 19.516,
		[6] = 9.24
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				1.681,
				11.891,
				-0.284,
				0.9914,
				0.1311,
				0,
				-0.1311,
				0.9911,
				0.0223,
				0.0029,
				-0.0221,
				0.9998
			},
			["size"] = { 0.996, 25.633, 0.996 }
		}
	}
}
local v4 = {
	["name"] = "Canopy",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 204,
	["triangles"] = 344,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.0635, 19.6437, -8.0196 },
	["hi"] = { 10.6607, 25.6364, 7.8529 },
	["areas"] = {
		[3] = 37.421,
		[4] = 127.703,
		[5] = 127.254
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				3.361,
				24.5,
				-0.567,
				0.9711,
				0,
				0.2388,
				0.0236,
				0.9951,
				-0.0961,
				-0.2377,
				0.099,
				0.9663
			},
			["size"] = { 2.4, 2, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				0.123,
				22.994,
				-2.039,
				-0.8208,
				-0.3938,
				0.4138,
				-0.4326,
				0.9016,
				0,
				-0.373,
				-0.179,
				-0.9104
			},
			["size"] = { 8.89, 0.45, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0.447,
				22.394,
				2.19,
				-0.6297,
				-0.362,
				-0.6873,
				-0.4983,
				0.867,
				0,
				0.5959,
				0.3425,
				-0.7264
			},
			["size"] = { 10.255, 0.45, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				4.954,
				23.021,
				3.178,
				0.3619,
				0.1492,
				-0.9202,
				-0.3813,
				0.9245,
				0,
				0.8507,
				0.3509,
				0.3914
			},
			["size"] = { 9.805, 0.45, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				6.539,
				22.571,
				0.87,
				0.7778,
				0.4747,
				-0.412,
				-0.521,
				0.8536,
				0,
				0.3517,
				0.2146,
				0.9112
			},
			["size"] = { 9.172, 0.45, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				6.048,
				22.781,
				-3.516,
				0.607,
				0.292,
				0.7391,
				-0.4335,
				0.9012,
				0,
				-0.6661,
				-0.3204,
				0.6736
			},
			["size"] = { 9.853, 0.45, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				1.903,
				22.872,
				-3.821,
				-0.364,
				-0.1866,
				0.9125,
				-0.4562,
				0.8899,
				0,
				-0.812,
				-0.4163,
				-0.409
			},
			["size"] = { 9.015, 0.45, 2.9 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["height"] = 25.64,
	["cutHeight"] = 1.6,
	["trunkRadius"] = 0.644,
	["canopyBase"] = 19.64,
	["canopyRadius"] = 11.76,
	["blocky"] = 1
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
			0.1098,
			2.8,
			-0.0185,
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
			25.6388,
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