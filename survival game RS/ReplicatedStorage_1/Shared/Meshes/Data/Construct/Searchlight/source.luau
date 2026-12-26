local v1 = {
	["name"] = "Searchlight",
	["group"] = "Construct",
	["class"] = "dressing",
	["triangles"] = 356,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"3B3F44",
		"565B62",
		"1C1D20",
		"FFFFFF"
	},
	["joints"] = {
		{
			["name"] = "Yaw",
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.25,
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
			["name"] = "Pitch",
			["parent"] = "Yaw",
			["pivot"] = nil,
			["pivot"] = {
				0,
				2.15,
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
}
local v2 = {}
local v3 = {
	["name"] = "Base",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 40,
	["triangles"] = 64,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.1548, 0, -1.1548 },
	["hi"] = { 1.1548, 1.25, 1.1548 },
	["areas"] = { 5.035, 2.344, 2.02 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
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
			["size"] = { 1.25, 2.403, 2.403 }
		}
	}
}
local v4 = {
	["name"] = "Yoke",
	["joint"] = "Yaw",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 66,
	["triangles"] = 116,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.81, 0, -0.7853 },
	["hi"] = { 1.81, 2.35, 0.7853 },
	["areas"] = { 14.588, 5.231 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = {
				0,
				0.11,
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
			["size"] = { 0.22, 1.634, 1.634 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.32, 0 },
			["size"] = { 3.6, 0.26, 0.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -1.7, 1.3, 0 },
			["size"] = { 0.22, 2.1, 0.7 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 1.7, 1.3, 0 },
			["size"] = { 0.22, 2.1, 0.7 }
		}
	}
}
local v5 = {
	["name"] = "Drum",
	["joint"] = "Pitch",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 97,
	["triangles"] = 152,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.6, -1.432, -2.45 },
	["hi"] = { 1.6, 1.7, 1.55 },
	["areas"] = { 28.688, 12.985, 4.227 },
	["prims"] = {
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				0,
				-0.45,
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
			["size"] = { 4, 2.98, 2.98 }
		}
	}
}
local v6 = {
	["name"] = "Lens",
	["joint"] = "Pitch",
	["tint"] = "Light",
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 17,
	["triangles"] = 24,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.2195, -1.2195, -2.44 },
	["hi"] = { 1.2195, 1.2195, -2.35 },
	["areas"] = {
		[4] = 5.256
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
				-2.395,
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
			["size"] = { 0.09, 2.538, 2.538 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Beam",
		["joint"] = "Pitch",
		["frame"] = nil,
		["frame"] = {
			0,
			3.4,
			-2.45,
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