local v1 = require("./Palette")
local v2 = table.freeze({
	["cols"] = 12,
	["rows"] = 12,
	["pitch"] = 10,
	["wall"] = 1,
	["x0"] = -117,
	["z0"] = -55,
	["floor"] = -31,
	["roof"] = -20
})
local v3 = table.freeze
local v4 = {
	["x0"] = -104,
	["x1"] = -100,
	["z0"] = -12,
	["z1"] = -8,
	["top"] = 0,
	["carves"] = nil,
	["lining"] = nil,
	["carves"] = table.freeze({ table.freeze({
			["at"] = table.freeze({ -102, -2, -10 }),
			["size"] = table.freeze({ 4, 4, 4 })
		}), table.freeze({
			["at"] = table.freeze({ -102, -10, -10 }),
			["size"] = table.freeze({ 12, 12, 12 })
		}) }),
	["lining"] = table.freeze({
		["thick"] = 0.5,
		["inset"] = 0.25,
		["top"] = 0
	})
}
local v5 = v3(v4)
local v6 = {
	table.freeze({
		["name"] = "Puff",
		["tex"] = "puffToonSheet",
		["n"] = 4,
		["low"] = 2,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 80,
		["drag"] = 3,
		["accel"] = 2,
		["size"] = nil,
		["alpha"] = nil,
		["color"] = "#D8CFBF",
		["spin"] = 40,
		["life"] = { 1.4, 1.8 },
		["speed"] = { 3, 6 },
		["size"] = {
			{ 0, 1 },
			{ 0.5, 2.6 },
			{ 1, 2.6 }
		},
		["alpha"] = {
			{ 0, 0.25 },
			{ 0.3, 0.45 },
			{ 0.5, 1 },
			{ 1, 1 }
		}
	}),
	table.freeze({
		["name"] = "Rays",
		["tex"] = "rayShaft",
		["n"] = 4,
		["low"] = 0,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 22,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["orient"] = "FacingCameraWorldUp",
		["rot"] = nil,
		["delay"] = 0.1,
		["z"] = 0.5,
		["life"] = { 0.55, 0.8 },
		["speed"] = { 0.5, 1.2 },
		["size"] = {
			{ 0, 0.6 },
			{ 0.15, 2.6 },
			{ 1, 1.8 }
		},
		["alpha"] = {
			{ 0, 1 },
			{ 0.1, 0.25 },
			{ 0.6, 0.45 },
			{ 1, 1 }
		},
		["rot"] = { -35, 35 }
	}),
	table.freeze({
		["name"] = "Sparks",
		["tex"] = "sparkStreak",
		["n"] = 10,
		["low"] = 5,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 50,
		["drag"] = 6,
		["accel"] = -12,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["orient"] = "VelocityParallel",
		["rot"] = nil,
		["squash"] = nil,
		["z"] = 1,
		["life"] = { 0.35, 0.55 },
		["speed"] = { 14, 24 },
		["size"] = {
			{ 0, 0.5 },
			{ 0.1, 0.75 },
			{ 1, 0 }
		},
		["alpha"] = {
			{ 0, 0 },
			{ 0.7, 0.2 },
			{ 1, 1 }
		},
		["rot"] = { 90, 90 },
		["squash"] = {
			{ 0, 1.5 },
			{ 1, 0 }
		}
	}),
	table.freeze({
		["name"] = "Glints",
		["delay"] = 0.12,
		["tex"] = "glintStar",
		["n"] = 7,
		["low"] = 3,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 70,
		["drag"] = 2,
		["accel"] = 1.5,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["spin"] = 90,
		["z"] = 1,
		["life"] = { 0.8, 1.2 },
		["speed"] = { 3, 6 },
		["size"] = {
			{ 0, 0 },
			{ 0.12, 0.6 },
			{ 1, 0 }
		},
		["alpha"] = {
			{ 0, 0 },
			{ 0.8, 0.1 },
			{ 1, 1 }
		}
	}),
	table.freeze({
		["name"] = "Ring",
		["tex"] = "ringSpiky",
		["n"] = 1,
		["low"] = 1,
		["potato"] = true,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 0,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["orient"] = "VelocityPerpendicular",
		["z"] = 1,
		["life"] = { 0.28, 0.28 },
		["speed"] = { 0.01, 0.01 },
		["size"] = {
			{ 0, 0.6 },
			{ 0.35, 4 },
			{ 1, 5 }
		},
		["alpha"] = {
			{ 0, 0 },
			{ 0.5, 0.25 },
			{ 1, 1 }
		}
	}),
	table.freeze({
		["name"] = "Core",
		["tex"] = "flareBurst",
		["n"] = 1,
		["low"] = 1,
		["potato"] = true,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 0,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["brightness"] = 2,
		["z"] = 1.5,
		["life"] = { 0.16, 0.2 },
		["speed"] = { 0, 0 },
		["size"] = {
			{ 0, 1.2 },
			{ 0.1, 3.6 },
			{ 1, 2.2 }
		},
		["alpha"] = {
			{ 0, 0 },
			{ 0.6, 0.3 },
			{ 1, 1 }
		}
	})
}
local v7 = table.freeze
local v8 = {
	["modelName"] = "Sewer",
	["seed"] = 555,
	["minPath"] = 40,
	["grid"] = nil,
	["entry"] = nil,
	["exit"] = nil,
	["margin"] = 1,
	["partBudget"] = 160,
	["slab"] = 1,
	["roofSlab"] = 4,
	["shaft"] = nil,
	["grate"] = nil,
	["ladder"] = nil,
	["hatch"] = nil,
	["lamps"] = nil,
	["pipes"] = nil,
	["water"] = nil,
	["colors"] = nil,
	["materials"] = nil,
	["reward"] = nil,
	["chest"] = nil,
	["tickS"] = 0.1,
	["text"] = nil,
	["ui"] = nil,
	["toastS"] = 4,
	["sounds"] = nil,
	["grid"] = v2,
	["entry"] = table.freeze({
		["i"] = 1,
		["j"] = 4
	}),
	["exit"] = table.freeze({
		["i"] = 11,
		["j"] = 10
	}),
	["shaft"] = v5,
	["grate"] = table.freeze({
		["outer"] = 6,
		["height"] = 1.5,
		["y"] = -1.45,
		["bar"] = nil,
		["bars"] = nil,
		["bar"] = table.freeze({
			["width"] = 0.3,
			["thick"] = 0.15
		}),
		["bars"] = table.freeze({ table.freeze({
				["x"] = -1.1,
				["angle"] = 62
			}), table.freeze({
				["x"] = 0.05,
				["angle"] = 78
			}), table.freeze({
				["x"] = 1.15,
				["angle"] = 35
			}) })
	}),
	["ladder"] = table.freeze({
		["width"] = 2,
		["height"] = 10,
		["top"] = -23.5,
		["reach"] = 3.5,
		["prompt"] = nil,
		["prompt"] = table.freeze({
			["action"] = "CLIMB OUT",
			["object"] = "MANHOLE",
			["distance"] = 9,
			["key"] = "E",
			["y"] = -27.5
		})
	}),
	["hatch"] = table.freeze({
		["at"] = nil,
		["lid"] = 4,
		["frame"] = 5,
		["height"] = 0.4,
		["y"] = -0.25,
		["swing"] = 105,
		["openS"] = 2.2,
		["out"] = nil,
		["facing"] = nil,
		["at"] = table.freeze({ 0, 50 }),
		["out"] = table.freeze({ 0, 0.2, 55.5 }),
		["facing"] = table.freeze({ 0, -1 })
	}),
	["lamps"] = table.freeze({
		["cells"] = nil,
		["range"] = 18,
		["brightness"] = 1.1,
		["color"] = "#FFD9A0",
		["exit"] = nil,
		["entry"] = nil,
		["cells"] = table.freeze({
			table.freeze({ 2, 1 }),
			table.freeze({ 6, 1 }),
			table.freeze({ 10, 1 }),
			table.freeze({ 3, 5 }),
			table.freeze({ 7, 5 }),
			table.freeze({ 10, 6 }),
			table.freeze({ 1, 9 }),
			table.freeze({ 5, 9 }),
			table.freeze({ 8, 11 })
		}),
		["exit"] = table.freeze({
			["range"] = 18,
			["brightness"] = 1.4,
			["color"] = "#DCEBF2"
		}),
		["entry"] = table.freeze({
			["range"] = 14,
			["brightness"] = 0.7,
			["color"] = "#CFE6EE"
		})
	}),
	["pipes"] = table.freeze({ table.freeze({
			["from"] = nil,
			["to"] = nil,
			["y"] = -21.4,
			["d"] = 1.2,
			["from"] = table.freeze({ -116.4, -53.4 }),
			["to"] = table.freeze({ 2.4, -53.4 })
		}), table.freeze({
			["from"] = nil,
			["to"] = nil,
			["y"] = -21.6,
			["d"] = 1,
			["from"] = table.freeze({ -116.4, 63.6 }),
			["to"] = table.freeze({ 2.4, 63.6 })
		}), table.freeze({
			["from"] = nil,
			["to"] = nil,
			["y"] = -21.55,
			["d"] = 0.8,
			["from"] = table.freeze({ -64.4, -53.4 }),
			["to"] = table.freeze({ -64.4, 63.6 })
		}) }),
	["water"] = table.freeze({
		["depth"] = 0.12,
		["transparency"] = 0.35,
		["reflectance"] = 0.12
	}),
	["colors"] = table.freeze({
		["floor"] = "#3E423C",
		["wall"] = "#55524B",
		["roof"] = nil,
		["lining"] = nil,
		["steel"] = nil,
		["rust"] = "#6B4A33",
		["pipe"] = "#5C4B3C",
		["water"] = "#2F3A2C",
		["cage"] = nil,
		["bulb"] = "#FFE2B0",
		["strip"] = nil,
		["roof"] = v1.ConcreteDark,
		["lining"] = v1.ConcreteWall,
		["steel"] = v1.Steel,
		["cage"] = v1.HazardInk,
		["strip"] = v1.ScanCyan
	}),
	["materials"] = table.freeze({
		["floor"] = "Slate",
		["wall"] = "Brick",
		["roof"] = "Concrete",
		["lining"] = "Concrete",
		["steel"] = "DiamondPlate",
		["pipe"] = "CorrodedMetal"
	}),
	["reward"] = table.freeze({
		["tier"] = "iron",
		["source"] = "sewer",
		["key"] = "maze-1",
		["minClearS"] = 12,
		["retryS"] = 2
	})
}
local v9 = table.freeze
local v10 = {
	["look"] = "iron",
	["at"] = nil,
	["width"] = 3,
	["reach"] = 9,
	["prompt"] = nil,
	["windS"] = 1.2,
	["lid"] = 70,
	["openS"] = 1.6,
	["burst"] = nil,
	["idle"] = nil,
	["at"] = table.freeze({ 0.7, 47 }),
	["prompt"] = table.freeze({
		["action"] = "OPEN",
		["object"] = "IRON CRATE",
		["distance"] = 8,
		["hold"] = 0.35,
		["key"] = "E"
	}),
	["burst"] = table.freeze({
		["tint"] = "#F2C14E",
		["edge"] = "#C9772E",
		["light"] = nil,
		["layers"] = nil,
		["light"] = table.freeze({
			["color"] = "#FFE3B3",
			["brightness"] = 3,
			["range"] = 14,
			["fadeS"] = 0.3
		}),
		["layers"] = table.freeze(v6)
	}),
	["idle"] = table.freeze({
		["tex"] = "glintSoft",
		["rate"] = 1.6,
		["life"] = nil,
		["speed"] = nil,
		["size"] = 0.35,
		["color"] = "#FFE3B3",
		["life"] = { 1.2, 1.8 },
		["speed"] = { 0.4, 0.9 }
	})
}
v8.chest = v9(v10)
v8.text = table.freeze({
	["cleared"] = "SEWER CLEARED. YOUR PERSISTENCE HAS BEEN NOTED.",
	["crate"] = "+1 IRON CRATE",
	["coins"] = "+%d COINS",
	["rewardSub"] = "SEWER CLEARED",
	["known"] = "ALREADY CLAIMED",
	["knownSub"] = "THE SEWER PAYS ONCE",
	["full"] = "CRATES FULL",
	["fullSub"] = "OPEN ONE TO CLAIM YOURS",
	["owed"] = "REWARD PENDING",
	["owedSub"] = "IT ARRIVES IN A MOMENT",
	["locked"] = "REWARD ON HOLD",
	["lockedSub"] = "CLEAR IT AGAIN AFTER YOUR TRIAL",
	["respawn"] = "RESPAWN"
})
v8.ui = table.freeze({
	["width"] = 176,
	["height"] = 56,
	["x"] = 0,
	["y"] = 8,
	["arrow"] = 22,
	["pollS"] = 0.1
})
v8.sounds = table.freeze({
	["bed"] = "CaveBed",
	["bedLevel"] = 0.8,
	["cleared"] = "Notice",
	["creak"] = "ChestCreak",
	["open"] = "LargeChestOpen"
})
return v7(v8)