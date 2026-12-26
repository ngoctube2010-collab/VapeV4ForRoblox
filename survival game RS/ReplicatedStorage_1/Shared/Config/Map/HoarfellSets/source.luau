local v1 = table.freeze
local v2 = {
	["drift"] = table.freeze({
		["color"] = "#F2F6FA",
		["material"] = "Snow"
	}),
	["ice"] = table.freeze({
		["color"] = "#BFE3F0",
		["material"] = "Ice"
	}),
	["frost"] = table.freeze({
		["color"] = "#DCEFF6",
		["material"] = "SmoothPlastic"
	}),
	["runs"] = table.freeze({
		["every"] = 24,
		["out"] = 8.5,
		["h"] = 3.2,
		["gateOut"] = 9,
		["gateH"] = 7
	}),
	["cabinet"] = table.freeze({
		["clear"] = 1.85,
		["box"] = nil,
		["height"] = 5.6,
		["wall"] = 0.4,
		["verb"] = "OPEN",
		["object"] = "LOCKER",
		["hold"] = 1,
		["reach"] = 8,
		["seconds"] = 1.2,
		["sound"] = "MapUnseal",
		["box"] = table.freeze({ 4.6, 3.18, 3 })
	})
}
return v1(v2)