local v1 = {
	["name"] = "CactusSapling",
	["group"] = "Nature",
	["class"] = "tree",
	["triangles"] = 468,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = { "63805A", "4A6444", "7A966E" },
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Stem",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 264,
	["triangles"] = 468,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.535, -0.6, -0.9749 },
	["hi"] = { 1.1043, 3.6, 0.535 },
	["areas"] = { 23.314, 5.651, 11.485 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 1.5, 0 },
			["size"] = { 1, 4.2, 1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0.804, 1.9, -0.675 },
			["size"] = { 0.6, 1.15, 0.6 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.meta = {
	["height"] = 3.6
}
v1.sockets = {
	{
		["name"] = "Top",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			3.6,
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