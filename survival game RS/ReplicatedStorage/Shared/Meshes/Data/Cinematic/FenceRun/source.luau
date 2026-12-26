local v1 = {
	["name"] = "FenceRun",
	["group"] = "Cinematic",
	["class"] = "set",
	["triangles"] = 308,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = { "5A4230", "7A5A3C" },
	["joints"] = {}
}
local v2 = {}
local v3 = {
	["name"] = "Fence",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 168,
	["triangles"] = 308,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -8.25, 0, -0.25 },
	["hi"] = { 8.25, 3.4, 0.25 },
	["areas"] = { 33.362, 36.502 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { -8, 1.7, 0 },
			["size"] = { 0.5, 3.4, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 8, 1.7, 0 },
			["size"] = { 0.5, 3.4, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 1.3, 0 },
			["size"] = { 16.4, 0.34, 0.26 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 2.6, 0 },
			["size"] = { 16.4, 0.34, 0.26 }
		}
	}
}
__set_list(v2, 1, {v3})
v1.parts = v2
v1.sockets = {}
return v1