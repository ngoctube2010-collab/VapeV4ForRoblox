local v1 = {
	["name"] = "OreCart",
	["group"] = "Cinematic",
	["class"] = "set",
	["triangles"] = 516,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"5A4230",
		"2A2D31",
		"8A4B2A",
		"3B3F44",
		"E08A3C",
		"9CC8E0",
		"E8D24A"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Cart",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 296,
	["triangles"] = 516,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.6, 0, -4 },
	["hi"] = { 1.6, 3.4685, 4 },
	["areas"] = {
		23.387,
		18.339,
		30.338,
		18.507,
		9.59,
		4.621,
		1.667
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.1, 0 },
			["size"] = { 3.2, 0.2, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { -1, 0.3, 0 },
			["size"] = { 0.18, 0.2, 8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 1, 0.3, 0 },
			["size"] = { 0.18, 0.2, 8 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = { 0, 1.75, 0 },
			["size"] = { 2.4, 1.6, 3 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {}
return v1