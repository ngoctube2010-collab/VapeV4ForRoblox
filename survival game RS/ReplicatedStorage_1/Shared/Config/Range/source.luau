local v1 = table.freeze({
	["x0"] = 78,
	["x1"] = 119,
	["z0"] = -20,
	["z1"] = 20
})
local v2 = {
	{
		["item"] = "iron_sword",
		["at"] = nil,
		["at"] = { 113, -8 }
	},
	{
		["item"] = "iron_dagger",
		["at"] = nil,
		["at"] = { 113, -4 }
	},
	{
		["item"] = "hunting_spear",
		["at"] = nil,
		["at"] = { 113, 0 }
	},
	{
		["item"] = "shortbow",
		["at"] = nil,
		["at"] = { 113, 4 }
	},
	{
		["item"] = "blowgun",
		["at"] = nil,
		["at"] = { 113, 8 }
	}
}
table.freeze(v2)
local v3 = table.freeze({
	["facing"] = nil,
	["plinth"] = nil,
	["plate"] = nil,
	["pegs"] = 2,
	["item"] = nil,
	["pick"] = nil,
	["prompt"] = nil,
	["reach"] = 11,
	["facing"] = table.freeze({ -1, 0 }),
	["plinth"] = table.freeze({
		["width"] = 2.4,
		["depth"] = 1.6,
		["height"] = 1
	}),
	["plate"] = table.freeze({
		["width"] = 2.4,
		["height"] = 3.4,
		["thick"] = 0.3
	}),
	["item"] = table.freeze({
		["y"] = 2.6
	}),
	["pick"] = table.freeze({
		["width"] = 2.4,
		["height"] = 3.6,
		["depth"] = 1.6
	}),
	["prompt"] = table.freeze({
		["distance"] = 7,
		["take"] = "TAKE",
		["swap"] = "SWAP",
		["back"] = "PUT BACK",
		["key"] = "E"
	})
})
local v4 = table.freeze({
	["spots"] = nil,
	["facing"] = nil,
	["base"] = nil,
	["pole"] = nil,
	["health"] = 100,
	["downS"] = 2.5,
	["resetS"] = 6,
	["torso"] = nil,
	["head"] = nil,
	["arm"] = nil,
	["leg"] = nil,
	["spots"] = table.freeze({ table.freeze({ 94, -12 }), table.freeze({ 100, -12 }), table.freeze({ 106, -12 }) }),
	["facing"] = table.freeze({ 0, 1 }),
	["base"] = table.freeze({
		["diameter"] = 2.6,
		["height"] = 0.6
	}),
	["pole"] = table.freeze({
		["size"] = 0.7,
		["height"] = 0.3
	}),
	["torso"] = table.freeze({ 2, 2, 1 }),
	["head"] = table.freeze({ 1.2, 1.2, 1.2 }),
	["arm"] = table.freeze({ 1, 2, 1 }),
	["leg"] = table.freeze({ 1, 2, 1 })
})
local v5 = {
	{
		["distance"] = 20,
		["x"] = 86,
		["y"] = 3,
		["radius"] = 1.8
	},
	{
		["distance"] = 40,
		["x"] = 81,
		["y"] = 5.6,
		["radius"] = 2.2
	},
	{
		["distance"] = 70,
		["x"] = 89,
		["y"] = 8.6,
		["radius"] = 2.8
	}
}
table.freeze(v5)
local v6 = table.freeze({
	["bull"] = 0.34,
	["rings"] = 2,
	["thick"] = 0.4,
	["post"] = 0.5,
	["foot"] = nil,
	["foot"] = table.freeze({
		["size"] = 1.6,
		["height"] = 0.4
	})
})
local v7 = table.freeze({
	["line"] = nil,
	["stations"] = nil,
	["stationZ"] = 14.6,
	["station"] = 2.4,
	["mark"] = 0.18,
	["line"] = table.freeze({
		["z"] = 12,
		["x0"] = 78,
		["x1"] = 92,
		["width"] = 1,
		["stripe"] = 1
	}),
	["stations"] = table.freeze({ 81, 85, 89 })
})
local v8 = table.freeze({
	["height"] = 1.4,
	["post"] = 0.3,
	["bar"] = 0.22,
	["every"] = 6,
	["gap"] = nil,
	["gap"] = table.freeze({
		["z0"] = 11,
		["z1"] = 20
	})
})
local v9 = table.freeze({
	["at"] = nil,
	["facing"] = nil,
	["board"] = nil,
	["post"] = 0.35,
	["pixelsPerStud"] = 40,
	["title"] = "PROVING GROUND",
	["sub"] = "TRAINING ARMS ONLY",
	["at"] = table.freeze({ 76.4, 23.6 }),
	["facing"] = table.freeze({ -1, 0 }),
	["board"] = table.freeze({
		["width"] = 7,
		["height"] = 2.2,
		["thick"] = 0.3,
		["bottom"] = 3.2
	})
})
local v10 = table.freeze({
	["concrete"] = "#8E8F8C",
	["steel"] = "#3B3F44",
	["steelLight"] = "#565B62",
	["hazard"] = "#FFB000",
	["hazardInk"] = "#17181A",
	["white"] = "#ECEBE6",
	["ink"] = "#0A0A0B",
	["red"] = "#E5322D",
	["cyan"] = "#7FE7FF",
	["mark"] = "#ECEBE6",
	["dummy"] = "#E4E2DA",
	["dummyLimb"] = "#C9C7BF",
	["dummyJoint"] = "#3B3F44",
	["board"] = "#ECEBE6",
	["ring"] = "#17181A",
	["bull"] = "#E5322D",
	["flash"] = "#FFFFFF"
})
local v11 = table.freeze({
	["windowS"] = 4,
	["maxDistance"] = 70,
	["width"] = 120,
	["height"] = 38,
	["up"] = 1.2,
	["textSize"] = 20,
	["label"] = "DMG",
	["down"] = "DOWN"
})
local v12 = table.freeze({
	["flashS"] = 0.12,
	["wobbleDeg"] = 9,
	["wobbleHz"] = 3.2,
	["wobbleS"] = 0.7,
	["downDeg"] = 72,
	["downRiseS"] = 0.35,
	["vanishS"] = 0.35,
	["vanishBits"] = 6
})
local v13 = table.freeze({
	["tickS"] = 0.25,
	["leaveMargin"] = 2.5,
	["originSlack"] = 6,
	["inFlight"] = 6,
	["respearS"] = 1.1,
	["chordS"] = 0.05,
	["maxCasts"] = 60,
	["floor"] = -20,
	["meleeCone"] = 40,
	["meleeUp"] = 4,
	["meleeDown"] = 6,
	["fxRadius"] = 220,
	["rawSlack"] = 0.15
})
local v14 = table.freeze({
	["item"] = "iron_sword",
	["enterInset"] = 1
})
local v15 = table.freeze({
	["enter"] = "PROVING GROUND",
	["enterSub"] = "SWORD ISSUED. THE RACKS HOLD MORE",
	["returned"] = "WEAPON RETURNED",
	["returnedSub"] = "TRAINING ARMS STAY IN THE PROVING GROUND",
	["taken"] = "{ITEM}",
	["takenSub"] = "PRACTICE IS PERMITTED",
	["enterCooldownS"] = 45,
	["reasons"] = nil,
	["reasons"] = table.freeze({
		["TooFar"] = "STEP UP TO THE RACK",
		["Outside"] = "ONLY IN THE PROVING GROUND",
		["Busy"] = "YOU ARE ON YOUR WAY",
		["NotReady"] = "ONE MOMENT",
		["TooFast"] = "ONE MOMENT",
		["BadRequest"] = "SOMETHING WENT WRONG"
	})
})
return table.freeze({
	["zone"] = nil,
	["racks"] = nil,
	["rack"] = nil,
	["dummies"] = nil,
	["targets"] = nil,
	["target"] = nil,
	["lane"] = nil,
	["rail"] = nil,
	["sign"] = nil,
	["colors"] = nil,
	["readout"] = nil,
	["feel"] = nil,
	["server"] = nil,
	["autoEquip"] = nil,
	["text"] = nil,
	["modelName"] = "ProvingGround",
	["tallWalkable"] = 2,
	["clearance"] = 16,
	["tags"] = nil,
	["partBudget"] = 260,
	["zone"] = v1,
	["racks"] = v2,
	["rack"] = v3,
	["dummies"] = v4,
	["targets"] = v5,
	["target"] = v6,
	["lane"] = v7,
	["rail"] = v8,
	["sign"] = v9,
	["colors"] = v10,
	["readout"] = v11,
	["feel"] = v12,
	["server"] = v13,
	["autoEquip"] = v14,
	["text"] = v15,
	["tags"] = table.freeze({
		["rack"] = "RangeRack",
		["pick"] = "RangePick",
		["dummy"] = "RangeDummy"
	})
})