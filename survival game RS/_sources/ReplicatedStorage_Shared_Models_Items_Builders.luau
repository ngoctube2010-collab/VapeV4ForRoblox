local v1 = {}
local v2 = {
	["prims"] = {
		{
			["shape"] = "Ball",
			["size"] = nil,
			["at"] = nil,
			["color"] = "#F4F7FB",
			["size"] = { 0.62, 0.62, 0.62 },
			["at"] = { 0, 0.03, -0.15 }
		},
		{
			["shape"] = "Ball",
			["size"] = nil,
			["at"] = nil,
			["color"] = "#E3EBF4",
			["name"] = "Lump",
			["size"] = { 0.28, 0.28, 0.28 },
			["at"] = { 0.19, 0.17, -0.21 }
		},
		{
			["shape"] = "Ball",
			["size"] = nil,
			["at"] = nil,
			["color"] = "#E3EBF4",
			["name"] = "Lump",
			["size"] = { 0.22, 0.22, 0.22 },
			["at"] = { -0.17, -0.11, -0.06 }
		}
	}
}
local v3 = {
	["Grip"] = {
		["at"] = { 0, 0, 0 }
	},
	["Head"] = {
		["at"] = { 0, 0.34, -0.15 }
	}
}
v2.sockets = v3
v1.Snowball = v2
return table.freeze(v1)