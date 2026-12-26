local v1 = {
	["ids"] = { "coldstore", "rink", "bunker" },
	["keypad"] = {
		["digits"] = 4,
		["padMax"] = 32
	}
}
local v2 = {
	["id"] = "coldstore",
	["name"] = "THE COLD STORE",
	["seal"] = "egg:coldstore",
	["steps"] = nil,
	["landmark"] = "coldstore",
	["site"] = nil,
	["lever"] = nil,
	["door"] = nil,
	["conduit"] = nil,
	["lamps"] = nil,
	["cues"] = nil,
	["steps"] = { "pulled" },
	["site"] = {
		["x"] = -420,
		["z"] = 100
	},
	["lever"] = {
		["landmark"] = "coldlever",
		["holdS"] = 1,
		["reach"] = 8,
		["swingDeg"] = -135,
		["swingS"] = 0.6,
		["mover"] = "egg:coldstore:lever"
	},
	["door"] = {
		["w"] = 10,
		["h"] = 9,
		["rise"] = 10,
		["riseS"] = 3,
		["delayS"] = 0.8,
		["mover"] = "egg:coldstore:door"
	},
	["conduit"] = {
		["segment"] = 6,
		["sink"] = 0.05,
		["lap"] = 1.02,
		["stakeEvery"] = 2
	},
	["lamps"] = {
		["red"] = "#FF4A3D",
		["amber"] = "#FFB23F",
		["green"] = "#5BF09A",
		["off"] = "#3A1C1B",
		["blinkHz"] = 2.5,
		["range"] = 12,
		["brightness"] = 1.6,
		["cold"] = nil,
		["cold"] = {
			["color"] = "#BFEFFF",
			["range"] = 26,
			["brightness"] = 1.3
		}
	},
	["cues"] = {
		["lever"] = "ColdStoreLever",
		["klaxon"] = "ColdStoreKlaxon",
		["door"] = "ColdStoreDoor",
		["lamp"] = "ColdStoreLamp"
	}
}
v1.coldstore = v2
local v3 = {
	["id"] = "rink",
	["name"] = "THE RINK",
	["seal"] = "egg:rink",
	["steps"] = nil,
	["landmark"] = "rink",
	["site"] = nil,
	["vault"] = "rinkvault",
	["mover"] = "egg:rink:vault",
	["ice"] = nil,
	["yaw"] = 90,
	["pieces"] = nil,
	["body"] = nil,
	["push"] = nil,
	["seat"] = nil,
	["wrong"] = nil,
	["off"] = nil,
	["reset"] = nil,
	["bump"] = nil,
	["cues"] = nil,
	["look"] = nil,
	["steps"] = { "seated", "solved" },
	["site"] = {
		["x"] = 350,
		["z"] = 300
	},
	["ice"] = {
		["hx"] = 20,
		["hz"] = 15,
		["top"] = 0.2
	},
	["pieces"] = {
		{
			["name"] = "fish",
			["model"] = "RinkFish",
			["home"] = nil,
			["hole"] = nil,
			["home"] = { -13, -8 },
			["hole"] = { 17.2, 8 }
		},
		{
			["name"] = "penguin",
			["model"] = "RinkPenguin",
			["home"] = nil,
			["hole"] = nil,
			["home"] = { -13, 0 },
			["hole"] = { 17.2, -8 }
		},
		{
			["name"] = "star",
			["model"] = "RinkStar",
			["home"] = nil,
			["hole"] = nil,
			["home"] = { -13, 8 },
			["hole"] = { 17.2, 0 }
		}
	},
	["body"] = {
		["density"] = 2.5,
		["friction"] = 0.03,
		["frictionWeight"] = 50,
		["elasticity"] = 0.45,
		["elasticityWeight"] = 20,
		["upright"] = nil,
		["upright"] = {
			["torque"] = 1000000,
			["responsiveness"] = 40
		}
	},
	["push"] = {
		["hz"] = 30,
		["reach"] = 1.2,
		["half"] = 0.6,
		["walk"] = 2,
		["cone"] = 0.3,
		["radial"] = 0.25,
		["steer"] = 8,
		["speed"] = 8,
		["accel"] = 40,
		["max"] = 14
	},
	["seat"] = {
		["radius"] = 2,
		["speed"] = 9,
		["sink"] = 0.85,
		["sinkS"] = 0.6,
		["solveS"] = 1.2
	},
	["wrong"] = {
		["radius"] = 1.9,
		["speed"] = 9,
		["nudge"] = 7,
		["back"] = nil,
		["freeS"] = 0.7,
		["cooldownS"] = 1.5,
		["back"] = { -1, 0 }
	},
	["off"] = {
		["margin"] = 1.5,
		["below"] = 3,
		["above"] = 14
	},
	["reset"] = {
		["cooldownS"] = 10,
		["holdS"] = 0.5,
		["reach"] = 8
	},
	["bump"] = {
		["dv"] = 7,
		["cooldownS"] = 0.25
	},
	["cues"] = {
		["seat"] = "RinkSeat",
		["wrong"] = "RinkWrong",
		["bump"] = "RinkBump",
		["home"] = "RinkHome",
		["reset"] = "RinkReset",
		["crack"] = "RinkCrack"
	}
}
local v4 = {
	["keys"] = {
		["fish"] = "#56B4A3",
		["penguin"] = "#D4AA66",
		["star"] = "#D98AB5"
	},
	["sparkle"] = {
		["count"] = 36,
		["lifetime"] = 1.4,
		["size"] = 0.45,
		["speed"] = nil,
		["speed"] = { 4, 10 }
	},
	["flash"] = {
		["color"] = "#E5322D",
		["seconds"] = 0.7,
		["width"] = 4.6
	},
	["shards"] = {
		["count"] = 12,
		["size"] = 0.8,
		["speed"] = 16,
		["seconds"] = 2.5,
		["color"] = "#BFE3F0"
	}
}
v3.look = v4
v1.rink = v3
local v5 = {
	["id"] = "bunker",
	["name"] = "THE BUNKER",
	["seal"] = "egg:bunker",
	["steps"] = nil,
	["landmark"] = "bunker",
	["site"] = nil,
	["pad"] = "bunker:pad",
	["prompt"] = nil,
	["door"] = nil,
	["wrong"] = nil,
	["lamps"] = nil,
	["cues"] = nil,
	["plate"] = nil,
	["poster"] = nil,
	["spots"] = nil,
	["steps"] = { "wrong", "opened" },
	["site"] = {
		["x"] = -330,
		["z"] = -210
	},
	["prompt"] = {
		["name"] = "BunkerKeypad",
		["action"] = "ENTER CODE",
		["object"] = "KEYPAD",
		["holdS"] = 0,
		["reach"] = 8,
		["slack"] = 6
	},
	["door"] = {
		["leaves"] = nil,
		["seconds"] = 2.2,
		["delayS"] = 0.7,
		["leaves"] = { "egg:bunker:leafL", "egg:bunker:leafR" }
	},
	["wrong"] = {
		["tries"] = 3,
		["lockoutS"] = 10,
		["flashS"] = 1.2,
		["flashHz"] = 5
	},
	["lamps"] = {
		["idle"] = "#FFB23F",
		["red"] = "#FF4A3D",
		["green"] = "#5BF09A",
		["off"] = "#3A1C1B",
		["range"] = 10,
		["brightness"] = 1.4,
		["room"] = nil,
		["room"] = {
			["color"] = "#FFE2B8",
			["range"] = 22,
			["brightness"] = 1.1
		}
	},
	["cues"] = {
		["key"] = "BunkerKey",
		["accept"] = "BunkerAccept",
		["buzz"] = "BunkerBuzz",
		["door"] = "BunkerDoor"
	},
	["plate"] = {
		["w"] = 2.2,
		["h"] = 1.1,
		["depth"] = 0.08,
		["gap"] = 0.03,
		["paper"] = "#E8E4D8",
		["ink"] = "#1C1D21"
	},
	["poster"] = {
		["w"] = 2.5,
		["h"] = 3.4
	},
	["spots"] = {
		{
			["landmark"] = "post",
			["lx"] = -8.6,
			["ly"] = 5.6,
			["lz"] = -7,
			["yaw"] = 0,
			["tilt"] = -4
		},
		{
			["landmark"] = "radar",
			["lx"] = 15,
			["ly"] = 5.6,
			["lz"] = 6.25,
			["yaw"] = -90,
			["tilt"] = 3
		},
		{
			["landmark"] = "wreck",
			["lx"] = -4.6,
			["ly"] = 5.4,
			["lz"] = -22.4,
			["yaw"] = 180,
			["tilt"] = -6
		},
		{
			["landmark"] = "dome1",
			["lx"] = -5.2,
			["ly"] = 6,
			["lz"] = -16,
			["yaw"] = 0,
			["tilt"] = 5
		},
		{
			["landmark"] = "sled1",
			["lx"] = 6,
			["ly"] = 5.2,
			["lz"] = 7.2,
			["yaw"] = 0,
			["tilt"] = -3
		},
		{
			["landmark"] = "sled3",
			["lx"] = 6,
			["ly"] = 5.2,
			["lz"] = 7.2,
			["yaw"] = 0,
			["tilt"] = 4
		},
		{
			["landmark"] = "icerig",
			["lx"] = -5,
			["ly"] = 3.6,
			["lz"] = 8,
			["yaw"] = -90,
			["tilt"] = -5
		},
		{
			["landmark"] = "hangar",
			["lx"] = 20,
			["ly"] = 6.5,
			["lz"] = -32.9,
			["yaw"] = 0,
			["tilt"] = 3
		},
		{
			["landmark"] = "icecave",
			["lx"] = 0,
			["ly"] = 5.2,
			["lz"] = 23.4,
			["yaw"] = 0,
			["tilt"] = -4
		},
		{
			["landmark"] = "stash1",
			["lx"] = 0,
			["ly"] = 5,
			["lz"] = 3.35,
			["yaw"] = 180,
			["tilt"] = 6
		},
		{
			["landmark"] = "pylon",
			["lx"] = -2.5,
			["ly"] = 4.4,
			["lz"] = 1.3,
			["yaw"] = 90,
			["tilt"] = -3
		}
	}
}
v1.bunker = v5
return v1