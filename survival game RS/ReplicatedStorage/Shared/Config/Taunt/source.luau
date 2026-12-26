local v1 = require("./Palette")
local v2 = table.freeze
local v3 = {
	["attribute"] = "Taunt",
	["windowS"] = 6,
	["graceS"] = 1,
	["phases"] = nil,
	["rate"] = nil,
	["predictS"] = 1.5,
	["moveAbove"] = 0.1,
	["strayStuds"] = 2.5,
	["checkS"] = 0.25,
	["keys"] = nil,
	["caps"] = nil,
	["key"] = nil,
	["music"] = nil,
	["camera"] = nil,
	["phases"] = table.freeze({
		["live"] = true,
		["countdown"] = true,
		["deathmatch"] = true
	}),
	["rate"] = table.freeze({
		["n"] = 6,
		["perS"] = 1
	}),
	["keys"] = table.freeze({
		["keyboard"] = "B",
		["gamepad"] = "ButtonL2"
	}),
	["caps"] = table.freeze({
		["keyboard"] = "B",
		["gamepad"] = "LT"
	}),
	["key"] = table.freeze({
		["word"] = "TAUNT",
		["touch"] = nil,
		["pc"] = nil,
		["gap"] = 12,
		["wordSize"] = 18,
		["cap"] = nil,
		["bar"] = 3,
		["lit"] = nil,
		["fill"] = nil,
		["alpha"] = 0.15,
		["popIn"] = 1.12,
		["touch"] = table.freeze({
			["w"] = 132,
			["h"] = 56
		}),
		["pc"] = table.freeze({
			["w"] = 132,
			["h"] = 40
		}),
		["cap"] = table.freeze({
			["w"] = 28,
			["h"] = 22,
			["textSize"] = 14,
			["inset"] = 8
		}),
		["lit"] = v1.Ember,
		["fill"] = v1.Soot
	}),
	["music"] = table.freeze({
		["sound"] = "TauntSong",
		["startS"] = 0.146,
		["loopS"] = 8.1356,
		["driftFirst"] = 0.05,
		["drift"] = 0.14,
		["fadeOut"] = 0.25,
		["others"] = 0.8
	}),
	["camera"] = table.freeze({
		["distance"] = 8,
		["side"] = 2.5,
		["up"] = 1.6,
		["lookUp"] = 0.4,
		["radius"] = 0.5,
		["gap"] = 0.4,
		["blendIn"] = 0.25,
		["blendOut"] = 0.2
	})
}
return v2(v3)