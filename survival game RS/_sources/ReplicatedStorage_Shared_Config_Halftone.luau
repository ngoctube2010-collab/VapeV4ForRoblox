return table.freeze({
	["opacity"] = 0.35,
	["presets"] = nil,
	["tiers"] = nil,
	["surfaces"] = nil,
	["arenaKit"] = nil,
	["least"] = 0.9,
	["roundAt"] = 1,
	["minSide"] = 16,
	["fewest"] = 0.3,
	["settleS"] = 0.15,
	["keepRatio"] = 0.3,
	["keepAspect"] = 0.015,
	["presets"] = table.freeze({
		["Panel"] = {
			["direction"] = 90,
			["from"] = 0.3,
			["to"] = 1,
			["min"] = 0.07,
			["max"] = 0.46,
			["curve"] = 1.35,
			["pitch"] = 8,
			["budget"] = 150,
			["grid"] = "Square",
			["tint"] = "Line",
			["alpha"] = 0.15,
			["band"] = 72
		},
		["Accent"] = {
			["direction"] = 90,
			["from"] = 0.4,
			["to"] = 1,
			["min"] = 0.07,
			["max"] = 0.5,
			["curve"] = 1.4,
			["pitch"] = 8,
			["budget"] = 150,
			["grid"] = "Square",
			["tint"] = "Ember",
			["alpha"] = 0.6,
			["band"] = 96
		},
		["Key"] = {
			["direction"] = 90,
			["from"] = 0.32,
			["to"] = 1,
			["min"] = 0.08,
			["max"] = 0.62,
			["curve"] = 1.2,
			["pitch"] = 7,
			["budget"] = 120,
			["grid"] = "Square",
			["tint"] = "EmberDark",
			["alpha"] = 0
		},
		["Chip"] = {
			["direction"] = 90,
			["from"] = 0.45,
			["to"] = 1,
			["min"] = 0.08,
			["max"] = 0.5,
			["curve"] = 1.2,
			["pitch"] = 5,
			["budget"] = 40,
			["grid"] = "Square",
			["tint"] = "Line",
			["alpha"] = 0.1
		},
		["Plate"] = {
			["direction"] = 90,
			["from"] = 0.42,
			["to"] = 1,
			["min"] = 0.07,
			["max"] = 0.44,
			["curve"] = 1.3,
			["pitch"] = 6,
			["budget"] = 70,
			["grid"] = "Square",
			["tint"] = "Line",
			["alpha"] = 0.2
		},
		["Card"] = {
			["direction"] = 90,
			["from"] = 0.5,
			["to"] = 1,
			["min"] = 0.07,
			["max"] = 0.52,
			["curve"] = 1.3,
			["pitch"] = 8,
			["budget"] = 170,
			["grid"] = "Square",
			["tint"] = "Line",
			["alpha"] = 0.55,
			["band"] = 150
		},
		["Paper"] = {
			["direction"] = 35,
			["from"] = 0.5,
			["to"] = 1,
			["min"] = 0.06,
			["max"] = 0.42,
			["curve"] = 1.5,
			["pitch"] = 7,
			["budget"] = 200,
			["grid"] = "Offset",
			["tint"] = "ConstructInk",
			["alpha"] = 0.6
		},
		["Backdrop"] = {
			["direction"] = "Out",
			["from"] = 0.5,
			["to"] = 1.08,
			["min"] = 0.06,
			["max"] = 0.42,
			["curve"] = 1.6,
			["pitch"] = 20,
			["budget"] = 420,
			["grid"] = "Offset",
			["tint"] = "Line",
			["alpha"] = 0.15,
			["share"] = 0.4
		}
	}),
	["tiers"] = table.freeze({
		["High"] = {
			["cap"] = 2600,
			["arenaCap"] = 480,
			["budget"] = 1,
			["pitch"] = 1
		},
		["Mid"] = {
			["cap"] = 1800,
			["arenaCap"] = 360,
			["budget"] = 0.85,
			["pitch"] = 1.08
		},
		["Low"] = {
			["cap"] = 800,
			["arenaCap"] = 160,
			["budget"] = 0.55,
			["pitch"] = 1.3
		},
		["Potato"] = {
			["cap"] = 0,
			["arenaCap"] = 0,
			["budget"] = 0,
			["pitch"] = 1
		}
	}),
	["surfaces"] = table.freeze({
		["play"] = {
			["budget"] = 260,
			["pitch"] = 8
		},
		["settingsPanel"] = {
			["budget"] = 420,
			["pitch"] = 10
		},
		["classKeyFace"] = {
			["alpha"] = 0.72,
			["budget"] = 120
		},
		["classKeyStrip"] = {
			["alpha"] = 0.25,
			["budget"] = 60
		},
		["close"] = {
			["budget"] = 40
		},
		["selectedCard"] = {
			["budget"] = 260
		},
		["pickerPanel"] = {
			["budget"] = 380,
			["pitch"] = 9
		},
		["pickerCard"] = {
			["alpha"] = 0.62,
			["budget"] = 110
		},
		["revealCard"] = {
			["alpha"] = 0.6,
			["budget"] = 220
		},
		["chestTile"] = {
			["alpha"] = 0.7,
			["budget"] = 120
		},
		["oddsSheet"] = {
			["budget"] = 320,
			["pitch"] = 9
		},
		["backdrop"] = {
			["budget"] = 420
		},
		["hotbarSlot"] = {
			["alpha"] = 0.15,
			["budget"] = 40
		},
		["topPlate"] = {
			["budget"] = 44
		},
		["armour"] = {
			["budget"] = 12
		},
		["healthTrack"] = {
			["budget"] = 30,
			["pitch"] = 7
		},
		["partyPlus"] = {
			["budget"] = 40
		},
		["headshot"] = {
			["budget"] = 30
		},
		["chestsKey"] = {
			["budget"] = 50
		},
		["keyChip"] = {
			["budget"] = 16
		},
		["againKey"] = {
			["budget"] = 90
		},
		["track"] = {
			["alpha"] = 0.35
		}
	}),
	["arenaKit"] = table.freeze({
		["Panel"] = true
	})
})