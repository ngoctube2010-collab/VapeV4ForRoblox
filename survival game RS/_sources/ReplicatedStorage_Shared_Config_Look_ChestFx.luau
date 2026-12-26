local v1 = {
	{ 0, 0 },
	{ 0.15, 1 },
	{ 0.7, 0.75 },
	{ 1, 0 }
}
for _, v2 in v1 do
	table.freeze(v2)
end
local v3 = table.freeze(v1)
local v4 = {
	{ 0, 1 },
	{ 0.12, 0.05 },
	{ 0.6, 0.3 },
	{ 1, 1 }
}
for _, v5 in v4 do
	table.freeze(v5)
end
local v6 = table.freeze(v4)
local v7 = table.freeze
local v8 = {
	{ 0, 1 },
	{ 0.3, 0.98 },
	{ 0.45, 0.62 },
	{ 0.6, 0.33 },
	{ 0.8, 0.05 },
	{ 1, 0 }
}
local v9 = {
	["fan"] = 8,
	["segments"] = 6,
	["falloff"] = nil
}
local v10 = {}
for _, v11 in v8 do
	table.freeze(v11)
end
v9.falloff = table.freeze(v8)
v10.pool = v7(v9)
local v12 = table.freeze
local v13 = {
	["scale"] = table.freeze({
		["span"] = 4.25,
		["min"] = 0.8,
		["max"] = 1.6
	}),
	["motes"] = table.freeze({
		["soft"] = "glintSoft",
		["crisp"] = "glintStar",
		["crispKinds"] = nil,
		["size"] = nil,
		["alpha"] = nil,
		["spin"] = 70,
		["crispKinds"] = table.freeze({
			["cache"] = true,
			["vault"] = true,
			["supply"] = true,
			["cornucopia"] = true
		}),
		["size"] = v3,
		["alpha"] = v6
	}),
	["rich"] = table.freeze({
		["within"] = 60,
		["max"] = nil,
		["rayRates"] = nil,
		["max"] = table.freeze({
			["High"] = 4,
			["Mid"] = 3,
			["Low"] = 1,
			["Potato"] = 0
		}),
		["rayRates"] = table.freeze({
			["cache"] = 0.6,
			["vault"] = 1.1,
			["supply"] = 1.4,
			["cornucopia"] = 0.9
		})
	})
}
local v14 = {
	["name"] = "HaloRays",
	["tex"] = "rayShaft",
	["life"] = nil,
	["speed"] = nil,
	["spread"] = 0,
	["size"] = nil,
	["alpha"] = nil,
	["glow"] = true,
	["brightness"] = 1.1,
	["white"] = 0.25,
	["orient"] = "FacingCameraWorldUp",
	["rot"] = nil,
	["spin"] = 5,
	["life"] = { 1.8, 2.6 },
	["speed"] = { 0.15, 0.4 },
	["size"] = {
		{ 0, 2.2 },
		{ 0.35, 4.4 },
		{ 1, 5 }
	},
	["alpha"] = {
		{ 0, 1 },
		{ 0.25, 0.45 },
		{ 0.7, 0.55 },
		{ 1, 1 }
	},
	["rot"] = { 148, 212 }
}
local v15 = v14.size
for _, v16 in v15 do
	table.freeze(v16)
end
v14.size = table.freeze(v15)
local v17 = v14.alpha
for _, v18 in v17 do
	table.freeze(v18)
end
v14.alpha = table.freeze(v17)
v13.rays = table.freeze(v14)
v10.chest = v12(v13)
local v19 = table.freeze
local v20 = table.freeze
local v21 = {
	{ 0, 1 },
	{ 0.03, 0.1 },
	{ 0.7, 0.15 },
	{ 1, 0.6 }
}
local v22 = {
	["name"] = "Core",
	["tex"] = "speedLine",
	["width"] = 12,
	["emission"] = 0.7,
	["brightness"] = 2,
	["speed"] = 0,
	["alpha"] = nil
}
local v23 = {
	["sink"] = 1,
	["far"] = 60,
	["segments"] = 10,
	["taper"] = 0.85,
	["white"] = 0.35,
	["hueAt"] = 0.3,
	["core"] = nil,
	["streaks"] = nil
}
for _, v24 in v21 do
	table.freeze(v24)
end
v22.alpha = table.freeze(v21)
v23.core = v20(v22)
local v25 = table.freeze
local v26 = {
	{ 0, 1 },
	{ 0.03, 0.2 },
	{ 0.7, 0.3 },
	{ 1, 0.75 }
}
local v27 = {
	["name"] = "Streaks",
	["tex"] = "lightPillar",
	["width"] = 4.5,
	["emission"] = 0.5,
	["brightness"] = 2,
	["speed"] = 0.8,
	["alpha"] = nil
}
for _, v28 in v26 do
	table.freeze(v28)
end
v27.alpha = table.freeze(v26)
v23.streaks = v25(v27)
v10.beacon = v19(v23)
local v29 = table.freeze
local v30 = {}
local v31 = table.freeze
local v32 = {
	["scale"] = 1.6,
	["up"] = 0.03,
	["tiers"] = nil,
	["tiers"] = table.freeze({
		["COMMON"] = table.freeze({
			["t"] = 0.62,
			["e"] = 0.2,
			["brightness"] = 1
		}),
		["UNCOMMON"] = table.freeze({
			["t"] = 0.38,
			["e"] = 0.35,
			["brightness"] = 1.3
		}),
		["RARE"] = table.freeze({
			["t"] = 0.3,
			["e"] = 0.45,
			["brightness"] = 1.5
		}),
		["EPIC"] = table.freeze({
			["t"] = 0.26,
			["e"] = 0.5,
			["brightness"] = 1.6
		}),
		["LEGENDARY"] = table.freeze({
			["t"] = 0.22,
			["e"] = 0.55,
			["brightness"] = 1.7
		}),
		["SECRET"] = table.freeze({
			["t"] = 0.18,
			["e"] = 0.6,
			["brightness"] = 1.8
		})
	})
}
v30.glow = v31(v32)
v30.core = table.freeze({
	["from"] = "RARE",
	["t"] = 0.3,
	["reach"] = 0.45,
	["white"] = 0.45
})
local v33 = table.freeze
local v34 = {
	["tex"] = "glowSoft",
	["from"] = "RARE",
	["width"] = 0.75,
	["below"] = 0.42,
	["brightness"] = 1.4,
	["tiers"] = nil,
	["tiers"] = table.freeze({
		["RARE"] = table.freeze({
			["h"] = 2.6,
			["t"] = 0.62
		}),
		["EPIC"] = table.freeze({
			["h"] = 3.8,
			["t"] = 0.52
		}),
		["LEGENDARY"] = table.freeze({
			["h"] = 5.2,
			["t"] = 0.44
		}),
		["SECRET"] = table.freeze({
			["h"] = 7,
			["t"] = 0.36
		})
	})
}
v30.shaft = v33(v34)
v30.sparkle = table.freeze({
	["soft"] = "glintSoft",
	["crisp"] = "glintStar",
	["crispFrom"] = "RARE",
	["size"] = nil,
	["alpha"] = nil,
	["spin"] = 80,
	["size"] = v3,
	["alpha"] = v6
})
local v35 = {
	["name"] = "AuraRays",
	["tex"] = "rayShaft",
	["life"] = nil,
	["speed"] = nil,
	["spread"] = 0,
	["size"] = nil,
	["alpha"] = nil,
	["glow"] = true,
	["brightness"] = 1.4,
	["white"] = 0.3,
	["orient"] = "FacingCameraWorldUp",
	["rot"] = nil,
	["spin"] = 6,
	["life"] = { 1.4, 2 },
	["speed"] = { 0.2, 0.45 },
	["size"] = {
		{ 0, 1.8 },
		{ 0.3, 4 },
		{ 1, 4.6 }
	},
	["alpha"] = {
		{ 0, 1 },
		{ 0.3, 0.4 },
		{ 0.7, 0.5 },
		{ 1, 1 }
	},
	["rot"] = { 154, 206 }
}
local v36 = v35.size
for _, v37 in v36 do
	table.freeze(v37)
end
v35.size = table.freeze(v36)
local v38 = v35.alpha
for _, v39 in v38 do
	table.freeze(v39)
end
v35.alpha = table.freeze(v38)
v30.rays = table.freeze(v35)
v30.rayRates = table.freeze({
	["EPIC"] = 0.7,
	["LEGENDARY"] = 1,
	["SECRET"] = 1.3
})
v30.marker = table.freeze({
	["halo"] = "glowSoft",
	["cross"] = "glintLong",
	["haloT"] = 0.4,
	["haloTo"] = 0.65,
	["crossWhite"] = 0.55,
	["turn"] = 14,
	["period"] = nil,
	["brightness"] = 1.4,
	["period"] = table.freeze({ 2.2, 3.2 })
})
v10.ground = v29(v30)
return table.freeze(v10)