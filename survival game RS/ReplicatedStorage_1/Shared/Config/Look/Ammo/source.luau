local v1 = table.freeze
local v2 = {
	["burns"] = table.freeze({
		["fire_arrow"] = true
	})
}
local v3 = table.freeze
local v4 = {
	["at"] = -2.24,
	["shell"] = nil,
	["core"] = nil,
	["tongue"] = nil,
	["lift"] = 0.17,
	["flicker"] = nil,
	["licks"] = nil,
	["light"] = nil,
	["shell"] = table.freeze({
		["size"] = nil,
		["color"] = "#F0561C",
		["alpha"] = 0.2,
		["size"] = { 0.24, 0.24, 0.42 }
	}),
	["core"] = table.freeze({
		["size"] = nil,
		["color"] = "#FFB238",
		["alpha"] = 0.05,
		["size"] = { 0.13, 0.14, 0.26 }
	}),
	["tongue"] = table.freeze({
		["size"] = nil,
		["color"] = "#FF7A22",
		["alpha"] = 0.15,
		["size"] = { 0.11, 0.38, 0.11 }
	}),
	["flicker"] = table.freeze({
		["hz"] = 7,
		["amount"] = 0.14
	}),
	["licks"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/fire_main.dds",
		["rate"] = 18,
		["size"] = 0.34,
		["lifetime"] = nil,
		["speed"] = nil,
		["rise"] = 4,
		["colors"] = nil,
		["alpha"] = 0.15,
		["lightEmission"] = 1,
		["lifetime"] = { 0.25, 0.45 },
		["speed"] = { 0.3, 0.9 },
		["colors"] = { "#FFE08A", "#FF8A2B", "#C75F12" }
	}),
	["light"] = table.freeze({
		["color"] = "#FF8A2B",
		["range"] = 7,
		["brightness"] = 0.9
	})
}
v2.flame = v3(v4)
v2.third = table.freeze({
	["caps"] = nil,
	["lights"] = nil,
	["range"] = 120,
	["caps"] = table.freeze({
		["High"] = 8,
		["Mid"] = 6,
		["Low"] = 3,
		["Potato"] = 0
	}),
	["lights"] = table.freeze({
		["High"] = 3,
		["Mid"] = 1,
		["Low"] = 0,
		["Potato"] = 0
	})
})
v2.first = table.freeze({
	["lights"] = table.freeze({
		["High"] = true,
		["Mid"] = true,
		["Low"] = false,
		["Potato"] = false
	}),
	["licks"] = table.freeze({
		["High"] = true,
		["Mid"] = true,
		["Low"] = true,
		["Potato"] = false
	})
})
v2.barbs = table.freeze({
	["barbed_arrow"] = table.freeze({
		["color"] = "#33373D",
		["width"] = 0.42,
		["length"] = 0.2,
		["thick"] = 0.035,
		["at"] = 0.04
	})
})
v2.flight = table.freeze({
	["stuckS"] = 5
})
return v1(v2)