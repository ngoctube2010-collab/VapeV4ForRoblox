local v1 = {
	["arena"] = true,
	["lobby"] = false,
	["hz"] = 10,
	["supportHz"] = 5,
	["pingFallback"] = 0.1,
	["speed"] = nil,
	["support"] = nil,
	["flyUp"] = nil,
	["hover"] = nil,
	["air"] = nil,
	["noclip"] = nil,
	["allow"] = nil,
	["reach"] = 8,
	["excuse"] = nil,
	["rebase"] = nil,
	["severe"] = nil,
	["reachBan"] = nil,
	["evidence"] = nil,
	["devOff"] = "DevAnticheatOff",
	["budgetMs"] = 0.25,
	["speed"] = {
		["windowS"] = 2,
		["slack"] = 4,
		["lagMin"] = 0.1,
		["lagMax"] = 1,
		["lookS"] = 1,
		["over"] = 5,
		["of"] = 10,
		["gapS"] = 10,
		["severeMin"] = 20,
		["severeShare"] = 0.5,
		["staleSpeed"] = 2,
		["stallMaxS"] = 2.5
	},
	["support"] = {
		["box"] = nil,
		["below"] = 1.5,
		["truss"] = 2,
		["trussName"] = "LadderTruss",
		["heightRay"] = 200,
		["box"] = { 2, 0.4, 1 }
	},
	["flyUp"] = {
		["over"] = 8,
		["floorKeepS"] = 3,
		["gapS"] = 5
	},
	["hover"] = {
		["minS"] = 2,
		["maxDrop"] = 98,
		["minHeight"] = 8,
		["minFresh"] = 0.7
	},
	["air"] = {
		["gravity"] = 196.2,
		["heldShare"] = 0.5,
		["sure"] = 2,
		["confirmS"] = 0.6,
		["minSamples"] = 4
	},
	["noclip"] = {
		["minStep"] = 2,
		["minThick"] = 0.6,
		["correctAfter"] = 2,
		["withinS"] = 10,
		["skipTags"] = nil,
		["opposite"] = -0.5,
		["edge"] = 0.5,
		["hits"] = 4,
		["skipTags"] = { "Glass" }
	},
	["allow"] = {
		["knockback"] = {
			["studs"] = 14,
			["rise"] = 6,
			["forS"] = 1.5
		},
		["missile"] = {
			["studs"] = 30,
			["rise"] = 10,
			["forS"] = 1.5
		},
		["quake"] = {
			["studs"] = 40,
			["rise"] = 14,
			["forS"] = 1.5
		},
		["shock"] = {
			["studs"] = 40,
			["rise"] = 14,
			["forS"] = 1.5
		},
		["dash"] = {
			["studs"] = 4,
			["rise"] = 2,
			["forS"] = 1
		},
		["launch"] = {
			["studs"] = 60,
			["rise"] = 4,
			["forS"] = 1.6
		}
	},
	["excuse"] = {
		["moved"] = 1.5,
		["corrected"] = 1
	},
	["rebase"] = {
		"Frozen",
		"Zip",
		"Climb",
		"Arbiter",
		"Ascended",
		"Rooted",
		"Alive"
	},
	["severe"] = {
		["flyIncidents"] = 3,
		["hoverS"] = 10
	},
	["reachBan"] = {
		["auto"] = false,
		["severeClaims"] = 3,
		["reasons"] = nil,
		["reasons"] = {
			"aim",
			"teleport",
			"walls",
			"other"
		}
	},
	["evidence"] = {
		["rateFree"] = 3,
		["bad"] = nil,
		["combat"] = nil,
		["bad"] = { "BadRequest", "ExecuteNotAllowed", "ExecuteTeammate" },
		["combat"] = {
			"ReachClaim",
			"ReachFar",
			"Blink",
			"OriginFar",
			"OriginWalled",
			"ExecuteHigh",
			"ExecuteBlocked",
			"ExecuteBlink"
		}
	}
}
return v1