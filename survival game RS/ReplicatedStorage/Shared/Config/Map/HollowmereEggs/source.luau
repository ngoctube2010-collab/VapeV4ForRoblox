local v1 = {
	["ids"] = { "orecart", "bells" }
}
local v2 = {
	["id"] = "orecart",
	["name"] = "THE ORE CART",
	["seal"] = "egg:orecart",
	["steps"] = nil,
	["landmark"] = "mine",
	["site"] = nil,
	["kind"] = "shove",
	["pieces"] = 1,
	["rail"] = nil,
	["hz"] = 15,
	["nearR"] = 64,
	["nearS"] = 0.5,
	["moveCueS"] = 2.5,
	["say"] = nil,
	["door"] = nil,
	["cues"] = nil,
	["lamps"] = nil,
	["cart"] = nil,
	["rails"] = nil,
	["buffer"] = nil,
	["rocks"] = nil,
	["lampAt"] = nil,
	["steps"] = { "first", "opened" },
	["site"] = {
		["x"] = -324.3,
		["z"] = -46
	},
	["rail"] = {
		["length"] = 48.4,
		["axis"] = nil,
		["speed"] = 7,
		["twoWay"] = true,
		["roll"] = true,
		["home"] = true,
		["axis"] = { 0, 0, 1 }
	},
	["say"] = {
		["first"] = "first",
		["solved"] = "opened"
	},
	["door"] = {
		["movers"] = nil,
		["delayS"] = 0.5,
		["movers"] = { "egg:orecart:rocks" }
	},
	["cues"] = {
		["move"] = "OreCartRoll",
		["stop"] = "OreCartStop",
		["progress"] = "OreCartBump",
		["solve"] = "OreCartLamp"
	},
	["lamps"] = {
		["idle"] = "#FF4A3D",
		["red"] = "#FF4A3D",
		["green"] = "#5BF09A",
		["lit"] = "#5BF09A",
		["off"] = "#3A1C1B",
		["range"] = 14,
		["brightness"] = 1.7,
		["flashS"] = 1.2,
		["flashHz"] = 5
	},
	["cart"] = {
		["start"] = -8.5,
		["floor"] = 0.39,
		["wheel"] = 1.1,
		["wheelZ"] = 1.5,
		["w"] = 3.2,
		["h"] = 2.8,
		["d"] = 4.4,
		["front"] = 2.3,
		["top"] = 5.45
	},
	["rails"] = {
		["from"] = -11.2,
		["to"] = 2,
		["first"] = -10,
		["every"] = 1.8,
		["gauge"] = 2.8,
		["end0"] = 36.6,
		["end1"] = 42.6,
		["junction"] = nil,
		["junction"] = { 38.6, 40.4 }
	},
	["buffer"] = {
		["face"] = 42.2
	},
	["rocks"] = {
		["x0"] = 4.35,
		["x1"] = 5.8,
		["z0"] = 34.4,
		["z1"] = 41.6,
		["top"] = 8.15,
		["sink"] = 9.6,
		["seconds"] = 2.6,
		["mover"] = "egg:orecart:rocks",
		["sound"] = "OreCartRocks"
	},
	["lampAt"] = {
		["buffer"] = { 0, 7.575, 42.4 },
		["rocks"] = { 4.1, 8.525, 38 }
	}
}
v1.orecart = v2
local v3 = {
	["id"] = "bells",
	["name"] = "THE BELL HOUSE",
	["seal"] = "egg:bells",
	["steps"] = nil,
	["landmark"] = "bellhouse",
	["site"] = nil,
	["kind"] = "bells",
	["targets"] = 4,
	["order"] = true,
	["wrongS"] = 2,
	["cooldownS"] = 0.35,
	["radius"] = 1.7,
	["say"] = nil,
	["door"] = nil,
	["cues"] = nil,
	["lamps"] = nil,
	["bells"] = nil,
	["bronze"] = nil,
	["frame"] = nil,
	["house"] = nil,
	["hint"] = nil,
	["steps"] = { "first", "wrong", "opened" },
	["site"] = {
		["x"] = -255,
		["z"] = -330
	},
	["say"] = {
		["first"] = "first",
		["wrong"] = "wrong",
		["solved"] = "opened"
	},
	["door"] = {
		["movers"] = nil,
		["delayS"] = 0.8,
		["movers"] = { "egg:bells:door" }
	},
	["cues"] = {
		["progress"] = "BellLamp",
		["wrong"] = "BellWrong",
		["solve"] = "BellSolve"
	},
	["lamps"] = {
		["idle"] = "#FFB23F",
		["lit"] = "#FFE2B8",
		["red"] = "#FF4A3D",
		["green"] = "#5BF09A",
		["off"] = "#2E2A26",
		["colors"] = nil,
		["range"] = 9,
		["brightness"] = 1.5,
		["flashS"] = 1.2,
		["flashHz"] = 5,
		["colors"] = {
			"#FF4A3D",
			"#FFB23F",
			"#5BF09A",
			"#5AA8FF"
		}
	},
	["bells"] = {
		{
			["x"] = 5.4,
			["d"] = 3,
			["h"] = 3,
			["band"] = "#C8312C",
			["pitch"] = 0.75
		},
		{
			["x"] = 1.8,
			["d"] = 2.6,
			["h"] = 2.6,
			["band"] = "#E0A21A",
			["pitch"] = 0.9
		},
		{
			["x"] = -1.8,
			["d"] = 2.2,
			["h"] = 2.2,
			["band"] = "#3DA35D",
			["pitch"] = 1.08
		},
		{
			["x"] = -5.4,
			["d"] = 1.8,
			["h"] = 1.8,
			["band"] = "#3A7BD5",
			["pitch"] = 1.28
		}
	},
	["bronze"] = {
		["body"] = "#8F7649",
		["dark"] = "#5E4C2E",
		["lip"] = "#705B3A"
	},
	["frame"] = {
		["z"] = -8,
		["pier"] = 8.7,
		["beam"] = 8,
		["yoke"] = 0.6
	},
	["house"] = {
		["w"] = 18,
		["d"] = 12,
		["wall"] = 1,
		["h"] = 9.6,
		["floor"] = 0.4,
		["door"] = nil,
		["lampGap"] = 1.5,
		["door"] = {
			["w"] = 6,
			["h"] = 7.6,
			["sink"] = 8.2,
			["seconds"] = 2.4,
			["mover"] = "egg:bells:door",
			["sound"] = "BellDoor"
		}
	},
	["hint"] = {
		["stone"] = {
			["w"] = 3.4,
			["h"] = 3.6,
			["depth"] = 0.8,
			["sink"] = 0.9,
			["color"] = "#BAB09C",
			["cap"] = "#8C8372",
			["ink"] = "#2B2A26"
		},
		["spots"] = {
			{
				["landmark"] = "arch",
				["lx"] = 5.5,
				["lz"] = -6,
				["yaw"] = 0
			},
			{
				["landmark"] = "amphitheatre",
				["lx"] = 8,
				["lz"] = -35,
				["yaw"] = 0
			},
			{
				["landmark"] = "mineoffice",
				["lx"] = 3,
				["lz"] = -7,
				["yaw"] = 0
			},
			{
				["landmark"] = "boathouse",
				["lx"] = 4,
				["lz"] = -13.5,
				["yaw"] = 0
			},
			{
				["landmark"] = "mast",
				["lx"] = 5,
				["lz"] = -10.5,
				["yaw"] = 0
			},
			{
				["landmark"] = "victor",
				["lx"] = -10,
				["lz"] = -26,
				["yaw"] = 0
			},
			{
				["landmark"] = "tally",
				["lx"] = 10,
				["lz"] = -20.5,
				["yaw"] = 0
			},
			{
				["landmark"] = "lookout",
				["lx"] = -5,
				["lz"] = -7,
				["yaw"] = 0
			},
			{
				["landmark"] = "drone",
				["lx"] = -5,
				["lz"] = -11,
				["yaw"] = 0
			}
		}
	}
}
v1.bells = v3
return v1