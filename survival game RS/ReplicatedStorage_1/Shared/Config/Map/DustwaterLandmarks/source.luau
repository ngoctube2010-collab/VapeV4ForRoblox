local v_u_1 = require("./DustwaterFits")
local function v_u_30(p2) -- name: turned
	-- upvalues: (copy) v_u_1
	local v3 = {}
	local v4 = v_u_1[p2.model]
	if v4 == nil then
		return v3
	end
	local v5 = p2.scale == nil and true or p2.scale == 1
	local v6 = ("DustwaterLandmarks: %*\'s fit rows at scale %*"):format(p2.model, p2.scale)
	assert(v5, v6)
	local v7 = p2.yaw or 0
	local v8 = math.rad(v7)
	local v9 = math.cos(v8)
	local v10 = math.sin(v8)
	local v11 = p2.lx or 0
	local v12 = p2.ly or 0
	local v13 = p2.lz or 0
	for _, v14 in v4 do
		local v15 = v14.lx
		local v16 = v14.ly
		local v17 = v14.lz
		local v18 = v11 + v15 * v9 + v17 * v10
		local v19 = v12 + v16
		local v20 = v13 - v15 * v10 + v17 * v9
		local v21 = {
			["kind"] = v14.kind,
			["name"] = (p2.prefix or "") .. v14.name,
			["lx"] = v18,
			["ly"] = v19,
			["lz"] = v20
		}
		local v22
		if v14.yaw == nil then
			v22 = nil
		else
			v22 = v14.yaw + v7
		end
		v21.yaw = v22
		v21.w = v14.w
		v21.h = v14.h
		v21.d = v14.d
		local v23
		if v14.climb == nil then
			v23 = nil
		else
			v23 = v14.climb + v7
		end
		v21.climb = v23
		local v24 = v14.to
		if v24 then
			local v25 = v24[1]
			local v26 = v24[2]
			local v27 = v24[3]
			local v28 = v11 + v25 * v9 + v27 * v10
			local v29 = v13 - v25 * v10 + v27 * v9
			v21.to = { v28, v12 + v26, v29 }
		end
		table.insert(v3, v21)
	end
	return v3
end
local function v39(p31, p32) -- name: set
	-- upvalues: (copy) v_u_30
	local v33 = {}
	local v34 = {}
	for _, v35 in p31.dims.place do
		if not table.find(v33, v35.model) then
			local v36 = v35.model
			table.insert(v33, v36)
		end
		for _, v37 in v_u_30(v35) do
			table.insert(v34, v37)
		end
	end
	for _, v38 in p32 or {} do
		table.insert(v34, v38)
	end
	if #v33 == 1 then
		v33 = v33[1]
	end
	p31.model = v33
	p31.fit = v34
	return p31
end
local v40 = {
	["portal"] = 11,
	["chamber"] = nil,
	["adit"] = 50.5,
	["exit"] = 38.5,
	["height"] = 11,
	["scale"] = 0.8,
	["chamber"] = {
		["z0"] = 44,
		["z1"] = 57,
		["x"] = 6
	}
}
local v41 = {}
local v42 = {
	["id"] = "saloon",
	["kind"] = "Saloon",
	["zone"] = "town",
	["name"] = "THE SALOON",
	["x"] = 45,
	["z"] = -32,
	["yaw"] = 180,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.1,
		["box"] = {
			["hx"] = 12.5,
			["hz"] = 11.9
		}
	},
	["chests"] = {
		{
			["id"] = "lm:saloon",
			["kind"] = "landmark",
			["lx"] = -3.6,
			["ly"] = 1,
			["lz"] = 4.495,
			["yaw"] = 0
		},
		{
			["id"] = "lm:saloon2",
			["kind"] = "landmark",
			["lx"] = -7.9,
			["ly"] = 10,
			["lz"] = -4.7,
			["yaw"] = -90
		}
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "Saloon"
			}
		}
	}
}
local v43 = {
	["id"] = "sheriff",
	["kind"] = "Jailhouse",
	["zone"] = "town",
	["name"] = "THE SHERIFF\'S OFFICE",
	["x"] = -45,
	["z"] = -30,
	["yaw"] = 180,
	["pad"] = nil,
	["switch"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.1,
		["box"] = {
			["hx"] = 8.4,
			["hz"] = 9.9
		}
	},
	["switch"] = {
		["index"] = 1,
		["lx"] = 4.85,
		["ly"] = 2.6,
		["lz"] = 6.2,
		["yaw"] = 0
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Jailhouse"
			}
		}
	}
}
local v44 = {
	["id"] = "bank",
	["kind"] = "Bank",
	["zone"] = "town",
	["name"] = "THE BANK",
	["x"] = -45,
	["z"] = 32,
	["yaw"] = 0,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.4,
		["box"] = {
			["hx"] = 11.4,
			["hz"] = 12.5
		}
	},
	["chests"] = {
		{
			["id"] = "lm:bank",
			["kind"] = "landmark",
			["lx"] = 6.8,
			["ly"] = 1,
			["lz"] = 5.7,
			["yaw"] = 0
		},
		{
			["id"] = "vault:1",
			["kind"] = "vault",
			["lx"] = -6.77,
			["ly"] = 1,
			["lz"] = 5.1,
			["yaw"] = -90
		},
		{
			["id"] = "vault:2",
			["kind"] = "vault",
			["lx"] = -0.23,
			["ly"] = 1,
			["lz"] = 5.1,
			["yaw"] = 90
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Bank"
			}
		}
	}
}
local v45 = {
	["id"] = "store",
	["kind"] = "GeneralStore",
	["zone"] = "town",
	["name"] = "THE GENERAL STORE",
	["x"] = 50,
	["z"] = 32,
	["yaw"] = 0,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.1,
		["box"] = {
			["hx"] = 10.5,
			["hz"] = 10.9
		}
	},
	["chests"] = {
		{
			["id"] = "lm:store",
			["kind"] = "landmark",
			["lx"] = 4,
			["ly"] = 9,
			["lz"] = 3.9,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "GeneralStore"
			}
		}
	}
}
local v46 = {
	["id"] = "hotel",
	["kind"] = "Hotel",
	["zone"] = "town",
	["name"] = "THE HOTEL",
	["x"] = 120,
	["z"] = -32,
	["yaw"] = 180,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.1,
		["box"] = {
			["hx"] = 13.5,
			["hz"] = 10.9
		}
	},
	["chests"] = {
		{
			["id"] = "lm:hotel",
			["kind"] = "landmark",
			["lx"] = -8.9,
			["ly"] = 10,
			["lz"] = -2,
			["yaw"] = -90
		}
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "Hotel"
			}
		}
	}
}
local v47 = {
	["id"] = "forge",
	["kind"] = "Forge",
	["zone"] = "town",
	["name"] = "THE FORGE",
	["x"] = -120,
	["z"] = -30,
	["yaw"] = 180,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.2,
		["box"] = {
			["hx"] = 9.3,
			["hz"] = 9.4
		}
	},
	["chests"] = {
		{
			["id"] = "lm:forge",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0.2,
			["lz"] = -9.6,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Forge"
			}
		}
	}
}
local v48 = {
	["id"] = "livery",
	["kind"] = "Livery",
	["zone"] = "town",
	["name"] = "THE LIVERY",
	["x"] = 125,
	["z"] = 34,
	["yaw"] = 0,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -0.55,
		["box"] = {
			["hx"] = 13,
			["hz"] = 10.3
		}
	},
	["chests"] = {
		{
			["id"] = "lm:livery",
			["kind"] = "landmark",
			["lx"] = -7.8,
			["ly"] = 8.2,
			["lz"] = -4.6,
			["yaw"] = 180
		}
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "Livery"
			}
		}
	}
}
local v49 = {
	["id"] = "undertaker",
	["kind"] = "Undertaker",
	["zone"] = "town",
	["name"] = "THE UNDERTAKER",
	["x"] = -120,
	["z"] = 32,
	["yaw"] = 0,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2.05,
		["box"] = {
			["hx"] = 7.8,
			["hz"] = 8.9
		}
	},
	["chests"] = {
		{
			["id"] = "cache:undertaker:stash",
			["kind"] = "cache",
			["lx"] = 3,
			["ly"] = 1,
			["lz"] = -1.6,
			["yaw"] = 0,
			["kit"] = "StashFloorboard"
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Undertaker"
			}
		}
	}
}
local v50 = {
	["id"] = "chapel",
	["kind"] = "Chapel",
	["zone"] = "town",
	["name"] = "THE CHAPEL",
	["x"] = 0,
	["z"] = -130,
	["yaw"] = 180,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -1.55,
		["box"] = {
			["hx"] = 9,
			["hz"] = 16.4
		}
	},
	["chests"] = {
		{
			["id"] = "lm:chapel",
			["kind"] = "landmark",
			["lx"] = -3.8,
			["ly"] = 1,
			["lz"] = 9.8,
			["yaw"] = -90
		},
		{
			["id"] = "cache:loft",
			["kind"] = "cache",
			["lx"] = 1.75,
			["ly"] = 22,
			["lz"] = -9.58,
			["yaw"] = 180,
			["climb"] = true
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Chapel"
			}
		}
	}
}
local v51 = {
	["id"] = "square",
	["kind"] = "TownSquare",
	["zone"] = "town",
	["name"] = "THE SQUARE",
	["x"] = 0,
	["z"] = 0,
	["yaw"] = 0,
	["y"] = 8,
	["footprint"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -18.3,
		["x1"] = 18.3,
		["z0"] = -16.2,
		["z1"] = 22.75
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "TownSquare"
			}
		}
	}
}
local v52 = {
	["id"] = "depot",
	["kind"] = "Depot",
	["zone"] = "railyard",
	["name"] = "THE DEPOT",
	["x"] = 414,
	["z"] = 0,
	["yaw"] = 90,
	["y"] = 20,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 6,
		["box"] = nil,
		["lz"] = 1.95,
		["box"] = {
			["hx"] = 34.3,
			["hz"] = 11.2
		}
	},
	["chests"] = {
		{
			["id"] = "lm:depot",
			["kind"] = "landmark",
			["lx"] = 2,
			["ly"] = 3,
			["lz"] = 0.7,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "Depot"
			}
		}
	}
}
local v53 = {
	["id"] = "watertower",
	["kind"] = "WaterTower",
	["zone"] = "railyard",
	["name"] = "THE WATER TOWER",
	["x"] = 360,
	["z"] = -70,
	["yaw"] = 101,
	["pad"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = -1.7,
		["lz"] = 2.7,
		["box"] = {
			["hx"] = 19.3,
			["hz"] = 14.3
		}
	},
	["chests"] = {
		{
			["id"] = "lm:watertower",
			["kind"] = "landmark",
			["lx"] = 13.3,
			["ly"] = 22,
			["lz"] = 0,
			["yaw"] = 90
		}
	},
	["switch"] = {
		["index"] = 2,
		["lx"] = -7.35,
		["ly"] = 23.6,
		["lz"] = 0,
		["yaw"] = 90
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "WaterTower"
			}
		}
	}
}
local v54 = {
	["id"] = "locomotive",
	["kind"] = "Locomotive",
	["zone"] = "railyard",
	["name"] = "THE STALLED TRAIN",
	["x"] = 432,
	["z"] = -60,
	["yaw"] = 0,
	["y"] = 20,
	["footprint"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -4.3,
		["x1"] = 4.3,
		["z0"] = -21.6,
		["z1"] = 22
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Locomotive"
			}
		}
	}
}
local v55 = {
	["id"] = "boxcar1",
	["kind"] = "BoxCar",
	["zone"] = "railyard",
	["name"] = "THE STALLED TRAIN",
	["x"] = 432,
	["z"] = -20,
	["yaw"] = 0,
	["y"] = 20,
	["footprint"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -5.05,
		["x1"] = 3.8,
		["z0"] = -13.25,
		["z1"] = 13.25
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "BoxCar"
			}
		}
	}
}
local v56 = {
	["id"] = "boxcar2",
	["kind"] = "BoxCar",
	["zone"] = "railyard",
	["name"] = "THE STALLED TRAIN",
	["x"] = 432,
	["z"] = 15,
	["yaw"] = 0,
	["y"] = 20,
	["footprint"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -5.05,
		["x1"] = 3.8,
		["z0"] = -13.25,
		["z1"] = 13.25
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "BoxCar"
			}
		}
	}
}
local v57 = {
	["id"] = "mailcar",
	["kind"] = "MailCar",
	["zone"] = "railyard",
	["name"] = "THE MAIL CAR",
	["x"] = 432,
	["z"] = 50,
	["yaw"] = 0,
	["y"] = 20,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -4.1,
		["x1"] = 4.1,
		["z0"] = -13.3,
		["z1"] = 13.7
	},
	["chests"] = {
		{
			["id"] = "cache:mailcar",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 3,
			["lz"] = 0,
			["yaw"] = 90
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "MailCar",
				["mover"] = "door"
			}
		}
	}
}
__set_list(v41, 1, {v39(v42), v39(v43), v39(v44), v39(v45), v39(v46), v39(v47), v39(v48), v39(v49), v39(v50), v39(v51), v39(v52), v39(v53), v39(v54), v39(v55), v39(v56), (v39(v57))})
local v58 = {
	["id"] = "express",
	["kind"] = "ExpressSafe",
	["zone"] = "railyard",
	["name"] = "THE EXPRESS SAFE",
	["x"] = 388,
	["z"] = 50,
	["yaw"] = 0,
	["model"] = false,
	["why"] = "DECISIONS \194\1672: the easter eggs\' sets are parts this round (Sets/Dustwater/Eggs), no new mesh uploads",
	["pad"] = nil,
	["chests"] = nil,
	["fit"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 6,
		["box"] = nil,
		["lz"] = -4.55,
		["box"] = {
			["hx"] = 9,
			["hz"] = 10.3
		}
	},
	["chests"] = {
		{
			["id"] = "cache:safe:1",
			["kind"] = "cache",
			["lx"] = -2.6,
			["ly"] = 0.5,
			["lz"] = 0.6,
			["yaw"] = 0,
			["sealed"] = "egg:safe"
		},
		{
			["id"] = "cache:safe:2",
			["kind"] = "cache",
			["lx"] = 2.6,
			["ly"] = 0.5,
			["lz"] = 0.6,
			["yaw"] = 0,
			["sealed"] = "egg:safe"
		}
	},
	["fit"] = {
		{
			["kind"] = "door",
			["name"] = "door",
			["lx"] = 0,
			["ly"] = 0.5,
			["lz"] = -4.1,
			["w"] = 5,
			["h"] = 7.4
		},
		{
			["kind"] = "room",
			["name"] = "strongroom",
			["lx"] = 0,
			["ly"] = 0.5,
			["lz"] = -2.3
		},
		{
			["kind"] = "room",
			["name"] = "dock",
			["lx"] = 0,
			["ly"] = 0.5,
			["lz"] = -9
		}
	}
}
local v59 = {
	["id"] = "tracks",
	["kind"] = "TrackRun",
	["zone"] = "railyard",
	["name"] = "THE RAILYARD",
	["x"] = 432,
	["z"] = 0,
	["yaw"] = 0,
	["y"] = 20,
	["pad"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 10,
		["box"] = nil,
		["box"] = {
			["hx"] = 8,
			["hz"] = 222
		}
	}
}
local v60 = {
	["place"] = {
		{
			["model"] = "TrackRun",
			["lz"] = -198,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = -154,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = -110,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = -66,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = -22,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = 22,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = 66,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = 110,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = 154,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "TrackRun",
			["lz"] = 198,
			["decor"] = nil,
			["decor"] = { "Track" }
		}
	}
}
v59.dims = v60
local v61 = v39(v59)
local v62 = {
	["id"] = "ropebridge",
	["kind"] = "RopeBridge",
	["zone"] = "canyon",
	["name"] = "THE ROPE BRIDGE",
	["x"] = 0,
	["z"] = -260,
	["yaw"] = -9.5,
	["y"] = 7.85,
	["footprint"] = nil,
	["dims"] = nil,
	["footprint"] = {
		["x0"] = -2.9,
		["x1"] = 2.9,
		["z0"] = -28,
		["z1"] = 28
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "RopeBridge"
			}
		}
	}
}
local v63 = v39(v62)
local v64 = {
	["id"] = "camp",
	["kind"] = "Camp",
	["zone"] = "canyon",
	["name"] = "THE PROSPECTOR\'S CAMP",
	["x"] = -150,
	["z"] = -246,
	["yaw"] = 20,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 6,
		["blend"] = 3
	},
	["footprint"] = {
		["x0"] = -10.7,
		["x1"] = 3.6,
		["z0"] = -4.9,
		["z1"] = 3.8
	},
	["chests"] = {
		{
			["id"] = "lm:camp",
			["kind"] = "landmark",
			["lx"] = 6.6,
			["ly"] = 0,
			["lz"] = 0.4,
			["yaw"] = -90
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "HuntersCamp"
			},
			{
				["model"] = "OreCart",
				["lx"] = -8.2,
				["lz"] = -0.6,
				["yaw"] = 12
			}
		}
	}
}
local v65 = v39(v64, {
	{
		["kind"] = "room",
		["name"] = "opener",
		["lx"] = 10.2,
		["ly"] = 0,
		["lz"] = 0.4,
		["yaw"] = -90
	}
})
local v66 = {
	["id"] = "mine",
	["kind"] = "Mine",
	["zone"] = "mine",
	["name"] = "THE MOTHERLODE",
	["x"] = -282,
	["z"] = -315,
	["yaw"] = 270,
	["y"] = 12,
	["pad"] = nil,
	["footprint"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 6,
		["blend"] = 8,
		["lz"] = 5
	},
	["footprint"] = {
		["x0"] = -6,
		["x1"] = 39.5,
		["z0"] = 10,
		["z1"] = 56.45
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 14,
			["sx"] = 10,
			["sy"] = nil,
			["sz"] = 14,
			["open"] = true,
			["ly"] = v40.height / 2,
			["sy"] = v40.height
		},
		{
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 32.5,
			["sx"] = 9,
			["sy"] = nil,
			["sz"] = 23,
			["ly"] = v40.height / 2,
			["sy"] = v40.height
		},
		{
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 50.5,
			["sx"] = 12,
			["sy"] = nil,
			["sz"] = 13,
			["ly"] = v40.height / 2,
			["sy"] = v40.height
		},
		{
			["lx"] = 18,
			["ly"] = nil,
			["lz"] = nil,
			["sx"] = 24,
			["sy"] = nil,
			["sz"] = 9,
			["ly"] = v40.height / 2,
			["lz"] = v40.adit,
			["sy"] = v40.height
		},
		{
			["lx"] = 38,
			["ly"] = nil,
			["lz"] = nil,
			["sx"] = 16,
			["sy"] = nil,
			["sz"] = 10,
			["open"] = true,
			["ly"] = v40.height / 2,
			["lz"] = v40.adit,
			["sy"] = v40.height
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 28,
			["sx"] = 9,
			["sy"] = nil,
			["sz"] = 32,
			["ly"] = v40.height / 2,
			["sy"] = v40.height
		},
		{
			["lx"] = 0,
			["ly"] = nil,
			["lz"] = 50.5,
			["sx"] = 12,
			["sy"] = nil,
			["sz"] = 13,
			["ly"] = v40.height / 2,
			["sy"] = v40.height
		},
		{
			["lx"] = 20,
			["ly"] = nil,
			["lz"] = nil,
			["sx"] = 28,
			["sy"] = nil,
			["sz"] = 9,
			["ly"] = v40.height / 2,
			["lz"] = v40.adit,
			["sy"] = v40.height
		}
	},
	["chests"] = {
		{
			["id"] = "lm:mine",
			["kind"] = "landmark",
			["lx"] = -2.6,
			["ly"] = 0,
			["lz"] = 52.6,
			["yaw"] = 0
		}
	}
}
local v67 = {
	["place"] = {
		{
			["model"] = "MinePortal",
			["lz"] = nil,
			["yaw"] = 90,
			["scale"] = nil,
			["lz"] = v40.portal,
			["scale"] = v40.scale
		},
		{
			["model"] = "MineSupport",
			["lz"] = 22,
			["yaw"] = 90,
			["scale"] = nil,
			["scale"] = v40.scale
		},
		{
			["model"] = "MineSupport",
			["lz"] = 34,
			["yaw"] = 90,
			["scale"] = nil,
			["scale"] = v40.scale
		},
		{
			["model"] = "MineSupport",
			["lx"] = 17,
			["lz"] = nil,
			["scale"] = nil,
			["lz"] = v40.adit,
			["scale"] = v40.scale
		},
		{
			["model"] = "MineSupport",
			["lx"] = 28,
			["lz"] = nil,
			["scale"] = nil,
			["lz"] = v40.adit,
			["scale"] = v40.scale
		},
		{
			["model"] = "MinePortal",
			["lx"] = nil,
			["lz"] = nil,
			["scale"] = nil,
			["lx"] = v40.exit,
			["lz"] = v40.adit,
			["scale"] = v40.scale
		}
	}
}
v66.dims = v67
local v68 = {
	["id"] = "headframe",
	["kind"] = "MineHeadframe",
	["zone"] = "mine",
	["name"] = "THE HEADFRAME",
	["x"] = -240,
	["z"] = -310,
	["yaw"] = 222,
	["pad"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["switch"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = -2.1,
		["lz"] = 0.35,
		["box"] = {
			["hx"] = 7.6,
			["hz"] = 20.5
		}
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -11,
			["lz"] = 0,
			["sx"] = 10,
			["sy"] = 26,
			["sz"] = 14.5,
			["open"] = true
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = -11,
			["lz"] = 0,
			["sx"] = 6,
			["sy"] = 22,
			["sz"] = 10.5
		}
	},
	["chests"] = {
		{
			["id"] = "cache:shaft",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = -22,
			["lz"] = -1.75,
			["yaw"] = 180,
			["climb"] = true
		}
	},
	["switch"] = {
		["index"] = 3,
		["lx"] = 3.85,
		["ly"] = 13.6,
		["lz"] = 0,
		["yaw"] = 90
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "MineHeadframe"
			}
		}
	}
}
local v69 = {
	["id"] = "scaffold",
	["kind"] = "MesaStairs",
	["zone"] = "mesas",
	["name"] = "THE SCAFFOLD",
	["x"] = -326,
	["z"] = -40,
	["yaw"] = 270,
	["y"] = 9.909999999999997,
	["pad"] = nil,
	["footprint"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 0.5,
		["blend"] = 5,
		["box"] = nil,
		["lx"] = -0.45,
		["lz"] = -1.2,
		["box"] = {
			["hx"] = 12,
			["hz"] = 3.9
		}
	},
	["footprint"] = {
		["x0"] = -12.4,
		["x1"] = 11.5,
		["z0"] = -5.1,
		["z1"] = 24.7
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "MesaStairs"
			}
		}
	}
}
local v70 = {
	["id"] = "tabletop",
	["kind"] = "MesaShelter",
	["zone"] = "mesas",
	["name"] = "THE LOOKOUT",
	["x"] = -400,
	["z"] = -40,
	["yaw"] = 90,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 4,
		["box"] = nil,
		["lz"] = -3.9,
		["box"] = {
			["hx"] = 8.7,
			["hz"] = 7.7
		}
	},
	["chests"] = {
		{
			["id"] = "lm:tabletop",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -6.2,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "MesaShelter"
			}
		}
	}
}
local v71 = {
	["id"] = "anvil",
	["kind"] = "MesaLadder",
	["zone"] = "mesas",
	["name"] = "THE ANVIL",
	["x"] = -330,
	["z"] = 110,
	["yaw"] = 0,
	["y"] = 10.280000000000001,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 4,
		["box"] = nil,
		["lz"] = 34.5,
		["box"] = {
			["hx"] = 2.5,
			["hz"] = 1.5
		}
	},
	["footprint"] = {
		["x0"] = -2.65,
		["x1"] = 2.65,
		["z0"] = 13.85,
		["z1"] = 34.5
	},
	["chests"] = {
		{
			["id"] = "cache:anvil:stash",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 26,
			["lz"] = 15.5,
			["yaw"] = 180,
			["kit"] = "StashCrate",
			["climb"] = true
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "MesaLadder",
				["lz"] = 33.5,
				["yaw"] = 180
			}
		},
		["stash"] = {
			["socket"] = "StashTop",
			["lx"] = 0,
			["ly"] = 26,
			["lz"] = 15.5,
			["yaw"] = 180
		}
	}
}
local v72 = {
	["id"] = "arch",
	["kind"] = "RockArch",
	["zone"] = "mesas",
	["name"] = "THE ARCH",
	["x"] = -250,
	["z"] = 120,
	["yaw"] = 296,
	["pad"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 6,
		["box"] = nil,
		["box"] = {
			["hx"] = 18,
			["hz"] = 6.8
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "RockArch"
			}
		}
	}
}
local v73 = {
	["id"] = "beast",
	["kind"] = "Beast",
	["zone"] = "boneyard",
	["name"] = "THE OLD BEAST",
	["x"] = -330,
	["z"] = 330,
	["yaw"] = 315,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = 21.6,
		["box"] = {
			["hx"] = 12.9,
			["hz"] = 31.9
		}
	},
	["chests"] = {
		{
			["id"] = "lm:beast",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = 1.2,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "BeastSkull"
			},
			{
				["model"] = "BeastRibs",
				["lz"] = 26.8,
				["prefix"] = "Ribs"
			}
		}
	}
}
local v74 = {
	["id"] = "boothill",
	["kind"] = "Tomb",
	["zone"] = "boneyard",
	["name"] = "BOOT HILL",
	["x"] = -240,
	["z"] = 230,
	["yaw"] = 314,
	["pad"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 14,
		["blend"] = 10
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Tomb"
			}
		},
		["crosses"] = {
			{
				-9,
				-6,
				8,
				4
			},
			{
				-11.5,
				-1,
				-6,
				-3
			},
			{
				-9.5,
				4.5,
				14,
				6
			},
			{
				-6,
				9.5,
				3,
				-5
			},
			{
				6.5,
				9.5,
				-10,
				3
			},
			{
				10,
				4,
				6,
				-6
			},
			{
				11.5,
				-2,
				-4,
				5
			},
			{
				8.5,
				-8.5,
				18,
				-2
			},
			{
				-2.5,
				12,
				-12,
				7
			},
			{
				3,
				12.5,
				9,
				0
			}
		}
	}
}
local v75 = {
	["id"] = "grave",
	["kind"] = "OpenGrave",
	["zone"] = "boneyard",
	["name"] = "THE OPEN GRAVE",
	["x"] = -225,
	["z"] = 245,
	["yaw"] = 314,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 8,
		["blend"] = 6
	},
	["chests"] = {
		{
			["id"] = "cache:grave",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = -2,
			["lz"] = 0.6,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "OpenGrave",
				["mover"] = "mound"
			}
		}
	}
}
local v76 = {
	["id"] = "ranch",
	["kind"] = "RanchHouse",
	["zone"] = "ranch",
	["name"] = "THE RANCH HOUSE",
	["x"] = -20,
	["z"] = 405,
	["yaw"] = 357,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = -1.2,
		["lz"] = -3.15,
		["box"] = {
			["hx"] = 12.9,
			["hz"] = 11.2
		}
	},
	["chests"] = {
		{
			["id"] = "lm:ranch",
			["kind"] = "landmark",
			["lx"] = 6.6,
			["ly"] = 1,
			["lz"] = -10.4,
			["yaw"] = 90
		}
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "RanchHouse"
			}
		}
	}
}
local v77 = {
	["id"] = "barn",
	["kind"] = "Barn",
	["zone"] = "ranch",
	["name"] = "THE OLD BARN",
	["x"] = 70,
	["z"] = 430,
	["yaw"] = 9,
	["pad"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lz"] = -2,
		["box"] = {
			["hx"] = 16.1,
			["hz"] = 16.5
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "CollapsedBarn"
			}
		}
	}
}
local v78 = {
	["id"] = "windpump",
	["kind"] = "Windpump",
	["zone"] = "ranch",
	["name"] = "THE WINDPUMP",
	["x"] = -90,
	["z"] = 450,
	["yaw"] = 349,
	["pad"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 6,
		["box"] = nil,
		["lx"] = 1.15,
		["box"] = {
			["hx"] = 6.2,
			["hz"] = 7.9
		}
	},
	["dims"] = {
		["place"] = nil,
		["noStash"] = true,
		["place"] = {
			{
				["model"] = "Windpump"
			}
		}
	}
}
__set_list(v41, 17, {v58, v61, v63, v65, v39(v66, {
	{
		["kind"] = "door",
		["name"] = "portal",
		["lx"] = 0,
		["ly"] = 0,
		["lz"] = nil,
		["lz"] = v40.portal
	},
	{
		["kind"] = "door",
		["name"] = "set1",
		["lx"] = 0,
		["ly"] = 0,
		["lz"] = 22
	},
	{
		["kind"] = "door",
		["name"] = "set2",
		["lx"] = 0,
		["ly"] = 0,
		["lz"] = 34
	},
	{
		["kind"] = "room",
		["name"] = "chamber",
		["lx"] = 1.5,
		["ly"] = 0,
		["lz"] = 47.5,
		["w"] = 8,
		["d"] = 5
	},
	{
		["kind"] = "room",
		["name"] = "opener",
		["lx"] = -2.6,
		["ly"] = 0,
		["lz"] = 48.4
	},
	{
		["kind"] = "door",
		["name"] = "set3",
		["lx"] = 17,
		["ly"] = 0,
		["lz"] = nil,
		["yaw"] = 90,
		["lz"] = v40.adit
	},
	{
		["kind"] = "door",
		["name"] = "set4",
		["lx"] = 28,
		["ly"] = 0,
		["lz"] = nil,
		["yaw"] = 90,
		["lz"] = v40.adit
	},
	{
		["kind"] = "door",
		["name"] = "exit",
		["lx"] = nil,
		["ly"] = 0,
		["lz"] = nil,
		["yaw"] = 90,
		["lx"] = v40.exit,
		["lz"] = v40.adit
	}
}), v39(v68), v39(v69), v39(v70), v39(v71, {
	{
		["kind"] = "room",
		["name"] = "opener",
		["lx"] = 0,
		["ly"] = 26,
		["lz"] = 19.4,
		["yaw"] = 180
	}
}), v39(v72), v39(v73), v39(v74), v39(v75, {
	{
		["kind"] = "room",
		["name"] = "opener",
		["lx"] = 0,
		["ly"] = 0,
		["lz"] = -6.6
	}
}), v39(v76), v39(v77), (v39(v78))})
local v79 = {
	["id"] = "corrals",
	["kind"] = "Corrals",
	["zone"] = "ranch",
	["name"] = "THE CORRALS",
	["x"] = 30,
	["z"] = 380,
	["yaw"] = 0,
	["pad"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["box"] = {
			["hx"] = 19.5,
			["hz"] = 19.5
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "FenceRun",
				["lx"] = -10.75,
				["lz"] = -19
			},
			{
				["model"] = "FenceRun",
				["lx"] = 10.75,
				["lz"] = -19
			},
			{
				["model"] = "FenceRun",
				["lx"] = -10.75,
				["lz"] = 19
			},
			{
				["model"] = "FenceRun",
				["lx"] = 10.75,
				["lz"] = 19
			},
			{
				["model"] = "FenceRun",
				["lx"] = -19,
				["lz"] = -10.75,
				["yaw"] = 90
			},
			{
				["model"] = "FenceRun",
				["lx"] = -19,
				["lz"] = 10.75,
				["yaw"] = 90
			},
			{
				["model"] = "FenceRun",
				["lx"] = 19,
				["lz"] = -10.75,
				["yaw"] = 90
			},
			{
				["model"] = "FenceRun",
				["lx"] = 19,
				["lz"] = 10.75,
				["yaw"] = 90
			}
		}
	}
}
local v80 = v39(v79)
local v81 = {
	["id"] = "cans",
	["kind"] = "TinCans",
	["zone"] = "ranch",
	["name"] = "THE TIN CANS",
	["x"] = -22,
	["z"] = 376,
	["yaw"] = 270,
	["model"] = false,
	["why"] = "DECISIONS \194\1672: the easter eggs\' sets are parts this round (Sets/Dustwater/Eggs), no new mesh uploads",
	["pad"] = nil,
	["chests"] = nil,
	["fit"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 6,
		["box"] = nil,
		["lz"] = 1.1,
		["box"] = {
			["hx"] = 7.4,
			["hz"] = 7.4
		}
	},
	["chests"] = {
		{
			["id"] = "cache:cans",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = -1.8,
			["lz"] = 4.4,
			["yaw"] = 0,
			["sealed"] = "egg:cans"
		}
	},
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "opener",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -2.2
		},
		{
			["kind"] = "room",
			["name"] = "shooter",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -9.5
		}
	}
}
local v82 = {
	["id"] = "mission",
	["kind"] = "Mission",
	["zone"] = "oasis",
	["name"] = "THE MISSION",
	["x"] = 250,
	["z"] = 250,
	["yaw"] = 45,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = 0.95,
		["box"] = {
			["hx"] = 16.1,
			["hz"] = 15.3
		}
	},
	["chests"] = {
		{
			["id"] = "lm:mission",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -3.5,
			["yaw"] = 0
		},
		{
			["id"] = "cache:mission:stash",
			["kind"] = "cache",
			["lx"] = -5.5,
			["ly"] = 0,
			["lz"] = 6.2,
			["yaw"] = 0,
			["kit"] = "StashBarrel"
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Mission"
			}
		}
	}
}
local v83 = v39(v82)
local v84 = {
	["id"] = "survey",
	["kind"] = "SurveyCamp",
	["zone"] = "dunes",
	["name"] = "THE SURVEY CAMP",
	["x"] = 300,
	["z"] = -330,
	["yaw"] = 138,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = 0.55,
		["box"] = {
			["hx"] = 9.6,
			["hz"] = 10
		}
	},
	["chests"] = {
		{
			["id"] = "lm:survey",
			["kind"] = "landmark",
			["lx"] = 1.5,
			["ly"] = 0,
			["lz"] = -2.5,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "SurveyCamp"
			}
		}
	}
}
local v85 = v39(v84)
local v86 = {
	["id"] = "stagecoach",
	["kind"] = "Stagecoach",
	["zone"] = "dunes",
	["name"] = "THE STAGECOACH",
	["x"] = 390,
	["z"] = -230,
	["yaw"] = 120,
	["pad"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1.5,
		["blend"] = 8,
		["box"] = nil,
		["lx"] = 1.9,
		["lz"] = 3.5,
		["box"] = {
			["hx"] = 7.9,
			["hz"] = 7.5
		}
	},
	["chests"] = {
		{
			["id"] = "cache:stagecoach",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -0.15,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Stagecoach",
				["mover"] = "door"
			}
		}
	}
}
local v87 = v39(v86)
local v88 = {
	["id"] = "butte",
	["kind"] = "Butte",
	["zone"] = "flats",
	["name"] = "LONE BUTTE",
	["x"] = 120,
	["z"] = -380,
	["yaw"] = 162,
	["y"] = 12,
	["model"] = false,
	["why"] = "\194\1675.5: the butte is terrain (M4); its crack and chamber are carves, its rocks loose props",
	["pad"] = nil,
	["carves"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["fit"] = nil,
	["pad"] = {
		["flat"] = 4.8,
		["blend"] = 6,
		["lz"] = -27.5
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = 3.5,
			["lz"] = -16,
			["sx"] = 4.5,
			["sy"] = 7,
			["sz"] = 22,
			["open"] = true
		},
		{
			["lx"] = 0,
			["ly"] = 4,
			["lz"] = 0,
			["sx"] = 10,
			["sy"] = 8,
			["sz"] = 10
		}
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 3.5,
			["lz"] = -14,
			["sx"] = 4.5,
			["sy"] = 7,
			["sz"] = 18
		},
		{
			["lx"] = 0,
			["ly"] = 4,
			["lz"] = 0,
			["sx"] = 10,
			["sy"] = 8,
			["sz"] = 10
		}
	},
	["chests"] = {
		{
			["id"] = "cache:butte",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = 1.6,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["rocks"] = {
			{
				-2.9,
				-26.2,
				25,
				2.1
			},
			{
				3.1,
				-27.6,
				-40,
				1.8
			},
			{
				2.4,
				-24.8,
				70,
				1.2
			}
		},
		["roost"] = { 0, 6.5, -12 }
	},
	["fit"] = {
		{
			["kind"] = "room",
			["name"] = "chamber",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -2.2
		}
	}
}
local v89 = {
	["id"] = "pyramid",
	["kind"] = "Pyramid",
	["zone"] = "flats",
	["name"] = "THE KING\'S STAIR",
	["x"] = -105,
	["z"] = -435,
	["yaw"] = 180,
	["y"] = 18,
	["pad"] = nil,
	["footprint"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["seal"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 18,
		["box"] = nil,
		["box"] = {
			["hx"] = 45,
			["hz"] = 45
		}
	},
	["footprint"] = {
		["x0"] = -46,
		["x1"] = 45.5,
		["z0"] = -45.5,
		["z1"] = 45.5
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 6,
			["lz"] = 0,
			["sx"] = 24,
			["sy"] = 12,
			["sz"] = 24
		},
		{
			["lx"] = 0,
			["ly"] = 4,
			["lz"] = -26.5,
			["sx"] = 6,
			["sy"] = 8,
			["sz"] = 29
		},
		{
			["lx"] = 26.5,
			["ly"] = 4,
			["lz"] = 0,
			["sx"] = 29,
			["sy"] = 8,
			["sz"] = 6
		},
		{
			["lx"] = 0,
			["ly"] = 6,
			["lz"] = 18.5,
			["sx"] = 12,
			["sy"] = 12,
			["sz"] = 13
		}
	},
	["chests"] = {
		{
			["id"] = "lm:pyramid",
			["kind"] = "landmark",
			["lx"] = -10,
			["ly"] = 0,
			["lz"] = 9.3,
			["yaw"] = -90
		},
		{
			["id"] = "cache:pyramid",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = 18.5,
			["yaw"] = 0,
			["sealed"] = "pyramid:seal"
		},
		{
			["id"] = "cache:capstone",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 52,
			["lz"] = 1,
			["yaw"] = 0,
			["climb"] = true
		}
	},
	["seal"] = {
		["atS"] = 240,
		["warnS"] = 15
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Pyramid",
				["mover"] = "seal"
			}
		}
	}
}
local v90 = v39(v89)
local v91 = {
	["id"] = "sphinx",
	["kind"] = "Sphinx",
	["zone"] = "flats",
	["name"] = "THE SAND LION",
	["x"] = -25,
	["z"] = -350,
	["yaw"] = 160,
	["y"] = 12,
	["pad"] = nil,
	["footprint"] = nil,
	["caves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 12,
		["box"] = nil,
		["lx"] = -2,
		["box"] = {
			["hx"] = 14.5,
			["hz"] = 33
		}
	},
	["footprint"] = {
		["x0"] = -15,
		["x1"] = 10.5,
		["z0"] = -31.5,
		["z1"] = 49.5
	},
	["caves"] = {
		{
			["lx"] = 0,
			["ly"] = 3.8,
			["lz"] = -7.5,
			["sx"] = 9,
			["sy"] = 7.6,
			["sz"] = 7.8
		}
	},
	["chests"] = {
		{
			["id"] = "lm:sphinx",
			["kind"] = "landmark",
			["lx"] = 0,
			["ly"] = 13,
			["lz"] = 3,
			["yaw"] = 180
		},
		{
			["id"] = "cache:sphinx",
			["kind"] = "cache",
			["lx"] = 0,
			["ly"] = 0,
			["lz"] = -7.8,
			["yaw"] = 0
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "Sphinx",
				["mover"] = "door"
			},
			{
				["model"] = "SphinxScaffold",
				["lx"] = -12,
				["lz"] = 0,
				["prefix"] = "Stair"
			}
		}
	}
}
local v92 = v39(v91)
local v93 = {
	["id"] = "dig",
	["kind"] = "Dig",
	["zone"] = "flats",
	["name"] = "THE DIG",
	["x"] = 40,
	["z"] = -332,
	["yaw"] = 0,
	["y"] = 12,
	["pad"] = nil,
	["carves"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["paint"] = "Ground",
		["box"] = {
			["hx"] = 29,
			["hz"] = 21
		}
	},
	["carves"] = {
		{
			["lx"] = 0,
			["ly"] = -2,
			["lz"] = 0,
			["sx"] = 44,
			["sy"] = 4,
			["sz"] = 28,
			["open"] = true
		}
	},
	["chests"] = {
		{
			["id"] = "lm:dig",
			["kind"] = "landmark",
			["lx"] = -17,
			["ly"] = -4,
			["lz"] = -10,
			["yaw"] = 180
		}
	}
}
local v94 = {
	["place"] = {
		{
			["model"] = "DigGrid",
			["ly"] = -4
		},
		{
			["model"] = "ColossalHead",
			["ly"] = -4,
			["lz"] = -8.5,
			["yaw"] = 90
		},
		{
			["model"] = "GinPole"
		},
		{
			["model"] = "TrackRun",
			["lx"] = 26.5,
			["lz"] = -2,
			["scale"] = 0.5,
			["decor"] = nil,
			["decor"] = { "Track" }
		},
		{
			["model"] = "OreCart",
			["lx"] = 26.5,
			["lz"] = 2
		}
	}
}
v93.dims = v94
local v95 = {
	["id"] = "digcamp",
	["kind"] = "DigCamp",
	["zone"] = "flats",
	["name"] = "THE EXPEDITION",
	["x"] = 45,
	["z"] = -385,
	["yaw"] = 0,
	["y"] = 16,
	["pad"] = nil,
	["footprint"] = nil,
	["chests"] = nil,
	["dims"] = nil,
	["pad"] = {
		["flat"] = 1,
		["blend"] = 8,
		["box"] = nil,
		["box"] = {
			["hx"] = 20,
			["hz"] = 18
		}
	},
	["footprint"] = {
		["x0"] = -18.5,
		["x1"] = 22.5,
		["z0"] = -18.5,
		["z1"] = 16.5
	},
	["chests"] = {
		{
			["id"] = "cache:dig",
			["kind"] = "cache",
			["lx"] = 14,
			["ly"] = -2,
			["lz"] = -12.6,
			["yaw"] = 180
		}
	},
	["dims"] = {
		["place"] = {
			{
				["model"] = "ExpeditionTent",
				["lx"] = -9,
				["lz"] = -6,
				["yaw"] = 90,
				["prefix"] = "TentA"
			},
			{
				["model"] = "ExpeditionTent",
				["lx"] = 7,
				["lz"] = 8,
				["yaw"] = 0,
				["prefix"] = "TentB"
			},
			{
				["model"] = "MarkedPit",
				["lx"] = 14,
				["lz"] = -12,
				["yaw"] = 180,
				["mover"] = "mound"
			},
			{
				["model"] = "Wagon",
				["lx"] = -10,
				["lz"] = 11,
				["yaw"] = 70
			},
			{
				["model"] = "CrateStack",
				["lx"] = -15,
				["lz"] = -15
			},
			{
				["model"] = "CrateStack",
				["lx"] = 2,
				["lz"] = -15,
				["yaw"] = 90
			}
		}
	}
}
__set_list(v41, 33, {v80, v81, v83, v85, v87, v88, v90, v92, v39(v93), (v39(v95, {
	{
		["kind"] = "room",
		["name"] = "opener",
		["lx"] = 14,
		["ly"] = 0,
		["lz"] = -5.4,
		["yaw"] = 180
	}
}))})
return v41