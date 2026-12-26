require("../Types/Roles")
local v1 = table.freeze
local v2 = {
	["kill"] = nil,
	["survive"] = nil,
	["place"] = nil,
	["forfeitKillShare"] = 0.5,
	["trapKillMult"] = 2,
	["holdMaxS"] = 6,
	["maxPerMatch"] = 400,
	["scale"] = 1,
	["level"] = nil,
	["unlockCoins"] = 3000,
	["veteran"] = nil,
	["receiptsKept"] = 50,
	["promptBusyS"] = 120,
	["coinPacks"] = nil,
	["kill"] = table.freeze({
		["start"] = 6,
		["full"] = 20,
		["rampS"] = 240,
		["fullKills"] = 3,
		["decay"] = 0.7,
		["floorShare"] = 0.25,
		["min"] = 1
	}),
	["survive"] = table.freeze({
		["perS"] = 0.1,
		["cap"] = 60,
		["idleS"] = 60,
		["moveStuds"] = 2
	}),
	["place"] = table.freeze({
		["victor"] = 100,
		["base"] = 5,
		["span"] = 55,
		["power"] = 2
	}),
	["level"] = table.freeze({
		["max"] = 20,
		["costs"] = nil,
		["costs"] = table.freeze({
			0,
			0,
			100,
			100,
			300,
			300,
			750,
			750,
			2000,
			2000,
			4000,
			4000,
			7000,
			7000,
			10500,
			10500,
			14500,
			14500,
			19000,
			19000
		})
	}),
	["veteran"] = table.freeze({
		["perGame"] = 25,
		["cap"] = 5000
	}),
	["coinPacks"] = {
		{
			["id"] = "coins1",
			["coins"] = 4000,
			["robux"] = 149,
			["productId"] = 3739808256,
			["icon"] = 86440355520336
		},
		{
			["id"] = "coins2",
			["coins"] = 11000,
			["robux"] = 399,
			["productId"] = 3739808265,
			["icon"] = 131157845014603
		},
		{
			["id"] = "coins3",
			["coins"] = 23000,
			["robux"] = 799,
			["productId"] = 3739808275,
			["icon"] = 101568628763034
		},
		{
			["id"] = "coins4",
			["coins"] = 45000,
			["robux"] = 1499,
			["productId"] = 3739808287,
			["icon"] = 119853864301723
		}
	}
}
return v1(v2)