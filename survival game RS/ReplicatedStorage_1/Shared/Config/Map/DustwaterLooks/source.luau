local v1 = require("./Looks")
local v2 = table.freeze
local v3 = {
	["tints"] = table.freeze({
		["dry"] = v1.tints.dry,
		["oasis"] = v1.tints.oasis
	}),
	["lights"] = table.freeze({
		["coals"] = table.freeze({
			["color"] = "#FF7A2E",
			["range"] = 14,
			["brightness"] = 1.6
		}),
		["tailLamp"] = table.freeze({
			["color"] = "#FF3A2A",
			["range"] = 12,
			["brightness"] = 1.4
		}),
		["beacon"] = table.freeze({
			["color"] = "#FF3A2A",
			["range"] = 18,
			["brightness"] = 1.8
		}),
		["lantern"] = table.freeze({
			["color"] = "#FFC27A",
			["range"] = 16,
			["brightness"] = 0.9
		})
	}),
	["flag"] = table.freeze({
		["size"] = nil,
		["color"] = "#A8281E",
		["lean"] = 12,
		["size"] = { 3.2, 1.6, 0.1 }
	}),
	["sand"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/smoke_main.dds",
		["color"] = "#D8B680",
		["size"] = nil,
		["rate"] = 4,
		["lifetime"] = 1.2,
		["speed"] = nil,
		["acceleration"] = nil,
		["spread"] = 6,
		["size"] = { 0.2, 0.35 },
		["speed"] = { 0.4, 1 },
		["acceleration"] = { 0, -12, 0 }
	}),
	["gleam"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["color"] = "#FFE7A0",
		["size"] = 9,
		["lightEmission"] = 1,
		["rate"] = 0.13,
		["lifetime"] = 0.5
	}),
	["beam"] = table.freeze({
		["color"] = "#FFE3A3",
		["radius"] = 3,
		["height"] = 160,
		["transparency"] = 0.45,
		["seconds"] = 30
	}),
	["tumble"] = table.freeze({
		["lanes"] = table.freeze({
			{
				["x"] = 88,
				["z"] = -447,
				["bearing"] = 250,
				["length"] = 150
			},
			{
				["x"] = 267,
				["z"] = -438,
				["bearing"] = 279,
				["length"] = 188
			},
			{
				["x"] = 397,
				["z"] = -421,
				["bearing"] = 259,
				["length"] = 186
			},
			{
				["x"] = -90,
				["z"] = -374,
				["bearing"] = 280,
				["length"] = 160
			},
			{
				["x"] = 191,
				["z"] = -313,
				["bearing"] = 265,
				["length"] = 150
			},
			{
				["x"] = 433,
				["z"] = -286,
				["bearing"] = 238,
				["length"] = 176
			},
			{
				["x"] = -300,
				["z"] = -206,
				["bearing"] = 282,
				["length"] = 163
			},
			{
				["x"] = 41,
				["z"] = -195,
				["bearing"] = 270,
				["length"] = 178
			},
			{
				["x"] = 413,
				["z"] = -174,
				["bearing"] = 262,
				["length"] = 178
			},
			{
				["x"] = -297,
				["z"] = -167,
				["bearing"] = 258,
				["length"] = 161
			},
			{
				["x"] = 158,
				["z"] = -133,
				["bearing"] = 253,
				["length"] = 205
			},
			{
				["x"] = -42,
				["z"] = -128,
				["bearing"] = 241,
				["length"] = 167
			},
			{
				["x"] = 310,
				["z"] = -84,
				["bearing"] = 243,
				["length"] = 187
			},
			{
				["x"] = -268,
				["z"] = 21,
				["bearing"] = 243,
				["length"] = 205
			},
			{
				["x"] = 235,
				["z"] = 40,
				["bearing"] = 260,
				["length"] = 180
			},
			{
				["x"] = -103,
				["z"] = 90,
				["bearing"] = 273,
				["length"] = 184
			},
			{
				["x"] = 378,
				["z"] = 97,
				["bearing"] = 267,
				["length"] = 228
			},
			{
				["x"] = -234,
				["z"] = 159,
				["bearing"] = 269,
				["length"] = 198
			},
			{
				["x"] = 327,
				["z"] = 159,
				["bearing"] = 241,
				["length"] = 182
			},
			{
				["x"] = 151,
				["z"] = 167,
				["bearing"] = 274,
				["length"] = 244
			},
			{
				["x"] = 92,
				["z"] = 233,
				["bearing"] = 268,
				["length"] = 170
			},
			{
				["x"] = 300,
				["z"] = 386,
				["bearing"] = 281,
				["length"] = 181
			},
			{
				["x"] = 111,
				["z"] = 389,
				["bearing"] = 254,
				["length"] = 190
			},
			{
				["x"] = 297,
				["z"] = 446,
				["bearing"] = 269,
				["length"] = 195
			}
		})
	}),
	["crosses"] = table.freeze({
		["post"] = nil,
		["bar"] = nil,
		["barY"] = 3.1,
		["color"] = "#8C7860",
		["post"] = { 0.55, 4.2, 0.55 },
		["bar"] = { 2.4, 0.4, 0.4 }
	})
}
return v2(v3)