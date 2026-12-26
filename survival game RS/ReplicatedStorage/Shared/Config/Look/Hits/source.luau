local v1 = require("../Palette")
local v2 = v1.Ember
local v3 = {
	{ 0, 0.6 },
	{ 0.08, 0 },
	{ 0.55, 0.25 },
	{ 1, 1 }
}
local v4 = {
	{ 0, 0 },
	{ 0.4, 0.15 },
	{ 1, 1 }
}
local function v6(p5)
	return {
		{ 0, p5 * 0.4 },
		{ 0.1, p5 },
		{ 1, 0 }
	}
end
local v7 = {}
local v8 = {
	["facesCamera"] = true,
	["fp"] = nil,
	["layers"] = nil,
	["fp"] = {
		["core"] = true,
		["secondary"] = true
	},
	["layers"] = {
		{
			["role"] = "secondary",
			["texture"] = "sparkStreak",
			["count"] = 10,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 180,
			["drag"] = 15,
			["color"] = "#FFFFFF",
			["flat"] = true,
			["brightness"] = 2,
			["facing"] = "along",
			["rotation"] = 90,
			["zOffset"] = 1,
			["potato"] = true,
			["life"] = { 0.25, 0.35 },
			["size"] = {
				{ 0, 0 },
				{ 0.25, 0.94 },
				{ 1, 0 }
			},
			["alpha"] = {
				{ 0, 0 },
				{ 1, 0 }
			},
			["speed"] = { 14, 23.4 }
		},
		{
			["role"] = "core",
			["texture"] = "hitCube",
			["count"] = 8,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 180,
			["drag"] = 15,
			["color"] = "#FFFFFF",
			["flat"] = true,
			["brightness"] = 2,
			["facing"] = "camera",
			["spin"] = 600,
			["zOffset"] = 1.5,
			["life"] = { 0.35, 0.45 },
			["size"] = {
				{ 0, 0 },
				{ 0.4, 0.39 },
				{ 1, 0 }
			},
			["alpha"] = {
				{ 0, 0 },
				{ 1, 0 }
			},
			["speed"] = { 13, 22.75 }
		}
	}
}
v7.hit = v8
local v9 = {
	["facesCamera"] = true,
	["fp"] = nil,
	["light"] = nil,
	["layers"] = nil,
	["fp"] = {
		["secondary"] = true
	},
	["light"] = {
		["brightness"] = 4,
		["range"] = 14,
		["s"] = 0.28,
		["color"] = nil,
		["color"] = v2
	},
	["layers"] = {
		{
			["role"] = "tertiary",
			["texture"] = "puffToonSheet",
			["count"] = 6,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 90,
			["drag"] = 3,
			["rise"] = 3,
			["color"] = "#E6E1D6",
			["facing"] = "camera",
			["spin"] = 60,
			["life"] = { 0.45, 0.6 },
			["size"] = {
				{ 0, 1.2 },
				{ 0.12, 2.6 },
				{ 1, 3.8 }
			},
			["alpha"] = {
				{ 0, 0.5 },
				{ 0.12, 0.3 },
				{ 0.6, 0.55 },
				{ 1, 1 }
			},
			["speed"] = { 6, 10 }
		},
		{
			["role"] = "secondary",
			["texture"] = "shardSheet",
			["count"] = 6,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 80,
			["drag"] = 4,
			["hot"] = "#FFFFFF",
			["color"] = nil,
			["emit"] = true,
			["facing"] = "camera",
			["spin"] = 240,
			["cells"] = true,
			["zOffset"] = 0.5,
			["potato"] = true,
			["life"] = { 0.35, 0.55 },
			["size"] = {
				{ 0, 0.4 },
				{ 0.1, 0.9 },
				{ 1, 0.3 }
			},
			["alpha"] = v3,
			["speed"] = { 16, 28 },
			["color"] = v2
		},
		{
			["role"] = "shape",
			["texture"] = "impactSheet",
			["count"] = 1,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["hot"] = "#FFFFFF",
			["color"] = nil,
			["emit"] = true,
			["facing"] = "camera",
			["spin"] = 0.01,
			["zOffset"] = 1,
			["life"] = { 0.22, 0.24 },
			["size"] = {
				{ 0, 3 },
				{ 1, 4.8 }
			},
			["alpha"] = {
				{ 0, 0.15 },
				{ 0.6, 0.3 },
				{ 1, 1 }
			},
			["color"] = v2
		},
		{
			["role"] = "core",
			["texture"] = "impactStar",
			["count"] = 1,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["hot"] = "#FFFFFF",
			["color"] = nil,
			["flat"] = true,
			["facing"] = "camera",
			["spin"] = 0.01,
			["zOffset"] = 2,
			["life"] = { 0.17, 0.19 },
			["size"] = {
				{ 0, 1.2 },
				{ 0.08, 3.6 },
				{ 0.5, 3.2 },
				{ 1, 2.2 }
			},
			["alpha"] = {
				{ 0, 0 },
				{ 0.5, 0.1 },
				{ 1, 1 }
			},
			["color"] = v2
		}
	}
}
v7.kill = v9
local v10 = {}
local v11 = {
	["layers"] = {
		{
			["role"] = "tertiary",
			["texture"] = "dustSoft",
			["count"] = 3,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 50,
			["drag"] = 3,
			["rise"] = 1.5,
			["color"] = "#8C7A5E",
			["facing"] = "camera",
			["spin"] = 30,
			["life"] = { 0.6, 0.9 },
			["size"] = {
				{ 0, 0.8 },
				{ 1, 2.4 }
			},
			["alpha"] = {
				{ 0, 0.45 },
				{ 0.12, 0.35 },
				{ 1, 1 }
			},
			["speed"] = { 2, 5 }
		},
		{
			["role"] = "secondary",
			["texture"] = "rockSheet",
			["count"] = 5,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 45,
			["rise"] = -70,
			["color"] = "#6E5A43",
			["facing"] = "camera",
			["spin"] = 300,
			["cells"] = true,
			["life"] = { 0.4, 0.6 },
			["size"] = {
				{ 0, 0.32 },
				{ 1, 0.24 }
			},
			["alpha"] = {
				{ 0, 0 },
				{ 0.8, 0 },
				{ 1, 1 }
			},
			["speed"] = { 10, 16 }
		},
		{
			["role"] = "core",
			["texture"] = "puffToonSheet",
			["count"] = 2,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 30,
			["drag"] = 2,
			["color"] = "#A8957A",
			["facing"] = "camera",
			["spin"] = 40,
			["zOffset"] = 0.5,
			["life"] = { 0.22, 0.28 },
			["size"] = {
				{ 0, 0.6 },
				{ 0.15, 1.4 },
				{ 1, 1.8 }
			},
			["alpha"] = {
				{ 0, 0.25 },
				{ 0.2, 0.15 },
				{ 1, 1 }
			},
			["speed"] = { 3, 5 }
		}
	}
}
v10.dirt = v11
local v12 = {
	["layers"] = {
		{
			["role"] = "secondary",
			["texture"] = "rockSheet",
			["count"] = 5,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 45,
			["rise"] = -60,
			["color"] = "#8A6646",
			["facing"] = "camera",
			["spin"] = 360,
			["cells"] = true,
			["life"] = { 0.35, 0.55 },
			["size"] = {
				{ 0, 0.26 },
				{ 1, 0.2 }
			},
			["alpha"] = {
				{ 0, 0 },
				{ 0.8, 0 },
				{ 1, 1 }
			},
			["speed"] = { 10, 15 }
		},
		{
			["role"] = "core",
			["texture"] = "puffToonSheet",
			["count"] = 2,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 30,
			["drag"] = 2,
			["color"] = "#C2A887",
			["facing"] = "camera",
			["spin"] = 40,
			["zOffset"] = 0.5,
			["life"] = { 0.22, 0.28 },
			["size"] = {
				{ 0, 0.5 },
				{ 0.15, 1.2 },
				{ 1, 1.6 }
			},
			["alpha"] = {
				{ 0, 0.25 },
				{ 0.2, 0.15 },
				{ 1, 1 }
			},
			["speed"] = { 3, 5 }
		}
	}
}
v10.wood = v12
local v13 = {
	["layers"] = {
		{
			["role"] = "tertiary",
			["texture"] = "dustSoft",
			["count"] = 2,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 50,
			["drag"] = 3,
			["rise"] = 1,
			["color"] = nil,
			["facing"] = "camera",
			["spin"] = 30,
			["life"] = { 0.5, 0.8 },
			["size"] = {
				{ 0, 0.7 },
				{ 1, 2 }
			},
			["alpha"] = {
				{ 0, 0.5 },
				{ 0.12, 0.4 },
				{ 1, 1 }
			},
			["speed"] = { 2, 4 },
			["color"] = v1.Rarity.COMMON
		},
		{
			["role"] = "secondary",
			["texture"] = "rockSheet",
			["count"] = 5,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 45,
			["rise"] = -70,
			["color"] = nil,
			["facing"] = "camera",
			["spin"] = 300,
			["cells"] = true,
			["life"] = { 0.35, 0.55 },
			["size"] = {
				{ 0, 0.24 },
				{ 1, 0.18 }
			},
			["alpha"] = {
				{ 0, 0 },
				{ 0.8, 0 },
				{ 1, 1 }
			},
			["speed"] = { 11, 17 },
			["color"] = v1.ConcreteWall
		},
		{
			["role"] = "secondary",
			["texture"] = "sparkStreak",
			["count"] = 3,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 50,
			["drag"] = 8,
			["hot"] = "#FFFFFF",
			["color"] = "#FFC98A",
			["emit"] = true,
			["facing"] = "along",
			["rotation"] = 90,
			["zOffset"] = 0.5,
			["life"] = { 0.1, 0.18 },
			["size"] = v6(0.6),
			["alpha"] = v3,
			["speed"] = { 20, 30 }
		},
		{
			["role"] = "core",
			["texture"] = "flareBurst",
			["count"] = 1,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["color"] = "#FFE9CC",
			["emit"] = true,
			["brightness"] = 1.5,
			["facing"] = "camera",
			["spin"] = 30,
			["zOffset"] = 1,
			["life"] = { 0.06, 0.08 },
			["size"] = {
				{ 0, 0.4 },
				{ 0.15, 1.2 },
				{ 1, 0.7 }
			},
			["alpha"] = v4
		}
	}
}
v10.stone = v13
local v14 = {
	["layers"] = {
		{
			["role"] = "secondary",
			["texture"] = "sparkStreak",
			["count"] = 10,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 55,
			["drag"] = 5,
			["rise"] = -45,
			["hot"] = "#FFFFFF",
			["color"] = nil,
			["emit"] = true,
			["facing"] = "along",
			["rotation"] = 90,
			["zOffset"] = 0.5,
			["potato"] = true,
			["life"] = { 0.2, 0.38 },
			["size"] = v6(0.7),
			["alpha"] = v3,
			["speed"] = { 24, 40 },
			["color"] = v1.HazardAmber
		},
		{
			["role"] = "shape",
			["texture"] = "ringThin",
			["count"] = 1,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["hot"] = "#FFFFFF",
			["color"] = "#FFD27A",
			["emit"] = true,
			["facing"] = "flat",
			["zOffset"] = 1,
			["life"] = { 0.14, 0.18 },
			["size"] = {
				{ 0, 0.3 },
				{ 0.3, 1.5 },
				{ 1, 1.9 }
			},
			["alpha"] = {
				{ 0, 0.3 },
				{ 0.3, 0.2 },
				{ 1, 1 }
			},
			["speed"] = { 0.01, 0.01 }
		},
		{
			["role"] = "core",
			["texture"] = "flareBurst",
			["count"] = 1,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["hot"] = "#FFFFFF",
			["color"] = nil,
			["emit"] = true,
			["brightness"] = 2,
			["facing"] = "camera",
			["spin"] = 30,
			["zOffset"] = 1.5,
			["life"] = { 0.07, 0.09 },
			["size"] = {
				{ 0, 0.5 },
				{ 0.12, 1.6 },
				{ 1, 0.9 }
			},
			["alpha"] = v4,
			["color"] = v1.HazardAmber
		}
	}
}
v10.metal = v14
local v15 = {
	["layers"] = {
		{
			["role"] = "secondary",
			["texture"] = "puffToonSheet",
			["count"] = 4,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 25,
			["drag"] = 2,
			["rise"] = -25,
			["color"] = "#E8F4F8",
			["facing"] = "camera",
			["spin"] = 40,
			["potato"] = true,
			["life"] = { 0.3, 0.4 },
			["size"] = {
				{ 0, 0.4 },
				{ 0.15, 1 },
				{ 1, 1.5 }
			},
			["alpha"] = {
				{ 0, 0.3 },
				{ 0.2, 0.2 },
				{ 1, 1 }
			},
			["speed"] = { 8, 13 }
		},
		{
			["role"] = "shape",
			["texture"] = "ringSheet",
			["count"] = 1,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["color"] = nil,
			["facing"] = "flat",
			["zOffset"] = 0.5,
			["life"] = { 0.3, 0.35 },
			["size"] = {
				{ 0, 0.6 },
				{ 1, 2.6 }
			},
			["alpha"] = {
				{ 0, 0.35 },
				{ 0.5, 0.45 },
				{ 1, 1 }
			},
			["speed"] = { 0.01, 0.01 },
			["color"] = v1.GlassTube
		}
	}
}
v10.water = v15
local v16 = {
	["layers"] = {
		{
			["role"] = "tertiary",
			["texture"] = "dustSoft",
			["count"] = 3,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 60,
			["drag"] = 3,
			["rise"] = -1,
			["color"] = "#EEF3F8",
			["facing"] = "camera",
			["spin"] = 30,
			["life"] = { 0.6, 0.9 },
			["size"] = {
				{ 0, 1 },
				{ 1, 2.6 }
			},
			["alpha"] = {
				{ 0, 0.45 },
				{ 0.12, 0.3 },
				{ 1, 1 }
			},
			["speed"] = { 2, 4 }
		},
		{
			["role"] = "secondary",
			["texture"] = "glintSoft",
			["count"] = 4,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 70,
			["drag"] = 3,
			["rise"] = -10,
			["color"] = "#FFFFFF",
			["emit"] = true,
			["facing"] = "camera",
			["spin"] = 90,
			["zOffset"] = 0.5,
			["life"] = { 0.3, 0.5 },
			["size"] = {
				{ 0, 0.2 },
				{ 0.15, 0.45 },
				{ 1, 0 }
			},
			["alpha"] = v3,
			["speed"] = { 6, 10 }
		},
		{
			["role"] = "core",
			["texture"] = "puffToonSheet",
			["count"] = 4,
			["life"] = nil,
			["size"] = nil,
			["alpha"] = nil,
			["speed"] = nil,
			["spread"] = 70,
			["drag"] = 3,
			["color"] = "#F4F8FC",
			["facing"] = "camera",
			["spin"] = 40,
			["zOffset"] = 0.3,
			["potato"] = true,
			["life"] = { 0.3, 0.4 },
			["size"] = {
				{ 0, 1 },
				{ 0.15, 2 },
				{ 1, 2.8 }
			},
			["alpha"] = {
				{ 0, 0.15 },
				{ 0.2, 0.1 },
				{ 1, 1 }
			},
			["speed"] = { 6, 9 }
		}
	}
}
v10.snow = v16
local v17 = {
	["swing"] = {
		["hueAt"] = 0.18,
		["deep"] = 0.3,
		["alphaMid"] = nil,
		["widthMid"] = nil,
		["minLength"] = 0.05,
		["texture"] = "glowSoft",
		["core"] = nil,
		["alphaMid"] = {
			["at"] = 0.5,
			["value"] = 0.7
		},
		["widthMid"] = {
			["at"] = 0.45,
			["share"] = 0.6
		},
		["core"] = {
			["from"] = 0.72,
			["life"] = 0.55,
			["alpha"] = 0.6,
			["lightEmission"] = 0.4
		}
	},
	["projectile"] = {
		["lightEmission"] = 0.6,
		["hueAt"] = 0.2,
		["alphaMid"] = nil,
		["colors"] = nil,
		["spear"] = nil,
		["alphaMid"] = {
			["at"] = 0.4,
			["share"] = 0.75
		},
		["colors"] = {
			["arrow"] = "#F0ECE2",
			["dart"] = "#F0ECE2",
			["barbed_arrow"] = "#7DB8EE",
			["fire_arrow"] = "#FFA040"
		},
		["spear"] = {
			["width"] = 0.22,
			["lifetime"] = 0.22,
			["alpha"] = 0.45
		}
	}
}
return table.freeze({
	["body"] = v7,
	["world"] = v10,
	["tiers"] = {
		["counts"] = nil,
		["others"] = 0.7,
		["lights"] = nil,
		["firstPerson"] = 0.5,
		["firstPersonFull"] = 14,
		["counts"] = {
			["High"] = 1,
			["Mid"] = 1,
			["Low"] = 0.6,
			["Potato"] = 0
		},
		["lights"] = {
			["High"] = 3,
			["Mid"] = 2,
			["Low"] = 1,
			["Potato"] = 0
		}
	},
	["trails"] = v17
})