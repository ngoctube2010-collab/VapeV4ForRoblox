local v1 = {
	["High"] = {
		["shells"] = 4,
		["blots"] = 18,
		["core"] = 1,
		["drips"] = 10,
		["splat"] = 2,
		["streaks"] = 10,
		["trail"] = true
	},
	["Mid"] = {
		["shells"] = 4,
		["blots"] = 16,
		["core"] = 1,
		["drips"] = 8,
		["splat"] = 2,
		["streaks"] = 8,
		["trail"] = true
	},
	["Low"] = {
		["shells"] = 2,
		["blots"] = 12,
		["core"] = 1,
		["drips"] = 5,
		["splat"] = 1,
		["streaks"] = 5,
		["trail"] = true
	},
	["Potato"] = {
		["shells"] = 1,
		["blots"] = 10,
		["core"] = 1,
		["drips"] = 0,
		["splat"] = 0,
		["streaks"] = 0,
		["trail"] = false
	}
}
for _, v2 in v1 do
	table.freeze(v2)
end
local v3 = table.freeze
local v4 = {
	["delayS"] = 0.45,
	["riseS"] = 2.7,
	["height"] = 200,
	["ease"] = 2.4,
	["lean"] = 0.08,
	["lateS"] = 2,
	["from"] = 1.2,
	["shell"] = nil,
	["ribbon"] = nil,
	["trail"] = nil,
	["burst"] = nil,
	["splat"] = nil,
	["streaks"] = nil,
	["core"] = nil,
	["drips"] = nil,
	["tiers"] = nil,
	["boom"] = nil,
	["shell"] = table.freeze({
		["size"] = 0.9,
		["colour"] = "#0B0A0F"
	}),
	["ribbon"] = table.freeze({
		["width"] = 0.8,
		["grow"] = 3.5,
		["lifeS"] = 3.6,
		["colour"] = "#1C1922",
		["alpha"] = nil,
		["alpha"] = table.freeze({
			["from"] = 0.2,
			["mid"] = 0.45,
			["to"] = 1
		})
	}),
	["trail"] = table.freeze({
		["rate"] = 70,
		["lifeS"] = nil,
		["size"] = nil,
		["colours"] = nil,
		["alphaKeys"] = nil,
		["texture"] = "dustCloud",
		["spread"] = 10,
		["lifeS"] = table.freeze({
			["min"] = 0.8,
			["max"] = 1.4
		}),
		["size"] = table.freeze({
			["from"] = 1.2,
			["to"] = 4
		}),
		["colours"] = table.freeze({ "#16131C", "#2B2733" }),
		["alphaKeys"] = table.freeze({
			{ 0, 0.7 },
			{ 0.15, 0.3 },
			{ 1, 1 }
		})
	}),
	["burst"] = table.freeze({
		["colours"] = nil,
		["size"] = nil,
		["birth"] = 0.35,
		["openAt"] = 0.05,
		["lifeS"] = nil,
		["speed"] = nil,
		["drag"] = 4,
		["sink"] = 3,
		["alpha"] = nil,
		["rotSpeed"] = 18,
		["texture"] = "dustCloud",
		["colours"] = table.freeze({ "#050407", "#0D0A12", "#18121F" }),
		["size"] = table.freeze({
			["from"] = 20,
			["to"] = 28
		}),
		["lifeS"] = table.freeze({
			["min"] = 4.2,
			["max"] = 5.6
		}),
		["speed"] = table.freeze({
			["min"] = 26,
			["max"] = 62
		}),
		["alpha"] = table.freeze({
			["from"] = 0.02,
			["hold"] = 0.45,
			["to"] = 1
		})
	}),
	["splat"] = table.freeze({
		["texture"] = "debrisSpray",
		["colours"] = nil,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["lifeS"] = nil,
		["rotSpeed"] = 15,
		["colours"] = table.freeze({ "#0D0A12", "#18121F" }),
		["sizeKeys"] = table.freeze({
			{ 0, 14 },
			{ 0.06, 52 },
			{ 0.25, 60 },
			{ 1, 66 }
		}),
		["alphaKeys"] = table.freeze({
			{ 0, 0 },
			{ 0.45, 0.1 },
			{ 1, 1 }
		}),
		["lifeS"] = table.freeze({
			["min"] = 0.9,
			["max"] = 1.3
		})
	}),
	["streaks"] = table.freeze({
		["texture"] = "sparkStreak",
		["colour"] = "#0D0A12",
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["lifeS"] = nil,
		["speed"] = nil,
		["drag"] = 5,
		["sizeKeys"] = table.freeze({
			{ 0, 8 },
			{ 0.15, 18 },
			{ 1, 4 }
		}),
		["alphaKeys"] = table.freeze({
			{ 0, 0 },
			{ 0.6, 0.1 },
			{ 1, 1 }
		}),
		["lifeS"] = table.freeze({
			["min"] = 0.45,
			["max"] = 0.75
		}),
		["speed"] = table.freeze({
			["min"] = 110,
			["max"] = 170
		})
	})
}
local v5 = table.freeze
local v6 = {
	["colours"] = nil,
	["texture"] = "flareRays",
	["size"] = nil,
	["openAt"] = 0.15,
	["lifeS"] = nil,
	["alpha"] = nil,
	["glow"] = nil,
	["colours"] = table.freeze({ "#7A141B", "#3E0A10" }),
	["size"] = table.freeze({
		["from"] = 12,
		["to"] = 28
	}),
	["lifeS"] = table.freeze({
		["min"] = 0.5,
		["max"] = 0.6
	}),
	["alpha"] = table.freeze({
		["from"] = 0.4,
		["hold"] = 0.45,
		["to"] = 1
	}),
	["glow"] = table.freeze({
		["emission"] = 1,
		["alpha"] = 0.05,
		["brightness"] = 3,
		["fromHours"] = 5.8,
		["fullHours"] = 6.6,
		["colours"] = nil,
		["colours"] = table.freeze({ "#E0404A", "#8A1A22" })
	})
}
v4.core = v5(v6)
v4.drips = table.freeze({
	["colour"] = "#060509",
	["texture"] = "emberFlake",
	["sizeKeys"] = nil,
	["alphaKeys"] = nil,
	["speed"] = nil,
	["rotSpeed"] = 120,
	["gravity"] = 30,
	["lifeS"] = nil,
	["sizeKeys"] = table.freeze({
		{ 0, 3 },
		{ 0.1, 5.5 },
		{ 1, 2.5 }
	}),
	["alphaKeys"] = table.freeze({
		{ 0, 0 },
		{ 0.6, 0.1 },
		{ 1, 1 }
	}),
	["speed"] = table.freeze({
		["min"] = 14,
		["max"] = 34
	}),
	["lifeS"] = table.freeze({
		["min"] = 1.8,
		["max"] = 2.8
	})
})
v4.tiers = table.freeze(v1)
v4.boom = table.freeze({
	["name"] = "FlareBoom",
	["near"] = 210,
	["range"] = 2200,
	["rolloff"] = "Linear"
})
return v3(v4)