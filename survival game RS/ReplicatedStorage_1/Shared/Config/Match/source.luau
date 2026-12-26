require("../Types/Match")
local v1 = {
	["rules"] = nil,
	["lidAtS"] = 3,
	["maxContestants"] = 24,
	["plates"] = nil,
	["modes"] = nil,
	["clock"] = nil,
	["compass"] = nil,
	["spectate"] = nil,
	["remain"] = nil,
	["waitMaxS"] = 20,
	["arrivalShare"] = 0.5,
	["waitTest"] = nil,
	["lateJoin"] = nil,
	["supply"] = nil,
	["dev"] = nil,
	["rules"] = {
		["arrivalMaxS"] = 15,
		["arrivalMinS"] = 4,
		["launchS"] = 8,
		["liveS"] = 390,
		["restockAtS"] = 0,
		["supplyAtS"] = 120,
		["supplyWarnS"] = 15,
		["countdownS"] = 60,
		["pitFreezeS"] = 5,
		["impatienceAfterS"] = 90,
		["impatienceHpPerS"] = 2,
		["endedS"] = 16
	},
	["plates"] = {
		["count"] = 24,
		["radius"] = 72,
		["diameter"] = 6
	},
	["modes"] = {
		["solo"] = {
			["teamSize"] = 1
		},
		["duo"] = {
			["teamSize"] = 2,
			["teams"] = 12
		}
	},
	["clock"] = {
		["launch"] = 9.5,
		["countdownEnd"] = 16.8,
		["pit"] = 18.3
	},
	["compass"] = {
		["hz"] = 4,
		["metresPerStud"] = 0.28,
		["unlockS"] = 120
	},
	["spectate"] = {
		["deathCamS"] = 2
	},
	["remain"] = {
		["at"] = { 3, 2 },
		["keys"] = {
			["solo"] = "remain",
			["duo"] = "remainTeams"
		}
	},
	["waitTest"] = {
		["share"] = 0.5,
		["long"] = nil,
		["long"] = {
			["arrivalShare"] = 0.75,
			["arrivalMinS"] = 6,
			["arrivalMaxS"] = 20,
			["waitMaxS"] = 25
		}
	},
	["lateJoin"] = {
		["liveS"] = 150,
		["clearStuds"] = 60,
		["flash"] = nil,
		["flash"] = {
			["color"] = "#ECEBE6",
			["height"] = 16,
			["radius"] = 2.2,
			["seconds"] = 1.4,
			["light"] = 10
		}
	},
	["supply"] = {
		["id"] = "supply:1",
		["kind"] = "supply",
		["dropFrom"] = 80,
		["yaw"] = 0,
		["beamTier"] = "EPIC",
		["label"] = "SUPPLIES"
	},
	["dev"] = {
		["autoStart"] = true,
		["bots"] = 0,
		["liveS"] = nil
	}
}
return v1