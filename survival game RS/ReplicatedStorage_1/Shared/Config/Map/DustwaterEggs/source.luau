local v1 = {
	["ids"] = { "cans", "safe" },
	["keypad"] = {
		["digits"] = 4,
		["padMax"] = 32
	}
}
local v2 = {
	["id"] = "cans",
	["name"] = "THE TIN CANS",
	["seal"] = "egg:cans",
	["steps"] = nil,
	["landmark"] = "cans",
	["kind"] = "target",
	["site"] = nil,
	["targets"] = 6,
	["order"] = false,
	["down"] = true,
	["cooldownS"] = 0.2,
	["radius"] = 1.1,
	["say"] = nil,
	["door"] = nil,
	["lamps"] = nil,
	["cues"] = nil,
	["bench"] = nil,
	["can"] = nil,
	["cellar"] = nil,
	["steps"] = { "first", "opened" },
	["site"] = {
		["x"] = -22,
		["z"] = 376
	},
	["say"] = {
		["first"] = "first",
		["solved"] = "opened"
	},
	["door"] = {
		["movers"] = nil,
		["delayS"] = 0.6,
		["swingDeg"] = 112,
		["seconds"] = 0.9,
		["movers"] = { "egg:cans:doorL", "egg:cans:doorR" }
	},
	["lamps"] = {
		["idle"] = "#FFB23F",
		["lit"] = "#FFB23F",
		["green"] = "#5BF09A",
		["red"] = "#FF4A3D",
		["off"] = "#3A2A1E",
		["range"] = 6,
		["brightness"] = 1,
		["flashS"] = 0.6,
		["flashHz"] = 5
	},
	["cues"] = {
		["progress"] = "RinkSeat",
		["solve"] = "MapLampOn",
		["door"] = "MapGrateOpen"
	},
	["bench"] = {
		["len"] = 9.2,
		["thick"] = 0.4,
		["deep"] = 1.3,
		["top"] = 2.6,
		["barrelD"] = 1.9,
		["barrelX"] = 3.3,
		["z"] = -5.4
	},
	["can"] = {
		["d"] = 1.2,
		["h"] = 1.7,
		["gap"] = 0.32,
		["tin"] = "#C7CCD1",
		["labels"] = nil,
		["labels"] = {
			"#A65A4C",
			"#BFA35A",
			"#56728F",
			"#A65A4C",
			"#BFA35A",
			"#56728F"
		}
	},
	["cellar"] = {
		["hx"] = 4.65,
		["z1"] = 8.3,
		["wall"] = 0.4,
		["front"] = 2.4,
		["rise"] = 0.35,
		["head"] = 7.2,
		["lampY"] = 6.3,
		["cacheZ"] = 4.4
	}
}
v1.cans = v2
local v3 = {
	["id"] = "safe",
	["name"] = "THE EXPRESS SAFE",
	["seal"] = "egg:safe",
	["steps"] = nil,
	["landmark"] = "express",
	["kind"] = "keypad",
	["site"] = nil,
	["pad"] = "safe:pad",
	["prompt"] = nil,
	["wrong"] = nil,
	["panel"] = nil,
	["say"] = nil,
	["door"] = nil,
	["lamps"] = nil,
	["cues"] = nil,
	["note"] = nil,
	["dock"] = nil,
	["safe"] = nil,
	["paint"] = nil,
	["steps"] = { "wrong", "opened" },
	["site"] = {
		["x"] = 388,
		["z"] = 50
	},
	["prompt"] = {
		["name"] = "SafeDial",
		["action"] = "ENTER CODE",
		["object"] = "SAFE",
		["holdS"] = 0,
		["reach"] = 9,
		["slack"] = 6
	},
	["wrong"] = {
		["tries"] = 3,
		["lockoutS"] = 10
	},
	["panel"] = {
		["title"] = "SAFE"
	},
	["say"] = {
		["wrong"] = "wrong",
		["solved"] = "opened"
	},
	["door"] = {
		["movers"] = nil,
		["delayS"] = 0.7,
		["swingDeg"] = 105,
		["seconds"] = 2.2,
		["movers"] = { "egg:safe:door" }
	},
	["lamps"] = {
		["idle"] = "#FFB23F",
		["red"] = "#FF4A3D",
		["green"] = "#5BF09A",
		["off"] = "#3A1C1B",
		["range"] = 12,
		["brightness"] = 1.4,
		["flashS"] = 1.2,
		["flashHz"] = 5
	},
	["cues"] = {
		["key"] = "BunkerKey",
		["solve"] = "BunkerAccept",
		["wrong"] = "BunkerBuzz",
		["door"] = "BunkerDoor"
	},
	["note"] = {
		["text"] = "SAFE {hint}",
		["plate"] = nil,
		["spots"] = nil,
		["plate"] = {
			["w"] = 2.8,
			["h"] = 1.4,
			["depth"] = 0.08,
			["gap"] = 0.03,
			["paper"] = "#E6D9B0",
			["ink"] = "#2A2018"
		},
		["spots"] = {
			{
				["landmark"] = "saloon",
				["lx"] = -3.5,
				["ly"] = 5.4,
				["lz"] = 9,
				["yaw"] = 180,
				["tilt"] = -3
			},
			{
				["landmark"] = "saloon",
				["lx"] = -12,
				["ly"] = 5.4,
				["lz"] = -1.15,
				["yaw"] = 90,
				["tilt"] = 4
			},
			{
				["landmark"] = "hotel",
				["lx"] = 13,
				["ly"] = 5.4,
				["lz"] = -0.65,
				["yaw"] = -90,
				["tilt"] = -4
			},
			{
				["landmark"] = "hotel",
				["lx"] = -1.1,
				["ly"] = 5.4,
				["lz"] = 8,
				["yaw"] = 180,
				["tilt"] = 3
			},
			{
				["landmark"] = "store",
				["lx"] = -10,
				["ly"] = 5.2,
				["lz"] = 2.6,
				["yaw"] = 90,
				["tilt"] = -3
			},
			{
				["landmark"] = "store",
				["lx"] = -5.9,
				["ly"] = 5.2,
				["lz"] = 8,
				["yaw"] = 180,
				["tilt"] = 4
			},
			{
				["landmark"] = "livery",
				["lx"] = -12,
				["ly"] = 5.2,
				["lz"] = -6.4,
				["yaw"] = 90,
				["tilt"] = 4
			},
			{
				["landmark"] = "undertaker",
				["lx"] = 7,
				["ly"] = 5.2,
				["lz"] = -2.75,
				["yaw"] = -90,
				["tilt"] = -4
			},
			{
				["landmark"] = "chapel",
				["lx"] = -8,
				["ly"] = 5.2,
				["lz"] = -7.65,
				["yaw"] = 90,
				["tilt"] = 3
			},
			{
				["landmark"] = "depot",
				["lx"] = -4.5,
				["ly"] = 7.2,
				["lz"] = -5,
				["yaw"] = 0,
				["tilt"] = -3
			}
		}
	},
	["dock"] = {
		["hx"] = 8.5,
		["z0"] = -13,
		["z1"] = 5.5,
		["top"] = 0.5,
		["ramp"] = 1.6
	},
	["safe"] = {
		["w"] = 14,
		["d"] = 9,
		["h"] = 9.4,
		["wall"] = 0.8,
		["doorW"] = 6,
		["doorH"] = 7.6,
		["leafT"] = 0.7,
		["lap"] = 0.25,
		["cacheX"] = 2.6,
		["cacheBack"] = 1.6
	},
	["paint"] = {
		["iron"] = "#353F3A",
		["ironDark"] = "#262C29",
		["gold"] = "#B39A57",
		["brass"] = "#A88A4E",
		["plate"] = "#22231F",
		["ink"] = "#D9BC6A",
		["letters"] = "EXPRESS"
	}
}
v1.safe = v3
return v1