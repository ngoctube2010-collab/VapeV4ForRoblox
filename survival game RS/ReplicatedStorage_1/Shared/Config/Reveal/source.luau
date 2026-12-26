local v1 = {
	["card"] = nil,
	["tapSpeedUp"] = 3,
	["slowdown"] = nil,
	["counter"] = nil,
	["pace"] = nil,
	["silhouette"] = nil,
	["type"] = "hud",
	["slamHold"] = nil,
	["serverSlackS"] = 0.25,
	["minClaimS"] = 8,
	["claimPadS"] = 1.5,
	["keepRange"] = 32,
	["announceFrom"] = "LEGENDARY",
	["card"] = {
		["flickerS"] = 0.2,
		["flipS"] = 0.14,
		["gapS"] = 0.06,
		["flickerRate"] = 20
	},
	["slowdown"] = {
		["seconds"] = 0.225,
		["fromGapS"] = 0.02,
		["toGapS"] = 0.08,
		["dim"] = 0.45,
		["lift"] = 34
	},
	["counter"] = {
		["minOneIn"] = 60,
		["never"] = nil,
		["hold"] = 0.075,
		["rate"] = 18,
		["anchor"] = nil,
		["top"] = nil,
		["maxSeconds"] = 1.45,
		["heartbeatFrom"] = "EPIC",
		["tickRate"] = 14,
		["secret"] = nil,
		["never"] = {
			["ammo"] = true
		},
		["anchor"] = {
			["at"] = 0.6666666666666666,
			["value"] = 30
		},
		["top"] = {
			["at"] = 1.2333333333333334,
			["value"] = 96000000
		},
		["secret"] = {
			["from"] = 10000,
			["stallS"] = 0.275,
			["surgeS"] = 0.725
		}
	},
	["pace"] = {
		["RARE"] = 0.5
	},
	["silhouette"] = {
		["power"] = 1.15,
		["early"] = 0.025,
		["color"] = "#0B0C0D",
		["edge"] = 3
	},
	["slamHold"] = {
		["RARE"] = 0.15,
		["EPIC"] = 0.425,
		["LEGENDARY"] = 0.6,
		["SECRET"] = 0.95
	}
}
return v1