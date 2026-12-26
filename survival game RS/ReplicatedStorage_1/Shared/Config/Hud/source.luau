local v1 = require("./Combat")
local v2 = require("./Palette")
local v3 = table.freeze({
	["size"] = 56,
	["rim"] = 2,
	["tickLength"] = 5,
	["tickWidth"] = 2,
	["tickAlpha"] = 0.45,
	["face"] = 34,
	["pointer"] = nil,
	["mark"] = nil,
	["marked"] = nil,
	["follow"] = 12,
	["pulseS"] = 0.5,
	["pulseGrow"] = 1.6,
	["noTarget"] = "\226\128\148",
	["faceColor"] = nil,
	["faceAlpha"] = 0.25,
	["tones"] = nil,
	["phases"] = nil,
	["unlock"] = nil,
	["pointer"] = table.freeze({
		["stemWidth"] = 3,
		["stemFrom"] = 19,
		["stemTo"] = 23,
		["diamond"] = 9,
		["diamondAt"] = 25
	}),
	["mark"] = table.freeze({
		["size"] = 7,
		["at"] = 24.5,
		["edge"] = 1.5,
		["color"] = "#A86BE0",
		["edgeColor"] = "#14161A"
	}),
	["marked"] = table.freeze({
		["ring"] = 2.5,
		["pad"] = 2,
		["color"] = nil,
		["word"] = "MARKED",
		["size"] = 15,
		["gap"] = 1,
		["pop"] = 1.18,
		["color"] = v2.SignalRed
	}),
	["faceColor"] = v2.ConstructInk,
	["tones"] = table.freeze({
		["idle"] = v2.Ash,
		["live"] = v2.Bone,
		["alert"] = v2.SignalRed
	}),
	["phases"] = table.freeze({
		["live"] = "live",
		["countdown"] = "alert",
		["deathmatch"] = "alert"
	}),
	["unlock"] = table.freeze({
		["share"] = 0.2,
		["least"] = 1.5,
		["most"] = 220,
		["gap"] = 6,
		["crossClear"] = 20,
		["popS"] = 0.3,
		["popFrom"] = 0.6,
		["holdS"] = 1.5,
		["glideS"] = 0.55,
		["settleS"] = 0.35,
		["settle"] = 0.07,
		["pulses"] = 3,
		["pulseEveryS"] = 0.55,
		["landRing"] = true,
		["freshS"] = 2
	})
})
local v4 = table.freeze({
	["size"] = 50,
	["stroke"] = 2,
	["back"] = nil,
	["ink"] = nil,
	["head"] = 22,
	["headAt"] = 0.4,
	["shoulders"] = nil,
	["shouldersGap"] = 2,
	["bar"] = nil,
	["barAt"] = 0.38,
	["bot"] = nil,
	["plain"] = nil,
	["redaction"] = nil,
	["fadeS"] = 0.2,
	["pop"] = 1.15,
	["fetch"] = nil,
	["back"] = v2.SootSoft,
	["ink"] = v2.ConstructInk,
	["shoulders"] = table.freeze({ 40, 18 }),
	["bar"] = table.freeze({ 30, 6 }),
	["bot"] = v2.Ash,
	["plain"] = v2.BoneDim,
	["redaction"] = v2.SignalRed,
	["fetch"] = table.freeze({
		["inFlight"] = 2,
		["tries"] = 3,
		["retryS"] = 2,
		["thumbnailType"] = "HeadShot",
		["thumbnailSize"] = "Size100x100"
	})
})
local v5 = table.freeze({
	["width"] = 84,
	["height"] = 26,
	["textSize"] = 22,
	["phases"] = nil,
	["tones"] = nil,
	["criticalS"] = 10,
	["phases"] = table.freeze({
		["live"] = table.freeze({
			["tone"] = "calm"
		}),
		["countdown"] = table.freeze({
			["tone"] = "critical",
			["critical"] = true
		}),
		["deathmatch"] = table.freeze({
			["tone"] = "critical",
			["critical"] = true
		})
	}),
	["tones"] = table.freeze({
		["calm"] = v2.Bone,
		["warn"] = v2.HazardAmber,
		["critical"] = v2.SignalRed
	})
})
local v6 = table.freeze({
	["width"] = 128,
	["height"] = 26,
	["icon"] = 18,
	["textSize"] = 22,
	["countWidth"] = 58,
	["color"] = nil,
	["phases"] = nil,
	["pulse"] = nil,
	["color"] = v2.Bone,
	["phases"] = table.freeze({
		["launch"] = true,
		["live"] = true,
		["countdown"] = true,
		["deathmatch"] = true
	}),
	["pulse"] = table.freeze({
		["beats"] = 3,
		["beatS"] = 0.6,
		["swell"] = 1.45,
		["glow"] = 0.3,
		["glowLow"] = 0.7,
		["fadeS"] = 0.3,
		["pad"] = 6
	})
})
local v7 = table.freeze({
	["icon"] = 18,
	["textSize"] = 22,
	["gap"] = 6,
	["color"] = nil,
	["pop"] = 1.35,
	["popS"] = 0.2,
	["color"] = v2.Bone
})
local v8 = table.freeze({
	["width"] = 420,
	["height"] = 84,
	["at"] = 0.62,
	["minScale"] = 0.7,
	["clear"] = 30,
	["clearMin"] = 16,
	["gap"] = 6,
	["plate"] = nil,
	["alpha"] = 0.35,
	["corner"] = 10,
	["pad"] = 14,
	["face"] = 56,
	["faceStroke"] = nil,
	["textGap"] = 12,
	["titleSize"] = 16,
	["title"] = nil,
	["nameSize"] = 34,
	["name"] = nil,
	["lineSize"] = 16,
	["line"] = nil,
	["slam"] = 1.35,
	["slamS"] = 0.16,
	["holdS"] = 1.8,
	["fadeS"] = 0.16,
	["zIndex"] = 20,
	["coinSize"] = 18,
	["coin"] = 16,
	["coinColor"] = "#E8B53A",
	["coinGap"] = 4,
	["trap"] = nil,
	["words"] = nil,
	["plate"] = v2.Soot,
	["faceStroke"] = v2.SignalRed,
	["title"] = v2.Bone,
	["name"] = v2.SignalRed,
	["line"] = v2.BoneDim,
	["trap"] = table.freeze({
		["title"] = "TRAP KILL",
		["color"] = "#E8B53A",
		["markSize"] = 18,
		["sting"] = "TrapKill"
	}),
	["words"] = table.freeze({
		["one"] = "ELIMINATED",
		["double"] = "DOUBLE ELIMINATION",
		["triple"] = "TRIPLE ELIMINATION",
		["many"] = "ELIMINATIONS",
		["headshot"] = "HEADSHOT",
		["metres"] = "M",
		["sep"] = " \194\183 ",
		["kinds"] = nil,
		["kinds"] = table.freeze({
			["melee"] = "FISTS",
			["arrow"] = "ARROW",
			["dart"] = "DART",
			["spear"] = "SPEAR",
			["fire"] = "FIRE",
			["venom"] = "VENOM",
			["trap"] = "BEAR TRAP",
			["missile"] = "MISSILE",
			["lightning"] = "LIGHTNING",
			["execute"] = "EXECUTE",
			["falcon"] = "FALCON"
		})
	})
})
local v9 = table.freeze({
	["plunge"] = "PLUNGE",
	["backstab"] = "BACKSTAB",
	["ambush"] = "AMBUSH",
	["tip"] = "TIP",
	["range"] = "RANGE"
})
local v10 = table.freeze({
	["width"] = 160,
	["height"] = 64,
	["size"] = 34,
	["wordSize"] = 18,
	["color"] = nil,
	["head"] = nil,
	["word"] = nil,
	["refused"] = nil,
	["refusedAlpha"] = 0.45,
	["stroke"] = nil,
	["lift"] = 0.8,
	["near"] = 1.2,
	["jitter"] = 0.6,
	["rise"] = 2.4,
	["riseS"] = 0.55,
	["holdS"] = 0.35,
	["fadeS"] = 0.35,
	["pop"] = 1.3,
	["max"] = 8,
	["maxDistance"] = 250,
	["tickSize"] = 24,
	["burn"] = nil,
	["venom"] = nil,
	["bleed"] = "#D9364A",
	["tickSide"] = 1.4,
	["tickMergeS"] = 1.6,
	["tickPop"] = 1.15,
	["color"] = v2.Bone,
	["head"] = v2.HazardAmber,
	["word"] = v2.Ember,
	["refused"] = v2.Ash,
	["stroke"] = v2.Soot,
	["burn"] = v2.Ember,
	["venom"] = v2.Good
})
local v11 = table.freeze({
	["width"] = 230,
	["height"] = 46,
	["gap"] = 6,
	["pad"] = 8,
	["alpha"] = 0.3,
	["dial"] = 26,
	["dialAlpha"] = 0.25,
	["arrow"] = 14,
	["color"] = nil,
	["nameSize"] = 16,
	["bar"] = nil,
	["track"] = nil,
	["trackAlpha"] = 0.35,
	["low"] = nil,
	["distanceSize"] = 16,
	["distanceWidth"] = 48,
	["distance"] = nil,
	["fallen"] = "FALLEN",
	["fallenColor"] = nil,
	["easeS"] = 0.25,
	["follow"] = 16,
	["color"] = v2.Ally,
	["bar"] = table.freeze({ 150, 6 }),
	["track"] = v2.Soot,
	["low"] = v2.Health,
	["distance"] = v2.Bone,
	["fallenColor"] = v2.BoneDim
})
local v12 = table.freeze({
	["width"] = 140,
	["height"] = 34,
	["offset"] = 3.4,
	["maxDistance"] = 600,
	["near"] = 1.2,
	["nameSize"] = 15,
	["bar"] = nil,
	["accent"] = nil,
	["name"] = nil,
	["track"] = nil,
	["trackAlpha"] = 0.3,
	["low"] = nil,
	["accentWidth"] = 3,
	["bar"] = table.freeze({ 100, 5 }),
	["accent"] = v2.Ally,
	["name"] = v2.Bone,
	["track"] = v2.Soot,
	["low"] = v2.Health
})
local v13 = table.freeze({
	["size"] = 44,
	["top"] = 12,
	["side"] = 16,
	["gap"] = 8,
	["leftGap"] = 12,
	["target"] = 56,
	["color"] = "#121215",
	["alpha"] = 0.08,
	["ink"] = "#F7F7F8",
	["iconShare"] = 0.5
})
local v14 = table.freeze({
	["confirmS"] = 5,
	["goingS"] = 3,
	["sureS"] = 3,
	["grey"] = 0.6,
	["card"] = nil,
	["words"] = nil,
	["card"] = table.freeze({
		["width"] = 248,
		["pad"] = 10,
		["title"] = 24,
		["line"] = 20,
		["gap"] = 8,
		["key"] = 56,
		["titleSize"] = 20,
		["lineSize"] = 15,
		["zIndex"] = 20
	}),
	["words"] = table.freeze({
		["title"] = "LEAVE THIS TRIAL?",
		["forfeit"] = "YOU FORFEIT IT",
		["leave"] = "LEAVE",
		["stay"] = "STAY",
		["row"] = "BACK TO LOBBY",
		["sure"] = "SURE?"
	})
})
local v15 = table.freeze({
	["pill"] = nil,
	["margin"] = 8,
	["under"] = 8,
	["addressGap"] = 8,
	["addressHeight"] = 44,
	["feedGap"] = 4,
	["reachGap"] = 6,
	["rowBelowHeight"] = 560,
	["pill"] = table.freeze({
		["padX"] = 16,
		["gap"] = 14,
		["clockW"] = 56,
		["color"] = nil,
		["transparency"] = 0.35,
		["color"] = v2.ConstructInk
	})
})
local v16 = table.freeze({
	["edge"] = 20,
	["gap"] = 8,
	["stackGap"] = 6,
	["keyGapMin"] = 4,
	["slotGapMin"] = 4
})
local v17 = table.freeze({
	["textSize"] = 14,
	["icon"] = 14,
	["gap"] = 4,
	["padX"] = 0,
	["color"] = nil,
	["dim"] = nil,
	["you"] = nil,
	["find"] = nil,
	["secret"] = nil,
	["alpha"] = 1,
	["stroke"] = 0.15,
	["fadeS"] = 0.6,
	["enterS"] = 0.16,
	["enterBy"] = 10,
	["pop"] = 1.06,
	["leaveS"] = 0.12,
	["leaveBy"] = 10,
	["words"] = nil,
	["color"] = v2.Bone,
	["dim"] = v2.BoneDim,
	["you"] = v2.Ally,
	["find"] = v2.Rarity.LEGENDARY,
	["secret"] = v2.Rarity.SECRET,
	["words"] = table.freeze({
		["fell"] = "FELL",
		["left"] = "LEFT",
		["pit"] = "THE PIT TOOK",
		["found"] = "FOUND"
	})
})
local v18 = table.freeze({
	["barHeight"] = 8,
	["numberWidth"] = 46,
	["numberSize"] = 20,
	["gap"] = 8,
	["fill"] = nil,
	["track"] = nil,
	["trackAlpha"] = 0.35,
	["ghost"] = nil,
	["ghostAlpha"] = 0.25,
	["ghostHoldS"] = 0.2,
	["ghostDrainS"] = 0.4,
	["heal"] = nil,
	["flashS"] = 0.35,
	["beatHp"] = 5,
	["hitFlashS"] = 0.12,
	["knock"] = nil,
	["healS"] = 0.3,
	["pop"] = 1.12,
	["lowShare"] = 0.3,
	["maxHp"] = 100,
	["fill"] = v2.Health,
	["track"] = v2.Soot,
	["ghost"] = v2.Bone,
	["heal"] = v2.Good,
	["knock"] = table.freeze({
		["base"] = 2,
		["perHp"] = 0.1,
		["most"] = 5,
		["s"] = 0.16
	})
})
local v19 = table.freeze({
	["from"] = 0.6,
	["inS"] = 0.18,
	["moveS"] = 0.16,
	["to"] = 0.7,
	["outS"] = 0.12,
	["warnS"] = 3,
	["blinkS"] = 1,
	["dim"] = 0.45
})
local v20 = table.freeze({
	["size"] = 36,
	["gap"] = 6,
	["textSize"] = 13,
	["empty"] = nil,
	["worn"] = nil,
	["empty"] = v2.Ash,
	["worn"] = v2.Bone
})
local v21 = table.freeze({
	["size"] = 22,
	["gap"] = 4,
	["kinds"] = nil,
	["kinds"] = table.freeze({
		{
			["attribute"] = "Burning",
			["glyph"] = "FLAME",
			["color"] = nil,
			["color"] = v2.Ember
		},
		{
			["attribute"] = "Poisoned",
			["glyph"] = "DROP",
			["color"] = nil,
			["color"] = v2.Good
		},
		{
			["attribute"] = "Bleeding",
			["glyph"] = "DROP",
			["color"] = "#D9364A"
		},
		{
			["attribute"] = "Slowed",
			["glyph"] = "SLOW",
			["color"] = nil,
			["color"] = v2.ScanCyan
		}
	})
})
local v22 = table.freeze({
	["chip"] = nil,
	["gap"] = 2,
	["rowGap"] = 4,
	["cols"] = 2,
	["rows"] = 2,
	["glyphSize"] = 14,
	["textSize"] = 14,
	["barHeight"] = 2,
	["kinds"] = nil,
	["shieldBand"] = nil,
	["sharp"] = nil,
	["cue"] = nil,
	["chip"] = table.freeze({
		["w"] = 36,
		["h"] = 20
	}),
	["kinds"] = table.freeze({
		{
			["kind"] = "haste",
			["attribute"] = "Hasted",
			["glyph"] = "RUN",
			["color"] = "#FFD54A"
		},
		{
			["kind"] = "regen",
			["attribute"] = "Regenerating",
			["glyph"] = "PLUS",
			["color"] = nil,
			["color"] = v2.Good
		},
		{
			["kind"] = "guard",
			["attribute"] = "Guarded",
			["glyph"] = "GUARD",
			["color"] = "#E0A458"
		},
		{
			["kind"] = "shield",
			["attribute"] = "Shielded",
			["glyph"] = "BUBBLE",
			["color"] = "#9FD8FF"
		},
		{
			["kind"] = "cleanse",
			["attribute"] = "Cleansed",
			["glyph"] = "STAR",
			["color"] = "#F4F1E6"
		}
	}),
	["shieldBand"] = table.freeze({
		["color"] = "#9FD8FF",
		["alpha"] = 0.15,
		["height"] = 0.6
	}),
	["sharp"] = table.freeze({
		["attribute"] = "Sharp",
		["glyph"] = "SWORD",
		["word"] = "SHARP",
		["text"] = "SHARP +{N}%",
		["color"] = "#E7E2D4",
		["stroke"] = nil,
		["pop"] = 1.2,
		["stroke"] = v2.Ember
	}),
	["cue"] = table.freeze({
		["alpha"] = 0.7,
		["depth"] = 0.2,
		["startAlpha"] = 0.4,
		["settleS"] = 1,
		["holdS"] = 2,
		["restAlpha"] = 0.88,
		["restS"] = 1,
		["outS"] = 0.4,
		["tintS"] = 0.2
	})
})
local v23 = table.freeze({
	["height"] = 26,
	["textSize"] = 20,
	["padX"] = 10,
	["plateAlpha"] = 0.2,
	["holdS"] = 1.4,
	["fadeS"] = 0.3
})
local v24 = table.freeze({
	["dot"] = 3,
	["arm"] = 7,
	["armGap"] = 4,
	["armThickness"] = 2,
	["outline"] = 1,
	["color"] = nil,
	["outlineColor"] = nil,
	["meter"] = 46,
	["meterThickness"] = 3.5,
	["meterColor"] = nil,
	["meterFull"] = nil,
	["eatColor"] = nil,
	["idleStopS"] = 0.4,
	["zone"] = 40,
	["blockedText"] = "BLOCKED BY LEAVES",
	["blockedTextSize"] = 18,
	["blockedColor"] = nil,
	["blockedAlpha"] = 0.35,
	["blockedGap"] = 4,
	["blockedCheckS"] = 0.1,
	["drawGap"] = nil,
	["fullPop"] = nil,
	["color"] = v2.Bone,
	["outlineColor"] = v2.ConstructInk,
	["meterColor"] = v2.Ember,
	["meterFull"] = v2.Bone,
	["eatColor"] = v2.Good,
	["blockedColor"] = v2.Ash,
	["drawGap"] = table.freeze({
		["from"] = 12,
		["to"] = 4
	}),
	["fullPop"] = table.freeze({
		["scale"] = 1.15,
		["s"] = 0.12
	})
})
local v25 = table.freeze({
	["armLength"] = 7,
	["armThickness"] = 2.5,
	["gap"] = 7,
	["outline"] = 1.5,
	["outlineColor"] = nil,
	["repunchWithin"] = 0.14,
	["repunchShare"] = 0.55,
	["pendingWindow"] = 1.2,
	["ghostGrow"] = 1.9,
	["ghostTime"] = 0.24,
	["ringRadius"] = 12,
	["ringGrow"] = 2.1,
	["ringTime"] = 0.34,
	["looks"] = nil,
	["outlineColor"] = v2.ConstructInk,
	["looks"] = table.freeze({
		["Body"] = table.freeze({
			["color"] = nil,
			["scale"] = 1,
			["punch"] = 1.5,
			["punchTime"] = 0.07,
			["hold"] = 0.08,
			["fade"] = 0.14,
			["ghost"] = 0,
			["thickness"] = 1,
			["ring"] = 0,
			["color"] = v2.Bone
		}),
		["Head"] = table.freeze({
			["color"] = nil,
			["scale"] = 1.1,
			["punch"] = 1.6,
			["punchTime"] = 0.09,
			["hold"] = 0.1,
			["fade"] = 0.18,
			["ghost"] = 0.45,
			["thickness"] = 1,
			["ring"] = 0,
			["color"] = v2.Hostile
		}),
		["Kill"] = table.freeze({
			["color"] = nil,
			["scale"] = 1.4,
			["punch"] = 1.45,
			["punchTime"] = 0.11,
			["hold"] = 0.32,
			["fade"] = 0.3,
			["ghost"] = 0.6,
			["thickness"] = 1.5,
			["ring"] = 0.9,
			["color"] = v2.SignalRed
		})
	})
})
local v26 = table.freeze({
	["color"] = nil,
	["zIndex"] = 10,
	["depth"] = 0.27,
	["strongest"] = 0.3,
	["fullAt"] = 30,
	["least"] = 0.35,
	["undirected"] = 0.55,
	["holdS"] = 0.12,
	["fadeS"] = 0.6,
	["low"] = nil,
	["color"] = v2.Hostile,
	["low"] = table.freeze({
		["bright"] = 0.3,
		["dim"] = 0.7,
		["periodS"] = 1.1,
		["fastestS"] = 0.6,
		["rise"] = 0.3,
		["paceS"] = 0.25,
		["inS"] = 0.25,
		["outS"] = 0.4
	})
})
local v27 = table.freeze({
	["glyphShare"] = 0.46,
	["rim"] = 2,
	["rimColor"] = nil,
	["rimAlpha"] = 0.35,
	["glyphs"] = nil,
	["placeWord"] = "PLACE",
	["maskWord"] = "ASCEND",
	["placeSize"] = 20,
	["placeShare"] = 0.36,
	["placeLift"] = 0.1,
	["rimColor"] = v2.Bone,
	["glyphs"] = table.freeze({
		["sword"] = "SWORD",
		["spear"] = "SPEAR",
		["bow"] = "BOW",
		["blowgun"] = "BLOWGUN",
		["dagger"] = "DAGGER",
		["food"] = "FOOD",
		["hands"] = "HANDS",
		["trap"] = "TRAP",
		["bush"] = "BUSH",
		["mask"] = "MASK",
		["heart"] = "HEART",
		["throw"] = "SNOWBALL"
	})
})
local v28 = table.freeze({
	["size"] = 56,
	["gap"] = 12,
	["glyphShare"] = 0.46,
	["glyphLift"] = 0.1,
	["word"] = "SPRINT",
	["wordSize"] = 11,
	["touchDefault"] = true,
	["lit"] = nil,
	["litAlpha"] = 0.05,
	["heldAlpha"] = 0.45,
	["offAlpha"] = 0.45,
	["ink"] = nil,
	["checkS"] = 0.25,
	["lit"] = v2.Ember,
	["ink"] = v2.Soot
})
local v29 = table.freeze({
	["size"] = 64,
	["gap"] = 12,
	["glyphShare"] = 0.42,
	["glyphLift"] = 0.1,
	["word"] = "THROW",
	["wordSize"] = 12,
	["lit"] = nil,
	["litAlpha"] = 0.05,
	["ink"] = nil,
	["tilePc"] = 64,
	["tileGap"] = 8,
	["tileGlyphShare"] = 0.44,
	["tileWordSize"] = 11,
	["cap"] = nil,
	["checkS"] = 0.1,
	["lit"] = v2.Ember,
	["ink"] = v2.Soot,
	["cap"] = table.freeze({
		["w"] = 22,
		["h"] = 22,
		["mouse"] = 16
	})
})
local v30 = table.freeze({
	["size"] = 64,
	["gap"] = 12,
	["glyphShare"] = 0.48,
	["glyphLift"] = 0.1,
	["word"] = "SLIDE",
	["wordSize"] = 12,
	["lit"] = nil,
	["litAlpha"] = 0.05,
	["ink"] = nil,
	["flashS"] = 0.18,
	["ring"] = 3,
	["ringPad"] = 4,
	["ringColor"] = nil,
	["checkS"] = 0.15,
	["lit"] = v2.Ember,
	["ink"] = v2.Soot,
	["ringColor"] = v2.Bone
})
local v31 = table.freeze({
	["size"] = 60,
	["gap"] = 12,
	["glyphShare"] = 0.5,
	["glyphLift"] = 0.1,
	["word"] = "TRUCE",
	["wordSize"] = 11,
	["lit"] = nil,
	["rimAlpha"] = 0.35,
	["litRimAlpha"] = 0.1,
	["tilePc"] = 64,
	["tileGap"] = 8,
	["tileGlyphShare"] = 0.44,
	["tileWordSize"] = 11,
	["cap"] = nil,
	["pad"] = nil,
	["lit"] = v2.Ember,
	["cap"] = table.freeze({
		["w"] = 22,
		["h"] = 18,
		["textSize"] = 13,
		["text"] = "T",
		["padGlyph"] = 14
	}),
	["pad"] = v2.Ember
})
local v32 = {
	["text"] = string.upper(v1.prone.keys.keyboard),
	["arm"] = ({
		["DPadUp"] = "up",
		["DPadDown"] = "down",
		["DPadLeft"] = "left",
		["DPadRight"] = "right"
	})[v1.prone.keys.gamepad] or "right"
}
local v33 = table.freeze({
	["size"] = 56,
	["glyph"] = "PERSON",
	["turn"] = 90,
	["glyphShare"] = 0.44,
	["glyphLift"] = 0.1,
	["word"] = "PRONE",
	["wordSize"] = 11,
	["lit"] = nil,
	["rimAlpha"] = 0.35,
	["litRimAlpha"] = 0.1,
	["dimAlpha"] = 0.45,
	["checkS"] = 0.25,
	["refuseS"] = 1,
	["cap"] = nil,
	["words"] = nil,
	["lit"] = v2.Ember,
	["cap"] = table.freeze(v32),
	["words"] = table.freeze({
		["busy"] = "CAN\'T GO PRONE HERE",
		["noRoom"] = "NO ROOM TO STAND",
		["notNow"] = "NOT NOW"
	})
})
local v34 = table.freeze({
	["width"] = 168,
	["height"] = 22,
	["above"] = 18,
	["textSize"] = 14,
	["alpha"] = 0.4,
	["hurtsAlpha"] = 0.1,
	["color"] = nil,
	["hurts"] = nil,
	["gap"] = 6,
	["pop"] = 1.15,
	["checkS"] = 0.1,
	["words"] = nil,
	["cap"] = nil,
	["color"] = v2.Bone,
	["hurts"] = v2.SignalRed,
	["words"] = table.freeze({
		["drop"] = "JUMP TO DROP",
		["hurts"] = "DROP HURTS"
	}),
	["cap"] = table.freeze({
		["keyboard"] = "SPACE",
		["pad"] = "A",
		["w"] = 44,
		["padW"] = 22,
		["h"] = 18
	})
})
local v35 = table.freeze({
	["armourGap"] = 4,
	["hidden"] = nil,
	["prone"] = nil,
	["rooted"] = nil,
	["leaves"] = nil,
	["hidden"] = table.freeze({
		["word"] = "HIDDEN",
		["width"] = 74,
		["minWidth"] = 48,
		["height"] = 22,
		["textSize"] = 14,
		["color"] = "#9EDB7A",
		["plate"] = "#1F3A1B",
		["plateAlpha"] = 0.15,
		["popS"] = 0.2
	}),
	["prone"] = table.freeze({
		["word"] = "PRONE",
		["textSize"] = 14,
		["color"] = "#E2CF9A",
		["plate"] = "#3A3120",
		["plateAlpha"] = 0.15,
		["popS"] = 0.2
	}),
	["rooted"] = table.freeze({
		["word"] = "ROOTED",
		["width"] = 168,
		["height"] = 24,
		["textSize"] = 15,
		["fill"] = nil,
		["fillAlpha"] = 0.15,
		["track"] = nil,
		["trackAlpha"] = 0.2,
		["text"] = nil,
		["fill"] = v2.Hostile,
		["track"] = v2.Soot,
		["text"] = v2.Bone
	}),
	["leaves"] = table.freeze({
		["color"] = "#1E3F18",
		["leaf"] = "#3E7A2E",
		["leafDark"] = "#24501C",
		["depth"] = 0.18,
		["edgeAlpha"] = 0.35,
		["leafAlpha"] = 0.25,
		["leafSize"] = 0.17,
		["leafAspect"] = 0.62,
		["count"] = 28,
		["inS"] = 0.35,
		["outS"] = 0.5
	})
})
local v36 = table.freeze({
	["key"] = "combat",
	["friendly"] = nil,
	["seconds"] = 1.6,
	["friendly"] = table.freeze({
		["TRAP SPRUNG"] = true
	})
})
local v37 = table.freeze({
	["slot"] = 56,
	["minSlot"] = 40
})
local v38 = table.freeze({
	["glyphShare"] = 0.5,
	["alpha"] = 0.3,
	["modeSize"] = 15,
	["modeWidth"] = 92,
	["modeInset"] = 4,
	["modeWords"] = nil,
	["modeWords"] = table.freeze({
		["FIRST"] = "1ST PERSON",
		["THIRD"] = "3RD PERSON"
	})
})
local v39 = table.freeze({
	["height"] = 56,
	["key"] = 40,
	["tierRimAlpha"] = 0.15,
	["ring"] = 3,
	["padX"] = 12,
	["gap"] = 8,
	["alpha"] = 0.16,
	["alphaPressed"] = 0.02,
	["verbSize"] = 18,
	["objectSize"] = 12,
	["lift"] = 0.6,
	["tapHoldMaxS"] = 1.2,
	["doneS"] = 0.22,
	["popScale"] = 1.1,
	["margin"] = 8,
	["aimCheckS"] = 0.2
})
local v40 = table.freeze({
	["width"] = 600,
	["rowHeight"] = 64,
	["labelWidth"] = 190,
	["header"] = 64,
	["closeFace"] = 40,
	["pad"] = 16,
	["gap"] = 6,
	["stepButton"] = 56,
	["stepTextSize"] = 30,
	["choiceMin"] = 64,
	["bar"] = 8,
	["scrollGutter"] = 12,
	["scrollBar"] = 6,
	["scrollBarAlpha"] = 0.45,
	["overZ"] = 60,
	["alpha"] = 0
})
local v41 = table.freeze({
	["maxLive"] = 40,
	["spares"] = 2,
	["fov"] = 30,
	["margin"] = 0.14,
	["longRatio"] = 2.4,
	["longMargin"] = 0.06,
	["flatRatio"] = 3,
	["faceTilt"] = 25,
	["flatTilt"] = 35,
	["bold"] = 0.017,
	["boldBehind"] = 0.02,
	["boldCopies"] = 8,
	["trapShut"] = nil,
	["classScale"] = nil,
	["renderHalo"] = 0.45,
	["ambient"] = "#C8C4BA",
	["light"] = "#FFFFFF",
	["lightDirection"] = nil,
	["trapShut"] = {
		["bear_trap"] = 0.9
	},
	["classScale"] = {
		["dagger"] = 0.7
	},
	["lightDirection"] = table.freeze({ -0.5, -1, -0.6 })
})
local v42 = table.freeze({
	["keySize"] = 12,
	["countSize"] = 16,
	["chipTextSize"] = 14,
	["dragAlpha"] = 0.45,
	["slotAlpha"] = 0.1,
	["ammo"] = nil,
	["chipGlyph"] = 18,
	["empty"] = nil,
	["constructTrim"] = nil,
	["selectKeys"] = false,
	["dropText"] = "DROP",
	["dragOut"] = nil,
	["ammo"] = table.freeze({
		["arrow"] = table.freeze({
			["glyph"] = "ARROW",
			["color"] = nil,
			["color"] = v2.Bone
		}),
		["barbed_arrow"] = table.freeze({
			["glyph"] = "BARBED",
			["color"] = nil,
			["color"] = v2.Rarity.RARE
		}),
		["fire_arrow"] = table.freeze({
			["glyph"] = "FLAME",
			["color"] = nil,
			["color"] = v2.Ember
		}),
		["dart"] = table.freeze({
			["glyph"] = "DART",
			["color"] = nil,
			["color"] = v2.Bone
		}),
		["venom_dart"] = table.freeze({
			["glyph"] = "DROP",
			["color"] = nil,
			["color"] = v2.Good
		})
	}),
	["empty"] = v2.Hostile,
	["constructTrim"] = v2.SignalRed,
	["dragOut"] = table.freeze({
		["margin"] = 24,
		["text"] = "DROP",
		["frozen"] = "NOT YET",
		["textSize"] = 14,
		["h"] = 22,
		["gap"] = 4,
		["padX"] = 8,
		["plateAlpha"] = 0.15
	})
})
local v43 = table.freeze({
	["tilePc"] = 64,
	["tileTouch"] = 56,
	["gap"] = 8,
	["glyphShare"] = 0.5,
	["cap"] = nil,
	["pad"] = nil,
	["cap"] = table.freeze({
		["w"] = 30,
		["h"] = 18,
		["textSize"] = 13,
		["text"] = "TAB",
		["padGlyph"] = 14
	}),
	["pad"] = v2.Ember
})
local v44 = table.freeze({
	["slot"] = 64,
	["minSlot"] = 56,
	["gap"] = 6,
	["armourGap"] = 12,
	["bottom"] = 10,
	["chipHalf"] = 12,
	["above"] = 6,
	["slideS"] = 0.2,
	["bagCapOn"] = "armour",
	["glyphShare"] = 0.46,
	["wordSize"] = 11,
	["words"] = nil,
	["empty"] = nil,
	["slotAlpha"] = 0,
	["words"] = table.freeze({
		["head"] = "HEAD",
		["body"] = "BODY"
	}),
	["empty"] = v2.Ash
})
local v45 = table.freeze({
	["fight"] = false,
	["compass"] = false,
	["top"] = false,
	["feed"] = false,
	["settings"] = false,
	["view"] = false,
	["watch"] = false
})
local v46 = {
	["play"] = table.freeze({
		["fight"] = true,
		["compass"] = true,
		["top"] = true,
		["feed"] = true,
		["settings"] = true,
		["view"] = true,
		["watch"] = false
	}),
	["spectate"] = table.freeze({
		["fight"] = false,
		["compass"] = false,
		["top"] = true,
		["feed"] = true,
		["settings"] = true,
		["view"] = false,
		["watch"] = true
	}),
	["arrival"] = v45,
	["rise"] = v45,
	["dead"] = table.freeze({
		["fight"] = false,
		["compass"] = false,
		["top"] = false,
		["feed"] = false,
		["settings"] = true,
		["view"] = false,
		["watch"] = false
	}),
	["victor"] = v45
}
local v47 = {
	["compass"] = v3,
	["portrait"] = v4,
	["clock"] = v5,
	["alive"] = v6,
	["kills"] = v7,
	["killBanner"] = v8,
	["bonusWords"] = v9,
	["numbers"] = v10,
	["mate"] = v11,
	["mateTag"] = v12,
	["top"] = v15,
	["layout"] = v16,
	["feed"] = v17,
	["health"] = v18,
	["armour"] = v20,
	["status"] = v21,
	["chipBeat"] = v19,
	["buffs"] = v22,
	["itemName"] = v23,
	["crosshair"] = v24,
	["topbar"] = v13,
	["lobbyKey"] = v14,
	["marker"] = v25,
	["vignette"] = v26,
	["attack"] = v27,
	["sprint"] = v28,
	["slide"] = v30,
	["throw"] = v29,
	["truce"] = v31,
	["prone"] = v33,
	["zipHint"] = v34,
	["stealth"] = v35,
	["notices"] = v36,
	["watch"] = v37,
	["corner"] = v38,
	["prompt"] = v39,
	["show"] = table.freeze({
		["phases"] = table.freeze({
			["launch"] = true,
			["live"] = true,
			["countdown"] = true,
			["deathmatch"] = true
		}),
		["screens"] = table.freeze(v46)
	}),
	["chat"] = table.freeze({
		["vertical"] = "Center",
		["horizontal"] = "Left"
	}),
	["settingsPanel"] = v40,
	["icon"] = v41,
	["hotbar"] = v42,
	["bag"] = v43,
	["strip"] = v44,
	["inventory"] = table.freeze({
		["backdrop"] = v2.ConstructInk,
		["backdropAlpha"] = 0.55,
		["alpha"] = 0,
		["width"] = 780,
		["inset"] = 24,
		["header"] = 56,
		["headerCompact"] = 48,
		["pad"] = 20,
		["padCompact"] = 12,
		["top"] = 16,
		["topCompact"] = 4,
		["title"] = "INVENTORY",
		["titleSize"] = 28,
		["titleW"] = 170,
		["hint"] = "DRAG TO MOVE \194\183 DRAG OUT TO DROP",
		["hintSize"] = 14,
		["hintMin"] = 220,
		["closeFace"] = 40,
		["capGap"] = 10,
		["figure"] = table.freeze({
			["w"] = 280,
			["wCompact"] = 220,
			["wSmall"] = 180,
			["h"] = 330,
			["keepSlot"] = 64,
			["alpha"] = 0,
			["margin"] = 1.12,
			["headRoom"] = 8,
			["shareSize"] = 16,
			["shareH"] = 24,
			["noneText"] = "NO BODY",
			["classH"] = 26,
			["classSize"] = 15,
			["emblem"] = 18,
			["classText"] = "{NAME} \194\183 LV {N}"
		}),
		["label"] = table.freeze({
			["h"] = 20,
			["hCompact"] = 18,
			["size"] = 14,
			["gap"] = 18,
			["gapCompact"] = 10
		}),
		["words"] = table.freeze({
			["worn"] = "WORN",
			["hotbar"] = "HOTBAR",
			["ammo"] = "AMMO",
			["share"] = "ARMOUR"
		}),
		["worn"] = table.freeze({
			["slot"] = 80,
			["gap"] = 6
		}),
		["slots"] = table.freeze({
			["pc"] = 68,
			["touch"] = 72,
			["min"] = 56,
			["gap"] = 6
		}),
		["wornGap"] = 16,
		["ammo"] = table.freeze({
			["w"] = 80,
			["h"] = 32,
			["wTouch"] = 88,
			["hTouch"] = 56,
			["gap"] = 6,
			["max"] = 5,
			["glyph"] = 18,
			["textSize"] = 16
		}),
		["infoGap"] = 16,
		["info"] = table.freeze({
			["nameSize"] = 20,
			["tierSize"] = 14,
			["statSize"] = 14,
			["gap"] = 12,
			["empty"] = "PICK AN ITEM TO DROP IT"
		}),
		["drop"] = table.freeze({
			["w"] = 172,
			["h"] = 56,
			["wTouch"] = 160,
			["hTouch"] = 64,
			["key"] = "Q",
			["cap"] = nil,
			["text"] = "DROP",
			["unwear"] = "TAKE OFF",
			["frozen"] = "NOT YET",
			["cap"] = table.freeze({
				["w"] = 22,
				["h"] = 18
			})
		}),
		["refuse"] = table.freeze({
			["text"] = "NOT ARMOUR",
			["color"] = nil,
			["seconds"] = 1.6,
			["stroke"] = 3,
			["color"] = v2.Hostile
		}),
		["picked"] = v2.Ember,
		["cursor"] = v2.Bone,
		["pickedStroke"] = 3,
		["cursorStroke"] = 2,
		["dragOutDrops"] = true,
		["holdDropS"] = 0.45,
		["swayDeg"] = 28,
		["swayS"] = 9,
		["fov"] = 28,
		["turnDrag"] = 0.012,
		["turnStick"] = 2.6,
		["stickDead"] = 0.25,
		["recopyS"] = 0.3,
		["ambient"] = "#AAA69E",
		["light"] = "#FFF6E8",
		["lightDirection"] = table.freeze({ -0.5, -1, -0.6 }),
		["holds"] = table.freeze({
			["Sword"] = table.freeze({
				["hand"] = "Right",
				["out"] = 10,
				["forward"] = 40,
				["tilt"] = 10,
				["lean"] = 0,
				["scale"] = 1.1,
				["front"] = 0.35
			}),
			["Dagger"] = table.freeze({
				["hand"] = "Right",
				["out"] = 10,
				["forward"] = 45,
				["tilt"] = 10,
				["lean"] = 0,
				["scale"] = 1.2,
				["front"] = 0.35
			}),
			["Spear"] = table.freeze({
				["hand"] = "Right",
				["out"] = 8,
				["forward"] = 30,
				["tilt"] = 6,
				["lean"] = 0,
				["scale"] = 1,
				["front"] = 0.3
			}),
			["Bow"] = table.freeze({
				["hand"] = "Left",
				["out"] = 10,
				["forward"] = 30,
				["tilt"] = 4,
				["lean"] = 0,
				["scale"] = 1,
				["front"] = 0.3
			}),
			["Blowgun"] = table.freeze({
				["hand"] = "Right",
				["out"] = 10,
				["forward"] = 35,
				["tilt"] = 10,
				["lean"] = 0,
				["scale"] = 1.05,
				["front"] = 0.3
			}),
			["Eat"] = table.freeze({
				["hand"] = "Right",
				["out"] = 10,
				["forward"] = 45,
				["tilt"] = 10,
				["lean"] = 0,
				["scale"] = 1.2,
				["front"] = 0.35
			}),
			["Trap"] = table.freeze({
				["hand"] = "Right",
				["out"] = 10,
				["forward"] = 40,
				["tilt"] = 10,
				["lean"] = 0,
				["scale"] = 1,
				["front"] = 0.35
			}),
			["Bush"] = table.freeze({
				["hand"] = "Right",
				["out"] = 10,
				["forward"] = 40,
				["tilt"] = 10,
				["lean"] = 0,
				["scale"] = 1,
				["front"] = 0.35
			})
		})
	}),
	["flash"] = table.freeze({
		["seconds"] = 0.35,
		["peak"] = 1.08,
		["upShare"] = 0.35,
		["fillFrom"] = 0.2,
		["ringFrom"] = 0,
		["ring"] = 3,
		["iconFrom"] = 0.55,
		["iconShare"] = 0.7,
		["max"] = 10
	})
}
return table.freeze(v47)