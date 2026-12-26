local v1 = {
	["land"] = nil,
	["pop"] = 0.1,
	["hold"] = nil,
	["halo"] = nil,
	["rays"] = nil,
	["flash"] = nil,
	["grand"] = nil,
	["sparks"] = nil,
	["plus"] = nil,
	["bar"] = nil,
	["level"] = nil,
	["unlock"] = nil,
	["shine"] = nil,
	["stamp"] = nil,
	["land"] = {
		["arc"] = 70,
		["turn"] = -16,
		["from"] = 0.3,
		["over"] = 1.14,
		["springHz"] = 4.6,
		["damp"] = 16,
		["shake"] = 6,
		["shakeS"] = 0.2,
		["shakeHz"] = 26
	},
	["hold"] = {
		["wobble"] = nil,
		["wobbleHz"] = 7,
		["rise"] = 12,
		["breathe"] = 0.05,
		["wobble"] = {
			["EPIC"] = 2,
			["LEGENDARY"] = 3,
			["LIMITED"] = 3
		}
	},
	["halo"] = {
		["discs"] = 4,
		["size"] = 1.75,
		["alpha"] = 0.82,
		["strength"] = nil,
		["pulse"] = 0.08,
		["pulseHz"] = 0.7,
		["light"] = 1,
		["strength"] = {
			["COMMON"] = 0.45,
			["RARE"] = 0.7,
			["EPIC"] = 0.85,
			["LEGENDARY"] = 1,
			["LIMITED"] = 1
		}
	},
	["rays"] = {
		["count"] = nil,
		["w"] = 0.2,
		["reach"] = 1.3,
		["alpha"] = 0.55,
		["strength"] = nil,
		["spin"] = 12,
		["holdSpin"] = 40,
		["fadeS"] = 0.25,
		["holdReach"] = nil,
		["count"] = {
			["COMMON"] = 6,
			["RARE"] = 8,
			["EPIC"] = 10,
			["LEGENDARY"] = 12,
			["LIMITED"] = 12
		},
		["strength"] = {
			["COMMON"] = 0.35,
			["RARE"] = 0.7,
			["EPIC"] = 0.85,
			["LEGENDARY"] = 1,
			["LIMITED"] = 1
		},
		["holdReach"] = { 0.9, 1.6 }
	},
	["flash"] = {
		["card"] = nil,
		["cardS"] = 0.24,
		["stage"] = nil,
		["stageS"] = 0.4,
		["card"] = {
			["COMMON"] = 0.55,
			["RARE"] = 0.7,
			["EPIC"] = 0.85,
			["LEGENDARY"] = 1,
			["LIMITED"] = 1
		},
		["stage"] = {
			["EPIC"] = 0.25,
			["LEGENDARY"] = 0.85,
			["LIMITED"] = 0.85
		}
	}
}
local v2 = {
	["darkS"] = 0.25,
	["dark"] = 0.55,
	["shimmer"] = nil,
	["shimmer"] = {
		["n"] = 10,
		["riseS"] = 0.9,
		["spread"] = 0.75,
		["size"] = nil,
		["climb"] = 1.25,
		["size"] = { 6, 12 }
	}
}
v1.grand = v2
v1.sparks = {
	["pool"] = 22,
	["n"] = nil,
	["size"] = nil,
	["reach"] = nil,
	["fall"] = 40,
	["s"] = 0.75,
	["n"] = {
		["flip"] = 12,
		["level"] = 12,
		["max"] = 16,
		["unlock"] = 22
	},
	["size"] = { 7, 15 },
	["reach"] = { 0.45, 1.05 }
}
v1.plus = {
	["size"] = 46,
	["min"] = 28,
	["popS"] = 0.14,
	["holdS"] = 0.12,
	["flyS"] = 0.3,
	["to"] = 0.45
}
v1.bar = {
	["rate"] = 14,
	["arrowPulse"] = 0.18,
	["arrowHz"] = 2.2
}
v1.level = {
	["lift"] = 0.05,
	["grow"] = 0.09,
	["inS"] = 0.16,
	["outS"] = 0.3,
	["shineS"] = 0.5,
	["shake"] = 5
}
v1.unlock = {
	["dark"] = 0.6,
	["darkS"] = 0.2,
	["outS"] = 0.35,
	["spinS"] = 0.3,
	["turns"] = 1,
	["grow"] = 0.18,
	["rest"] = 0.06,
	["stage"] = 0.6,
	["shake"] = 8,
	["shakeS"] = 0.3,
	["shakeHz"] = 24,
	["shineAt"] = 0.12,
	["shineS"] = 0.5,
	["boost"] = 1.3,
	["lift"] = 0.04
}
v1.shine = {
	["w"] = 0.22,
	["rotation"] = 22,
	["alpha"] = 0.35
}
v1.stamp = {
	["from"] = 2.2,
	["under"] = 0.9,
	["shadow"] = 5
}
return v1