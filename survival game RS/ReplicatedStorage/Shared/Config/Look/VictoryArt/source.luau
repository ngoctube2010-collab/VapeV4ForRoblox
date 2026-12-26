local v1 = table.freeze
local v2 = {
	["pillar"] = table.freeze({
		["segments"] = 60,
		["taper"] = 0.85,
		["brightness"] = 2,
		["textureLength"] = 3,
		["outer"] = nil,
		["inner"] = nil,
		["outer"] = table.freeze({
			["texture"] = "lightPillar",
			["speed"] = 0.5
		}),
		["inner"] = table.freeze({
			["texture"] = "lightPillar",
			["speed"] = 0.9
		})
	}),
	["ring"] = table.freeze({
		["texture"] = "ringSoft",
		["scale"] = 1.5,
		["lightEmission"] = 0.6,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["sizeKeys"] = {
			{ 0, 0 },
			{ 0.25, 0.44 },
			{ 0.5, 0.75 },
			{ 1, 1 }
		},
		["alphaKeys"] = {
			{ 0, 0.1 },
			{ 0.5, 0.3 },
			{ 1, 1 }
		}
	})
}
local v3 = table.freeze
local v4 = {
	["hot"] = 0.6,
	["sizeKeys"] = nil,
	["flash"] = nil,
	["ring"] = nil,
	["glints"] = nil,
	["sizeKeys"] = {
		{ 0, 0.25 },
		{ 0.1, 1 },
		{ 0.6, 0.7 },
		{ 1, 0 }
	},
	["flash"] = table.freeze({
		["texture"] = "flareBurst",
		["life"] = 0.18,
		["brightness"] = 2,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["sizeKeys"] = {
			{ 0, 6 },
			{ 0.25, 16 },
			{ 1, 12 }
		},
		["alphaKeys"] = {
			{ 0, 0 },
			{ 0.4, 0.2 },
			{ 1, 1 }
		}
	}),
	["ring"] = table.freeze({
		["texture"] = "ringSoft",
		["life"] = 0.35,
		["brightness"] = 1.5,
		["sizeKeys"] = nil,
		["alphaKeys"] = nil,
		["sizeKeys"] = {
			{ 0, 2 },
			{ 0.3, 14 },
			{ 1, 22 }
		},
		["alphaKeys"] = {
			{ 0, 0.3 },
			{ 0.4, 0.5 },
			{ 1, 1 }
		}
	}),
	["glints"] = table.freeze({
		["texture"] = "glintStar",
		["count"] = 14,
		["lifetime"] = nil,
		["speed"] = nil,
		["brightness"] = 2,
		["sizeKeys"] = nil,
		["lifetime"] = { 1.6, 2.2 },
		["speed"] = { 14, 34 },
		["sizeKeys"] = {
			{ 0, 0 },
			{ 0.4, 0 },
			{ 0.5, 5 },
			{ 0.6, 1.5 },
			{ 0.7, 5 },
			{ 1, 0 }
		}
	})
}
v2.fireworks = v3(v4)
return v1(v2)