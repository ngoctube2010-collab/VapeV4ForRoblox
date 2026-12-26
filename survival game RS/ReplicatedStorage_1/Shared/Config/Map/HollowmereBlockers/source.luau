local v1 = {
	["cornucopia"] = {
		["spacing"] = 34,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Hedge",
				["weight"] = 0.5
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.25
			},
			{
				["kind"] = "Barricade",
				["weight"] = 0.25
			}
		}
	},
	["brookway"] = {
		["spacing"] = 30,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Hedge",
				["weight"] = 0.45
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.25
			},
			{
				["kind"] = "Thicket",
				["weight"] = 0.3
			}
		}
	},
	["goldfields"] = {
		["spacing"] = 36,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "HayWall",
				["weight"] = 0.5
			},
			{
				["kind"] = "Hedge",
				["weight"] = 0.5
			}
		}
	},
	["outpost"] = {
		["spacing"] = 34,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Barricade",
				["weight"] = 0.6
			},
			{
				["kind"] = "RuinWall",
				["weight"] = 0.4
			}
		}
	},
	["lake"] = {
		["spacing"] = 36,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Hedge",
				["weight"] = 0.4
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.4
			},
			{
				["kind"] = "Thicket",
				["weight"] = 0.2
			}
		}
	},
	["ruins"] = {
		["spacing"] = 38,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RuinWall",
				["weight"] = 0.7
			},
			{
				["kind"] = "Hedge",
				["weight"] = 0.3
			}
		}
	},
	["fenmarsh"] = {
		["spacing"] = 44,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Thicket",
				["weight"] = 0.6
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.4
			}
		}
	},
	["greyrock"] = {
		["spacing"] = 58,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 1
			}
		}
	},
	["pinewood"] = {
		["spacing"] = 75,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Thicket",
				["weight"] = 0.5
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.5
			}
		}
	},
	["falls"] = {
		["spacing"] = 70,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 1
			}
		}
	}
}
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
	["kinds"] = {
		["Hedge"] = {
			["shape"] = "box",
			["l"] = 16,
			["t"] = 3.6,
			["h"] = 6.5,
			["sink"] = 0.3
		},
		["Barricade"] = {
			["shape"] = "box",
			["l"] = 10,
			["t"] = 3.2,
			["h"] = 7,
			["sink"] = 0.5
		},
		["RuinWall"] = {
			["shape"] = "box",
			["l"] = 14,
			["t"] = 1.8,
			["h"] = 7,
			["sink"] = 0.4
		},
		["HayWall"] = {
			["shape"] = "box",
			["l"] = 11,
			["t"] = 2.6,
			["h"] = 6.6,
			["sink"] = 0.2
		},
		["RockStack"] = {
			["shape"] = "round",
			["r"] = 5,
			["h"] = 8,
			["sink"] = 1
		},
		["Thicket"] = {
			["shape"] = "round",
			["r"] = 4.5,
			["h"] = 10,
			["sink"] = 0.3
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
	},
	["fixed"] = {
		{
			["kind"] = "Barricade",
			["x"] = 123.05,
			["z"] = 50.6,
			["yaw"] = 68
		},
		{
			["kind"] = "Barricade",
			["x"] = 50.6,
			["z"] = 123.05,
			["yaw"] = 22
		},
		{
			["kind"] = "Barricade",
			["x"] = -50.6,
			["z"] = 123.05,
			["yaw"] = 338
		},
		{
			["kind"] = "Barricade",
			["x"] = -123.05,
			["z"] = 50.6,
			["yaw"] = 292
		},
		{
			["kind"] = "Barricade",
			["x"] = -123.05,
			["z"] = -50.6,
			["yaw"] = 248
		},
		{
			["kind"] = "Barricade",
			["x"] = -50.6,
			["z"] = -123.05,
			["yaw"] = 202
		},
		{
			["kind"] = "Barricade",
			["x"] = 50.6,
			["z"] = -123.05,
			["yaw"] = 158
		},
		{
			["kind"] = "Barricade",
			["x"] = 123.05,
			["z"] = -50.6,
			["yaw"] = 112
		},
		{
			["kind"] = "Hedge",
			["x"] = 147.2,
			["z"] = 89.7,
			["yaw"] = 59
		},
		{
			["kind"] = "Hedge",
			["x"] = -89.7,
			["z"] = 147.2,
			["yaw"] = 329
		},
		{
			["kind"] = "Hedge",
			["x"] = -147.2,
			["z"] = -89.7,
			["yaw"] = 239
		},
		{
			["kind"] = "Hedge",
			["x"] = 89.7,
			["z"] = -147.2,
			["yaw"] = 149
		},
		{
			["kind"] = "RockStack",
			["x"] = 89.7,
			["z"] = 147.2,
			["yaw"] = 31
		},
		{
			["kind"] = "RockStack",
			["x"] = -147.2,
			["z"] = 89.7,
			["yaw"] = 301
		},
		{
			["kind"] = "RockStack",
			["x"] = -89.7,
			["z"] = -147.2,
			["yaw"] = 211
		},
		{
			["kind"] = "RockStack",
			["x"] = 147.2,
			["z"] = -89.7,
			["yaw"] = 121
		}
	},
	["zones"] = v1,
	["climb"] = {
		["draws"] = 20000,
		["topUpStep"] = 2,
		["spacing"] = 69,
		["pathFrom"] = 9,
		["pathTo"] = 18,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "pinewood",
				["count"] = 3
			},
			{
				["zone"] = "ruins",
				["count"] = 3
			},
			{
				["zone"] = "lake",
				["count"] = 2
			},
			{
				["zone"] = "goldfields",
				["count"] = 2
			},
			{
				["zone"] = "brookway",
				["count"] = 2
			},
			{
				["zone"] = "fenmarsh",
				["count"] = 2
			},
			{
				["zone"] = "greyrock",
				["count"] = 1
			},
			{
				["zone"] = "falls",
				["count"] = 1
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
				["zone"] = "pinewood",
				["count"] = 2
			},
			{
				["zone"] = "goldfields",
				["count"] = 3
			},
			{
				["zone"] = "greyrock",
				["count"] = 3
			},
			{
				["zone"] = "ruins",
				["count"] = 1
			},
			{
				["zone"] = "outpost",
				["count"] = 3
			},
			{
				["zone"] = "fenmarsh",
				["count"] = 1
			},
			{
				["zone"] = "falls",
				["count"] = 2
			},
			{
				["zone"] = "lake",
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
				["zone"] = "pinewood",
				["count"] = 3
			},
			{
				["zone"] = "ruins",
				["count"] = 3
			},
			{
				["zone"] = "lake",
				["count"] = 3
			},
			{
				["zone"] = "goldfields",
				["count"] = 3
			},
			{
				["zone"] = "brookway",
				["count"] = 3
			},
			{
				["zone"] = "fenmarsh",
				["count"] = 3
			},
			{
				["zone"] = "greyrock",
				["count"] = 2
			},
			{
				["zone"] = "falls",
				["count"] = 2
			},
			{
				["zone"] = "outpost",
				["count"] = 2
			},
			{
				["zone"] = "cornucopia",
				["count"] = 4
			}
		}
	},
	["scatter"] = {
		["draws"] = 39675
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
	["exclude"] = {
		{
			["x"] = 100.5,
			["z"] = -27.8,
			["r"] = 3
		}
	}
}