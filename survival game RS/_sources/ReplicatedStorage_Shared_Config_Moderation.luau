local v1 = {
	["admins"] = nil,
	["store"] = nil,
	["bus"] = nil,
	["keep"] = nil,
	["report"] = nil,
	["ban"] = nil,
	["auto"] = nil,
	["appeal"] = nil,
	["list"] = nil,
	["commands"] = nil,
	["commandMax"] = 200,
	["tools"] = nil,
	["studio"] = nil,
	["analytics"] = nil,
	["ui"] = nil,
	["words"] = nil,
	["admins"] = {
		["userIds"] = nil,
		["groupId"] = 776424660,
		["minRank"] = 255,
		["studioAll"] = true,
		["rankRetryS"] = 5,
		["attribute"] = "SgAdmin",
		["userIds"] = { 225721992 }
	},
	["store"] = {
		["name"] = "sg_moderation_v1",
		["prefix"] = "m_",
		["review"] = "sg_mod_review_v1",
		["appeals"] = "sg_mod_appeals_v1",
		["bans"] = "sg_mod_bans_v1",
		["version"] = 1,
		["priority"] = nil,
		["retryS"] = nil,
		["priority"] = {
			["join"] = "P1",
			["ban"] = "P0",
			["bus"] = "P0",
			["report"] = "P1",
			["flags"] = "P1",
			["panel"] = "P2",
			["recheck"] = "P2"
		},
		["retryS"] = {
			5,
			15,
			30,
			60
		}
	},
	["bus"] = {
		["topic"] = "sg_mod_v1",
		["recheckS"] = 300
	},
	["keep"] = {
		["history"] = 10,
		["flags"] = 20,
		["flagDays"] = 30,
		["reports"] = 50,
		["reportDays"] = 30
	},
	["report"] = {
		["reasons"] = nil,
		["movement"] = nil,
		["perSubjectHours"] = 24,
		["perHour"] = 10,
		["credible"] = nil,
		["reasons"] = {
			"fly",
			"speed",
			"teleport",
			"walls",
			"aim",
			"other"
		},
		["movement"] = {
			"fly",
			"speed",
			"teleport",
			"walls"
		},
		["credible"] = {
			["games"] = 3,
			["ageDays"] = 3
		}
	}
}
local v2 = {
	["lengths"] = nil,
	["sheet"] = nil,
	["sheetDefault"] = "7d",
	["sheetReason"] = "fly",
	["commandDefault"] = 0,
	["units"] = nil,
	["permWord"] = "perm",
	["minS"] = 300,
	["maxS"] = 31536000,
	["reasonMax"] = 80,
	["reasonShownMax"] = 40,
	["defaultReason"] = "CHEATING",
	["idChars"] = 8,
	["platform"] = nil,
	["lengths"] = {
		["1d"] = 86400,
		["7d"] = 604800,
		["perm"] = 0
	},
	["sheet"] = { "1d", "7d", "perm" },
	["units"] = {
		["m"] = 60,
		["h"] = 3600,
		["d"] = 86400
	},
	["platform"] = {
		["enabled"] = false,
		["onUpheld"] = true,
		["excludeAlts"] = false
	}
}
v1.ban = v2
v1.auto = {
	["enabled"] = true,
	["windowDays"] = 7,
	["severeMatches"] = 2,
	["reporters"] = 3,
	["lengths"] = nil,
	["reason"] = "fly",
	["lengths"] = { 0 }
}
v1.appeal = {
	["min"] = 10,
	["max"] = 200
}
v1.list = {
	["page"] = 20,
	["keepPagesS"] = 300,
	["retryS"] = nil,
	["retryS"] = { 2, 6, 18 }
}
v1.commands = {
	["ban"] = "/ban",
	["unban"] = "/unban",
	["mod"] = "/mod",
	["reports"] = "/reports",
	["appeals"] = "/appeals",
	["player"] = "/player",
	["stats"] = "/stats"
}
v1.tools = {
	["backupStore"] = "sg_cards_reset_v1",
	["backupPrefix"] = "c_",
	["backupKeep"] = 5
}
v1.studio = {
	["ghosts"] = nil,
	["notAdmin"] = "DevNotAdmin",
	["ghosts"] = {
		["first"] = 2001,
		["last"] = 2099
	}
}
v1.analytics = {
	["reasons"] = nil,
	["lengths"] = nil,
	["perm"] = "perm",
	["reasons"] = {
		["fly"] = "fly",
		["speed"] = "speed",
		["teleport"] = "tp",
		["walls"] = "walls",
		["aim"] = "aim",
		["other"] = "other"
	},
	["lengths"] = {
		{
			["fromS"] = 2592000,
			["word"] = "month"
		},
		{
			["fromS"] = 604800,
			["word"] = "week"
		},
		{
			["fromS"] = 86400,
			["word"] = "day"
		},
		{
			["fromS"] = 0,
			["word"] = "hour"
		}
	}
}
local v3 = {
	["fadeS"] = 0.15,
	["key"] = 56,
	["cardGap"] = 8,
	["settingsKey"] = { 120, 48 },
	["keyFace"] = "ConstructInk",
	["keyGlyph"] = "Bone",
	["banKey"] = "Hostile",
	["banText"] = 20,
	["cardFlag"] = 0.36,
	["flag"] = {
		["pole"] = nil,
		["pennant"] = nil,
		["notch"] = 5,
		["pole"] = { 3, 26 },
		["pennant"] = { 18, 12 }
	},
	["dim"] = 0.5,
	["panelAlpha"] = 0,
	["header"] = 48,
	["close"] = 48,
	["titleMin"] = 18,
	["titleMax"] = 28,
	["report"] = {
		["size"] = nil,
		["row"] = 56,
		["rowGap"] = 4,
		["rowsShown"] = 4.5,
		["nameSize"] = 22,
		["namePad"] = 16,
		["tagSize"] = 14,
		["why"] = nil,
		["whyGap"] = 8,
		["whyColumns"] = 3,
		["back"] = nil,
		["size"] = { 560, 332 },
		["why"] = { 168, 56 },
		["back"] = { 120, 48 }
	},
	["confirm"] = {
		["size"] = nil,
		["why"] = nil,
		["whyGap"] = 8,
		["whyColumns"] = 3,
		["length"] = nil,
		["cancel"] = nil,
		["ban"] = nil,
		["labelSize"] = 16,
		["face"] = "Hostile",
		["picked"] = "Ember",
		["size"] = { 560, 340 },
		["why"] = { 168, 56 },
		["length"] = { 168, 48 },
		["cancel"] = { 160, 56 },
		["ban"] = { 240, 56 }
	}
}
local v4 = {
	["size"] = nil,
	["tab"] = nil,
	["statusLine"] = 20,
	["row"] = 64,
	["nameSize"] = 22,
	["detailSize"] = 16,
	["key"] = nil,
	["more"] = nil,
	["textLines"] = 2,
	["skipEmpty"] = 3,
	["colors"] = nil,
	["player"] = nil,
	["stats"] = nil,
	["size"] = { 720, 390 },
	["tab"] = { 104, 48 },
	["key"] = { 96, 48 },
	["more"] = { 120, 48 },
	["colors"] = {
		["ban"] = "Hostile",
		["clear"] = "Ash",
		["lift"] = "Ally",
		["uphold"] = "Hostile",
		["unban"] = "Ally"
	},
	["player"] = {
		["who"] = 208,
		["row"] = 48,
		["rowGap"] = 4,
		["tagW"] = 48,
		["name"] = 22,
		["small"] = 16,
		["note"] = 14,
		["tierKey"] = nil,
		["keyGap"] = 8,
		["reset"] = nil,
		["resetFace"] = "Hostile",
		["picked"] = "Ember",
		["tierKey"] = { 96, 56 },
		["reset"] = { 240, 56 }
	},
	["stats"] = {
		["period"] = 96,
		["refresh"] = 104,
		["strip"] = 48,
		["caption"] = 14,
		["label"] = 84,
		["col"] = 120,
		["head"] = 24,
		["row"] = 40,
		["rate"] = 18,
		["count"] = 14,
		["picked"] = "Ember"
	}
}
v3.admin = v4
v3.reset = {
	["size"] = nil,
	["title"] = 28,
	["line"] = 16,
	["cancel"] = nil,
	["reset"] = nil,
	["face"] = "Hostile",
	["size"] = { 560, 300 },
	["cancel"] = { 160, 56 },
	["reset"] = { 240, 56 }
}
v3.plateSlot = 56
v3.stageTop = 52
v3.textFloor = 12
v3.targetPx = 44
v3.touchKey = 56
v3.pad = 12
v3.gap = 8
v3.keyText = 18
v3.z = {
	["report"] = 70,
	["admin"] = 72,
	["confirm"] = 76,
	["reset"] = 76
}
v3.minRows = 2.5
v3.tagWidth = 120
v3.wide = {
	["width"] = 748,
	["split"] = 20,
	["why"] = 128,
	["length"] = 96,
	["caption"] = 18,
	["cancelShare"] = 0.4
}
v3.statusSize = 16
v1.ui = v3
local v5 = {
	["reasons"] = nil,
	["banReasons"] = nil,
	["report"] = nil,
	["settings"] = nil,
	["confirm"] = nil,
	["platform"] = "BANNED: {REASON}. APPEAL DENIED.",
	["commands"] = nil,
	["lengths"] = nil,
	["left"] = nil,
	["ago"] = nil,
	["admin"] = nil,
	["reset"] = nil,
	["reasons"] = {
		["fly"] = "FLYING",
		["speed"] = "SPEED HACK",
		["teleport"] = "TELEPORTING",
		["walls"] = "THROUGH WALLS",
		["aim"] = "AIM OR REACH",
		["other"] = "OTHER CHEAT"
	},
	["banReasons"] = {
		["fly"] = "FLYING",
		["speed"] = "SPEED HACK",
		["teleport"] = "TELEPORTING",
		["walls"] = "THROUGH WALLS",
		["aim"] = "AIM CHEAT",
		["other"] = "CHEATING",
		["auto"] = "FLYING (AUTOMATIC)",
		["autoReach"] = "REACH (AUTOMATIC)"
	}
}
local v6 = {
	["who"] = "WHO?",
	["why"] = "REPORT {NAME}",
	["killer"] = "YOUR KILLER",
	["watching"] = "WATCHING",
	["empty"] = "NOBODY TO REPORT",
	["loading"] = "LOADING",
	["back"] = "BACK",
	["answers"] = nil,
	["answers"] = {
		["ok"] = {
			["text"] = "REPORTED. THANK YOU.",
			["tone"] = "Friendly"
		},
		["Already"] = {
			["text"] = "ALREADY REPORTED",
			["tone"] = "Neutral"
		},
		["TooFast"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		},
		["NotFound"] = {
			["text"] = "PLAYER NOT FOUND",
			["tone"] = "Hazard"
		},
		["TryLater"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		},
		["other"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		}
	}
}
v5.report = v6
v5.settings = {
	["report"] = "REPORT A PLAYER",
	["reportKey"] = "REPORT",
	["admin"] = "MODERATION",
	["adminKey"] = "OPEN"
}
local v7 = {
	["key"] = "BAN",
	["title"] = "BAN {NAME}?",
	["why"] = "WHY",
	["length"] = "HOW LONG",
	["lengths"] = nil,
	["cancel"] = "CANCEL",
	["ban"] = "BAN NOW",
	["answers"] = nil,
	["lengths"] = {
		["1d"] = "1 DAY",
		["7d"] = "7 DAYS",
		["perm"] = "FOREVER"
	},
	["answers"] = {
		["ok"] = {
			["text"] = "BANNED {NAME}.",
			["tone"] = "Friendly"
		},
		["Bot"] = {
			["text"] = "THAT IS A BOT.",
			["tone"] = "Neutral"
		},
		["Admin"] = {
			["text"] = "CAN\'T BAN AN ADMIN.",
			["tone"] = "Hazard"
		},
		["NotFound"] = {
			["text"] = "PLAYER NOT FOUND",
			["tone"] = "Hazard"
		},
		["other"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		}
	}
}
v5.confirm = v7
v5.commands = {
	["banned"] = "BANNED {NAME} FOR {LENGTH} ({REASON}).",
	["bannedPerm"] = "BANNED {NAME} FOREVER ({REASON}).",
	["noPlayer"] = "NO PLAYER NAMED {X}.",
	["bot"] = "THAT IS A BOT.",
	["admin"] = "CAN\'T BAN AN ADMIN.",
	["already"] = "{NAME} IS ALREADY BANNED.",
	["tryLater"] = "TRY AGAIN SOON.",
	["unbanned"] = "UNBANNED {NAME}.",
	["notBanned"] = "{NAME} IS NOT BANNED.",
	["usageBan"] = "USE /BAN NAME [LENGTH] [REASON].",
	["usageUnban"] = "USE /UNBAN NAME.",
	["badLength"] = "A LENGTH IS 5M TO 365D, OR PERM.",
	["notAdmin"] = "ADMINS ONLY."
}
v5.lengths = {
	["minute"] = "{N} MINUTE",
	["minutes"] = "{N} MINUTES",
	["hour"] = "{N} HOUR",
	["hours"] = "{N} HOURS",
	["day"] = "{N} DAY",
	["days"] = "{N} DAYS",
	["perm"] = "FOREVER"
}
v5.left = {
	["days"] = "{D}D {H}H",
	["hours"] = "{H}H {M}M",
	["minutes"] = "{M}M"
}
v5.ago = {
	["last"] = "LAST {AGO}",
	["now"] = "JUST NOW",
	["days"] = "{N}D",
	["hours"] = "{N}H",
	["minutes"] = "{N}M"
}
local v8 = {
	["tabs"] = nil,
	["ban"] = "BAN",
	["clear"] = "CLEAR",
	["lift"] = "LIFT",
	["uphold"] = "UPHOLD",
	["unban"] = "UNBAN",
	["more"] = "MORE",
	["empty"] = "NOTHING TO REVIEW",
	["loading"] = "LOADING",
	["failed"] = "COULDN\'T LOAD. TAP THE TAB AGAIN.",
	["auto"] = "AUTO",
	["by"] = "BY {NAME}",
	["ends"] = "ENDS IN {LEFT}",
	["perm"] = "PERMANENT",
	["details"] = nil,
	["answers"] = nil,
	["player"] = nil,
	["stats"] = nil,
	["tabs"] = {
		["reports"] = "REPORTS",
		["appeals"] = "APPEALS",
		["bans"] = "BANS",
		["player"] = "PLAYER",
		["stats"] = "STATS"
	},
	["details"] = {
		["fly"] = "FLY {N}",
		["hover"] = "HOVER {N}S",
		["speed"] = "SPEED {N}",
		["noclip"] = "NOCLIP {N}",
		["reports"] = "REPORTS {N}",
		["reason"] = "({REASONS})",
		["reasonItem"] = "{REASON} {N}",
		["reasonSep"] = ", ",
		["rejects"] = "REJECTS {N}",
		["reach"] = "REACH {N}",
		["suspect"] = "REACH? {N}",
		["worst"] = "+{N} STUDS",
		["held"] = "AUTO-BAN HELD",
		["sep"] = " \194\183 "
	},
	["answers"] = {
		["unbanned"] = {
			["text"] = "UNBANNED {NAME}.",
			["tone"] = "Friendly"
		},
		["lifted"] = {
			["text"] = "LIFTED {NAME}\'S BAN.",
			["tone"] = "Friendly"
		},
		["upheld"] = {
			["text"] = "UPHELD {NAME}\'S BAN.",
			["tone"] = "Neutral"
		},
		["cleared"] = {
			["text"] = "CLEARED {NAME}.",
			["tone"] = "Neutral"
		},
		["NotBanned"] = {
			["text"] = "NOT BANNED",
			["tone"] = "Neutral"
		},
		["NoAppeal"] = {
			["text"] = "NO OPEN APPEAL",
			["tone"] = "Neutral"
		},
		["NotAdmin"] = {
			["text"] = "ADMINS ONLY",
			["tone"] = "Hazard"
		},
		["other"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		}
	}
}
local v9 = {
	["you"] = "YOU",
	["handle"] = "@{USER} \194\183 #{ID}",
	["tier"] = "QUEUE TIER {N} \194\183 {POOR}",
	["poorOne"] = "1 POOR FINISH",
	["poorMany"] = "{N} POOR FINISHES",
	["tierUnknown"] = "QUEUE TIER ?",
	["tierZero"] = "0.9",
	["cards"] = "CARDS \194\183 {CLASSES} \194\183 TOP LV {TOP} \194\183 {PENDING} UNOPENED \194\183 {CARDS} CARDS",
	["classOne"] = "1 CLASS",
	["classMany"] = "{N} CLASSES",
	["coins"] = "COINS ACCOUNT \194\183 NO CARDS",
	["cardsUnknown"] = "CARDS NOT READ YET",
	["busy"] = "IN A MATCH \194\183 AFTER THEIR MATCH",
	["setTier"] = "SET QUEUE TIER",
	["reset"] = "RESET CARDS",
	["note"] = "A NEW TIER COUNTS FROM THEIR NEXT PLAY. A PARTY PLAYS ITS HIGHEST TIER.",
	["empty"] = "NOBODY HERE",
	["answers"] = nil,
	["answers"] = {
		["tier"] = {
			["text"] = "{NAME} IS TIER {N} FROM THEIR NEXT PLAY.",
			["tone"] = "Friendly"
		},
		["reset"] = {
			["text"] = "RESET {NAME}\'S CARDS.",
			["tone"] = "Friendly"
		},
		["InMatch"] = {
			["text"] = "AFTER THEIR MATCH",
			["tone"] = "Neutral"
		},
		["NotCards"] = {
			["text"] = "NOT A CARDS ACCOUNT",
			["tone"] = "Neutral"
		},
		["NotFound"] = {
			["text"] = "PLAYER NOT HERE",
			["tone"] = "Hazard"
		},
		["TooFast"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		},
		["NotAdmin"] = {
			["text"] = "ADMINS ONLY",
			["tone"] = "Hazard"
		},
		["other"] = {
			["text"] = "TRY AGAIN SOON",
			["tone"] = "Hazard"
		}
	}
}
v8.player = v9
v8.stats = {
	["day"] = "24 H",
	["week"] = "7 DAYS",
	["refresh"] = "REFRESH",
	["caption"] = "REQUEUED WITHIN {MIN} MIN OF THEIR FINISH",
	["hours"] = "{FROM} - {TO} UTC",
	["days"] = "{FROM} - {TO} UTC",
	["partial"] = " \194\183 PARTIAL",
	["rows"] = nil,
	["columns"] = nil,
	["rate"] = "{P}%",
	["count"] = "{R}/{F}",
	["none"] = "-",
	["months"] = nil,
	["rows"] = {
		"1ST",
		"2ND",
		"3RD",
		"4-5",
		"6-10",
		"11+",
		"QUIT",
		"ALL"
	},
	["columns"] = {
		"T0.9",
		"T1",
		"T2",
		"T3",
		"DUO",
		"ALL"
	},
	["months"] = {
		"JAN",
		"FEB",
		"MAR",
		"APR",
		"MAY",
		"JUN",
		"JUL",
		"AUG",
		"SEP",
		"OCT",
		"NOV",
		"DEC"
	}
}
v5.admin = v8
v5.reset = {
	["title"] = "RESET {NAME}\'S CARDS?",
	["lines"] = nil,
	["cancel"] = "CANCEL",
	["reset"] = "RESET NOW",
	["lines"] = { "LOCKS EVERY CLASS AND REMOVES {CHESTS} UNOPENED CHESTS AND {CARDS} CARDS.", "KEEPS COINS, PASS CLASSES, BOUGHT CHESTS, DAILY AND GYM.", "THEIR NEXT MATCH GIVES THE FIRST CHEST." }
}
v1.words = v5
return v1