local v1 = {
	["tiers"] = nil,
	["pickS"] = 0.25,
	["hysteresis"] = 4,
	["aura"] = nil,
	["hum"] = nil,
	["outline"] = nil,
	["tiers"] = table.freeze({
		["High"] = table.freeze({
			["pools"] = 12,
			["lights"] = 8,
			["motes"] = 8,
			["seams"] = 12,
			["auras"] = 6,
			["hums"] = 6,
			["outlines"] = 3
		}),
		["Mid"] = table.freeze({
			["pools"] = 10,
			["lights"] = 6,
			["motes"] = 6,
			["seams"] = 10,
			["auras"] = 3,
			["hums"] = 4,
			["outlines"] = 2
		}),
		["Low"] = table.freeze({
			["pools"] = 6,
			["lights"] = 3,
			["motes"] = 3,
			["seams"] = 6,
			["auras"] = 0,
			["hums"] = 3,
			["outlines"] = 2
		}),
		["Potato"] = table.freeze({
			["pools"] = 4,
			["lights"] = 0,
			["motes"] = 2,
			["seams"] = 4,
			["auras"] = 0,
			["hums"] = 2,
			["outlines"] = 1
		})
	})
}
local v2 = table.freeze
local v3 = {
	["colors"] = table.freeze({
		["standard"] = "#FFD58A",
		["landmark"] = "#FFD58A",
		["cornucopia"] = "#BFEFFF",
		["cache"] = "#4D9DE0",
		["vault"] = "#A86BE0",
		["supply"] = "#A86BE0"
	}),
	["pool"] = table.freeze({
		["scale"] = 1.8,
		["transparency"] = 0.3,
		["lightEmission"] = 0.45,
		["brightness"] = 1.4,
		["up"] = 0.06,
		["within"] = 60
	}),
	["light"] = table.freeze({
		["range"] = 7,
		["brightness"] = 0.7,
		["up"] = 0.4,
		["within"] = 70
	}),
	["motes"] = table.freeze({
		["within"] = 45,
		["rates"] = nil,
		["size"] = 0.6,
		["lifetime"] = nil,
		["speed"] = nil,
		["spread"] = 20,
		["rise"] = 0.8,
		["drag"] = 1.5,
		["lightEmission"] = 1,
		["brightness"] = 2.5,
		["lip"] = nil,
		["rates"] = table.freeze({
			["standard"] = 1.5,
			["landmark"] = 2,
			["cache"] = 2.5,
			["vault"] = 3,
			["supply"] = 4,
			["cornucopia"] = 2
		}),
		["lifetime"] = table.freeze({ 1.4, 2.2 }),
		["speed"] = table.freeze({ 0.2, 0.5 }),
		["lip"] = table.freeze({
			["inset"] = 0.2,
			["out"] = 0.05,
			["thick"] = 0.05,
			["depth"] = 0.1
		})
	})
}
local v4 = table.freeze
local v5 = {
	["colors"] = nil,
	["none"] = nil,
	["heat"] = nil,
	["kinds"] = nil,
	["margin"] = 0.1,
	["line"] = nil,
	["wash"] = nil,
	["pulse"] = nil,
	["kits"] = nil,
	["colors"] = table.freeze({
		["standard"] = "#FFA53D",
		["landmark"] = "#FF9A2E",
		["cache"] = "#4D9DE0",
		["vault"] = "#7340F0",
		["supply"] = "#FFB52E"
	}),
	["none"] = table.freeze({
		["cornucopia"] = true
	}),
	["heat"] = table.freeze({
		["standard"] = 0.75,
		["landmark"] = 0.9,
		["cache"] = 1,
		["vault"] = 1.1,
		["supply"] = 1.25
	}),
	["kinds"] = table.freeze({
		["standard"] = table.freeze({
			["h"] = 1.9,
			["x"] = 2.125,
			["z"] = 1.4
		}),
		["landmark"] = table.freeze({
			["h"] = 2.151,
			["x"] = 2.464,
			["z"] = 1.671
		}),
		["cache"] = table.freeze({
			["h"] = 2.085,
			["x"] = 2.38,
			["z"] = 1.59
		}),
		["vault"] = table.freeze({
			["h"] = 2.596,
			["x"] = 2.96,
			["z"] = 2.02
		}),
		["supply"] = table.freeze({
			["h"] = 2.85,
			["x"] = 3.2,
			["z"] = 2.16
		})
	}),
	["line"] = table.freeze({
		["thick"] = 0.07,
		["proud"] = 0.03,
		["back"] = 0.01,
		["transparency"] = 0,
		["fade"] = 0.4,
		["breathe"] = 0.4,
		["within"] = 45
	}),
	["wash"] = table.freeze({
		["off"] = 0.03,
		["down"] = 0.12,
		["up"] = 0.55,
		["transparency"] = 0.3,
		["brightness"] = 2.4,
		["breathe"] = 0.35,
		["segments"] = 8,
		["texture"] = "rbxasset://textures/gradient.png",
		["within"] = 25
	}),
	["pulse"] = table.freeze({
		["period"] = 2.8
	}),
	["kits"] = table.freeze({
		["StashFloorboard"] = table.freeze({
			["shape"] = "rim",
			["h"] = 0,
			["x"] = 2.17,
			["z"] = 1.475,
			["width"] = 0.07,
			["thick"] = 0.03,
			["up"] = 0.012
		}),
		["StashCrate"] = table.freeze({
			["shape"] = "box",
			["h"] = 2.25,
			["x"] = 2.32,
			["z"] = 1.66
		})
	})
}
v3.seam = v4(v5)
v1.aura = v2(v3)
v1.hum = table.freeze({
	["name"] = "ChestGlow",
	["range"] = 36,
	["near"] = 6,
	["fadeInS"] = 1.2,
	["fadeOutS"] = 0.8,
	["doneFadeS"] = 0.5,
	["pickS"] = 0.25,
	["idleS"] = 1,
	["idleMargin"] = 24,
	["holdS"] = 1,
	["hysteresis"] = 4
})
v1.outline = table.freeze({
	["max"] = 3,
	["pickS"] = 0.15,
	["color"] = "#F4F1E6",
	["transparency"] = 0.15,
	["fadeS"] = 0.12,
	["slack"] = 0.5,
	["modelMax"] = 9
})
return table.freeze(v1)