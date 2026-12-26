local v1 = table.freeze
local v2 = {
	["range"] = 80,
	["perMessage"] = 6,
	["cap"] = nil,
	["volume"] = 1,
	["headshot"] = "HeadshotNear",
	["swing"] = nil,
	["cap"] = table.freeze({
		["perS"] = 8,
		["burst"] = 4
	}),
	["swing"] = table.freeze({
		["range"] = 50,
		["volume"] = 0.5,
		["maxAgeS"] = 0.5,
		["cap"] = nil,
		["cap"] = table.freeze({
			["perS"] = 6,
			["burst"] = 3
		})
	})
}
return v1(v2)