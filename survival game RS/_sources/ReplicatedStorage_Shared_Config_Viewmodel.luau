local v1 = require("./Fit")
local v2 = require("./Taunt")
local function v5(p3, p4) -- name: small
	return {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Grip",
		["left"] = "Free",
		["armR"] = nil,
		["armL"] = nil,
		["sprint"] = nil,
		["tuck"] = nil,
		["reach"] = 1,
		["pos"] = p3,
		["rot"] = p4,
		["armR"] = { 0.4, -0.78, 0.48 },
		["armL"] = { -0.4, -0.8, 0.45 },
		["sprint"] = {
			0.05,
			-0.45,
			0.2,
			-30,
			10,
			10
		},
		["tuck"] = {
			0.05,
			-0.25,
			0.3,
			20,
			0,
			10
		}
	}
end
local v6 = {
	["scale"] = 0.42,
	["kindScale"] = {
		["Hands"] = 1,
		["Sword"] = 1.1,
		["Dagger"] = 1.25,
		["Spear"] = 1,
		["Bow"] = 1,
		["Blowgun"] = 1.2,
		["Eat"] = 1.15,
		["Trap"] = 1,
		["Bush"] = 1
	},
	["touch"] = {
		["shift"] = { 0.5, 0.32, 0 }
	},
	["arms"] = {
		["size"] = 0.74,
		["length"] = 3.6,
		["grab"] = 0.32,
		["reach"] = 2.6,
		["follow"] = 0.55,
		["freeLeft"] = nil,
		["freeRight"] = nil,
		["hideWithin"] = 0.95,
		["skin"] = "EAB892",
		["shade"] = 0.88,
		["freeLeft"] = { -0.8, -2.4, -1.1 },
		["freeRight"] = { 0.8, -2.4, -1.1 }
	},
	["backR"] = { 0.25, -0.45, 0.86 },
	["backL"] = { -0.25, -0.45, 0.86 }
}
local v7 = {
	["Bow"] = {
		["right"] = { 0.38, -0.78, 0.4 },
		["left"] = { -0.15, -0.9, 0.35 }
	},
	["Blowgun"] = {
		["right"] = { 0.3, -0.9, 0.3 },
		["left"] = { -0.55, -0.75, 0.35 }
	}
}
v6.drawnArms = v7
v6.targets = {
	["mouth"] = { 0, -0.5, -0.95 },
	["point"] = { -0.45, -1, -1.9 },
	["away"] = { 0, -1.3, 0.4 }
}
v6.mouth = {
	["axis"] = nil,
	["reach"] = 0.5,
	["axis"] = { -0.25, 0.75, 0.6 }
}
local v8 = {
	["Hands"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Fist",
		["left"] = "Fist",
		["leftPos"] = nil,
		["armR"] = nil,
		["armL"] = nil,
		["sprint"] = nil,
		["pump"] = 1,
		["tuck"] = nil,
		["reach"] = 0.6,
		["pos"] = { 0.8, -1.15, -1.9 },
		["rot"] = { 10, 12, 0 },
		["leftPos"] = { -0.84, -1.21, -2 },
		["armR"] = { 0.22, -0.84, 0.5 },
		["armL"] = { -0.22, -0.84, 0.5 },
		["sprint"] = {
			0.05,
			-0.55,
			0.25,
			-20,
			0,
			0
		},
		["tuck"] = {
			0,
			-0.3,
			0.35,
			0,
			0,
			0
		}
	},
	["Sword"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Grip",
		["left"] = "Free",
		["armR"] = nil,
		["armL"] = nil,
		["sprint"] = nil,
		["tuck"] = nil,
		["reach"] = 2.6,
		["pos"] = { 1.25, -1.4, -1.95 },
		["rot"] = { -74, 60, -8 },
		["armR"] = { 0.42, -0.74, 0.53 },
		["armL"] = { -0.4, -0.8, 0.45 },
		["sprint"] = {
			0.1,
			-0.45,
			0.35,
			-24,
			-8,
			22
		},
		["tuck"] = {
			0.15,
			-0.35,
			0.55,
			55,
			10,
			25
		}
	},
	["Spear"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Grip",
		["left"] = "Free",
		["armR"] = nil,
		["armL"] = nil,
		["armLength"] = 5.2,
		["follow"] = 0.75,
		["sprint"] = nil,
		["tuck"] = nil,
		["reach"] = 2.4,
		["pos"] = { 1.15, -1, -1.7 },
		["rot"] = { 2, 4, 10 },
		["armR"] = { 0.45, -0.72, 0.53 },
		["armL"] = { -0.15, -0.95, 0.25 },
		["sprint"] = {
			0.1,
			0.35,
			0.6,
			55,
			-10,
			-30
		},
		["tuck"] = {
			0.15,
			-0.25,
			1.2,
			70,
			10,
			10
		}
	},
	["Bow"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Free",
		["left"] = "Support",
		["supportShift"] = nil,
		["armR"] = nil,
		["armL"] = nil,
		["armLength"] = 5.2,
		["follow"] = 0.3,
		["sprint"] = nil,
		["tuck"] = nil,
		["reach"] = 1.2,
		["equip"] = nil,
		["pos"] = { 2.3, -2.5, -3.45 },
		["rot"] = { -4, 20, -34 },
		["supportShift"] = { -0.26, -0.4, 0 },
		["armR"] = { 0.45, -0.75, 0.5 },
		["armL"] = { 0.75, -0.45, 0.5 },
		["sprint"] = {
			0.25,
			-0.7,
			0.5,
			-15,
			-20,
			-25
		},
		["tuck"] = {
			-0.3,
			-0.4,
			1.1,
			10,
			10,
			-30
		},
		["equip"] = {
			0.5,
			-2.4,
			0.3,
			0,
			0,
			-25
		}
	},
	["Blowgun"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Grip",
		["left"] = "Support",
		["supportShift"] = nil,
		["armR"] = nil,
		["armL"] = nil,
		["armLength"] = 5.2,
		["sprint"] = nil,
		["tuck"] = nil,
		["reach"] = 1.6,
		["pos"] = { 1, -1.2, -1.75 },
		["rot"] = { 8, 32, 0 },
		["supportShift"] = { 0, 0, -0.6 },
		["armR"] = { 0.4, -0.75, 0.5 },
		["armL"] = { -0.55, -0.7, 0.45 },
		["sprint"] = {
			-0.1,
			-0.45,
			0.3,
			-25,
			15,
			10
		},
		["tuck"] = {
			0.2,
			-0.4,
			1,
			40,
			10,
			10
		}
	},
	["Eat"] = v5({ 0.85, -1.15, -1.75 }, { -6, 25, -6 }),
	["Dagger"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Grip",
		["left"] = "Fist",
		["leftPos"] = nil,
		["armR"] = nil,
		["armL"] = nil,
		["sprint"] = nil,
		["pump"] = 1,
		["tuck"] = nil,
		["reach"] = 1.3,
		["pos"] = { 0.95, -1.1, -1.75 },
		["rot"] = { -62, 38, -12 },
		["leftPos"] = { -0.78, -1, -1.95 },
		["armR"] = { 0.3, -0.8, 0.5 },
		["armL"] = { -0.22, -0.84, 0.5 },
		["sprint"] = {
			0.05,
			-0.5,
			0.25,
			-24,
			0,
			6
		},
		["tuck"] = {
			0.1,
			-0.3,
			0.45,
			40,
			10,
			15
		}
	},
	["Trap"] = {
		["pos"] = nil,
		["rot"] = nil,
		["right"] = "Grip",
		["left"] = "Support",
		["armR"] = nil,
		["armL"] = nil,
		["armLength"] = 4.4,
		["sprint"] = nil,
		["tuck"] = nil,
		["reach"] = 1,
		["pos"] = { 1, -1.3, -2 },
		["rot"] = { 32, 0, 0 },
		["armR"] = { 0.4, -0.78, 0.5 },
		["armL"] = { -0.4, -0.78, 0.5 },
		["sprint"] = {
			0,
			-0.4,
			0.25,
			-15,
			0,
			0
		},
		["tuck"] = {
			0,
			-0.3,
			0.5,
			20,
			0,
			0
		}
	},
	["Bush"] = v5({ 0.95, -1.3, -1.85 }, { -6, 20, -10 })
}
v6.holds = v8
v6.hit = {
	["hitStop"] = 0.06,
	["kinds"] = nil,
	["rebound"] = 0.28,
	["reboundTime"] = 0.1,
	["follow"] = 0.3,
	["followTime"] = 0.18,
	["killStop"] = nil,
	["kickWait"] = 0.035,
	["kinds"] = {
		["Sword"] = 0.075,
		["Spear"] = 0.08,
		["Dagger"] = 0.045
	},
	["killStop"] = {
		["melee"] = 0.12,
		["ranged"] = 0.08
	}
}
v6.shape = {
	["coil"] = 0.12,
	["coilAt"] = 1.35,
	["follow"] = 0.14,
	["settleAt"] = 2.3,
	["holdTo"] = 2.5,
	["swordHoldTo"] = 2.55
}
v6.flourish = {
	["delay"] = 0.25,
	["clips"] = nil,
	["clips"] = {
		["Sword"] = "twirl",
		["Dagger"] = "flip",
		["Spear"] = "spin",
		["Bow"] = "flick",
		["Blowgun"] = "tap",
		["Hands"] = "crack"
	}
}
local v9 = {
	["kick"] = {
		["slashA"] = { -1.4, 0, 0 },
		["slashB"] = { -1.2, -0.8, 0.8 }
	},
	["slashA"] = {
		{
			["phase"] = 1,
			["grip"] = nil,
			["dir"] = nil,
			["edge"] = nil,
			["ease"] = "out",
			["grip"] = { 1, -0.1, -2.9 },
			["dir"] = { -0.22, 0.93, -0.3 },
			["edge"] = { -0.75, 0.15, -0.65 }
		},
		{
			["phase"] = 2,
			["grip"] = nil,
			["dir"] = nil,
			["edge"] = nil,
			["ease"] = "outQuint",
			["grip"] = { 0.6, -1.35, -3.05 },
			["dir"] = { -0.2, 0.63, -0.76 },
			["edge"] = { -0.55, -0.6, -0.55 }
		},
		{
			["phase"] = 2.35,
			["grip"] = nil,
			["dir"] = nil,
			["edge"] = nil,
			["ease"] = "outBack",
			["grip"] = { 0.55, -2.3, -2.8 },
			["dir"] = { -0.2, -0.12, -0.97 },
			["edge"] = { -0.45, -0.85, 0.25 }
		}
	},
	["slashB"] = {
		{
			["phase"] = 1,
			["grip"] = nil,
			["dir"] = nil,
			["edge"] = nil,
			["ease"] = "out",
			["grip"] = { 1.75, -0.15, -2.95 },
			["dir"] = { 0.22, 0.93, -0.3 },
			["edge"] = { -0.7, 0.15, -0.7 }
		},
		{
			["phase"] = 2,
			["grip"] = nil,
			["dir"] = nil,
			["edge"] = nil,
			["ease"] = "outQuint",
			["grip"] = { 0.8, -1.25, -3 },
			["dir"] = { -0.4, 0.56, -0.72 },
			["edge"] = { -0.6, -0.7, -0.2 }
		},
		{
			["phase"] = 2.35,
			["grip"] = nil,
			["dir"] = nil,
			["edge"] = nil,
			["ease"] = "outBack",
			["grip"] = { 0, -2.35, -2.8 },
			["dir"] = { -0.68, -0.05, -0.73 },
			["edge"] = { -0.3, -0.92, 0.35 }
		}
	}
}
v6.sword = v9
v6.spearAim = {
	["contact"] = nil,
	["depth"] = 8.4,
	["tip"] = 4.45,
	["draw"] = 2.2,
	["contact"] = { 0.85, -0.85, -3 }
}
v6.spear = {
	["kick"] = { -1.2, 0, 0 }
}
local v10 = {
	["kick"] = {
		["stab"] = { -0.6, 0, 0 },
		["slice"] = { -0.4, -0.7, 0.6 }
	}
}
local v11 = {
	["windup"] = {
		["x"] = 0.14,
		["y"] = -0.22,
		["z"] = 0.5,
		["pitch"] = 14,
		["lz"] = 0.06
	},
	["aim"] = {
		["grip"] = nil,
		["tip"] = 2.4,
		["grip"] = { 0.72, -1.2, -3 }
	},
	["contact"] = {
		["lx"] = 0.06,
		["lz"] = 0.2
	}
}
v10.stab = v11
local v12 = {
	["windup"] = {
		["x"] = 0.42,
		["y"] = 0.2,
		["z"] = 0.12,
		["yaw"] = -42,
		["roll"] = 24,
		["lz"] = 0.06
	},
	["aim"] = {
		["grip"] = nil,
		["tip"] = 2.4,
		["grip"] = { 1.05, -0.9, -2.9 }
	},
	["contact"] = {
		["lz"] = 0.18
	}
}
v10.slice = v12
v6.dagger = v10
v6.places = {
	["Trap"] = {
		["clip"] = "place",
		["seconds"] = 0.55,
		["goneAt"] = 0.32
	},
	["Bush"] = {
		["clip"] = "plant",
		["seconds"] = 0.5,
		["goneAt"] = 0.28
	}
}
v6.handsUp = {
	["inS"] = 0.2,
	["outS"] = 0.2,
	["pose"] = nil,
	["pose"] = {
		["rx"] = 1.5,
		["ry"] = 3.4,
		["rz"] = -1.7,
		["lx"] = -1.5,
		["ly"] = 3.4,
		["lz"] = -1.7,
		["rBack"] = 0.75,
		["lBack"] = 0.75
	}
}
v6.zip = {
	["inS"] = 0.2,
	["outS"] = 0.25,
	["pose"] = nil,
	["pose"] = {
		["rx"] = 0.45,
		["ry"] = 4,
		["rz"] = -1.8,
		["lx"] = -0.4,
		["ly"] = 4,
		["lz"] = -1.7,
		["rBack"] = 1,
		["lBack"] = 1
	}
}
local v13 = {
	["Bow"] = {
		["held"] = {
			["twist"] = -76
		},
		["rest"] = {
			["x"] = -2,
			["y"] = 2.21,
			["z"] = -1.03,
			["twist"] = 21,
			["yaw"] = -20
		}
	}
}
v6.prone = v13
v6.climb = {
	["seconds"] = 0.8,
	["goneAt"] = 0.12,
	["backAt"] = 0.7,
	["dip"] = nil,
	["reach"] = nil,
	["pull"] = 1.3,
	["dip"] = {
		["y"] = -1.3,
		["pitch"] = -40
	},
	["reach"] = { 0.15, 2.4, -1.5 }
}
v6.plunge = {
	["hitStop"] = 0.14,
	["fov"] = nil,
	["fov"] = {
		["degrees"] = -8,
		["inS"] = 0.04,
		["holdS"] = 0.1,
		["outS"] = 0.35
	}
}
local v14 = {
	["from"] = 1.15,
	["to"] = 2.35,
	["lifetime"] = 0.14,
	["alpha0"] = 0.35,
	["colors"] = nil,
	["kinds"] = nil,
	["secret"] = nil,
	["colors"] = {
		["default"] = "FBF6E8",
		["construct"] = "F6DCD8",
		["legendary"] = "F2C85B",
		["secret"] = "FF2D55",
		["tiers"] = nil,
		["tiers"] = {
			["RARE"] = "4D9DE0",
			["EPIC"] = "A86BE0"
		}
	},
	["kinds"] = { "Sword", "Dagger" },
	["secret"] = {
		["lifetime"] = 0.24,
		["alpha0"] = 0.12,
		["width"] = 1.6
	}
}
v6.trails = v14
v6.sparkle = 4
v6.sparkleSecret = 12
v6.bowAim = {
	["launch"] = nil,
	["converge"] = 24,
	["cant"] = 14,
	["restLocal"] = nil,
	["hand"] = nil,
	["launch"] = { 0.69, -0.39, -1.45 },
	["restLocal"] = { -0.06, 0.06, 0 },
	["hand"] = { -0.05, -0.25, 0.1 }
}
v6.blowAim = {
	["mouth"] = nil,
	["mouthLocal"] = nil,
	["converge"] = 24,
	["rightAway"] = 1,
	["leftBack"] = 0.5,
	["mouth"] = { 0.45, -0.8, -0.5 },
	["mouthLocal"] = { 0, 0, 0.42 }
}
v6.bow = {
	["rise"] = 0.3,
	["reach"] = 0.18,
	["pullFrom"] = 0.12,
	["letGo"] = 0.15,
	["holdFree"] = 2,
	["tremorFrom"] = 0.004,
	["tremorTo"] = 0.02,
	["tremorGrow"] = 3,
	["tremorHz"] = 9,
	["snap"] = 0.05,
	["lower"] = 0.25,
	["settle"] = 0.5,
	["settleDelay"] = 0.2,
	["drawStuds"] = 1.35,
	["thrum"] = nil,
	["thrum"] = {
		["amplitude"] = -0.07,
		["decay"] = 0.08,
		["hz"] = 16,
		["seconds"] = 0.3,
		["least"] = -0.1
	}
}
v6.lengths = {
	["draw"] = 0.75,
	["nock"] = 0.35,
	["raise"] = 0.18,
	["eat"] = 1
}
v6.strike = {
	["Hands"] = 0.05,
	["Sword"] = 0.05,
	["Spear"] = 0.045,
	["Dagger"] = 0.045
}
v6.equipS = {
	["Hands"] = 0.2,
	["Eat"] = 0.25
}
v6.unequipS = {
	["Hands"] = 0.12,
	["Eat"] = 0.15
}
v6.sway = {
	["spring"] = nil,
	["gain"] = 0.42,
	["cap"] = 0.5,
	["limit"] = 0.075,
	["roll"] = 0.5,
	["shift"] = 0.35,
	["calm"] = 0.8,
	["spring"] = {
		["frequency"] = 5.2,
		["damping"] = 0.62
	}
}
v6.bob = {
	["size"] = nil,
	["walkSpeed"] = 16,
	["stride"] = 4.6,
	["max"] = 1.7,
	["amount"] = nil,
	["size"] = {
		0.025,
		0.035,
		0,
		0.7,
		0.7,
		1.2
	},
	["amount"] = {
		["frequency"] = 4,
		["damping"] = 1
	}
}
v6.breathe = {
	["y"] = 0.009,
	["pitch"] = 0.006,
	["roll"] = 0.004,
	["period"] = 3.4
}
v6.strafe = {
	["spring"] = nil,
	["roll"] = 0.05,
	["shift"] = 0.03,
	["speed"] = 16,
	["spring"] = {
		["frequency"] = 5,
		["damping"] = 0.8
	}
}
v6.posture = {
	["sprint"] = nil,
	["pump"] = nil,
	["aimBelow"] = 0.1,
	["minSpeed"] = 2,
	["slide"] = nil,
	["sprint"] = {
		["frequency"] = 4,
		["damping"] = 0.9
	},
	["pump"] = { 0, 0.09, -0.16 },
	["slide"] = {
		0.08,
		-0.3,
		0.16,
		-12,
		0,
		8
	}
}
v6.air = {
	["spring"] = nil,
	["float"] = 0.004,
	["floatMax"] = 0.13,
	["pitch"] = 0.35,
	["jump"] = -0.07,
	["spring"] = {
		["frequency"] = 3.6,
		["damping"] = 0.55
	}
}
v6.land = {
	["perSpeed"] = 0.004,
	["cap"] = 0.25,
	["roll"] = 0.06,
	["pitch"] = 0.02,
	["spring"] = nil,
	["minFall"] = 10,
	["spring"] = {
		["frequency"] = 6,
		["damping"] = 0.55
	}
}
v6.impulse = {
	["spring"] = nil,
	["equip"] = nil,
	["hurt"] = nil,
	["hurtPer"] = 25,
	["hurtMax"] = 1.6,
	["spring"] = {
		["frequency"] = 7,
		["damping"] = 0.4
	},
	["equip"] = {
		0,
		-0.06,
		0.02,
		-4.6,
		0,
		1.7
	},
	["hurt"] = {
		0.08,
		-0.14,
		0.16,
		-8.5,
		4,
		7
	}
}
v6.tuck = {
	["margin"] = 0.3,
	["full"] = 0.65,
	["rise"] = nil,
	["fall"] = nil,
	["every"] = 2,
	["rise"] = {
		["frequency"] = 9,
		["damping"] = 1
	},
	["fall"] = {
		["frequency"] = 3.2,
		["damping"] = 1
	}
}
v6.fov = {
	["reference"] = 80,
	["follow"] = 1
}
v6.fit = {
	["Longbow"] = 0.72,
	["BushBundle"] = 0.85
}
v6.equip = {
	["from"] = nil,
	["share"] = 0.85,
	["seat"] = 0.85,
	["from"] = {
		0.2,
		-2.2,
		0.3,
		-60,
		0,
		25
	}
}
v6.blend = 0.08
v6.consume = {
	["wait"] = 1.2
}
local v15 = { -1.5, -0.9, -0.15 }
local function v17(p16) -- name: cheer
	return {
		["frame"] = "torso",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["lean"] = 7,
		["head"] = 14,
		["swing"] = 0,
		["rate"] = 9,
		["a"] = { 0.88, 1.93, -0.06 },
		["rot"] = p16,
		["o"] = { -1.38, 1.88, -0.18 }
	}
end
local v18 = {
	["lod"] = nil,
	["arm"] = nil,
	["walk"] = nil,
	["run"] = nil,
	["drawn"] = nil,
	["motion"] = nil,
	["rates"] = nil,
	["teleport"] = 150,
	["velocity"] = nil,
	["itemScales"] = nil,
	["bow"] = nil,
	["equipS"] = 0.25,
	["moves"] = nil,
	["shape"] = nil,
	["trails"] = nil,
	["sparkle"] = nil,
	["conceal"] = nil,
	["trees"] = nil,
	["flinch"] = nil,
	["cheer"] = nil,
	["loops"] = nil,
	["snare"] = nil,
	["perch"] = nil,
	["slide"] = nil,
	["holds"] = nil,
	["poses"] = nil,
	["lod"] = {
		["near"] = 60,
		["nearPhone"] = 35,
		["mid"] = 150,
		["midPhone"] = 100,
		["far"] = 300,
		["hysteresis"] = 0.08,
		["selectRate"] = 8,
		["nearCaps"] = nil,
		["midCaps"] = nil,
		["rigCaps"] = nil,
		["budgetMs"] = nil,
		["shedAbove"] = 0.92,
		["growBelow"] = 0.6,
		["adjustEvery"] = 0.5,
		["minNear"] = 4,
		["midEvery"] = 2,
		["farEvery"] = 3,
		["tweenMaxTurn"] = 50,
		["placeTolerance"] = 0.0003333333333333333,
		["forgetAfter"] = 2,
		["viewMarginDeg"] = 25,
		["viewRadius"] = 4,
		["nearCaps"] = {
			["High"] = 24,
			["Mid"] = 16,
			["Low"] = 12,
			["Potato"] = 8
		},
		["midCaps"] = {
			["High"] = 24,
			["Mid"] = 20,
			["Low"] = 16,
			["Potato"] = 8
		},
		["rigCaps"] = {
			["High"] = 24,
			["Mid"] = 24,
			["Low"] = 16,
			["Potato"] = 12
		},
		["budgetMs"] = {
			["High"] = 1.2,
			["Mid"] = 1.2,
			["Low"] = 0.8,
			["Potato"] = 0.6
		}
	},
	["arm"] = {
		["hand"] = 0.85,
		["pivotPitch"] = nil,
		["protract"] = nil,
		["maxStretch"] = 1.45,
		["stretchEpsilon"] = 0.004,
		["stretchFrom"] = 0.12,
		["stretchFull"] = 0.2,
		["queryTo"] = 0.25,
		["pivotPitch"] = { 0, 0.5, 0 },
		["protract"] = { 0.15, 0, -0.4 }
	},
	["walk"] = {
		["amp"] = 0.9,
		["ampPow"] = 0.5,
		["maxAmp"] = 1,
		["easeIn"] = 3,
		["linear"] = 0.7,
		["match"] = 0.88,
		["maxRate"] = 3,
		["armAmp"] = 0.55,
		["dip"] = 1.2,
		["fullSpeed"] = 16,
		["standBelow"] = 0.6,
		["lean"] = -3
	},
	["run"] = {
		["from"] = 19,
		["to"] = 24,
		["lean"] = -9,
		["armAmp"] = 0.85
	},
	["drawn"] = {
		["stride"] = 0.45,
		["drop"] = -0.12
	}
}
local v19 = {
	["air"] = {
		["up"] = 24,
		["down"] = 18,
		["sprint"] = 1.4,
		["contact"] = 8,
		["still"] = 0.15,
		["fallAt"] = -8,
		["hand"] = 0.3,
		["tuck"] = 16
	},
	["land"] = {
		["from"] = 22,
		["full"] = 70,
		["least"] = 0.35,
		["seconds"] = 0.28,
		["drop"] = -0.6,
		["stride"] = 46,
		["legs"] = 6,
		["lean"] = -14,
		["head"] = -9,
		["hand"] = -0.35,
		["dust"] = 55
	},
	["strafe"] = {
		["from"] = 1,
		["over"] = 3,
		["rate"] = 12,
		["hips"] = 0.45,
		["most"] = 38,
		["total"] = 65,
		["stride"] = 0.3,
		["roll"] = 4,
		["hands"] = 0.5,
		["handRate"] = 20,
		["backBelow"] = -0.42,
		["backAbove"] = -0.09,
		["busy"] = 0.35
	},
	["push"] = {
		["full"] = 11,
		["most"] = 40,
		["rateIn"] = 16,
		["rateOut"] = 7,
		["start"] = 10,
		["stop"] = 11,
		["side"] = 5,
		["brace"] = 20
	},
	["turn"] = {
		["most"] = 540,
		["rate"] = 14,
		["bank"] = 9,
		["bankAt"] = 150,
		["bankSpeed"] = 22,
		["trail"] = 0.05,
		["trailMost"] = 12,
		["below"] = 2,
		["from"] = 60,
		["rateIn"] = 20,
		["rateOut"] = 18,
		["step"] = 13,
		["every"] = 45,
		["stepsMost"] = 6,
		["feet"] = 0.7
	},
	["idle"] = {
		["rateIn"] = 4,
		["rateOut"] = 12,
		["below"] = 0.6,
		["every"] = nil,
		["roll"] = 3,
		["twist"] = 5,
		["shift"] = 0.1,
		["lift"] = 0.026,
		["leg"] = 6,
		["breath"] = 0.028,
		["hand"] = 0.03,
		["lookEvery"] = nil,
		["lookRate"] = 7,
		["ahead"] = 0.3,
		["chest"] = 0.25,
		["chestRate"] = 2.5,
		["look"] = nil,
		["plate"] = nil,
		["every"] = { 4.5, 6.5 },
		["lookEvery"] = { 1.6, 4.2 },
		["look"] = {
			["yaw"] = 12,
			["down"] = -3,
			["up"] = 4
		},
		["plate"] = {
			["yaw"] = 40,
			["down"] = -6,
			["up"] = 8
		}
	}
}
v18.motion = v19
v18.rates = {
	["pitch"] = 18,
	["speed"] = 10,
	["pose"] = 9,
	["turn"] = 6
}
v18.velocity = {
	["stillBelow"] = 0.3,
	["movedAbove"] = 3
}
v18.itemScales = {
	["Hands"] = 1,
	["Sword"] = 1.3,
	["Dagger"] = 1.45,
	["Spear"] = 1.2,
	["Bow"] = 1.25,
	["Blowgun"] = 1.25,
	["Eat"] = 1.4,
	["Trap"] = 1.3,
	["Bush"] = 1.25
}
v18.bow = {
	["drawScale"] = 0.8,
	["drawStuds"] = 1.2,
	["steadyDraw"] = 0.6
}
v18.moves = {
	["release"] = 0.32,
	["puff"] = 0.26,
	["throw"] = 0.42,
	["recoil"] = 0.2,
	["bite"] = 0.4,
	["follow"] = 2.3,
	["handover"] = 0.1,
	["maxAge"] = 1.5,
	["flinch"] = 0.3,
	["flinchHeavy"] = 0.45,
	["flourish"] = 0.6,
	["place"] = 0.6,
	["plungeHit"] = 0.45,
	["throwGone"] = 0.02,
	["placeGone"] = 0.22
}
v18.shape = {
	["coil"] = 0.1,
	["coilAt"] = 1.35,
	["holdTo"] = 2.5
}
local v20 = {
	["from"] = 1.15,
	["to"] = 2.35,
	["lifetime"] = 0.18,
	["alpha0"] = 0.45,
	["colors"] = nil,
	["kinds"] = nil,
	["secret"] = nil,
	["moves"] = nil,
	["plungeS"] = 0.2,
	["caps"] = nil,
	["colors"] = {
		["default"] = "FBF6E8",
		["construct"] = "F6DCD8",
		["legendary"] = "F2C85B",
		["secret"] = "FF2D55",
		["tiers"] = nil,
		["tiers"] = {
			["RARE"] = "4D9DE0",
			["EPIC"] = "A86BE0"
		}
	},
	["kinds"] = { "Sword", "Dagger", "Spear" },
	["secret"] = {
		["lifetime"] = 0.3,
		["alpha0"] = 0.2,
		["width"] = 1.7
	},
	["moves"] = {
		"Slash",
		"SlashB",
		"Stab",
		"Slice",
		"Thrust"
	},
	["caps"] = {
		["High"] = 16,
		["Mid"] = 12,
		["Low"] = 8,
		["Potato"] = 0
	}
}
v18.trails = v20
v18.sparkle = {
	["held"] = 4,
	["worn"] = 2,
	["secretHeld"] = 12,
	["secretWorn"] = 6,
	["caps"] = nil,
	["caps"] = {
		["High"] = 10,
		["Mid"] = 6,
		["Low"] = 3,
		["Potato"] = 0
	}
}
v18.conceal = {
	["fadeOutS"] = 0.25,
	["fadeInS"] = 0.12,
	["ghost"] = 0.55
}
v18.trees = {
	["climbLoop"] = 0.4,
	["lift"] = true,
	["plungeKinds"] = nil,
	["plungeKinds"] = {
		"Hands",
		"Sword",
		"Dagger",
		"Spear"
	}
}
v18.flinch = {
	["light"] = nil,
	["heavy"] = nil,
	["gapS"] = 0.15,
	["flourishDelay"] = 0.25,
	["light"] = {
		["lean"] = 14,
		["twist"] = 14,
		["head"] = -16,
		["drop"] = -0.1,
		["arms"] = 0.25,
		["headS"] = 0.033,
		["bodyS"] = 0.06,
		["holdS"] = 0.06
	},
	["heavy"] = {
		["lean"] = 24,
		["twist"] = 20,
		["head"] = -24,
		["drop"] = -0.18,
		["arms"] = 0.4,
		["stride"] = -12,
		["legs"] = 15,
		["headS"] = 0.04,
		["bodyS"] = 0.075,
		["holdS"] = 0.08
	}
}
v18.cheer = {
	["pitch"] = 6,
	["pump"] = nil,
	["pump"] = { -0.22, -0.63, -0.82 }
}
v18.loops = {
	["Eat"] = 1.7,
	["Cheer"] = 0.7,
	["Taunt"] = nil,
	["Taunt"] = v2.music.loopS
}
v18.snare = {
	["loopS"] = 0.55,
	["stride"] = -16,
	["tug"] = 8,
	["yank"] = 9,
	["twist"] = 14
}
v18.perch = {
	["stillBelow"] = 3,
	["level"] = 4
}
v18.slide = {
	["airUp"] = 8,
	["airDown"] = 20
}
local v21 = {
	["Hands"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["o"] = nil,
		["rot"] = nil,
		["swing"] = 1,
		["rate"] = 12,
		["a"] = { 1.5, -0.82, -0.28 },
		["o"] = { -1.5, -0.82, -0.28 },
		["rot"] = { 0, 0, 0 }
	},
	["Sword"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["swing"] = 1,
		["carry"] = 0.35,
		["rate"] = 12,
		["a"] = { 1.5, -0.72, -0.57 },
		["rot"] = { -58, -6, 0 },
		["o"] = v15
	},
	["Spear"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["swing"] = 1,
		["carry"] = 0.35,
		["rate"] = 12,
		["a"] = { 1.5, -0.53, -0.87 },
		["rot"] = { 78, 0, -3 },
		["o"] = v15
	},
	["Bow"] = {
		["anchor"] = "Left",
		["socket"] = "Support",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["swing"] = 1,
		["carry"] = 0.3,
		["rate"] = 12,
		["arrow"] = true,
		["a"] = { 0.9, 0, -0.65 },
		["rot"] = { 0, 0, -12 },
		["o"] = v15
	},
	["Blowgun"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = "support",
		["swing"] = 0.3,
		["carry"] = 0.3,
		["rate"] = 12,
		["a"] = { 0.75, -0.4, -1 },
		["rot"] = { -20, 20, 0 }
	},
	["Eat"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["swing"] = 1,
		["rate"] = 12,
		["a"] = { 0.9, -0.35, -0.8 },
		["rot"] = { -10, 20, 0 },
		["o"] = v15
	},
	["Dagger"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["lean"] = -6,
		["swing"] = 0.6,
		["carry"] = 0.3,
		["rate"] = 12,
		["a"] = { 1.2, -0.62, -0.75 },
		["rot"] = { -78, -8, 0 },
		["o"] = { -0.62, 0.12, -1.05 }
	},
	["Trap"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = "support",
		["swing"] = 0.3,
		["carry"] = 0.3,
		["rate"] = 12,
		["a"] = { 0.95, -0.7, -0.95 },
		["rot"] = { 18, 0, 0 }
	},
	["Bush"] = {
		["anchor"] = "Right",
		["socket"] = "Grip",
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["swing"] = 1,
		["carry"] = 0.35,
		["rate"] = 12,
		["a"] = { 1.05, -0.45, -0.7 },
		["rot"] = { -12, 15, 0 },
		["o"] = v15
	}
}
v18.holds = v21
local v22 = {
	["Draw"] = {
		["a"] = nil,
		["rot"] = nil,
		["o"] = nil,
		["twist"] = 70,
		["headYaw"] = -62,
		["swing"] = 0,
		["rate"] = 16,
		["a"] = { 1, 0.55, -3.2 },
		["rot"] = { 0, 0, 0 },
		["o"] = {
			["sock"] = "Nock"
		}
	}
}
local v23 = {
	["pin"] = nil,
	["rot"] = nil,
	["o"] = "support",
	["head"] = -4,
	["swing"] = 0,
	["rate"] = 16,
	["pin"] = {
		["sock"] = "Mouth",
		["at"] = nil,
		["at"] = { 0.12, 1.22, -0.6 }
	},
	["rot"] = { 0, 0, 0 }
}
v22.Blow = v23
v22.Raise = {
	["a"] = nil,
	["rot"] = nil,
	["o"] = nil,
	["lean"] = 6,
	["twist"] = -18,
	["swing"] = 0,
	["rate"] = 14,
	["a"] = { 0.95, 1.1, -0.7 },
	["rot"] = { 22, 0, 0 },
	["o"] = { -0.4, 0.35, -2.2 }
}
local v24 = {
	["pin"] = nil,
	["rot"] = nil,
	["o"] = nil,
	["head"] = -8,
	["swing"] = 0.3,
	["rate"] = 14,
	["pin"] = {
		["sock"] = "Mouth",
		["at"] = nil,
		["at"] = { 0.2, 1.2, -0.75 }
	},
	["rot"] = { 20, 15, 0 },
	["o"] = v15
}
v22.Eat = v24
v22.Crouch = {
	["legs"] = 70,
	["drop"] = -1.35,
	["lean"] = -10,
	["head"] = 8,
	["swing"] = 0,
	["rate"] = 10
}
v22.Climb = {
	["frame"] = "torso",
	["a"] = nil,
	["o"] = nil,
	["lean"] = -8,
	["legs"] = 35,
	["head"] = 16,
	["swing"] = 0,
	["rate"] = 14,
	["a"] = { 0.6, 2.1, -1 },
	["o"] = { -0.6, 1.5, -1 }
}
v22.PlungeReady = {
	["frame"] = "torso",
	["a"] = nil,
	["rot"] = nil,
	["o"] = "support",
	["lean"] = 10,
	["legs"] = 30,
	["head"] = -20,
	["swing"] = 0,
	["rate"] = 14,
	["fadeArms"] = true,
	["a"] = { 0.35, 0.9, -1.2 },
	["rot"] = { -150, 0, 0 }
}
v22.PlungeReadyLong = {
	["frame"] = "torso",
	["a"] = nil,
	["rot"] = nil,
	["o"] = "support",
	["lean"] = 10,
	["legs"] = 30,
	["head"] = -20,
	["swing"] = 0,
	["rate"] = 14,
	["fadeArms"] = true,
	["a"] = { 0.45, 1, -1 },
	["rot"] = { -60, 0, 0 }
}
v22.Snared = {
	["frame"] = "torso",
	["o"] = nil,
	["legs"] = 10,
	["drop"] = -0.08,
	["lean"] = -18,
	["head"] = -20,
	["rate"] = 12,
	["o"] = { -0.6, -0.75, -0.6 }
}
v22.Perched = {
	["legs"] = 55,
	["drop"] = -0.85,
	["lean"] = -14,
	["head"] = -8,
	["rate"] = 8
}
v22.Rise = {
	["a"] = nil,
	["o"] = nil,
	["lean"] = -7,
	["legR"] = 46,
	["legL"] = -28,
	["rate"] = 22,
	["rateOut"] = 14,
	["a"] = { 1.7, 0.2, -0.7 },
	["o"] = { -1.7, 0.35, -0.5 }
}
v22.Fall = {
	["a"] = nil,
	["o"] = nil,
	["lean"] = 4,
	["head"] = -8,
	["legR"] = 26,
	["legL"] = -22,
	["rollR"] = 8,
	["rollL"] = 8,
	["rate"] = 14,
	["rateOut"] = 16,
	["a"] = { 1.85, 0.95, -0.2 },
	["o"] = { -1.85, 1.15, -0.1 }
}
v22.Slide = {
	["frame"] = "torso",
	["a"] = nil,
	["o"] = nil,
	["lean"] = 26,
	["drop"] = -0.7,
	["legR"] = 68,
	["rollR"] = 6,
	["legL"] = 66,
	["rollL"] = 45,
	["head"] = -4,
	["swing"] = 0,
	["gait"] = 0,
	["rate"] = 36,
	["rateOut"] = 15,
	["fadeArms"] = true,
	["a"] = { 1.05, -0.3, -1.6 },
	["o"] = { -1.75, -0.55, 0.85 }
}
v22.HandsUp = {
	["frame"] = "torso",
	["a"] = nil,
	["o"] = nil,
	["lean"] = -4,
	["head"] = 6,
	["swing"] = 0,
	["rate"] = 15,
	["rateOut"] = 15,
	["fadeArms"] = true,
	["a"] = { 1.78, 1.68, -0.34 },
	["o"] = { -1.78, 1.68, -0.34 }
}
v22.Zip = {
	["frame"] = "torso",
	["a"] = nil,
	["o"] = nil,
	["drop"] = 0.45,
	["legs"] = 12,
	["head"] = 4,
	["swing"] = 0,
	["gait"] = 0,
	["rate"] = 14,
	["rateOut"] = 12,
	["fadeArms"] = true,
	["a"] = { 0.8, 2.55, 0 },
	["o"] = { -0.8, 2.55, 0 }
}
v22.Taunt = {
	["frame"] = "torso",
	["a"] = nil,
	["o"] = nil,
	["head"] = 4,
	["swing"] = 0,
	["gait"] = 0,
	["rate"] = 12,
	["rateOut"] = 15,
	["fadeArms"] = true,
	["a"] = { 1.9, -0.2, -0.3 },
	["o"] = { -1.9, -0.2, -0.3 }
}
v22.Cheer = v17({ 8, 0, -22 })
v22.CheerLong = v17({ 98, -22, 0 })
v22.CheerBow = v17({ 98, 68, -90 })
v18.poses = v22
local v25 = {
	["yaw"] = 35,
	["wornYaw"] = 215,
	["yaws"] = nil,
	["pitch"] = -20,
	["fov"] = 30,
	["fit"] = 1.15,
	["thinRatio"] = 2.6,
	["thinFit"] = 1.02,
	["yaws"] = table.freeze({
		["vital_serum"] = 110,
		["construct_stim"] = 110
	})
}
local v26 = {
	["underHelmet"] = nil,
	["underVisor"] = nil,
	["castShadow"] = true,
	["pauldrons"] = nil,
	["armX"] = nil,
	["fit"] = nil,
	["dummy"] = nil,
	["underHelmet"] = { "HatAttachment", "HairAttachment" },
	["underVisor"] = { "FaceFrontAttachment", "FaceCenterAttachment" },
	["pauldrons"] = table.freeze({
		["PauldronL"] = "Left Arm",
		["PauldronR"] = "Right Arm"
	}),
	["armX"] = v1.r6.armX,
	["fit"] = table.freeze({
		["head"] = v1.head,
		["body"] = v1.body,
		["pauldron"] = v1.pauldron,
		["r6"] = v1.r6,
		["tolerance"] = v1.tolerance
	}),
	["dummy"] = table.freeze({
		["folder"] = "WornPreview",
		["skin"] = "#A9ABAD",
		["torso"] = "#7D8288",
		["legs"] = "#3B3F44",
		["face"] = "rbxasset://textures/face.png",
		["swing"] = nil,
		["gap"] = 4,
		["distance"] = 7,
		["swing"] = table.freeze({
			["right"] = 90,
			["left"] = 30
		})
	})
}
local v27 = {
	["trap"] = {
		["shutDeg"] = 114
	},
	["drone"] = {
		["rotorRevPerS"] = 3.5,
		["rotorPhases"] = nil,
		["clawOpenDeg"] = 35,
		["rotorPhases"] = {
			["RotorFL"] = 0,
			["RotorFR"] = 0.7853981633974483,
			["RotorBL"] = 1.5707963267948966,
			["RotorBR"] = 2.356194490192345
		}
	},
	["trail"] = {
		["lightEmission"] = 0.6,
		["widthEnd"] = 0.15,
		["baseShare"] = 0.35
	}
}
local v28 = {
	["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
	["color"] = "#F2C85B",
	["lightEmission"] = 1,
	["size"] = 0.18,
	["lifetime"] = nil,
	["speed"] = nil,
	["spread"] = 180,
	["secret"] = nil,
	["lifetime"] = { 0.45, 0.8 },
	["speed"] = { 0.15, 0.45 },
	["secret"] = {
		["color"] = "#FF2D55",
		["core"] = "#FFFFFF",
		["size"] = 0.45,
		["lifetime"] = nil,
		["speed"] = nil,
		["brightness"] = 3,
		["minScale"] = 0.8,
		["glow"] = nil,
		["lifetime"] = { 0.6, 1.1 },
		["speed"] = { 0.3, 0.8 },
		["glow"] = {
			["range"] = 9,
			["brightness"] = 3
		}
	}
}
v27.sparkle = v28
return table.freeze({
	["first"] = v6,
	["third"] = v18,
	["icon"] = v25,
	["worn"] = v26,
	["meshes"] = {
		["editable"] = false,
		["maxLive"] = 8
	},
	["models"] = v27
})