local v1 = {
	["ids"] = { "skylights", "clock" }
}
local v2 = {
	["id"] = "skylights",
	["name"] = "THE STAINED SKYLIGHTS",
	["seal"] = "egg:skylights",
	["steps"] = nil,
	["landmark"] = "market",
	["landmarks"] = nil,
	["site"] = nil,
	["kind"] = "skylights",
	["panes"] = 3,
	["order"] = false,
	["say"] = nil,
	["glass"] = nil,
	["lamps"] = nil,
	["door"] = nil,
	["cues"] = nil,
	["bar"] = nil,
	["gate"] = nil,
	["steps"] = { "first", "opened" },
	["landmarks"] = { "market", "Glass_market" },
	["site"] = {
		["x"] = 185,
		["z"] = 75
	},
	["say"] = {
		["first"] = "first",
		["solved"] = "opened"
	}
}
local v3 = {
	["model"] = "MarketHall",
	["sockets"] = nil,
	["colors"] = nil,
	["transparency"] = 0.35,
	["light"] = nil,
	["sockets"] = { "Glass1", "Glass2", "Glass3" },
	["colors"] = { "#C8352B", "#D99A1E", "#3C9E54" },
	["light"] = {
		["colors"] = nil,
		["range"] = 18,
		["brightness"] = 2.2,
		["angle"] = 70,
		["colors"] = { "#FF5A48", "#FFB648", "#6CF08E" }
	}
}
v2.glass = v3
v2.lamps = {
	["off"] = "#24282A",
	["colors"] = nil,
	["green"] = "#5BF09A",
	["red"] = "#FF4A3D",
	["range"] = 10,
	["brightness"] = 1.6,
	["colors"] = { "#FF4A3D", "#FFB23F", "#5BF09A" }
}
v2.door = {
	["movers"] = nil,
	["delayS"] = 0.8,
	["movers"] = { "egg:skylights:door" }
}
v2.cues = {
	["progress"] = "MapLampOn",
	["solve"] = "MapUnseal"
}
v2.bar = {
	["at"] = nil,
	["size"] = nil,
	["lenses"] = nil,
	["lens"] = 0.8,
	["rim"] = 1.08,
	["color"] = "#2E4438",
	["at"] = {
		-17,
		8.6,
		3.3,
		0
	},
	["size"] = { 4.6, 1.2, 0.5 },
	["lenses"] = { -1.4, 0, 1.4 }
}
v2.gate = {
	["at"] = nil,
	["leaf"] = -1,
	["w"] = 4.2,
	["h"] = 7,
	["d"] = 0.5,
	["open"] = 90,
	["seconds"] = 1.4,
	["sound"] = "MapGrateOpen",
	["color"] = "#2C302E",
	["at"] = {
		-14.75,
		0.05,
		3.29,
		0
	}
}
v1.skylights = v2
local v4 = {
	["id"] = "clock",
	["name"] = "THE STATION CLOCK",
	["seal"] = "egg:clock",
	["steps"] = nil,
	["landmark"] = "station",
	["site"] = nil,
	["kind"] = "clock",
	["dials"] = 2,
	["notches"] = 12,
	["sense"] = 1,
	["axis"] = nil,
	["turnS"] = 0.3,
	["feedback"] = true,
	["prompt"] = nil,
	["say"] = nil,
	["lamps"] = nil,
	["door"] = nil,
	["cues"] = nil,
	["note"] = nil,
	["clock"] = nil,
	["cranks"] = nil,
	["crank"] = nil,
	["gate"] = nil,
	["bars"] = nil,
	["steps"] = { "first", "opened" },
	["site"] = {
		["x"] = -400,
		["z"] = 10
	},
	["axis"] = { 0, 0, 1 },
	["prompt"] = {
		["action"] = "TURN",
		["objects"] = nil,
		["holdS"] = 0,
		["reach"] = 8,
		["objects"] = { "HOUR HAND", "MINUTE HAND" }
	},
	["say"] = {
		["first"] = "first",
		["solved"] = "opened"
	},
	["lamps"] = {
		["off"] = "#1E2622",
		["lit"] = "#5BF09A",
		["green"] = "#5BF09A",
		["red"] = "#FF4A3D",
		["range"] = 8,
		["brightness"] = 1.5
	},
	["door"] = {
		["movers"] = nil,
		["delayS"] = 1.2,
		["movers"] = { "egg:clock:door" }
	},
	["cues"] = {
		["progress"] = "MapSwitchThrow",
		["solve"] = "MapClockChime"
	},
	["note"] = {
		["text"] = "LAST TRAIN\n{hint}",
		["plate"] = nil,
		["spots"] = nil,
		["plate"] = {
			["w"] = 2.6,
			["h"] = 1.4,
			["depth"] = 0.1,
			["gap"] = 0.03,
			["paper"] = "#1F2B26",
			["ink"] = "#F1E6C4"
		},
		["spots"] = {
			{
				["landmark"] = "station",
				["lx"] = 6,
				["ly"] = 5.2,
				["lz"] = -14,
				["yaw"] = 0,
				["tilt"] = -3
			},
			{
				["landmark"] = "station",
				["lx"] = 23.42,
				["ly"] = 5.2,
				["lz"] = -8,
				["yaw"] = 90,
				["tilt"] = 2
			},
			{
				["landmark"] = "carriage1",
				["lx"] = 0,
				["ly"] = 4.6,
				["lz"] = 15,
				["yaw"] = 180,
				["tilt"] = 3
			},
			{
				["landmark"] = "carriage2",
				["lx"] = 0,
				["ly"] = 4.6,
				["lz"] = 15,
				["yaw"] = 180,
				["tilt"] = -4
			},
			{
				["landmark"] = "carriage3",
				["lx"] = 0,
				["ly"] = 4.6,
				["lz"] = 15,
				["yaw"] = 180,
				["tilt"] = 4
			},
			{
				["landmark"] = "clocktower",
				["lx"] = 6,
				["ly"] = 4.6,
				["lz"] = 0,
				["yaw"] = -90,
				["tilt"] = -2
			},
			{
				["landmark"] = "shops5",
				["lx"] = -15,
				["ly"] = 4.6,
				["lz"] = -2,
				["yaw"] = 90,
				["tilt"] = 3
			}
		}
	},
	["clock"] = {
		["at"] = nil,
		["case"] = 4.6,
		["depth"] = 0.6,
		["back"] = 0.33,
		["face"] = 4.1,
		["hands"] = nil,
		["cap"] = 0.5,
		["plinth"] = nil,
		["plinthAt"] = nil,
		["sign"] = "LEFT LUGGAGE",
		["card"] = nil,
		["cardAt"] = nil,
		["colors"] = nil,
		["at"] = {
			-11.92,
			11.4,
			0,
			-90
		},
		["hands"] = {
			{
				["length"] = 1.35,
				["tail"] = 0.35,
				["width"] = 0.4,
				["out"] = 0.06
			},
			{
				["length"] = 1.9,
				["tail"] = 0.4,
				["width"] = 0.24,
				["out"] = 0.13
			}
		},
		["plinth"] = { 4.6, 1.1, 0.9 },
		["plinthAt"] = { -12.5, 8.65 },
		["card"] = { 5.4, 0.84, 0.06 },
		["cardAt"] = { -11.85, 8.11 },
		["colors"] = {
			["case"] = "#2E4438",
			["face"] = "#EDE3C8",
			["ink"] = "#1B1C1E",
			["hand"] = "#141516",
			["sign"] = "#EDE3C8"
		}
	},
	["cranks"] = {
		{
			["at"] = nil,
			["label"] = "HOUR",
			["at"] = {
				-11.93,
				4.2,
				-3.5,
				-90
			}
		},
		{
			["at"] = nil,
			["label"] = "MINUTE",
			["at"] = {
				-11.93,
				4.2,
				-5.8,
				-90
			}
		}
	},
	["crank"] = {
		["plate"] = nil,
		["wheel"] = 1.3,
		["wheelDepth"] = 0.3,
		["wheelY"] = -0.8,
		["knob"] = 0.34,
		["labelY"] = 0.25,
		["lamp"] = 0.55,
		["lampY"] = 1.05,
		["colors"] = nil,
		["plate"] = { 1.7, 3.2, 0.12 },
		["colors"] = {
			["plate"] = "#2E4438",
			["wheel"] = "#A08A52",
			["knob"] = "#1B1C1E",
			["label"] = "#EDE3C8"
		}
	},
	["gate"] = {
		["at"] = nil,
		["leaf"] = 1,
		["w"] = 4.2,
		["h"] = 7,
		["d"] = 0.5,
		["slide"] = -4.3,
		["lockIn"] = true,
		["seconds"] = 1.6,
		["sound"] = "MapGrateOpen",
		["color"] = "#2C302E",
		["at"] = {
			-12.29,
			0.05,
			-2.25,
			-90
		}
	},
	["bars"] = {
		["lx"] = -12.29,
		["lzs"] = nil,
		["y0"] = 3.12,
		["y1"] = 5.68,
		["w"] = 0.16,
		["d"] = 0.5,
		["color"] = "#2C302E",
		["lzs"] = { 4, 4.6, 5.2 }
	}
}
v1.clock = v4
return v1