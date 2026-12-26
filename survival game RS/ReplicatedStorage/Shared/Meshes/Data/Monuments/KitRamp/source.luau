local v1 = {
	["name"] = "KitRamp",
	["group"] = "Monuments",
	["class"] = "ruin",
	["triangles"] = 848,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E8A82",
		"6F6C66",
		"A39F96",
		"3F4347",
		"7A4B34",
		"5A5750"
	},
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Deck",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 326,
	["triangles"] = 568,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -4.5, -0.0406, -18 },
	["hi"] = { 4.5, 12.1606, 18 },
	["areas"] = {
		354.636,
		1205.526,
		354.636,
		57.515,
		23.006
	},
	["prims"] = {
		{
			["shape"] = "Wedge",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 6, 0 },
			["size"] = { 9, 12, 36 }
		}
	}
}
local v4 = {
	["name"] = "Kerbs",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 160,
	["triangles"] = 280,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -5.02, 0.0482, -18.0066 },
	["hi"] = { 5.02, 13.4518, 18.3066 },
	["areas"] = {
		[2] = 377.211,
		[6] = 24.048
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				-4.7,
				6.75,
				0.15,
				-1,
				0,
				0,
				0,
				0.9518,
				-0.3066,
				0,
				-0.3066,
				-0.9518
			},
			["size"] = { 0.6, 2, 37.507 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				4.7,
				6.75,
				0.15,
				-1,
				0,
				0,
				0,
				0.9518,
				-0.3066,
				0,
				-0.3066,
				-0.9518
			},
			["size"] = { 0.6, 2, 37.507 }
		}
	}
}
__set_list(v2, 1, {v3, v4})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "foot",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			0,
			-18,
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
		["name"] = "top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			12,
			18,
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