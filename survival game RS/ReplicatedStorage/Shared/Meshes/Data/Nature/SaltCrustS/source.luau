local v1 = {
	["name"] = "SaltCrustS",
	["group"] = "Nature",
	["class"] = "rock",
	["triangles"] = 132,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"E4DFD3",
		"EFEBE1",
		"F8F6F0",
		"D6D0C3"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Crust",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 88,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -2.7541, -1.2702, -2.7569 },
	["hi"] = { 2.7802, 1.3428, 2.6236 },
	["areas"] = {
		38.895,
		22.121,
		2.041,
		18.108
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.225,
				0,
				0.6248,
				0.0128,
				0.7807,
				0.0191,
				0.9993,
				-0.0317,
				-0.7806,
				0.0347,
				0.6241
			},
			["size"] = { 3.256, 1.95, 2.516 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-0.86,
				0.068,
				-0.871,
				0.7112,
				0.4214,
				0.5627,
				0,
				0.8004,
				-0.5995,
				-0.703,
				0.4264,
				0.5692
			},
			["size"] = { 3.558, 2.536, 0.335 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				1.214,
				0.109,
				1.017,
				-0.6423,
				-0.4604,
				-0.6128,
				0,
				0.7995,
				-0.6007,
				0.7665,
				-0.3858,
				-0.5135
			},
			["size"] = { 2.575, 2.619, 0.445 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["height"] = 1.29,
	["radius"] = 2.09,
	["footRadius"] = 1.26,
	["sink"] = 1.2,
	["blocky"] = 1
}
v1.sockets = {
	{
		["name"] = "Hit",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0.6449,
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
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			1.2898,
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