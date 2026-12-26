local v1 = {
	["name"] = "Hedge",
	["group"] = "Sets",
	["class"] = "kit",
	["triangles"] = 1434,
	["hash"] = "97c82ba11188449a",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"D0DDC0",
		"93A386",
		"AFBE9F",
		"EEF3E4",
		"EDE6DA",
		"B9B2A6"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Leaves",
	["joint"] = nil,
	["tint"] = "Foliage",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 712,
	["triangles"] = 1294,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -7.95, 0, -1.7785 },
	["hi"] = { 7.95, 6.5, 1.7758 },
	["areas"] = {
		396.487,
		56.878,
		32.35,
		110.7
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 2.6, 0 },
			["size"] = { 15.5, 5.2, 3.1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-6,
				5.55,
				0.1,
				0.9976,
				0,
				0.0698,
				0,
				1,
				0,
				-0.0698,
				0,
				0.9976
			},
			["size"] = { 3.6, 1.1, 2.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				-2.6,
				5.75,
				-0.15,
				0.9945,
				0,
				-0.1045,
				0,
				1,
				0,
				0.1045,
				0,
				0.9945
			},
			["size"] = { 3, 1.5, 2.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.6,
				5.45,
				0.2,
				0.9877,
				0,
				0.1564,
				0,
				1,
				0,
				-0.1564,
				0,
				0.9877
			},
			["size"] = { 2.6, 0.9, 2.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = {
				3.6,
				5.7,
				0,
				0.9986,
				0,
				-0.0523,
				0,
				1,
				0,
				0.0523,
				0,
				0.9986
			},
			["size"] = { 3.4, 1.4, 2.9 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				6.4,
				5.5,
				-0.1,
				0.9925,
				0,
				0.1219,
				0,
				1,
				0,
				-0.1219,
				0,
				0.9925
			},
			["size"] = { 2.4, 1, 2.5 }
		}
	}
}
local v4 = {
	["name"] = "Stems",
	["joint"] = nil,
	["tint"] = "Trunk",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -6.9585, 0.0347, -1.3776 },
	["hi"] = { 7.3585, 0.8153, 1.3776 },
	["areas"] = {
		[5] = 2.994,
		[6] = 1.996
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0.7,
				0.425,
				-1.16,
				-0.9558,
				-0.0511,
				-0.2896,
				0.2941,
				-0.1661,
				-0.9412,
				0,
				-0.9848,
				0.1738
			},
			["size"] = { 0.32, 0.32, 0.691 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.meta = {
	["sink"] = 0.3
}
v1.sockets = {}
return v1