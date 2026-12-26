local v1 = require("./Palette")
return table.freeze({
	["arena"] = nil,
	["lobby"] = nil,
	["sweepS"] = 0.25,
	["watch"] = 16,
	["los"] = nil,
	["width"] = 220,
	["height"] = 24,
	["textSize"] = 15,
	["padX"] = 7,
	["corner"] = 4,
	["up"] = 2.4,
	["ink"] = nil,
	["plate"] = nil,
	["plateAlpha"] = 0.45,
	["shadow"] = nil,
	["shadowAlpha"] = 0.55,
	["arena"] = table.freeze({
		["range"] = 50,
		["fade"] = 14
	}),
	["lobby"] = table.freeze({
		["range"] = 80,
		["fade"] = 20
	}),
	["los"] = table.freeze({
		["everyS"] = 0.1,
		["fadeS"] = 0.12,
		["seeThrough"] = 0.5,
		["skips"] = 4
	}),
	["ink"] = v1.Bone,
	["plate"] = v1.Soot,
	["shadow"] = v1.Soot
})