local v1 = {
	["AmbMeadowBirds"] = {
		["kind"] = "bed",
		["level"] = 0.6
	},
	["AmbForestBirds"] = {
		["kind"] = "bed",
		["level"] = 0.6
	},
	["AmbMeadowCrickets"] = {
		["kind"] = "bed",
		["level"] = 0.45
	},
	["AmbForestNightLife"] = {
		["kind"] = "bed",
		["level"] = 0.42
	},
	["AmbMarshFrogs"] = {
		["kind"] = "bed",
		["level"] = 0.45
	},
	["AmbFieldInsects"] = {
		["kind"] = "bed",
		["level"] = 0.4
	},
	["AmbHighlandDay"] = {
		["kind"] = "bed",
		["level"] = 0.45
	},
	["AmbHighlandNight"] = {
		["kind"] = "bed",
		["level"] = 0.4
	},
	["AmbWind"] = {
		["kind"] = "layer",
		["level"] = 0.5
	},
	["AmbStream"] = {
		["kind"] = "layer",
		["level"] = 0.55
	},
	["AmbWaterfall"] = {
		["kind"] = "layer",
		["level"] = 0.8
	},
	["AmbLake"] = {
		["kind"] = "layer",
		["level"] = 0.5
	},
	["WallHum"] = {
		["kind"] = "layer",
		["level"] = 0.5
	},
	["CaveBed"] = {
		["kind"] = "layer",
		["level"] = 0.7
	},
	["PitDrone"] = {
		["kind"] = "layer",
		["level"] = 0.6
	},
	["AmbRain"] = {
		["kind"] = "layer",
		["level"] = 0.5
	},
	["AmbRainRoof"] = {
		["kind"] = "layer",
		["level"] = 0.35
	},
	["AmbJungleBirds"] = {
		["kind"] = "bed",
		["level"] = 0.6
	},
	["AmbRuinWind"] = {
		["kind"] = "bed",
		["level"] = 0.6
	},
	["AmbDesertWind"] = {
		["kind"] = "bed",
		["level"] = 0.45
	},
	["AmbTownWind"] = {
		["kind"] = "bed",
		["level"] = 0.28
	},
	["AmbCanyonWind"] = {
		["kind"] = "bed",
		["level"] = 0.45
	},
	["AmbSnowDay"] = {
		["kind"] = "bed",
		["level"] = 0.45
	},
	["AmbSnowNight"] = {
		["kind"] = "bed",
		["level"] = 0.4
	}
}
for _, v2 in v1 do
	table.freeze(v2)
end
local v3 = {
	["meadow"] = {
		["day"] = "AmbMeadowBirds",
		["night"] = "AmbMeadowCrickets",
		["wind"] = 1.3,
		["open"] = true,
		["life"] = nil,
		["life"] = { "BirdChirp", "CrowCaw" }
	},
	["cornucopia"] = {
		["day"] = "AmbMeadowBirds",
		["night"] = "AmbMeadowCrickets",
		["wind"] = 1.4,
		["open"] = true,
		["life"] = nil,
		["life"] = { "CrowCaw" }
	},
	["forest"] = {
		["day"] = "AmbForestBirds",
		["night"] = "AmbForestNightLife",
		["open"] = true,
		["life"] = nil,
		["life"] = {
			"BirdChirp",
			"BirdTakeoff",
			"PineCreak",
			"CrowCaw",
			"OwlHoot"
		}
	},
	["ruins"] = {
		["day"] = "AmbForestBirds",
		["night"] = "AmbForestNightLife",
		["open"] = true,
		["life"] = nil,
		["life"] = { "BirdChirp", "CrowCaw" }
	},
	["lake"] = {
		["day"] = "AmbMeadowBirds",
		["night"] = "AmbMeadowCrickets",
		["layers"] = nil,
		["open"] = true,
		["life"] = nil,
		["layers"] = {
			["AmbLake"] = 1
		},
		["life"] = { "BirdChirp", "BirdTakeoff" }
	},
	["fields"] = {
		["day"] = "AmbFieldInsects",
		["night"] = "AmbMeadowCrickets",
		["wind"] = 1.4,
		["open"] = true,
		["life"] = nil,
		["life"] = { "BirdChirp", "HawkCry" }
	},
	["marsh"] = {
		["day"] = "AmbMarshFrogs",
		["night"] = "AmbMarshFrogs",
		["open"] = true,
		["life"] = nil,
		["life"] = { "CrowCaw" }
	},
	["rock"] = {
		["day"] = "AmbHighlandDay",
		["night"] = "AmbHighlandNight",
		["wind"] = 1.6,
		["open"] = true,
		["life"] = nil,
		["life"] = { "HawkCry", "CrowCaw" }
	},
	["outpost"] = {
		["day"] = "AmbHighlandDay",
		["night"] = "AmbHighlandNight",
		["wind"] = 1.3,
		["open"] = true,
		["life"] = nil,
		["life"] = { "CrowCaw" }
	},
	["cave"] = {
		["layers"] = nil,
		["open"] = false,
		["rain"] = 0.3,
		["layers"] = {
			["CaveBed"] = 1
		}
	},
	["pit"] = {
		["layers"] = nil,
		["open"] = false,
		["rain"] = 0,
		["layers"] = {
			["PitDrone"] = 1,
			["WallHum"] = 0.7,
			["AmbWind"] = 0.4
		}
	},
	["city"] = {
		["day"] = "AmbRuinWind",
		["night"] = "AmbForestNightLife",
		["wind"] = 1.2,
		["open"] = true,
		["life"] = nil,
		["life"] = { "RuinCreak", "ParrotChirp", "HawkCry" }
	},
	["jungle"] = {
		["day"] = "AmbJungleBirds",
		["night"] = "AmbForestNightLife",
		["layers"] = nil,
		["open"] = true,
		["life"] = nil,
		["layers"] = {
			["AmbFieldInsects"] = 0.7
		},
		["life"] = { "ParrotChirp", "BirdTakeoff", "HawkCry" }
	},
	["canal"] = {
		["day"] = "AmbJungleBirds",
		["night"] = "AmbForestNightLife",
		["open"] = true,
		["life"] = nil,
		["life"] = { "ParrotChirp", "BirdTakeoff" }
	},
	["desert"] = {
		["day"] = "AmbDesertWind",
		["night"] = "AmbMeadowCrickets",
		["wind"] = 1.3,
		["open"] = true,
		["life"] = nil,
		["life"] = { "HawkCry" }
	},
	["boneyard"] = {
		["day"] = "AmbDesertWind",
		["night"] = "AmbMeadowCrickets",
		["wind"] = 1.3,
		["open"] = true,
		["life"] = nil,
		["life"] = { "HawkCry", "CrowCaw" }
	},
	["town"] = {
		["day"] = "AmbTownWind",
		["night"] = "AmbMeadowCrickets",
		["wind"] = 0.8,
		["open"] = true,
		["life"] = nil,
		["life"] = { "SignCreak", "HawkCry" }
	},
	["canyon"] = {
		["day"] = "AmbCanyonWind",
		["night"] = "AmbCanyonWind",
		["wind"] = 0.9,
		["open"] = true,
		["life"] = nil,
		["life"] = { "HawkCry" }
	},
	["oasis"] = {
		["day"] = "AmbMarshFrogs",
		["night"] = "AmbMarshFrogs",
		["layers"] = nil,
		["open"] = true,
		["life"] = nil,
		["layers"] = {
			["AmbLake"] = 0.6
		},
		["life"] = { "BirdChirp", "HawkCry" }
	},
	["snowfield"] = {
		["day"] = "AmbSnowDay",
		["night"] = "AmbSnowNight",
		["wind"] = 1.6,
		["open"] = true,
		["life"] = nil,
		["life"] = { "HawkCry", "CrowCaw" }
	},
	["snowwood"] = {
		["day"] = "AmbSnowDay",
		["night"] = "AmbSnowNight",
		["wind"] = 0.8,
		["open"] = true,
		["life"] = nil,
		["life"] = { "PineCreak", "CrowCaw", "OwlHoot" }
	},
	["coldbase"] = {
		["day"] = "AmbSnowDay",
		["night"] = "AmbSnowNight",
		["wind"] = 1.2,
		["open"] = true,
		["life"] = nil,
		["life"] = { "CrowCaw" }
	},
	["frozenlake"] = {
		["day"] = "AmbSnowDay",
		["night"] = "AmbSnowNight",
		["wind"] = 1.8,
		["open"] = true,
		["life"] = nil,
		["life"] = { "HawkCry" }
	}
}
local v4 = {
	["AmbWaterfall"] = true,
	["WallHum"] = true
}
for _, v5 in v3 do
	if v5.layers then
		table.freeze(v5.layers)
	end
	if v5.life then
		table.freeze(v5.life)
	end
	table.freeze(v5)
end
local v6 = {
	["BirdChirp"] = {
		["when"] = "day",
		["gapS"] = nil,
		["burst"] = nil,
		["burstGapS"] = 0.4,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 2, 7 },
		["burst"] = { 1, 3 },
		["distance"] = { 16, 55 },
		["height"] = { 5, 20 }
	},
	["BirdTakeoff"] = {
		["when"] = "day",
		["gapS"] = nil,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 18, 45 },
		["distance"] = { 22, 50 },
		["height"] = { 1, 6 }
	},
	["CrowCaw"] = {
		["when"] = "any",
		["gapS"] = nil,
		["burst"] = nil,
		["burstGapS"] = 0.7,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 14, 32 },
		["burst"] = { 1, 2 },
		["distance"] = { 60, 160 },
		["height"] = { 20, 50 }
	},
	["HawkCry"] = {
		["when"] = "day",
		["gapS"] = nil,
		["distance"] = nil,
		["height"] = nil,
		["raptor"] = true,
		["gapS"] = { 35, 80 },
		["distance"] = { 90, 200 },
		["height"] = { 60, 110 }
	},
	["OwlHoot"] = {
		["when"] = "night",
		["gapS"] = nil,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 14, 30 },
		["distance"] = { 40, 110 },
		["height"] = { 10, 30 }
	},
	["PineCreak"] = {
		["when"] = "any",
		["gapS"] = nil,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 7, 18 },
		["distance"] = { 10, 36 },
		["height"] = { 6, 16 }
	},
	["ParrotChirp"] = {
		["when"] = "day",
		["gapS"] = nil,
		["burst"] = nil,
		["burstGapS"] = 0.35,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 3, 9 },
		["burst"] = { 1, 3 },
		["distance"] = { 18, 60 },
		["height"] = { 8, 26 }
	},
	["RuinCreak"] = {
		["when"] = "any",
		["gapS"] = nil,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 10, 24 },
		["distance"] = { 40, 90 },
		["height"] = { 4, 22 }
	},
	["SignCreak"] = {
		["when"] = "any",
		["gapS"] = nil,
		["distance"] = nil,
		["height"] = nil,
		["gapS"] = { 6, 14 },
		["distance"] = { 8, 30 },
		["height"] = { 3, 8 }
	}
}
local v7 = {
	["cornucopia"] = "cornucopia",
	["pinewood"] = "forest",
	["falls"] = "forest",
	["lake"] = "lake",
	["goldfields"] = "fields",
	["outpost"] = "outpost",
	["fenmarsh"] = "marsh",
	["greyrock"] = "rock",
	["ruins"] = "ruins",
	["brookway"] = "meadow",
	["cave"] = "cave",
	["pit"] = "pit",
	["plaza"] = "city",
	["stacks"] = "city",
	["market"] = "city",
	["station"] = "city",
	["heights"] = "jungle",
	["temple"] = "jungle",
	["gardens"] = "jungle",
	["canal"] = "canal",
	["lagoon"] = "lake",
	["rootworks"] = "marsh",
	["town"] = "town",
	["railyard"] = "desert",
	["dunes"] = "desert",
	["flats"] = "desert",
	["mesas"] = "desert",
	["ranch"] = "desert",
	["boneyard"] = "boneyard",
	["canyon"] = "canyon",
	["mine"] = "canyon",
	["oasis"] = "oasis",
	["basin"] = "snowfield",
	["runs"] = "snowfield",
	["teeth"] = "snowfield",
	["array"] = "snowfield",
	["drifts"] = "snowfield",
	["pinewall"] = "snowwood",
	["deepwood"] = "snowwood",
	["kestrel"] = "coldbase",
	["glass"] = "frozenlake"
}
for _, v8 in v6 do
	table.freeze(v8.gapS)
	table.freeze(v8.distance)
	table.freeze(v8.height)
	if v8.burst then
		table.freeze(v8.burst)
	end
	table.freeze(v8)
end
local v9 = {
	["High"] = {
		["lifeRate"] = 1,
		["raptors"] = true,
		["othersRadius"] = 90,
		["othersPerPoll"] = 6,
		["underwater"] = true
	},
	["Mid"] = {
		["lifeRate"] = 1,
		["raptors"] = true,
		["othersRadius"] = 90,
		["othersPerPoll"] = 6,
		["underwater"] = true
	},
	["Low"] = {
		["lifeRate"] = 0.6,
		["raptors"] = true,
		["othersRadius"] = 70,
		["othersPerPoll"] = 4,
		["underwater"] = true
	},
	["Potato"] = {
		["lifeRate"] = 0.35,
		["raptors"] = false,
		["othersRadius"] = 45,
		["othersPerPoll"] = 3,
		["underwater"] = false
	}
}
for _, v10 in v9 do
	table.freeze(v10)
end
local v11 = table.freeze
local v12 = {
	["zones"] = nil,
	["fallbackZone"] = "meadow",
	["mapZones"] = nil,
	["channels"] = nil,
	["positional"] = nil,
	["waterChannel"] = "AmbStream",
	["windChannel"] = "AmbWind",
	["mixer"] = nil,
	["dayNight"] = nil,
	["wind"] = nil,
	["emitters"] = nil,
	["falls"] = nil,
	["wall"] = nil,
	["roof"] = nil,
	["rain"] = nil,
	["underwater"] = nil,
	["life"] = nil,
	["lifeMinGapS"] = 1.2,
	["lifeCheckS"] = 0.1,
	["phases"] = nil,
	["quality"] = nil,
	["muffle"] = nil,
	["footsteps"] = nil,
	["zones"] = table.freeze(v3),
	["mapZones"] = table.freeze(v7),
	["channels"] = table.freeze(v1),
	["positional"] = table.freeze(v4),
	["mixer"] = table.freeze({
		["sampleS"] = 0.5,
		["stepHz"] = 15,
		["fadeS"] = 2,
		["maxBeds"] = 3,
		["maxBedsPhone"] = 2,
		["maxBedsPotato"] = 1,
		["spareFading"] = 2,
		["minLevel"] = 0.01,
		["enterAt"] = 0.03,
		["indoorShare"] = 0.45
	}),
	["dayNight"] = table.freeze({
		["nightBelow"] = 0.2,
		["dayAbove"] = 0.6
	}),
	["wind"] = table.freeze({
		["baseY"] = 22,
		["perStud"] = 0.01,
		["cap"] = 1,
		["floor"] = 0.2
	}),
	["emitters"] = table.freeze({
		["tag"] = "Emitter",
		["nearShare"] = 0.2,
		["edge"] = 0.25,
		["defaultRange"] = 40
	}),
	["falls"] = table.freeze({
		["channel"] = "AmbWaterfall",
		["range"] = 160
	}),
	["wall"] = table.freeze({
		["channel"] = "WallHum",
		["range"] = 60
	}),
	["roof"] = table.freeze({
		["rayUp"] = 60
	}),
	["rain"] = table.freeze({
		["channel"] = "AmbRain",
		["roofChannel"] = "AmbRainRoof",
		["hush"] = 0.5
	}),
	["underwater"] = table.freeze({
		["lowpassHz"] = 500,
		["checkS"] = 0.2,
		["occupancy"] = 0.5,
		["duck"] = 0.25
	}),
	["life"] = table.freeze(v6),
	["phases"] = table.freeze({
		["waiting"] = 0.3,
		["arrival"] = 0.3
	}),
	["quality"] = table.freeze(v9),
	["muffle"] = table.freeze({
		["deathHz"] = 800,
		["countdownHz"] = 800,
		["countdownS"] = 3,
		["earRingHz"] = 600,
		["earRingS"] = 1.5
	})
}
local v13 = table.freeze
local v14 = {
	["gaits"] = nil,
	["strides"] = nil,
	["teleportStuds"] = 30,
	["othersRadius"] = 90,
	["othersBoost"] = 1.25,
	["othersNear"] = 10,
	["pollS"] = 0.05,
	["othersMaxPerPoll"] = 6,
	["waterName"] = "Water",
	["landing"] = nil,
	["jumpVolume"] = 0.8,
	["othersJumpVy"] = 24,
	["othersFallVy"] = -18,
	["othersGroundVy"] = 3,
	["othersSprintScale"] = 1.4,
	["footDrop"] = 3.2,
	["rayExtra"] = 1.5,
	["slide"] = nil,
	["defaultSounds"] = nil,
	["gaits"] = table.freeze({
		["Walk"] = table.freeze({
			["volume"] = 1.15,
			["range"] = 60,
			["pitch"] = 1
		}),
		["Sprint"] = table.freeze({
			["volume"] = 1.38,
			["range"] = 100,
			["pitch"] = 1.04
		}),
		["Crouch"] = table.freeze({
			["volume"] = 0.3,
			["range"] = 15,
			["pitch"] = 0.96
		}),
		["Climb"] = table.freeze({
			["volume"] = 0.9,
			["range"] = 30,
			["pitch"] = 1
		}),
		["Swim"] = table.freeze({
			["volume"] = 1,
			["range"] = 60,
			["pitch"] = 1
		}),
		["SwimFast"] = table.freeze({
			["volume"] = 1.3,
			["range"] = 80,
			["pitch"] = 1
		})
	}),
	["strides"] = table.freeze({
		["crouch"] = 3.6,
		["walk"] = 5.4,
		["sprint"] = 5.4,
		["swim"] = 6,
		["climb"] = 2.2,
		["minSpeed"] = 2
	}),
	["landing"] = table.freeze({
		["soft"] = 10,
		["hard"] = 70,
		["full"] = 120,
		["minVolume"] = 0.35
	}),
	["slide"] = table.freeze({
		["stance"] = "Sprint",
		["pitch"] = 0.62,
		["gain"] = 1.7,
		["drop"] = nil,
		["freshS"] = 1,
		["ownGapS"] = 1,
		["drop"] = table.freeze({
			["name"] = "Land",
			["volume"] = 0.45,
			["pitch"] = 0.85
		})
	}),
	["defaultSounds"] = table.freeze({
		"Running",
		"Jumping",
		"Landing",
		"FreeFalling",
		"Climbing",
		"Swimming",
		"Splash",
		"GettingUp",
		"Died"
	})
}
v12.footsteps = v13(v14)
return v11(v12)