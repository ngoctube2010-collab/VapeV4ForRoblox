return table.freeze({
	["joints"] = nil,
	["prims"] = nil,
	["scale"] = 0.92,
	["perch"] = nil,
	["tuck"] = 70,
	["feet"] = "Feet",
	["joints"] = {
		{
			["name"] = "Head",
			["pivot"] = nil,
			["pivot"] = { 0, 0.16, -0.28 }
		},
		{
			["name"] = "WingL",
			["pivot"] = nil,
			["pivot"] = { -0.26, 0.12, -0.14 }
		},
		{
			["name"] = "WingR",
			["pivot"] = nil,
			["pivot"] = { 0.26, 0.12, -0.14 }
		},
		{
			["name"] = "Legs",
			["pivot"] = nil,
			["pivot"] = { 0, -0.2, 0.02 }
		}
	},
	["prims"] = {
		{
			["name"] = "Body",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#5F6772",
			["joint"] = "Root",
			["size"] = { 0.46, 0.46, 0.64 },
			["at"] = { 0, 0, 0 }
		},
		{
			["name"] = "Chest",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#E2D8C6",
			["joint"] = "Root",
			["size"] = { 0.38, 0.32, 0.36 },
			["at"] = { 0, -0.08, -0.16 }
		},
		{
			["name"] = "Tail",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#5F6772",
			["joint"] = "Root",
			["size"] = { 0.28, 0.05, 0.4 },
			["at"] = { 0, 0.04, 0.5 }
		},
		{
			["name"] = "TailBand",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#2C323C",
			["joint"] = "Root",
			["size"] = { 0.3, 0.06, 0.08 },
			["at"] = { 0, 0.04, 0.68 }
		},
		{
			["name"] = "Head",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#2F3540",
			["joint"] = "Head",
			["size"] = { 0.38, 0.36, 0.38 },
			["at"] = { 0, 0.12, -0.12 }
		},
		{
			["name"] = "Cheek",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#E2D8C6",
			["joint"] = "Head",
			["size"] = { 0.32, 0.16, 0.12 },
			["at"] = { 0, -0.02, -0.26 }
		},
		{
			["name"] = "Beak",
			["shape"] = "Wedge",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#E0B23A",
			["joint"] = "Head",
			["size"] = { 0.1, 0.12, 0.15 },
			["at"] = { 0, 0.06, -0.37 },
			["rot"] = { 0, 180, 0 }
		},
		{
			["name"] = "EyeL",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#121418",
			["joint"] = "Head",
			["size"] = { 0.04, 0.07, 0.07 },
			["at"] = { -0.19, 0.17, -0.22 }
		},
		{
			["name"] = "EyeR",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#121418",
			["joint"] = "Head",
			["size"] = { 0.04, 0.07, 0.07 },
			["at"] = { 0.19, 0.17, -0.22 }
		},
		{
			["name"] = "WingL",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#4F5763",
			["joint"] = "WingL",
			["size"] = { 0.62, 0.05, 0.4 },
			["at"] = { -0.31, 0, 0.08 }
		},
		{
			["name"] = "TipL",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#2C323C",
			["joint"] = "WingL",
			["size"] = { 0.42, 0.045, 0.28 },
			["at"] = { -0.8, 0, 0.16 },
			["rot"] = { 0, -14, 0 }
		},
		{
			["name"] = "WingR",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#4F5763",
			["joint"] = "WingR",
			["size"] = { 0.62, 0.05, 0.4 },
			["at"] = { 0.31, 0, 0.08 }
		},
		{
			["name"] = "TipR",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#2C323C",
			["joint"] = "WingR",
			["size"] = { 0.42, 0.045, 0.28 },
			["at"] = { 0.8, 0, 0.16 },
			["rot"] = { 0, 14, 0 }
		},
		{
			["name"] = "Feet",
			["shape"] = "Block",
			["size"] = nil,
			["at"] = nil,
			["rot"] = nil,
			["color"] = "#E0B23A",
			["joint"] = "Legs",
			["size"] = { 0.28, 0.1, 0.16 },
			["at"] = { 0, -0.14, 0 }
		}
	},
	["perch"] = {
		["tilt"] = 50,
		["fold"] = 1
	}
})