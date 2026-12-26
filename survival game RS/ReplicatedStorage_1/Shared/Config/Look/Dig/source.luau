local v1 = {
	["window"] = 0.6,
	["range"] = 200,
	["dust"] = "#EBDFCA",
	["breakS"] = 0.12,
	["sit"] = 0.06,
	["rise"] = nil,
	["punch"] = nil,
	["sounds"] = nil,
	["skirtR"] = 2.6,
	["shedAt"] = nil,
	["rise"] = table.freeze({
		["breakS"] = 0.07,
		["riseS"] = 0.3,
		["settleS"] = 0.34,
		["landAt"] = 0.42,
		["over"] = 0.7,
		["hop"] = 0.12,
		["shake"] = 0.08,
		["pitch"] = 7,
		["roll"] = 4.5,
		["wobbleS"] = 0.42,
		["decayS"] = 0.22,
		["plainS"] = 0.45
	}),
	["punch"] = table.freeze({
		["near"] = 20,
		["dig"] = nil,
		["land"] = nil,
		["dig"] = { 1.4, 0, 0.7 },
		["land"] = { 0.6, 0, 0 }
	}),
	["sounds"] = table.freeze({
		["land"] = "MapDigLand"
	}),
	["shedAt"] = { 0.12, 0.2, 0.29 },
	["billow"] = table.freeze({
		["tex"] = "puffToonSheet",
		["n"] = nil,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 70,
		["size"] = nil,
		["alpha"] = nil,
		["tone"] = nil,
		["drag"] = 3.5,
		["accel"] = 2.5,
		["spin"] = 50,
		["n"] = {
			6,
			5,
			3,
			3
		},
		["life"] = { 1.3, 1.7 },
		["speed"] = { 7, 13 },
		["size"] = {
			{ 0, 3, 0.6 },
			{ 0.05, 6.4, 1 },
			{ 0.5, 8.6, 1.2 },
			{ 1, 8.6 }
		},
		["alpha"] = {
			{ 0, 0.3 },
			{ 0.03, 0.04 },
			{ 0.3, 0.18 },
			{ 0.5, 1 },
			{ 1, 1 }
		},
		["tone"] = {
			{ 0, 0.32 },
			{ 0.3, 0.18 },
			{ 1, 0 }
		}
	}),
	["billowNear"] = table.freeze({
		["within"] = 10,
		["alpha"] = nil,
		["alpha"] = {
			{ 0, 0.6 },
			{ 0.03, 0.45 },
			{ 0.3, 0.55 },
			{ 0.5, 1 },
			{ 1, 1 }
		}
	}),
	["clods"] = table.freeze({
		["tex"] = "rockSheet",
		["variant"] = true,
		["n"] = nil,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 40,
		["size"] = nil,
		["alpha"] = nil,
		["tone"] = nil,
		["accel"] = -85,
		["drag"] = 0.6,
		["spin"] = 260,
		["z"] = 0.5,
		["n"] = {
			12,
			9,
			5,
			0
		},
		["life"] = { 0.75, 1.05 },
		["speed"] = { 18, 30 },
		["size"] = {
			{ 0, 0.4, 0.12 },
			{ 0.08, 0.78, 0.22 },
			{ 1, 0.62, 0.18 }
		},
		["alpha"] = {
			{ 0, 0 },
			{ 0.78, 0 },
			{ 1, 1 }
		},
		["tone"] = {
			{ 0, -0.05 },
			{ 1, -0.3 }
		}
	}),
	["crack"] = table.freeze({
		["tex"] = "crackGround",
		["n"] = nil,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 0,
		["size"] = nil,
		["alpha"] = nil,
		["tone"] = nil,
		["orient"] = "VelocityPerpendicular",
		["z"] = -1,
		["n"] = {
			1,
			1,
			1,
			0
		},
		["life"] = { 1.2, 1.2 },
		["speed"] = { 0.01, 0.01 },
		["size"] = {
			{ 0, 3.2 },
			{ 0.06, 7.6 },
			{ 1, 8.2 }
		},
		["alpha"] = {
			{ 0, 0.5 },
			{ 0.04, 0.3 },
			{ 0.55, 0.4 },
			{ 1, 1 }
		},
		["tone"] = {
			{ 0, -0.4 },
			{ 1, -0.3 }
		}
	}),
	["crackLift"] = 0.07,
	["skirt"] = table.freeze({
		["tex"] = "dustSoft",
		["n"] = nil,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 10,
		["size"] = nil,
		["alpha"] = nil,
		["tone"] = nil,
		["drag"] = 4.5,
		["accel"] = 1.5,
		["spin"] = 30,
		["n"] = {
			8,
			7,
			4,
			0
		},
		["life"] = { 0.9, 1.3 },
		["speed"] = { 12, 19 },
		["size"] = {
			{ 0, 1.6, 0.4 },
			{ 0.12, 3.4, 0.6 },
			{ 1, 5.4, 0.8 }
		},
		["alpha"] = {
			{ 0, 1 },
			{ 0.06, 0.2 },
			{ 0.5, 0.5 },
			{ 1, 1 }
		},
		["tone"] = {
			{ 0, 0.6 },
			{ 0.4, 0.4 },
			{ 1, 0.2 }
		}
	}),
	["skirtDelayS"] = 0.033,
	["land"] = table.freeze({
		["n"] = {
			5,
			4,
			2,
			0
		},
		["speed"] = { 6, 10 }
	}),
	["spill"] = table.freeze({
		["tex"] = "rockSheet",
		["variant"] = true,
		["n"] = nil,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 70,
		["size"] = nil,
		["alpha"] = nil,
		["tone"] = nil,
		["accel"] = -75,
		["spin"] = 300,
		["n"] = {
			3,
			3,
			1,
			0
		},
		["life"] = { 0.45, 0.7 },
		["speed"] = { 2, 6 },
		["size"] = {
			{ 0, 0.35, 0.1 },
			{ 0.1, 0.6, 0.15 },
			{ 1, 0.5, 0.1 }
		},
		["alpha"] = {
			{ 0, 0 },
			{ 0.8, 0 },
			{ 1, 1 }
		},
		["tone"] = {
			{ 0, -0.1 },
			{ 1, -0.3 }
		}
	}),
	["sift"] = table.freeze({
		["tex"] = "dustSoft",
		["n"] = nil,
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 80,
		["size"] = nil,
		["alpha"] = nil,
		["tone"] = nil,
		["accel"] = -9,
		["drag"] = 1.5,
		["spin"] = 40,
		["n"] = {
			2,
			2,
			1,
			0
		},
		["life"] = { 0.6, 0.9 },
		["speed"] = { 1, 3 },
		["size"] = {
			{ 0, 1.2, 0.3 },
			{ 0.2, 2.3, 0.4 },
			{ 1, 3.2, 0.5 }
		},
		["alpha"] = {
			{ 0, 1 },
			{ 0.1, 0.3 },
			{ 0.6, 0.6 },
			{ 1, 1 }
		},
		["tone"] = {
			{ 0, 0.5 },
			{ 1, 0.25 }
		}
	}),
	["crater"] = table.freeze({
		["discs"] = nil,
		["thick"] = 0.16,
		["up"] = 0.04,
		["dark"] = 0.45,
		["lift"] = 0.12,
		["crack"] = nil,
		["ridges"] = nil,
		["discs"] = {
			{ 0, 5.4 },
			{ -1.4, 4.2 },
			{ 1.4, 4.2 }
		},
		["crack"] = {
			["size"] = 7.6,
			["alpha"] = 0.3,
			["dark"] = 0.6
		},
		["ridges"] = {
			{
				-3.05,
				0.15,
				2.8,
				0.5,
				1.2,
				90
			},
			{
				3,
				-0.05,
				2.5,
				0.55,
				1.1,
				96
			},
			{
				0.3,
				2.25,
				3.8,
				0.45,
				1.1,
				4
			},
			{
				-2.5,
				1.95,
				1.5,
				0.38,
				0.9,
				42
			},
			{
				2.65,
				-1.7,
				1.2,
				0.32,
				0.8,
				-32
			},
			{
				-2.7,
				-1.6,
				1.1,
				0.3,
				0.8,
				28
			}
		}
	})
}
return table.freeze(v1)