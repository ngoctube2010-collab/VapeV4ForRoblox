local v1 = require("./Palette")
local v2 = table.freeze
local v3 = {
	["pitchLimit"] = 80,
	["eyeAboveHead"] = 0.1,
	["fovRange"] = nil,
	["fovSpeed"] = 9,
	["look"] = nil,
	["third"] = nil,
	["aim"] = nil,
	["sprint"] = nil,
	["slide"] = nil,
	["prone"] = nil,
	["aimIn"] = nil,
	["hide"] = nil,
	["zip"] = nil,
	["climb"] = nil,
	["perch"] = nil,
	["fall"] = nil,
	["zoom"] = nil,
	["punch"] = nil,
	["switchBlend"] = 0.18,
	["override"] = nil,
	["deathCam"] = nil,
	["strike"] = nil,
	["spectate"] = nil,
	["gallery"] = nil,
	["foliage"] = nil,
	["victor"] = nil,
	["facing"] = nil,
	["speedLines"] = nil,
	["fovRange"] = table.freeze({
		["min"] = 70,
		["max"] = 100
	}),
	["look"] = table.freeze({
		["mouse"] = 0.5,
		["touch"] = 0.8,
		["touchMinX"] = 0.5,
		["touchRest"] = nil,
		["gamepad"] = nil,
		["touchRest"] = table.freeze({
			["slopPx"] = 6,
			["restPx"] = 0.75,
			["restS"] = 0.3,
			["smoothS"] = 0.15,
			["lagPx"] = 2,
			["creepPx"] = 0.3
		}),
		["gamepad"] = table.freeze({
			["yaw"] = 540,
			["pitch"] = 380,
			["deadzone"] = 0.14,
			["exponent"] = 1.8,
			["boost"] = 0.45,
			["boostAfter"] = 0.95,
			["boostTime"] = 0.4
		})
	})
}
local v4 = table.freeze
local v5 = {
	["offset"] = nil,
	["radius"] = 0.4,
	["margin"] = 0.2,
	["nearest"] = 0.6,
	["bodyNear"] = nil,
	["tube"] = nil,
	["pullIn"] = 20,
	["easeOut"] = 6,
	["aimRange"] = 600,
	["offset"] = table.freeze({ 2, 1.5, 9 }),
	["bodyNear"] = table.freeze({
		["hide"] = 2.4,
		["show"] = 3.6
	}),
	["tube"] = table.freeze({
		["offset"] = nil,
		["margin"] = 0.45,
		["fade"] = 0.75,
		["bodyNear"] = nil,
		["offset"] = table.freeze({ 1.4, 2, 2.7 }),
		["bodyNear"] = table.freeze({
			["hide"] = 4.2,
			["show"] = 5.4
		})
	})
}
v3.third = v4(v5)
v3.aim = table.freeze({
	["hitBodies"] = true,
	["magnet"] = nil,
	["magnet"] = table.freeze({
		["radius"] = 0.6,
		["touchRadius"] = 1,
		["maxRange"] = 220,
		["blend"] = 0.5
	})
})
v3.sprint = table.freeze({
	["fov"] = 7,
	["fovThird"] = 5,
	["bob"] = nil,
	["bob"] = table.freeze({
		["y"] = 0.045,
		["roll"] = 0.4,
		["stride"] = 5.2,
		["rate"] = 6
	})
})
v3.slide = table.freeze({
	["eyeDrop"] = 1.6,
	["inS"] = 0.12,
	["outS"] = 0.2,
	["roll"] = 3,
	["fov"] = 5,
	["shoulderDrop"] = 1
})
local v6 = table.freeze
local v7 = {
	["pivotUp"] = 0,
	["groundDepth"] = 5,
	["cover"] = nil,
	["body"] = nil,
	["cover"] = table.freeze({
		["up"] = 0.6,
		["eyes"] = nil,
		["margin"] = 0.05,
		["ground"] = 0.7,
		["clear"] = 0.95,
		["seeThrough"] = 0.3,
		["passes"] = 3,
		["recastS"] = 0.5,
		["moved"] = 0.05,
		["turned"] = 1,
		["redraw"] = 0.02,
		["eyes"] = table.freeze({ 0, -0.6, 0.6 })
	})
}
local v8 = table.freeze
local v9 = {
	["stride"] = 2.4,
	["fullSpeed"] = 4,
	["rate"] = 8,
	["arms"] = 0.1,
	["legs"] = 0.08,
	["kick"] = 3.5,
	["roll"] = 1.2,
	["breath"] = 0.01,
	["floorEase"] = 0.03,
	["blendOut"] = 0.35,
	["centre"] = 0.15,
	["corner"] = 0.3,
	["items"] = nil
}
local v10 = table.freeze
local v11 = {
	["Bow"] = table.freeze({
		["socket"] = "Nock",
		["at"] = nil,
		["out"] = 0.4,
		["rot"] = nil,
		["at"] = table.freeze({ 2.8, 0, 0.45 }),
		["rot"] = table.freeze({ 0, 0, -90 })
	}),
	["Blowgun"] = table.freeze({
		["socket"] = "Mouth",
		["at"] = nil,
		["rot"] = nil,
		["at"] = table.freeze({ 2.55, 0, 0.5 }),
		["rot"] = table.freeze({ 0, 0, 0 })
	}),
	["Sword"] = table.freeze({
		["rot"] = table.freeze({ -90, 0, 0 })
	}),
	["Dagger"] = table.freeze({
		["rot"] = table.freeze({ -90, 0, 0 })
	}),
	["Spear"] = table.freeze({
		["rot"] = table.freeze({ 0, 0, 0 })
	}),
	["Eat"] = table.freeze({
		["rot"] = table.freeze({ 0, 0, 0 })
	}),
	["Trap"] = table.freeze({
		["rot"] = table.freeze({ 0, 0, 0 })
	}),
	["Bush"] = table.freeze({
		["rot"] = table.freeze({ 0, 0, 0 })
	})
}
v9.items = v10(v11)
v7.body = v8(v9)
v3.prone = v6(v7)
v3.aimIn = table.freeze({
	["offset"] = nil,
	["rate"] = 8,
	["offset"] = table.freeze({ 1.7, 1.2, 6.5 })
})
v3.hide = table.freeze({
	["offset"] = nil,
	["rate"] = 6,
	["offset"] = table.freeze({ 1.4, 1.2, 6.5 })
})
v3.zip = table.freeze({
	["fov"] = 6,
	["fovFrom"] = 36,
	["blendIn"] = 0.2,
	["blendOut"] = 0.3
})
v3.climb = table.freeze({
	["lookUp"] = 28,
	["settle"] = -10,
	["turnFrom"] = 0.6,
	["blendIn"] = 0.08,
	["blendOut"] = 0.25,
	["arriveS"] = 0.4,
	["arriveStuds"] = 3
})
v3.perch = table.freeze({
	["offset"] = nil,
	["rate"] = 6,
	["pitchLimit"] = 86,
	["limitRate"] = 30,
	["eye"] = nil,
	["offset"] = table.freeze({ 1.6, 1.4, 6 }),
	["eye"] = table.freeze({
		["near"] = 3,
		["far"] = 7,
		["lens"] = 0.9
	})
})
v3.fall = table.freeze({
	["fov"] = 9,
	["from"] = 20,
	["to"] = 50
})
v3.zoom = table.freeze({
	["steps"] = nil,
	["rate"] = 10,
	["gapS"] = 0.08,
	["steps"] = table.freeze({ 7, 5.3, 4 })
})
v3.punch = table.freeze({
	["frequency"] = 7.5,
	["damping"] = 0.5
})
v3.override = table.freeze({
	["blendIn"] = 0,
	["blendOut"] = 0.35,
	["priorities"] = nil,
	["priorities"] = table.freeze({
		["victor"] = 100,
		["pitWarm"] = 95,
		["launch"] = 90,
		["arbiter"] = 85,
		["climb"] = 80,
		["revenge"] = 75,
		["spectate"] = 70,
		["death"] = 60,
		["taunt"] = 50
	})
})
v3.deathCam = table.freeze({
	["ease"] = 1.2,
	["up"] = 3.5,
	["back"] = 3.5,
	["saturation"] = -0.8,
	["fovAdd"] = 6,
	["sphere"] = 0.4,
	["margin"] = 0.3
})
v3.strike = table.freeze({
	["ease"] = 0.3,
	["back"] = 15,
	["up"] = 4,
	["lookUp"] = 7,
	["sphere"] = 0.4,
	["margin"] = 0.3,
	["minShare"] = 0.4,
	["cutStuds"] = 60,
	["blendOut"] = 0.3,
	["holdS"] = 2
})
local v12 = table.freeze
local v13 = {
	["offset"] = nil,
	["pitch"] = -14,
	["idleS"] = 2.5,
	["headingRate"] = 3,
	["returnRate"] = 1.8,
	["searchS"] = 0.25,
	["clearShare"] = 0.6,
	["searchRadius"] = 1,
	["scanPerFrame"] = 6,
	["holdStuds"] = 4,
	["holdTurnDeg"] = 40,
	["fruitlessS"] = 1,
	["cutDeg"] = 40,
	["cutShare"] = 0.6,
	["yaws"] = nil,
	["pitches"] = nil,
	["pitchWeight"] = 0.8,
	["backdropStuds"] = 7,
	["backdropRadius"] = 0.5,
	["cutStuds"] = 40,
	["veilInS"] = 0.15,
	["veilOutS"] = 0.3,
	["veil"] = nil,
	["looting"] = nil,
	["offset"] = table.freeze({ 2, 1.5, 11 }),
	["yaws"] = table.freeze({
		0,
		30,
		-30,
		60,
		-60,
		90,
		-90,
		120,
		-120,
		150,
		-150,
		180
	}),
	["pitches"] = table.freeze({ -14, -32, -55 }),
	["veil"] = v1.ConstructInk,
	["looting"] = table.freeze({
		["offset"] = nil,
		["pitch"] = -24,
		["inS"] = 0.4,
		["outS"] = 0.6,
		["offset"] = table.freeze({ 1.8, 2.2, 7 })
	})
}
v3.spectate = v12(v13)
v3.gallery = table.freeze({
	["fov"] = 50,
	["focusStuds"] = 74,
	["establishS"] = 3,
	["idleS"] = 3,
	["blendS"] = 0.8
})
v3.foliage = table.freeze({
	["lens"] = 0.85,
	["lensNear"] = 1.5,
	["lensFar"] = 4,
	["between"] = 0.7,
	["rate"] = 10,
	["cell"] = 32,
	["regather"] = 4,
	["reach"] = 14,
	["eye"] = nil,
	["eye"] = table.freeze({
		["near"] = 1.5,
		["far"] = 2,
		["lens"] = 0.75
	})
})
v3.victor = table.freeze({
	["radius"] = 11,
	["nearest"] = 7,
	["lookUp"] = 2,
	["castFrom"] = 1.5,
	["sphere"] = 0.6,
	["gap"] = 1,
	["inFrame"] = 0.9,
	["prefer"] = 35,
	["yaws"] = nil,
	["elevations"] = nil,
	["elevationWeight"] = 1.2,
	["samples"] = 24,
	["sweep"] = 65,
	["degPerS"] = 9,
	["fallback"] = nil,
	["replanStuds"] = 3,
	["replanS"] = 1,
	["closest"] = 1.5,
	["pullIn"] = 12,
	["easeOut"] = 3,
	["turn"] = 2.5,
	["minDownDeg"] = 6,
	["hero"] = nil,
	["yaws"] = table.freeze({
		35,
		-35,
		15,
		-15,
		60,
		-60,
		0,
		90,
		-90,
		120,
		-120,
		150,
		-150,
		180
	}),
	["elevations"] = table.freeze({
		24,
		34,
		15,
		44
	}),
	["fallback"] = table.freeze({ 35, 40 }),
	["hero"] = table.freeze({
		["yaw"] = 25,
		["elevation"] = -14,
		["radius"] = 10.5,
		["lookUp"] = 0.4,
		["fov"] = 56,
		["holdS"] = 0.9,
		["craneS"] = 2.6,
		["toElevation"] = 24,
		["toRadius"] = 11
	})
})
v3.facing = table.freeze({
	["responsiveness"] = 200,
	["maxTorque"] = 10000000
})
v3.speedLines = table.freeze({
	["texture"] = "speedStreak",
	["ahead"] = 12,
	["ring"] = 0.95,
	["inner"] = 0.62,
	["from"] = 26,
	["full"] = 52,
	["hasteFloor"] = 0.3,
	["hasteMove"] = 8,
	["near"] = 25,
	["rate"] = nil,
	["lifeS"] = nil,
	["speed"] = nil,
	["size"] = 2.8,
	["sizeKeys"] = nil,
	["squash"] = -0.5,
	["alpha"] = nil,
	["light"] = 0.7,
	["core"] = "#FFFFFF",
	["tint"] = "#F4F1E6",
	["edge"] = "#D9D2C2",
	["haste"] = "#FFE27A",
	["ease"] = nil,
	["rate"] = table.freeze({
		["High"] = 120,
		["Mid"] = 100,
		["Low"] = 50,
		["Potato"] = 0
	}),
	["lifeS"] = table.freeze({ 0.14, 0.24 }),
	["speed"] = table.freeze({ 34, 52 }),
	["sizeKeys"] = table.freeze({ table.freeze({ 0, 0.5 }), table.freeze({ 0.12, 1 }), table.freeze({ 1, 0.75 }) }),
	["alpha"] = table.freeze({
		["low"] = 0.82,
		["high"] = 0.5
	}),
	["ease"] = table.freeze({
		["up"] = 16,
		["down"] = 6
	})
})
return v2(v3)