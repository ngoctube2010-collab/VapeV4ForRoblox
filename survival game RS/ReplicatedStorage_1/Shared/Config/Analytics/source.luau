local v1 = {
	["onboarding"] = table.freeze({
		"Joined",
		"PressedPlay",
		"MatchFound",
		"ArrivedArena",
		"RoseFromTube",
		"FinishedMatch",
		"QueuedAgain"
	}),
	["match"] = table.freeze({
		["name"] = "Match",
		["steps"] = nil,
		["steps"] = table.freeze({
			"Queued",
			"Matched",
			"Arrived",
			"Launched",
			"MatchOver",
			"Requeued"
		})
	}),
	["firstTime"] = table.freeze({
		["name"] = "FirstMatchTime",
		["session"] = "first",
		["steps"] = nil,
		["at"] = nil,
		["steps"] = table.freeze({
			"Arrived",
			"RoseFromTube",
			"Played5s",
			"Played10s",
			"Played30s",
			"Played60s",
			"Played2m",
			"Played3m",
			"Played5m",
			"Played10m",
			"Played15m"
		}),
		["at"] = table.freeze({
			5,
			10,
			30,
			60,
			120,
			180,
			300,
			600,
			900
		})
	}),
	["firstActions"] = table.freeze({
		["name"] = "FirstMatchActions",
		["session"] = "first",
		["steps"] = nil,
		["kills"] = 5,
		["steps"] = table.freeze({
			"RoseFromTube",
			"OpenedChest",
			"LootedItem",
			"GotInFight",
			"1Kill",
			"2Kills",
			"3Kills",
			"4Kills",
			"5Kills"
		})
	}),
	["endings"] = table.freeze({ "finished", "quit", "server_closing" }),
	["firstPollS"] = 0.5,
	["deathChest"] = table.freeze({
		["name"] = "DeathChest",
		["steps"] = nil,
		["needs"] = nil,
		["windowS"] = 600,
		["killers"] = nil,
		["steps"] = table.freeze({
			"Fell",
			"ChestShown",
			"ChestTapped",
			"ChestPrompt",
			"ChestBought"
		}),
		["needs"] = table.freeze({
			0,
			1,
			1,
			3,
			4
		}),
		["killers"] = table.freeze({ "player", "bot" })
	}),
	["step"] = table.freeze({
		["queued"] = 1,
		["matched"] = 2,
		["arrived"] = 3,
		["launched"] = 4,
		["matchOver"] = 5,
		["requeued"] = 6
	}),
	["onboard"] = table.freeze({
		["joined"] = 1,
		["pressedPlay"] = 2,
		["matchFound"] = 3,
		["arrivedArena"] = 4,
		["roseFromTube"] = 5,
		["finishedMatch"] = 6,
		["queuedAgain"] = 7
	}),
	["events"] = table.freeze({
		["leave"] = "Leave",
		["queueWait"] = "QueueWait",
		["matchResult"] = "MatchResult",
		["requeue"] = "Requeue",
		["sessionMatches"] = "SessionMatches",
		["matchActions"] = "MatchActions",
		["leftSpawn"] = "LeftSpawn",
		["matchBots"] = "MatchBots",
		["roleMatch"] = "RoleMatch",
		["roleChange"] = "RoleChange",
		["roleLevel"] = "RoleLevel",
		["roleBuy"] = "RoleBuy",
		["matchMap"] = "MatchMap",
		["matchWeather"] = "MatchWeather",
		["pitchShown"] = "PitchShown",
		["pitchTap"] = "PitchTap",
		["pitchSale"] = "PitchSale",
		["revengeOffered"] = "RevengeOffered",
		["revengeTap"] = "RevengeTap",
		["revengePrompt"] = "RevengePrompt",
		["revengeStruck"] = "RevengeStruck",
		["revengeCredited"] = "RevengeCredited",
		["revengeSkipped"] = "RevengeSkipped",
		["revengeArm"] = "RevengeArm",
		["revengeHeld"] = "RevengeHeld",
		["cardsChestEarned"] = "CardsChestEarned",
		["cardsChestOpened"] = "CardsChestOpened",
		["cardsUnlocked"] = "CardsUnlocked",
		["cardsLevelUp"] = "CardsLevelUp",
		["crateOffered"] = "CrateOffered",
		["cratePrompt"] = "CratePrompt",
		["crateBought"] = "CrateBought",
		["bracketMoved"] = "BracketMoved",
		["abDay"] = "AbDay",
		["abMatch"] = "AbMatch",
		["abRobux"] = "AbRobux",
		["modFlag"] = "ModFlag",
		["modReport"] = "ModReport",
		["modBan"] = "ModBan",
		["modAppeal"] = "ModAppeal",
		["modAdmin"] = "ModAdmin",
		["laneFinish"] = "LaneFinish",
		["laneRequeue"] = "LaneRequeue",
		["splitLoad"] = "SplitLoad",
		["matchWait"] = "MatchWait",
		["robuxSpent"] = "RobuxSpent",
		["mapFirst"] = "MapFirst",
		["mapSecret"] = "MapSecret",
		["firstCrate"] = "FirstCrate",
		["clientPerf"] = "ClientPerf",
		["gymSit"] = "GymSit"
	}),
	["fields"] = table.freeze({
		["Leave"] = table.freeze({ "where", "recent", "matches" }),
		["QueueWait"] = table.freeze({ "queueEnd", "wait", "place" }),
		["MatchResult"] = table.freeze({ "outcome", "kills", "alive" }),
		["Requeue"] = table.freeze({ "via", "outcome", "requeueWait" }),
		["SessionMatches"] = table.freeze({ "matches", "session", "place" }),
		["MatchActions"] = table.freeze({ "chest", "combat", "cohort" }),
		["LeftSpawn"] = table.freeze({ "played", "spawnWait", "matches" }),
		["MatchBots"] = table.freeze({ "outcome", "bots", "humans" }),
		["RoleMatch"] = table.freeze({ "role", "level", "how" }),
		["RoleChange"] = table.freeze({ "role", "changeWhere", "owning" }),
		["RoleLevel"] = table.freeze({ "role", "games", "coinsLeft" }),
		["RoleBuy"] = table.freeze({ "role", "paid", "games" }),
		["MatchMap"] = table.freeze({ "map", "outcome", "kills" }),
		["MatchWeather"] = table.freeze({ "weather", "outcome", "alive" }),
		["PitchShown"] = table.freeze({ "role", "pitchState", "pitchLine" }),
		["PitchTap"] = table.freeze({ "role", "pitchKey", "pitchLine" }),
		["PitchSale"] = table.freeze({ "role", "pitchSale", "pitchLine" }),
		["RevengeOffered"] = table.freeze({ "revengeKind", "revengePhase", "kills" }),
		["RevengeTap"] = table.freeze({ "revengeKind", "revengeAnswer", "revengePhase" }),
		["RevengePrompt"] = table.freeze({ "revengeKind", "revengeEnd", "revengePhase" }),
		["RevengeStruck"] = table.freeze({ "revengeKind", "revengePhase", "revengeChain" }),
		["RevengeCredited"] = table.freeze({ "revengeKind", "revengeWhy", "place" }),
		["RevengeSkipped"] = table.freeze({ "revengeKind", "revengePhase", "revengeLeft" }),
		["RevengeArm"] = table.freeze({ "revengeArm", "spender", "place" }),
		["RevengeHeld"] = table.freeze({ "revengeKind", "spender", "revengePhase" }),
		["CardsChestEarned"] = table.freeze({ "variant", "chestTier", "kills" }),
		["CardsChestOpened"] = table.freeze({ "variant", "chestTier", "chestSource" }),
		["CardsUnlocked"] = table.freeze({ "variant", "role", "cardSource" }),
		["CardsLevelUp"] = table.freeze({ "variant", "role", "games" }),
		["CrateOffered"] = table.freeze({ "variant", "crateKind", "crateWhere" }),
		["CratePrompt"] = table.freeze({ "variant", "crateKind", "crateAnswer" }),
		["CrateBought"] = table.freeze({ "variant", "crateKind", "place" }),
		["BracketMoved"] = table.freeze({ "variant", "bracketMove", "bracketTier" }),
		["AbDay"] = table.freeze({ "variant", "abDay", "games" }),
		["AbMatch"] = table.freeze({ "variant", "kills", "games" }),
		["AbRobux"] = table.freeze({ "variant", "abProduct", "games" }),
		["ModFlag"] = table.freeze({ "modKind", "modAct", "modPing" }),
		["ModReport"] = table.freeze({ "modReason", "modSubject", "modFrom" }),
		["ModBan"] = table.freeze({ "modSource", "modReason", "modLength" }),
		["ModAppeal"] = table.freeze({ "modDecision", "modSource", "modLength" }),
		["ModAdmin"] = table.freeze({ "adminAct", "adminTarget", "place" }),
		["LaneFinish"] = table.freeze({ "queueLane", "placeBucket", "games" }),
		["LaneRequeue"] = table.freeze({ "queueLane", "placeBucket", "via" }),
		["SplitLoad"] = table.freeze({ "loadMs", "pods", "loadPhase" }),
		["MatchWait"] = table.freeze({ "waitArm", "queueLane", "waitStep" }),
		["RobuxSpent"] = table.freeze({ "spender", "revengeArm", "robuxItem" }),
		["MapFirst"] = table.freeze({ "map", "mapStep", "mapKind" }),
		["MapSecret"] = table.freeze({ "map", "egg", "eggStep" }),
		["FirstCrate"] = table.freeze({ "firstCrateArm", "firstCrateStep", "bracketTier" }),
		["ClientPerf"] = table.freeze({ "perfDevice", "map", "perfLow" }),
		["GymSit"] = table.freeze({ "gymEnd", "gymPump", "matches" })
	}),
	["roleEvents"] = table.freeze({
		"RoleMatch",
		"RoleChange",
		"RoleLevel",
		"RoleBuy"
	}),
	["pitchEvents"] = table.freeze({ "PitchShown", "PitchTap", "PitchSale" }),
	["pitchStates"] = table.freeze({ "buy", "unlock", "need" }),
	["pitchLines"] = table.freeze({
		"win",
		"edge",
		"near",
		"plain"
	}),
	["pitchKeys"] = table.freeze({
		"buy",
		"unlock",
		"coins",
		"open",
		"crate"
	}),
	["pitchSales"] = table.freeze({
		"coins",
		"robux",
		"pass",
		"level"
	}),
	["revengeEvents"] = table.freeze({
		"RevengeOffered",
		"RevengeTap",
		"RevengePrompt",
		"RevengeStruck",
		"RevengeCredited",
		"RevengeSkipped",
		"RevengeArm",
		"RevengeHeld"
	}),
	["revengeKinds"] = table.freeze({ "first", "again", "free" }),
	["revengePhases"] = table.freeze({
		"live",
		"countdown",
		"deathmatch",
		"other"
	}),
	["revengeAnswers"] = table.freeze({
		"prompted",
		"used",
		"busy",
		"offline",
		"notforsale",
		"gone",
		"toofast",
		"error"
	}),
	["revengeEnds"] = table.freeze({ "bought", "closed" }),
	["revengeChains"] = table.freeze({ "first", "chain" }),
	["revengeWhys"] = table.freeze({
		"window",
		"killer",
		"over",
		"gone",
		"elsewhere",
		"skip"
	}),
	["revengeArms"] = table.freeze({ "A", "B" }),
	["spenders"] = table.freeze({ "yes", "no", "unknown" }),
	["spendEvents"] = table.freeze({ "RobuxSpent" }),
	["firstCrateEvents"] = table.freeze({ "FirstCrate" }),
	["firstCrateArms"] = table.freeze({ "A", "B" }),
	["firstCrateSteps"] = table.freeze({
		"shown",
		"opened",
		"equipped",
		"replayed"
	}),
	["robuxItems"] = table.freeze({
		"pass",
		"coins",
		"revenge",
		"crate"
	}),
	["cardsEvents"] = table.freeze({
		"CardsChestEarned",
		"CardsChestOpened",
		"CardsUnlocked",
		"CardsLevelUp",
		"CrateOffered",
		"CratePrompt",
		"CrateBought",
		"BracketMoved",
		"AbDay",
		"AbMatch",
		"AbRobux"
	}),
	["variants"] = table.freeze({ "coins", "cards" }),
	["chestTiers"] = table.freeze({
		"worn",
		"iron",
		"gilded",
		"construct"
	}),
	["chestSources"] = table.freeze({
		"match",
		"crate",
		"daily",
		"sewer",
		"social",
		"present",
		"clan"
	}),
	["cardSources"] = table.freeze({
		"first",
		"match",
		"crate",
		"pass",
		"rules",
		"gym",
		"daily",
		"sewer",
		"social",
		"present",
		"clan"
	}),
	["crateKinds"] = table.freeze({ "first", "again" }),
	["crateWheres"] = table.freeze({ "death", "shop" }),
	["crateAnswers"] = table.freeze({
		"prompted",
		"busy",
		"offline",
		"notforsale",
		"notcards",
		"unavailable",
		"error"
	}),
	["bracketMoves"] = table.freeze({ "up", "down", "lift" }),
	["bracketTiers"] = table.freeze({
		"0",
		"1",
		"2",
		"3"
	}),
	["abDays"] = table.freeze({ "d0", "d1", "d7" }),
	["abDayAt"] = table.freeze({
		["d0"] = 0,
		["d1"] = 1,
		["d7"] = 7
	}),
	["abProducts"] = table.freeze({
		"crate",
		"pass",
		"pack",
		"revenge"
	}),
	["modEvents"] = table.freeze({
		"ModFlag",
		"ModReport",
		"ModBan",
		"ModAppeal",
		"ModAdmin"
	}),
	["modKinds"] = table.freeze({
		"fly",
		"speed",
		"tp",
		"noclip",
		"mixed"
	}),
	["modActs"] = table.freeze({ "flag", "correct", "severe" }),
	["modReasons"] = table.freeze({
		"fly",
		"speed",
		"tp",
		"walls",
		"aim",
		"other"
	}),
	["modSubjects"] = table.freeze({ "player", "bot" }),
	["modFroms"] = table.freeze({ "card", "spectate", "settings" }),
	["modSources"] = table.freeze({
		"command",
		"spectate",
		"panel",
		"auto"
	}),
	["modLengths"] = table.freeze({
		"hour",
		"day",
		"week",
		"month",
		"perm"
	}),
	["modDecisions"] = table.freeze({
		"sent",
		"lifted",
		"upheld",
		"ended"
	}),
	["adminActs"] = table.freeze({ "set_tier", "reset_cards" }),
	["adminTargets"] = table.freeze({ "self", "other" }),
	["statEvents"] = table.freeze({ "LaneFinish", "LaneRequeue" }),
	["queueLanes"] = table.freeze({
		"t0",
		"t1",
		"t2",
		"t3",
		"duo"
	}),
	["waitArms"] = table.freeze({ "now", "long" }),
	["waitSteps"] = table.freeze({
		"here",
		"seconds",
		"late",
		"left"
	}),
	["placeBuckets"] = table.freeze({
		"1",
		"2",
		"3",
		"4-5",
		"6-10",
		"11+",
		"quit"
	}),
	["loadPhases"] = table.freeze({
		"waiting",
		"arrival",
		"launch",
		"live",
		"countdown",
		"deathmatch",
		"ended"
	}),
	["roles"] = table.freeze({
		"baker",
		"hunter",
		"assassin",
		"fighter",
		"scavenger",
		"tank",
		"snowman"
	}),
	["topLevel"] = 20,
	["skuPair"] = 2,
	["how"] = table.freeze({ "owned", "fallback" }),
	["changeWhere"] = table.freeze({ "lobby", "arena_pregame", "arena_after" }),
	["owning"] = table.freeze({ "owned" }),
	["paid"] = table.freeze({ "coins", "robux", "pass" }),
	["maps"] = table.freeze({
		"hollowmere",
		"rootfall",
		"dustwater",
		"hoarfell"
	}),
	["defaultMap"] = "hollowmere",
	["weathers"] = table.freeze({ "clear", "rain", "snow" }),
	["mapSteps"] = table.freeze({ "Played", "Finished", "Requeued" }),
	["mapKinds"] = table.freeze({ "FirstGame", "NewMap" })
}
local v2 = {
	["hoarfell"] = { "coldstore", "rink", "bunker" },
	["rootfall"] = { "skylights", "clock" },
	["dustwater"] = { "cans", "safe" },
	["hollowmere"] = { "orecart", "bells" }
}
local v3 = {
	["hoarfell"] = {
		"pulled",
		"seated",
		"solved",
		"wrong",
		"opened"
	},
	["rootfall"] = { "first", "opened" },
	["dustwater"] = { "first", "opened", "wrong" },
	["hollowmere"] = { "first", "opened", "wrong" }
}
for _, v4 in { v2, v3 } do
	for _, v5 in v4 do
		table.freeze(v5)
	end
end
v1.mapEggs = table.freeze(v2)
v1.mapEggSteps = table.freeze(v3)
local v_u_6 = {
	"hoarfell",
	"rootfall",
	"dustwater",
	"hollowmere"
}
local function v12(p7) -- name: eggUnion
	-- upvalues: (copy) v_u_6
	local v8 = {}
	local v9 = {}
	for _, v10 in v_u_6 do
		for _, v11 in p7[v10] or {} do
			if v8[v11] then
				continue
			end
			v8[v11] = true
			table.insert(v9, v11)
		end
	end
	return v9
end
v1.eggMaps = table.freeze(table.clone(v_u_6))
v1.eggs = table.freeze((v12(v1.mapEggs)))
v1.eggSteps = table.freeze((v12(v1.mapEggSteps)))
v1.perfEvents = table.freeze({ "ClientPerf" })
v1.perfDevices = table.freeze({
	"phone_potato",
	"phone_low",
	"phone_mid",
	"phone_high",
	"tablet_potato",
	"tablet_low",
	"tablet_mid",
	"tablet_high",
	"computer_potato",
	"computer_low",
	"computer_mid",
	"computer_high",
	"console_potato",
	"console_low",
	"console_mid",
	"console_high"
})
v1.perfLows = table.freeze({
	"0-25fps_0-1GB",
	"0-25fps_1-1.5GB",
	"0-25fps_1.5-2GB",
	"0-25fps_2GB+",
	"25-50fps_0-1GB",
	"25-50fps_1-1.5GB",
	"25-50fps_1.5-2GB",
	"25-50fps_2GB+",
	"50fps+_0-1GB",
	"50fps+_1-1.5GB",
	"50fps+_1.5-2GB",
	"50fps+_2GB+"
})
v1.clientPerf = table.freeze({
	["everyS"] = 60,
	["minFrames"] = 300,
	["phases"] = nil,
	["binMs"] = 0.5,
	["bins"] = 500,
	["lowPercentile"] = 5,
	["minGapS"] = 50,
	["maxFps"] = 1000,
	["maxMemoryMb"] = 65536,
	["phases"] = table.freeze({ "live", "countdown", "deathmatch" })
})
v1.gymEvents = table.freeze({ "GymSit" })
v1.gymEnds = table.freeze({
	"stood",
	"match",
	"quit",
	"idle",
	"other"
})
v1.gymPumps = table.freeze({ "none", "some", "most" })
v1.gymSit = table.freeze({
	["idleS"] = 1080,
	["idleFreshS"] = 45,
	["pumpMost"] = 0.5,
	["maxIdleS"] = 86400
})
v1.packs = 4
local v13 = table.freeze
local v14 = {
	["currency"] = "Coins",
	["rows"] = nil,
	["rows"] = table.freeze({
		["payout"] = table.freeze({
			["sku"] = "match_payout",
			["flow"] = "Source",
			["kind"] = "Gameplay"
		}),
		["veteran"] = table.freeze({
			["sku"] = "veteran_pay",
			["flow"] = "Source",
			["kind"] = "Onboarding"
		}),
		["start"] = table.freeze({
			["sku"] = "start_coins",
			["flow"] = "Source",
			["kind"] = "Onboarding"
		}),
		["pack"] = table.freeze({
			["sku"] = "robux_pack_%d",
			["flow"] = "Source",
			["kind"] = "IAP"
		}),
		["role"] = table.freeze({
			["sku"] = "role_%s",
			["flow"] = "Sink",
			["kind"] = "Shop"
		}),
		["level"] = table.freeze({
			["sku"] = "level_%s_%d",
			["flow"] = "Sink",
			["kind"] = "Shop"
		}),
		["gym"] = table.freeze({
			["sku"] = "gym_pay",
			["flow"] = "Source",
			["kind"] = "TimedReward"
		}),
		["daily"] = table.freeze({
			["sku"] = "daily_reward",
			["flow"] = "Source",
			["kind"] = "TimedReward"
		}),
		["sewer"] = table.freeze({
			["sku"] = "sewer_reward",
			["flow"] = "Source",
			["kind"] = "Gameplay"
		}),
		["social"] = table.freeze({
			["sku"] = "social_reward",
			["flow"] = "Source",
			["kind"] = "Onboarding"
		}),
		["present"] = table.freeze({
			["sku"] = "present_reward",
			["flow"] = "Source",
			["kind"] = "TimedReward"
		}),
		["clan"] = table.freeze({
			["sku"] = "clan_reward",
			["flow"] = "Source",
			["kind"] = "Gameplay"
		})
	})
}
v1.economy = v13(v14)
v1.progression = table.freeze({
	["path"] = "Class_%s",
	["levelName"] = "LV %d"
})
v1.chest = table.freeze({ "yes", "no" })
v1.combat = table.freeze({ "none", "took", "dealt" })
v1.cohorts = table.freeze({ "first", "returning" })
v1.played = table.freeze({ "before_play", "after_play" })
v1.where = table.freeze({
	"lobby_idle",
	"lobby_queued",
	"lobby_after",
	"lobby_gym",
	"arena_arrival",
	"arena_launch",
	"arena_alive",
	"arena_countdown",
	"arena_pit",
	"arena_spectating",
	"arena_ended"
})
v1.outcomes = table.freeze({
	"won",
	"died_player",
	"died_bot",
	"died_pit",
	"died_world",
	"lost"
})
v1.recent = table.freeze({
	"teleport_failed",
	"queue_long",
	"queue_cancel",
	"server_closing",
	"none"
})
v1.queueEnds = table.freeze({
	"matched",
	"cancelled",
	"failed",
	"left"
})
v1.via = table.freeze({ "play_again", "lobby_play" })
v1.places = table.freeze({ "lobby", "arena" })
local v15 = table.freeze
local v16 = {
	["wait"] = table.freeze({
		["edges"] = table.freeze({
			15,
			30,
			60,
			120,
			180,
			200
		}),
		["labels"] = table.freeze({
			"0-15s",
			"15-30s",
			"30-60s",
			"1-2m",
			"2-3m",
			"3m-3m20s",
			"3m20s+"
		})
	}),
	["kills"] = table.freeze({
		["edges"] = table.freeze({
			1,
			2,
			3,
			5
		}),
		["labels"] = table.freeze({
			"0",
			"1",
			"2",
			"3-4",
			"5+"
		})
	}),
	["alive"] = table.freeze({
		["edges"] = table.freeze({
			30,
			60,
			120,
			240,
			480
		}),
		["labels"] = table.freeze({
			"0-30s",
			"30-60s",
			"1-2m",
			"2-4m",
			"4-8m",
			"8m+"
		})
	}),
	["requeue"] = table.freeze({
		["edges"] = table.freeze({
			10,
			30,
			60,
			180
		}),
		["labels"] = table.freeze({
			"0-10s",
			"10-30s",
			"30-60s",
			"1-3m",
			"3m+"
		})
	}),
	["matches"] = table.freeze({
		["edges"] = table.freeze({
			1,
			2,
			3,
			6
		}),
		["labels"] = table.freeze({
			"0",
			"1",
			"2",
			"3-5",
			"6+"
		})
	}),
	["spawn"] = table.freeze({
		["edges"] = table.freeze({
			10,
			30,
			60,
			180
		}),
		["labels"] = table.freeze({
			"0-10s",
			"10-30s",
			"30-60s",
			"1-3m",
			"3m+"
		})
	}),
	["bots"] = table.freeze({
		["edges"] = table.freeze({
			1,
			2,
			4,
			7,
			10
		}),
		["labels"] = table.freeze({
			"0",
			"1",
			"2-3",
			"4-6",
			"7-9",
			"10+"
		})
	}),
	["humans"] = table.freeze({
		["edges"] = table.freeze({
			2,
			4,
			7,
			13
		}),
		["labels"] = table.freeze({
			"1",
			"2-3",
			"4-6",
			"7-12",
			"13+"
		})
	}),
	["session"] = table.freeze({
		["edges"] = table.freeze({
			60,
			300,
			900,
			1800,
			3600
		}),
		["labels"] = table.freeze({
			"0-1m",
			"1-5m",
			"5-15m",
			"15-30m",
			"30-60m",
			"60m+"
		})
	}),
	["revengeLeft"] = table.freeze({
		["edges"] = table.freeze({ 3, 6, 9 }),
		["labels"] = table.freeze({
			"0-2",
			"3-5",
			"6-8",
			"9+"
		})
	}),
	["level"] = table.freeze({
		["edges"] = table.freeze({
			3,
			7,
			11,
			15,
			19
		}),
		["labels"] = table.freeze({
			"1-2",
			"3-6",
			"7-10",
			"11-14",
			"15-18",
			"19-20"
		})
	}),
	["games"] = table.freeze({
		["edges"] = table.freeze({
			10,
			50,
			200,
			500
		}),
		["labels"] = table.freeze({
			"0-9",
			"10-49",
			"50-199",
			"200-499",
			"500+"
		})
	}),
	["coinsLeft"] = table.freeze({
		["edges"] = table.freeze({ 1000, 5000, 20000 }),
		["labels"] = table.freeze({
			"0-999",
			"1K-5K",
			"5K-20K",
			"20K+"
		})
	}),
	["modPing"] = table.freeze({
		["edges"] = table.freeze({ 100, 250, 500 }),
		["labels"] = table.freeze({
			"lt100",
			"lt250",
			"lt500",
			"gte500"
		})
	}),
	["loadMs"] = table.freeze({
		["edges"] = table.freeze({
			2,
			4,
			6,
			8,
			10,
			12,
			16,
			24
		}),
		["labels"] = table.freeze({
			"0-2ms",
			"2-4ms",
			"4-6ms",
			"6-8ms",
			"8-10ms",
			"10-12ms",
			"12-16ms",
			"16-24ms",
			"24ms+"
		})
	}),
	["pods"] = table.freeze({
		["edges"] = table.freeze({
			2,
			3,
			4,
			5,
			6
		}),
		["labels"] = table.freeze({
			"1",
			"2",
			"3",
			"4",
			"5",
			"6+"
		})
	}),
	["perfLowFps"] = table.freeze({
		["edges"] = table.freeze({ 25, 50 }),
		["labels"] = table.freeze({ "0-25fps", "25-50fps", "50fps+" })
	}),
	["perfMemory"] = table.freeze({
		["edges"] = table.freeze({ 1000, 1500, 2000 }),
		["labels"] = table.freeze({
			"0-1GB",
			"1-1.5GB",
			"1.5-2GB",
			"2GB+"
		})
	})
}
v1.scales = v15(v16)
v1.queueLongS = 180
v1.recentS = 120
v1.teleportGraceS = 90
v1.leftSpawnStuds = 12
v1.spawnPollS = 1
v1.budget = table.freeze({
	["base"] = 60,
	["perPlayer"] = 10,
	["windowS"] = 60
})
v1.devKeep = 200
return table.freeze(v1)