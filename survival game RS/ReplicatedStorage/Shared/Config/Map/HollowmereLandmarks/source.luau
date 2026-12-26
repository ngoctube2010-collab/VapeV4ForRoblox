local v1 = {
	["floorTop"] = 24.8,
	["legs"] = 24,
	["half"] = 4.5,
	["roof"] = 32
}
local v2 = {
	["half"] = 7,
	["wall"] = 2,
	["height"] = 22.4,
	["gapWidth"] = 4.5,
	["gapHeight"] = 6.5,
	["gapZ"] = -5.8
}
local v3 = {
	["width"] = 18,
	["depth"] = 24,
	["wall"] = 13,
	["loftTop"] = 7.5,
	["loftFrom"] = -1,
	["ridge"] = 21
}
local v4 = {
	["roomTop"] = 20.5,
	["capTop"] = 28.5,
	["ladder"] = nil,
	["capLadder"] = nil,
	["stage"] = nil,
	["canopy"] = nil,
	["ladder"] = { 3.6, -3.6 },
	["capLadder"] = { 3.6, 3.6 },
	["stage"] = {
		["out"] = 8.8,
		["front"] = -2.5,
		["back"] = 4.6,
		["door"] = nil,
		["door"] = { -2.5, 1.7 }
	},
	["canopy"] = {
		["out"] = 12.1,
		["front"] = -6.1,
		["back"] = 6.45,
		["high"] = 28.67,
		["low"] = 26.5
	}
}
local v5 = {
	["at"] = nil,
	["top"] = 30.5,
	["at"] = { -28, 18 }
}
local v6 = {
	["at"] = nil,
	["floor"] = 0.5,
	["at"] = { 22, 20 }
}
local v7 = {
	["at"] = nil,
	["floor"] = -10.5,
	["hole"] = 5.2,
	["carve"] = 13,
	["lining"] = 1,
	["ladder"] = 2,
	["back"] = 0.8,
	["at"] = { -8, -2 }
}
local v8 = {
	["at"] = 8,
	["inner"] = 3.5,
	["rim"] = 1.6,
	["water"] = -15.5,
	["floor"] = -19,
	["shelf"] = -18,
	["ceiling"] = -10.5,
	["ladder"] = 10.5,
	["carve"] = nil,
	["kerb"] = 7.25,
	["kerbTop"] = -0.5,
	["chamber"] = nil,
	["carve"] = {
		["top"] = 7,
		["under"] = 10
	},
	["chamber"] = { -8, 14.5 }
}
local v9 = {
	["floor"] = -11,
	["stageTop"] = 3,
	["landing"] = -6,
	["upper"] = nil,
	["lower"] = nil,
	["hole"] = nil,
	["upper"] = {
		["from"] = 8,
		["to"] = -3.7,
		["lz"] = -2.2,
		["width"] = 3.4
	},
	["lower"] = {
		["from"] = -3.7,
		["to"] = 2.8,
		["lz"] = 2,
		["width"] = 3.8
	},
	["hole"] = {
		["lx"] = 2.65,
		["lz"] = -2.2,
		["sx"] = 10.7,
		["sz"] = 3.6
	}
}
local v10 = {
	["floor"] = 0.15,
	["height"] = 9
}
local v11 = {
	["plinthTop"] = 5,
	["head"] = nil,
	["headFloor"] = 0.3,
	["door"] = nil,
	["room"] = nil,
	["chest"] = nil,
	["facing"] = 55,
	["head"] = {
		["x"] = 17,
		["z"] = -14,
		["yaw"] = -35
	},
	["door"] = {
		["x"] = 12.904,
		["z"] = -16.868,
		["w"] = 4.9,
		["h"] = 7.55
	},
	["room"] = {
		["x"] = 14.87,
		["z"] = -15.491,
		["w"] = 9,
		["d"] = 3
	},
	["chest"] = {
		["x"] = 17.4915,
		["z"] = -13.6558
	}
}
local v12 = {
	["floor"] = 0.3,
	["deck"] = 34,
	["ladder"] = nil,
	["door"] = nil,
	["ladder"] = { -7.5, 0 },
	["door"] = {
		["w"] = 4,
		["h"] = 7.5
	}
}
local v13 = {
	["top"] = 2,
	["steps"] = nil,
	["steps"] = {
		["from"] = -12.5,
		["to"] = -9.5
	}
}
local v14 = {
	["shelf"] = 10,
	["rise"] = 4.4,
	["seconds"] = 1.2,
	["hold"] = 1.5
}
local v15 = {}
local v16 = {
	["id"] = "ranger",
	["kind"] = "RangerTower",
	["model"] = "RangerTower",
	["fit"] = nil,
	["zone"] = "pinewood",
	["name"] = "RANGER TOWER",
	["x"] = -46,
	["z"] = -379.5,
	["yaw"] = 175,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "ladder",
			["name"] = "ladder",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -5.7,
			["h"] = nil,
			["h"] = v1.floorTop
		},
		{
			["kind"] = "deck",
			["name"] = "cabin",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 0,
			["w"] = 9.2,
			["d"] = 9.2,
			["ly"] = v1.floorTop
		}
	},
	["pad"] = {
		["flat"] = 8,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -7,
		["x1"] = 7,
		["z0"] = -7,
		["z1"] = 6.5
	},
	["chests"] = {
		{
			["id"] = "lm:ranger",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 1.2,
			["yaw"] = 0,
			["ly"] = v1.floorTop
		}
	},
	["dims"] = v1
}
local v17 = {
	["id"] = "oak",
	["kind"] = "HollowOak",
	["model"] = "HollowOak",
	["fit"] = nil,
	["zone"] = "pinewood",
	["name"] = "HOLLOW OAK",
	["x"] = -109.25,
	["z"] = -262.2,
	["yaw"] = 30,
	["pad"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "gap",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = nil,
			["w"] = nil,
			["h"] = nil,
			["crawl"] = true,
			["lz"] = v2.gapZ,
			["w"] = v2.gapWidth,
			["h"] = v2.gapHeight
		},
		{
			["kind"] = "room",
			["name"] = "hollow",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -1
		}
	},
	["pad"] = {
		["flat"] = 9,
		["blend"] = 8
	},
	["dims"] = v2
}
local v18 = {
	["id"] = "crate",
	["kind"] = "CaughtCrate",
	["model"] = "CaughtCrateChute",
	["zone"] = "pinewood",
	["name"] = "THE CAUGHT CRATE",
	["x"] = -82.8,
	["z"] = -178.25,
	["yaw"] = 205,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 7,
		["blend"] = 8
	},
	["footprint"] = {
		["x0"] = -10.5,
		["x1"] = 10.5,
		["z0"] = -10.5,
		["z1"] = 10.5
	},
	["chests"] = {
		{
			["id"] = "cache:crate",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 18.1,
			["lz"] = -3.6,
			["yaw"] = -90
		}
	},
	["dims"] = {
		["scale"] = 1.25,
		["deck"] = 12.4,
		["stand"] = nil,
		["stands"] = nil,
		["stand"] = { 3.6, -3.6 },
		["stands"] = {
			{ -3.6, -3.6 },
			{ 3.6, 1.2 }
		}
	}
}
local v19 = {
	["id"] = "mast",
	["kind"] = "RelayMast",
	["model"] = "RelayMast",
	["fit"] = nil,
	["zone"] = "falls",
	["name"] = "THE RELAY MAST",
	["x"] = 220.5,
	["z"] = -367.5,
	["yaw"] = 149,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -4.7,
			["w"] = nil,
			["h"] = nil,
			["ly"] = v12.floor,
			["w"] = v12.door.w,
			["h"] = v12.door.h
		},
		{
			["kind"] = "room",
			["name"] = "hut",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -2.8,
			["w"] = 8.6,
			["d"] = 3,
			["ly"] = v12.floor
		},
		{
			["kind"] = "ladder",
			["name"] = "ladder",
			["lx"] = nil,
			["ly"] = 0,
			["lz"] = nil,
			["h"] = nil,
			["lx"] = v12.ladder[1],
			["lz"] = v12.ladder[2],
			["h"] = v12.deck
		},
		{
			["kind"] = "deck",
			["name"] = "deckFront",
			["lx"] = 0.9,
			["ly"] = nil,
			["lz"] = -5,
			["w"] = 15.4,
			["d"] = 7.2,
			["ly"] = v12.deck
		},
		{
			["kind"] = "deck",
			["name"] = "deckBack",
			["lx"] = 0.9,
			["ly"] = nil,
			["lz"] = 7.5,
			["w"] = 15.4,
			["d"] = 2.2,
			["ly"] = v12.deck
		}
	},
	["pad"] = {
		["flat"] = 12,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -9.5,
		["x1"] = 9.5,
		["z0"] = -9.5,
		["z1"] = 9.5
	},
	["chests"] = {
		{
			["id"] = "lm:mast",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 0.5,
			["yaw"] = 0,
			["ly"] = v12.floor
		},
		{
			["id"] = "lm:mastdeck",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 4.7,
			["yaw"] = 180,
			["ly"] = v12.deck
		}
	},
	["dims"] = v12
}
local v20 = {
	["id"] = "shrine",
	["kind"] = "IslandShrine",
	["model"] = "IslandShrine",
	["fit"] = nil,
	["zone"] = "lake",
	["name"] = "ISLAND SHRINE",
	["x"] = 385.25,
	["z"] = -51.75,
	["yaw"] = 200,
	["pad"] = nil,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "shrine",
			["lx"] = 0,
			["ly"] = 0.9,
			["lz"] = -4
		},
		{
			["kind"] = "ladder",
			["name"] = "well",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = nil,
			["h"] = nil,
			["climb"] = 180,
			["ly"] = v8.water,
			["lz"] = v8.ladder,
			["h"] = v8.rim - v8.water
		},
		{
			["kind"] = "room",
			["name"] = "wellDrop",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 6.4,
			["w"] = nil,
			["d"] = 3.8,
			["h"] = nil,
			["ly"] = v8.water,
			["w"] = 2 * v8.inner,
			["h"] = v8.rim - v8.water + 2
		}
	},
	["pad"] = {
		["flat"] = 10,
		["blend"] = 3
	},
	["footprint"] = {
		["x0"] = -5.5,
		["x1"] = 5.5,
		["z0"] = -10,
		["z1"] = 13
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -14.75,
			["lz"] = 3.25,
			["sx"] = 13,
			["sy"] = 8.5,
			["sz"] = 22.5,
			["open"] = false
		},
		{
			["lx"] = 0,
			["ly"] = -2.5,
			["lz"] = nil,
			["sx"] = nil,
			["sy"] = 4,
			["sz"] = nil,
			["open"] = true,
			["lz"] = v8.at,
			["sx"] = v8.carve.top,
			["sz"] = v8.carve.top
		},
		{
			["lx"] = 0,
			["ly"] = -8.5,
			["lz"] = nil,
			["sx"] = nil,
			["sy"] = 4,
			["sz"] = nil,
			["open"] = false,
			["lz"] = v8.at,
			["sx"] = v8.carve.under,
			["sz"] = v8.carve.under
		},
		{
			["lx"] = 0,
			["ly"] = -17.25,
			["lz"] = 3.25,
			["sx"] = 13,
			["sy"] = 3.5,
			["sz"] = 22.5,
			["material"] = "Water",
			["open"] = false
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = -10.5,
			["lz"] = 3.25,
			["sx"] = 13,
			["sy"] = 18,
			["sz"] = 22.5
		}
	},
	["chests"] = {
		{
			["id"] = "lm:shrine",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0.9,
			["lz"] = -6.2,
			["yaw"] = 0
		},
		{
			["id"] = "cache:well",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -4.6,
			["yaw"] = 180,
			["ly"] = v8.shelf
		}
	},
	["dims"] = v8
}
local v21 = {
	["id"] = "barn",
	["kind"] = "Barn",
	["model"] = "Barn",
	["fit"] = nil,
	["zone"] = "goldfields",
	["name"] = "BARN",
	["x"] = 350.75,
	["z"] = 246.1,
	["yaw"] = 0,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 0.2,
			["lz"] = -11.6
		},
		{
			["kind"] = "room",
			["name"] = "floor",
			["lx"] = 0,
			["ly"] = 0.2,
			["lz"] = -6
		},
		{
			["kind"] = "ladder",
			["name"] = "ladder",
			["lx"] = -5,
			["ly"] = 0.2,
			["lz"] = -2,
			["h"] = nil,
			["h"] = v3.loftTop - 0.2
		},
		{
			["kind"] = "deck",
			["name"] = "loft",
			["lx"] = 1,
			["ly"] = nil,
			["lz"] = 1,
			["ly"] = v3.loftTop
		}
	},
	["pad"] = {
		["flat"] = 0,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 13,
			["hz"] = 16
		}
	},
	["chests"] = {
		{
			["id"] = "lm:barn",
			["kind"] = "landmark",
			["lx"] = -4,
			["ly"] = nil,
			["lz"] = 1.5,
			["yaw"] = 0,
			["ly"] = v3.loftTop
		}
	},
	["dims"] = v3
}
local v22 = {
	["id"] = "windmill",
	["kind"] = "Windmill",
	["model"] = "Windmill",
	["fit"] = nil,
	["zone"] = "goldfields",
	["name"] = "WINDMILL",
	["x"] = 400.2,
	["z"] = 365.7,
	["yaw"] = 25,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -5.4
		},
		{
			["kind"] = "ladder",
			["name"] = "ladder",
			["lx"] = nil,
			["ly"] = 0,
			["lz"] = nil,
			["h"] = nil,
			["climb"] = -90,
			["lx"] = v4.ladder[1],
			["lz"] = v4.ladder[2],
			["h"] = v4.roomTop
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = -0.5,
			["ly"] = nil,
			["lz"] = -1.3,
			["ly"] = v4.roomTop
		},
		{
			["kind"] = "ladder",
			["name"] = "capLadder",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["h"] = nil,
			["climb"] = 180,
			["lx"] = v4.capLadder[1],
			["ly"] = v4.roomTop,
			["lz"] = v4.capLadder[2],
			["h"] = v4.capTop - v4.roomTop
		},
		{
			["kind"] = "deck",
			["name"] = "cap",
			["lx"] = -1.2,
			["ly"] = nil,
			["lz"] = 2.4,
			["yaw"] = 180,
			["ly"] = v4.capTop
		},
		{
			["kind"] = "door",
			["name"] = "doorE",
			["lx"] = 5.2,
			["ly"] = nil,
			["lz"] = -0.4,
			["yaw"] = 90,
			["ly"] = v4.roomTop
		},
		{
			["kind"] = "door",
			["name"] = "doorW",
			["lx"] = -5.2,
			["ly"] = nil,
			["lz"] = -0.4,
			["yaw"] = 90,
			["ly"] = v4.roomTop
		},
		{
			["kind"] = "deck",
			["name"] = "stageE",
			["lx"] = 6.9,
			["ly"] = nil,
			["lz"] = 1.05,
			["yaw"] = -90,
			["w"] = 6.9,
			["d"] = 2.8,
			["ly"] = v4.roomTop
		},
		{
			["kind"] = "deck",
			["name"] = "stageW",
			["lx"] = -6.9,
			["ly"] = nil,
			["lz"] = 1.05,
			["yaw"] = 90,
			["w"] = 6.9,
			["d"] = 2.8,
			["ly"] = v4.roomTop
		},
		{
			["kind"] = "jump",
			["name"] = "jumpE",
			["lx"] = 6.9,
			["ly"] = nil,
			["lz"] = 4,
			["ly"] = v4.roomTop
		},
		{
			["kind"] = "jump",
			["name"] = "jumpW",
			["lx"] = -6.9,
			["ly"] = nil,
			["lz"] = -2,
			["ly"] = v4.roomTop
		}
	},
	["pad"] = {
		["flat"] = 10,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -12.5,
		["x1"] = 12.5,
		["z0"] = -7,
		["z1"] = 6.5
	},
	["chests"] = {
		{
			["id"] = "lm:windmill",
			["kind"] = "landmark",
			["lx"] = -0.5,
			["ly"] = nil,
			["lz"] = 1.4,
			["yaw"] = 0,
			["ly"] = v4.roomTop
		}
	},
	["switch"] = {
		["index"] = 2,
		["lx"] = -1.2,
		["ly"] = nil,
		["lz"] = 4.4,
		["yaw"] = 0,
		["ly"] = v4.capTop + 1.5
	},
	["dims"] = v4
}
local v23 = {
	["id"] = "tally",
	["kind"] = "Tally",
	["model"] = "TallyStones",
	["fit"] = nil,
	["zone"] = "goldfields",
	["name"] = "THE TALLY",
	["x"] = 272.5,
	["z"] = 148.5,
	["yaw"] = 61,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "stair",
			["name"] = "steps",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = nil,
			["to"] = nil,
			["w"] = 4,
			["lz"] = v13.steps.from,
			["to"] = { 0, v13.top, v13.steps.to }
		},
		{
			["kind"] = "deck",
			["name"] = "daisFront",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -6.05,
			["w"] = 18.2,
			["d"] = 6.1,
			["ly"] = v13.top
		},
		{
			["kind"] = "deck",
			["name"] = "daisBack",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 6.05,
			["w"] = 18.2,
			["d"] = 6.1,
			["ly"] = v13.top
		}
	},
	["pad"] = {
		["flat"] = 23,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -27.5,
		["x1"] = 18.5,
		["z0"] = -18.5,
		["z1"] = 20.5
	},
	["chests"] = {
		{
			["id"] = "lm:tally",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -6,
			["yaw"] = 0,
			["ly"] = v13.top
		}
	},
	["dims"] = v13
}
local v24 = {
	["id"] = "outpost",
	["kind"] = "Outpost",
	["model"] = nil,
	["fit"] = nil,
	["zone"] = "outpost",
	["name"] = "THE OUTPOST",
	["x"] = 0,
	["z"] = 386.4,
	["yaw"] = 0,
	["pad"] = nil,
	["carves"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["caves"] = nil,
	["dims"] = nil,
	["model"] = {
		"OutpostTower",
		"OutpostBarracks",
		"OutpostVault",
		"OutpostGrounds"
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "gate",
			["lx"] = 0,
			["ly"] = 0.5,
			["lz"] = -35
		},
		{
			["kind"] = "ladder",
			["name"] = "towerLadder",
			["lx"] = nil,
			["ly"] = 0.5,
			["lz"] = nil,
			["h"] = nil,
			["lx"] = v5.at[1],
			["lz"] = v5.at[2] - 5.6,
			["h"] = v5.top - 0.5
		},
		{
			["kind"] = "deck",
			["name"] = "tower",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["lx"] = v5.at[1],
			["ly"] = v5.top,
			["lz"] = v5.at[2]
		},
		{
			["kind"] = "door",
			["name"] = "barracksDoor",
			["lx"] = 16.4,
			["ly"] = 0.6,
			["lz"] = -14,
			["yaw"] = 90
		},
		{
			["kind"] = "room",
			["name"] = "barracks",
			["lx"] = 18.6,
			["ly"] = 0.6,
			["lz"] = -13.5,
			["yaw"] = 90
		},
		{
			["kind"] = "room",
			["name"] = "barracksLoot",
			["lx"] = 28,
			["ly"] = 0.6,
			["lz"] = -14.5,
			["yaw"] = 90
		},
		{
			["kind"] = "door",
			["name"] = "vaultDoor",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = 14,
			["w"] = 4,
			["h"] = 7.5,
			["lx"] = v6.at[1],
			["ly"] = v6.floor
		},
		{
			["kind"] = "room",
			["name"] = "vault",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["lx"] = v6.at[1],
			["ly"] = v6.floor,
			["lz"] = v6.at[2]
		},
		{
			["kind"] = "ladder",
			["name"] = "drainLadder",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["h"] = nil,
			["lx"] = v7.at[1] + 3.6,
			["ly"] = v7.floor,
			["lz"] = v7.at[2],
			["h"] = 0.5 - v7.floor
		},
		{
			["kind"] = "room",
			["name"] = "sewer",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = 90,
			["h"] = 5.9,
			["crawl"] = true,
			["lx"] = v7.at[1] - 13,
			["ly"] = v7.floor,
			["lz"] = v7.at[2]
		}
	},
	["pad"] = {
		["flat"] = 0,
		["blend"] = 14,
		["box"] = nil,
		["box"] = {
			["hx"] = 50,
			["hz"] = 40
		}
	},
	["carves"] = {
		{
			["lx"] = nil,
			["ly"] = -5,
			["lz"] = nil,
			["sx"] = nil,
			["sy"] = 11,
			["sz"] = nil,
			["open"] = true,
			["lx"] = v7.at[1],
			["lz"] = v7.at[2],
			["sx"] = v7.carve,
			["sz"] = v7.carve
		},
		{
			["lx"] = nil,
			["ly"] = -7.3,
			["lz"] = nil,
			["sx"] = 26,
			["sy"] = 6.4,
			["sz"] = 6.4,
			["open"] = false,
			["lx"] = v7.at[1] - 13,
			["lz"] = v7.at[2]
		}
	},
	["chests"] = {
		{
			["id"] = "lm:tower",
			["kind"] = "landmark",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = 0,
			["lx"] = v5.at[1] + 1.5,
			["ly"] = v5.top,
			["lz"] = v5.at[2] + 0.8
		},
		{
			["id"] = "lm:barracks",
			["kind"] = "landmark",
			["lx"] = 30,
			["ly"] = 0.6,
			["lz"] = -14.5,
			["yaw"] = 90
		},
		{
			["id"] = "cache:drain",
			["kind"] = "cache",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = -90,
			["lx"] = v7.at[1] - 22.2,
			["ly"] = v7.floor,
			["lz"] = v7.at[2]
		},
		{
			["id"] = "vault:1",
			["kind"] = "vault",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = 0,
			["lx"] = v6.at[1] - 3.5,
			["ly"] = v6.floor,
			["lz"] = v6.at[2] + 1.5
		},
		{
			["id"] = "vault:2",
			["kind"] = "vault",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = 0,
			["lx"] = v6.at[1] + 3.5,
			["ly"] = v6.floor,
			["lz"] = v6.at[2] + 1.5
		}
	},
	["switch"] = {
		["index"] = 1,
		["lx"] = nil,
		["ly"] = nil,
		["lz"] = nil,
		["yaw"] = 0,
		["lx"] = v5.at[1] - 2.6,
		["ly"] = v5.top + 1.6,
		["lz"] = v5.at[2] - 3.2
	},
	["caves"] = {
		{
			["lx"] = nil,
			["ly"] = -7.3,
			["lz"] = nil,
			["sx"] = 28,
			["sy"] = 7,
			["sz"] = 7,
			["lx"] = v7.at[1] - 13,
			["lz"] = v7.at[2]
		},
		{
			["lx"] = nil,
			["ly"] = -5.5,
			["lz"] = nil,
			["sx"] = nil,
			["sy"] = 10,
			["sz"] = nil,
			["lx"] = v7.at[1],
			["lz"] = v7.at[2],
			["sx"] = v7.carve,
			["sz"] = v7.carve
		}
	},
	["dims"] = {
		["tower"] = nil,
		["vault"] = nil,
		["drain"] = nil,
		["hx"] = 45,
		["hz"] = 35,
		["gate"] = 7,
		["tower"] = v5,
		["vault"] = v6,
		["drain"] = v7
	}
}
__set_list(v15, 1, {v16, {
	["id"] = "woodcutter",
	["kind"] = "WoodcutterHut",
	["model"] = "AbandonedCabin",
	["fit"] = nil,
	["zone"] = "pinewood",
	["name"] = "WOODCUTTER\'S HUT",
	["x"] = 66.7,
	["z"] = -273.7,
	["yaw"] = 120,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = -2.5,
			["ly"] = 0.6,
			["lz"] = -5.5
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 0,
			["ly"] = 0.6,
			["lz"] = 0
		},
		{
			["kind"] = "room",
			["name"] = "loot",
			["lx"] = 2.5,
			["ly"] = 0.6,
			["lz"] = 0.5
		}
	},
	["pad"] = {
		["flat"] = 10,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -9.5,
		["x1"] = 9.5,
		["z0"] = -9.5,
		["z1"] = 7
	},
	["chests"] = {
		{
			["id"] = "lm:woodcutter",
			["kind"] = "landmark",
			["lx"] = 3.8,
			["ly"] = 0.6,
			["lz"] = -2.1,
			["yaw"] = 180
		}
	}
}, v17, v18, {
	["id"] = "overlook",
	["kind"] = "Overlook",
	["model"] = "Overlook",
	["fit"] = nil,
	["zone"] = "falls",
	["name"] = "FALLS OVERLOOK",
	["x"] = 301.3,
	["z"] = -235.75,
	["yaw"] = 180,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "deck",
			["name"] = "shelf",
			["lx"] = 0,
			["ly"] = 2,
			["lz"] = -2
		}
	},
	["pad"] = {
		["flat"] = 9,
		["blend"] = 8
	},
	["footprint"] = {
		["x0"] = -9.5,
		["x1"] = 9,
		["z0"] = -6.5,
		["z1"] = 9
	},
	["chests"] = {
		{
			["id"] = "lm:overlook",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 2,
			["lz"] = 0.5,
			["yaw"] = 0
		}
	}
}, {
	["id"] = "falls",
	["kind"] = "Falls",
	["model"] = "FallsLedge",
	["fit"] = nil,
	["zone"] = "falls",
	["name"] = "THE FALLS",
	["x"] = 343,
	["z"] = -191.1,
	["yaw"] = 0,
	["y"] = 4,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "deck",
			["name"] = "ledge",
			["lx"] = -20,
			["ly"] = 3.2,
			["lz"] = -4.7,
			["yaw"] = 90
		},
		{
			["kind"] = "room",
			["name"] = "cave",
			["lx"] = -6,
			["ly"] = 3.2,
			["lz"] = -26
		}
	},
	["footprint"] = {
		["x0"] = -40.5,
		["x1"] = 14.5,
		["z0"] = -29.5,
		["z1"] = 18
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = 8,
			["lz"] = -14,
			["sx"] = 8,
			["sy"] = 10,
			["sz"] = 26,
			["open"] = true
		},
		{
			["lx"] = -6,
			["ly"] = 9,
			["lz"] = -26,
			["sx"] = 18,
			["sy"] = 12,
			["sz"] = 16,
			["open"] = false
		},
		{
			["lx"] = -9,
			["ly"] = 28,
			["lz"] = -26,
			["sx"] = 4,
			["sy"] = 34,
			["sz"] = 4,
			["open"] = true
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 8,
			["lz"] = -16,
			["sx"] = 8,
			["sy"] = 10,
			["sz"] = 20
		},
		{
			["lx"] = -6,
			["ly"] = 9,
			["lz"] = -26,
			["sx"] = 18,
			["sy"] = 12,
			["sz"] = 16
		}
	},
	["chests"] = {
		{
			["id"] = "cache:falls",
			["kind"] = "cache",
			["lx"] = -9,
			["ly"] = 3.2,
			["lz"] = -30,
			["yaw"] = 180
		}
	},
	["dims"] = {
		["lipY"] = 44,
		["lipZ"] = -12,
		["curtainZ"] = 1.5,
		["width"] = 16,
		["ledgeTop"] = 3.2,
		["ledgeFrom"] = -44,
		["ledgeZ"] = -3.4
	}
}, v19, {
	["id"] = "boathouse",
	["kind"] = "Boathouse",
	["model"] = "Boathouse",
	["fit"] = nil,
	["zone"] = "lake",
	["name"] = "BOATHOUSE",
	["x"] = 244.95,
	["z"] = 17.25,
	["yaw"] = 90,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 1.2,
			["lz"] = -9.7
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 0,
			["ly"] = 1.2,
			["lz"] = -3
		},
		{
			["kind"] = "room",
			["name"] = "loot",
			["lx"] = -1,
			["ly"] = 1.2,
			["lz"] = -6
		}
	},
	["pad"] = {
		["flat"] = 7,
		["blend"] = 8,
		["lz"] = -8
	},
	["footprint"] = {
		["x0"] = -7,
		["x1"] = 7,
		["z0"] = -11.5,
		["z1"] = 17.5
	},
	["chests"] = {
		{
			["id"] = "lm:boathouse",
			["kind"] = "landmark",
			["lx"] = -3,
			["ly"] = 1.2,
			["lz"] = -6,
			["yaw"] = 90
		}
	},
	["dims"] = {
		["floor"] = 1.2,
		["length"] = 26,
		["land"] = 10,
		["width"] = 11
	}
}, v20, {
	["id"] = "boat",
	["kind"] = "SunkenBoat",
	["model"] = "SunkenBoat",
	["fit"] = nil,
	["zone"] = "lake",
	["name"] = "SUNKEN BOAT",
	["x"] = 259.9,
	["z"] = -59.8,
	["yaw"] = 25,
	["ground"] = true,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 0,
			["ly"] = 0.45,
			["lz"] = -2
		}
	},
	["footprint"] = {
		["x0"] = -4,
		["x1"] = 4,
		["z0"] = -7.5,
		["z1"] = 6
	},
	["chests"] = {
		{
			["id"] = "cache:boat",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0.45,
			["lz"] = 0.6,
			["yaw"] = 0
		}
	}
}, {
	["id"] = "farmstead",
	["kind"] = "Farmstead",
	["model"] = "Farmstead",
	["fit"] = nil,
	["zone"] = "goldfields",
	["name"] = "FARMSTEAD",
	["x"] = 246.1,
	["z"] = 280.6,
	["yaw"] = 45,
	["pad"] = nil,
	["footprint"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 3,
			["ly"] = 1.1,
			["lz"] = -4.65
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 0,
			["ly"] = 1.1,
			["lz"] = 0,
			["w"] = 12.6,
			["d"] = 8.6
		},
		{
			["kind"] = "deck",
			["name"] = "porch",
			["lx"] = 0,
			["ly"] = 1.1,
			["lz"] = -7
		}
	},
	["pad"] = {
		["flat"] = 13,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -15.5,
		["x1"] = 15.5,
		["z0"] = -9.5,
		["z1"] = 26.5
	}
}, v21, v22, {
	["id"] = "xstone",
	["kind"] = "MarkedStone",
	["model"] = "MarkedStone",
	["fit"] = nil,
	["zone"] = "goldfields",
	["name"] = "THE MARKED STONE",
	["x"] = 224.25,
	["z"] = 446.2,
	["yaw"] = 27,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -5.1
		}
	},
	["pad"] = {
		["flat"] = 7,
		["blend"] = 8
	},
	["footprint"] = {
		["x0"] = -6,
		["x1"] = 6,
		["z0"] = -7.7,
		["z1"] = 4.5
	},
	["chests"] = {
		{
			["id"] = "cache:xstone",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = -2,
			["lz"] = -2.5,
			["yaw"] = 0
		}
	}
}, v23, v24})
local v25 = {
	["id"] = "cart",
	["kind"] = "SunkenCart",
	["model"] = "WreckedCart",
	["zone"] = "fenmarsh",
	["name"] = "SUNKEN CART",
	["x"] = -287.5,
	["z"] = 404.8,
	["yaw"] = 20,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 7,
		["blend"] = 6,
		["lz"] = 2.5
	},
	["footprint"] = {
		["x0"] = -4.5,
		["x1"] = 6,
		["z0"] = 1,
		["z1"] = 10
	},
	["chests"] = {
		{
			["id"] = "lm:cart",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = 0,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["cart"] = { 2.6, 4.75, 0 }
	}
}
local v26 = {
	["id"] = "mine",
	["kind"] = "Mine",
	["model"] = "MineGallery",
	["fit"] = nil,
	["zone"] = "greyrock",
	["name"] = "THE MINE",
	["x"] = -324.3,
	["z"] = -46,
	["yaw"] = -90,
	["pad"] = nil,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "portal",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 0.4,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "gallery",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 12,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "galleryEnd",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 28,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "junction",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 38,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "fork",
			["lx"] = -14,
			["ly"] = nil,
			["lz"] = 38,
			["yaw"] = 90,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "cache",
			["lx"] = -18.5,
			["ly"] = nil,
			["lz"] = 38,
			["yaw"] = 90,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "forkLeft",
			["lx"] = 8.4,
			["ly"] = nil,
			["lz"] = 38,
			["yaw"] = 90,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "passLeft",
			["lx"] = 3.85,
			["ly"] = nil,
			["lz"] = 38,
			["ly"] = v10.floor
		},
		{
			["kind"] = "room",
			["name"] = "passRight",
			["lx"] = -3.85,
			["ly"] = nil,
			["lz"] = 38,
			["ly"] = v10.floor
		}
	},
	["pad"] = {
		["flat"] = 7,
		["blend"] = 9,
		["lz"] = -5
	},
	["footprint"] = {
		["x0"] = -11.5,
		["x1"] = 9.5,
		["z0"] = -11.6,
		["z1"] = 7
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = 4.5,
			["lz"] = 16,
			["sx"] = 8,
			["sy"] = 9,
			["sz"] = 34,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = 4.5,
			["lz"] = 38,
			["sx"] = 11,
			["sy"] = 9,
			["sz"] = 10,
			["open"] = false
		},
		{
			["lx"] = -15,
			["ly"] = 4.5,
			["lz"] = 38,
			["sx"] = 22,
			["sy"] = 8,
			["sz"] = 7,
			["open"] = false
		},
		{
			["lx"] = 12,
			["ly"] = 4.5,
			["lz"] = 38,
			["sx"] = 16,
			["sy"] = 8,
			["sz"] = 7,
			["open"] = false
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 4.5,
			["lz"] = 20,
			["sx"] = 8,
			["sy"] = 9,
			["sz"] = 28
		},
		{
			["lx"] = 0,
			["ly"] = 4.5,
			["lz"] = 38,
			["sx"] = 11,
			["sy"] = 9,
			["sz"] = 10
		},
		{
			["lx"] = -15,
			["ly"] = 4.5,
			["lz"] = 38,
			["sx"] = 22,
			["sy"] = 8,
			["sz"] = 7
		},
		{
			["lx"] = 12,
			["ly"] = 4.5,
			["lz"] = 38,
			["sx"] = 16,
			["sy"] = 8,
			["sz"] = 7
		}
	},
	["chests"] = {
		{
			["id"] = "cache:mine",
			["kind"] = "cache",
			["lx"] = 11.6,
			["ly"] = nil,
			["lz"] = 38,
			["yaw"] = 90,
			["sealed"] = "egg:orecart",
			["ly"] = v10.floor
		}
	},
	["dims"] = v10
}
local v27 = {
	["id"] = "lookout",
	["kind"] = "Lookout",
	["model"] = "LookoutCairn",
	["fit"] = nil,
	["zone"] = "greyrock",
	["name"] = "LOOKOUT CAIRN",
	["x"] = -396.75,
	["z"] = 86.25,
	["yaw"] = -115,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "stair",
			["name"] = "flight1",
			["lx"] = 10.6,
			["ly"] = 0,
			["lz"] = 7,
			["to"] = nil,
			["w"] = 3.4,
			["to"] = { 10.6, 5.73, -0.8 }
		},
		{
			["kind"] = "deck",
			["name"] = "landing",
			["lx"] = 10.3,
			["ly"] = 5.73,
			["lz"] = -2.45,
			["yaw"] = 90
		},
		{
			["kind"] = "stair",
			["name"] = "flight2",
			["lx"] = 8.9,
			["ly"] = 5.73,
			["lz"] = -2.45,
			["to"] = nil,
			["w"] = 3.3,
			["to"] = { 4.6, 8.6, -2.45 }
		},
		{
			["kind"] = "deck",
			["name"] = "deck",
			["lx"] = 0,
			["ly"] = 8.6,
			["lz"] = -1.4
		}
	},
	["pad"] = {
		["flat"] = 10,
		["blend"] = 8
	},
	["footprint"] = {
		["x0"] = -5.5,
		["x1"] = 12.5,
		["z0"] = -5.5,
		["z1"] = 7.5
	},
	["chests"] = {
		{
			["id"] = "lm:lookout",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 8.6,
			["lz"] = 0.6,
			["yaw"] = 0
		}
	}
}
local v28 = {
	["id"] = "cairn",
	["kind"] = "Cairn",
	["model"] = "Cairn",
	["fit"] = nil,
	["zone"] = "greyrock",
	["name"] = "THE CAIRN",
	["x"] = -388.7,
	["z"] = -50.6,
	["yaw"] = 15,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "jump",
			["name"] = "ledge1",
			["lx"] = 0,
			["ly"] = 3.5,
			["lz"] = -6.5
		},
		{
			["kind"] = "jump",
			["name"] = "ledge2",
			["lx"] = 6.5,
			["ly"] = 7,
			["lz"] = -3
		},
		{
			["kind"] = "jump",
			["name"] = "ledge3",
			["lx"] = 6.5,
			["ly"] = 10.5,
			["lz"] = 3.5
		},
		{
			["kind"] = "jump",
			["name"] = "core",
			["lx"] = 2.5,
			["ly"] = 14,
			["lz"] = 2.5
		},
		{
			["kind"] = "deck",
			["name"] = "crown",
			["lx"] = -1,
			["ly"] = 17.5,
			["lz"] = -1
		}
	},
	["pad"] = {
		["flat"] = 7,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -8.5,
		["x1"] = 10.5,
		["z0"] = -10,
		["z1"] = 8.5
	},
	["chests"] = {
		{
			["id"] = "cache:cairn",
			["kind"] = "cache",
			["lx"] = -1,
			["ly"] = 17.5,
			["lz"] = -1,
			["yaw"] = 180
		}
	},
	["dims"] = {
		["top"] = 17.5,
		["rise"] = 3.5,
		["core"] = nil,
		["crown"] = nil,
		["ledges"] = nil,
		["core"] = {
			["sx"] = 7,
			["sz"] = 7
		},
		["crown"] = {
			["lx"] = -1,
			["lz"] = -1,
			["sx"] = 4.9,
			["sz"] = 4.9
		},
		["ledges"] = {
			{
				["lx"] = 0,
				["lz"] = -6.5,
				["sx"] = 5,
				["sz"] = 5
			},
			{
				["lx"] = 6.5,
				["lz"] = -3,
				["sx"] = 5,
				["sz"] = 5
			},
			{
				["lx"] = 6.5,
				["lz"] = 3.5,
				["sx"] = 5,
				["sz"] = 5
			}
		}
	}
}
local v29 = {
	["id"] = "victor",
	["kind"] = "Unrecorded",
	["model"] = "VictorStatue",
	["fit"] = nil,
	["zone"] = "greyrock",
	["name"] = "THE UNRECORDED",
	["x"] = -407.5,
	["z"] = -159.5,
	["yaw"] = -111,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "stair",
			["name"] = "stair",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -12,
			["to"] = nil,
			["w"] = 5.6,
			["to"] = { 0, v11.plinthTop, -5 }
		},
		{
			["kind"] = "deck",
			["name"] = "ledge",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -2.65,
			["w"] = 25.2,
			["d"] = 3.9,
			["ly"] = v11.plinthTop
		},
		{
			["kind"] = "door",
			["name"] = "neck",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = nil,
			["w"] = nil,
			["h"] = nil,
			["lx"] = v11.door.x,
			["ly"] = v11.headFloor,
			["lz"] = v11.door.z,
			["yaw"] = v11.facing,
			["w"] = v11.door.w,
			["h"] = v11.door.h
		},
		{
			["kind"] = "room",
			["name"] = "head",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = nil,
			["w"] = nil,
			["d"] = nil,
			["lx"] = v11.room.x,
			["ly"] = v11.headFloor,
			["lz"] = v11.room.z,
			["yaw"] = v11.facing,
			["w"] = v11.room.w,
			["d"] = v11.room.d
		}
	},
	["pad"] = {
		["flat"] = 30,
		["blend"] = 14,
		["lx"] = 1,
		["lz"] = -4
	},
	["footprint"] = {
		["x0"] = -24,
		["x1"] = 25.5,
		["z0"] = -23,
		["z1"] = 14
	},
	["chests"] = {
		{
			["id"] = "lm:victor",
			["kind"] = "landmark",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["yaw"] = nil,
			["lx"] = v11.chest.x,
			["ly"] = v11.headFloor,
			["lz"] = v11.chest.z,
			["yaw"] = v11.facing
		}
	},
	["dims"] = v11
}
local v30 = {
	["id"] = "amphitheatre",
	["kind"] = "Amphitheatre",
	["model"] = "AmphitheatreStage",
	["fit"] = nil,
	["zone"] = "ruins",
	["name"] = "AMPHITHEATRE",
	["x"] = -345,
	["z"] = -345,
	["yaw"] = -135,
	["pad"] = nil,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "deck",
			["name"] = "stage",
			["lx"] = -5,
			["ly"] = nil,
			["lz"] = -0.5,
			["ly"] = v9.stageTop
		},
		{
			["kind"] = "stair",
			["name"] = "cryptUpper",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["to"] = nil,
			["w"] = nil,
			["lx"] = v9.upper.to,
			["ly"] = v9.landing,
			["lz"] = v9.upper.lz,
			["to"] = { v9.upper.from, v9.stageTop, v9.upper.lz },
			["w"] = v9.upper.width
		},
		{
			["kind"] = "deck",
			["name"] = "cryptLanding",
			["lx"] = -6.35,
			["ly"] = nil,
			["lz"] = 0,
			["w"] = 5.1,
			["d"] = 7.8,
			["ly"] = v9.landing
		},
		{
			["kind"] = "stair",
			["name"] = "cryptLower",
			["lx"] = nil,
			["ly"] = nil,
			["lz"] = nil,
			["to"] = nil,
			["w"] = nil,
			["lx"] = v9.lower.to,
			["ly"] = v9.floor,
			["lz"] = v9.lower.lz,
			["to"] = { v9.lower.from, v9.landing, v9.lower.lz },
			["w"] = v9.lower.width
		},
		{
			["kind"] = "room",
			["name"] = "crypt",
			["lx"] = 3.9,
			["ly"] = nil,
			["lz"] = 1.6,
			["yaw"] = 90,
			["ly"] = v9.floor
		},
		{
			["kind"] = "room",
			["name"] = "switch",
			["lx"] = 7.4,
			["ly"] = nil,
			["lz"] = -1.9,
			["yaw"] = 90,
			["ly"] = v9.floor
		}
	},
	["pad"] = {
		["flat"] = 0,
		["blend"] = 12,
		["box"] = nil,
		["lz"] = -10,
		["box"] = {
			["hx"] = 30,
			["hz"] = 32
		}
	},
	["footprint"] = {
		["x0"] = -31,
		["x1"] = 31,
		["z0"] = -30.5,
		["z1"] = 10
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -2,
			["lz"] = 0,
			["sx"] = 22,
			["sy"] = 4,
			["sz"] = 12,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = -8.5,
			["lz"] = 0,
			["sx"] = 24,
			["sy"] = 9,
			["sz"] = 14,
			["open"] = false
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = -4.3,
			["lz"] = 0,
			["sx"] = 18,
			["sy"] = 13.4,
			["sz"] = 8
		}
	},
	["chests"] = {
		{
			["id"] = "lm:stage",
			["kind"] = "landmark",
			["lx"] = -5,
			["ly"] = nil,
			["lz"] = 1.5,
			["yaw"] = 0,
			["ly"] = v9.stageTop
		},
		{
			["id"] = "cache:crypt",
			["kind"] = "cache",
			["lx"] = 5.7,
			["ly"] = nil,
			["lz"] = 1.4,
			["yaw"] = 90,
			["ly"] = v9.floor
		}
	},
	["switch"] = {
		["index"] = 3,
		["lx"] = 8.95,
		["ly"] = nil,
		["lz"] = -2.2,
		["yaw"] = 90,
		["ly"] = v9.floor + 3.2
	}
}
local v31 = {
	["floor"] = v9.floor,
	["stageTop"] = v9.stageTop,
	["landing"] = v9.landing,
	["stage"] = {
		["hx"] = 10,
		["hz"] = 5,
		["wall"] = 1
	},
	["hole"] = v9.hole,
	["stair"] = {
		["upper"] = nil,
		["lower"] = nil,
		["riser"] = 1,
		["tread"] = 1.3,
		["upper"] = v9.upper,
		["lower"] = v9.lower
	},
	["candles"] = {
		{ 8.6, 3.6 },
		{ 3.3, -3.6 }
	},
	["seats"] = {
		["inner"] = 14,
		["outer"] = 30,
		["tiers"] = 4,
		["rise"] = 2
	}
}
v30.dims = v31
local v32 = {
	["id"] = "bellhouse",
	["kind"] = "BellHouse",
	["model"] = false,
	["why"] = "part-built this round (the lead\'s DECISIONS \194\1672: no new meshes for the map lanes\' puzzles); a Blender BellHouse is later work",
	["fit"] = nil,
	["zone"] = "ruins",
	["name"] = "THE BELL HOUSE",
	["x"] = -255,
	["z"] = -330,
	["yaw"] = -140,
	["pad"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 0.4,
			["lz"] = 0.5,
			["w"] = 6,
			["h"] = 7.6
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 0,
			["ly"] = 0.4,
			["lz"] = 6
		},
		{
			["kind"] = "room",
			["name"] = "cacheLeft",
			["lx"] = 2.2,
			["ly"] = 0.4,
			["lz"] = 7.8,
			["yaw"] = 90
		},
		{
			["kind"] = "room",
			["name"] = "cacheRight",
			["lx"] = -2.2,
			["ly"] = 0.4,
			["lz"] = 7.8,
			["yaw"] = 90
		}
	},
	["pad"] = {
		["flat"] = 0,
		["blend"] = 10,
		["box"] = nil,
		["lz"] = 1.5,
		["box"] = {
			["hx"] = 12,
			["hz"] = 12
		}
	},
	["chests"] = {
		{
			["id"] = "cache:bells:1",
			["kind"] = "cache",
			["lx"] = 4.6,
			["ly"] = 0.4,
			["lz"] = 7.8,
			["yaw"] = 90,
			["sealed"] = "egg:bells"
		},
		{
			["id"] = "cache:bells:2",
			["kind"] = "cache",
			["lx"] = -4.6,
			["ly"] = 0.4,
			["lz"] = 7.8,
			["yaw"] = -90,
			["sealed"] = "egg:bells"
		}
	}
}
local v33 = {
	["id"] = "locker",
	["kind"] = "IvyLocker",
	["model"] = "IvyLocker",
	["fit"] = nil,
	["zone"] = "outpost",
	["name"] = "THE IVY LOCKER",
	["x"] = -119.5,
	["z"] = 432.5,
	["yaw"] = -15,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "ladder",
			["name"] = "ivy1",
			["lx"] = -6.55,
			["ly"] = 0,
			["lz"] = -5.55,
			["h"] = nil,
			["h"] = v14.shelf
		},
		{
			["kind"] = "ladder",
			["name"] = "ivy2",
			["lx"] = -4.55,
			["ly"] = 0,
			["lz"] = -5.55,
			["h"] = nil,
			["h"] = v14.shelf
		},
		{
			["kind"] = "deck",
			["name"] = "shelf",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -2.6,
			["ly"] = v14.shelf
		},
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = -1.45,
			["ly"] = v14.shelf
		}
	},
	["pad"] = {
		["flat"] = 12,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -11,
		["x1"] = 11.5,
		["z0"] = -8,
		["z1"] = 9.5
	},
	["chests"] = {
		{
			["id"] = "cache:locker",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 3.55,
			["yaw"] = 0,
			["ly"] = v14.shelf + 0.3
		}
	},
	["dims"] = v14
}
local v34 = {
	["id"] = "camp",
	["kind"] = "LastCamp",
	["model"] = "LastCamp",
	["fit"] = nil,
	["zone"] = "ruins",
	["name"] = "THE LAST CAMP",
	["x"] = -431.5,
	["z"] = -423.5,
	["yaw"] = 225,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "gap",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = 9,
			["w"] = 4.6,
			["h"] = 7
		},
		{
			["kind"] = "room",
			["name"] = "corridor",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = 13,
			["yaw"] = 90
		},
		{
			["kind"] = "room",
			["name"] = "clearing",
			["lx"] = -4.2,
			["ly"] = 0,
			["lz"] = 3.2
		},
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -0.1
		}
	},
	["pad"] = {
		["flat"] = 11,
		["blend"] = 8,
		["paintR"] = 7.5
	},
	["footprint"] = {
		["x0"] = -11.5,
		["x1"] = 11.5,
		["z0"] = -11.5,
		["z1"] = 19
	},
	["chests"] = {
		{
			["id"] = "cache:camp",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -3,
			["yaw"] = 180
		}
	},
	["dims"] = {
		["roost"] = {
			["birds"] = 6,
			["ring"] = 12
		}
	}
}
__set_list(v15, 17, {{
	["id"] = "stilthut",
	["kind"] = "StiltHut",
	["model"] = "StiltHut",
	["fit"] = nil,
	["zone"] = "fenmarsh",
	["name"] = "STILT HUT",
	["x"] = -374.9,
	["z"] = 379.5,
	["yaw"] = 225,
	["y"] = 4,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 2.8,
			["lz"] = -4.25
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 0,
			["ly"] = 2.8,
			["lz"] = 0,
			["w"] = 8,
			["d"] = 8
		},
		{
			["kind"] = "deck",
			["name"] = "porch",
			["lx"] = 0,
			["ly"] = 2.8,
			["lz"] = -6.1
		}
	},
	["footprint"] = {
		["x0"] = -6,
		["x1"] = 6,
		["z0"] = -8,
		["z1"] = 6
	},
	["chests"] = {
		{
			["id"] = "lm:stilthut",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 2.8,
			["lz"] = 0.5,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["floor"] = 2.8
	}
}, v25, {
	["id"] = "speaker",
	["kind"] = "BrokenSpeaker",
	["model"] = "BrokenSpeaker",
	["fit"] = nil,
	["zone"] = "fenmarsh",
	["name"] = "THE BROKEN SPEAKER",
	["x"] = -207,
	["z"] = 436.5,
	["yaw"] = 335,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -4.9
		}
	},
	["pad"] = {
		["flat"] = 9,
		["blend"] = 10
	},
	["footprint"] = {
		["x0"] = -4.5,
		["x1"] = 4.5,
		["z0"] = -3.5,
		["z1"] = 25.5
	},
	["chests"] = {
		{
			["id"] = "cache:speaker",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0.3,
			["lz"] = 0,
			["yaw"] = 0
		}
	}
}, v26, {
	["id"] = "mineoffice",
	["kind"] = "MineOffice",
	["model"] = "MineOffice",
	["fit"] = nil,
	["zone"] = "greyrock",
	["name"] = "MINE OFFICE",
	["x"] = -301.3,
	["z"] = -18.4,
	["yaw"] = -90,
	["pad"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = -2.4,
			["ly"] = 0.6,
			["lz"] = -4.1
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 1.5,
			["ly"] = 0.6,
			["lz"] = -1.2
		}
	},
	["pad"] = {
		["flat"] = 8,
		["blend"] = 8
	},
	["chests"] = {
		{
			["id"] = "lm:mineoffice",
			["kind"] = "landmark",
			["lx"] = 1.7,
			["ly"] = 0.6,
			["lz"] = 0.2,
			["yaw"] = 0
		}
	}
}, v27, v28, {
	["id"] = "drone",
	["kind"] = "DownedDrone",
	["model"] = nil,
	["fit"] = nil,
	["zone"] = "greyrock",
	["name"] = "THE DOWNED DRONE",
	["x"] = -241.5,
	["z"] = -138,
	["yaw"] = 240,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = { "DownedDrone", "DronePod" },
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 9.2,
			["ly"] = 0,
			["lz"] = -5.9
		}
	},
	["pad"] = {
		["flat"] = 13,
		["blend"] = 10,
		["paint"] = "Basalt",
		["paintR"] = 9
	},
	["footprint"] = {
		["x0"] = -10,
		["x1"] = 14,
		["z0"] = -10.5,
		["z1"] = 9.5
	},
	["chests"] = {
		{
			["id"] = "cache:drone",
			["kind"] = "cache",
			["lx"] = 9.2,
			["ly"] = 0.4,
			["lz"] = -1,
			["yaw"] = 0
		}
	}
}, v29, v30, {
	["id"] = "arch",
	["kind"] = "BrokenArch",
	["model"] = "BrokenArch",
	["fit"] = nil,
	["zone"] = "ruins",
	["name"] = "BROKEN ARCH",
	["x"] = -259.9,
	["z"] = -409.4,
	["yaw"] = 20,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "arch",
			["lx"] = 0,
			["ly"] = 0.4,
			["lz"] = 0,
			["w"] = 6.6,
			["h"] = 10.4
		}
	},
	["pad"] = {
		["flat"] = 9,
		["blend"] = 8
	},
	["footprint"] = {
		["x0"] = -10,
		["x1"] = 9,
		["z0"] = -3,
		["z1"] = 8
	},
	["chests"] = {
		{
			["id"] = "lm:arch",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0.4,
			["lz"] = 2.6,
			["yaw"] = 0
		}
	}
}, v32, {
	["id"] = "bridge",
	["kind"] = "OldBridge",
	["model"] = "OldBridge",
	["fit"] = nil,
	["zone"] = "brookway",
	["name"] = "OLD BRIDGE",
	["x"] = 0,
	["z"] = 267.95,
	["yaw"] = 0,
	["y"] = 4,
	["footprint"] = nil,
	["carves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "deck",
			["name"] = "deck",
			["lx"] = 0,
			["ly"] = 8.6,
			["lz"] = 0
		}
	},
	["footprint"] = {
		["x0"] = -4.5,
		["x1"] = 10.5,
		["z0"] = -15.6,
		["z1"] = 15.6
	},
	["carves"] = {
		{
			["lx"] = 7,
			["ly"] = 3.4,
			["lz"] = -10.6,
			["sx"] = 6.4,
			["sy"] = 3.6,
			["sz"] = 3.2,
			["open"] = true
		}
	},
	["chests"] = {
		{
			["id"] = "lm:bridge",
			["kind"] = "landmark",
			["lx"] = 6.2,
			["ly"] = 1.6,
			["lz"] = -8.6,
			["yaw"] = 90
		}
	},
	["dims"] = {
		["deckTop"] = 8.6,
		["span"] = 31,
		["width"] = 7
	}
}, {
	["id"] = "footbridge",
	["kind"] = "Footbridge",
	["model"] = "Footbridge",
	["fit"] = nil,
	["zone"] = "brookway",
	["name"] = "FOOTBRIDGE",
	["x"] = 159.85,
	["z"] = 159.85,
	["yaw"] = 45,
	["y"] = 4,
	["footprint"] = nil,
	["dims"] = nil,
	["fit"] = {
		{
			["kind"] = "deck",
			["name"] = "deck",
			["lx"] = 0,
			["ly"] = 5.65,
			["lz"] = 0
		}
	},
	["footprint"] = {
		["x0"] = -2.5,
		["x1"] = 2.5,
		["z0"] = -11.5,
		["z1"] = 12
	},
	["dims"] = {
		["deckTop"] = 5.4,
		["span"] = 22,
		["width"] = 3.6
	}
}, v33, v34})
__set_list(v15, 33, {{
	["id"] = "drowned",
	["kind"] = "DrownedCart",
	["model"] = "DrownedCart",
	["fit"] = nil,
	["zone"] = "brookway",
	["name"] = "THE DROWNED CART",
	["x"] = -160,
	["z"] = 291.9,
	["yaw"] = 11,
	["y"] = 4,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["fit"] = {
		{
			["kind"] = "deck",
			["name"] = "deck",
			["lx"] = 0,
			["ly"] = 5.5,
			["lz"] = 0
		},
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = -2.6,
			["ly"] = -6.6,
			["lz"] = 0,
			["yaw"] = 90
		}
	},
	["footprint"] = {
		["x0"] = -5.5,
		["x1"] = 2.9,
		["z0"] = -11.5,
		["z1"] = 11.5
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -5,
			["lz"] = 0,
			["sx"] = 14,
			["sy"] = 6,
			["sz"] = 8.4,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = -5,
			["lz"] = 0,
			["sx"] = 18,
			["sy"] = 10,
			["sz"] = 12.4,
			["material"] = "Water",
			["open"] = true
		}
	},
	["caves"] = {},
	["chests"] = {
		{
			["id"] = "cache:drowned",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = -6.6,
			["lz"] = 0,
			["yaw"] = 90
		}
	}
}})
return v15