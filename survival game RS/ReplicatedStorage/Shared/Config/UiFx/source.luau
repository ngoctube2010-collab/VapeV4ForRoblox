local v1 = table.freeze
local v2 = {
	["share"] = table.freeze({
		["High"] = 1,
		["Mid"] = 1,
		["Low"] = 0.5,
		["Potato"] = 0
	}),
	["shine"] = table.freeze({
		["band"] = 0.1,
		["peak"] = 0.45,
		["angle"] = 18,
		["seconds"] = 0.45
	})
}
local v3 = table.freeze
local v4 = {
	["cardHalf"] = 150,
	["flash"] = nil,
	["flashHoldS"] = 0.034,
	["flashS"] = 0.16,
	["core"] = nil,
	["glow"] = nil,
	["lines"] = nil,
	["rays"] = nil,
	["glints"] = nil,
	["flash"] = table.freeze({
		["RARE"] = 0.82,
		["EPIC"] = 0.74,
		["LEGENDARY"] = 0.6,
		["SECRET"] = 0.35
	}),
	["core"] = table.freeze({
		["texture"] = "flareRays",
		["size"] = 320,
		["from"] = 0.3,
		["peak"] = 1.15,
		["inS"] = 0.06,
		["outS"] = 0.18,
		["white"] = 0.55
	}),
	["glow"] = table.freeze({
		["texture"] = "glowSoft",
		["size"] = 820,
		["alpha"] = 0.5,
		["legendary"] = 0.36,
		["outS"] = 0.55,
		["white"] = 0.1
	}),
	["lines"] = table.freeze({
		["texture"] = "impactLines",
		["size"] = 600,
		["from"] = 0.5,
		["to"] = 1.45,
		["seconds"] = 0.3,
		["white"] = 0.4
	}),
	["rays"] = table.freeze({
		["texture"] = "rayShaft",
		["count"] = nil,
		["margin"] = 10,
		["length"] = nil,
		["width"] = nil,
		["alpha"] = nil,
		["jitterDeg"] = 9,
		["stagger"] = 0.012,
		["inS"] = 0.22,
		["outS"] = 0.3,
		["white"] = 0.25,
		["spinDeg"] = 25,
		["count"] = table.freeze({
			["RARE"] = 8,
			["EPIC"] = 10,
			["LEGENDARY"] = 12,
			["SECRET"] = 12
		}),
		["length"] = table.freeze({ 150, 250 }),
		["width"] = table.freeze({ 240, 400 }),
		["alpha"] = table.freeze({ 0.35, 0.6 })
	}),
	["glints"] = table.freeze({
		["texture"] = "glintStar",
		["count"] = nil,
		["size"] = nil,
		["reach"] = nil,
		["life"] = nil,
		["stagger"] = 0.02,
		["white"] = 0.6,
		["count"] = table.freeze({
			["RARE"] = 6,
			["EPIC"] = 8,
			["LEGENDARY"] = 10,
			["SECRET"] = 10
		}),
		["size"] = table.freeze({ 56, 96 }),
		["reach"] = table.freeze({ 110, 240 }),
		["life"] = table.freeze({ 0.55, 0.85 })
	})
}
v2.slam = v3(v4)
local v5 = table.freeze
local v6 = {
	["glow"] = nil,
	["lines"] = nil,
	["glints"] = nil,
	["shineAtS"] = 0.14,
	["shineS"] = 0.3,
	["exitDrop"] = 18,
	["glow"] = table.freeze({
		["texture"] = "glowSoft",
		["w"] = 620,
		["h"] = 300,
		["alpha"] = nil,
		["pop"] = 1.25,
		["popS"] = 0.22,
		["alpha"] = table.freeze({
			["UNCOMMON"] = 0.84,
			["RARE"] = 0.78,
			["EPIC"] = 0.72,
			["LEGENDARY"] = 0.66,
			["SECRET"] = 0.6
		})
	}),
	["lines"] = table.freeze({
		["texture"] = "impactLines",
		["size"] = 380,
		["from"] = 0.55,
		["to"] = 1.35,
		["seconds"] = 0.3,
		["slamTo"] = 1.8
	}),
	["glints"] = table.freeze({
		["texture"] = "glintStar",
		["count"] = 5,
		["size"] = nil,
		["life"] = nil,
		["stagger"] = 0.045,
		["size"] = table.freeze({ 56, 96 }),
		["life"] = table.freeze({ 0.4, 0.6 })
	})
}
v2.counter = v5(v6)
v2.killBanner = table.freeze({
	["flash"] = 0.4,
	["flashAt"] = 0.08,
	["flashS"] = 0.15,
	["face"] = nil,
	["title"] = nil,
	["name"] = nil,
	["line"] = nil,
	["coins"] = nil,
	["glint"] = nil,
	["shineAt"] = 0.26,
	["exitDrop"] = 16,
	["face"] = table.freeze({
		["at"] = 0.02,
		["from"] = 0.55,
		["s"] = 0.2
	}),
	["title"] = table.freeze({
		["at"] = 0.05,
		["slide"] = 18,
		["s"] = 0.18
	}),
	["name"] = table.freeze({
		["at"] = 0.08,
		["from"] = 1.3,
		["s"] = 0.2,
		["whiteS"] = 0.22
	}),
	["line"] = table.freeze({
		["at"] = 0.12,
		["rise"] = 8,
		["s"] = 0.2
	}),
	["coins"] = table.freeze({
		["at"] = 0.16,
		["from"] = 0.5,
		["s"] = 0.2,
		["rollS"] = 0.42,
		["land"] = 1.18
	}),
	["glint"] = table.freeze({
		["texture"] = "glintStar",
		["size"] = 60,
		["life"] = 0.4
	})
})
v2.numbers = table.freeze({
	["headPop"] = 1.55,
	["killPop"] = 1.8,
	["popS"] = 0.14,
	["whiteS"] = 0.14,
	["tiltDeg"] = 7,
	["exitScale"] = 0.55
})
local v7 = table.freeze
local v8 = {
	["stampPop"] = 1.12,
	["stampS"] = 0.12,
	["overshoot"] = 1.7,
	["echo"] = nil,
	["glints"] = nil,
	["ruleShineS"] = 0.55,
	["rise"] = 10,
	["lineStagger"] = 0.07,
	["echo"] = table.freeze({
		["alpha"] = 0.35,
		["to"] = 1.22,
		["s"] = 0.32
	}),
	["glints"] = table.freeze({
		["texture"] = "glintStar",
		["size"] = nil,
		["life"] = nil,
		["stagger"] = 0.05,
		["size"] = table.freeze({ 48, 84 }),
		["life"] = table.freeze({ 0.45, 0.7 })
	})
}
v2.victor = v7(v8)
v2.marker = table.freeze({
	["texture"] = "impactLines",
	["size"] = 5
})
return v1(v2)