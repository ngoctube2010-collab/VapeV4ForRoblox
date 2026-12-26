local v1 = table.freeze
local v2 = {
	["body"] = nil,
	["head"] = nil,
	["pauldron"] = nil,
	["r6"] = nil,
	["structure"] = nil,
	["tolerance"] = 0.02,
	["version"] = 1,
	["body"] = table.freeze({
		["collar"] = 1.15,
		["neck"] = nil,
		["plateInner"] = 0.58,
		["plateOuter"] = nil,
		["skirt"] = -1.15,
		["width"] = 1.04,
		["neck"] = table.freeze({ 1.3, 0.9 }),
		["plateOuter"] = table.freeze({ 0.78, 0.86 })
	})
}
local v3 = table.freeze
local v4 = {
	["bevel"] = 0.18,
	["brow"] = 0.28,
	["eyes"] = 0.12,
	["face"] = -0.6,
	["faceRays"] = nil,
	["faceWindow"] = nil,
	["flaps"] = nil,
	["height"] = 1.2,
	["laurel"] = nil,
	["mouth"] = -0.2,
	["radius"] = 0.6,
	["scalp"] = 0.6,
	["shell"] = nil,
	["faceRays"] = table.freeze({
		["grid"] = table.freeze({ 5, 4 }),
		["x"] = table.freeze({ -0.45, 0.45 }),
		["y"] = table.freeze({ -0.45, 0.25 })
	}),
	["faceWindow"] = table.freeze({
		["x"] = 0.55,
		["y"] = 0.28,
		["z"] = -0.3
	}),
	["flaps"] = table.freeze({
		["bottom"] = -0.35,
		["nape"] = -0.45,
		["x"] = nil,
		["z"] = -0.3,
		["x"] = table.freeze({ 0.66, 0.9 })
	}),
	["laurel"] = table.freeze({
		["radius"] = 0.72,
		["y"] = 0.42
	}),
	["shell"] = table.freeze({
		["clearance"] = table.freeze({ 0.12, 0.15 }),
		["crown"] = table.freeze({ 0.95, 1.1 }),
		["width"] = table.freeze({ 1.66, 1.8 })
	})
}
v2.head = v3(v4)
v2.pauldron = table.freeze({
	["over"] = nil,
	["x"] = 0.64,
	["y"] = nil,
	["z"] = 0.64,
	["over"] = table.freeze({ 0.15, 0.2 }),
	["y"] = table.freeze({ 0.35, 1.2 })
})
v2.r6 = table.freeze({
	["armX"] = 1.5,
	["body"] = nil,
	["eye"] = 4.6,
	["headY"] = 4.5,
	["limb"] = nil,
	["shoulderY"] = 0.5,
	["shoulders"] = 4.2,
	["torso"] = nil,
	["torsoY"] = 3,
	["body"] = table.freeze({ 2, 5.2, 1 }),
	["limb"] = table.freeze({ 1, 2, 1 }),
	["torso"] = table.freeze({ 2, 2, 1 })
})
local v5 = table.freeze
local v6 = {
	["coverage"] = nil,
	["decorClear"] = 7,
	["door"] = nil,
	["doorConstruct"] = nil,
	["ladder"] = nil,
	["rail"] = 3.6,
	["roomHead"] = 7,
	["stair"] = nil,
	["coverage"] = table.freeze({
		["step"] = 1,
		["tolerance"] = 0.3
	}),
	["door"] = table.freeze({ 4, 7 }),
	["doorConstruct"] = table.freeze({ 4, 7.5 }),
	["ladder"] = table.freeze({
		["column"] = table.freeze({ 2, 2 }),
		["exit"] = table.freeze({ 2.8, 5.5 })
	}),
	["stair"] = table.freeze({
		["ramp"] = 40,
		["riser"] = 1,
		["tread"] = 1.3
	})
}
v2.structure = v5(v6)
return v1(v2)