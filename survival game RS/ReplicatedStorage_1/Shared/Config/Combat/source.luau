local v1 = require("./Palette")
local v2 = {
	["arrow"] = table.freeze({
		["length"] = 3.2,
		["thickness"] = 0.11,
		["shaft"] = "#C59562",
		["head"] = "#6E6457",
		["fletch"] = "#F1ECE0"
	}),
	["barbed_arrow"] = table.freeze({
		["length"] = 3.2,
		["thickness"] = 0.12,
		["shaft"] = "#7A5434",
		["head"] = "#33373D",
		["fletch"] = "#3D7CC4"
	}),
	["fire_arrow"] = table.freeze({
		["length"] = 3.2,
		["thickness"] = 0.11,
		["shaft"] = "#7A5434",
		["head"] = "#5A6068",
		["fletch"] = "#C75F12",
		["glow"] = "#FF8A2B"
	}),
	["dart"] = table.freeze({
		["length"] = 0.7,
		["thickness"] = 0.07,
		["shaft"] = "#E6DBC0",
		["head"] = "#BBAA86",
		["fletch"] = "#F1ECE0"
	}),
	["venom_dart"] = table.freeze({
		["length"] = 0.7,
		["thickness"] = 0.07,
		["shaft"] = "#E6DBC0",
		["head"] = "#2F5A2A",
		["fletch"] = "#6BCB5A"
	})
}
local v3 = table.freeze
local v4 = {
	["eyeAboveHead"] = 0.1,
	["deck"] = table.freeze({
		["margin"] = 0.5,
		["above"] = 12,
		["eye"] = 1.6
	})
}
local v5 = table.freeze
local v6 = {
	["historyRate"] = 30,
	["historySeconds"] = 2.4,
	["viewLag"] = 0.2,
	["early"] = 0.05,
	["futureSlack"] = 0.05,
	["replicationLag"] = 0.4,
	["originSpeedCap"] = 56,
	["originFallCap"] = 140,
	["originLeadWindow"] = 0.2,
	["cornerSlack"] = 1.25,
	["zoneSlack"] = 1,
	["zoneTie"] = 0.35,
	["zoneStep"] = 1,
	["chordS"] = 0.2,
	["maxRays"] = 10,
	["sightRays"] = 2,
	["passRays"] = 4,
	["projectileMargin"] = 1.5,
	["projectileEarly"] = 0.25,
	["projectileArcSlack"] = 2,
	["projectileBodyArcSlack"] = 3,
	["drawSlack"] = 0.2,
	["raiseSlack"] = 0.2,
	["equipSlack"] = 0.15,
	["meleeLate"] = 0.6,
	["aim"] = nil,
	["facing"] = nil,
	["shotsKept"] = 16,
	["raysPerS"] = 160,
	["raysBurst"] = 80,
	["rejectLog"] = nil,
	["hard"] = nil,
	["aim"] = table.freeze({
		["enabled"] = true,
		["yawSlack"] = 45,
		["pitchSlack"] = 25,
		["window"] = 0.4
	}),
	["facing"] = table.freeze({
		["enabled"] = true,
		["yawSlack"] = 30,
		["slack"] = 15,
		["extra"] = 0.2,
		["settleS"] = 0.3
	}),
	["rejectLog"] = table.freeze({
		["count"] = 20,
		["windowS"] = 60
	}),
	["hard"] = table.freeze({
		["eyeStuds"] = 2,
		["liveStuds"] = 30,
		["originStuds"] = 10,
		["executeStuds"] = 45,
		["blink"] = nil,
		["blink"] = table.freeze({
			["windowS"] = 0.5,
			["refuseStuds"] = 30,
			["evidenceStuds"] = 45
		})
	})
}
v4.validation = v5(v6)
v4.meleeVolume = table.freeze({
	["reach"] = 1.15,
	["radius"] = 1.15,
	["arc"] = 1.15
})
v4.hands = table.freeze({
	["strike"] = 0.05,
	["windupShare"] = 0.02,
	["arc"] = 0,
	["fan"] = 1,
	["knockback"] = nil,
	["knockback"] = table.freeze({
		["horizontal"] = 10,
		["up"] = 6
	})
})
local v7 = table.freeze
local v8 = {
	["cone"] = 40,
	["extra"] = 1.5,
	["up"] = 3,
	["down"] = 6,
	["classes"] = nil,
	["spam"] = nil,
	["lenient"] = nil,
	["track"] = nil,
	["classes"] = table.freeze({
		["sword"] = table.freeze({
			["cone"] = 40,
			["extra"] = 1.5,
			["up"] = 3,
			["down"] = 6
		}),
		["spear"] = table.freeze({
			["cone"] = 20,
			["extra"] = 1.5,
			["up"] = 3,
			["down"] = 6
		}),
		["dagger"] = table.freeze({
			["cone"] = 45,
			["extra"] = 1,
			["up"] = 3,
			["down"] = 6
		}),
		["hands"] = table.freeze({
			["cone"] = 40,
			["extra"] = 1,
			["up"] = 3,
			["down"] = 6
		})
	})
}
local v9 = table.freeze
local v10 = {
	["windowS"] = 0.35,
	["classes"] = nil,
	["magnet"] = nil,
	["classes"] = table.freeze({
		["sword"] = table.freeze({
			["cone"] = 60,
			["extra"] = 1.5,
			["up"] = 3,
			["down"] = 6
		}),
		["spear"] = table.freeze({
			["cone"] = 30,
			["extra"] = 1.5,
			["up"] = 3,
			["down"] = 6
		}),
		["dagger"] = table.freeze({
			["cone"] = 65,
			["extra"] = 1,
			["up"] = 3,
			["down"] = 6
		}),
		["hands"] = table.freeze({
			["cone"] = 45,
			["extra"] = 1,
			["up"] = 3,
			["down"] = 6
		})
	}),
	["magnet"] = table.freeze({
		["cone"] = 8,
		["pull"] = 0.5,
		["maxDeg"] = 3,
		["range"] = 160,
		["fade"] = 0.5
	})
}
v8.spam = v9(v10)
local v11 = table.freeze
local v12 = {
	["graceS"] = 0.1,
	["graceStepS"] = 0.03333333333333333,
	["graceMarginS"] = 0.05,
	["classes"] = nil,
	["classes"] = table.freeze({
		["sword"] = table.freeze({
			["cone"] = 45,
			["extra"] = 0.5,
			["up"] = 2.5,
			["down"] = 4
		}),
		["spear"] = table.freeze({
			["cone"] = 14,
			["extra"] = 0.5,
			["up"] = 2.5,
			["down"] = 4
		}),
		["dagger"] = table.freeze({
			["cone"] = 35,
			["extra"] = 0.5,
			["up"] = 2.5,
			["down"] = 4
		}),
		["hands"] = table.freeze({
			["cone"] = 15,
			["extra"] = 0.5,
			["up"] = 2.5,
			["down"] = 4
		})
	})
}
v8.lenient = v11(v12)
local v13 = table.freeze
local v14 = {
	["turnHz"] = 4,
	["maxRate"] = 540,
	["dragHoldS"] = 0.25,
	["memoryS"] = 0.6,
	["hold"] = nil,
	["claimHold"] = nil,
	["crosshairMaxDeg"] = 30,
	["classes"] = nil,
	["hold"] = table.freeze({
		["cone"] = 15,
		["extra"] = 2,
		["stick"] = 0.65
	}),
	["claimHold"] = table.freeze({
		["cone"] = 10,
		["extra"] = 0,
		["stick"] = 0.65
	}),
	["classes"] = table.freeze({
		["sword"] = table.freeze({
			["cone"] = 65,
			["extra"] = 4,
			["up"] = 3,
			["down"] = 6
		}),
		["spear"] = table.freeze({
			["cone"] = 35,
			["extra"] = 4,
			["up"] = 3,
			["down"] = 6
		}),
		["dagger"] = table.freeze({
			["cone"] = 70,
			["extra"] = 3,
			["up"] = 3,
			["down"] = 6
		}),
		["hands"] = table.freeze({
			["cone"] = 50,
			["extra"] = 3,
			["up"] = 3,
			["down"] = 6
		})
	})
}
v8.track = v13(v14)
v4.assist = v7(v8)
v4.traps = table.freeze({
	["radius"] = 3.6,
	["band"] = nil,
	["armS"] = 0.8,
	["damage"] = 45,
	["rootS"] = 2.2,
	["killGraceS"] = 0.25,
	["sprungS"] = 3,
	["limit"] = 1,
	["placeReach"] = 7,
	["placeRise"] = 4,
	["groundSlack"] = 0.75,
	["minNormalY"] = 0.8,
	["apart"] = 6.5,
	["clear"] = 5,
	["cooldownS"] = 0.75,
	["equipS"] = 0.25,
	["phases"] = nil,
	["triggerHz"] = 15,
	["maxStepStuds"] = 12,
	["disarmRadius"] = 3.3,
	["snapLeg"] = 0.5,
	["snapBack"] = 0.15,
	["holdSlack"] = 0.05,
	["holdMax"] = 12,
	["enemyAlpha"] = nil,
	["stealthAlpha"] = nil,
	["spectatorAlpha"] = 0.4,
	["ring"] = nil,
	["band"] = table.freeze({ 0.6, 5.4 }),
	["phases"] = table.freeze({ "live", "countdown", "deathmatch" }),
	["enemyAlpha"] = table.freeze({
		["far"] = 0.8,
		["near"] = 0.5,
		["nearStuds"] = 8
	}),
	["stealthAlpha"] = table.freeze({
		["far"] = 1,
		["near"] = 0.7,
		["nearStuds"] = 5
	}),
	["ring"] = table.freeze({
		["own"] = "#E5322D",
		["team"] = "#4D9DE0",
		["width"] = 0.12
	})
})
v4.bushes = table.freeze({
	["radius"] = 3.2,
	["apart"] = 7,
	["clear"] = 4,
	["deployReach"] = 2,
	["groundDrop"] = 4.5,
	["growS"] = 0.6,
	["lifeS"] = 180,
	["wiltS"] = 1,
	["limit"] = 1,
	["cooldownS"] = 0.75,
	["equipS"] = 0.25,
	["phases"] = nil,
	["phases"] = table.freeze({ "live", "countdown" })
})
v4.hiding = table.freeze({
	["hz"] = 10,
	["inset"] = 0.4,
	["band"] = nil,
	["stillSpeed"] = 2,
	["speedWindowS"] = 0.3,
	["settleS"] = 0.5,
	["revealS"] = nil,
	["band"] = table.freeze({ 1, 5 }),
	["revealS"] = table.freeze({
		["attack"] = 1,
		["damage"] = 1.5,
		["gadget"] = 1
	})
})
v4.gadgets = table.freeze({
	["aimReach"] = 7,
	["ahead"] = 4,
	["probe"] = 12,
	["scanS"] = 0.2,
	["ghost"] = nil,
	["impactAt"] = nil,
	["lookS"] = 0.2,
	["shutS"] = 0.06,
	["freshS"] = 0.5,
	["bushFrom"] = 0.3,
	["wiltTo"] = 0.1,
	["bushGrowEase"] = "outBack",
	["bushWiltEase"] = "in",
	["dust"] = "dirt",
	["notices"] = nil,
	["sprung"] = "TRAP SPRUNG",
	["ghost"] = table.freeze({
		["ok"] = "#EDE6D6",
		["bad"] = "#E5322D",
		["transparency"] = 0.55,
		["circle"] = 0.12,
		["fill"] = 0.85,
		["label"] = 22,
		["labelUp"] = 2.6
	}),
	["impactAt"] = table.freeze({
		["trap"] = 0.32,
		["bush"] = 0.28
	}),
	["notices"] = table.freeze({
		["TooFar"] = "TOO FAR",
		["TooLow"] = "TOO FAR DOWN",
		["TooHigh"] = "TOO FAR UP",
		["NoGround"] = "NEEDS GROUND",
		["Steep"] = "TOO STEEP",
		["Water"] = "NOT IN WATER",
		["Crowded"] = "TOO CROWDED",
		["Blocked"] = "CAN\'T REACH THERE",
		["Phase"] = "NOT NOW"
	})
})
v4.flinch = table.freeze({
	["minHp"] = 1,
	["gapS"] = 0.15,
	["heavyFrom"] = 25.5
})
v4.buffer = table.freeze({
	["strike"] = table.freeze({
		["tapS"] = 0.18
	}),
	["fire"] = table.freeze({
		["tapS"] = 0.18
	}),
	["draw"] = table.freeze({
		["tapS"] = 0
	}),
	["raise"] = table.freeze({
		["tapS"] = 0
	}),
	["aim"] = table.freeze({
		["tapS"] = 0
	})
})
v4.launch = table.freeze({
	["arrow"] = nil,
	["dart"] = nil,
	["spear"] = nil,
	["snowball"] = nil,
	["blendS"] = 0.14,
	["arrow"] = table.freeze({
		["x"] = 0.69,
		["y"] = -0.39,
		["z"] = -1.45
	}),
	["dart"] = table.freeze({
		["x"] = 0.08,
		["y"] = -0.43,
		["z"] = -1.6
	}),
	["spear"] = table.freeze({
		["x"] = 0.55,
		["y"] = -0.35,
		["z"] = -0.9
	}),
	["snowball"] = table.freeze({
		["x"] = 0.6,
		["y"] = -0.2,
		["z"] = -1.1
	})
})
v4.thrown = table.freeze({
	["holdS"] = 1
})
v4.projectiles = table.freeze({
	["arrow"] = nil,
	["dart"] = nil,
	["spear"] = nil,
	["snowball"] = nil,
	["spearSearchS"] = 6,
	["passes"] = 3,
	["arrow"] = table.freeze({
		["cast"] = "ray",
		["radius"] = 0
	}),
	["dart"] = table.freeze({
		["cast"] = "ray",
		["radius"] = 0
	}),
	["spear"] = table.freeze({
		["cast"] = "sphere",
		["radius"] = 0.3
	}),
	["snowball"] = table.freeze({
		["cast"] = "sphere",
		["radius"] = 0.5
	})
})
v4.bodyCast = table.freeze({
	["arrow"] = 1.15,
	["dart"] = 0.55,
	["spear"] = 0.95,
	["snowball"] = 0.85
})
v4.bonus = table.freeze({
	["cap"] = 2.5,
	["backstab"] = nil,
	["tip"] = nil,
	["plunge"] = nil,
	["range"] = nil,
	["outright"] = 100,
	["backstab"] = table.freeze({
		["mult"] = 1.5,
		["behindDeg"] = 60,
		["rewindS"] = 0.1
	}),
	["tip"] = table.freeze({
		["share"] = 0.65,
		["mult"] = 1.2
	}),
	["plunge"] = table.freeze({
		["minDrop"] = 7,
		["fullDrop"] = 16,
		["minMult"] = 1.25,
		["maxMult"] = 1.75,
		["minFall"] = 20,
		["below"] = 1,
		["windowS"] = 2,
		["vyWindowS"] = 0.15,
		["leadS"] = 0.3,
		["catchSlack"] = 0.5,
		["push"] = 1.5,
		["teleport"] = 30
	}),
	["range"] = table.freeze({
		["tagFrom"] = 1.05
	})
})
v4.stuckPose = table.freeze({
	["bury"] = 0.18,
	["tip"] = nil,
	["tip"] = table.freeze({
		["arrow"] = 3.2,
		["dart"] = 0.7,
		["spear"] = 4.35
	})
})
v4.looks = table.freeze(v2)
v4.stick = table.freeze({
	["embed"] = 0.35,
	["findRadius"] = 1.2,
	["spearSettleS"] = 3,
	["pickupRadius"] = 6
})
v4.trail = table.freeze({
	["color"] = "#F0ECE2",
	["width"] = nil,
	["lifetime"] = 0.2,
	["alpha"] = 0.65,
	["ownDelayS"] = 0.14,
	["construct"] = nil,
	["width"] = table.freeze({
		["arrow"] = 0.14,
		["dart"] = 0.08
	}),
	["construct"] = table.freeze({
		["width"] = 0.2,
		["lifetime"] = 0.3,
		["alpha"] = 0.4
	})
})
local v15 = table.freeze
local v16 = {
	["puff"] = 6,
	["trail"] = 2,
	["everyS"] = 0.1,
	["up"] = 30,
	["dust"] = nil,
	["spray"] = nil,
	["lift"] = 1,
	["burstLift"] = 1.5,
	["pale"] = 0.6,
	["paleTo"] = "#EDE6D6",
	["fallback"] = "#8C7A5E",
	["reach"] = 5,
	["feet"] = 2.9,
	["back"] = 0.6,
	["bursts"] = nil,
	["dust"] = table.freeze({
		["texture"] = "dustSoft",
		["lifeS"] = nil,
		["speed"] = nil,
		["spread"] = 75,
		["rise"] = 2.5,
		["drag"] = 4,
		["size"] = 2.3,
		["squash"] = -0.3,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["spin"] = 50,
		["inherit"] = 0.3,
		["lifeS"] = table.freeze({ 0.55, 0.9 }),
		["speed"] = table.freeze({ 3, 7 }),
		["sizeKeys"] = table.freeze({ table.freeze({ 0, 0.5 }), table.freeze({ 0.1, 1 }), table.freeze({ 1, 1.75 }) }),
		["alphaKeys"] = table.freeze({
			table.freeze({ 0, 1 }),
			table.freeze({ 0.08, 0.12 }),
			table.freeze({ 0.45, 0.35 }),
			table.freeze({ 1, 1 })
		})
	}),
	["spray"] = table.freeze({
		["texture"] = "rockSheet",
		["start"] = 4,
		["trail"] = 1,
		["lifeS"] = nil,
		["speed"] = nil,
		["spread"] = 28,
		["fall"] = 70,
		["drag"] = 1,
		["size"] = 0.36,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["spin"] = 240,
		["darken"] = 0.3,
		["lifeS"] = table.freeze({ 0.35, 0.55 }),
		["speed"] = table.freeze({ 9, 15 }),
		["sizeKeys"] = table.freeze({ table.freeze({ 0, 0.6 }), table.freeze({ 0.1, 1 }), table.freeze({ 1, 0.7 }) }),
		["alphaKeys"] = table.freeze({ table.freeze({ 0, 0 }), table.freeze({ 0.75, 0 }), table.freeze({ 1, 1 }) })
	}),
	["bursts"] = table.freeze({
		["launch"] = table.freeze({
			["dust"] = 8,
			["spray"] = 6,
			["scale"] = 1.35,
			["speed"] = 1.3,
			["spread"] = 40
		}),
		["land"] = table.freeze({
			["dust"] = 8,
			["spray"] = 4,
			["scale"] = 1.25,
			["speed"] = 2.4,
			["spread"] = 50,
			["ring"] = 6
		})
	})
}
v4.slideDust = v15(v16)
local v17 = table.freeze
local v18 = {
	["life"] = 12,
	["killPush"] = 1.3,
	["fade"] = 1,
	["killWait"] = 0.12,
	["push"] = 22,
	["headPush"] = 30,
	["lift"] = 6,
	["density"] = 0.6,
	["hitMemoryS"] = 1.5,
	["hitFreshS"] = 0.35,
	["hitRadius"] = 9,
	["ageStuds"] = 20,
	["limits"] = nil,
	["twist"] = 40,
	["idlePush"] = 8,
	["legShare"] = 0.25,
	["topple"] = 2.5,
	["friction"] = 1,
	["colliderInset"] = 0.1,
	["limbFriction"] = 0.15,
	["limitSlack"] = 5,
	["landing"] = nil,
	["settle"] = nil,
	["limits"] = table.freeze({
		["default"] = 70,
		["Neck"] = 45,
		["Left Shoulder"] = 105,
		["Right Shoulder"] = 105,
		["Left Hip"] = 55,
		["Right Hip"] = 55
	}),
	["landing"] = table.freeze({
		["from"] = -10,
		["to"] = -4,
		["drop"] = 1.6,
		["byS"] = 0.45,
		["near"] = 3,
		["lateS"] = 2.5
	}),
	["settle"] = table.freeze({
		["afterS"] = 0.25,
		["lying"] = 0.75,
		["tip"] = 80,
		["brake"] = 24,
		["still"] = 1.5,
		["holdS"] = 0.1,
		["byS"] = 2
	})
}
v4.ragdoll = v17(v18)
local v19 = table.freeze
local v20 = {
	["fire"] = table.freeze({
		["colors"] = nil,
		["rate"] = 26,
		["size"] = 0.9,
		["light"] = "#FF8A2B",
		["colors"] = { "#FFB000", "#FF8A2B", "#C75F12" }
	}),
	["poison"] = table.freeze({
		["color"] = "#A86BE0",
		["rate"] = 8,
		["size"] = 0.35
	})
}
v4.status = v19(v20)
v4.budgets = table.freeze({
	["High"] = {
		["flying"] = 32,
		["stuck"] = 25,
		["ragdolls"] = 4,
		["impacts"] = 24,
		["trails"] = true,
		["statusFx"] = true,
		["drawRange"] = 500,
		["slideDust"] = 8,
		["leafBursts"] = 10,
		["leafCount"] = 14
	},
	["Mid"] = {
		["flying"] = 32,
		["stuck"] = 25,
		["ragdolls"] = 4,
		["impacts"] = 16,
		["trails"] = true,
		["statusFx"] = true,
		["drawRange"] = 450,
		["slideDust"] = 6,
		["leafBursts"] = 8,
		["leafCount"] = 12
	},
	["Low"] = {
		["flying"] = 20,
		["stuck"] = 12,
		["ragdolls"] = 3,
		["impacts"] = 10,
		["trails"] = true,
		["statusFx"] = true,
		["drawRange"] = 350,
		["slideDust"] = 4,
		["leafBursts"] = 5,
		["leafCount"] = 8
	},
	["Potato"] = {
		["flying"] = 12,
		["stuck"] = 8,
		["ragdolls"] = 2,
		["impacts"] = 6,
		["trails"] = false,
		["statusFx"] = false,
		["drawRange"] = 250,
		["slideDust"] = 0,
		["leafBursts"] = 3,
		["leafCount"] = 5
	}
})
v4.phoneCaps = table.freeze({
	["ragdolls"] = 3
})
local v21 = table.freeze
local v22 = {
	["base"] = 16,
	["jumpPower"] = 46,
	["raise"] = 0.7,
	["aim"] = 0.85,
	["eat"] = 0.6,
	["sprint"] = 1.4,
	["stagger"] = nil,
	["spur"] = nil,
	["follow"] = nil,
	["slide"] = nil,
	["stagger"] = table.freeze({
		["mult"] = 0.5,
		["seconds"] = 0.5
	}),
	["spur"] = table.freeze({
		["mult"] = 1.08,
		["seconds"] = 1.5
	}),
	["follow"] = table.freeze({
		["mult"] = 0.8,
		["seconds"] = 0.35
	}),
	["slide"] = table.freeze({
		["peak"] = 1.9,
		["tail"] = 0.73,
		["power"] = 3,
		["slideS"] = 0.6,
		["standS"] = 0.2,
		["cooldownS"] = 0.4,
		["maxSpeed"] = 46,
		["minShare"] = 0.7,
		["steer"] = 0.25,
		["airGrace"] = 0.2,
		["startSlack"] = nil,
		["aheadSlack"] = 0.05,
		["gapSlack"] = 0.15,
		["breaks"] = nil,
		["walk"] = nil,
		["slope"] = nil,
		["startSlack"] = table.freeze({
			["min"] = 0.25,
			["max"] = 0.6,
			["pingAdd"] = 0.1
		}),
		["breaks"] = table.freeze({
			["slow"] = true,
			["stagger"] = true
		}),
		["walk"] = table.freeze({
			["peak"] = 1.8,
			["tail"] = 0.78,
			["slideS"] = 0.4,
			["standS"] = 0.15
		}),
		["slope"] = table.freeze({
			["gravity"] = 80,
			["minSine"] = 0.06,
			["decay"] = 14,
			["stretch"] = 2,
			["minRate"] = 0.25,
			["climb"] = 1.5,
			["maxRate"] = 1.6,
			["extendS"] = 0.9,
			["shortenS"] = 0.25,
			["top"] = 2.2,
			["maxSpeed"] = 52,
			["castDown"] = 6,
			["smoothS"] = 0.08
		})
	})
}
v4.movement = v21(v22)
v4.carry = table.freeze({
	["hands"] = 1.05,
	["food"] = 1,
	["tool"] = 1
})
local v23 = table.freeze
local v24 = {
	["hip"] = -1,
	["crawl"] = 0.35,
	["downS"] = 0.45,
	["upS"] = 0.35,
	["toggleS"] = 0.8,
	["gapSlack"] = 0.15,
	["originSlack"] = 1,
	["headroom"] = 5,
	["overhangLift"] = 1.15,
	["spread"] = 0.6,
	["waterDepth"] = 1.5,
	["bumpers"] = nil,
	["eyePull"] = 0.3,
	["keys"] = nil
}
local v25 = table.freeze
local v26 = {
	["folder"] = "SgProneBumpers",
	["a"] = nil,
	["c"] = nil,
	["a"] = table.freeze({
		["size"] = nil,
		["up"] = -0.4,
		["size"] = table.freeze({ 2, 0.9, 3 })
	}),
	["c"] = table.freeze({
		["size"] = nil,
		["up"] = 0.25,
		["size"] = table.freeze({ 2, 0.9, 5.2 })
	})
}
v24.bumpers = v25(v26)
v24.keys = table.freeze({
	["keyboard"] = "Z",
	["gamepad"] = "DPadRight"
})
v4.prone = v23(v24)
v4.knockback = table.freeze({
	["snowman"] = nil,
	["holdS"] = 0.25,
	["maxForce"] = 9000,
	["shot"] = nil,
	["scale"] = nil,
	["cap"] = nil,
	["keep"] = 1,
	["relock"] = nil,
	["shove"] = nil,
	["travelS"] = 0.3,
	["margin"] = 1.2,
	["snowman"] = table.freeze({
		["horizontal"] = 10,
		["up"] = 4
	}),
	["shot"] = table.freeze({
		["base"] = 5,
		["perHp"] = 0.4117647058823529,
		["max"] = 20,
		["up"] = 4
	}),
	["scale"] = table.freeze({
		["horizontal"] = 1.4,
		["up"] = 1
	}),
	["cap"] = table.freeze({
		["horizontal"] = 36,
		["up"] = 18
	}),
	["relock"] = table.freeze({
		["withinS"] = 0.4,
		["holdS"] = 0.1
	}),
	["shove"] = table.freeze({
		["holdS"] = 0.12
	})
})
v4.health = table.freeze({
	["tickS"] = 0.25,
	["lastAttackerS"] = 10,
	["glanceShare"] = 0.3,
	["dotNumberS"] = 1,
	["regen"] = nil,
	["regen"] = table.freeze({
		["perS"] = 4,
		["afterS"] = 10
	})
})
v4.taken = table.freeze({
	["mult"] = 0.85,
	["exempt"] = nil,
	["exempt"] = table.freeze({
		["execute"] = true,
		["lightning"] = true,
		["pit"] = true,
		["falcon"] = true
	})
})
v4.fall = table.freeze({
	["sampleHz"] = 20,
	["window"] = 0.2,
	["detectLag"] = 0.1,
	["margin"] = 1.1,
	["marginAdd"] = 3,
	["corroborate"] = 0.8,
	["trust"] = 0.75,
	["trustSlack"] = 3,
	["waterDepth"] = 4,
	["probe"] = 0.6,
	["minSpeed"] = 60
})
local v27 = table.freeze
local v28 = {
	["sword"] = nil,
	["spear"] = nil,
	["dagger"] = nil,
	["hands"] = nil,
	["release"] = nil,
	["throw"] = nil,
	["puff"] = nil,
	["hurt"] = nil,
	["hurtDot"] = 0.25,
	["hurtKick"] = nil,
	["hurtSound"] = nil,
	["kickSum"] = nil,
	["cuts"] = nil,
	["fistSwing"] = nil,
	["bowFov"] = -8,
	["bowLook"] = 0.75,
	["killStreakS"] = 10,
	["kill"] = nil,
	["killFov"] = nil,
	["killDing"] = nil,
	["killSounds"] = nil,
	["killOnceS"] = 1.5,
	["lethalSlack"] = 0.5,
	["plunge"] = nil,
	["sword"] = table.freeze({ 1.6, 0.9, 1.4 }),
	["spear"] = table.freeze({ 2.4, 0.4, 0.7 }),
	["dagger"] = table.freeze({ 0.9, 0.5, 0.8 }),
	["hands"] = table.freeze({ 1, 0.4, 0.6 }),
	["release"] = table.freeze({ 0.6, 0, 0 }),
	["throw"] = table.freeze({ 0.8, 0, 0 }),
	["puff"] = table.freeze({ 0.3, 0, 0 }),
	["hurt"] = table.freeze({ -1.6, 0.8, 1.2 }),
	["hurtKick"] = table.freeze({
		["pitch"] = 1.8,
		["yaw"] = 1.5,
		["roll"] = 2,
		["tilt"] = 0.9,
		["per"] = 22,
		["least"] = 0.6,
		["most"] = 1.5,
		["near"] = 0.5,
		["sure"] = 0.2
	}),
	["hurtSound"] = table.freeze({
		["from"] = 5,
		["to"] = 40,
		["volume"] = nil,
		["pitch"] = nil,
		["volume"] = table.freeze({ 0.75, 1.2 }),
		["pitch"] = table.freeze({ 1.08, 0.92 })
	}),
	["kickSum"] = table.freeze({
		["most"] = 3.5,
		["fade"] = 10
	}),
	["cuts"] = table.freeze({
		["sword"] = table.freeze({ table.freeze({ 1.9, -0.2, 0.5 }), table.freeze({ 1.4, -1, 1.4 }) }),
		["dagger"] = table.freeze({ table.freeze({ 1, 0, 0.2 }), table.freeze({ 0.8, -0.6, 0.7 }) }),
		["hands"] = table.freeze({ table.freeze({ 1, -0.4, 0.6 }), table.freeze({ 1, 0.4, -0.6 }) })
	}),
	["fistSwing"] = table.freeze({
		["punch"] = table.freeze({ -0.5, -0.4, 0.4 }),
		["punchL"] = table.freeze({ -0.5, 0.4, -0.4 })
	}),
	["kill"] = table.freeze({ 2.6, 1.4, 2.2 }),
	["killFov"] = table.freeze({
		["degrees"] = -7,
		["inS"] = 0.05,
		["holdS"] = 0.12,
		["outS"] = 0.35
	}),
	["killDing"] = table.freeze({
		1,
		1.12,
		1.25,
		1.33,
		1.41,
		1.5
	}),
	["killSounds"] = table.freeze({
		"KillStreak1",
		"KillStreak2",
		"KillStreak3",
		"KillStreak4",
		"KillStreak5",
		"KillStreak6"
	}),
	["plunge"] = table.freeze({ 3.2, 0, 1.6 })
}
v4.feel = v27(v28)
v4.bow = table.freeze({
	["walkSpread"] = 0.6,
	["airSpread"] = 2.5,
	["walkSpeed"] = 4
})
v4.zero = table.freeze({
	["enabled"] = true,
	["range"] = 150,
	["minRange"] = 6,
	["sight"] = nil,
	["sight"] = table.freeze({
		["arrow"] = 60,
		["dart"] = 50,
		["spear"] = 40,
		["snowball"] = 30
	})
})
v4.blowgun = table.freeze({
	["lowerS"] = 0.3
})
local v29 = table.freeze
local v30 = {
	["style"] = nil,
	["look"] = nil,
	["mark"] = nil,
	["chord"] = 10,
	["maxCasts"] = 16,
	["refine"] = 4,
	["fadeInS"] = 0.12,
	["style"] = table.freeze({
		["gapRatio"] = 0.15,
		["minGap"] = 0.3,
		["maxGap"] = 8,
		["dashShare"] = 0.42,
		["skip"] = 1,
		["fadeIn"] = 10,
		["fadeStart"] = 60,
		["fadeEnd"] = 130,
		["maxDashes"] = 40
	}),
	["look"] = table.freeze({
		["color"] = nil,
		["width"] = 0.0028,
		["minWidth"] = 0.004,
		["taper"] = 0.45,
		["opacity"] = 0.5,
		["levels"] = 12,
		["color"] = v1.Bone
	}),
	["mark"] = table.freeze({
		["color"] = nil,
		["radius"] = 0.011,
		["minRadius"] = 0.14,
		["maxRadius"] = 1.6,
		["inner"] = 0.6,
		["opacity"] = 0.6,
		["lift"] = 0.04,
		["color"] = v1.Bone
	})
}
v4.trajectory = v29(v30)
v4.ranges = table.freeze({
	["shotFx"] = 520,
	["impact"] = 260,
	["useFx"] = 300
})
local v31 = table.freeze
local v32 = {
	["tag"] = "Leaf",
	["passes"] = 8,
	["rays"] = 6,
	["flightPasses"] = 6,
	["sightNear"] = 3,
	["catchUpS"] = 0.03333333333333333,
	["catchUpChords"] = 12,
	["catchUpAgeS"] = 0.4,
	["burst"] = nil,
	["burst"] = table.freeze({
		["perShot"] = 2,
		["gap"] = 2.5,
		["back"] = 0.55,
		["spread"] = 40,
		["speed"] = nil,
		["lifeS"] = nil,
		["size"] = nil,
		["gravity"] = 22,
		["drag"] = 3.5,
		["shade"] = 0.78,
		["light"] = 1.18,
		["texture"] = "rbxasset://textures/particles/SquareParticle.png",
		["emitters"] = 6,
		["sound"] = "LeafPass",
		["speed"] = table.freeze({
			["min"] = 5,
			["max"] = 11
		}),
		["lifeS"] = table.freeze({
			["min"] = 0.4,
			["max"] = 0.8
		}),
		["size"] = table.freeze({
			["from"] = 0.55,
			["to"] = 0.16
		})
	})
}
v4.leaves = v31(v32)
v4.strays = table.freeze({
	["reach"] = 4.5,
	["sweepHz"] = 8,
	["max"] = 40,
	["tag"] = "StrayArrow",
	["folder"] = "StrayArrows",
	["settleS"] = 3,
	["radius"] = 3,
	["phases"] = nil,
	["phases"] = table.freeze({
		["live"] = true,
		["countdown"] = true,
		["deathmatch"] = true
	})
})
v4.dummy = table.freeze({
	["respawnS"] = 4,
	["color"] = "#ECEBE6",
	["accent"] = "#E5322D",
	["refBase"] = -900000
})
v4.groups = table.freeze({
	["loose"] = "CombatFxLoose",
	["body"] = "CombatFxBody",
	["dead"] = "CombatDead"
})
return v3(v4)