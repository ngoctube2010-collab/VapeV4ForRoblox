local v1 = {
	["name"] = "CrateEmpty",
	["group"] = "Construct",
	["class"] = "set",
	["triangles"] = 152,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"24262A",
		"3B3F44",
		"565B62",
		"0A0A0B",
		"E5322D"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Crate",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 132,
	["triangles"] = 152,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.03, -0.0186, -0.74 },
	["hi"] = { 1.5567, 1.4538, 0.73 },
	["areas"] = {
		14.272,
		9.552,
		7.06,
		1.368,
		0.49,
		0.053
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.65, -0.66 },
			["size"] = { 2, 1.3, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.65, 0.66 },
			["size"] = { 2, 1.3, 0.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -0.96, 0.65, 0 },
			["size"] = { 0.08, 1.3, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.96, 0.65, 0 },
			["size"] = { 0.08, 1.3, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.11, 0 },
			["size"] = { 1.84, 0.02, 1.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 0.05, 0 },
			["size"] = { 2.06, 0.1, 1.46 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				1.32,
				0.72,
				0,
				0.9703,
				-0.2419,
				0,
				0.2419,
				0.9703,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.09, 1.5, 1.44 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0.15, 0.7, -0.71 },
			["size"] = { 0.7, 0.7, 0.02 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {}
return v1