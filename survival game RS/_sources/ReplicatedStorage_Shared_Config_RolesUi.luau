local v1 = require("./Palette")
local v2 = {
	["key"] = {
		["label"] = "CLASSES",
		["empty"] = "CLASS",
		["level"] = "LV {N}",
		["locked"] = "LOCKED",
		["badges"] = nil,
		["badges"] = {
			["buy"] = "NEW CLASS",
			["level"] = "LEVEL UP"
		}
	},
	["picker"] = {
		["title"] = "CHOOSE YOUR CLASS",
		["owns"] = "YOU OWN {N} OF {OF} \194\183 PREMIUM IS ROBUX ONLY",
		["equipped"] = "EQUIPPED",
		["owned"] = "OWNED \194\183 LV {N}",
		["robux"] = "R$ {N}",
		["premium"] = "PREMIUM"
	},
	["detail"] = {
		["level"] = "LV {N} OF {MAX}",
		["equip"] = "EQUIP",
		["equipped"] = "EQUIPPED",
		["levelUp"] = "LEVEL UP \194\183 {N}",
		["need"] = "NEED {N} MORE",
		["maxLevel"] = "MAX LEVEL",
		["buy"] = "BUY \194\183 {N}",
		["buyRobux"] = "BUY \194\183 R$ {N}",
		["notForSale"] = "NOT FOR SALE YET",
		["getCoins"] = "GET COINS",
		["yourCoins"] = "YOUR COINS {N}",
		["back"] = "BACK",
		["ladderLevel"] = "LV {N}",
		["burstLevel"] = "LEVEL {N}",
		["unlocked"] = "UNLOCKED \194\183 {PERK}",
		["startWith"] = "START WITH {ITEMS}",
		["startJoin"] = " AND ",
		["special"] = "{PERK} \194\183 {WHAT}",
		["perkJoin"] = " \194\183 ",
		["nextPerk"] = "NEXT PERK \194\183 LV {N}",
		["allPerks"] = "ALL PERKS UNLOCKED"
	},
	["toasts"] = {
		["equipped"] = {
			["text"] = "CLASS EQUIPPED",
			["sub"] = "{NAME} \194\183 LV {N}"
		},
		["unlocked"] = {
			["text"] = "CLASS UNLOCKED",
			["sub"] = "{NAME} IS YOURS"
		},
		["level"] = {
			["text"] = "LEVEL {N}",
			["sub"] = "{NAME} IS STRONGER"
		},
		["bought"] = {
			["text"] = "COINS ADDED",
			["sub"] = "+{N} COINS"
		},
		["veteran"] = {
			["text"] = "THE CONSTRUCT PAYS ITS VETERANS",
			["sub"] = "+{N} COINS"
		},
		["provided"] = {
			["text"] = "THE CONSTRUCT PROVIDES",
			["sub"] = "+{N} COINS"
		},
		["relevel"] = {
			["text"] = "LEVELS DOUBLED",
			["sub"] = "SAME STRENGTH \194\183 LEVEL UP TWICE AS OFTEN"
		}
	},
	["arena"] = {
		["row"] = "CLASS \194\183 {NAME} LV {N}",
		["change"] = "CHANGE",
		["locked"] = "CLASS LOCKED",
		["next"] = "NEXT \194\183 {NAME} LV {N}"
	},
	["shop"] = {
		["title"] = "GET COINS",
		["sub"] = "COINS BUY LEVELS AND {CLASSES} \194\183 PREMIUM IS ROBUX ONLY",
		["subAll"] = "COINS BUY LEVELS \194\183 PREMIUM IS ROBUX ONLY",
		["classJoin"] = ", ",
		["notForSale"] = "NOT FOR SALE YET",
		["coins"] = "{N}",
		["bonus"] = "+{N}% BONUS",
		["price"] = "R$ {N}"
	},
	["payout"] = {
		["total"] = "+{N} COINS",
		["kills"] = "{N} ELIMINATIONS",
		["kill"] = "1 ELIMINATION",
		["survived"] = "SURVIVED {T}",
		["idle"] = "IDLE {T}",
		["place"] = "{N} OF {OF}",
		["victor"] = "VICTOR",
		["forfeit"] = "FORFEIT",
		["balance"] = "BALANCE {N}",
		["plus"] = "+{N}"
	}
}
local v3 = {
	["slideS"] = 0.16,
	["slideFrom"] = 90,
	["back"] = nil,
	["full"] = nil,
	["compact"] = nil,
	["perkRow"] = nil,
	["back"] = {
		["face"] = 44,
		["target"] = 56,
		["size"] = 18
	},
	["full"] = {
		["art"] = nil,
		["emblem"] = 96,
		["gap"] = 24,
		["nameSize"] = 40,
		["levelSize"] = 22,
		["aboutSize"] = 17,
		["aboutLines"] = 3,
		["captionSize"] = 15,
		["bar"] = nil,
		["nextSize"] = 18,
		["key"] = nil,
		["space"] = 14,
		["top"] = 8,
		["most"] = 328,
		["art"] = {
			["width"] = 280
		},
		["bar"] = {
			["height"] = 34,
			["textSize"] = 17
		},
		["key"] = {
			["width"] = 250,
			["height"] = 64,
			["textSize"] = 18,
			["gap"] = 12
		}
	},
	["compact"] = {
		["band"] = 50,
		["emblem"] = 72,
		["art"] = nil,
		["aspect"] = 0.86,
		["gap"] = 16,
		["nameSize"] = 26,
		["levelSize"] = 15,
		["aboutSize"] = 15,
		["aboutLines"] = 3,
		["captionSize"] = 15,
		["bar"] = nil,
		["nextSize"] = 15,
		["key"] = nil,
		["space"] = 12,
		["top"] = 6,
		["foot"] = 12,
		["most"] = 272,
		["art"] = {
			["width"] = 226
		},
		["bar"] = {
			["height"] = 32,
			["textSize"] = 15
		},
		["key"] = {
			["width"] = 260,
			["height"] = 56,
			["textSize"] = 17,
			["gap"] = 8
		}
	},
	["perkRow"] = {
		["tint"] = 0.9,
		["frame"] = 0.45,
		["tintLater"] = 0.95,
		["frameLater"] = 0.75
	}
}
local v4 = {
	["rotation"] = 25,
	["drift"] = 0.35,
	["driftS"] = 3.2,
	["face"] = 0.2,
	["stroke"] = 4,
	["bar"] = nil,
	["spin"] = nil,
	["aura"] = nil,
	["inner"] = nil,
	["tint"] = nil,
	["glow"] = nil,
	["shine"] = nil,
	["sparkles"] = nil,
	["stillScale"] = 0.8,
	["glintRest"] = 0.3,
	["glintCore"] = "#FFE9F5",
	["glintHalo"] = 0.55,
	["ribbon"] = nil,
	["bar"] = {
		["height"] = 26,
		["textSize"] = 15,
		["gap"] = 8,
		["track"] = 0.3,
		["wide"] = 300
	},
	["spin"] = {
		["s"] = 4,
		["colors"] = nil,
		["colors"] = {
			"#6CC6FF",
			"#FFFFFF",
			"#FF86C8",
			"#B89BFF",
			"#6CC6FF"
		}
	},
	["aura"] = {
		["spill"] = 12,
		["layers"] = 3,
		["peak"] = 0.95,
		["falloff"] = 1.4,
		["low"] = 0.45,
		["breatheS"] = 1.8,
		["colors"] = nil,
		["colors"] = { "#6CC6FF", "#B89BFF", "#FF86C8" }
	},
	["inner"] = {
		["width"] = 14,
		["layers"] = 3,
		["peak"] = 0.6,
		["falloff"] = 1.6
	},
	["tint"] = {
		["colors"] = nil,
		["top"] = 0.86,
		["bottom"] = 0.6,
		["colors"] = { "#5AB4FF", "#9B7BFF", "#FF7DC0" }
	},
	["glow"] = {
		["rings"] = 14,
		["peak"] = 0.95,
		["falloff"] = 1.2,
		["fallback"] = 0.6,
		["rim"] = "#FF8FCF",
		["middle"] = "#EEF8FF",
		["swell"] = 1.12
	},
	["shine"] = {
		["sweepS"] = 0.9,
		["waitS"] = 1.4,
		["rotation"] = 22,
		["alpha"] = 0.4,
		["width"] = 0.13
	},
	["sparkles"] = {
		{
			["x"] = 0.1,
			["y"] = 0.46,
			["size"] = 22,
			["s"] = 0.7,
			["delay"] = 0.2
		},
		{
			["x"] = 0.9,
			["y"] = 0.1,
			["size"] = 18,
			["s"] = 0.6,
			["delay"] = 0.6
		},
		{
			["x"] = 0.88,
			["y"] = 0.6,
			["size"] = 24,
			["s"] = 0.8,
			["delay"] = 0.4
		},
		{
			["x"] = 0.12,
			["y"] = 0.78,
			["size"] = 17,
			["s"] = 0.6,
			["delay"] = 0.9
		},
		{
			["x"] = 0.64,
			["y"] = 0.02,
			["size"] = 16,
			["s"] = 0.5,
			["delay"] = 0.7
		}
	},
	["ribbon"] = {
		["y"] = 10,
		["hang"] = 6,
		["pad"] = 7,
		["stroke"] = 1.5
	}
}
local v5 = {
	["full"] = nil,
	["compact"] = nil,
	["bottom"] = 14,
	["tileInset"] = 8,
	["z"] = 60,
	["backdropAlpha"] = 0.45,
	["panelAlpha"] = 0,
	["pileCoins"] = 3,
	["full"] = {
		["titleBand"] = 56,
		["titleSize"] = 28,
		["subSize"] = 14,
		["tile"] = nil,
		["gap"] = 12,
		["padding"] = 20,
		["icon"] = 96,
		["coinsSize"] = 26,
		["bonusSize"] = 15,
		["chip"] = nil,
		["coinSize"] = 22,
		["tile"] = {
			["width"] = 140,
			["height"] = 206
		},
		["chip"] = {
			["width"] = 112,
			["height"] = 30,
			["textSize"] = 16
		}
	},
	["compact"] = {
		["titleBand"] = 50,
		["titleSize"] = 26,
		["subSize"] = 15,
		["tile"] = nil,
		["gap"] = 10,
		["padding"] = 14,
		["icon"] = 84,
		["coinsSize"] = 24,
		["bonusSize"] = 15,
		["chip"] = nil,
		["coinSize"] = 20,
		["tile"] = {
			["width"] = 124,
			["height"] = 190
		},
		["chip"] = {
			["width"] = 104,
			["height"] = 30,
			["textSize"] = 16
		}
	}
}
local v6 = {
	["color"] = "#E8B53A",
	["ring"] = 3,
	["size"] = 22,
	["ward"] = 0.46,
	["gap"] = 6,
	["tickS"] = 0.6,
	["million"] = "{N}M",
	["topGap"] = 12,
	["alpha"] = 0.35
}
local v7 = {
	["text"] = nil,
	["toasts"] = nil,
	["reasons"] = nil,
	["frame"] = 2,
	["bar"] = nil,
	["chip"] = nil,
	["noneChest"] = nil,
	["crate"] = nil,
	["text"] = {
		["picker"] = {
			["first"] = "CLASSES ARE WON AS CARDS FROM CRATES",
			["owns"] = "YOU OWN {N} OF {OF} \194\183 CARDS COME FROM CRATES",
			["count"] = "{N} / {M}",
			["ready"] = "LEVEL UP",
			["max"] = "MAX LEVEL"
		},
		["none"] = {
			["title"] = "NO CLASS YET",
			["play"] = "PLAY TO WIN ONE",
			["open"] = "OPEN YOUR CRATE",
			["row"] = "CLASS \194\183 NONE YET",
			["next"] = "NEXT \194\183 NO CLASS YET",
			["nextOpen"] = "NEXT \194\183 OPEN CRATE"
		},
		["detail"] = {
			["levelUp"] = "LEVEL UP",
			["need"] = "NEED {N} MORE",
			["maxLevel"] = "MAX LEVEL",
			["soon"] = "LEVELS UP SOON",
			["crate"] = "GET CHEST",
			["unlock"] = "{N} / {M} CARDS TO UNLOCK",
			["level"] = "{N} / {M} CARDS TO LV {L}",
			["short"] = "{N} / {M}"
		},
		["panel"] = {
			["level"] = "{NAME} LV {N} \226\134\146 {M}",
			["max"] = "{NAME} LV {N}",
			["locked"] = "{NAME} \194\183 {RARITY}",
			["progress"] = "{N} / {M} CARDS",
			["maxLevel"] = "MAX LEVEL",
			["levelUp"] = "LEVEL UP"
		},
		["pitch"] = {
			["crate"] = "GET CHEST \194\183 R$ {N}",
			["crateFree"] = "GET CHEST \194\183 FREE",
			["toward"] = "{N} / {M} CARDS",
			["level"] = "LV {L} \194\183 {N} / {M}",
			["max"] = "LV {L} \194\183 MAX"
		},
		["chip"] = {
			["label"] = "CHEST"
		},
		["limited"] = {
			["word"] = "LIMITED",
			["found"] = "IN A CHEST",
			["foundLong"] = "FOUND \194\183 IN YOUR CARD CHEST",
			["bar"] = "{NAME} \194\183 {N} / {M} CHESTS",
			["barNext"] = "{NAME} \194\183 GUARANTEED NEXT CHEST",
			["caption"] = "FOUND ONLY IN CARD CHESTS",
			["passCaption"] = "LIMITED GAME PASS",
			["ends"] = "ENDS IN {T}",
			["endsShort"] = "ENDS {T}",
			["days"] = "{D}D {H}:{M}:{S}",
			["hours"] = "{H}:{M}:{S}",
			["owned"] = "A LIMITED CLASS \194\183 YOURS TO KEEP",
			["odds"] = "{NAME} \194\183 LIMITED: 1 IN {X} A CHEST, CERTAIN BY THE {ORD}, UNTIL {DATE}",
			["oddsNext"] = "{NAME} \194\183 LIMITED: CERTAIN IN YOUR NEXT CHEST, UNTIL {DATE}",
			["date"] = "DEC 31",
			["oddsLeft"] = "{NAME} \194\183 1 IN {X} A CHEST, CERTAIN BY THE {ORD}, {END}",
			["oddsNextLeft"] = "{NAME} \194\183 LIMITED: CERTAIN IN YOUR NEXT CHEST, {END}"
		},
		["crate"] = {
			["title"] = "CARD CHEST",
			["buy"] = "BUY \194\183 R$ {N}",
			["first"] = "YOUR FIRST CHEST \194\183 THEN R$ {N}",
			["notForSale"] = "NOT FOR SALE YET",
			["headline"] = "{N}+ CARDS",
			["display"] = "R$ {N} \194\183 YOUR FIRST CHEST",
			["free"] = "FREE",
			["freeNote"] = "TEST SERVER \194\183 EVERY CHEST IS FREE"
		}
	},
	["toasts"] = {
		["rules"] = {
			["text"] = "CARDS REBALANCED",
			["sub"] = "YOUR PROGRESS IS KEPT"
		},
		["level"] = {
			["text"] = "LEVEL UP",
			["sub"] = "{NAME} IS LV {L}"
		},
		["levels"] = {
			["text"] = "LEVEL UP",
			["sub"] = "{N} CLASSES LEVELED UP"
		},
		["unlocked"] = {
			["text"] = "CLASS UNLOCKED",
			["sub"] = "{NAME} IS YOURS"
		}
	},
	["reasons"] = {
		["NotOwned"] = "NOT UNLOCKED YET \194\183 WIN ITS CARDS",
		["NoCoins"] = "NOT ENOUGH CARDS"
	},
	["bar"] = {
		["track"] = 0.35,
		["fill"] = 0.1,
		["ready"] = 0,
		["dim"] = 0.5
	},
	["chip"] = {
		["size"] = 22,
		["glyph"] = 24
	},
	["noneChest"] = {
		["tier"] = "worn",
		["share"] = 0.8
	}
}
local v8 = {
	["full"] = nil,
	["compact"] = nil,
	["bottom"] = 14,
	["full"] = {
		["width"] = 360,
		["titleBand"] = 56,
		["titleSize"] = 28,
		["art"] = 150,
		["headline"] = 30,
		["gap"] = 10,
		["padding"] = 20,
		["key"] = nil,
		["noteSize"] = 15,
		["key"] = {
			["width"] = 190,
			["height"] = 56,
			["textSize"] = 18
		}
	},
	["compact"] = {
		["width"] = 320,
		["titleBand"] = 50,
		["titleSize"] = 26,
		["art"] = 112,
		["headline"] = 30,
		["gap"] = 8,
		["padding"] = 14,
		["key"] = nil,
		["noteSize"] = 15,
		["key"] = {
			["width"] = 190,
			["height"] = 56,
			["textSize"] = 18
		}
	}
}
v7.crate = v8
local function v_u_11(p9) -- name: freeze
	-- upvalues: (copy) v_u_11
	if type(p9) == "table" and not table.isfrozen(p9) then
		for _, v10 in p9 do
			v_u_11(v10)
		end
		table.freeze(p9)
	end
	return p9
end
local v12 = {
	["text"] = v2,
	["reasons"] = {
		["NoCoins"] = "NOT ENOUGH COINS",
		["Locked"] = "CLASS LOCKED \194\183 YOU ARE ON YOUR WAY",
		["NotOwned"] = "NOT YOURS YET \194\183 BUY IT FIRST",
		["Offline"] = "YOUR RECORD IS UNAVAILABLE \194\183 TRY AGAIN SOON",
		["NotReady"] = "ONE MOMENT",
		["TooFast"] = "ONE MOMENT",
		["Owned"] = "YOU ALREADY OWN IT",
		["RobuxOnly"] = "PREMIUM CLASS \194\183 ROBUX ONLY",
		["CoinsOnly"] = "BUY IT WITH COINS",
		["StarterUsed"] = "ALREADY USED",
		["MaxLevel"] = "MAX LEVEL",
		["Busy"] = "FINISH YOUR PURCHASE FIRST",
		["NotForSale"] = "NOT FOR SALE YET",
		["BadRequest"] = "UNKNOWN CLASS",
		["Done"] = "ALREADY THAT LEVEL",
		["Error"] = "SOMETHING WENT WRONG",
		["NotEnough"] = "NOT ENOUGH CARDS",
		["Max"] = "MAX LEVEL",
		["NotCards"] = "NOT ON THIS ACCOUNT",
		["Gone"] = "ALREADY OPENED",
		["Unavailable"] = "CHESTS ARE NOT AVAILABLE HERE"
	},
	["packReasons"] = {
		["BadRequest"] = "UNKNOWN PACK"
	},
	["arenaReasons"] = {
		["Locked"] = "CLASS LOCKED"
	},
	["unlocks"] = {
		["GOLDEN APPLE"] = "IN YOUR CHESTS \194\183 1 IN 100",
		["FORAGE BUSHES"] = "FOOD \194\183 12 A MATCH",
		["FORAGE TREES"] = "15 A MATCH IN ALL",
		["PRONE"] = "LIE FLAT \194\183 HARDER TO SPOT",
		["STEADY"] = "STILL 1S: BOW SPREAD X0.6",
		["SHORTBOW"] = "START WITH ONE",
		["MARK"] = "HITS SHOW ON YOUR COMPASS 12S",
		["FALCON"] = "+35% OF BOW HITS IN 3 STRIKES",
		["STONE DAGGER"] = "START WITH ONE",
		["BLEED"] = "3 A SECOND FOR 4S",
		["IRON DAGGER"] = "START WITH ONE",
		["BLOODED"] = "A KILL HEALS 15",
		["HONED"] = "START WITH 1 SHARP",
		["RELENTLESS"] = "A KILL: +29% SPEED FOR 3S",
		["THE WAR BLADE"] = "IN YOUR CHESTS \194\183 1 IN 1.7K",
		["KEEN EARS"] = "HEAR CHESTS 2.5X AS FAR",
		["FULL QUIVERS"] = "ARROWS, DARTS 75% FULLER",
		["SCAVENGE"] = "OPENED CHESTS \194\183 8 A MATCH",
		["LEATHER CAP"] = "START WITH ONE",
		["SECOND WIND"] = "HEAL AFTER 8S OUT OF COMBAT",
		["QUICK MEND"] = "HEAL AFTER 6S OUT OF COMBAT",
		["FROSTBITE"] = "ITS SNOWBALLS SLOW 1.6S",
		["REFREEZE"] = "HEALS 4 A SECOND UNHURT",
		["REBUILD"] = "BACK 40S AFTER IT FALLS"
	},
	["startItems"] = {
		["bread"] = {
			["one"] = "1 BREAD",
			["many"] = "{N} BREAD"
		},
		["apple"] = {
			["one"] = "AN APPLE",
			["many"] = "{N} APPLES"
		},
		["arrow"] = {
			["one"] = "AN ARROW",
			["many"] = "{N} ARROWS"
		},
		["shortbow"] = {
			["one"] = "A SHORTBOW",
			["many"] = "{N} SHORTBOWS"
		},
		["stone_dagger"] = {
			["one"] = "A STONE DAGGER",
			["many"] = "{N} STONE DAGGERS"
		},
		["iron_dagger"] = {
			["one"] = "AN IRON DAGGER",
			["many"] = "{N} IRON DAGGERS"
		},
		["leather_tunic"] = {
			["one"] = "A LEATHER TUNIC",
			["many"] = "{N} LEATHER TUNICS"
		},
		["leather_cap"] = {
			["one"] = "A LEATHER CAP",
			["many"] = "{N} LEATHER CAPS"
		}
	}
}
local v13 = {
	["full"] = nil,
	["compact"] = nil,
	["fullAt"] = 0.95,
	["gutter"] = 24,
	["vgutter"] = 16,
	["minPx"] = 12,
	["addressClear"] = 52,
	["closeTarget"] = 56,
	["crateKey"] = nil,
	["stroke"] = 2,
	["lighten"] = 0.06,
	["scrollBar"] = 6,
	["scrollAlpha"] = 0.5,
	["panelAlpha"] = 0.04,
	["backdropAlpha"] = 0.45,
	["z"] = 50,
	["full"] = {
		["columns"] = 5,
		["titleBand"] = 56,
		["titleSize"] = 28,
		["subSize"] = 13,
		["card"] = nil,
		["gap"] = 16,
		["rowGap"] = 16,
		["pop"] = 29,
		["peek"] = 30,
		["padding"] = 20,
		["emblem"] = 72,
		["nameSize"] = 24,
		["levelSize"] = 16,
		["bar"] = nil,
		["mark"] = 22,
		["lock"] = 40,
		["tag"] = nil,
		["coinSize"] = 22,
		["cardInset"] = 6,
		["partGap"] = 4,
		["card"] = {
			["width"] = 180,
			["height"] = 225
		},
		["bar"] = {
			["height"] = 26,
			["textSize"] = 14,
			["inset"] = 4
		},
		["tag"] = {
			["width"] = 76,
			["height"] = 22,
			["textSize"] = 13
		}
	},
	["compact"] = {
		["columns"] = 5,
		["titleBand"] = 50,
		["titleSize"] = 26,
		["subSize"] = 15,
		["card"] = nil,
		["gap"] = 10,
		["rowGap"] = 10,
		["pop"] = 25,
		["peek"] = 49,
		["padding"] = 14,
		["emblem"] = 56,
		["nameSize"] = 22,
		["levelSize"] = 15,
		["bar"] = nil,
		["mark"] = 22,
		["lock"] = 36,
		["tag"] = nil,
		["coinSize"] = 20,
		["cardInset"] = 6,
		["partGap"] = 3,
		["card"] = {
			["width"] = 160,
			["height"] = 200
		},
		["bar"] = {
			["height"] = 28,
			["textSize"] = 15,
			["inset"] = 3
		},
		["tag"] = {
			["width"] = 80,
			["height"] = 20,
			["textSize"] = 15
		}
	},
	["crateKey"] = {
		["primary"] = false,
		["full"] = nil,
		["compact"] = nil,
		["full"] = {
			["width"] = 116,
			["height"] = 42,
			["textSize"] = 18,
			["glyph"] = 30,
			["target"] = 56
		},
		["compact"] = {
			["width"] = 112,
			["height"] = 40,
			["textSize"] = 18,
			["glyph"] = 28,
			["target"] = 56
		}
	}
}
v12.picker = v13
v12.detail = v3
v12.menu = {
	["text"] = {
		["level"] = "LV {N}",
		["locked"] = "LOCKED",
		["caption"] = "NEXT UPGRADE",
		["next"] = "LV {N} \194\183 {WHAT}",
		["top"] = "EVERY UPGRADE UNLOCKED",
		["cards"] = "{N} / {M}",
		["cardsLocked"] = "{N} / {M} CARDS",
		["coins"] = "{N} / {M}",
		["levelUp"] = "LEVEL UP",
		["unlock"] = "UNLOCK",
		["max"] = "MAX LEVEL",
		["robux"] = "R$ {N}",
		["coinsTo"] = "{N} / {M} COINS TO LV {L}",
		["coinsUnlock"] = "{N} / {M} COINS TO UNLOCK",
		["premium"] = "PREMIUM \194\183 R$ {N}",
		["pass"] = "GAME PASS \194\183 R$ {N}"
	},
	["about"] = {
		["baker"] = "START WITH BREAD. EVERY FOOD HEALS YOU MORE, AND LATER LEVELS FIND GOLDEN APPLES AND FORAGE.",
		["hunter"] = "BOWS HIT HARDER, HARDER STILL FROM AFAR. YOUR FALCON STRIKES EVERY TARGET YOUR ARROWS HIT.",
		["assassin"] = "ENEMIES LOW ON HEALTH ARE MARKED AND DIE TO YOUR NEXT HIT. DAGGERS STRIKE DEEPEST FROM BEHIND.",
		["fighter"] = "EVERY KILL SHARPENS YOUR SWORDS AND DAGGERS. LATER LEVELS HEAL AND HASTE YOU ON A KILL.",
		["scavenger"] = "MORE LOOT AND RARER FINDS IN THE CHESTS YOU OPEN FIRST. LATER LEVELS HEAR CHESTS FROM AFAR.",
		["tank"] = "EVERY HIT ON YOU LANDS A LITTLE SOFTER. START IN A LEATHER TUNIC, LATER A CAP, AND HEAL SOONER.",
		["snowman"] = "A SNOWMAN FOLLOWS YOU AND PELTS WHOEVER YOU FIGHT. EVERY KILL GROWS IT BIGGER AND TOUGHER."
	},
	["tile"] = {
		["veil"] = 0.45,
		["dim"] = 0.55
	},
	["order"] = {
		"COMMON",
		"RARE",
		"EPIC",
		"LEGENDARY",
		"LIMITED"
	}
}
v12.premium = {
	["gold"] = "#E8B53A",
	["goldLight"] = "#FFE7A3",
	["goldDark"] = "#9A6414",
	["face"] = 0.14,
	["stroke"] = 2.5,
	["strokeRotation"] = 35,
	["glow"] = nil,
	["shine"] = nil,
	["glow"] = {
		["rings"] = 14,
		["peak"] = 0.6,
		["falloff"] = 2,
		["fallback"] = 0.5
	},
	["shine"] = {
		["sweepS"] = 1.4,
		["waitS"] = 3.2,
		["rotation"] = 22,
		["alpha"] = 0.62,
		["width"] = 0.09
	}
}
v12.limited = v4
v12.artLate = {
	["pollS"] = 0.5,
	["forS"] = 30
}
v12.told = {
	["coverWaitS"] = 60,
	["afterS"] = 0.8,
	["pollS"] = 0.25,
	["gapS"] = 1.5
}
v12.shop = v5
v12.burst = {
	["swell"] = 1.25,
	["swellS"] = 0.35,
	["ring"] = 140,
	["ringS"] = 0.5,
	["ringThickness"] = 4,
	["levelSize"] = 64,
	["levelFrom"] = 1.4,
	["levelS"] = 0.18,
	["holdS"] = 1.2,
	["unlockSize"] = 22,
	["rays"] = 16,
	["rayLength"] = 90,
	["rayWidth"] = 4,
	["rayS"] = 0.45,
	["rayFrom"] = 30,
	["margin"] = 8,
	["em"] = 0.55
}
v12.coin = v6
v12.payout = {
	["width"] = 300,
	["totalSize"] = 28,
	["rowSize"] = 16,
	["rowHeight"] = 22,
	["countS"] = 0.8,
	["gap"] = 6,
	["walletGap"] = 28,
	["walletSize"] = 24,
	["step"] = 0.07,
	["pitchFrom"] = 0.8,
	["pitchTo"] = 1.3,
	["coins"] = nil,
	["flyS"] = 0.35,
	["lift"] = 34,
	["coinSize"] = 16,
	["pop"] = 1.25,
	["leaveFrom"] = 0.92,
	["leaveTo"] = 0.5,
	["leaveY"] = 0.1,
	["em"] = 0.46,
	["coins"] = {
		["full"] = 10,
		["light"] = 4
	}
}
v12.panel = {
	["text"] = nil,
	["height"] = 76,
	["pad"] = 6,
	["gap"] = 8,
	["art"] = 56,
	["emblem"] = 40,
	["titleSize"] = 20,
	["titleHeight"] = 22,
	["bar"] = 18,
	["barSize"] = 16,
	["barMin"] = 15,
	["perkSize"] = 16,
	["perkHeight"] = 18,
	["rowGap"] = 3,
	["key"] = nil,
	["cardWidth"] = 400,
	["endWidth"] = nil,
	["alpha"] = 0.2,
	["track"] = 0.35,
	["burst"] = nil,
	["text"] = {
		["level"] = "{NAME} LV {N} \226\134\146 {M}",
		["max"] = "{NAME} LV {N}",
		["unlock"] = "{NAME} \194\183 UNLOCK",
		["premium"] = "{NAME} \194\183 PREMIUM",
		["progress"] = "{N} / {M}",
		["need"] = "NEED {N} MORE",
		["cost"] = "COSTS {M}",
		["maxLevel"] = "MAX LEVEL",
		["robux"] = "R$ {N}",
		["perk"] = "{PERK} \194\183 LV {N}",
		["levelUp"] = "LEVEL UP",
		["unlockKey"] = "UNLOCK",
		["buyRobux"] = "BUY \194\183 R$ {N}"
	},
	["key"] = {
		["width"] = 104,
		["height"] = 56,
		["textSize"] = 18
	},
	["endWidth"] = {
		["min"] = 300,
		["max"] = 400
	},
	["burst"] = {
		["swell"] = 1.25,
		["swellS"] = 0.3,
		["ring"] = 110,
		["ringS"] = 0.5,
		["thickness"] = 3,
		["holdS"] = 1.4,
		["levelSize"] = 30
	}
}
v12.pitch = {
	["text"] = nil,
	["nearHp"] = 25,
	["cardWidth"] = 620,
	["width"] = 540,
	["height"] = 56,
	["art"] = 56,
	["gap"] = 8,
	["titleSize"] = 20,
	["titleMin"] = 16,
	["titleHeight"] = 24,
	["lineSize"] = 16,
	["lineMin"] = 15,
	["lineHeight"] = 20,
	["keys"] = nil,
	["chip"] = nil,
	["pendingS"] = 1.5,
	["boughtS"] = 1.6,
	["titleTight"] = 34,
	["alpha"] = 0.15,
	["text"] = {
		["title"] = "{NAME} LV {N}",
		["win"] = "WITH IT, YOU WIN THAT FIGHT",
		["winBaker"] = "WITH IT, YOU LIVE",
		["winLevel"] = "AT LV {N}, YOU WIN THAT FIGHT",
		["winBakerLevel"] = "AT LV {N}, YOU LIVE",
		["edge"] = "IT DEALT YOU +{E} MORE",
		["edgeBaker"] = "IT HEALED THEM +{E}",
		["near"] = "THEY HAD {HP} HP LEFT",
		["yours"] = "YOURS",
		["buy"] = "BUY \194\183 R$ {N}",
		["unlock"] = "BUY \194\183 {N}",
		["need"] = "NEED {N} MORE",
		["coins"] = "GET COINS",
		["wait"] = "ONE MOMENT"
	},
	["keys"] = {
		["height"] = 56,
		["textSize"] = 18,
		["textMin"] = 16,
		["captionSize"] = 15,
		["min"] = 112,
		["max"] = 200,
		["padX"] = 12,
		["em"] = 0.55
	},
	["chip"] = {
		["height"] = 28,
		["padX"] = 12,
		["textSize"] = 16
	}
}
v12.deck = v7
v12.colors = {
	["coin"] = nil,
	["pip"] = nil,
	["pipEmpty"] = nil,
	["bonus"] = nil,
	["special"] = "#C49BFF",
	["specialDim"] = "#9879C4",
	["coin"] = v6.color,
	["pip"] = v1.Ember,
	["pipEmpty"] = v1.Bone,
	["bonus"] = v1.Ally
}
v12.sounds = {
	["equip"] = "RoleEquip",
	["level"] = "RoleLevel",
	["unlock"] = "RoleUnlock",
	["tick"] = "CoinTick",
	["pop"] = "CoinPop"
}
return v_u_11(v12)