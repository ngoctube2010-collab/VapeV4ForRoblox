local v1 = {
	["windowS"] = 10,
	["invulnS"] = 3,
	["graceS"] = 30,
	["respawnDelayS"] = 0.6,
	["products"] = nil,
	["holdMaxS"] = 45,
	["holdPollS"] = 0.25,
	["spawnRetries"] = 2,
	["devBotsAttribute"] = "DevRevengeBots",
	["test"] = nil,
	["store"] = nil,
	["strike"] = nil,
	["ui"] = nil,
	["products"] = {
		["first"] = {
			["productId"] = 3741868124,
			["robux"] = 9
		},
		["again"] = {
			["productId"] = 3741868134,
			["robux"] = 29
		}
	},
	["test"] = {
		["key"] = "revengeSpenderGate",
		["retryS"] = 8,
		["devArm"] = "DevRevengeArm",
		["devSpender"] = "DevSpender"
	},
	["store"] = {
		["name"] = "sg_revenge_v1",
		["saveDelayS"] = 3,
		["retryS"] = 20,
		["retries"] = 3
	}
}
local v2 = {
	["height"] = 220,
	["width"] = 1.1,
	["jitter"] = 16,
	["color"] = "#d9ecff",
	["glow"] = "#8fc4ff",
	["lifeS"] = 0.45,
	["flashS"] = 0.25,
	["flashRange"] = 60,
	["flashBrightness"] = 8,
	["scorchS"] = 2.5,
	["tiers"] = nil,
	["shimmer"] = nil,
	["range"] = 900,
	["tiers"] = {
		["Potato"] = {
			["kinks"] = 6,
			["forks"] = 0,
			["flickers"] = 1,
			["sparks"] = 0
		},
		["Low"] = {
			["kinks"] = 9,
			["forks"] = 1,
			["flickers"] = 2,
			["sparks"] = 12
		},
		["Mid"] = {
			["kinks"] = 12,
			["forks"] = 2,
			["flickers"] = 3,
			["sparks"] = 20
		},
		["High"] = {
			["kinks"] = 16,
			["forks"] = 3,
			["flickers"] = 3,
			["sparks"] = 32
		}
	},
	["shimmer"] = {
		["fill"] = "#8fd0ff",
		["outline"] = "#f2fbff",
		["pulseS"] = 0.35,
		["low"] = 0.2,
		["high"] = 0.6
	}
}
v1.strike = v2
local v3 = {
	["title"] = "GET REVENGE",
	["sub"] = "RESPAWN AND STRIKE LIGHTNING KILLING {NAME}",
	["robux"] = "R$ {N}",
	["free"] = "FREE",
	["waiting"] = "WAITING",
	["answers"] = nil,
	["closed"] = nil,
	["credited"] = nil,
	["noteS"] = 1.6,
	["skip"] = nil,
	["bar"] = nil,
	["closeNoteS"] = 0.9,
	["offerWaitS"] = 0.3,
	["reofferS"] = 3,
	["takeover"] = nil,
	["bolt"] = nil,
	["ring"] = 3,
	["answers"] = {
		["Gone"] = "TOO LATE",
		["Busy"] = "FINISH YOUR PURCHASE FIRST",
		["Offline"] = "TRY AGAIN SOON",
		["NotForSale"] = "NOT FOR SALE YET",
		["NotReady"] = "ONE MOMENT",
		["TooFast"] = "ONE MOMENT",
		["other"] = "SOMETHING WENT WRONG"
	},
	["closed"] = {
		["KillerDead"] = "THEY ALREADY FELL",
		["KillerLeft"] = "THEY LEFT THE TRIAL",
		["MatchOver"] = "THE TRIAL IS OVER"
	},
	["credited"] = {
		["text"] = "REVENGE SAVED",
		["sub"] = "YOUR NEXT ONE IS FREE"
	},
	["skip"] = {
		["text"] = "SKIP",
		["width"] = 160,
		["height"] = 64,
		["textSize"] = 24,
		["armS"] = 0.6
	},
	["bar"] = {
		["width"] = 400,
		["height"] = 8,
		["gap"] = 14
	},
	["takeover"] = {
		["scrim"] = 0.1,
		["edge"] = 0.35,
		["icon"] = 132,
		["titleSize"] = 64,
		["titleHeight"] = 70,
		["subSize"] = 24,
		["subMin"] = 16,
		["subHeight"] = 30,
		["subWidth"] = 640,
		["keyWidth"] = 240,
		["keyHeight"] = 64,
		["keyText"] = 30,
		["gap"] = 14,
		["flashS"] = 0.12,
		["inS"] = 0.18,
		["outS"] = 0.25,
		["zIndex"] = 95,
		["shortBelow"] = 560,
		["short"] = nil,
		["titleGap"] = 6,
		["keysGap"] = 16,
		["barKeys"] = 4,
		["short"] = {
			["icon"] = 112,
			["titleSize"] = 56,
			["titleHeight"] = 64,
			["subSize"] = 20,
			["subHeight"] = 28,
			["gap"] = 12,
			["keyText"] = 26,
			["skipText"] = 22
		}
	},
	["bolt"] = {
		["core"] = "#FFFFFF",
		["glow"] = "#9FD8FF",
		["width"] = 0.08,
		["glowWidth"] = 0.2
	}
}
v1.ui = v3
return v1