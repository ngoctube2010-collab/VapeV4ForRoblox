local v1 = require("../Combat")
local v2 = require("../Fit")
local v3 = require("../Weapons")
local v4 = table.freeze
local v5 = {}
local v6 = table.freeze
local v7 = {
	["tag"] = "Glass",
	["look"] = nil,
	["wall"] = nil,
	["skylight"] = nil,
	["melee"] = nil,
	["shot"] = nil,
	["body"] = nil,
	["landing"] = nil,
	["rateS"] = 0.25,
	["blast"] = nil,
	["shatter"] = nil
}
local v8 = table.freeze
local v9 = {
	["material"] = "Glass",
	["transparency"] = 0.5,
	["reflectance"] = 0.3,
	["color"] = "#93CCDF",
	["thickness"] = 0.3,
	["trim"] = nil,
	["sparkle"] = nil
}
local v10 = table.freeze
local v11 = {
	["rim"] = nil,
	["glints"] = nil,
	["near"] = nil,
	["max"] = nil,
	["view"] = nil,
	["hold"] = nil,
	["everyS"] = 0.5,
	["rim"] = table.freeze({
		["color"] = "#DDF2F8",
		["material"] = "SmoothPlastic",
		["width"] = 0.22,
		["proud"] = 0.03
	}),
	["glints"] = table.freeze({
		["color"] = "#F4FBFD",
		["material"] = "SmoothPlastic",
		["angleDeg"] = 45,
		["proud"] = 0.04,
		["over"] = nil,
		["bars"] = nil,
		["over"] = v2.r6.headY + 0.5,
		["bars"] = table.freeze({ table.freeze({
				["x"] = -0.45,
				["y"] = 0.66,
				["length"] = 0.45,
				["width"] = 0.24
			}), table.freeze({
				["x"] = -0.72,
				["y"] = 0.82,
				["length"] = 0.2,
				["width"] = 0.12
			}) })
	}),
	["near"] = table.freeze({
		["High"] = 120,
		["Mid"] = 100,
		["Low"] = 80,
		["Potato"] = 60
	}),
	["max"] = table.freeze({
		["High"] = 36,
		["Mid"] = 36,
		["Low"] = 34,
		["Potato"] = 30
	}),
	["view"] = table.freeze({
		["marginDeg"] = 15
	}),
	["hold"] = table.freeze({
		["studs"] = 10,
		["places"] = 4
	})
}
v9.trim = v10(v11)
v9.sparkle = table.freeze({
	["everyS"] = nil,
	["near"] = 45,
	["coneDeg"] = 35,
	["facing"] = 0.25,
	["x"] = 0.62,
	["y"] = 0.7,
	["proud"] = 0.08,
	["length"] = 1.6,
	["width"] = 0.12,
	["riseS"] = 0.16,
	["color"] = "#FFFFFF",
	["material"] = "Neon",
	["tiers"] = nil,
	["everyS"] = table.freeze({ 4, 8 }),
	["tiers"] = table.freeze({
		["High"] = true,
		["Mid"] = true
	})
})
v7.look = v8(v9)
v7.wall = table.freeze({
	["width"] = 4,
	["height"] = 7,
	["sill"] = 0,
	["maxOver"] = 20,
	["clockOver"] = 26
})
v7.skylight = table.freeze({
	["width"] = 6,
	["height"] = 6,
	["maxPitchDeg"] = 25
})
v7.melee = table.freeze({
	["width"] = 3,
	["narrowWidth"] = 1.5,
	["height"] = 4,
	["lift"] = 0.5
})
v7.shot = table.freeze({
	["kinds"] = nil,
	["slack"] = 0.5,
	["kinds"] = table.freeze({
		["arrow"] = true,
		["dart"] = true,
		["spear"] = true
	})
})
v7.body = table.freeze({
	["scanHz"] = 10,
	["keep"] = 4,
	["windowS"] = 0.3,
	["near"] = 2.5,
	["grow"] = 0.5,
	["minInward"] = 14
})
v7.landing = table.freeze({
	["minSpeed"] = 74,
	["dropStuds"] = 14,
	["gravity"] = 196.2,
	["castDown"] = 3
})
v7.blast = table.freeze({
	["enabled"] = false,
	["radius"] = 8
})
v7.shatter = table.freeze({
	["hearRange"] = 120,
	["freshS"] = 1,
	["shards"] = 8,
	["shardsLow"] = 4,
	["fadeS"] = 1.2,
	["maxAtOnce"] = 3,
	["teeth"] = 2,
	["teethNear"] = 150,
	["teethMax"] = 60
})
v5.glass = v6(v7)
local v12 = table.freeze
local v13 = {
	["attributes"] = nil,
	["rules"] = nil,
	["sag"] = 0.02,
	["hang"] = 3.5,
	["anchor"] = 7.5,
	["rootOverFeet"] = nil,
	["handsOverRoot"] = 3,
	["headOverRoot"] = 2.1,
	["bodyWidth"] = nil,
	["gantryOut"] = 3,
	["pylonDeck"] = 1.5,
	["landingDeck"] = nil,
	["pylonDeckSize"] = nil,
	["runOut"] = 6,
	["clear"] = 2,
	["ends"] = 3,
	["step"] = 1,
	["speed"] = nil,
	["prompt"] = nil,
	["reach"] = 7,
	["spacingS"] = 1,
	["cooldownS"] = 1,
	["check"] = nil,
	["earlyS"] = 0.3,
	["dropShare"] = 0.85,
	["dropUp"] = 28,
	["dropHurts"] = nil,
	["attributes"] = table.freeze({
		["line"] = "Zip",
		["at"] = "ZipAt"
	}),
	["rules"] = table.freeze({
		["lengthMin"] = 60,
		["lengthMax"] = 200,
		["dropMin"] = 8,
		["slopeMin"] = 5,
		["slopeMax"] = 16,
		["apart"] = 12
	}),
	["rootOverFeet"] = v2.r6.torsoY,
	["bodyWidth"] = v2.r6.body[1],
	["landingDeck"] = table.freeze({ 6, 6 }),
	["pylonDeckSize"] = table.freeze({ 6, 8 }),
	["speed"] = table.freeze({
		["start"] = 22,
		["accel"] = 12,
		["max"] = 46,
		["brakeStuds"] = 10,
		["finish"] = 14
	}),
	["prompt"] = table.freeze({
		["action"] = "ZIP",
		["object"] = "LINE",
		["hold"] = 0,
		["distance"] = 7,
		["sight"] = true
	}),
	["check"] = table.freeze({
		["hz"] = 10,
		["tolerance"] = 4,
		["lagS"] = 0.4,
		["missS"] = 1.5,
		["landSnap"] = 4
	}),
	["dropHurts"] = table.freeze({
		["studs"] = nil,
		["castS"] = 0.2,
		["studs"] = v3.fall.safeStuds
	})
}
v5.zip = v12(v13)
local v14 = table.freeze
local v15 = {
	["prefix"] = "sled:",
	["step"] = 2,
	["rules"] = nil,
	["rootOverDeck"] = 2.55,
	["deckOverGround"] = 1,
	["lift"] = 3.55,
	["handsOverRoot"] = 3,
	["speed"] = nil,
	["prompt"] = nil,
	["reach"] = 8,
	["spacingS"] = 1.5,
	["cooldownS"] = 1,
	["check"] = nil,
	["earlyS"] = 0.4,
	["dropShare"] = 0.85,
	["dropUp"] = 28,
	["launchUp"] = 28,
	["group"] = "SledRider",
	["ghostS"] = 2.5,
	["camera"] = nil,
	["model"] = nil,
	["spray"] = nil,
	["rules"] = table.freeze({
		["lengthMin"] = 150,
		["lengthMax"] = 320,
		["dropMin"] = 20,
		["climbMax"] = 1.5,
		["slopeMax"] = 35,
		["turnMax"] = 40,
		["window"] = 12,
		["flatEnd"] = 12,
		["flatSlope"] = 12,
		["apart"] = 16
	}),
	["speed"] = table.freeze({
		["start"] = 19,
		["accel"] = 16,
		["max"] = 63,
		["brakeStuds"] = 12,
		["finish"] = 40
	}),
	["prompt"] = table.freeze({
		["action"] = "RIDE",
		["object"] = "SLED",
		["hold"] = 0,
		["distance"] = 8,
		["sight"] = true
	}),
	["check"] = table.freeze({
		["hz"] = 10,
		["tolerance"] = 5,
		["lagS"] = 0.4,
		["missS"] = 1.5,
		["landSnap"] = 5
	}),
	["camera"] = table.freeze({
		["turnS"] = 0.45,
		["pitch"] = -12,
		["fovFrom"] = 20,
		["fov"] = 10,
		["fovStep"] = 0.5
	})
}
local v16 = table.freeze
local v17 = {
	["deck"] = nil,
	["deckZ"] = -0.8,
	["runners"] = nil,
	["mastX"] = 1.3,
	["mastZ"] = -1.5,
	["bar"] = nil,
	["deck"] = table.freeze({ 2.8, 0.35, 5.6 }),
	["runners"] = table.freeze({
		["x"] = 1.05,
		["size"] = nil,
		["size"] = table.freeze({ 0.5, 0.4, 6.2 })
	}),
	["bar"] = table.freeze({ 3.3, 0.22, 0.22 })
}
v15.model = v16(v17)
local v18 = table.freeze
local v19 = {
	["range"] = 160,
	["color"] = "#F4F8FC",
	["shade"] = "#C9D6E4",
	["powder"] = nil,
	["clods"] = nil,
	["powder"] = table.freeze({
		["texture"] = "dustSoft",
		["rate"] = 26,
		["size"] = 2,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["lifetime"] = nil,
		["speed"] = nil,
		["spread"] = 35,
		["fall"] = 6,
		["drag"] = 2.5,
		["spin"] = 60,
		["sizeKeys"] = table.freeze({ table.freeze({ 0, 0.35 }), table.freeze({ 0.1, 1 }), table.freeze({ 1, 1.6 }) }),
		["alphaKeys"] = table.freeze({
			table.freeze({ 0, 1 }),
			table.freeze({ 0.08, 0.12 }),
			table.freeze({ 0.5, 0.4 }),
			table.freeze({ 1, 1 })
		}),
		["lifetime"] = table.freeze({ 0.45, 0.8 }),
		["speed"] = table.freeze({ 6, 12 })
	}),
	["clods"] = table.freeze({
		["texture"] = "rockSheet",
		["rate"] = 16,
		["size"] = 0.38,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["lifetime"] = nil,
		["speed"] = nil,
		["spread"] = 25,
		["fall"] = 60,
		["drag"] = 1,
		["spin"] = 240,
		["sizeKeys"] = table.freeze({ table.freeze({ 0, 0.6 }), table.freeze({ 0.1, 1 }), table.freeze({ 1, 0.7 }) }),
		["alphaKeys"] = table.freeze({ table.freeze({ 0, 0 }), table.freeze({ 0.75, 0 }), table.freeze({ 1, 1 }) }),
		["lifetime"] = table.freeze({ 0.35, 0.55 }),
		["speed"] = table.freeze({ 10, 16 })
	})
}
v15.spray = v18(v19)
v5.sled = v14(v15)
v5.carry = table.freeze({
	["airDrag"] = 0.25,
	["groundDrag"] = 2.5,
	["steer"] = 0.35,
	["maxS"] = 1.6,
	["maxForce"] = 12000,
	["blocked"] = 6
})
local v20 = table.freeze
local v21 = {
	["damage"] = 2,
	["everyS"] = 1,
	["scanHz"] = 5,
	["cell"] = 16,
	["kind"] = "hazard",
	["creditS"] = nil,
	["band"] = nil,
	["bodyPad"] = 1.35,
	["kinds"] = nil,
	["keepOut"] = 3,
	["pathEdge"] = 2,
	["region"] = nil,
	["creditS"] = v1.health.lastAttackerS,
	["band"] = table.freeze({
		["below"] = 1,
		["above"] = 1
	}),
	["kinds"] = table.freeze({
		["Cactus"] = table.freeze({
			["halfWidth"] = 1.15,
			["height"] = 15.5
		}),
		["CactusSapling"] = table.freeze({
			["halfWidth"] = 0.8,
			["height"] = 3.6
		}),
		["BarrelCactus"] = table.freeze({
			["halfWidth"] = 1.4,
			["height"] = 3
		}),
		["PricklyPear"] = table.freeze({
			["halfWidth"] = 2,
			["height"] = 3
		})
	}),
	["region"] = table.freeze({
		["pad"] = 1,
		["label"] = "Hazard",
		["folder"] = "Hazards"
	})
}
v5.hazard = v20(v21)
local v22 = table.freeze
local v23 = {
	["lanes"] = 24,
	["laneMin"] = 150,
	["laneMax"] = 300,
	["turnMaxDeg"] = 25,
	["inside"] = 480,
	["clearOf"] = 4,
	["speedMin"] = 6,
	["speedMax"] = 11,
	["gust"] = nil,
	["bounce"] = nil,
	["radius"] = 1.6,
	["fadeInS"] = 1,
	["fadeOutS"] = 1,
	["pauseMinS"] = 2,
	["pauseMaxS"] = 6,
	["draw"] = nil,
	["groundS"] = 0.25,
	["standIn"] = 3.2,
	["rustleRange"] = 20,
	["wet"] = nil,
	["salt"] = 32317,
	["gust"] = table.freeze({
		["mult"] = 1.4,
		["lastS"] = 2,
		["everyMinS"] = 9,
		["everyMaxS"] = 15
	}),
	["bounce"] = table.freeze({
		["hz"] = 1.2,
		["height"] = 1.5
	}),
	["draw"] = table.freeze({
		["High"] = table.freeze({
			["range"] = 260,
			["max"] = 10
		}),
		["Mid"] = table.freeze({
			["range"] = 260,
			["max"] = 10
		}),
		["Low"] = table.freeze({
			["range"] = 180,
			["max"] = 6
		}),
		["Potato"] = table.freeze({
			["range"] = 180,
			["max"] = 6
		})
	}),
	["wet"] = table.freeze({
		["speedMult"] = 0.5,
		["keepEvery"] = 3
	})
}
v5.tumble = v22(v23)
return v4(v5)