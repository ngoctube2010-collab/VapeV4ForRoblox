return {
	["zones"] = nil,
	["overlays"] = nil,
	["seeds"] = nil,
	["caveP"] = 10,
	["pitP"] = 9,
	["raster"] = nil,
	["zones"] = {
		{
			["id"] = "town",
			["name"] = "DUSTWATER",
			["surface"] = "Ground",
			["secondary"] = "Sand",
			["share"] = 0.4,
			["soil"] = "Ground",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 0.8,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.7
				},
				{
					["kind"] = "CactusStump",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "railyard",
			["name"] = "THE RAILYARD",
			["surface"] = "Ground",
			["secondary"] = "Sand",
			["share"] = 0.5,
			["soil"] = "Ground",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 2.5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.6
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.3
				},
				{
					["kind"] = "CactusStump",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "dunes",
			["name"] = "THE DUNES",
			["surface"] = "Sand",
			["secondary"] = "Sandstone",
			["share"] = 0.1,
			["soil"] = "Sand",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 1.8,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.5
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.35
				},
				{
					["kind"] = "BonePile",
					["weight"] = 0.15
				}
			}
		},
		{
			["id"] = "flats",
			["name"] = "THE SALT FLATS",
			["surface"] = "Salt",
			["secondary"] = "Sand",
			["share"] = 0.2,
			["soil"] = "Sand",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 1.2,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "SaltCrustL",
					["weight"] = 0.15
				},
				{
					["kind"] = "SaltCrustM",
					["weight"] = 0.2
				},
				{
					["kind"] = "SaltCrustS",
					["weight"] = 0.15
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.2
				},
				{
					["kind"] = "BonePile",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "canyon",
			["name"] = "RATTLER CANYON",
			["surface"] = "Sandstone",
			["secondary"] = "Sand",
			["share"] = 0.3,
			["soil"] = "Sand",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 1.2,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderM",
					["weight"] = 0.4
				},
				{
					["kind"] = "BoulderS",
					["weight"] = 0.3
				},
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "mine",
			["name"] = "THE MOTHERLODE",
			["surface"] = "Ground",
			["secondary"] = "Sandstone",
			["share"] = 0.3,
			["soil"] = "Ground",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 4,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderL",
					["weight"] = 0.2
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.3
				},
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.3
				},
				{
					["kind"] = "DeadTree",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "mesas",
			["name"] = "THE MESAS",
			["surface"] = "Sandstone",
			["secondary"] = "Sand",
			["share"] = 0.35,
			["soil"] = "Sand",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 4,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderM",
					["weight"] = 0.4
				},
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.4
				},
				{
					["kind"] = "CactusStump",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "boneyard",
			["name"] = "BOOT HILL",
			["surface"] = "Ground",
			["secondary"] = "Sand",
			["share"] = 0.4,
			["soil"] = "Ground",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 3,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "DeadTree",
					["weight"] = 0.35
				},
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.4
				},
				{
					["kind"] = "BonePile",
					["weight"] = 0.25
				}
			}
		},
		{
			["id"] = "ranch",
			["name"] = "THE RANCH",
			["surface"] = "Ground",
			["secondary"] = "Grass",
			["share"] = 0.15,
			["soil"] = "Ground",
			["stone"] = "Sandstone",
			["tint"] = "dry",
			["density"] = 4,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Acacia",
					["weight"] = 0.45
				},
				{
					["kind"] = "DesertScrub",
					["weight"] = 0.4
				},
				{
					["kind"] = "CactusStump",
					["weight"] = 0.15
				}
			}
		},
		{
			["id"] = "oasis",
			["name"] = "THE OASIS",
			["surface"] = "Grass",
			["secondary"] = "LeafyGrass",
			["share"] = 0.3,
			["soil"] = "Mud",
			["stone"] = "Sandstone",
			["tint"] = "oasis",
			["density"] = 8,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PalmM",
					["weight"] = 0.35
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
					["kind"] = "Acacia",
					["weight"] = 0.1
				},
				{
					["kind"] = "Flowers",
					["weight"] = 0.15
				}
			}
		}
	},
	["overlays"] = {
		{
			["kind"] = "disc",
			["zone"] = "town",
			["priority"] = 4,
			["x"] = 0,
			["z"] = 0,
			["radius"] = 170
		},
		{
			["kind"] = "lake",
			["zone"] = "oasis",
			["priority"] = 3,
			["margin"] = 0.6
		},
		{
			["kind"] = "corridor",
			["zone"] = "canyon",
			["priority"] = 2,
			["xs"] = nil,
			["zs"] = nil,
			["half"] = 40,
			["xs"] = {
				-280,
				-170,
				-60,
				60,
				170,
				260
			},
			["zs"] = {
				-260,
				-240,
				-270,
				-250,
				-230,
				-250
			}
		}
	},
	["seeds"] = {
		{
			["zone"] = "railyard",
			["x"] = 400,
			["z"] = 20
		},
		{
			["zone"] = "dunes",
			["x"] = 340,
			["z"] = -340
		},
		{
			["zone"] = "flats",
			["x"] = 0,
			["z"] = -420
		},
		{
			["zone"] = "mine",
			["x"] = -360,
			["z"] = -360
		},
		{
			["zone"] = "mesas",
			["x"] = -400,
			["z"] = 40
		},
		{
			["zone"] = "boneyard",
			["x"] = -340,
			["z"] = 360
		},
		{
			["zone"] = "ranch",
			["x"] = 0,
			["z"] = 410
		},
		{
			["zone"] = "oasis",
			["x"] = 360,
			["z"] = 360
		}
	},
	["raster"] = {
		["cell"] = 25,
		["minY"] = -60,
		["maxY"] = 260
	}
}