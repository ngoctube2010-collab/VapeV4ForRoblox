local v1 = require("./Palette")
local v2 = require("./Profile")
local v3 = {
	{
		["userId"] = 156,
		["wins"] = 412,
		["kills"] = 3906
	},
	{
		["userId"] = 261,
		["wins"] = 377,
		["kills"] = 2215
	},
	{
		["userId"] = 1,
		["wins"] = 251,
		["kills"] = 4870
	},
	{
		["userId"] = 1000000000001,
		["wins"] = 198,
		["kills"] = 1544,
		["name"] = "ALDERWICK"
	},
	{
		["userId"] = 1000000000002,
		["wins"] = 154,
		["kills"] = 12480,
		["name"] = "QUIETFERN"
	},
	{
		["userId"] = 1000000000003,
		["wins"] = 121,
		["kills"] = 990,
		["name"] = "MARROW_77"
	},
	{
		["userId"] = 1000000000004,
		["wins"] = 96,
		["kills"] = 1201,
		["name"] = "SLATEGREY"
	},
	{
		["userId"] = 1000000000005,
		["wins"] = 96,
		["kills"] = 640,
		["name"] = "TINDERBOX"
	},
	{
		["userId"] = 1000000000006,
		["wins"] = 58,
		["kills"] = 815,
		["name"] = "HOLLOWMERE_FAN"
	},
	{
		["userId"] = 1000000000007,
		["wins"] = 41,
		["kills"] = 377,
		["name"] = "LANTERNJAW"
	},
	{
		["userId"] = 1000000000008,
		["wins"] = 33,
		["kills"] = 2002,
		["name"] = "PINEWOOD"
	},
	{
		["userId"] = 1000000000009,
		["wins"] = 12,
		["kills"] = 212,
		["name"] = "OXBOW"
	},
	{
		["userId"] = 1000000000010,
		["wins"] = 7,
		["kills"] = 95,
		["name"] = "WARDBLOOM"
	},
	{
		["userId"] = 1000000000011,
		["wins"] = 3,
		["kills"] = 41,
		["name"] = "BRACKEN"
	}
}
table.freeze(v3)
local v4 = table.freeze
local v5 = {
	["boards"] = nil,
	["stores"] = nil,
	["keyPrefix"] = nil,
	["maxCount"] = nil,
	["shown"] = 10,
	["fetched"] = 100,
	["refreshS"] = 60,
	["write"] = nil,
	["read"] = nil,
	["retry"] = nil,
	["readRetry"] = nil,
	["oursS"] = 180,
	["names"] = nil,
	["dev"] = nil,
	["board"] = nil,
	["text"] = nil,
	["face"] = nil,
	["modelName"] = "Tally",
	["attributes"] = nil,
	["boards"] = table.freeze({ "wins", "kills" }),
	["stores"] = table.freeze({
		["wins"] = "sg_board_wins_v1",
		["kills"] = "sg_board_kills_v1"
	}),
	["keyPrefix"] = v2.keyPrefix,
	["maxCount"] = v2.maxCount,
	["write"] = table.freeze({
		["perMinute"] = 60,
		["burst"] = 24,
		["reserve"] = 10,
		["recheckS"] = 2
	}),
	["read"] = table.freeze({
		["reserve"] = 1,
		["recheckS"] = 5
	}),
	["retry"] = table.freeze({
		["delaysS"] = nil,
		["jitter"] = 0.25,
		["delaysS"] = table.freeze({
			2,
			6,
			15,
			30,
			60
		})
	}),
	["readRetry"] = table.freeze({
		["delaysS"] = nil,
		["jitter"] = 0.25,
		["delaysS"] = table.freeze({ 5, 15 })
	}),
	["names"] = table.freeze({
		["batch"] = 100,
		["ttlS"] = 3600,
		["retryS"] = 120
	}),
	["dev"] = table.freeze({
		["seed"] = true,
		["entries"] = nil,
		["faceless"] = 1000000000000,
		["entries"] = v3
	})
}
local v6 = table.freeze
local v7 = {
	["at"] = nil,
	["facing"] = nil,
	["face"] = nil,
	["frame"] = nil,
	["back"] = nil,
	["header"] = nil,
	["legs"] = nil,
	["footing"] = nil,
	["band"] = nil,
	["pixelsPerStud"] = 30,
	["maxDistance"] = 260,
	["rowsNear"] = 75,
	["rowsFar"] = 82,
	["rowsCheckS"] = 0.25,
	["brightness"] = 1.15,
	["colors"] = nil,
	["at"] = table.freeze({ -70, 45 }),
	["facing"] = table.freeze({ 0.42, -0.91 }),
	["face"] = table.freeze({
		["width"] = 28,
		["height"] = 21.333333333333332,
		["bottom"] = 4,
		["thick"] = 0.4
	}),
	["frame"] = table.freeze({
		["bar"] = 0.8,
		["depth"] = 1.6
	}),
	["back"] = table.freeze({
		["thick"] = 0.8
	}),
	["header"] = table.freeze({
		["height"] = 1.6,
		["depth"] = 2.2,
		["line"] = 0.35
	}),
	["legs"] = table.freeze({
		["width"] = 1.6,
		["depth"] = 1.6,
		["inset"] = 3.3333333333333335
	}),
	["footing"] = table.freeze({
		["width"] = 3.6,
		["depth"] = 3.6,
		["height"] = 0.8
	}),
	["band"] = table.freeze({
		["height"] = 1.1,
		["stripe"] = 1.1
	}),
	["colors"] = table.freeze({
		["concrete"] = v1.ConcreteWall,
		["concreteDark"] = v1.ConcreteDark,
		["steel"] = v1.Steel,
		["steelLight"] = v1.SteelDeck,
		["face"] = v1.Soot,
		["red"] = v1.SignalRed,
		["hazard"] = v1.HazardAmber,
		["hazardInk"] = v1.HazardInk
	})
}
v5.board = v6(v7)
v5.text = table.freeze({
	["title"] = "THE RECORD",
	["sub"] = "ALL TIME. THE CONSTRUCT KEEPS EVERY NUMBER.",
	["heads"] = nil,
	["units"] = nil,
	["unit"] = nil,
	["you"] = "YOU",
	["notRanked"] = "NOT RANKED",
	["empty"] = "NO RECORD YET",
	["waiting"] = "READING THE RECORD",
	["anonymous"] = "CONTESTANT",
	["heads"] = table.freeze({
		["wins"] = "MOST WINS",
		["kills"] = "MOST KILLS"
	}),
	["units"] = table.freeze({
		["wins"] = "WINS",
		["kills"] = "KILLS"
	}),
	["unit"] = table.freeze({
		["wins"] = "WIN",
		["kills"] = "KILL"
	})
})
v5.face = table.freeze({
	["margin"] = 20,
	["gap"] = 24,
	["header"] = nil,
	["columnHead"] = nil,
	["row"] = nil,
	["you"] = nil,
	["note"] = 28,
	["valueWidth"] = 92,
	["header"] = table.freeze({
		["height"] = 86,
		["ward"] = 52,
		["title"] = 52,
		["sub"] = 18,
		["rule"] = 4
	}),
	["columnHead"] = table.freeze({
		["height"] = 42,
		["text"] = 32
	}),
	["row"] = table.freeze({
		["height"] = 45,
		["rank"] = 30,
		["name"] = 30,
		["user"] = 14,
		["value"] = 34,
		["face"] = 36,
		["rankWidth"] = 44
	}),
	["you"] = table.freeze({
		["height"] = 40,
		["text"] = 28
	})
})
v5.attributes = table.freeze({
	["standings"] = "Standings",
	["total"] = nil,
	["rank"] = nil,
	["total"] = table.freeze({
		["wins"] = "TallyWins",
		["kills"] = "TallyKills"
	}),
	["rank"] = table.freeze({
		["wins"] = "TallyWinsRank",
		["kills"] = "TallyKillsRank"
	})
})
return v4(v5)