local v1 = require("./RootfallBuilt")
local function v4(p2) -- name: hatch
	local v3 = {
		["model"] = "StashHatch",
		["socket"] = "Hatch",
		["mover"] = nil,
		["mover"] = {
			["part"] = "Lid",
			["id"] = nil,
			["verb"] = "PRY",
			["object"] = "HATCH",
			["sound"] = "MapPry",
			["id"] = p2
		}
	}
	return v3
end
local v5 = {}
local v6 = {
	["id"] = "spire",
	["kind"] = "Spire",
	["zone"] = "stacks",
	["name"] = "THE SPIRE",
	["x"] = 40,
	["z"] = -335,
	["yaw"] = 182.45,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["pad"] = {
		["flat"] = 3,
		["blend"] = 12,
		["box"] = nil,
		["box"] = {
			["hx"] = 18.4,
			["hz"] = 18.4
		}
	},
	["model"] = { "Spire", "ZipGantry" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Spire"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry1",
				["line"] = "zip:1"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry2",
				["line"] = "zip:2"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry3",
				["line"] = "zip:3"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:spire",
			["kind"] = "landmark",
			["socket"] = "Chest1",
			["piece"] = nil
		},
		{
			["id"] = "lm:spire:20",
			["kind"] = "landmark",
			["socket"] = "Chest2",
			["piece"] = nil
		}
	},
	["switch"] = {
		["index"] = 1,
		["socket"] = "Switch",
		["nudge"] = nil,
		["nudge"] = { -0.3, 0, 0 }
	}
}
local v7 = {
	["id"] = "stackA",
	["kind"] = "Tenement",
	["zone"] = "stacks",
	["name"] = "THE STACKS",
	["x"] = -100,
	["z"] = -330,
	["yaw"] = 182.45,
	["y"] = 9,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 12.4,
			["hz"] = 8.8
		}
	},
	["model"] = { "Tenement", "ZipLanding", "KitCatwalk" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Tenement"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:2"
			},
			{
				["model"] = "KitCatwalk",
				["between"] = nil,
				["between"] = { "CatwalkBack", "stackB", "CatwalkFront" }
			}
		},
		["rails"] = {
			{
				["socket"] = "CatwalkFront",
				["w"] = 6.6
			},
			{
				["socket"] = "ZipGantryGap",
				["w"] = 4.4
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:stackA",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v8 = {
	["id"] = "stackB",
	["kind"] = "Tenement",
	["zone"] = "stacks",
	["name"] = "THE STACKS",
	["x"] = -101.70990147297289,
	["z"] = -369.9634362505619,
	["yaw"] = 182.45,
	["y"] = 9,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 12.4,
			["hz"] = 8.8
		}
	},
	["model"] = { "Tenement", "ZipGantry" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Tenement"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry",
				["line"] = "zip:4"
			}
		},
		["uses"] = { "CatwalkFront" },
		["rails"] = {
			{
				["socket"] = "CatwalkBack",
				["w"] = 6
			},
			{
				["socket"] = "ZipLandingGap",
				["w"] = 4.4
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:stackB",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v9 = {
	["id"] = "tenement1",
	["kind"] = "Tenement",
	["zone"] = "stacks",
	["name"] = "THE STACKS",
	["x"] = 120,
	["z"] = -400,
	["yaw"] = 163,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 12.4,
			["hz"] = 8.8
		}
	},
	["model"] = { "Tenement", "StashHatch" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Tenement"
			},
			(v4("hatch:tenement1"))
		},
		["rails"] = {
			{
				["socket"] = "CatwalkFront",
				["w"] = 6.6
			},
			{
				["socket"] = "CatwalkBack",
				["w"] = 6
			},
			{
				["socket"] = "ZipGantryGap",
				["w"] = 4.4
			},
			{
				["socket"] = "ZipLandingGap",
				["w"] = 4.4
			}
		}
	},
	["chests"] = {
		{
			["id"] = "cache:hatch:tenement1",
			["kind"] = "cache",
			["socket"] = "Hatch",
			["piece"] = nil
		}
	}
}
local v10 = {
	["id"] = "highline",
	["kind"] = "ShopRow",
	["zone"] = "stacks",
	["name"] = "THE HIGH LINE",
	["x"] = 111,
	["z"] = -329.2,
	["yaw"] = 161,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "WaterTank" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "WaterTank",
				["socket"] = "TankDeck"
			}
		}
	}
}
local v11 = {}
local v12 = {
	["climb"] = true,
	["turn"] = 21.45,
	["shift"] = nil,
	["shift"] = { 0.11, 0.22 }
}
local v13 = {
	["id"] = "cache:highline",
	["kind"] = "cache",
	["socket"] = "Cache",
	["piece"] = 2
}
if v12 then
	for v14, v15 in v12 do
		v13[v14] = v15
	end
end
__set_list(v11, 1, {v13})
v10.chests = v11
local v16 = {
	["id"] = "underpass",
	["kind"] = "Underpass",
	["zone"] = "stacks",
	["name"] = "THE UNDERPASS",
	["x"] = -58,
	["z"] = -244,
	["yaw"] = 204,
	["pad"] = nil,
	["model"] = "Underpass",
	["build"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = 3.4,
		["box"] = {
			["hx"] = 9.4,
			["hz"] = 20.5
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Underpass"
			}
		}
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -6,
			["lz"] = 0,
			["sx"] = 8,
			["sy"] = 8,
			["sz"] = 40,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = 0.5,
			["lz"] = 13.5,
			["sx"] = 8,
			["sy"] = 5,
			["sz"] = 13,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = 0.5,
			["lz"] = -13.5,
			["sx"] = 8,
			["sy"] = 5,
			["sz"] = 13,
			["open"] = true
		},
		{
			["lx"] = 8.6,
			["ly"] = -7.5,
			["lz"] = 0,
			["sx"] = 8,
			["sy"] = 11,
			["sz"] = 9.2,
			["open"] = true
		},
		{
			["lx"] = 10.2,
			["ly"] = -11.65,
			["lz"] = 0,
			["sx"] = 3.6,
			["sy"] = 2.7,
			["sz"] = 8,
			["material"] = "Water"
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = -6,
			["lz"] = 0,
			["sx"] = 8,
			["sy"] = 8,
			["sz"] = 14
		},
		{
			["lx"] = 8.6,
			["ly"] = -7.5,
			["lz"] = 0,
			["sx"] = 8,
			["sy"] = 11,
			["sz"] = 9.2
		}
	},
	["chests"] = {
		{
			["id"] = "cache:underpass",
			["kind"] = "cache",
			["socket"] = "Cache",
			["piece"] = nil
		}
	}
}
local v17 = {
	["id"] = "shops1",
	["kind"] = "ShopRow",
	["zone"] = "heights",
	["name"] = "THE ARCADE",
	["x"] = 193.74,
	["z"] = -332.85,
	["yaw"] = 182.45,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 3,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "ZipLanding" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:3"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:shops1",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v18 = {
	["id"] = "array",
	["kind"] = "Array",
	["zone"] = "heights",
	["name"] = "THE ARRAY",
	["x"] = 345,
	["z"] = -392,
	["yaw"] = 140,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["fit"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 12,
		["box"] = nil,
		["lx"] = -13.4,
		["box"] = {
			["hx"] = 44.6,
			["hz"] = 21.2
		}
	},
	["model"] = { "ArrayBlock", "ArrayDish" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ArrayBlock"
			},
			{
				["model"] = "ArrayDish",
				["at"] = nil,
				["at"] = { -46, 0, 0 }
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:array",
			["kind"] = "landmark",
			["lx"] = 11,
			["ly"] = 0,
			["lz"] = -23.6,
			["yaw"] = 0,
			["ground"] = true
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "doorFront",
			["lx"] = 0,
			["ly"] = 0.1,
			["lz"] = -19,
			["w"] = 4,
			["h"] = 7
		},
		{
			["kind"] = "door",
			["name"] = "doorBack",
			["lx"] = 0,
			["ly"] = 0.1,
			["lz"] = 19,
			["w"] = 4,
			["h"] = 7
		},
		{
			["kind"] = "room",
			["name"] = "hall",
			["lx"] = 0,
			["ly"] = 0.1,
			["lz"] = -9,
			["w"] = 44,
			["d"] = 12
		}
	}
}
local v19 = {
	["id"] = "ziptower",
	["kind"] = "ZipTower",
	["zone"] = "heights",
	["name"] = "THE MAST STAIR",
	["x"] = 335,
	["z"] = -232,
	["yaw"] = 134.51,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = 5.6,
		["box"] = {
			["hx"] = 4.3,
			["hz"] = 9.9
		}
	},
	["model"] = { "ZipTower", "ZipGantry" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ZipTower"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry",
				["line"] = "zip:5"
			}
		}
	}
}
local v20 = {
	["id"] = "cascade",
	["kind"] = "Cascade",
	["zone"] = "heights",
	["name"] = "THE CASCADE",
	["x"] = 285,
	["z"] = -205,
	["yaw"] = 0,
	["y"] = 4,
	["model"] = false,
	["why"] = "terrain and water: the falling sheet, its foam and beams and the rocks at its lip and foot (Sets/Nature/Waterfall), as Hollowmere\'s falls",
	["footprint"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -10.9,
		["x1"] = 10.9,
		["z0"] = -10.9,
		["z1"] = 4.4
	},
	["dims"] = {
		["lipY"] = 36,
		["lipZ"] = -7,
		["curtainZ"] = 4.5,
		["width"] = 10
	}
}
local v21 = {
	["id"] = "pumphouse",
	["kind"] = "PumpHouse",
	["zone"] = "heights",
	["name"] = "THE PUMPHOUSE",
	["x"] = 360,
	["z"] = -150,
	["yaw"] = 113,
	["pad"] = nil,
	["model"] = "PumpHouse",
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lz"] = 2.7,
		["box"] = {
			["hx"] = 9.9,
			["hz"] = 10.9
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "PumpHouse"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:pumphouse",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v22 = {
	["id"] = "market",
	["kind"] = "MarketHall",
	["zone"] = "market",
	["name"] = "THE MARKET HALL",
	["x"] = 185,
	["z"] = 75,
	["yaw"] = 57.9,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 12,
		["box"] = nil,
		["box"] = {
			["hx"] = 22.5,
			["hz"] = 16.1
		}
	},
	["model"] = { "MarketHall", "ZipLanding", "StashCase" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "MarketHall"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:9"
			},
			{
				["model"] = "StashCase",
				["socket"] = "Case"
			}
		}
	}
}
local v23 = {}
local v24 = {
	["id"] = "lm:market",
	["kind"] = "landmark",
	["socket"] = "Chest",
	["piece"] = nil
}
local v25 = {
	["sealed"] = "egg:skylights"
}
local v26 = {
	["id"] = "cache:case:market",
	["kind"] = "cache",
	["socket"] = "Case",
	["piece"] = nil
}
if v25 then
	for v27, v28 in v25 do
		v26[v27] = v28
	end
end
__set_list(v23, 1, {v24, v26})
v22.chests = v23
__set_list(v5, 1, {v6, v7, v8, v9, v10, v16, v17, v18, v19, v20, v21, v22, {
	["id"] = "shops2",
	["kind"] = "ShopRow",
	["zone"] = "market",
	["name"] = "THE ARCADE",
	["x"] = 191.41,
	["z"] = -88.39,
	["yaw"] = 44.51,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "ZipLanding" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:5"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:shops2",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}, {
	["id"] = "tenement4",
	["kind"] = "Tenement",
	["zone"] = "market",
	["name"] = "THE MARKET",
	["x"] = 122.8,
	["z"] = 181.7,
	["yaw"] = 57.9,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 12.4,
			["hz"] = 8.8
		}
	},
	["model"] = { "Tenement", "ZipGantry" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Tenement"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry",
				["line"] = "zip:9"
			}
		},
		["rails"] = {
			{
				["socket"] = "CatwalkFront",
				["w"] = 6.6
			},
			{
				["socket"] = "CatwalkBack",
				["w"] = 6
			},
			{
				["socket"] = "ZipLandingGap",
				["w"] = 4.4
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:tenement4",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}, {
	["id"] = "warehouse",
	["kind"] = "Warehouse",
	["zone"] = "market",
	["name"] = "THE WAREHOUSE",
	["x"] = 400,
	["z"] = 20,
	["yaw"] = 90,
	["pad"] = nil,
	["model"] = "Warehouse",
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = 0.3,
		["box"] = {
			["hx"] = 15.6,
			["hz"] = 10.7
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Warehouse",
				["mover"] = nil,
				["mover"] = {
					["part"] = "Locker",
					["id"] = "locker:warehouse",
					["verb"] = "PRY",
					["object"] = "LOCKER",
					["sound"] = "MapPry"
				}
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:warehouse",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		},
		{
			["id"] = "cache:locker:warehouse",
			["kind"] = "cache",
			["socket"] = "Cache",
			["piece"] = nil
		}
	}
}, {
	["id"] = "lock",
	["kind"] = "CanalLock",
	["zone"] = "canal",
	["name"] = "THE LOCK",
	["x"] = 284,
	["z"] = 75,
	["yaw"] = 90,
	["y"] = 6.5,
	["model"] = "CanalLock",
	["build"] = nil,
	["chests"] = nil,
	["build"] = {
		["pieces"] = {
			{
				["model"] = "CanalLock",
				["mover"] = nil,
				["mover"] = {
					["part"] = "Winch",
					["id"] = "winch:lock",
					["verb"] = "PRY",
					["object"] = "WINCH BOX",
					["sound"] = "MapWinchCreak"
				}
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:lock",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		},
		{
			["id"] = "cache:winch:lock",
			["kind"] = "cache",
			["socket"] = "Cache",
			["piece"] = nil
		}
	}
}})
local v29 = {
	["id"] = "ironbridge",
	["kind"] = "IronBridge",
	["zone"] = "canal",
	["name"] = "THE IRON BRIDGE",
	["x"] = 282,
	["z"] = -60,
	["yaw"] = 90,
	["y"] = 6.5,
	["model"] = "IronBridge",
	["build"] = nil,
	["build"] = {
		["pieces"] = {
			{
				["model"] = "IronBridge"
			}
		}
	}
}
local v30 = {
	["id"] = "tram",
	["kind"] = "SunkenTram",
	["zone"] = "canal",
	["name"] = "THE SUNKEN TRAM",
	["x"] = 287,
	["z"] = 155,
	["yaw"] = 10,
	["y"] = 4,
	["model"] = "SunkenTram",
	["build"] = nil,
	["carves"] = nil,
	["chests"] = nil,
	["build"] = {
		["pieces"] = {
			{
				["model"] = "SunkenTram"
			}
		}
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -6,
			["lz"] = 0,
			["sx"] = 9,
			["sy"] = 6,
			["sz"] = 20,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = -6,
			["lz"] = 0,
			["sx"] = 9,
			["sy"] = 6,
			["sz"] = 20,
			["material"] = "Water"
		}
	},
	["chests"] = {
		{
			["id"] = "cache:tram",
			["kind"] = "cache",
			["socket"] = "Cache",
			["piece"] = nil
		}
	}
}
local v31 = {
	["id"] = "ferry",
	["kind"] = "FerryHouse",
	["zone"] = "lagoon",
	["name"] = "THE FERRY HOUSE",
	["x"] = 262,
	["z"] = 285,
	["yaw"] = 43,
	["pad"] = nil,
	["model"] = "FerryHouse",
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["box"] = {
			["hx"] = 6.2,
			["hz"] = 5.2
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "FerryHouse"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:ferry",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v32 = {
	["id"] = "shops3",
	["kind"] = "ShopRow",
	["zone"] = "lagoon",
	["name"] = "THE SHOWROOM",
	["x"] = 175,
	["z"] = 255,
	["yaw"] = 34,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "StashCase", "StashHatch" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "StashCase",
				["socket"] = "Case"
			},
			(v4("hatch:shops3"))
		}
	},
	["chests"] = {
		{
			["id"] = "cache:showroom",
			["kind"] = "cache",
			["socket"] = "Case",
			["piece"] = nil
		},
		{
			["id"] = "cache:hatch:shops3",
			["kind"] = "cache",
			["socket"] = "Hatch",
			["piece"] = nil
		}
	}
}
local v33 = {
	["id"] = "temple",
	["kind"] = "Ziggurat",
	["zone"] = "temple",
	["name"] = "THE OLD TEMPLE",
	["x"] = 0,
	["z"] = 390,
	["yaw"] = 0,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 12,
		["box"] = nil,
		["lz"] = -8.6,
		["box"] = {
			["hx"] = 31.3,
			["hz"] = 39.1
		}
	},
	["model"] = { "Ziggurat", "ZipGantry" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Ziggurat"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry1",
				["line"] = "zip:7",
				["keep"] = true
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry2",
				["line"] = "zip:8",
				["keep"] = true
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:temple",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		},
		{
			["id"] = "vault:1",
			["kind"] = "vault",
			["socket"] = "Vault1",
			["piece"] = nil
		},
		{
			["id"] = "vault:2",
			["kind"] = "vault",
			["socket"] = "Vault2",
			["piece"] = nil
		}
	}
}
local v34 = {
	["id"] = "shops4",
	["kind"] = "ShopRow",
	["zone"] = "temple",
	["name"] = "THE ARCADE",
	["x"] = -110,
	["z"] = 300,
	["yaw"] = 318.62,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "ZipLanding" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:7"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:shops4",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v35 = {
	["id"] = "fig",
	["kind"] = "StranglerFig",
	["zone"] = "rootworks",
	["name"] = "THE STRANGLER FIG",
	["x"] = -330,
	["z"] = 330,
	["yaw"] = 315,
	["pad"] = nil,
	["model"] = "StranglerFig",
	["build"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = 1,
		["box"] = {
			["hx"] = 14.2,
			["hz"] = 12.6
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "StranglerFig"
			}
		}
	}
}
local v36 = {}
local v37 = {
	["id"] = "lm:fig",
	["kind"] = "landmark",
	["socket"] = "Chest",
	["piece"] = nil
}
local v38 = {
	["climb"] = true
}
local v39 = {
	["id"] = "cache:nest",
	["kind"] = "cache",
	["socket"] = "Cache",
	["piece"] = nil
}
if v38 then
	for v40, v41 in v38 do
		v39[v40] = v41
	end
end
__set_list(v36, 1, {v37, v39})
v35.chests = v36
v35.dims = {
	["climbId"] = "climb:fig"
}
local v42 = {
	["id"] = "tenement3",
	["kind"] = "Tenement",
	["zone"] = "rootworks",
	["name"] = "THE ROOTWORKS",
	["x"] = -225,
	["z"] = 215,
	["yaw"] = 314,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 12.4,
			["hz"] = 8.8
		}
	},
	["model"] = { "Tenement", "StashHatch" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Tenement"
			},
			(v4("hatch:tenement3"))
		},
		["rails"] = {
			{
				["socket"] = "CatwalkFront",
				["w"] = 6.6
			},
			{
				["socket"] = "CatwalkBack",
				["w"] = 6
			},
			{
				["socket"] = "ZipGantryGap",
				["w"] = 4.4
			},
			{
				["socket"] = "ZipLandingGap",
				["w"] = 4.4
			}
		}
	},
	["chests"] = {
		{
			["id"] = "cache:hatch:tenement3",
			["kind"] = "cache",
			["socket"] = "Hatch",
			["piece"] = nil
		}
	}
}
local v43 = {
	["id"] = "station",
	["kind"] = "StationHall",
	["zone"] = "station",
	["name"] = "THE STATION",
	["x"] = -400,
	["z"] = 10,
	["yaw"] = 270,
	["y"] = 14,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 12,
		["box"] = nil,
		["box"] = {
			["hx"] = 24.4,
			["hz"] = 14.5
		}
	},
	["model"] = { "StationHall", "StashCase" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "StationHall"
			},
			{
				["model"] = "StashCase",
				["socket"] = "Case"
			}
		}
	}
}
local v44 = {}
local v45 = {
	["id"] = "lm:station",
	["kind"] = "landmark",
	["lx"] = 19.4,
	["ly"] = 0,
	["lz"] = -5,
	["yaw"] = 90
}
local v46 = {
	["sealed"] = "egg:clock"
}
local v47 = {
	["id"] = "cache:case:station",
	["kind"] = "cache",
	["socket"] = "Case",
	["piece"] = nil
}
if v46 then
	for v48, v49 in v46 do
		v47[v48] = v49
	end
end
__set_list(v44, 1, {v45, v47, {
	["id"] = "cache:luggage",
	["kind"] = "cache",
	["lx"] = -20,
	["ly"] = 0,
	["lz"] = -5.4,
	["yaw"] = -90,
	["sealed"] = "egg:clock"
}})
v43.chests = v44
local v50 = {
	["id"] = "carriage1",
	["kind"] = "Carriage",
	["zone"] = "station",
	["name"] = "THE STATION",
	["x"] = -446,
	["z"] = -40,
	["yaw"] = 0,
	["y"] = 14,
	["pad"] = nil,
	["model"] = "Carriage",
	["build"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["box"] = {
			["hx"] = 4.3,
			["hz"] = 15.7
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Carriage"
			}
		}
	}
}
local v51 = {
	["id"] = "carriage2",
	["kind"] = "Carriage",
	["zone"] = "station",
	["name"] = "THE STATION",
	["x"] = -446,
	["z"] = -2,
	["yaw"] = 0,
	["y"] = 14,
	["pad"] = nil,
	["model"] = "Carriage",
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["box"] = {
			["hx"] = 4.3,
			["hz"] = 15.7
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Carriage"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:carriage2",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}
local v52 = {
	["id"] = "carriage3",
	["kind"] = "Carriage",
	["zone"] = "station",
	["name"] = "THE GUARD\'S VAN",
	["x"] = -420,
	["z"] = 90,
	["yaw"] = 25,
	["pad"] = nil,
	["model"] = "Carriage",
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["box"] = {
			["hx"] = 4.3,
			["hz"] = 15.7
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Carriage",
				["mover"] = nil,
				["mover"] = {
					["part"] = "GuardDoor",
					["id"] = "guard:carriage3",
					["verb"] = "PRY",
					["object"] = "DOOR",
					["sound"] = "MapPry"
				}
			}
		}
	},
	["chests"] = {
		{
			["id"] = "cache:guard",
			["kind"] = "cache",
			["socket"] = "Cache",
			["piece"] = nil
		}
	}
}
local v53 = {
	["id"] = "signalbox",
	["kind"] = "SignalBox",
	["zone"] = "station",
	["name"] = "THE SIGNAL BOX",
	["x"] = -446,
	["z"] = -90,
	["yaw"] = 90,
	["y"] = 14,
	["pad"] = nil,
	["model"] = "SignalBox",
	["build"] = nil,
	["switch"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = 1.8,
		["lz"] = 4.4,
		["box"] = {
			["hx"] = 7,
			["hz"] = 8.5
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "SignalBox"
			}
		}
	},
	["switch"] = {
		["index"] = 3,
		["socket"] = "Switch",
		["nudge"] = nil,
		["nudge"] = { 0.1, 0, 0 }
	}
}
local v54 = {
	["id"] = "clocktower",
	["kind"] = "ClockTower",
	["zone"] = "station",
	["name"] = "THE CLOCK TOWER",
	["x"] = -320,
	["z"] = 75,
	["yaw"] = 261.33,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -0.5,
		["box"] = {
			["hx"] = 6.8,
			["hz"] = 7.3
		}
	},
	["model"] = { "ClockTower", "ZipGantry" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ClockTower"
			},
			{
				["model"] = "ZipGantry",
				["socket"] = "ZipGantry",
				["line"] = "zip:6"
			}
		}
	}
}
local v55 = {}
local v56 = {
	["climb"] = true
}
local v57 = {
	["id"] = "cache:clock",
	["kind"] = "cache",
	["socket"] = "Cache",
	["piece"] = nil
}
if v56 then
	for v58, v59 in v56 do
		v57[v58] = v59
	end
end
__set_list(v55, 1, {v57})
v54.chests = v55
__set_list(v5, 17, {v29, v30, v31, v32, v33, v34, v35, v42, v43, v50, v51, v52, v53, v54, {
	["id"] = "shops5",
	["kind"] = "ShopRow",
	["zone"] = "station",
	["name"] = "THE ARCADE",
	["x"] = -305,
	["z"] = -35,
	["yaw"] = 261.33,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "ZipLanding" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:6"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:shops5",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	}
}, {
	["id"] = "glasshouse",
	["kind"] = "Glasshouse",
	["zone"] = "gardens",
	["name"] = "THE GLASSHOUSE",
	["x"] = -320,
	["z"] = -300,
	["yaw"] = 227,
	["pad"] = nil,
	["model"] = "Glasshouse",
	["build"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 12,
		["box"] = nil,
		["box"] = {
			["hx"] = 20.3,
			["hz"] = 12.5
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "Glasshouse"
			}
		}
	},
	["chests"] = {
		{
			["id"] = "lm:glasshouse",
			["kind"] = "landmark",
			["socket"] = "Chest",
			["piece"] = nil
		}
	},
	["switch"] = {
		["index"] = 2,
		["socket"] = "Switch"
	}
}})
__set_list(v5, 33, {{
	["id"] = "shops6",
	["kind"] = "ShopRow",
	["zone"] = "gardens",
	["name"] = "THE ARCADE",
	["x"] = -221.51,
	["z"] = -359.07,
	["yaw"] = 2.45,
	["pad"] = nil,
	["model"] = nil,
	["build"] = nil,
	["chests"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["lx"] = -0.6,
		["lz"] = -0.6,
		["box"] = {
			["hx"] = 16,
			["hz"] = 6.7
		}
	},
	["model"] = { "ShopRow", "ZipLanding", "StashHatch" },
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ShopRow"
			},
			{
				["model"] = "ZipLanding",
				["socket"] = "ZipLanding",
				["line"] = "zip:4"
			},
			(v4("hatch:shops6"))
		}
	},
	["chests"] = {
		{
			["id"] = "cache:hatch:shops6",
			["kind"] = "cache",
			["socket"] = "Hatch",
			["piece"] = nil
		}
	}
}, {
	["id"] = "plaza",
	["kind"] = "PlazaFountain",
	["zone"] = "plaza",
	["name"] = "THE PLAZA",
	["x"] = 0,
	["z"] = 0,
	["yaw"] = 0,
	["y"] = 8,
	["model"] = "PlazaFountain",
	["build"] = nil,
	["build"] = {
		["pieces"] = {
			{
				["model"] = "PlazaFountain"
			}
		}
	}
}, {
	["id"] = "pylon1",
	["kind"] = "ZipPylon",
	["zone"] = "plaza",
	["name"] = "THE PLAZA",
	["x"] = 47.88,
	["z"] = -151.2,
	["yaw"] = 0,
	["pad"] = nil,
	["model"] = "ZipPylon",
	["build"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 6,
		["box"] = nil,
		["box"] = {
			["hx"] = 4.2,
			["hz"] = 4.2
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ZipPylon",
				["line"] = "zip:1"
			}
		}
	}
}, {
	["id"] = "pylon8",
	["kind"] = "ZipPylon",
	["zone"] = "lagoon",
	["name"] = "THE LAGOON",
	["x"] = 120,
	["z"] = 330,
	["yaw"] = 0,
	["pad"] = nil,
	["model"] = "ZipPylon",
	["build"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 6,
		["box"] = nil,
		["box"] = {
			["hx"] = 4.2,
			["hz"] = 4.2
		}
	},
	["build"] = {
		["pieces"] = {
			{
				["model"] = "ZipPylon",
				["line"] = "zip:8"
			}
		}
	}
}})
local function v68(p60) -- name: fitRow
	local v61 = string.split(p60, " ")
	local v62 = {}
	for v63 = 3, #v61 do
		local v64 = v63 - 2
		local v65 = v61[v63]
		v62[v64] = tonumber(v65)
	end
	local v66 = v61[1]
	local v67 = {
		["kind"] = v66,
		["name"] = v61[2],
		["lx"] = v62[1],
		["ly"] = v62[2],
		["lz"] = v62[3]
	}
	if v66 == "stair" then
		v67.to = { v62[8], v62[9], v62[10] }
		v67.w = v62[5]
		v67.h = v62[6]
		return v67
	end
	if v66 == "ladder" then
		v67.h = v62[6]
		v67.climb = v62[8]
		return v67
	end
	v67.yaw = v62[4]
	v67.w = v62[5]
	v67.h = v62[6]
	v67.d = v62[7]
	return v67
end
for _, v69 in v5 do
	local v70 = v1[v69.id]
	v69.built = v70
	if v70 == nil then
		continue
	end
	local v71 = v70.footprint
	if v69.footprint == nil and v71 then
		v69.footprint = {
			["x0"] = v71[1],
			["x1"] = v71[2],
			["z0"] = v71[3],
			["z1"] = v71[4]
		}
	end
	local v72 = {}
	for _, v73 in v69.fit or {} do
		table.insert(v72, v73)
	end
	for _, v74 in v70.fit do
		local v75 = v68(v74)
		table.insert(v72, v75)
	end
	v69.fit = v72
	for _, v76 in v69.chests or {} do
		if not v76.socket then
			continue
		end
		local v77 = v70.sockets[("%*:%*"):format(v76.piece or 1, v76.socket)]
		if not v77 then
			continue
		end
		local v78 = v77[4] + (v76.turn or 0)
		local v79, v80
		if v76.shift then
			local v81 = math.rad(v78)
			v79 = v76.shift[1] * math.cos(v81) + v76.shift[2] * math.sin(v81)
			v80 = -v76.shift[1] * math.sin(v81) + v76.shift[2] * math.cos(v81)
		else
			v79 = 0
			v80 = 0
		end
		local v82 = v77[1] + v79
		local v83 = v77[2]
		local v84 = v77[3] + v80
		v76.lx = v82
		v76.ly = v83
		v76.lz = v84
		v76.yaw = v78
	end
	local v85 = v69.switch
	if not (v85 and v85.socket) then
		break
	end
	local v86 = v70.sockets[("1:%*"):format(v85.socket)]
	if not v86 then
		break
	end
	local v87 = v86[1]
	local v88 = v86[2]
	local v89 = v86[3]
	local v90 = v86[4]
	v85.lx = v87
	v85.ly = v88
	v85.lz = v89
	v85.yaw = v90
end
return v5