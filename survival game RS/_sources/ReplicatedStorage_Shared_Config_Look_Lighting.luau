local v1 = {
	["clear"] = {
		["dim"] = 1,
		["saturation"] = 0,
		["cloudCover"] = 0,
		["cloudDarken"] = 0,
		["tint"] = "#FFFFFF",
		["tintAmount"] = 0
	},
	["rain"] = {
		["dim"] = 0.62,
		["saturation"] = -0.12,
		["cloudCover"] = 0.92,
		["cloudDarken"] = 0.45,
		["tint"] = "#8E99A4",
		["tintAmount"] = 0.35,
		["densityAdd"] = 0.1,
		["hazeAdd"] = 0.5,
		["glare"] = 0,
		["cloudDensityAdd"] = 0.3,
		["specularAdd"] = 0.25
	},
	["snow"] = {
		["dim"] = 0.78,
		["saturation"] = -0.1,
		["cloudCover"] = 0.95,
		["cloudDarken"] = 0.12,
		["tint"] = "#DDE6F0",
		["tintAmount"] = 0.45,
		["densityAdd"] = 0.18,
		["hazeAdd"] = 0.8,
		["glare"] = 0,
		["cloudDensityAdd"] = 0.25,
		["specularAdd"] = 0
	},
	["overcast"] = {
		["dim"] = 0.6,
		["saturation"] = -0.08,
		["cloudCover"] = 0.85,
		["cloudDarken"] = 0.25,
		["tint"] = "#A8B0B8",
		["tintAmount"] = 0.2
	},
	["fog"] = {
		["dim"] = 0.55,
		["saturation"] = -0.12,
		["cloudCover"] = 0.7,
		["cloudDarken"] = 0.15,
		["tint"] = "#B8C2C8",
		["tintAmount"] = 0.5
	}
}
for _, v2 in v1 do
	table.freeze(v2)
end
local v3 = {
	["High"] = {
		["bloom"] = true,
		["sunRays"] = true
	},
	["Mid"] = {
		["bloom"] = true,
		["sunRays"] = true
	},
	["Low"] = {
		["bloom"] = true,
		["sunRays"] = false
	},
	["Potato"] = {
		["bloom"] = false,
		["sunRays"] = false
	}
}
for _, v4 in v3 do
	table.freeze(v4)
end
local v5 = table.freeze({
	["sunRays"] = false
})
local v6 = table.freeze({
	["meshMinStuds"] = 1.2
})
local v7 = table.freeze
local v8 = {
	["project"] = nil,
	["instances"] = nil,
	["atmosphere"] = nil,
	["bloom"] = nil,
	["sunRays"] = nil,
	["blur"] = nil,
	["sky"] = nil,
	["clouds"] = nil,
	["zoneBlend"] = nil,
	["weather"] = nil,
	["lightBudget"] = nil,
	["passes"] = nil,
	["phonePasses"] = nil,
	["phoneShadows"] = nil,
	["pitWarm"] = nil,
	["updateBudgetMs"] = 0.1,
	["project"] = table.freeze({
		["Technology"] = "Future",
		["GlobalShadows"] = true,
		["ShadowSoftness"] = 0.35,
		["EnvironmentDiffuseScale"] = 1,
		["EnvironmentSpecularScale"] = 0.6,
		["GeographicLatitude"] = 38,
		["ExposureCompensation"] = 0
	}),
	["instances"] = table.freeze({
		["atmosphere"] = "Atmosphere",
		["grade"] = "LookGrade",
		["bloom"] = "LookBloom",
		["sunRays"] = "LookSunRays",
		["blur"] = "LookBlur",
		["sky"] = "LookSky"
	}),
	["atmosphere"] = table.freeze({
		["offset"] = 0.25,
		["maxDensity"] = 0.7,
		["matchAdd"] = 0.15,
		["hazeAdd"] = 0.6,
		["grey"] = nil,
		["grey"] = table.freeze({
			["color"] = "#D2D8DC",
			["amount"] = 0.25
		})
	}),
	["bloom"] = table.freeze({
		["intensity"] = 0.4,
		["size"] = 24,
		["threshold"] = 1.7
	}),
	["sunRays"] = table.freeze({
		["intensity"] = 0.05,
		["spread"] = 0.55
	}),
	["blur"] = table.freeze({
		["size"] = 0,
		["menuSize"] = 12,
		["tweenS"] = 0.25
	}),
	["sky"] = table.freeze({
		["sunAngularSize"] = 14,
		["moonAngularSize"] = 9,
		["starCount"] = 3000,
		["celestialBodiesShown"] = true
	}),
	["clouds"] = table.freeze({
		["density"] = 0.5,
		["dark"] = "#5A6070"
	}),
	["zoneBlend"] = table.freeze({
		["sampleEveryS"] = 0.5,
		["easeS"] = 4,
		["nightColorWeight"] = 0.35,
		["moveStuds"] = 2
	}),
	["weather"] = table.freeze({
		["easeS"] = 30,
		["kinds"] = nil,
		["fallback"] = "clear",
		["kinds"] = table.freeze(v1)
	}),
	["lightBudget"] = table.freeze({
		["tag"] = "ShadowLight",
		["maxShadowed"] = 6,
		["refreshS"] = 0.5,
		["byQuality"] = nil,
		["maxDistance"] = 140,
		["hysteresis"] = 10,
		["byQuality"] = table.freeze({
			["Auto"] = 6,
			["Low"] = 0,
			["Mid"] = 6,
			["High"] = 6,
			["Potato"] = 0
		})
	}),
	["passes"] = table.freeze(v3),
	["phonePasses"] = v5,
	["phoneShadows"] = v6,
	["pitWarm"] = table.freeze({
		["override"] = "pitWarm",
		["alongStuds"] = 74
	})
}
return v7(v8)