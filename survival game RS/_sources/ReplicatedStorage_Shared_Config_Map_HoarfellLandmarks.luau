local v_u_1 = require("./HoarfellSleds")
local v2 = require("./HoarfellTerrain")
local function v19(p3, p4, p5) -- name: station
	-- upvalues: (copy) v_u_1
	local v6 = v_u_1.runs[p3]
	local v7 = v6.xs[1]
	local v8 = v6.zs[1]
	local v9 = v6.xs[2] - v7
	local v10 = v6.zs[2] - v8
	local v11 = v9 * v9 + v10 * v10
	local v12 = math.sqrt(v11)
	local v13 = -v9 / v12
	local v14 = -v10 / v12
	local v15 = math.atan2(v13, v14)
	local v16 = math.deg(v15) + 0.5
	local v17 = math.floor(v16)
	local v18 = {
		["id"] = nil,
		["kind"] = "SledStation",
		["zone"] = "runs",
		["name"] = nil,
		["x"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["y"] = nil,
		["pad"] = nil,
		["footprint"] = nil,
		["chests"] = nil,
		["model"] = "SledStation",
		["id"] = v6.station,
		["name"] = p4,
		["x"] = v7 - v9 / v12 * 10,
		["z"] = v8 - v10 / v12 * 10,
		["yaw"] = v17,
		["y"] = v6.ys[1],
		["pad"] = {
			["flat"] = 2,
			["blend"] = 10,
			["box"] = nil,
			["paint"] = "Glacier",
			["box"] = {
				["hx"] = 10,
				["hz"] = 8
			}
		},
		["footprint"] = {
			["x0"] = -10,
			["x1"] = 10,
			["z0"] = -9,
			["z1"] = 8
		},
		["chests"] = p5
	}
	return v18
end
local function v27(p20, p21, p22, p23, p24) -- name: dome
	local v25 = string.match(p20, "%d+$")
	local v26 = {
		["id"] = nil,
		["kind"] = "Dome",
		["zone"] = "kestrel",
		["name"] = nil,
		["x"] = nil,
		["z"] = nil,
		["yaw"] = nil,
		["pad"] = nil,
		["footprint"] = nil,
		["chests"] = nil,
		["model"] = "HabitatDome",
		["fit"] = nil,
		["id"] = p20,
		["name"] = p21,
		["x"] = p22,
		["z"] = p23,
		["yaw"] = p24,
		["pad"] = {
			["flat"] = 18.5,
			["blend"] = 12,
			["paint"] = "Concrete"
		},
		["footprint"] = {
			["x0"] = -15,
			["x1"] = 15,
			["z0"] = -16.5,
			["z1"] = 15
		},
		["chests"] = {
			{
				["id"] = nil,
				["kind"] = "landmark",
				["lx"] = -6,
				["ly"] = 1,
				["lz"] = 4,
				["yaw"] = 0,
				["id"] = ("lm:dome%*"):format(v25)
			},
			{
				["id"] = nil,
				["kind"] = "cache",
				["lx"] = 5,
				["ly"] = 1,
				["lz"] = 5,
				["yaw"] = 0,
				["id"] = ("cache:dome%*"):format(v25)
			}
		},
		["fit"] = {
			{
				["kind"] = "door",
				["name"] = "door",
				["lx"] = 0,
				["ly"] = 0.6,
				["lz"] = -15.6,
				["yaw"] = 0,
				["w"] = 7.8,
				["h"] = 8.85
			},
			{
				["kind"] = "room",
				["name"] = "porch",
				["lx"] = 0,
				["ly"] = 1,
				["lz"] = -11.2,
				["w"] = 8.6,
				["d"] = 5.2,
				["h"] = 8
			},
			{
				["kind"] = "room",
				["name"] = "hall",
				["lx"] = -0.9,
				["ly"] = 1,
				["lz"] = 0.7,
				["w"] = 5,
				["d"] = 16.6
			}
		}
	}
	return v26
end
local v28 = {}
local v29 = {
	["id"] = "hangar",
	["kind"] = "Hangar",
	["zone"] = "kestrel",
	["name"] = "THE HANGAR",
	["x"] = 400,
	["z"] = -40,
	["yaw"] = 90,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "Hangar",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 2,
		["blend"] = 14,
		["box"] = nil,
		["paint"] = "Concrete",
		["box"] = {
			["hx"] = 27,
			["hz"] = 35
		}
	},
	["footprint"] = {
		["x0"] = -26,
		["x1"] = 26,
		["z0"] = -34,
		["z1"] = 34
	},
	["chests"] = {
		{
			["id"] = "lm:hangar:1",
			["kind"] = "landmark",
			["lx"] = -20.5,
			["ly"] = 1,
			["lz"] = -8,
			["yaw"] = -90
		},
		{
			["id"] = "lm:hangar:2",
			["kind"] = "landmark",
			["lx"] = 20.5,
			["ly"] = 1,
			["lz"] = -8,
			["yaw"] = 90
		},
		{
			["id"] = "vault:1",
			["kind"] = "vault",
			["lx"] = -3.1,
			["ly"] = 1,
			["lz"] = 28.3,
			["yaw"] = 0
		},
		{
			["id"] = "vault:2",
			["kind"] = "vault",
			["lx"] = 3.1,
			["ly"] = 1,
			["lz"] = 28.3,
			["yaw"] = 0
		},
		{
			["id"] = "cache:hangar",
			["kind"] = "cache",
			["lx"] = 20.2,
			["ly"] = 1,
			["lz"] = 16,
			["yaw"] = 90
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "front",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -32.5,
			["yaw"] = 0,
			["w"] = 29,
			["h"] = 12.6
		},
		{
			["kind"] = "door",
			["name"] = "vault",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 21.5,
			["yaw"] = 0,
			["w"] = 6.6,
			["h"] = 7.8
		},
		{
			["kind"] = "room",
			["name"] = "hall",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -15,
			["w"] = 9,
			["d"] = 30,
			["h"] = 8
		},
		{
			["kind"] = "room",
			["name"] = "strong",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 23.9,
			["w"] = 5.2,
			["d"] = 3.4,
			["h"] = 7.5
		}
	}
}
local v30 = v27("dome1", "NORTH DOME", 318, -168, 60)
local v31 = v27("dome2", "SOUTH DOME", 326, 108, 120)
local v32 = v27("dome3", "EAST DOME", 462, 96, 90)
local v33 = v19(1, "WEST RUN", {
	{
		["id"] = "lm:sled1",
		["kind"] = "landmark",
		["lx"] = 6,
		["ly"] = 1,
		["lz"] = 3,
		["yaw"] = 0
	}
})
local v34 = v19(2, "CENTRE RUN", {
	{
		["id"] = "lm:sled2",
		["kind"] = "landmark",
		["lx"] = 6,
		["ly"] = 1,
		["lz"] = 3,
		["yaw"] = 0
	}
})
local v35 = v19(3, "EAST RUN", {
	{
		["id"] = "lm:sled3",
		["kind"] = "landmark",
		["lx"] = 6,
		["ly"] = 1,
		["lz"] = 3,
		["yaw"] = 0
	}
})
local v36 = {
	["id"] = "icerig",
	["kind"] = "IceRig",
	["zone"] = "glass",
	["name"] = "THE ICE RIG",
	["x"] = 286,
	["z"] = 300,
	["yaw"] = 300,
	["y"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["model"] = "IceRig",
	["y"] = v2.level,
	["footprint"] = {
		["x0"] = -14,
		["x1"] = 14,
		["z0"] = -14,
		["z1"] = 14
	},
	["chests"] = {
		{
			["id"] = "lm:icerig",
			["kind"] = "landmark",
			["lx"] = -5,
			["ly"] = 1,
			["lz"] = -4,
			["yaw"] = 0
		}
	},
	["switch"] = {
		["index"] = 2,
		["lx"] = 0,
		["ly"] = 2.6,
		["lz"] = -9,
		["yaw"] = 0
	}
}
local v37 = {
	["id"] = "post",
	["kind"] = "ListeningPost",
	["zone"] = "pinewall",
	["name"] = "THE LISTENING POST",
	["x"] = -404,
	["z"] = -60,
	["yaw"] = 270,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "ListeningPost",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 2,
		["blend"] = 10,
		["box"] = nil,
		["paint"] = "soil",
		["box"] = {
			["hx"] = 11,
			["hz"] = 9
		}
	},
	["footprint"] = {
		["x0"] = -11,
		["x1"] = 11,
		["z0"] = -9,
		["z1"] = 9
	},
	["chests"] = {
		{
			["id"] = "lm:post:1",
			["kind"] = "landmark",
			["lx"] = -5.2,
			["ly"] = 1,
			["lz"] = 3.2,
			["yaw"] = 0
		},
		{
			["id"] = "lm:post:2",
			["kind"] = "landmark",
			["lx"] = 5.5,
			["ly"] = 1,
			["lz"] = -4,
			["yaw"] = 0
		},
		{
			["id"] = "cache:post",
			["kind"] = "cache",
			["lx"] = 6.3,
			["ly"] = 1,
			["lz"] = 5,
			["yaw"] = 0
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "hutdoor",
			["lx"] = -4.2,
			["ly"] = 1,
			["lz"] = -6.6,
			["yaw"] = 0,
			["w"] = 5.3,
			["h"] = 7.65
		},
		{
			["kind"] = "room",
			["name"] = "hut",
			["lx"] = -4.2,
			["ly"] = 1,
			["lz"] = -3.5,
			["w"] = 4,
			["d"] = 4,
			["h"] = 7.5
		}
	}
}
local v38 = {
	["id"] = "wreck",
	["kind"] = "Wreck",
	["zone"] = "deepwood",
	["name"] = "THE WRECK",
	["x"] = -40,
	["z"] = 392,
	["yaw"] = 200,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["model"] = "TransportWreck",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 2,
		["blend"] = 12,
		["box"] = nil,
		["paint"] = "soil",
		["box"] = {
			["hx"] = 12,
			["hz"] = 26
		}
	},
	["footprint"] = {
		["x0"] = -11,
		["x1"] = 11,
		["z0"] = -25,
		["z1"] = 25
	},
	["chests"] = {
		{
			["id"] = "lm:wreck:1",
			["kind"] = "landmark",
			["lx"] = -3.4,
			["ly"] = 1,
			["lz"] = 4,
			["yaw"] = -90
		},
		{
			["id"] = "lm:wreck:2",
			["kind"] = "landmark",
			["lx"] = 3.4,
			["ly"] = 1,
			["lz"] = 14,
			["yaw"] = 90
		}
	},
	["switch"] = {
		["index"] = 3,
		["lx"] = 0,
		["ly"] = 2.6,
		["lz"] = -20,
		["yaw"] = 180
	},
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "cabin",
			["lx"] = -0.5,
			["ly"] = 1,
			["lz"] = -11.75,
			["w"] = 5,
			["d"] = 13.5
		},
		{
			["kind"] = "room",
			["name"] = "hold",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 12.1,
			["w"] = 3.2,
			["d"] = 11
		},
		{
			["kind"] = "room",
			["name"] = "gap",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -1.4,
			["w"] = 12,
			["d"] = 2.2,
			["h"] = 7.5
		}
	}
}
local v39 = {
	["id"] = "icecave",
	["kind"] = "IceCave",
	["zone"] = "teeth",
	["name"] = "THE ICE CAVE",
	["x"] = nil,
	["z"] = nil,
	["yaw"] = nil,
	["pad"] = nil,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["model"] = "IceCave",
	["fit"] = nil,
	["x"] = v2.cave.x,
	["z"] = v2.cave.z,
	["yaw"] = v2.cave.yaw,
	["pad"] = {
		["flat"] = 2,
		["blend"] = 4,
		["box"] = nil,
		["lz"] = -6,
		["paint"] = "Slate",
		["box"] = {
			["hx"] = 9,
			["hz"] = 7
		}
	},
	["footprint"] = {
		["x0"] = -9,
		["x1"] = 9,
		["z0"] = -12,
		["z1"] = 5
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = 5.5,
			["lz"] = 11,
			["sx"] = 16,
			["sy"] = 12,
			["sz"] = 26
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 5,
			["lz"] = 11.5,
			["sx"] = 13,
			["sy"] = 10,
			["sz"] = 23
		}
	},
	["chests"] = {
		{
			["id"] = "lm:icecave",
			["kind"] = "landmark",
			["lx"] = -2.6,
			["ly"] = 1,
			["lz"] = 10,
			["yaw"] = -90
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "portal",
			["lx"] = 0,
			["ly"] = 1.06,
			["lz"] = -0.2,
			["yaw"] = 0,
			["w"] = 7.2,
			["h"] = 7.8
		},
		{
			["kind"] = "room",
			["name"] = "gallery",
			["lx"] = 2.4,
			["ly"] = 1,
			["lz"] = 12,
			["w"] = 4,
			["d"] = 6,
			["h"] = 7.2
		}
	}
}
local v40 = {
	["id"] = "pod",
	["kind"] = "DropPod",
	["zone"] = "drifts",
	["name"] = "THE DROP POD",
	["x"] = -356,
	["z"] = 330,
	["yaw"] = 30,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "DropPod",
	["pad"] = {
		["flat"] = 2,
		["blend"] = 10,
		["box"] = nil,
		["paint"] = "soil",
		["box"] = {
			["hx"] = 8,
			["hz"] = 10
		}
	},
	["footprint"] = {
		["x0"] = -8,
		["x1"] = 8,
		["z0"] = -10,
		["z1"] = 10
	},
	["chests"] = {
		{
			["id"] = "lm:pod",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -6.6,
			["yaw"] = 0
		}
	}
}
local v41 = {
	["id"] = "stash1",
	["kind"] = "StashLocker",
	["zone"] = "pinewall",
	["name"] = "THE PINEWALL",
	["x"] = -330,
	["z"] = 210,
	["yaw"] = 60,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "StashLocker",
	["pad"] = {
		["flat"] = 2,
		["blend"] = 8,
		["box"] = nil,
		["paint"] = "soil",
		["box"] = {
			["hx"] = 4,
			["hz"] = 4
		}
	},
	["footprint"] = {
		["x0"] = -4,
		["x1"] = 4,
		["z0"] = -4,
		["z1"] = 4
	},
	["chests"] = {
		{
			["id"] = "cache:stash1",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 0,
			["yaw"] = 0
		}
	}
}
__set_list(v28, 1, {v29, v30, v31, v32, {
	["id"] = "pylon",
	["kind"] = "ShieldPylon",
	["zone"] = "kestrel",
	["name"] = "THE SHIELD PYLON",
	["x"] = 468,
	["z"] = -172,
	["yaw"] = 90,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "ShieldPylon",
	["pad"] = {
		["flat"] = 12,
		["blend"] = 10,
		["paint"] = "Concrete"
	},
	["footprint"] = {
		["x0"] = -11,
		["x1"] = 11,
		["z0"] = -11,
		["z1"] = 11
	},
	["chests"] = {
		{
			["id"] = "lm:pylon",
			["kind"] = "landmark",
			["lx"] = -6,
			["ly"] = 1,
			["lz"] = -6,
			["yaw"] = 0
		},
		{
			["id"] = "cache:pylon",
			["kind"] = "cache",
			["lx"] = 6,
			["ly"] = 1,
			["lz"] = 5.6,
			["yaw"] = 180
		}
	}
}, {
	["id"] = "trench",
	["kind"] = "TrenchLine",
	["zone"] = "kestrel",
	["name"] = "THE TRENCH LINE",
	["x"] = 214,
	["z"] = -5,
	["yaw"] = 90,
	["y"] = 7.5,
	["footprint"] = nil,
	["chests"] = nil,
	["carves"] = nil,
	["model"] = nil,
	["fit"] = nil,
	["footprint"] = {
		["x0"] = -189.5,
		["x1"] = 189.5,
		["z0"] = -14,
		["z1"] = 16.8
	},
	["chests"] = {
		{
			["id"] = "lm:trench:n",
			["kind"] = "landmark",
			["lx"] = 147.7,
			["ly"] = 3,
			["lz"] = 10.65,
			["yaw"] = -90
		},
		{
			["id"] = "lm:trench:s",
			["kind"] = "landmark",
			["lx"] = -152.4,
			["ly"] = 0.6,
			["lz"] = 10.65,
			["yaw"] = -90
		}
	},
	["carves"] = {
		{
			["lx"] = 154,
			["ly"] = 7.5,
			["lz"] = 10.65,
			["sx"] = 20.4,
			["sy"] = 8.8,
			["sz"] = 6.9,
			["open"] = true
		}
	},
	["model"] = {
		"TrenchBunkerN",
		"TrenchBunkerS",
		"TrenchParapet",
		"FiringStep",
		"TrenchPost",
		"TrenchBeacon"
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "bunkern",
			["lx"] = 154,
			["ly"] = 3,
			["lz"] = 14.5,
			["yaw"] = 0,
			["w"] = 5.3,
			["h"] = 7.65
		},
		{
			["kind"] = "door",
			["name"] = "bunkers",
			["lx"] = -147,
			["ly"] = 0.6,
			["lz"] = 14.5,
			["yaw"] = 0,
			["w"] = 5.3,
			["h"] = 7.65
		}
	}
}, {
	["id"] = "radar",
	["kind"] = "RadarArray",
	["zone"] = "array",
	["name"] = "THE RADAR ARRAY",
	["x"] = 392,
	["z"] = -392,
	["yaw"] = 135,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["model"] = "RadarArray",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 20,
		["blend"] = 14,
		["paint"] = "Concrete"
	},
	["footprint"] = {
		["x0"] = -20,
		["x1"] = 20,
		["z0"] = -20,
		["z1"] = 20
	},
	["chests"] = {
		{
			["id"] = "lm:radar:hut",
			["kind"] = "landmark",
			["lx"] = 6,
			["ly"] = 1,
			["lz"] = 5.6,
			["yaw"] = -90
		},
		{
			["id"] = "lm:radar:dish",
			["kind"] = "landmark",
			["lx"] = -8,
			["ly"] = 1,
			["lz"] = -8,
			["yaw"] = 0
		},
		{
			["id"] = "cache:radar",
			["kind"] = "cache",
			["lx"] = 14,
			["ly"] = 1,
			["lz"] = -12,
			["yaw"] = 90
		}
	},
	["switch"] = {
		["index"] = 1,
		["lx"] = 3,
		["ly"] = 2.6,
		["lz"] = 1.5,
		["yaw"] = 0
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "hutdoor",
			["lx"] = 10.5,
			["ly"] = 1,
			["lz"] = 1.9,
			["yaw"] = 0,
			["w"] = 5.3,
			["h"] = 7.65
		},
		{
			["kind"] = "room",
			["name"] = "hut",
			["lx"] = 12.05,
			["ly"] = 1,
			["lz"] = 6.25,
			["w"] = 3.4,
			["d"] = 7.1
		}
	}
}, v33, v34, v35, v36, v37, v38, v39, v40, v41})
local v42 = {
	["id"] = "stash2",
	["kind"] = "StashLocker",
	["zone"] = "deepwood",
	["name"] = "THE DEEPWOOD",
	["x"] = 160,
	["z"] = 446,
	["yaw"] = 200,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "StashLocker",
	["pad"] = {
		["flat"] = 2,
		["blend"] = 8,
		["box"] = nil,
		["paint"] = "soil",
		["box"] = {
			["hx"] = 4,
			["hz"] = 4
		}
	},
	["footprint"] = {
		["x0"] = -4,
		["x1"] = 4,
		["z0"] = -4,
		["z1"] = 4
	},
	["chests"] = {
		{
			["id"] = "cache:stash2",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 0,
			["yaw"] = 0
		}
	}
}
local v43 = {
	["id"] = "stash3",
	["kind"] = "StashLocker",
	["zone"] = "teeth",
	["name"] = "THE TEETH",
	["x"] = -262,
	["z"] = -336,
	["yaw"] = 150,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "StashLocker",
	["pad"] = {
		["flat"] = 2,
		["blend"] = 8,
		["box"] = nil,
		["paint"] = "soil",
		["box"] = {
			["hx"] = 4,
			["hz"] = 4
		}
	},
	["footprint"] = {
		["x0"] = -4,
		["x1"] = 4,
		["z0"] = -4,
		["z1"] = 4
	},
	["chests"] = {
		{
			["id"] = "cache:stash3",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 0,
			["yaw"] = 0
		}
	}
}
local v44 = {
	["id"] = "coldstore",
	["kind"] = "ColdStore",
	["zone"] = "pinewall",
	["name"] = "THE COLD STORE",
	["x"] = -430,
	["z"] = 100,
	["yaw"] = 270,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "ColdStore",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 2,
		["blend"] = 12,
		["box"] = nil,
		["paint"] = "Concrete",
		["box"] = {
			["hx"] = 24,
			["hz"] = 20
		}
	},
	["footprint"] = {
		["x0"] = -23.6,
		["x1"] = 23.6,
		["z0"] = -17.8,
		["z1"] = 19.9
	},
	["chests"] = {
		{
			["id"] = "cache:coldstore:1",
			["kind"] = "cache",
			["lx"] = -6,
			["ly"] = 1,
			["lz"] = 7.5,
			["yaw"] = -39,
			["sealed"] = "egg:coldstore"
		},
		{
			["id"] = "cache:coldstore:2",
			["kind"] = "cache",
			["lx"] = 6,
			["ly"] = 1,
			["lz"] = 7.5,
			["yaw"] = 39,
			["sealed"] = "egg:coldstore"
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -13.3,
			["yaw"] = 0,
			["w"] = 9.6,
			["h"] = 8.8
		},
		{
			["kind"] = "room",
			["name"] = "hall",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -3.5,
			["w"] = 12,
			["d"] = 14,
			["h"] = 8
		}
	}
}
local v45 = {
	["id"] = "coldlever",
	["kind"] = "ColdStoreLever",
	["zone"] = "pinewall",
	["name"] = "THE COLD STORE LEVER",
	["x"] = -380,
	["z"] = 64,
	["yaw"] = 306,
	["pad"] = nil,
	["footprint"] = nil,
	["model"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 6,
		["box"] = nil,
		["lz"] = 3,
		["box"] = {
			["hx"] = 4.5,
			["hz"] = 4.5
		}
	},
	["footprint"] = {
		["x0"] = -5.2,
		["x1"] = 4.6,
		["z0"] = -1.3,
		["z1"] = 38.1
	},
	["model"] = { "ColdStoreLever", "ColdStoreConduit" }
}
local v46 = {
	["id"] = "rinkvault",
	["kind"] = "RinkVault",
	["zone"] = "glass",
	["name"] = "THE RINK VAULT",
	["x"] = 409,
	["z"] = 300,
	["yaw"] = 90,
	["y"] = 8,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["model"] = "RinkVault",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 2,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -0.2,
		["paint"] = "Concrete",
		["box"] = {
			["hx"] = 11.5,
			["hz"] = 8
		}
	},
	["footprint"] = {
		["x0"] = -10.7,
		["x1"] = 10.7,
		["z0"] = -7.7,
		["z1"] = 5.6
	},
	["chests"] = {
		{
			["id"] = "cache:rink:1",
			["kind"] = "cache",
			["lx"] = -4.1,
			["ly"] = 1,
			["lz"] = 0.3,
			["yaw"] = -90,
			["sealed"] = "egg:rink"
		},
		{
			["id"] = "cache:rink:2",
			["kind"] = "cache",
			["lx"] = 4.1,
			["ly"] = 1,
			["lz"] = 0.3,
			["yaw"] = 90,
			["sealed"] = "egg:rink"
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "vaultdoor",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -3.8,
			["yaw"] = 0,
			["w"] = 7.8,
			["h"] = 8.3
		},
		{
			["kind"] = "room",
			["name"] = "vault",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = -0.4,
			["w"] = 4.8,
			["d"] = 6
		}
	}
}
local v47 = {
	["id"] = "bunker",
	["kind"] = "Bunker",
	["zone"] = "pinewall",
	["name"] = "THE BUNKER",
	["x"] = -334,
	["z"] = -206,
	["yaw"] = 200,
	["y"] = 20.5,
	["pad"] = nil,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["model"] = "KeypadBunker",
	["fit"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 5,
		["box"] = nil,
		["lz"] = -6.5,
		["paint"] = "Slate",
		["box"] = {
			["hx"] = 10.5,
			["hz"] = 4.5
		}
	},
	["footprint"] = {
		["x0"] = -14.2,
		["x1"] = 14.2,
		["z0"] = -4.9,
		["z1"] = 17.4
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = 4.55,
			["lz"] = 7.9,
			["sx"] = 15,
			["sy"] = 10.1,
			["sz"] = 15.8,
			["open"] = true
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 5.2,
			["lz"] = 7.2,
			["sx"] = 13,
			["sy"] = 8.4,
			["sz"] = 12.2
		}
	},
	["chests"] = {
		{
			["id"] = "cache:bunker:1",
			["kind"] = "cache",
			["lx"] = -3.03,
			["ly"] = 1,
			["lz"] = 9.1,
			["yaw"] = 0,
			["sealed"] = "egg:bunker"
		},
		{
			["id"] = "cache:bunker:2",
			["kind"] = "cache",
			["lx"] = 3.03,
			["ly"] = 1,
			["lz"] = 9.1,
			["yaw"] = 0,
			["sealed"] = "egg:bunker"
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 1.06,
			["lz"] = -0.2,
			["yaw"] = 0,
			["w"] = 6.6,
			["h"] = 7.8
		},
		{
			["kind"] = "room",
			["name"] = "room",
			["lx"] = 0,
			["ly"] = 1,
			["lz"] = 4.7,
			["w"] = 4,
			["d"] = 4.2,
			["h"] = 7.2
		}
	}
}
__set_list(v28, 17, {v42, v43, v44, v45, {
	["id"] = "rink",
	["kind"] = "Rink",
	["zone"] = "glass",
	["name"] = "THE RINK",
	["x"] = 350,
	["z"] = 300,
	["yaw"] = 0,
	["y"] = nil,
	["footprint"] = nil,
	["model"] = "RinkBoards",
	["fit"] = nil,
	["y"] = v2.level,
	["footprint"] = {
		["x0"] = -21.7,
		["x1"] = 21.7,
		["z0"] = -17.4,
		["z1"] = 16.7
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "gaten",
			["lx"] = 0,
			["ly"] = 0.2,
			["lz"] = -15.25,
			["yaw"] = 0,
			["w"] = 6,
			["h"] = 7.5
		},
		{
			["kind"] = "door",
			["name"] = "gates",
			["lx"] = 0,
			["ly"] = 0.2,
			["lz"] = 15.25,
			["yaw"] = 0,
			["w"] = 6,
			["h"] = 7.5
		}
	}
}, v46, v47})
local v48 = {
	["Hangar"] = true,
	["Dome"] = true,
	["ShieldPylon"] = true,
	["RadarArray"] = true,
	["TrenchLine"] = true,
	["SledStation"] = true,
	["IceRig"] = true,
	["ListeningPost"] = true,
	["Wreck"] = true,
	["IceCave"] = true,
	["DropPod"] = true,
	["StashLocker"] = true,
	["ColdStore"] = true,
	["ColdStoreLever"] = true,
	["Rink"] = true,
	["RinkVault"] = true,
	["Bunker"] = true
}
local v49 = {}
local v50 = {}
for _, v51 in v28 do
	local v52
	if v48[v51.kind] then
		v52 = v49
	else
		v52 = v50
	end
	table.insert(v52, v51)
end
return {
	["all"] = v28,
	["rows"] = v49,
	["sites"] = v50,
	["built"] = v48
}