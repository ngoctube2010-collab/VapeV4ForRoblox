return {
	["zones"] = nil,
	["overlays"] = nil,
	["seeds"] = nil,
	["caveP"] = 10,
	["pitP"] = 9,
	["raster"] = nil,
	["zones"] = {
		{
			["id"] = "basin",
			["name"] = "THE BASIN",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.08,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 2.5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderL",
					["weight"] = 0.4
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.3
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.3
				}
			}
		},
		{
			["id"] = "runs",
			["name"] = "THE RUNS",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.06,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderL",
					["weight"] = 0.25
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.2
				},
				{
					["kind"] = "Outcrop",
					["weight"] = 0.2
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.2
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.15
				}
			}
		},
		{
			["id"] = "teeth",
			["name"] = "THE TEETH",
			["surface"] = "Snow",
			["secondary"] = "Slate",
			["share"] = 0.25,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 6,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "Outcrop",
					["weight"] = 0.3
				},
				{
					["kind"] = "BoulderL",
					["weight"] = 0.25
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.2
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.15
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.1
				}
			}
		},
		{
			["id"] = "array",
			["name"] = "THE ARRAY",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.1,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 4,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderL",
					["weight"] = 0.3
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.25
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.25
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "pinewall",
			["name"] = "THE PINEWALL",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.08,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 20,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PineL",
					["weight"] = 0.3
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.28
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.14
				},
				{
					["kind"] = "BoulderL",
					["weight"] = 0.1
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.06
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.06
				},
				{
					["kind"] = "Log",
					["weight"] = 0.03
				},
				{
					["kind"] = "Stump",
					["weight"] = 0.03
				}
			}
		},
		{
			["id"] = "deepwood",
			["name"] = "THE DEEPWOOD",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.08,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 18,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PineL",
					["weight"] = 0.27
				},
				{
					["kind"] = "PineM",
					["weight"] = 0.3
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.14
				},
				{
					["kind"] = "BoulderL",
					["weight"] = 0.1
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.06
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.07
				},
				{
					["kind"] = "Log",
					["weight"] = 0.03
				},
				{
					["kind"] = "Stump",
					["weight"] = 0.03
				}
			}
		},
		{
			["id"] = "glass",
			["name"] = "THE GLASS",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.12,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "PineM",
					["weight"] = 0.25
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.2
				},
				{
					["kind"] = "BoulderL",
					["weight"] = 0.2
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.15
				},
				{
					["kind"] = "Bush",
					["weight"] = 0.2
				}
			}
		},
		{
			["id"] = "drifts",
			["name"] = "THE DRIFTS",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.14,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 5,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderL",
					["weight"] = 0.25
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.2
				},
				{
					["kind"] = "Outcrop",
					["weight"] = 0.2
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.2
				},
				{
					["kind"] = "DeadTree",
					["weight"] = 0.15
				}
			}
		},
		{
			["id"] = "kestrel",
			["name"] = "KESTREL STATION",
			["surface"] = "Snow",
			["secondary"] = "Glacier",
			["share"] = 0.1,
			["soil"] = "Ground",
			["stone"] = "Slate",
			["tint"] = "snow",
			["density"] = 3,
			["scatter"] = nil,
			["scatter"] = {
				{
					["kind"] = "BoulderL",
					["weight"] = 0.3
				},
				{
					["kind"] = "BoulderM",
					["weight"] = 0.2
				},
				{
					["kind"] = "Crate",
					["weight"] = 0.3
				},
				{
					["kind"] = "PineS",
					["weight"] = 0.2
				}
			}
		}
	},
	["overlays"] = {
		{
			["kind"] = "disc",
			["zone"] = "basin",
			["priority"] = 4,
			["x"] = 0,
			["z"] = 0,
			["radius"] = 150
		},
		{
			["kind"] = "lake",
			["zone"] = "glass",
			["priority"] = 3,
			["margin"] = 0.45
		}
	},
	["seeds"] = {
		{
			["zone"] = "runs",
			["x"] = 0,
			["z"] = -380
		},
		{
			["zone"] = "teeth",
			["x"] = -400,
			["z"] = -370
		},
		{
			["zone"] = "array",
			["x"] = 420,
			["z"] = -420
		},
		{
			["zone"] = "pinewall",
			["x"] = -420,
			["z"] = -60
		},
		{
			["zone"] = "pinewall",
			["x"] = -380,
			["z"] = 160
		},
		{
			["zone"] = "kestrel",
			["x"] = 400,
			["z"] = -40
		},
		{
			["zone"] = "deepwood",
			["x"] = -60,
			["z"] = 420
		},
		{
			["zone"] = "glass",
			["x"] = 420,
			["z"] = 430
		},
		{
			["zone"] = "drifts",
			["x"] = -430,
			["z"] = 430
		}
	},
	["raster"] = {
		["cell"] = 25,
		["minY"] = -60,
		["maxY"] = 260
	}
}