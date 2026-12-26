require("./Look/ChestFx")
local v1 = table.freeze
local v2 = {
	["range"] = 110,
	["seconds"] = 0.24,
	["peak"] = 1.1,
	["ease"] = 1.6,
	["spinDeg"] = 200,
	["swell"] = nil,
	["shrink"] = nil,
	["chestUp"] = 0.5,
	["first"] = nil,
	["vanishUp"] = 1.4,
	["max"] = 12,
	["lowShare"] = 0.5,
	["pool"] = nil,
	["pop"] = nil,
	["glow"] = nil,
	["take"] = nil,
	["tiers"] = nil,
	["swell"] = table.freeze({
		["to"] = 1.12,
		["at"] = 0.2
	}),
	["shrink"] = table.freeze({
		["from"] = 0.45,
		["to"] = 0.12
	}),
	["first"] = table.freeze({
		["ahead"] = 1.8,
		["down"] = 1.05,
		["scale"] = 0.7
	}),
	["pool"] = table.freeze({
		["perItem"] = 2,
		["keep"] = 16
	}),
	["pop"] = table.freeze({
		["sound"] = "LootPop",
		["shine"] = "LootShine",
		["shineFrom"] = "EPIC",
		["climb"] = 1,
		["climbMax"] = 6,
		["runGapS"] = 0.4,
		["spaceS"] = 0.075,
		["others"] = nil,
		["others"] = table.freeze({
			["volume"] = 0.3,
			["range"] = 24
		})
	})
}
local v3 = {
	["seconds"] = 0.45,
	["lights"] = 4,
	["rideS"] = 0.3,
	["sets"] = 2,
	["ringFrom"] = "RARE",
	["crispFrom"] = "RARE",
	["emission"] = 0.55,
	["core"] = nil,
	["ring"] = nil,
	["motes"] = nil,
	["crisp"] = "glintStar",
	["core"] = {
		["name"] = "Core",
		["tex"] = "glowSoft",
		["life"] = nil,
		["speed"] = nil,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["white"] = 0.45,
		["z"] = 2,
		["life"] = { 0.22, 0.22 },
		["speed"] = { 0, 0 },
		["size"] = {
			{ 0, 0.3 },
			{ 0.08, 1 },
			{ 1, 0.6 }
		},
		["alpha"] = {
			{ 0, 0.6 },
			{ 0.08, 0.35 },
			{ 0.45, 0.6 },
			{ 1, 1 }
		}
	},
	["ring"] = {
		["name"] = "Ring",
		["tex"] = "ringThin",
		["life"] = nil,
		["speed"] = nil,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["white"] = 0.3,
		["z"] = 2.2,
		["life"] = { 0.25, 0.25 },
		["speed"] = { 0, 0 },
		["size"] = {
			{ 0, 0.4 },
			{ 0.35, 1.05 },
			{ 1, 1.3 }
		},
		["alpha"] = {
			{ 0, 0.3 },
			{ 0.4, 0.5 },
			{ 1, 1 }
		}
	},
	["motes"] = {
		["name"] = "Glints",
		["tex"] = "glintSoft",
		["life"] = nil,
		["speed"] = nil,
		["spread"] = 180,
		["size"] = nil,
		["alpha"] = nil,
		["glow"] = true,
		["white"] = 0.7,
		["brightness"] = 2,
		["drag"] = 5,
		["accel"] = 2,
		["spin"] = 90,
		["z"] = 2.4,
		["life"] = { 0.25, 0.45 },
		["speed"] = { 6, 10 },
		["size"] = {
			{ 0, 0 },
			{ 0.15, 1 },
			{ 0.6, 0.7 },
			{ 1, 0 }
		},
		["alpha"] = {
			{ 0, 0.4 },
			{ 0.12, 0 },
			{ 0.6, 0.25 },
			{ 1, 1 }
		}
	}
}
v2.glow = table.freeze(v3)
local v4 = table.freeze
local v5 = {
	["seconds"] = 0.22,
	["minS"] = 0.09,
	["fullDistance"] = 260,
	["staggerS"] = 0.075,
	["max"] = 6,
	["ease"] = 1.7,
	["arc"] = 40,
	["swell"] = nil,
	["land"] = 0.5,
	["glow"] = nil,
	["holdS"] = 0.13,
	["closeS"] = 0.2,
	["press"] = nil,
	["glints"] = nil,
	["swell"] = table.freeze({
		["to"] = 1.14,
		["at"] = 0.25
	}),
	["glow"] = table.freeze({
		["size"] = 1.9,
		["alpha"] = 0.45,
		["white"] = 0.2
	}),
	["press"] = table.freeze({
		["scale"] = 0.94,
		["downS"] = 0.03,
		["upS"] = 0.14,
		["volume"] = 0.5
	}),
	["glints"] = table.freeze({
		["texture"] = "glintStar",
		["count"] = nil,
		["pool"] = 12,
		["reach"] = nil,
		["size"] = nil,
		["life"] = nil,
		["white"] = 0.45,
		["count"] = table.freeze({
			["RARE"] = 4,
			["EPIC"] = 5,
			["LEGENDARY"] = 6,
			["SECRET"] = 8
		}),
		["reach"] = table.freeze({ 12, 34 }),
		["size"] = table.freeze({ 22, 38 }),
		["life"] = table.freeze({ 0.28, 0.46 })
	})
}
v2.take = v4(v5)
v2.tiers = table.freeze({
	["COMMON"] = table.freeze({
		["semis"] = -2,
		["shine"] = 0,
		["light"] = 0,
		["lightRange"] = 0,
		["motes"] = 3,
		["size"] = 0.5,
		["glow"] = 2.8
	}),
	["UNCOMMON"] = table.freeze({
		["semis"] = 0,
		["shine"] = 0,
		["light"] = 0.8,
		["lightRange"] = 5,
		["motes"] = 4,
		["size"] = 0.56,
		["glow"] = 3.3
	}),
	["RARE"] = table.freeze({
		["semis"] = 2,
		["shine"] = 0,
		["light"] = 1.2,
		["lightRange"] = 6,
		["motes"] = 5,
		["size"] = 0.66,
		["glow"] = 3.8
	}),
	["EPIC"] = table.freeze({
		["semis"] = 4,
		["shine"] = 0,
		["light"] = 1.7,
		["lightRange"] = 7,
		["motes"] = 6,
		["size"] = 0.76,
		["glow"] = 4.4
	}),
	["LEGENDARY"] = table.freeze({
		["semis"] = 7,
		["shine"] = 3,
		["light"] = 2.3,
		["lightRange"] = 8,
		["motes"] = 8,
		["size"] = 0.88,
		["glow"] = 5
	}),
	["SECRET"] = table.freeze({
		["semis"] = 9,
		["shine"] = 5,
		["light"] = 2.9,
		["lightRange"] = 10,
		["motes"] = 10,
		["size"] = 1,
		["glow"] = 5.8
	})
})
return v1(v2)