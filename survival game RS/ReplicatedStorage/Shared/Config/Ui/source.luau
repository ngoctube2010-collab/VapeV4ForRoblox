local v1 = table.freeze({
	["snap"] = nil,
	["slide"] = nil,
	["pop"] = nil,
	["fade"] = 0.25,
	["snap"] = table.freeze({
		["seconds"] = 0.12,
		["overshoot"] = 1.1
	}),
	["slide"] = table.freeze({
		["seconds"] = 0.16,
		["distance"] = 24
	}),
	["pop"] = table.freeze({
		["seconds"] = 0.09,
		["swell"] = 1.08
	})
})
local v2 = table.freeze
local v3 = {
	["refreshS"] = 0.25,
	["hotbar"] = nil,
	["feed"] = nil,
	["toasts"] = nil,
	["hotbar"] = table.freeze({
		["slots"] = 6,
		["slot"] = 64,
		["gap"] = 6,
		["touchSlot"] = 72,
		["touchGap"] = 8,
		["minSlot"] = 56,
		["bottom"] = 10,
		["doubleTapS"] = 0.3,
		["longPressS"] = 0.45,
		["menuS"] = 3,
		["chip"] = nil,
		["tapSelectedHolsters"] = true,
		["chip"] = table.freeze({
			["w"] = 52,
			["h"] = 24,
			["target"] = 56
		})
	}),
	["feed"] = table.freeze({
		["max"] = 2,
		["holdS"] = 5,
		["rowHeight"] = 18,
		["width"] = 400
	}),
	["toasts"] = table.freeze({
		["max"] = 2,
		["holdS"] = 3,
		["width"] = 420,
		["minWidth"] = 180,
		["fitSlack"] = 6,
		["height"] = 52,
		["gap"] = 6,
		["top"] = 4,
		["clearAbove"] = 24
	})
}
local v4 = v2(v3)
local v5 = table.freeze({
	["size"] = 64,
	["rarityBar"] = 3
})
local v6 = table.freeze({
	["delayS"] = 0.35,
	["longPressS"] = 0.45,
	["maxWidth"] = 260,
	["itemStats"] = 3,
	["sourceChars"] = 40,
	["restText"] = 12,
	["gap"] = 8,
	["edge"] = 6,
	["touchSlopPx"] = 10
})
local v7 = table.freeze({
	["click"] = "UiClick",
	["hover"] = "UiHover",
	["open"] = "UiOpen",
	["close"] = "UiClose",
	["denied"] = "UiDenied",
	["notice"] = "Notice",
	["hitBody"] = "HitMarker",
	["hitHead"] = "HeadshotDing",
	["hitKill"] = "KillConfirm",
	["death"] = "Death"
})
local function v14(p8, p9, p10, p11, p12, p13) -- name: at
	return {
		["anchor"] = p8,
		["center"] = { p9, p10 },
		["size"] = { p11, p12 or p11 },
		["drawn"] = p13
	}
end
local function v17(p15, p16) -- name: big
	return {
		["anchor"] = "BottomRight",
		["center"] = nil,
		["size"] = nil,
		["primary"] = true,
		["look"] = true,
		["center"] = { p15, p16 },
		["size"] = { 120, 120 }
	}
end
local function v20(p18, p19) -- name: word
	return {
		["anchor"] = "BottomRight",
		["center"] = nil,
		["size"] = nil,
		["word"] = true,
		["center"] = { p18, p19 },
		["size"] = { 112, 64 }
	}
end
local v21 = {
	["PRIMARY"] = v17(-64, -162),
	["INTERACT"] = v20(-196, -166),
	["VIEW"] = v14("TopRight", -100, 30, 56, 56, 44),
	["SETTINGS"] = v14("TopRight", -36, 30, 56, 56, 44),
	["CLOSE"] = v14("TopRight", -36, 30, 56, 56, 44)
}
for _, v22 in v21 do
	table.freeze(v22.center)
	table.freeze(v22.size)
	table.freeze(v22)
end
local v23 = {
	["PRIMARY"] = v17(-262, -150),
	["INTERACT"] = v20(-406, -150)
}
for _, v24 in v23 do
	table.freeze(v24.center)
	table.freeze(v24.size)
	table.freeze(v24)
end
local v25 = table.freeze
local v26 = {
	["slopPx"] = 8,
	["largeAbove"] = 500,
	["jump"] = nil,
	["stick"] = nil,
	["pressScale"] = 0.9,
	["alpha"] = 0.35,
	["alphaHeld"] = 0.1,
	["iconShare"] = 0.56,
	["wordMax"] = 28,
	["wordMin"] = 12,
	["tapPx"] = 14,
	["tapS"] = 0.5,
	["jump"] = table.freeze({
		["small"] = table.freeze({
			["x"] = 95,
			["y"] = 90,
			["size"] = 70
		}),
		["large"] = table.freeze({
			["x"] = 170,
			["y"] = 210,
			["size"] = 120
		})
	}),
	["stick"] = table.freeze({
		["small"] = table.freeze({
			["w"] = 150,
			["h"] = 140
		}),
		["large"] = table.freeze({
			["w"] = 230,
			["h"] = 210
		})
	})
}
local v27 = v25(v26)
local v28 = table.freeze({
	["scale"] = nil,
	["ids"] = nil,
	["percent"] = nil,
	["target"] = 56,
	["grid"] = 12,
	["gridPull"] = 3,
	["defaultPull"] = 14,
	["gap"] = 6,
	["settleReach"] = 96,
	["noticeRows"] = 2,
	["maxChars"] = 200,
	["coordMax"] = 4000,
	["barTarget"] = 56,
	["barHeight"] = 96,
	["barWidth"] = 760,
	["barLeast"] = 380,
	["barRows"] = nil,
	["flashS"] = 0.3,
	["rowKeyWidth"] = 120,
	["lockLabel"] = nil,
	["names"] = nil,
	["glyphs"] = nil,
	["words"] = nil,
	["scale"] = table.freeze({
		["min"] = 0.8,
		["max"] = 1.3,
		["step"] = 0.05
	}),
	["ids"] = table.freeze({
		"attack",
		"slide",
		"sprint",
		"throw",
		"truce",
		"prone"
	}),
	["percent"] = table.freeze({
		["min"] = 60,
		["max"] = 160,
		["step"] = 5
	}),
	["barRows"] = table.freeze({ 0.5, 0.22, 0.78 }),
	["lockLabel"] = table.freeze({ 120, 26 }),
	["names"] = table.freeze({
		["attack"] = "ATTACK",
		["slide"] = "SLIDE",
		["sprint"] = "SPRINT",
		["throw"] = "THROW",
		["truce"] = "TRUCE",
		["prone"] = "PRONE",
		["JUMP"] = "THE JUMP",
		["STICK"] = "THE MOVE STICK",
		["TOP"] = "THE TOP ROW",
		["SETTINGS"] = "SETTINGS",
		["LOBBY"] = "LOBBY",
		["HOTBAR"] = "THE HOTBAR",
		["CROSSHAIR"] = "THE CROSSHAIR",
		["NOTICES"] = "THE NOTICES",
		["NOTICES_LEFT"] = "THE NOTICES",
		["BANNER"] = "THE KILL BANNER",
		["MATE"] = "YOUR PARTNER",
		["PLAY"] = "PLAY",
		["QUEUE"] = "THE QUEUE",
		["START"] = "START NOW",
		["CLASSES"] = "CLASSES"
	}),
	["glyphs"] = table.freeze({
		["attack"] = "SWORD",
		["slide"] = "SLIDE",
		["sprint"] = "RUN",
		["throw"] = "SPEAR",
		["truce"] = "TRUCE",
		["prone"] = "PERSON"
	}),
	["words"] = table.freeze({
		["row"] = "TOUCH BUTTONS",
		["rowKey"] = "EDIT",
		["title"] = "EDIT TOUCH BUTTONS",
		["hint"] = "DRAG TO MOVE \194\183 TAP TO SIZE",
		["locked"] = "LOCKED",
		["refused"] = "CANNOT COVER {name}",
		["size"] = "SIZE",
		["reset"] = "RESET",
		["resetAll"] = "RESET ALL",
		["cancel"] = "CANCEL",
		["save"] = "SAVE",
		["saved"] = "TOUCH BUTTONS SAVED",
		["failed"] = "NOT SAVED: TRY AGAIN",
		["capped"] = "MAX HERE"
	})
})
local v29 = {
	{
		["key"] = "view",
		["label"] = "VIEW",
		["kind"] = "Choice",
		["default"] = "FIRST",
		["choices"] = nil,
		["choices"] = { "FIRST", "THIRD" },
		["touchDefault"] = "THIRD"
	},
	{
		["key"] = "sensitivity",
		["label"] = "LOOK SENSITIVITY",
		["kind"] = "Number",
		["default"] = 1,
		["min"] = 0.2,
		["max"] = 3,
		["step"] = 0.05
	},
	{
		["key"] = "fov",
		["label"] = "FIELD OF VIEW",
		["kind"] = "Number",
		["default"] = 80,
		["min"] = 70,
		["max"] = 100,
		["step"] = 1
	},
	{
		["key"] = "touchScale",
		["label"] = "BUTTON SIZE",
		["kind"] = "Number",
		["default"] = 1,
		["min"] = nil,
		["max"] = nil,
		["step"] = nil,
		["min"] = v28.scale.min,
		["max"] = v28.scale.max,
		["step"] = v28.scale.step,
		["touch"] = true
	},
	{
		["key"] = "touchPhone",
		["label"] = "PHONE BUTTONS",
		["kind"] = "Layout",
		["default"] = "",
		["hidden"] = true
	},
	{
		["key"] = "touchTablet",
		["label"] = "TABLET BUTTONS",
		["kind"] = "Layout",
		["default"] = "",
		["hidden"] = true
	},
	{
		["key"] = "trajectory",
		["label"] = "TRAJECTORY LINE",
		["kind"] = "Toggle",
		["default"] = true
	},
	{
		["key"] = "master",
		["label"] = "MASTER VOLUME",
		["kind"] = "Number",
		["default"] = 0.8,
		["min"] = 0,
		["max"] = 1,
		["step"] = 0.05
	},
	{
		["key"] = "effects",
		["label"] = "EFFECTS VOLUME",
		["kind"] = "Number",
		["default"] = 1,
		["min"] = 0,
		["max"] = 1,
		["step"] = 0.05
	},
	{
		["key"] = "ambient",
		["label"] = "AMBIENT VOLUME",
		["kind"] = "Number",
		["default"] = 0.5,
		["min"] = 0,
		["max"] = 1,
		["step"] = 0.05
	},
	{
		["key"] = "interface",
		["label"] = "INTERFACE VOLUME",
		["kind"] = "Number",
		["default"] = 0.7,
		["min"] = 0,
		["max"] = 1,
		["step"] = 0.05
	},
	{
		["key"] = "music",
		["label"] = "MUSIC VOLUME",
		["kind"] = "Number",
		["default"] = 0.6,
		["min"] = 0,
		["max"] = 1,
		["step"] = 0.05
	},
	{
		["key"] = "musicOn",
		["label"] = "MUSIC",
		["kind"] = "Toggle",
		["default"] = true,
		["hidden"] = true
	},
	{
		["key"] = "quality",
		["label"] = "GRAPHICS",
		["kind"] = "Choice",
		["default"] = "Auto",
		["choices"] = nil,
		["choices"] = {
			"Auto",
			"Potato",
			"Low",
			"Mid",
			"High"
		}
	},
	{
		["key"] = "reducedMotion",
		["label"] = "REDUCED MOTION",
		["kind"] = "Toggle",
		["default"] = false
	}
}
for _, v30 in v29 do
	if v30.choices then
		table.freeze(v30.choices)
	end
	table.freeze(v30)
end
return table.freeze({
	["motion"] = v1,
	["hud"] = v4,
	["slot"] = v5,
	["tooltip"] = v6,
	["sounds"] = v7,
	["touch"] = table.freeze(v21),
	["touchLarge"] = table.freeze(v23),
	["touchFeel"] = v27,
	["touchEdit"] = v28,
	["settings"] = table.freeze(v29)
})