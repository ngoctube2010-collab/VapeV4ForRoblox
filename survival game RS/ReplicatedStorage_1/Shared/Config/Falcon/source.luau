local v1 = {
	["strikes"] = 3,
	["gapS"] = 0.8,
	["fly"] = nil,
	["retargetS"] = 0.4,
	["catchUp"] = 0.5,
	["rangeStuds"] = 150,
	["minShare"] = 0.05,
	["fxStuds"] = 340,
	["perch"] = nil,
	["back"] = nil,
	["firstPersonStuds"] = 6,
	["flight"] = nil,
	["idle"] = nil,
	["feathers"] = nil,
	["tiers"] = nil,
	["cadence"] = nil,
	["sounds"] = nil,
	["fly"] = {
		["speed"] = 110,
		["minS"] = 0.35,
		["maxS"] = 1.1
	},
	["perch"] = {
		["x"] = -1.42,
		["y"] = 1.08,
		["z"] = 0.1
	},
	["back"] = {
		["x"] = -0.25,
		["y"] = 0.62,
		["z"] = 0.15
	},
	["flight"] = {
		["lift"] = 0.22,
		["liftMin"] = 1.5,
		["liftMax"] = 14,
		["hover"] = nil,
		["minLegS"] = 0.15,
		["homeSpeed"] = 70,
		["homeMinS"] = 0.35,
		["awayS"] = 1.8,
		["awayUp"] = 26,
		["chest"] = 0.6,
		["flapHz"] = 7,
		["flapDeg"] = 42,
		["flapDive"] = 0.25,
		["hover"] = {
			["radius"] = 3.2,
			["up"] = 3.4,
			["turnS"] = 1.7
		}
	},
	["idle"] = {
		["lookS"] = nil,
		["lookDeg"] = 55,
		["pitchDeg"] = 12,
		["turnS"] = 0.16,
		["ruffleEvery"] = nil,
		["ruffleS"] = 0.5,
		["ruffleDeg"] = 16,
		["lookS"] = { 1.4, 3.2 },
		["ruffleEvery"] = { 4.5, 8.5 }
	},
	["feathers"] = {
		["lifeS"] = 0.9,
		["speed"] = nil,
		["up"] = 4,
		["gravity"] = 7,
		["drag"] = 2.2,
		["size"] = nil,
		["colors"] = nil,
		["speed"] = { 5, 11 },
		["size"] = { 0.05, 0.34, 0.13 },
		["colors"] = { "#5A6474", "#E2D8C6", "#2C323C" }
	},
	["tiers"] = table.freeze({
		["High"] = {
			["birds"] = 12,
			["drawStuds"] = 320,
			["idleHz"] = 30,
			["feathers"] = 9
		},
		["Mid"] = {
			["birds"] = 10,
			["drawStuds"] = 280,
			["idleHz"] = 30,
			["feathers"] = 7
		},
		["Low"] = {
			["birds"] = 8,
			["drawStuds"] = 220,
			["idleHz"] = 20,
			["feathers"] = 5
		},
		["Potato"] = {
			["birds"] = 6,
			["drawStuds"] = 160,
			["idleHz"] = 12,
			["feathers"] = 3
		}
	}),
	["cadence"] = {
		["surveyS"] = 0.25,
		["nearStuds"] = 30,
		["followDeg"] = 2
	},
	["sounds"] = {
		["screech"] = "FalconScreech",
		["wings"] = "FalconWings"
	}
}
return table.freeze(v1)