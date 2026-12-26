local v1 = table.freeze
local v2 = {
	["item"] = "arbiter_mask",
	["phases"] = nil,
	["countdownSpareS"] = 12,
	["equipS"] = 0.3,
	["ascendS"] = 1.5,
	["flightS"] = 66,
	["descendS"] = 1.6,
	["graceS"] = 1,
	["spentS"] = 1.2,
	["altitude"] = 135,
	["minClear"] = 70,
	["climbRate"] = 28,
	["castAbove"] = 80,
	["glide"] = nil,
	["view"] = nil,
	["hp"] = 170,
	["radius"] = 5.5,
	["projectileMult"] = 1.5,
	["sight"] = nil,
	["lock"] = nil,
	["missiles"] = nil,
	["warning"] = nil,
	["steerHz"] = 20,
	["pips"] = nil,
	["overlay"] = nil,
	["brackets"] = nil,
	["look"] = nil,
	["lines"] = nil,
	["phases"] = table.freeze({ "live", "countdown" }),
	["glide"] = table.freeze({
		["speed"] = 34,
		["accel"] = 70,
		["brake"] = 45,
		["inset"] = 24
	}),
	["view"] = table.freeze({
		["pitchMin"] = -80,
		["pitchMax"] = -20,
		["startPitch"] = -58,
		["below"] = 3,
		["fov"] = 72
	}),
	["sight"] = table.freeze({
		["range"] = 520,
		["sightHz"] = 5
	}),
	["lock"] = table.freeze({
		["coneDeg"] = 30,
		["stickDeg"] = 6,
		["settleS"] = 0.4,
		["lostS"] = 0.6
	}),
	["missiles"] = table.freeze({
		["count"] = 21,
		["cadenceS"] = 1.5,
		["dropSpeed"] = 26,
		["igniteS"] = 0.25,
		["speed"] = 105,
		["accel"] = 160,
		["turnDeg"] = 62,
		["proximity"] = 2.6,
		["maxS"] = 6,
		["trackHz"] = 10,
		["blast"] = nil,
		["soundRange"] = 600,
		["blast"] = table.freeze({
			["centre"] = 62.5,
			["core"] = 1.5,
			["edge"] = 10,
			["radius"] = 10,
			["pushH"] = 42,
			["pushUp"] = 26
		})
	}),
	["warning"] = table.freeze({
		["beepFromHz"] = 2,
		["beepToHz"] = 9,
		["beepFarStuds"] = 200,
		["circleRadius"] = 4.5
	}),
	["pips"] = table.freeze({
		["panelW"] = 230,
		["pad"] = 10,
		["perRow"] = 21,
		["w"] = 7,
		["h"] = 14,
		["gapX"] = 3,
		["gapY"] = 4,
		["label"] = 24,
		["labelGap"] = 4
	}),
	["overlay"] = table.freeze({
		["edge"] = 24,
		["top"] = 70,
		["fire"] = nil,
		["fire"] = table.freeze({
			["size"] = 132,
			["right"] = 28,
			["bottom"] = 176,
			["ring"] = 4
		})
	}),
	["brackets"] = table.freeze({
		["gap"] = 8,
		["labelHalfW"] = 40,
		["labelH"] = 24,
		["clippedAlpha"] = 0.35
	}),
	["look"] = table.freeze({
		["scale"] = 2.6,
		["hull"] = "#ECEBE6",
		["trim"] = "#FF2D55",
		["beam"] = "#FF2D55",
		["cone"] = nil,
		["cone"] = table.freeze({
			["angle"] = 38,
			["brightness"] = 6,
			["range"] = 60,
			["transparency"] = 0.82
		})
	}),
	["lines"] = table.freeze({
		["chosen"] = "chosen",
		["ascend"] = "arbiter"
	})
}
return v1(v2)