local v1 = table.freeze
local v2 = {
	["attribute"] = "Weather",
	["devAttribute"] = "DevWeather",
	["version"] = 1,
	["label"] = "weather",
	["chance"] = 0.2,
	["rookieChance"] = 0.2,
	["maps"] = nil,
	["botSight"] = nil,
	["snowSight"] = nil,
	["address"] = nil,
	["maps"] = table.freeze({
		["hoarfell"] = table.freeze({
			["kind"] = "snow",
			["chance"] = 0.5
		})
	}),
	["botSight"] = table.freeze({
		["range"] = 0.85,
		["halfStuds"] = 0.85
	}),
	["snowSight"] = table.freeze({
		["range"] = 0.75,
		["halfStuds"] = 0.75
	}),
	["address"] = table.freeze({
		["key"] = "rain",
		["snowKey"] = "snow",
		["afterLaunchS"] = 4.5
	})
}
return v1(v2)