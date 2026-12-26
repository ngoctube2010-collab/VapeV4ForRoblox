local v1 = {
	["max"] = 23,
	["refBase"] = -1000,
	["kitShare"] = 0.7
}
local v2 = {
	["hz"] = 5,
	["frameBudgetMs"] = 1,
	["graceS"] = 25,
	["sightEarly"] = 30,
	["sight"] = 68,
	["sightFinal"] = 70,
	["idleSight"] = 1.25,
	["lootFirst"] = 1,
	["boldShare"] = 0.3,
	["spreadMin"] = 110,
	["spreadArc"] = 55,
	["offHeadingStuds"] = 184,
	["headingJitter"] = 20,
	["returnStuds"] = 230,
	["supplyStuds"] = 368,
	["defendReach"] = 0.75,
	["fleeBelow"] = 0.35,
	["fleeFrom"] = 24,
	["fleeStuds"] = 30,
	["fleeMemoryS"] = 8,
	["fleeMemoryStuds"] = 45,
	["eatAfterLostS"] = 5,
	["chestReach"] = 7,
	["chestPauseS"] = 1.5,
	["chestSearch"] = 368,
	["reachShare"] = 0.9,
	["vsPlayer"] = {
		["reach"] = 1.25,
		["hz"] = 10,
		["nearStuds"] = 16
	},
	["strikeConeDeg"] = 50,
	["damageMult"] = 0.75,
	["meleeHitShare"] = 0.5,
	["revengeStuds"] = 60,
	["walkSpeed"] = 16,
	["chaseSprintStuds"] = 12,
	["hiddenStuds"] = 5,
	["unreachableS"] = 8,
	["weakHoldS"] = 4,
	["wanderRadius"] = 40,
	["wanderNear"] = 103.5,
	["wanderFar"] = 299,
	["moveRefreshS"] = 0.6,
	["crowdStuds"] = 30,
	["stickStuds"] = 12,
	["maxHunters"] = 2,
	["reactFrom"] = 0.2,
	["reactTo"] = 0.45,
	["reactLeast"] = {
		["new"] = 0.25,
		["most"] = 0.2,
		["best"] = 0.15
	},
	["reactFloor"] = 0.3,
	["ranged"] = {
		["bow"] = nil,
		["blowgun"] = nil,
		["meleeWithin"] = 14,
		["meleeKeep"] = 22,
		["meleeRise"] = 8.5,
		["drawFrom"] = 0.8,
		["drawTo"] = 1,
		["pauseFrom"] = 0.5,
		["pauseTo"] = 1.3,
		["puffFrom"] = 0.85,
		["puffTo"] = 1.3,
		["leadFrom"] = 0.35,
		["leadTo"] = 0.95,
		["aimErrorDeg"] = 4.5,
		["aimErrorPerStud"] = 0.07,
		["strafeFrom"] = 1.2,
		["strafeTo"] = 2.6,
		["strafeStuds"] = 8,
		["turnResponsiveness"] = 120,
		["sightRefreshS"] = 0.4,
		["bow"] = {
			["near"] = 18,
			["far"] = 48
		},
		["blowgun"] = {
			["near"] = 12,
			["far"] = 30
		}
	},
	["eatBelow"] = 0.6,
	["safeStuds"] = 40,
	["safeS"] = 3,
	["steer"] = {
		["lookStuds"] = 6,
		["radius"] = 1,
		["ups"] = nil,
		["back"] = 1.2,
		["steepNormalY"] = 0.2,
		["partNormalY"] = 0.45,
		["angles"] = nil,
		["sideStuds"] = 8,
		["wallS"] = 0.5,
		["holdS"] = 1.2,
		["reachedStuds"] = 1.5,
		["keepDot"] = 0.3,
		["minStuds"] = 2,
		["maxRun"] = 4,
		["restS"] = 4,
		["ups"] = { 2.3, 3.9 },
		["angles"] = { 40, 75, 110 }
	},
	["ground"] = {
		["studs"] = 40,
		["everyS"] = 1,
		["reach"] = 6,
		["ammoCap"] = 24,
		["foodCap"] = 4,
		["trapCap"] = 2,
		["bushCap"] = 1
	},
	["nearChestStuds"] = 70
}
v1.brain = v2
local v3 = {
	["deckSize"] = 14
}
local v4 = {}
local v5 = {
	["name"] = "looter",
	["weight"] = 2,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.95,
	["starts"] = 0.75,
	["thirdParty"] = 0.45,
	["bold"] = 0.3,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["grace"] = nil,
	["lateHunt"] = 0.6,
	["traps"] = 0.2,
	["shy"] = { 0.15, 0.6 },
	["aggression"] = { 0.15, 0.55 },
	["lootFirst"] = { 3, 4 },
	["lootS"] = { 1.8, 3.4 },
	["cover"] = { 0.3, 0.6 },
	["shelter"] = { 0.55, 0.85 },
	["weapon"] = {
		["best"] = 5,
		["sword"] = 2,
		["spear"] = 1,
		["bow"] = 2,
		["blowgun"] = 1
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 3,
		["greedy"] = 2
	},
	["reply"] = {
		["fight"] = { 0.45, 0.6 },
		["eat"] = { 0.45, 0.65 },
		["cover"] = { 0.12, 0.25 },
		["flee"] = { 0.2, 0.35 }
	},
	["grace"] = { 24, 38 }
}
local v6 = {
	["name"] = "rusher",
	["weight"] = 2,
	["decentScale"] = 0.75,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.75,
	["starts"] = 1,
	["thirdParty"] = 0.85,
	["bold"] = 0.6,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["hunt"] = 0.3,
	["grudge"] = 0.4,
	["grace"] = nil,
	["lateHunt"] = 0.8,
	["shy"] = { 0, 0.2 },
	["aggression"] = { 0.7, 1 },
	["lootFirst"] = { 1, 2 },
	["lootS"] = { 0.4, 1.2 },
	["cover"] = { 0, 0.15 },
	["shelter"] = { 0.25, 0.5 },
	["weapon"] = {
		["best"] = 2,
		["sword"] = 4,
		["spear"] = 3,
		["bow"] = 0,
		["blowgun"] = 0
	},
	["heal"] = {
		["never"] = 2,
		["low"] = 3,
		["greedy"] = 0
	},
	["reply"] = {
		["fight"] = { 0.75, 0.95 },
		["eat"] = { 0.25, 0.4 },
		["cover"] = { 0, 0.06 },
		["flee"] = { 0.06, 0.14 }
	},
	["grace"] = { 18, 30 }
}
local v7 = {
	["name"] = "camper",
	["weight"] = 2,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.9,
	["starts"] = 0.6,
	["thirdParty"] = 0.7,
	["bold"] = 0.1,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["ambush"] = 0.3,
	["traps"] = 0.5,
	["wantsTools"] = true,
	["pressScale"] = 0.7,
	["breaks"] = nil,
	["grace"] = nil,
	["lateHunt"] = 0.45,
	["shy"] = { 0.5, 0.9 },
	["aggression"] = { 0.25, 0.65 },
	["lootFirst"] = { 2, 4 },
	["lootS"] = { 1.2, 2.6 },
	["cover"] = { 0.6, 0.9 },
	["shelter"] = { 0.85, 1 },
	["weapon"] = {
		["best"] = 2,
		["sword"] = 0,
		["spear"] = 1,
		["bow"] = 3,
		["blowgun"] = 2
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 2,
		["greedy"] = 3
	},
	["reply"] = {
		["fight"] = { 0.3, 0.45 },
		["eat"] = { 0.45, 0.65 },
		["cover"] = { 0.25, 0.4 },
		["flee"] = { 0.2, 0.35 }
	},
	["breaks"] = {
		["distract"] = 1,
		["reposition"] = 1,
		["heal"] = 3,
		["cover"] = 3,
		["walkOff"] = 3
	},
	["grace"] = { 24, 40 }
}
local v8 = {
	["name"] = "sniper",
	["weight"] = 2,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.95,
	["starts"] = 0.95,
	["thirdParty"] = 0.6,
	["bold"] = 0.25,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["grace"] = nil,
	["lateHunt"] = 0.6,
	["traps"] = 0.2,
	["shy"] = { 0.25, 0.65 },
	["aggression"] = { 0.45, 0.85 },
	["lootFirst"] = { 2, 4 },
	["lootS"] = { 0.8, 2 },
	["cover"] = { 0.5, 0.85 },
	["shelter"] = { 0.75, 1 },
	["weapon"] = {
		["best"] = 1,
		["sword"] = 0,
		["spear"] = 0,
		["bow"] = 6,
		["blowgun"] = 2
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 3,
		["greedy"] = 1
	},
	["reply"] = {
		["fight"] = { 0.45, 0.6 },
		["eat"] = { 0.35, 0.5 },
		["cover"] = { 0.2, 0.35 },
		["flee"] = { 0.15, 0.3 }
	},
	["grace"] = { 20, 34 }
}
local v9 = {
	["name"] = "coward",
	["weight"] = 1,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.85,
	["starts"] = 0.25,
	["thirdParty"] = 0.2,
	["bold"] = 0,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["pressScale"] = 0.7,
	["breaks"] = nil,
	["grace"] = nil,
	["lateHunt"] = 0.25,
	["traps"] = 0.2,
	["shy"] = { 0.75, 1 },
	["aggression"] = { 0, 0.3 },
	["lootFirst"] = { 3, 4 },
	["lootS"] = { 1.4, 3 },
	["cover"] = { 0.75, 1 },
	["shelter"] = { 0.9, 1 },
	["weapon"] = {
		["best"] = 3,
		["sword"] = 0,
		["spear"] = 0,
		["bow"] = 2,
		["blowgun"] = 2
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 1,
		["greedy"] = 4
	},
	["reply"] = {
		["fight"] = { 0.15, 0.3 },
		["eat"] = { 0.45, 0.6 },
		["cover"] = { 0.3, 0.45 },
		["flee"] = { 0.6, 0.85 }
	},
	["breaks"] = {
		["distract"] = 1,
		["reposition"] = 1,
		["heal"] = 3,
		["cover"] = 3,
		["walkOff"] = 3
	},
	["grace"] = { 28, 45 }
}
local v10 = {
	["name"] = "raider",
	["weight"] = 3,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.85,
	["starts"] = 1,
	["thirdParty"] = 1,
	["bold"] = 0.7,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["raid"] = 1,
	["hunt"] = 1,
	["sightScale"] = 1.25,
	["chaseExtra"] = 35,
	["fleeScale"] = 0.75,
	["seekChests"] = 0,
	["grudge"] = 0.6,
	["grace"] = nil,
	["shy"] = { 0, 0.15 },
	["aggression"] = { 0.85, 1 },
	["lootFirst"] = { 1, 1 },
	["lootS"] = { 0.4, 1.1 },
	["cover"] = { 0.05, 0.25 },
	["shelter"] = { 0.3, 0.55 },
	["weapon"] = {
		["best"] = 4,
		["sword"] = 3,
		["spear"] = 2,
		["bow"] = 1,
		["blowgun"] = 0
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 4,
		["greedy"] = 1
	},
	["reply"] = {
		["fight"] = { 0.8, 0.95 },
		["eat"] = { 0.3, 0.45 },
		["cover"] = { 0, 0.05 },
		["flee"] = { 0.05, 0.1 }
	},
	["grace"] = { 18, 30 }
}
local v11 = {
	["name"] = "berserker",
	["weight"] = 1,
	["decentScale"] = 0.75,
	["shy"] = { 0, 0.05 },
	["aggression"] = { 0.92, 1 },
	["lootFirst"] = { 1, 1 },
	["lootS"] = { 0.3, 0.8 },
	["groundLoot"] = 0.8,
	["starts"] = 1,
	["thirdParty"] = 0.5,
	["bold"] = 0.9,
	["cover"] = { 0, 0.05 },
	["shelter"] = { 0.05, 0.2 },
	["weapon"] = {
		["best"] = 2,
		["sword"] = 4,
		["spear"] = 3,
		["bow"] = 0,
		["blowgun"] = 0
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 2,
		["greedy"] = 1
	},
	["reply"] = {
		["fight"] = { 0.92, 1 },
		["eat"] = { 0.15, 0.25 },
		["cover"] = { 0, 0.02 },
		["flee"] = { 0, 0.03 }
	},
	["raid"] = 1,
	["hunt"] = 1,
	["sightScale"] = 1.35,
	["chaseExtra"] = 80,
	["fleeScale"] = 0.45,
	["seekChests"] = 0,
	["grace"] = { 8, 14 },
	["charge"] = true,
	["rangeScale"] = 0.45,
	["huntArmed"] = true,
	["spareRunners"] = false,
	["noiseStuds"] = 140,
	["searchScale"] = 1.5,
	["hesitateScale"] = 0,
	["pressScale"] = 1.6,
	["breaks"] = {
		["distract"] = 4,
		["reposition"] = 5,
		["heal"] = 0.5,
		["cover"] = 0,
		["walkOff"] = 0.5
	},
	["boostChase"] = 2,
	["jumpScale"] = 1.4,
	["slideScale"] = 1.4,
	["truceScale"] = 0.5,
	["grudge"] = 0.6
}
local v12 = {
	["name"] = "ambusher",
	["weight"] = 1,
	["shy"] = nil,
	["aggression"] = nil,
	["lootFirst"] = nil,
	["lootS"] = nil,
	["groundLoot"] = 0.95,
	["starts"] = 0.55,
	["thirdParty"] = 0.3,
	["bold"] = 0.1,
	["cover"] = nil,
	["shelter"] = nil,
	["weapon"] = nil,
	["heal"] = nil,
	["reply"] = nil,
	["ambush"] = 0.6,
	["traps"] = 0.8,
	["pocket"] = 0.8,
	["pocketBush"] = 0.7,
	["wantsTools"] = true,
	["breaks"] = nil,
	["grace"] = nil,
	["lateHunt"] = 0.3,
	["shy"] = { 0.35, 0.6 },
	["aggression"] = { 0.5, 0.8 },
	["lootFirst"] = { 2, 3 },
	["lootS"] = { 1, 2.2 },
	["cover"] = { 0.4, 0.7 },
	["shelter"] = { 0.65, 0.9 },
	["weapon"] = {
		["best"] = 2,
		["sword"] = 2,
		["spear"] = 3,
		["bow"] = 2,
		["blowgun"] = 1
	},
	["heal"] = {
		["never"] = 0,
		["low"] = 3,
		["greedy"] = 2
	},
	["reply"] = {
		["fight"] = { 0.55, 0.75 },
		["eat"] = { 0.35, 0.5 },
		["cover"] = { 0.15, 0.25 },
		["flee"] = { 0.1, 0.2 }
	},
	["breaks"] = {
		["distract"] = 2,
		["reposition"] = 2,
		["heal"] = 2,
		["cover"] = 3,
		["walkOff"] = 2
	},
	["grace"] = { 26, 40 }
}
__set_list(v4, 1, {v5, v6, v7, v8, v9, v10, v11, v12})
v3.archetypes = v4
v3.keepAway = {
	["from"] = 0.45,
	["near"] = 12,
	["far"] = 36
}
v3.hide = 0.9
v3.bushStuds = 65
v3.avoidS = { 2.5, 5 }
v3.hideS = { 6, 14 }
v3.braveS = 20
v3.fleeBelow = { 0.2, 0.55 }
v3.keepRange = { 0.85, 1.3 }
v3.sightMult = { 0.8, 1.5 }
v3.chaseStuds = { 6, 45 }
v3.thirdPartyStuds = 20
v3.seekChests = 2
v3.shootBeyond = 30
v3.react = { 0.65, 1.7 }
v3.aim = { 0.6, 1.6 }
v3.hitShare = { 0.36, 0.64 }
v3.lead = { 0.3, 0.92 }
v3.leadSpread = 0.3
v3.watch = { 1, 1 }
v3.openS = { 0.25, 1.1 }
v3.jumpy = { 0, 0.8 }
v3.strafe = { 0.05, 0.95 }
v3.sprint = { 0.4, 1 }
v3.lookAround = { 0.1, 0.75 }
v3.weave = { 1, 6 }
v3.weaveRate = 0.8
v3.pause = { 0.5, 5 }
v3.pauseS = { 0.35, 1.6 }
v3.lookS = { 0.6, 1.5 }
v3.slide = { 0.03, 0.35 }
v3.slideFrom = 10
v3.alertness = { 0.65, 1.45 }
v3.eatBelow = {
	["low"] = { 0.3, 0.5 },
	["greedy"] = { 0.65, 0.85 }
}
v3.safeStuds = {
	["low"] = { 35, 50 },
	["greedy"] = { 18, 30 }
}
v3.coverS = { 1.5, 4 }
v3.coverEveryS = 8
v3.coverFrom = 12
v3.coverStuds = { 8, 16 }
v3.coverDirs = 8
v3.coverGiveUpS = 5
v3.coverBelow = { 0.35, 0.55 }
v3.evade = { 0.35, 0.95 }
v3.panic = { 0.02, 0.22 }
v3.late = { 0.05, 0.25 }
v3.hesitate = { 0.05, 0.4 }
v3.flick = { 0.3, 1 }
v3.fidget = { 0, 1.6 }
v3.hop = { 0, 0.06 }
v3.burst = { 0, 0.7 }
v3.fuss = { 0, 0.35 }
v3.curious = { 0.05, 0.5 }
v1.quirks = v3
local v13 = {
	["threatStuds"] = 70,
	["outgunFrom"] = 16,
	["outgunTo"] = 60,
	["rollS"] = 3,
	["dirs"] = 12,
	["radii"] = {
		5,
		9,
		14,
		20,
		26,
		33,
		40
	},
	["ringStuds"] = 8,
	["towardDeg"] = 60,
	["nearerStuds"] = 3,
	["eyeUp"] = 2,
	["torsoUp"] = 0,
	["headUp"] = 1.6,
	["marginUp"] = 1.5,
	["backStuds"] = 1,
	["floorRise"] = 6,
	["casts"] = 96,
	["spots"] = 3,
	["perSecond"] = 8,
	["burst"] = 4,
	["searchS"] = 1.5,
	["weights"] = {
		["toward"] = 10,
		["gain"] = 0.3,
		["jitter"] = 4,
		["bush"] = 6
	},
	["bushStuds"] = 30,
	["roofStuds"] = 60,
	["unseen"] = {
		["recentS"] = 6,
		["droneStuds"] = 260
	},
	["advanceDeg"] = 70,
	["advanceS"] = { 0.6, 1.5 },
	["goS"] = 7,
	["zigStuds"] = { 1.5, 3.5 },
	["zigS"] = { 0.35, 1.1 },
	["holdS"] = { 2.2, 5.5 },
	["exposeS"] = 0.5,
	["bushFrom"] = 10,
	["peekS"] = { 0.6, 1.4 },
	["peekStuds"] = 3,
	["regain"] = { 0.1, 0.25 },
	["lostS"] = 7,
	["closeStuds"] = 13,
	["capS"] = {
		["live"] = { 14, 24 },
		["late"] = { 9, 15 },
		["countdown"] = { 4, 7 },
		["deathmatch"] = { 0, 0 }
	},
	["lateShare"] = 0.8,
	["againS"] = { 10, 22 }
}
v1.cover = v13
v1.evade = {
	["nearStuds"] = 9,
	["drawStuds"] = 70,
	["drawDeg"] = 22,
	["reactS"] = nil,
	["lateS"] = nil,
	["evadeS"] = nil,
	["legS"] = nil,
	["longLeg"] = 0.15,
	["longLegS"] = nil,
	["zigStuds"] = nil,
	["hopChance"] = 0.18,
	["walkChance"] = 0.25,
	["acrossStuds"] = 4,
	["awayStuds"] = 7,
	["panicS"] = nil,
	["againS"] = 0.8,
	["chaseFrom"] = 10,
	["reactS"] = { 0.12, 0.45 },
	["lateS"] = { 0.5, 1.2 },
	["evadeS"] = { 1.4, 3.6 },
	["legS"] = { 0.28, 0.95 },
	["longLegS"] = { 1.1, 1.6 },
	["zigStuds"] = { 3, 6 },
	["panicS"] = { 1.5, 3 }
}
v1.habits = {
	["lateS"] = nil,
	["hesitateS"] = nil,
	["hesitateFrom"] = 9,
	["flickDeg"] = 35,
	["flickMax"] = 12,
	["aimFlick"] = 6,
	["pitchLook"] = nil,
	["pitchChest"] = nil,
	["pitchWalk"] = nil,
	["pitchS"] = 0.4,
	["fidgetS"] = nil,
	["hopGap"] = 2.2,
	["hopStraight"] = 10,
	["burstOnS"] = nil,
	["burstOffS"] = nil,
	["fussS"] = nil,
	["curiousStuds"] = 60,
	["curiousDeg"] = 110,
	["curiousS"] = nil,
	["lateS"] = { 0.3, 0.9 },
	["hesitateS"] = { 0.35, 1.2 },
	["pitchLook"] = { -14, 10 },
	["pitchChest"] = { -32, -18 },
	["pitchWalk"] = { -9, 2 },
	["fidgetS"] = { 0.8, 2.6 },
	["burstOnS"] = { 2.5, 7 },
	["burstOffS"] = { 0.9, 3.2 },
	["fussS"] = { 0.6, 1.6 },
	["curiousS"] = { 6, 12 }
}
local v14 = {
	["freshS"] = 10,
	["bySkill"] = nil,
	["luck"] = nil,
	["melee"] = 0.4,
	["spread"] = 0.45,
	["wide"] = 0.25,
	["nearMissStuds"] = 2.6,
	["damage"] = 0.25,
	["engageCap"] = 1,
	["packFrom"] = 2,
	["offStuds"] = 14,
	["hitReact"] = 0.6,
	["hitS"] = 1.5,
	["bySkill"] = {
		["from"] = -3,
		["rows"] = nil,
		["rows"] = {
			1,
			1,
			0.75,
			0.45,
			0.2,
			0,
			0,
			0,
			0,
			0,
			0
		}
	},
	["luck"] = { 0.5, 1.5 }
}
v1.handicap = v14
local v15 = {
	["start"] = -1,
	["perDealt"] = 0.04,
	["perTaken"] = 0.045,
	["min"] = -3,
	["max"] = 7,
	["pair"] = -3,
	["gear"] = 0,
	["byTier"] = nil,
	["byTier"] = {
		[0] = {
			["start"] = -3,
			["perTaken"] = 0.09,
			["gear"] = -3
		},
		[1] = {
			["start"] = -3,
			["perTaken"] = 0.08,
			["gear"] = -3
		},
		[2] = {
			["start"] = -1,
			["perTaken"] = 0.055
		},
		[3] = {
			["start"] = 1,
			["perTaken"] = 0.04
		}
	}
}
v1.skill = v15
v1.grace = {
	["full"] = 0,
	["none"] = 2
}
v1.commit = {
	["from"] = -3,
	["rows"] = nil,
	["timidStuds"] = 18,
	["hurtStuds"] = 14,
	["busyStuds"] = 14,
	["closing"] = 6,
	["struckS"] = 3,
	["backStuds"] = 8,
	["stickStuds"] = 6,
	["rows"] = {
		20,
		24,
		28,
		32,
		38
	}
}
v1.foot = {
	["nearStuds"] = 4,
	["legS"] = nil,
	["legVary"] = 0.35,
	["flip"] = 0.75,
	["hop"] = 0.18,
	["riseStuds"] = 6,
	["inShare"] = 0.7,
	["across"] = 0.8,
	["stepStuds"] = 8,
	["heldStuds"] = 14,
	["legS"] = { 0.3, 0.75 }
}
v1.spare = {
	["on"] = false,
	["afkS"] = 20,
	["anchorStuds"] = 1.5,
	["anchorDeg"] = 20,
	["pitchDeg"] = 6,
	["attackS"] = 6,
	["dealtS"] = 8,
	["moveS"] = 4,
	["moveStuds"] = 12,
	["moveStepS"] = 1,
	["awayStuds"] = 6,
	["awayS"] = 3,
	["pushS"] = 0.8,
	["eatS"] = 6,
	["handsS"] = 30,
	["passiveS"] = 8,
	["passiveHits"] = 3,
	["lethalMargin"] = 1.15,
	["pressS"] = { 0.8, 2 },
	["breaks"] = {
		["distract"] = 3,
		["reposition"] = 2,
		["heal"] = 2,
		["cover"] = 1,
		["walkOff"] = 3
	},
	["pit"] = {
		["distract"] = 6,
		["reposition"] = 2,
		["heal"] = 1,
		["cover"] = 0,
		["walkOff"] = 0
	},
	["distractStuds"] = 45,
	["healBelow"] = 0.85,
	["repositionS"] = { 1, 2 },
	["repositionStuds"] = { 7, 12 },
	["repositionMax"] = 1,
	["restS"] = { 20, 40 },
	["pitRestS"] = { 2, 4 },
	["whiffS"] = 2,
	["replyScale"] = {
		["fight"] = 0.5,
		["eat"] = 1.5,
		["flee"] = 1.5
	},
	["floorHp"] = { 3, 9 },
	["creditS"] = 3,
	["staleS"] = 1.5,
	["liftAtKills"] = 2,
	["aimedOnly"] = true,
	["aimSlackStuds"] = 7,
	["aimDeg"] = 60,
	["aimNearStuds"] = 2,
	["lineStuds"] = 6,
	["lineDeg"] = 12,
	["lineRange"] = 300
}
v1.reply = {
	["eatFrom"] = 0.92,
	["eatFull"] = 0.7,
	["fleeFrom"] = 0.7,
	["fleeFull"] = 0.35,
	["fleeFloor"] = 0.4,
	["fleeLow"] = 1.8,
	["floorFrom"] = 0.7,
	["floorFull"] = 0.55,
	["aheadFrom"] = 0.1,
	["aheadFull"] = 0.3,
	["relFrom"] = 0.8,
	["relFull"] = 0.5,
	["instigated"] = 0.35,
	["coverInReach"] = 0.35,
	["reachStuds"] = 10,
	["faceStuds"] = 25,
	["bigDrop"] = 0.3,
	["quietS"] = 10,
	["lostS"] = 6,
	["clearStuds"] = 14,
	["stopStuds"] = 8,
	["eatS"] = 10,
	["hitsMax"] = 3,
	["meals"] = 2,
	["fleeS"] = nil,
	["fleeS"] = { 8, 14 }
}
v1.stance = {
	["timidFrom"] = 0.6,
	["timidMargin"] = 2,
	["instigateStuds"] = 90,
	["seekS"] = 12,
	["closeStuds"] = 18,
	["hideStuds"] = 70,
	["hideS"] = nil,
	["avoidStuds"] = 45,
	["lootS"] = nil,
	["hideS"] = { 8, 16 },
	["lootS"] = { 15, 30 }
}
v1.gear = {
	["class"] = nil,
	["armourPer"] = 10,
	["decent"] = 3.5,
	["decentVary"] = nil,
	["perChest"] = 1.5,
	["most"] = 2,
	["untilS"] = 150,
	["preferShare"] = 0.75,
	["class"] = {
		["sword"] = 1,
		["spear"] = 1,
		["dagger"] = 0.8,
		["bow"] = 0.9,
		["blowgun"] = 0.75
	},
	["decentVary"] = { 0.85, 1.15 }
}
v1.outfit = {
	["from"] = -2,
	["rolls"] = nil,
	["luck"] = nil,
	["cards"] = 2,
	["over"] = 0.5,
	["floor"] = 4.4,
	["bladeFrom"] = 2,
	["rolls"] = {
		0,
		0.5,
		1,
		2,
		2.5,
		3,
		3,
		3.5,
		3.5,
		4
	},
	["luck"] = {
		0.8,
		0.8,
		1,
		1.2,
		1.3,
		1.5,
		1.7,
		1.8,
		1.9,
		2
	}
}
local v16 = {
	["touch"] = 0.55,
	["tempo"] = nil,
	["style"] = nil,
	["styles"] = nil,
	["feet"] = nil,
	["with"] = 0.75,
	["borrow"] = 0.12,
	["goodK"] = 2,
	["goodShare"] = 0.75,
	["archerStands"] = nil,
	["archer"] = nil,
	["lean"] = nil,
	["jumps"] = nil,
	["easyJumps"] = "some",
	["airS"] = 0.47,
	["landS"] = nil,
	["holds"] = 0.45,
	["afterKill"] = nil,
	["run"] = nil,
	["easeStuds"] = 9,
	["idleSwings"] = nil,
	["look"] = nil,
	["hoverStands"] = 0.2,
	["walkLook"] = 0.85,
	["greet"] = nil,
	["tempo"] = { 0.75, 1.35 },
	["style"] = {
		["circle"] = 3,
		["weave"] = 1.5,
		["press"] = 2.5,
		["inout"] = 2.5
	},
	["styles"] = {
		["berserker"] = {
			["circle"] = 1,
			["weave"] = 0.5,
			["press"] = 5,
			["inout"] = 1
		},
		["rusher"] = {
			["circle"] = 2,
			["weave"] = 1.5,
			["press"] = 4,
			["inout"] = 2
		},
		["raider"] = {
			["circle"] = 3,
			["weave"] = 1.5,
			["press"] = 2,
			["inout"] = 3
		},
		["sniper"] = {
			["circle"] = 3,
			["weave"] = 1.5,
			["press"] = 1,
			["inout"] = 4
		},
		["camper"] = {
			["circle"] = 3,
			["weave"] = 1,
			["press"] = 1,
			["inout"] = 4
		}
	}
}
local v17 = {
	["circle"] = {
		["across"] = 1,
		["near"] = 0.65,
		["far"] = 0.9,
		["backS"] = 0.3,
		["flip"] = 0.25,
		["leg"] = nil,
		["leg"] = {
			1.4,
			0.45,
			0.6,
			3.5
		}
	},
	["weave"] = {
		["across"] = 1,
		["near"] = 0.7,
		["far"] = 0.95,
		["backS"] = 0.35,
		["flip"] = 0.95,
		["leg"] = nil,
		["leg"] = {
			0.3,
			0.4,
			0.16,
			0.7
		}
	},
	["press"] = {
		["across"] = 0.2,
		["near"] = 0.4,
		["far"] = 0.5,
		["backS"] = 0,
		["flip"] = 0.5,
		["leg"] = nil,
		["leg"] = {
			0.8,
			0.5,
			0.3,
			2
		}
	},
	["inout"] = {
		["across"] = 0.45,
		["near"] = 0.6,
		["far"] = 1.25,
		["backS"] = 0.38,
		["flip"] = 0.5,
		["leg"] = nil,
		["leg"] = {
			0.6,
			0.5,
			0.25,
			1.6
		}
	}
}
v16.feet = v17
v16.archerStands = {
	["new"] = 0.4,
	["most"] = 0.25,
	["best"] = 0.1
}
v16.archer = {
	0.9,
	0.5,
	0.3,
	2.6
}
v16.lean = { -0.35, 0.8 }
local v18 = {
	["none"] = {
		["weight"] = 3.5,
		["fight"] = 0.02,
		["trip"] = 0,
		["burst"] = nil,
		["burst"] = { 1, 1 }
	},
	["some"] = {
		["weight"] = 4,
		["fight"] = 0.2,
		["trip"] = 0.03,
		["burst"] = nil,
		["burst"] = { 1, 1 }
	},
	["often"] = {
		["weight"] = 1.5,
		["fight"] = 0.5,
		["trip"] = 0.07,
		["burst"] = nil,
		["burst"] = { 1, 2 }
	},
	["held"] = {
		["weight"] = 1,
		["fight"] = 0.2,
		["trip"] = 0.06,
		["burst"] = nil,
		["burst"] = { 2, 5 }
	}
}
v16.jumps = v18
v16.landS = { 0.03, 0.1 }
v16.afterKill = { 1, 2 }
v16.run = {
	["always"] = 0.82,
	["ease"] = 0.13,
	["walk"] = 0.05
}
v16.idleSwings = {
	["share"] = 0.35,
	["perMin"] = nil,
	["perMin"] = { 1, 5 }
}
v16.look = {
	["head"] = 0.3,
	["offDeg"] = nil,
	["stepDeg"] = 3,
	["everyS"] = 0.2,
	["follow"] = 0.55,
	["rise"] = 0.7,
	["mostDeg"] = 40,
	["offDeg"] = { -6, 4 }
}
v16.greet = {
	["share"] = 0.45,
	["studs"] = 35,
	["withinS"] = 1.6,
	["afterS"] = nil,
	["restS"] = 20,
	["afterS"] = { 0.35, 0.9 }
}
v1.hands = v16
v1.bored = {
	["rangedS"] = nil,
	["meleeS"] = nil,
	["mostS"] = 12,
	["vsPlayer"] = 1.6,
	["weights"] = nil,
	["rushS"] = nil,
	["pushS"] = nil,
	["swingS"] = nil,
	["leaveS"] = nil,
	["runS"] = nil,
	["push"] = nil,
	["hit"] = 0.15,
	["pause"] = 0.5,
	["rangedS"] = { 4, 9 },
	["meleeS"] = { 2.5, 5 },
	["weights"] = {
		["rush"] = 6,
		["push"] = 2.5,
		["swing"] = 6,
		["leave"] = 2
	},
	["rushS"] = { 5, 8 },
	["pushS"] = { 7, 11 },
	["swingS"] = { 2, 3.5 },
	["leaveS"] = { 15, 25 },
	["runS"] = { 4, 7 },
	["push"] = {
		["near"] = 0.4,
		["far"] = 0.38
	}
}
v1.hurry = {
	["afterS"] = 25,
	["impatienceInS"] = 15
}
local v19 = {
	["resendStuds"] = 5,
	["agent"] = {
		["radius"] = 1.5,
		["height"] = 5,
		["canJump"] = true,
		["canClimb"] = true,
		["spacing"] = 8,
		["narrow"] = 1
	},
	["walkFirst"] = true,
	["costs"] = {
		["Water"] = 8,
		["Climb"] = 2,
		["Hazard"] = 40,
		["Top"] = (1 / 0)
	},
	["prickPad"] = 0.5,
	["hazardRegion"] = {
		["below"] = 1,
		["height"] = 6
	},
	["keepOff"] = {
		["hoarfell"] = {
			{
				["x"] = 350,
				["y"] = 7,
				["z"] = 300,
				["sx"] = 46,
				["sy"] = 8,
				["sz"] = 37
			}
		},
		["rootfall"] = {},
		["dustwater"] = {
			{
				["x"] = -23.1,
				["y"] = 14.5,
				["z"] = 376,
				["sx"] = 15.4,
				["sy"] = 10,
				["sz"] = 14.6
			},
			{
				["x"] = 388,
				["y"] = 15,
				["z"] = 45.45,
				["sx"] = 17.4,
				["sy"] = 12,
				["sz"] = 20.4
			}
		},
		["hollowmere"] = {
			{
				["x"] = -318.2,
				["y"] = 29.5,
				["z"] = -46,
				["sx"] = 11,
				["sy"] = 6,
				["sz"] = 4
			}
		}
	},
	["unreached"] = {
		["bots"] = 2,
		["withinS"] = 120,
		["holdS"] = 240
	},
	["tops"] = {
		["rise"] = 5.5,
		["thin"] = 3,
		["tall"] = 2.5,
		["above"] = 3,
		["wedgeThin"] = 1.5,
		["names"] = nil,
		["names"] = { "roof", "altar" }
	}
}
local v20 = {
	["GeneralStore"] = {
		["boxes"] = {
			{
				-9.4,
				8.5,
				1,
				9.4,
				15,
				7.4
			},
			{
				-9.4,
				8.5,
				-2.2,
				-6.4,
				15,
				1
			}
		},
		["points"] = {
			{ -4.6, 8.4, -0.7 },
			{ -7.8, 9, -0.7 },
			{ -7.9, 9, 2.6 }
		}
	}
}
v19.ways = v20
v19.dropMax = 18
v19.detourMult = 2.5
v19.detourStuds = 80
v19.smooth = {
	["studs"] = 24,
	["rise"] = 4,
	["radius"] = 1.05,
	["ups"] = nil,
	["feet"] = 2,
	["ups"] = { 1.2, 3.2 }
}
v19.ahead = {
	["studs"] = 8,
	["stepStuds"] = 4,
	["degs"] = nil,
	["repathAfter"] = 3,
	["repathS"] = 3,
	["endStuds"] = 1.5,
	["jumpStuds"] = 2.5,
	["degs"] = {
		30,
		60,
		95,
		130
	}
}
v19.perSecond = 8
v19.burst = 6
v19.inFlight = 4
v19.perSecondBase = 6
v19.perBot = 0.5
v19.inFlightPer = 8
v19.lowTokens = 2
v19.reuseStuds = 4
v19.reuseShare = 0.25
v19.repathS = 1
v19.failS = 45
v19.failMaxS = 240
v19.failRun = 5
v19.directS = 2
v19.reachStuds = 2.5
v19.reachRise = 4.5
v19.tightStuds = 1.25
v19.skipMax = 3
v19.carrotStuds = 5
v19.carrotDeg = 50
v19.startLegs = 4
v19.jumpStuds = 4
v19.perchRise = 5
v19.perchStuds = 2.5
v19.directStuds = 24
v19.refreshS = 1.5
v19.stuck = {
	["progressStuds"] = 2,
	["jumpS"] = 1.5,
	["backS"] = 3,
	["dropS"] = 6,
	["backStuds"] = 5,
	["backHoldS"] = 1.4,
	["noCloserS"] = 15
}
v19.pathOnlyS = 6
v19.spareS = 5
v19.commit = {
	["minS"] = 4,
	["shareNearer"] = 0.3,
	["studsNearer"] = 6
}
v19.behindStuds = 40
v19.turn = {
	["baseS"] = 0.07,
	["perS"] = 0.13,
	["power"] = 0.85,
	["jitter"] = nil,
	["calmMult"] = 1.5,
	["peakDegS"] = 900,
	["bigDeg"] = 35,
	["overDraw"] = nil,
	["short"] = nil,
	["aimDeg"] = 1.2,
	["settleDeg"] = 1.5,
	["pauseS"] = nil,
	["correctS"] = nil,
	["restDeg"] = 1,
	["tolDeg"] = nil,
	["holdS"] = nil,
	["calmTolDeg"] = nil,
	["calmHoldS"] = nil,
	["minDeg"] = 1,
	["redirectDeg"] = 30,
	["sendDeg"] = 0.75,
	["jitter"] = { 0.85, 1.2 },
	["overDraw"] = { 0.45, 1 },
	["short"] = { -0.08, 0.22 },
	["pauseS"] = { 0.04, 0.12 },
	["correctS"] = { 0.07, 0.13 },
	["tolDeg"] = { 3.5, 9 },
	["holdS"] = { 0.1, 0.4 },
	["calmTolDeg"] = { 4, 11 },
	["calmHoldS"] = { 0.2, 0.7 }
}
v19.glance = {
	["share"] = 0.35,
	["minDeg"] = 20,
	["maxDeg"] = 60
}
v19.stopDeg = 140
v19.attendTurn = 3
v19.attendSide = 2
v19.attendMoveDeg = 90
v19.attendLookDeg = 50
v19.drift = {
	["share"] = 0.4,
	["maxStuds"] = 1.25,
	["maxDeg"] = 8,
	["minStuds"] = 14
}
v19.standStuds = 2.5
v19.standNear = 1.2
v19.standRise = 2.5
v19.chestRise = 6
v19.fleeHoldS = 1.5
v19.fleeTurnDeg = 70
v19.avoidStuds = 18
v19.wanderAheadDeg = 70
v19.wanderStep = { 60, 120 }
v19.wanderTries = 5
v19.wanderRise = 12
v19.waitRaised = 20
v19.brinkStuds = 2.5
v19.brinkStep = 1
v19.brinkLook = 6
v19.brinkRoom = 1
v19.retreatStuds = 6
v19.aheadStuds = 15
v19.backDeg = 100
v19.redraws = 3
v19.aheadFrom = 25
v19.deferS = 15
v19.freshChestS = 4
v19.believedNear = 5
v19.escape = {
	["withinS"] = 20,
	["studs"] = 8,
	["radii"] = nil,
	["ways"] = 12,
	["rise"] = 6,
	["holdS"] = 12,
	["spots"] = 4,
	["radii"] = { 15, 20, 25 }
}
v19.wade = {
	["wetS"] = 4,
	["radii"] = nil,
	["ways"] = 16,
	["rise"] = 10,
	["againS"] = 1,
	["holdS"] = 15,
	["arriveStuds"] = 2,
	["radii"] = {
		4,
		8,
		14,
		22,
		32,
		45,
		60
	}
}
v19.still = {
	["s"] = 10,
	["studs"] = 2,
	["goals"] = nil,
	["goals"] = {
		["wander"] = true,
		["chest"] = true,
		["pickup"] = true,
		["investigate"] = true
	}
}
v19.rescue = {
	["drops"] = 3,
	["withinS"] = 90,
	["studs"] = 15,
	["clearStuds"] = 120,
	["radii"] = nil,
	["ways"] = 16,
	["rise"] = 40,
	["radii"] = {
		16,
		22,
		30,
		40
	}
}
v19.passLow = 6
v1.nav = v19
local v21 = {
	["view"] = nil,
	["glass"] = nil,
	["decayS"] = 4,
	["freshS"] = 0.3,
	["leadS"] = 0.5,
	["feltNear"] = 10,
	["feltShare"] = 0.25,
	["feltDeg"] = 12,
	["impactStuds"] = nil,
	["impactDeg"] = 15,
	["glimpse"] = 0.35,
	["reactS"] = nil,
	["trackS"] = 2.5,
	["feltS"] = 4,
	["memoryS"] = nil,
	["relost"] = 0.5,
	["hear"] = nil,
	["noises"] = nil,
	["react"] = nil,
	["chests"] = nil,
	["ground"] = nil,
	["sets"] = nil,
	["area"] = nil,
	["pitEdge"] = 6,
	["truce"] = nil,
	["view"] = {
		["range"] = 150,
		["focusDeg"] = 45,
		["coneDeg"] = 80,
		["periphery"] = 0.3,
		["closeStuds"] = 8,
		["wideDeg"] = 135,
		["wideRate"] = 0.35,
		["wideToStuds"] = 20,
		["rate"] = 5,
		["halfStuds"] = 30,
		["still"] = 0.6,
		["moving"] = 1.25,
		["sprinting"] = 1.8,
		["stillSpeed"] = 2,
		["foliage"] = 0.4,
		["foliageMin"] = 0.15,
		["hidden"] = 0.3,
		["prone"] = 0.35,
		["proneStuds"] = 70,
		["losS"] = nil,
		["nearStuds"] = 30,
		["midStuds"] = 80,
		["losS"] = {
			["near"] = 0.25,
			["mid"] = 0.5,
			["far"] = 1
		}
	},
	["glass"] = {
		["intact"] = true
	},
	["impactStuds"] = { 20, 60 },
	["reactS"] = { 0.1, 0.3 },
	["memoryS"] = { 30, 45 },
	["hear"] = {
		["min"] = 0.05,
		["stepHz"] = 4,
		["stepSpeed"] = 3,
		["sprintSpeed"] = 18,
		["jumpVy"] = 24,
		["fallVy"] = -18,
		["landVy"] = 3,
		["locate"] = 0.12,
		["delayS"] = nil,
		["delayS"] = { 0.25, 0.7 }
	},
	["noises"] = {
		["step"] = {
			["near"] = 10,
			["radius"] = 60,
			["sound"] = "Walk",
			["gain"] = 0.3
		},
		["sprint"] = {
			["near"] = 10,
			["radius"] = 100,
			["sound"] = "Sprint",
			["gain"] = 0.4,
			["loud"] = 1.2
		},
		["land"] = {
			["near"] = 8,
			["radius"] = 55,
			["sound"] = "Land",
			["gain"] = 0.3
		},
		["swing"] = {
			["near"] = 8,
			["radius"] = 70,
			["sound"] = "WhooshHeavy",
			["gain"] = 0.5,
			["combat"] = true
		},
		["hit"] = {
			["near"] = 10,
			["radius"] = 80,
			["sound"] = "HitFlesh",
			["gain"] = 0.6,
			["combat"] = true
		},
		["bow"] = {
			["near"] = 6,
			["radius"] = 40,
			["sound"] = "BowRelease",
			["gain"] = 0.45,
			["combat"] = true
		},
		["blowgun"] = {
			["near"] = 6,
			["radius"] = 35,
			["sound"] = "BlowgunPuff",
			["gain"] = 0.4,
			["combat"] = true
		},
		["throw"] = {
			["near"] = 8,
			["radius"] = 70,
			["sound"] = "SpearThrow",
			["gain"] = 0.45,
			["combat"] = true
		},
		["impact"] = {
			["near"] = 6,
			["radius"] = 60,
			["sound"] = "ArrowHitDirt",
			["gain"] = 0.25,
			["combat"] = true
		},
		["chest"] = {
			["near"] = 8,
			["radius"] = 45,
			["sound"] = "ChestOpen",
			["gain"] = 0.4
		},
		["reveal"] = {
			["near"] = 20,
			["radius"] = 160,
			["sound"] = "FindBeam",
			["gain"] = 0
		},
		["death"] = {
			["near"] = 60,
			["radius"] = 500,
			["sound"] = "FlareBoom",
			["gain"] = 0,
			["news"] = true
		},
		["drone"] = {
			["near"] = 40,
			["radius"] = 320,
			["sound"] = "SupplyHover",
			["gain"] = 0,
			["news"] = true
		}
	},
	["react"] = {
		["boldFrom"] = 0.55,
		["lookStuds"] = 70,
		["lookS"] = 12,
		["shyFrom"] = 0.55,
		["shyStuds"] = 50,
		["awayStuds"] = 26,
		["newsFrom"] = 0.75,
		["newsStuds"] = 180,
		["againS"] = 6,
		["searchFrom"] = 0.4,
		["searchS"] = 9,
		["leadS"] = 1,
		["behindS"] = 0.9
	},
	["chests"] = {
		["see"] = 110,
		["near"] = 14,
		["scanS"] = 0.8,
		["rays"] = 4,
		["againS"] = 4,
		["watch"] = 40
	},
	["ground"] = {
		["near"] = 6
	},
	["sets"] = {
		["studs"] = 69,
		["roofStuds"] = 30,
		["upStuds"] = 6,
		["reach"] = 4,
		["holdS"] = 25,
		["againS"] = 150,
		["nearer"] = 10
	},
	["area"] = {
		["cell"] = 60,
		["rays"] = 6,
		["studs"] = 45,
		["glances"] = 1,
		["glanceS"] = 0.8,
		["minOffDeg"] = 25,
		["every"] = 0.6
	},
	["truce"] = {
		["honour"] = 0.92,
		["aggression"] = 0.45,
		["hurt"] = 0.5,
		["hurtS"] = 10,
		["watchS"] = nil,
		["backStuds"] = 6,
		["graceS"] = 6,
		["betrayS"] = 8,
		["shyFrom"] = 0.5,
		["near"] = 18,
		["lowShare"] = 0.45,
		["outgun"] = 1.3,
		["chance"] = 0.35,
		["againS"] = 40,
		["holdS"] = nil,
		["clear"] = 30,
		["clearS"] = 2,
		["rejudgeS"] = 30,
		["phaseScale"] = nil,
		["watchS"] = { 1.2, 2.4 },
		["holdS"] = { 2, 3 },
		["phaseScale"] = {
			["live"] = 1,
			["countdown"] = 0.3,
			["deathmatch"] = 0
		}
	}
}
v1.sense = v21
v1.undying = {
	["noticeS"] = nil,
	["backShare"] = 0.5,
	["backStuds"] = nil,
	["stepStuds"] = 5,
	["strafeStuds"] = 6,
	["againS"] = nil,
	["noticeS"] = { 0.2, 0.55 },
	["backStuds"] = { 10, 15 },
	["againS"] = { 0.15, 0.4 }
}
v1.hunt = {
	["refreshS"] = 3,
	["arriveStuds"] = 4,
	["progressStuds"] = 8,
	["stallS"] = 15,
	["gapS"] = 1,
	["skipS"] = 90,
	["leaveS"] = 15,
	["late"] = nil,
	["late"] = {
		["alive"] = 8,
		["fromS"] = 240,
		["allAlive"] = 4,
		["allFromS"] = 330
	}
}
v1.charge = {
	["seekChests"] = 2
}
v1.raid = {
	["holdStuds"] = 16,
	["reach"] = 4,
	["sprintFrom"] = 30
}
v1.ambush = {
	["fromS"] = 35,
	["everyS"] = 8,
	["againS"] = { 20, 40 },
	["maxEpisodes"] = 5,
	["lootWaiveS"] = 75,
	["nearRouteStuds"] = 40,
	["bushStuds"] = 90,
	["pathStuds"] = 16,
	["chestStuds"] = 28,
	["enemyClear"] = 35,
	["waitS"] = { 20, 45 },
	["lookS"] = { 1.2, 3 },
	["springMelee"] = { 9, 14 },
	["springNear"] = 18,
	["springBow"] = { 18, 34 },
	["awayDeg"] = 60,
	["crowd"] = 2,
	["crowdStuds"] = 20,
	["plantFrom"] = { 9, 14 },
	["coverStuds"] = { 12, 25 },
	["inStuds"] = 1.2,
	["outS"] = 2,
	["skipS"] = 120,
	["trapsMax"] = 2,
	["trapPathStuds"] = 15,
	["trapFrom"] = { 3, 5 },
	["trapChest"] = 0.5,
	["trapKinds"] = {
		["standard"] = true,
		["landmark"] = true,
		["cache"] = true,
		["cornucopia"] = true
	},
	["trapChestStuds"] = { 5.5, 6.8 },
	["trapWatchStuds"] = 30,
	["watchShare"] = 0.6,
	["equipS"] = { 0.4, 0.9 },
	["retries"] = 3,
	["sprungStuds"] = 40,
	["pocketItem"] = "bear_trap",
	["pocketBushItem"] = "hide_bush",
	["weights"] = {
		["route"] = 40,
		["bait"] = 30,
		["toward"] = 15,
		["jitter"] = 6
	}
}
v1.afterKill = {
	["spoilsS"] = 14,
	["lookS"] = nil,
	["pitch"] = -25,
	["hopShare"] = 0.3,
	["lookRoundS"] = nil,
	["clearStuds"] = 25,
	["lookS"] = { 0.8, 2 },
	["lookRoundS"] = { 0.8, 1.5 }
}
local v22 = {
	["bodyStuds"] = 1,
	["innerDeg"] = 5,
	["missStuds"] = 1.5,
	["missDeg"] = 10,
	["spareStuds"] = 1.5,
	["spareDeg"] = 10,
	["earlyMax"] = 4.5,
	["facingDeg"] = 15,
	["wideMax"] = 45,
	["wideFacing"] = 100,
	["turnRoom"] = 6,
	["turnDeg"] = nil,
	["nearStuds"] = 1.5,
	["awayVel"] = 3,
	["staleS"] = nil,
	["missS"] = nil,
	["handS"] = nil,
	["feintS"] = nil,
	["landS"] = 2.5,
	["holdS"] = 0.4,
	["weights"] = nil,
	["quickTurn"] = nil,
	["quickLagS"] = nil,
	["slowTurn"] = nil,
	["slowLagS"] = nil,
	["slowShare"] = 0.3,
	["archetypes"] = nil,
	["turnDeg"] = { 12, 28 },
	["staleS"] = { 0.25, 0.9 },
	["missS"] = { 0.5, 1.1 },
	["handS"] = { 0.2, 0.5 },
	["feintS"] = { 0.35, 0.8 },
	["weights"] = {
		["early"] = 3,
		["stale"] = 3,
		["turn"] = 2
	},
	["quickTurn"] = { 1, 1.5 },
	["quickLagS"] = { 0.05, 0.2 },
	["slowTurn"] = { 1.9, 3 },
	["slowLagS"] = { 0.2, 0.45 }
}
local v23 = {
	["berserker"] = {
		["slow"] = 0.1,
		["weights"] = nil,
		["weights"] = {
			["early"] = 5,
			["stale"] = 3,
			["turn"] = 2
		}
	},
	["rusher"] = {
		["slow"] = 0.15
	},
	["raider"] = {
		["slow"] = 0.2
	},
	["ambusher"] = {
		["slow"] = 0.3
	},
	["looter"] = {
		["slow"] = 0.4
	},
	["sniper"] = {
		["slow"] = 0.4
	},
	["camper"] = {
		["slow"] = 0.5,
		["weights"] = nil,
		["weights"] = {
			["early"] = 2,
			["stale"] = 3,
			["turn"] = 3
		}
	},
	["coward"] = {
		["slow"] = 0.5,
		["weights"] = nil,
		["weights"] = {
			["early"] = 1,
			["stale"] = 2,
			["turn"] = 2
		}
	}
}
v22.archetypes = v23
v1.aim = v22
local v24 = {
	["spread"] = 0.75,
	["lead"] = 0.7,
	["lag"] = 0.75,
	["hit"] = 0.1,
	["hitMax"] = 0.82,
	["archetypes"] = nil,
	["bySkill"] = nil,
	["archetypes"] = {
		["sniper"] = {
			["spread"] = 0.65,
			["lead"] = 0.55,
			["lag"] = 0.7
		},
		["raider"] = {
			["spread"] = 0.7,
			["lead"] = 0.6,
			["lag"] = 0.6,
			["hit"] = 0.14
		},
		["berserker"] = {
			["spread"] = 0.7,
			["lead"] = 0.65,
			["lag"] = 0.6,
			["hit"] = 0.14
		},
		["rusher"] = {
			["lag"] = 0.7,
			["hit"] = 0.12
		},
		["ambusher"] = {
			["spread"] = 0.7,
			["lead"] = 0.65,
			["lag"] = 0.7,
			["hit"] = 0.12
		},
		["camper"] = {
			["spread"] = 0.7,
			["lead"] = 0.65
		},
		["coward"] = {
			["spread"] = 0.82,
			["lead"] = 0.82,
			["lag"] = 0.88,
			["hit"] = 0.07
		}
	},
	["bySkill"] = {
		["from"] = -3,
		["rows"] = nil,
		["rows"] = {
			{
				["spread"] = 1.45,
				["lead"] = 1.45,
				["lag"] = 1.45,
				["hit"] = -0.36,
				["react"] = 1.5,
				["gap"] = 1.45
			},
			{
				["spread"] = 1.3,
				["lead"] = 1.3,
				["lag"] = 1.3,
				["hit"] = -0.31,
				["react"] = 1.3,
				["gap"] = 1.3
			},
			{
				["spread"] = 1.15,
				["lead"] = 1.15,
				["lag"] = 1.15,
				["hit"] = -0.25,
				["react"] = 1.15,
				["gap"] = 1.18
			},
			{
				["spread"] = 1,
				["lead"] = 1,
				["lag"] = 1,
				["hit"] = -0.2,
				["react"] = 1,
				["gap"] = 1.08
			},
			{
				["spread"] = 0.88,
				["lead"] = 0.88,
				["lag"] = 0.88,
				["hit"] = -0.14,
				["react"] = 0.88,
				["gap"] = 1
			},
			{
				["spread"] = 0.76,
				["lead"] = 0.76,
				["lag"] = 0.76,
				["hit"] = -0.07,
				["react"] = 0.78,
				["gap"] = 1
			},
			{
				["spread"] = 0.65,
				["lead"] = 0.65,
				["lag"] = 0.62,
				["hit"] = -0.02,
				["react"] = 0.7,
				["gap"] = 1
			},
			{
				["spread"] = 0.55,
				["lead"] = 0.55,
				["lag"] = 0.5,
				["hit"] = 0.03,
				["react"] = 0.62,
				["gap"] = 1
			},
			{
				["spread"] = 0.46,
				["lead"] = 0.46,
				["lag"] = 0.4,
				["hit"] = 0.07,
				["react"] = 0.55,
				["gap"] = 1
			},
			{
				["spread"] = 0.4,
				["lead"] = 0.4,
				["lag"] = 0.4,
				["hit"] = 0.11,
				["react"] = 0.5,
				["gap"] = 1
			},
			{
				["spread"] = 0.35,
				["lead"] = 0.35,
				["lag"] = 0.35,
				["hit"] = 0.15,
				["react"] = 0.45,
				["gap"] = 1
			}
		}
	}
}
v1.accuracy = v24
v1.trapSense = {
	["seeStuds"] = 9,
	["notice"] = 0.6,
	["lookS"] = 0.5,
	["memoryS"] = 60,
	["blockStuds"] = 4.2,
	["clearStuds"] = 20,
	["springShare"] = 0.3
}
v1.grudge = {
	["chance"] = 0.15,
	["healedShare"] = 0.85,
	["studs"] = 150,
	["seekS"] = 15
}
v1.start = {
	["lateShare"] = 0.2,
	["lateS"] = nil,
	["slowShare"] = 0.04,
	["slowS"] = nil,
	["lateS"] = { 0.3, 1.2 },
	["slowS"] = { 2, 5 }
}
v1.boost = {
	["flee"] = 0.7,
	["engage"] = 0.55,
	["chase"] = 0.3,
	["chaseFrom"] = 16,
	["engageWithin"] = 30,
	["engageFrom"] = 7,
	["greedy"] = 1.3,
	["fleeGapS"] = 8
}
local v25 = {
	["lookS"] = nil,
	["lookPriority"] = 3,
	["againS"] = 10,
	["episodeS"] = nil,
	["restS"] = nil,
	["watchEveryS"] = nil,
	["watchLookS"] = nil,
	["keepStuds"] = nil,
	["keepSprint"] = 0.6,
	["stalkStuds"] = nil,
	["stalkSprint"] = 40,
	["runStuds"] = nil,
	["farStuds"] = 75,
	["weights"] = nil,
	["shape"] = nil,
	["trackS"] = nil,
	["memoryS"] = nil,
	["searchScale"] = 1.6,
	["seekS"] = 18,
	["fleeMemoryS"] = 16,
	["fleeMemoryStuds"] = 60,
	["sprint"] = nil,
	["sprintFrom"] = 20,
	["chase"] = nil,
	["cut"] = nil,
	["lookS"] = { 0.6, 1.2 },
	["episodeS"] = { 5, 9 },
	["restS"] = { 12, 22 },
	["watchEveryS"] = { 1.4, 2.6 },
	["watchLookS"] = { 0.5, 0.9 },
	["keepStuds"] = { 30, 42 },
	["stalkStuds"] = { 20, 30 },
	["runStuds"] = { 50, 65 },
	["weights"] = {
		["looter"] = {
			["watch"] = 2,
			["keep"] = 2.5,
			["stalk"] = 2.5,
			["cover"] = 1,
			["run"] = 0.5
		},
		["rusher"] = {
			["watch"] = 1,
			["keep"] = 0.3,
			["stalk"] = 5,
			["cover"] = 0,
			["run"] = 0
		},
		["camper"] = {
			["watch"] = 1,
			["keep"] = 2.5,
			["stalk"] = 1.5,
			["cover"] = 3,
			["run"] = 1
		},
		["sniper"] = {
			["watch"] = 1.5,
			["keep"] = 2,
			["stalk"] = 3,
			["cover"] = 1,
			["run"] = 0.3
		},
		["coward"] = {
			["watch"] = 0.5,
			["keep"] = 2,
			["stalk"] = 0,
			["cover"] = 3,
			["run"] = 3
		},
		["raider"] = {
			["watch"] = 1,
			["keep"] = 0.5,
			["stalk"] = 5,
			["cover"] = 0.5,
			["run"] = 0
		},
		["berserker"] = {
			["watch"] = 0.3,
			["keep"] = 0,
			["stalk"] = 6,
			["cover"] = 0,
			["run"] = 0
		},
		["ambusher"] = {
			["watch"] = 1,
			["keep"] = 1,
			["stalk"] = 3,
			["cover"] = 3,
			["run"] = 0.3
		}
	},
	["shape"] = {
		["hide"] = {
			["watch"] = 0.5,
			["keep"] = 1.5,
			["stalk"] = 0,
			["cover"] = 3,
			["run"] = 2
		},
		["loot"] = {
			["watch"] = 1.5,
			["keep"] = 1.5,
			["stalk"] = 0.5,
			["cover"] = 1,
			["run"] = 1
		},
		["blocked"] = {
			["watch"] = 1,
			["keep"] = 1,
			["stalk"] = 2,
			["cover"] = 1,
			["run"] = 1
		},
		["off"] = {
			["watch"] = 1.5,
			["keep"] = 1.5,
			["stalk"] = 0,
			["cover"] = 1,
			["run"] = 1
		},
		["rush"] = {
			["watch"] = 1.5,
			["keep"] = 1,
			["stalk"] = 0,
			["cover"] = 1,
			["run"] = 1
		},
		["weak"] = {
			["watch"] = 0.5,
			["keep"] = 1,
			["stalk"] = 0,
			["cover"] = 2,
			["run"] = 3
		},
		["unarmed"] = {
			["watch"] = 1,
			["keep"] = 1.5,
			["stalk"] = 0.3,
			["cover"] = 1,
			["run"] = 1.5
		}
	},
	["trackS"] = { 4, 6.5 },
	["memoryS"] = { 45, 70 },
	["sprint"] = {
		["looter"] = 0.75,
		["rusher"] = 0.95,
		["camper"] = 0.6,
		["sniper"] = 0.7,
		["coward"] = 0.75,
		["raider"] = 0.9,
		["berserker"] = 0.95,
		["ambusher"] = 0.65
	}
}
local v26 = {
	["sampleS"] = 0.5,
	["judgeS"] = nil,
	["closeStuds"] = 4,
	["movedStuds"] = 10,
	["fromStuds"] = 10,
	["verdict"] = nil,
	["persistMax"] = 2,
	["stayPersist"] = 1,
	["shootS"] = nil,
	["leaveS"] = nil,
	["hurtS"] = 10,
	["judgeS"] = { 2.5, 4 },
	["verdict"] = {
		["looter"] = {
			["shoot"] = 3,
			["leave"] = 4,
			["persist"] = 1
		},
		["rusher"] = {
			["shoot"] = 2,
			["leave"] = 2,
			["persist"] = 2
		},
		["camper"] = {
			["shoot"] = 4,
			["leave"] = 4,
			["persist"] = 0.5
		},
		["sniper"] = {
			["shoot"] = 6,
			["leave"] = 2,
			["persist"] = 0.5
		},
		["coward"] = {
			["shoot"] = 2,
			["leave"] = 6,
			["persist"] = 0
		},
		["raider"] = {
			["shoot"] = 3,
			["leave"] = 2,
			["persist"] = 2
		},
		["berserker"] = {
			["shoot"] = 1,
			["leave"] = 1,
			["persist"] = 4
		},
		["ambusher"] = {
			["shoot"] = 3,
			["leave"] = 3,
			["persist"] = 1
		}
	},
	["shootS"] = { 4, 8 },
	["leaveS"] = { 15, 30 }
}
v25.chase = v26
v25.cut = {
	["share"] = nil,
	["fromStuds"] = 12,
	["minSpeed"] = 8,
	["towardDot"] = 0.5,
	["leadS"] = 1.6,
	["maxLead"] = 30,
	["speed"] = 22.4,
	["share"] = {
		["rusher"] = 0.5,
		["raider"] = 0.6,
		["berserker"] = 0.7
	}
}
v1.focus = v25
v1.lootLook = {
	["openDeg"] = 12,
	["openWaitS"] = 2,
	["openGiveS"] = 4,
	["eyeUp"] = 1.5,
	["pitch"] = nil,
	["chestRise"] = 0,
	["across"] = 0.8,
	["deep"] = 0.5,
	["groundStuds"] = 9,
	["middle"] = 0.15,
	["firstS"] = nil,
	["turnBack"] = 0.8,
	["minSide"] = 0.35,
	["backToMiddle"] = 0.2,
	["dwellS"] = nil,
	["share"] = 0.55,
	["maxDegS"] = 110,
	["settleDeg"] = 1,
	["minDeg"] = 2,
	["upPitch"] = nil,
	["groundLingerS"] = nil,
	["turnDeg"] = 9,
	["pitch"] = { -55, 10 },
	["firstS"] = { 0.6, 1.1 },
	["dwellS"] = { 0.45, 1 },
	["upPitch"] = { -6, 0 },
	["groundLingerS"] = { 0.3, 0.7 }
}
local v27 = {
	["threat"] = {
		["share"] = 0.85,
		["pace"] = nil,
		["bandStuds"] = 14,
		["facingDeg"] = 30,
		["gapS"] = nil,
		["restShare"] = 0.25,
		["restS"] = nil,
		["pace"] = { 0.7, 1.35 },
		["gapS"] = { 0.55, 1.5 },
		["restS"] = { 1.2, 2.8 }
	},
	["caution"] = {
		["span"] = nil,
		["fromStuds"] = 9,
		["toStuds"] = 22,
		["deg"] = nil,
		["legS"] = nil,
		["flipShare"] = 0.6,
		["span"] = { 0.25, 0.9 },
		["deg"] = { 18, 40 },
		["legS"] = { 0.8, 2.2 }
	},
	["first"] = {
		["share"] = 0.93,
		["studs"] = 26,
		["untilS"] = 40
	},
	["lootVary"] = { 0.5, 1.8 }
}
v1.likePlayer = v27
v1.formidable = {
	["fromKills"] = 1,
	["fullKills"] = 5,
	["scale"] = nil,
	["dangerStuds"] = 120,
	["punishAfterS"] = 0.12,
	["punishS"] = 0.7,
	["punish"] = 0.3,
	["shotPause"] = 0.45,
	["puffPause"] = 0.6,
	["chaseStuds"] = 60,
	["replyKeep"] = 0.2,
	["commit"] = 1,
	["bestFrom"] = 0.5,
	["eatBelow"] = 0.85,
	["safeStuds"] = 24,
	["scale"] = { 0.8, 1 }
}
v1.dodge = {
	["share"] = 0.76,
	["react"] = nil,
	["reactS"] = nil,
	["jitterS"] = 0.05,
	["legS"] = nil,
	["zigStuds"] = nil,
	["hop"] = 0.25,
	["flyStuds"] = 80,
	["flyDeg"] = 10,
	["panic"] = 0.3,
	["closeAbove"] = 0.5,
	["closeShy"] = 0.6,
	["acrossStuds"] = 6,
	["lineStuds"] = 3,
	["react"] = { 0.8, 0.95 },
	["reactS"] = { 0.15, 0.35 },
	["legS"] = { 0.25, 0.6 },
	["zigStuds"] = { 3, 6 }
}
return v1