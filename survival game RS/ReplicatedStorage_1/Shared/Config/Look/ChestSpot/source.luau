local v1 = {
	["range"] = 60,
	["ranges"] = nil,
	["reach"] = 10,
	["nearSlack"] = 1.5,
	["hysteresis"] = 6,
	["holdS"] = 1,
	["pickS"] = 0.25,
	["color"] = "#FFF0D2",
	["transparency"] = 0.5,
	["fadeInS"] = 0.35,
	["fadeOutS"] = 0.25,
	["sight"] = nil,
	["phases"] = nil,
	["tiers"] = nil,
	["ranges"] = table.freeze({
		["cache"] = 36
	}),
	["sight"] = table.freeze({
		["checks"] = 6,
		["graceS"] = 0.5,
		["need"] = 5,
		["inset"] = 0.7,
		["lip"] = nil,
		["seeThrough"] = 0.5,
		["passes"] = 4,
		["watchS"] = 0.1,
		["lip"] = table.freeze({
			["studs"] = 1,
			["height"] = 0.6
		})
	}),
	["phases"] = table.freeze({
		["live"] = true,
		["countdown"] = true
	}),
	["tiers"] = table.freeze({
		["High"] = true,
		["Mid"] = true,
		["Low"] = true,
		["Potato"] = true
	})
}
return table.freeze(v1)