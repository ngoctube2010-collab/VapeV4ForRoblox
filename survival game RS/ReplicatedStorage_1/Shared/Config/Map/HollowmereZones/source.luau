local v1 = {
	["zones"] = nil,
	["seeds"] = nil,
	["cornucopia"] = nil,
	["lake"] = nil,
	["brookway"] = nil,
	["caveP"] = 10,
	["pitP"] = 9,
	["raster"] = nil,
	["zones"] = {
		{
			["id"] = "cornucopia",
			["name"] = "THE CORNUCOPIA",
			["surface"] = "Grass",
			["secondary"] = "Grass",
			["share"] = 0,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "meadow",
			["density"] = 1.6,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Flowers",
					["weight"] = 0.7
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "pinewood",
			["name"] = "PINEWOOD",
			["surface"] = "LeafyGrass",
			["secondary"] = "Ground",
			["share"] = 0.2,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "taiga",
			["density"] = 27,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PineL",
					["weight"] = 0.3
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.27
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.11
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.2
				},
				{
					["kind"] = "Log",
					["weight"] = 0.04
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.05
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.03
				}
			}
		},
		{
			["id"] = "falls",
			["name"] = "THE FALLS",
			["surface"] = "Grass",
			["secondary"] = "LeafyGrass",
			["share"] = 0.5,
			["soil"] = "Rock",
			["stone"] = "Rock",
			["tint"] = "forest",
			["density"] = 12,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PineL",
					["weight"] = 0.25
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.22
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.12
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.13
				},
				{
					["kind"] = "BoulderL",
					["weight"] = 0.06
				},
				{
					["kind"] = "Outcrop",
					["weight"] = 0.05
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.17
				}
			}
		},
		{
			["id"] = "lake",
			["name"] = "MERE LAKE",
			["surface"] = "Grass",
			["secondary"] = "LeafyGrass",
			["share"] = 0.25,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "meadow",
			["density"] = 7,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "WillowM",
					["weight"] = 0.2
				},
				{
					["kind"] = "OakS",
					["weight"] = 0.14
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.08
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.22
				},
				{
					["kind"] = "Flowers",
					["weight"] = 0.26
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "goldfields",
			["name"] = "GOLDFIELDS",
			["surface"] = "Grass",
			["secondary"] = "Grass",
			["share"] = 0,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "meadow",
			["density"] = 4.5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "OakL",
					["weight"] = 0.16
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.14
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.26
				},
				{
					["kind"] = "Flowers",
					["weight"] = 0.34
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "outpost",
			["name"] = "THE OUTPOST",
			["surface"] = "Ground",
			["secondary"] = "LeafyGrass",
			["share"] = 0.5,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "blight",
			["density"] = 3.2,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "DeadTree",
					["weight"] = 0.3
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.3
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.25
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.15
				}
			}
		},
		{
			["id"] = "fenmarsh",
			["name"] = "FENMARSH",
			["surface"] = "LeafyGrass",
			["secondary"] = "Mud",
			["share"] = 0.4,
			["soil"] = "Mud",
			["stone"] = "Rock",
			["tint"] = "marsh",
			["density"] = 13,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "DeadTree",
					["weight"] = 0.3
				},
				{
					["kind"] = "WillowL",
					["weight"] = 0.12
				},
				{
					["kind"] = "WillowS",
					["weight"] = 0.16
				},
				{
					["kind"] = "Reeds",
					["weight"] = 0.3
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.12
				}
			}
		},
		{
			["id"] = "greyrock",
			["name"] = "GREYROCK",
			["surface"] = "Grass",
			["secondary"] = "Slate",
			["share"] = 0.3,
			["soil"] = "Slate",
			["stone"] = "Slate",
			["tint"] = "crags",
			["density"] = 9,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PineM",
					["weight"] = 0.17
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.12
				},
				{
					["kind"] = "Outcrop",
					["weight"] = 0.12
				},
				{
					["kind"] = "BoulderL",
					["weight"] = 0.18
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.23
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.18
				}
			}
		},
		{
			["id"] = "ruins",
			["name"] = "THE RUINS",
			["surface"] = "Grass",
			["secondary"] = "Cobblestone",
			["share"] = 0.16,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "forest",
			["density"] = 9,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Flowers",
					["weight"] = 0.12
				},
				{
					["kind"] = "OakL",
					["weight"] = 0.18
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.26
				},
				{
					["kind"] = "OakS",
					["weight"] = 0.12
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.2
				},
				{
					["kind"] = "Rubble",
					["weight"] = 0.08
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.06
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "brookway",
			["name"] = "BROOKWAY",
			["surface"] = "Grass",
			["secondary"] = "LeafyGrass",
			["share"] = 0.3,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "meadow",
			["density"] = 9,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "WillowM",
					["weight"] = 0.18
				},
				{
					["kind"] = "WillowS",
					["weight"] = 0.12
				},
				{
					["kind"] = "Reeds",
					["weight"] = 0.2
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.2
				},
				{
					["kind"] = "Flowers",
					["weight"] = 0.22
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.08
				}
			}
		},
		{
			["id"] = "cave",
			["name"] = "UNDERGROUND"
		},
		{
			["id"] = "pit",
			["name"] = "THE PIT"
		}
	},
	["seeds"] = {
		{
			["zone"] = "pinewood",
			["x"] = 11.5,
			["z"] = -345
		},
		{
			["zone"] = "falls",
			["x"] = 356.5,
			["z"] = -379.5
		},
		{
			["zone"] = "lake",
			["x"] = 379.5,
			["z"] = -34.5
		},
		{
			["zone"] = "goldfields",
			["x"] = 333.5,
			["z"] = 322
		},
		{
			["zone"] = "outpost",
			["x"] = 0,
			["z"] = 379.5
		},
		{
			["zone"] = "fenmarsh",
			["x"] = -333.5,
			["z"] = 333.5
		},
		{
			["zone"] = "greyrock",
			["x"] = -368,
			["z"] = 11.5
		},
		{
			["zone"] = "ruins",
			["x"] = -333.5,
			["z"] = -333.5
		}
	},
	["cornucopia"] = {
		["x"] = 0,
		["z"] = 0,
		["radius"] = 161,
		["priority"] = 4
	},
	["lake"] = {
		["margin"] = 0.12,
		["northZ"] = -193.1,
		["priority"] = 3
	},
	["brookway"] = {
		["xs"] = nil,
		["zs"] = nil,
		["half"] = 29.9,
		["priority"] = 2,
		["xs"] = {
			247.25,
			195.5,
			132.25,
			69,
			0,
			-69,
			-138,
			-207,
			-266.8
		},
		["zs"] = {
			63.25,
			120.75,
			189.75,
			241.5,
			267.95,
			279.45,
			287.5,
			301.3,
			322
		}
	},
	["raster"] = {
		["cell"] = 25,
		["minY"] = -60,
		["maxY"] = 260
	}
}
return v1