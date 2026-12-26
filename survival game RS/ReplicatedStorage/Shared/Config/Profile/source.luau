local v1 = table.freeze
local v2 = {
	["store"] = "sg_profile_v1",
	["keyPrefix"] = "u_",
	["version"] = 3,
	["defaults"] = nil,
	["ranges"] = nil,
	["maxCount"] = 1000000000,
	["maxField"] = 100,
	["receiptMaxLength"] = 64,
	["maxSettingsKeys"] = 16,
	["maps"] = nil,
	["saveDelayS"] = 3,
	["retryS"] = 20,
	["retries"] = 3
}
local v3 = table.freeze
local v4 = {
	["v"] = 3,
	["wins"] = 0,
	["kills"] = 0,
	["games"] = 0,
	["bestPlace"] = 0,
	["lastPlace"] = 0,
	["lastOf"] = 0,
	["lastAt"] = 0,
	["coins"] = 0,
	["earned"] = 0,
	["roles"] = nil,
	["role"] = "",
	["starter"] = false,
	["receipts"] = nil,
	["vetPay"] = 0,
	["vetTold"] = true,
	["lvTold"] = true,
	["settings"] = nil,
	["roles"] = table.freeze({}),
	["receipts"] = table.freeze({}),
	["settings"] = table.freeze({
		["sensitivity"] = 1,
		["fov"] = 80,
		["volumes"] = nil,
		["trajectory"] = true,
		["quality"] = "Auto",
		["reducedMotion"] = false,
		["musicOn"] = true,
		["volumes"] = table.freeze({})
	})
}
v2.defaults = v3(v4)
v2.ranges = table.freeze({
	["view"] = table.freeze({ "FIRST", "THIRD" }),
	["sensitivity"] = table.freeze({
		["min"] = 0.2,
		["max"] = 3
	}),
	["fov"] = table.freeze({
		["min"] = 70,
		["max"] = 100
	}),
	["volume"] = table.freeze({
		["min"] = 0,
		["max"] = 1
	}),
	["volumeKeys"] = table.freeze({
		"master",
		"effects",
		"ambient",
		"interface",
		"music"
	}),
	["quality"] = table.freeze({
		"Auto",
		"Potato",
		"Low",
		"Mid",
		"High"
	}),
	["touchScale"] = table.freeze({
		["min"] = 0.8,
		["max"] = 1.3
	})
})
v2.maps = table.freeze({
	["kept"] = 16,
	["idMax"] = 24,
	["legacy"] = nil,
	["legacy"] = table.freeze({ "hollowmere", "rootfall", "dustwater" })
})
return v1(v2)