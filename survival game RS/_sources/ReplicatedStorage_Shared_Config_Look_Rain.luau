local v1 = {
	["High"] = table.freeze({
		["grid"] = 3,
		["size"] = 16,
		["density"] = 75,
		["splits"] = 2,
		["far"] = true,
		["farShare"] = 0.15,
		["splash"] = true,
		["budget"] = 290,
		["rays"] = 8
	}),
	["Mid"] = table.freeze({
		["grid"] = 3,
		["size"] = 16,
		["density"] = 60,
		["splits"] = 1,
		["far"] = true,
		["farShare"] = 0.15,
		["splash"] = true,
		["budget"] = 235,
		["rays"] = 6
	}),
	["Low"] = table.freeze({
		["grid"] = 3,
		["size"] = 16,
		["density"] = 40,
		["splits"] = 1,
		["far"] = false,
		["farShare"] = 0,
		["splash"] = false,
		["budget"] = 140,
		["rays"] = 4
	}),
	["Potato"] = table.freeze({
		["grid"] = 1,
		["size"] = 32,
		["density"] = 40,
		["splits"] = 0,
		["far"] = false,
		["farShare"] = 0,
		["splash"] = false,
		["budget"] = 70,
		["rays"] = 2
	})
}
local v2 = {
	["High"] = 7,
	["Mid"] = 6,
	["Low"] = 4.5,
	["Potato"] = 4
}
local v3 = {}
for v4, v5 in v1 do
	local v6 = table.clone(v5)
	v6.density = v2[v4]
	local v7 = v5.budget * 0.6 + 0.5
	v6.budget = math.floor(v7)
	v6.splash = false
	v3[v4] = table.freeze(v6)
end
local v8 = {
	["default"] = table.freeze({
		["windYawDeg"] = 35,
		["rate"] = 1
	}),
	["hoarfell"] = table.freeze({
		["windYawDeg"] = 35,
		["rate"] = 1,
		["look"] = nil,
		["look"] = table.freeze({
			["tint"] = "#DDE6F0",
			["densityAdd"] = 0.2
		})
	})
}
local v9 = {
	["default"] = table.freeze({
		["windYawDeg"] = 35,
		["rate"] = 1
	}),
	["rootfall"] = table.freeze({
		["windYawDeg"] = 120,
		["rate"] = 1.25,
		["look"] = nil,
		["look"] = table.freeze({
			["tint"] = "#8A9C96",
			["densityAdd"] = 0.12
		})
	}),
	["dustwater"] = table.freeze({
		["windYawDeg"] = 260,
		["rate"] = 0.8,
		["color"] = "#CCC4B8",
		["look"] = nil,
		["look"] = table.freeze({
			["tint"] = "#A39A8E",
			["densityAdd"] = 0.08
		})
	})
}
local v10 = table.freeze
local v11 = {
	["mapAttribute"] = "MapId",
	["shelters"] = nil,
	["drops"] = nil,
	["splash"] = nil,
	["cells"] = nil,
	["tiers"] = nil,
	["wet"] = nil,
	["maps"] = nil,
	["budgetMs"] = nil,
	["snow"] = nil,
	["shelters"] = table.freeze({
		"Landmarks",
		"Climbs",
		"Cornucopia",
		"LaunchRing"
	}),
	["drops"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["color"] = "#C4D0DA",
		["size"] = 0.3,
		["squash"] = -1.2,
		["widthShare"] = 0.37,
		["transparency"] = nil,
		["speed"] = 80,
		["speedJitter"] = 2,
		["spreadDeg"] = 2,
		["slantDeg"] = 9,
		["lightEmission"] = 0.1,
		["lightInfluence"] = 0.8,
		["transparency"] = table.freeze({ 0.55, 0.6, 1 })
	}),
	["splash"] = table.freeze({
		["color"] = "#DDE6EC",
		["size"] = nil,
		["transparency"] = nil,
		["lifetime"] = nil,
		["speed"] = nil,
		["spreadDeg"] = 50,
		["gravity"] = -40,
		["density"] = 24,
		["size"] = table.freeze({ 0.18, 0.42 }),
		["transparency"] = table.freeze({ 0.4, 1 }),
		["lifetime"] = table.freeze({ 0.14, 0.22 }),
		["speed"] = table.freeze({ 3, 5 })
	}),
	["cells"] = table.freeze({
		["cell"] = 16,
		["snap"] = 8,
		["recentre"] = 5,
		["jump"] = 64,
		["lattice"] = 4,
		["farLattice"] = 8,
		["ring"] = 16,
		["skyY"] = 300,
		["topAbove"] = 20,
		["maxFall"] = 48,
		["minFall"] = 2,
		["mixStuds"] = 2,
		["groundStuds"] = 5,
		["narrowStuds"] = 3,
		["splashBelow"] = 14,
		["ttlS"] = 4,
		["cacheRadius"] = 72,
		["frameBudgetMs"] = 0.05,
		["recentreFrames"] = 2,
		["minRate"] = 0.5
	}),
	["tiers"] = table.freeze(v1),
	["wet"] = table.freeze({
		["value"] = 0.84,
		["saturation"] = 1.06,
		["materials"] = nil,
		["water"] = nil,
		["materials"] = table.freeze({
			"Grass",
			"LeafyGrass",
			"Ground",
			"Mud",
			"Sand",
			"Sandstone",
			"Rock",
			"Slate",
			"Limestone",
			"Cobblestone",
			"Brick",
			"Pavement",
			"Concrete",
			"Asphalt",
			"WoodPlanks"
		}),
		["water"] = table.freeze({
			["waveSize"] = 0.2,
			["waveSpeed"] = 12
		})
	}),
	["maps"] = table.freeze(v9),
	["budgetMs"] = table.freeze({
		["mean"] = 0.02,
		["worst"] = 0.08
	})
}
local v12 = table.freeze
local v13 = {
	["drops"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/SquareParticle.png",
		["color"] = "#F4F8FC",
		["size"] = 0.2,
		["squash"] = 0,
		["widthShare"] = 1,
		["transparency"] = nil,
		["speed"] = 7.5,
		["speedJitter"] = 0.6,
		["spreadDeg"] = 14,
		["slantDeg"] = 30,
		["lightEmission"] = 0.25,
		["lightInfluence"] = 0.7,
		["facing"] = true,
		["rotSpeed"] = 90,
		["transparency"] = table.freeze({ 0.1, 0.25, 1 })
	}),
	["tiers"] = table.freeze(v3),
	["maps"] = table.freeze(v8)
}
v11.snow = v12(v13)
return v10(v11)