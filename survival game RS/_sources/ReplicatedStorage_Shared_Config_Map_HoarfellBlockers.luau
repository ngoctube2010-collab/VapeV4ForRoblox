require("./HollowmereBlockers")
local v1 = {}
local v2 = {
	["RockStack"] = {
		["shape"] = "round",
		["r"] = 5,
		["h"] = 8,
		["sink"] = 1
	},
	["ClimbOak"] = {
		["shape"] = "round",
		["r"] = 3,
		["clearR"] = 9.5,
		["h"] = 23,
		["sink"] = 0.3
	},
	["HideBush"] = {
		["shape"] = "round",
		["r"] = 3.5,
		["h"] = 5.8,
		["sink"] = 0.3
	}
}
for v3 = 0, 7 do
	local v4 = v3 * 45 + 22.5
	local v5 = math.rad(v4)
	local v6 = math.cos(v5) * 133.4
	local v7 = math.sin(v5) * 133.4
	local v8 = {
		["kind"] = "RockStack",
		["x"] = nil,
		["z"] = nil,
		["yaw"] = nil
	}
	local v9 = v6 * 10 + 0.5
	v8.x = math.floor(v9) / 10
	local v10 = v7 * 10 + 0.5
	v8.z = math.floor(v10) / 10
	local v11 = math.atan2(v6, v7)
	local v12 = math.deg(v11) + 0.5
	v8.yaw = math.floor(v12) % 360
	table.insert(v1, v8)
	local v13 = v3 * 45 + 22.5 + (v3 % 2 == 0 and 9 or -9)
	local v14 = math.rad(v13)
	local v15 = math.cos(v14) * 172.5
	local v16 = math.sin(v14) * 172.5
	local v17 = {
		["kind"] = "RockStack",
		["x"] = nil,
		["z"] = nil,
		["yaw"] = nil
	}
	local v18 = v15 * 10 + 0.5
	v17.x = math.floor(v18) / 10
	local v19 = v16 * 10 + 0.5
	v17.z = math.floor(v19) / 10
	local v20 = math.atan2(v15, v16)
	local v21 = math.deg(v20) + 0.5
	v17.yaw = math.floor(v21) % 360
	table.insert(v1, v17)
end
return {
	["kinds"] = nil,
	["fixed"] = nil,
	["zones"] = nil,
	["climb"] = nil,
	["grove"] = nil,
	["hide"] = nil,
	["scatter"] = nil,
	["clear"] = nil,
	["exclude"] = nil,
	["leavesHalf"] = 7.5,
	["hideRadius"] = 3.2,
	["kinds"] = v2,
	["fixed"] = v1,
	["zones"] = {
		["basin"] = {
			["spacing"] = 24,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["runs"] = {
			["spacing"] = 40,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["teeth"] = {
			["spacing"] = 48,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["array"] = {
			["spacing"] = 44,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["kestrel"] = {
			["spacing"] = 32,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["glass"] = {
			["spacing"] = 26,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["drifts"] = {
			["spacing"] = 32,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["pinewall"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		},
		["deepwood"] = {
			["spacing"] = 50,
			["weights"] = nil,
			["weights"] = {
				{
					["kind"] = "RockStack",
					["weight"] = 1
				}
			}
		}
	},
	["climb"] = {
		["draws"] = 20000,
		["topUpStep"] = 2,
		["spacing"] = 69,
		["pathFrom"] = 9,
		["pathTo"] = 18,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "runs",
				["count"] = 2
			},
			{
				["zone"] = "teeth",
				["count"] = 2
			},
			{
				["zone"] = "array",
				["count"] = 2
			},
			{
				["zone"] = "pinewall",
				["count"] = 2
			},
			{
				["zone"] = "kestrel",
				["count"] = 2
			},
			{
				["zone"] = "deepwood",
				["count"] = 2
			},
			{
				["zone"] = "glass",
				["count"] = 2
			},
			{
				["zone"] = "drifts",
				["count"] = 2
			}
		}
	},
	["grove"] = {
		["draws"] = 6000,
		["topUpStep"] = 4,
		["spacing"] = 85,
		["pathFrom"] = 13,
		["pathTo"] = nil,
		["faceWithin"] = 60,
		["edge"] = 440,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "pinewall",
				["count"] = 4
			},
			{
				["zone"] = "deepwood",
				["count"] = 4
			},
			{
				["zone"] = "drifts",
				["count"] = 1
			},
			{
				["zone"] = "glass",
				["count"] = 1
			},
			{
				["zone"] = "teeth",
				["count"] = 2
			},
			{
				["zone"] = "runs",
				["count"] = 2
			},
			{
				["zone"] = "array",
				["count"] = 1
			},
			{
				["zone"] = "kestrel",
				["count"] = 1
			}
		}
	},
	["hide"] = {
		["draws"] = 20000,
		["topUpStep"] = 2,
		["spacing"] = 46,
		["pathFrom"] = 11,
		["pathTo"] = 15,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "runs",
				["count"] = 3
			},
			{
				["zone"] = "teeth",
				["count"] = 3
			},
			{
				["zone"] = "array",
				["count"] = 3
			},
			{
				["zone"] = "pinewall",
				["count"] = 3
			},
			{
				["zone"] = "kestrel",
				["count"] = 3
			},
			{
				["zone"] = "deepwood",
				["count"] = 3
			},
			{
				["zone"] = "glass",
				["count"] = 3
			},
			{
				["zone"] = "drifts",
				["count"] = 3
			}
		}
	},
	["scatter"] = {
		["draws"] = 40000
	},
	["clear"] = {
		["edge"] = 483,
		["minR"] = 104,
		["landmark"] = 4,
		["chest"] = 9,
		["maxRise"] = 3,
		["grow"] = 1.5,
		["fromFixed"] = 30,
		["crossRole"] = 12,
		["hideFromBlocker"] = 10
	},
	["exclude"] = {}
}