return {
	["zones"] = nil,
	["seeds"] = nil,
	["overlays"] = nil,
	["caveP"] = 10,
	["pitP"] = 9,
	["raster"] = nil,
	["zones"] = {
		{
			["id"] = "plaza",
			["name"] = "THE PLAZA",
			["surface"] = "Pavement",
			["secondary"] = "LeafyGrass",
			["share"] = 0.2,
			["soil"] = "Ground",
			["stone"] = "Concrete",
			["tint"] = "jungle",
			["density"] = 1.2,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Fern",
					["weight"] = 0.6
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.4
				}
			}
		},
		{
			["id"] = "stacks",
			["name"] = "THE STACKS",
			["surface"] = "LeafyGrass",
			["secondary"] = "Concrete",
			["share"] = 0.35,
			["soil"] = "Ground",
			["stone"] = "Concrete",
			["tint"] = "jungle",
			["density"] = 7,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PalmM",
					["weight"] = 0.2
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.1
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.45
				},
				{
					["kind"] = "Rubble",
					["weight"] = 0.15
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "heights",
			["name"] = "THE HEIGHTS",
			["surface"] = "LeafyGrass",
			["secondary"] = "Grass",
			["share"] = 0.4,
			["soil"] = "Mud",
			["stone"] = "Rock",
			["tint"] = "rainforest",
			["density"] = 18,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Kapok",
					["weight"] = 0.08
				},
				{
					["kind"] = "PalmL",
					["weight"] = 0.15
				},
				{
					["kind"] = "Redwood",
					["weight"] = 0.07
				},
				{
					["kind"] = "OakL",
					["weight"] = 0.1
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.45
				},
				{
					["kind"] = "Log",
					["weight"] = 0.05
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "market",
			["name"] = "THE MARKET",
			["surface"] = "Pavement",
			["secondary"] = "LeafyGrass",
			["share"] = 0.3,
			["soil"] = "Ground",
			["stone"] = "Concrete",
			["tint"] = "jungle",
			["density"] = 5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PalmM",
					["weight"] = 0.3
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.3
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.2
				},
				{
					["kind"] = "Rubble",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "canal",
			["name"] = "THE CANAL",
			["surface"] = "Cobblestone",
			["secondary"] = "LeafyGrass",
			["share"] = 0.3,
			["soil"] = "Ground",
			["stone"] = "Concrete",
			["tint"] = "jungle",
			["density"] = 5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Reeds",
					["weight"] = 0.3
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.3
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.2
				},
				{
					["kind"] = "PalmM",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "lagoon",
			["name"] = "THE LAGOON",
			["surface"] = "Grass",
			["secondary"] = "Sand",
			["share"] = 0.3,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "jungle",
			["density"] = 6,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PalmL",
					["weight"] = 0.3
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.2
				},
				{
					["kind"] = "Reeds",
					["weight"] = 0.2
				},
				{
					["kind"] = "Flowers",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "temple",
			["name"] = "THE OLD TEMPLE",
			["surface"] = "LeafyGrass",
			["secondary"] = "Cobblestone",
			["share"] = 0.25,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "rainforest",
			["density"] = 10,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Kapok",
					["weight"] = 0.08
				},
				{
					["kind"] = "PalmL",
					["weight"] = 0.15
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.17
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.4
				},
				{
					["kind"] = "Rubble",
					["weight"] = 0.1
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "rootworks",
			["name"] = "THE ROOTWORKS",
			["surface"] = "LeafyGrass",
			["secondary"] = "Mud",
			["share"] = 0.45,
			["soil"] = "Mud",
			["stone"] = "Rock",
			["tint"] = "swamp",
			["density"] = 11,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "WillowL",
					["weight"] = 0.12
				},
				{
					["kind"] = "WillowS",
					["weight"] = 0.18
				},
				{
					["kind"] = "DeadTree",
					["weight"] = 0.12
				},
				{
					["kind"] = "Reeds",
					["weight"] = 0.28
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "station",
			["name"] = "THE STATION",
			["surface"] = "Ground",
			["secondary"] = "Pavement",
			["share"] = 0.3,
			["soil"] = "Ground",
			["stone"] = "Concrete",
			["tint"] = "jungle",
			["density"] = 4,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Bush",
					["weight"] = 0.3
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.3
				},
				{
					["kind"] = "Rubble",
					["weight"] = 0.2
				},
				{
					["kind"] = "PalmM",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "gardens",
			["name"] = "THE GARDENS",
			["surface"] = "Grass",
			["secondary"] = "LeafyGrass",
			["share"] = 0.4,
			["soil"] = "Ground",
			["stone"] = "Rock",
			["tint"] = "jungle",
			["density"] = 7,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Flowers",
					["weight"] = 0.25
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.25
				},
				{
					["kind"] = "OakM",
					["weight"] = 0.15
				},
				{
					["kind"] = "PalmM",
					["weight"] = 0.15
				},
				{
					["kind"] = "Fern",
					["weight"] = 0.2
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
			["zone"] = "stacks",
			["x"] = 0,
			["z"] = -360
		},
		{
			["zone"] = "heights",
			["x"] = 340,
			["z"] = -360
		},
		{
			["zone"] = "market",
			["x"] = 200,
			["z"] = 60
		},
		{
			["zone"] = "lagoon",
			["x"] = 210,
			["z"] = 340
		},
		{
			["zone"] = "temple",
			["x"] = 0,
			["z"] = 380
		},
		{
			["zone"] = "rootworks",
			["x"] = -340,
			["z"] = 340
		},
		{
			["zone"] = "station",
			["x"] = -380,
			["z"] = 0
		},
		{
			["zone"] = "gardens",
			["x"] = -340,
			["z"] = -340
		}
	},
	["overlays"] = {
		{
			["kind"] = "disc",
			["zone"] = "plaza",
			["priority"] = 4,
			["x"] = 0,
			["z"] = 0,
			["radius"] = 161
		},
		{
			["kind"] = "lake",
			["zone"] = "lagoon",
			["priority"] = 3,
			["margin"] = 0.5
		},
		{
			["kind"] = "corridor",
			["zone"] = "canal",
			["priority"] = 2,
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 30,
			["xs"] = {
				284.7,
				284,
				282,
				284,
				288,
				300,
				322
			},
			["zs"] = {
				-165,
				-100,
				0,
				100,
				180,
				250,
				300
			}
		}
	},
	["raster"] = {
		["cell"] = 25,
		["minY"] = -60,
		["maxY"] = 260
	}
}