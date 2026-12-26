local v1 = {
	["health"] = 113,
	["grow"] = {
		["hp"] = 15,
		["heal"] = 15,
		["damage"] = 1,
		["capKills"] = 6,
		["scales"] = nil,
		["scales"] = {
			1.18,
			1.32,
			1.4,
			1.45,
			1.48,
			1.5
		}
	},
	["pieces"] = {
		["SnowBase"] = {
			["from"] = 0
		},
		["SnowHead"] = {
			["from"] = 0
		},
		["StickL"] = {
			["from"] = 0
		},
		["StickR"] = {
			["from"] = 0
		},
		["SnowMiddle"] = {
			["from"] = 1
		},
		["ScarfTail"] = {
			["from"] = 2
		},
		["Beanie"] = {
			["from"] = 3,
			["to"] = 5
		},
		["Frost"] = {
			["from"] = 4
		},
		["Crown"] = {
			["from"] = 6
		}
	},
	["stackFrom"] = 1,
	["shard"] = {
		["flightS"] = 0.75,
		["popOver"] = 1.1,
		["popS"] = 0.2,
		["fallbackUp"] = 6
	},
	["memoryS"] = 6,
	["attacks"] = {
		["melee"] = true,
		["arrow"] = true,
		["dart"] = true,
		["spear"] = true,
		["snowball"] = true,
		["trap"] = true
	},
	["defends"] = {
		["melee"] = true,
		["arrow"] = true,
		["dart"] = true,
		["spear"] = true,
		["snowball"] = true,
		["trap"] = true,
		["snowman"] = true,
		["falcon"] = true,
		["missile"] = true
	},
	["throw"] = {
		["damage"] = 5,
		["everyS"] = 1.2,
		["firstS"] = 0.5,
		["windupS"] = 0.3,
		["range"] = 60,
		["speed"] = 120,
		["gravity"] = 40,
		["spread"] = 0.6,
		["push"] = 10,
		["lift"] = 4,
		["maxFlightS"] = 1.6,
		["radius"] = 0.5,
		["own"] = false
	},
	["volley"] = {
		["steps"] = {
			{
				["kills"] = 1,
				["balls"] = 2
			},
			{
				["kills"] = 3,
				["balls"] = 3
			}
		},
		["fanStuds"] = { 0, 0.3, 0.8 }
	},
	["lock"] = {
		["loseS"] = 8,
		["leashStuds"] = 80
	},
	["chill"] = {
		["mult"] = 0.75,
		["seconds"] = 1
	},
	["mend"] = {
		["afterS"] = 4
	},
	["follow"] = {
		["back"] = 4.9,
		["left"] = 3.4,
		["restStuds"] = 6,
		["slackStuds"] = 11,
		["tooNearStuds"] = 3.2,
		["clearStuds"] = 2.6,
		["movingSpeed"] = 2,
		["speed"] = 26,
		["hz"] = 10,
		["lead"] = 1.6,
		["arriveStuds"] = 1.5,
		["nearStuds"] = 6,
		["teleportStuds"] = 110,
		["stuckS"] = 3,
		["stuckStuds"] = 2,
		["blockedS"] = 1.2,
		["groundUp"] = 8,
		["groundDown"] = 40,
		["maxForce"] = 200000,
		["responsiveness"] = 40,
		["turnResponsiveness"] = 18
	},
	["spawnPhases"] = {
		["live"] = true,
		["countdown"] = true,
		["deathmatch"] = true
	},
	["throwPhases"] = {
		["live"] = true,
		["countdown"] = true,
		["deathmatch"] = true
	},
	["spawnCheckS"] = 0.5,
	["fxStuds"] = 300,
	["melt"] = {
		["holdS"] = 2.5
	},
	["arcSlack"] = 12,
	["atSlack"] = 1.2,
	["tiers"] = {
		["High"] = {
			["animateStuds"] = 220,
			["puff"] = 12,
			["flakes"] = 8
		},
		["Mid"] = {
			["animateStuds"] = 180,
			["puff"] = 10,
			["flakes"] = 6
		},
		["Low"] = {
			["animateStuds"] = 140,
			["puff"] = 7,
			["flakes"] = 4
		},
		["Potato"] = {
			["animateStuds"] = 90,
			["puff"] = 5,
			["flakes"] = 3
		}
	},
	["idle"] = {
		["swayDeg"] = 4,
		["armDeg"] = 7,
		["periodS"] = 2.6
	},
	["walk"] = {
		["waddleHz"] = 2.6,
		["waddleDeg"] = 7,
		["hop"] = 0.18,
		["walkSpeed"] = 12
	},
	["throwArm"] = {
		["backDeg"] = 130,
		["forwardDeg"] = 40,
		["snapS"] = 0.1,
		["recoverS"] = 0.35,
		["twistDeg"] = 18
	},
	["hit"] = {
		["rockDeg"] = 12,
		["rockS"] = 0.3
	},
	["growLook"] = {
		["hop"] = 0.6,
		["popS"] = 0.35
	},
	["ball"] = {
		["size"] = 0.8,
		["color"] = "#F6F9FC",
		["trailS"] = 0,
		["spinHz"] = 2.2
	},
	["shardLook"] = {
		["size"] = nil,
		["color"] = "#BFEFFF",
		["glow"] = "#7FE7FF",
		["arc"] = 3.5,
		["trailEvery"] = 0.04,
		["burst"] = 14,
		["colors"] = nil,
		["sparkleSize"] = 0.26,
		["sparkleSpeed"] = nil,
		["sparkleLifeS"] = 0.7,
		["ringSize"] = 5,
		["ringS"] = 0.45,
		["size"] = { 0.32, 0.7 },
		["colors"] = {
			"#E8FBFF",
			"#A9DDF1",
			"#7FE7FF",
			"#FFFFFF"
		},
		["sparkleSpeed"] = { 7, 14 }
	},
	["puff"] = {
		["colors"] = nil,
		["size"] = 0.42,
		["speed"] = nil,
		["up"] = 4,
		["gravity"] = 18,
		["drag"] = 3.2,
		["lifeS"] = 0.7,
		["colors"] = { "#F6F9FC", "#E4EDF5", "#FFFFFF" },
		["speed"] = { 6, 12 }
	},
	["meltLook"] = {
		["slumpS"] = 1.4,
		["puddleS"] = 6,
		["fadeS"] = 1.2,
		["puddleColor"] = "#CFE3F2",
		["puddleSize"] = 4.4
	},
	["bar"] = {
		["showStuds"] = 90,
		["width"] = 58,
		["height"] = 7,
		["above"] = 1.3,
		["hideAfterS"] = 5,
		["fill"] = "#9FD8FF",
		["low"] = "#FF8FA3",
		["back"] = "#1B2230"
	},
	["sounds"] = {
		["throw"] = "SnowmanThrow",
		["hit"] = "SnowmanHit",
		["grow"] = "SnowmanGrow",
		["melt"] = "SnowmanMelt",
		["poof"] = "SnowmanPoof",
		["shard"] = "SnowmanShard"
	}
}
return v1