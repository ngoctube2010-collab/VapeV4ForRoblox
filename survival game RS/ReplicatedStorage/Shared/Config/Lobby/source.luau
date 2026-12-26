local v_u_1 = require("./AssetIds")
local v2 = require("./Palette")
local v3 = table.freeze({
	["concrete"] = v2.ConcreteWall,
	["concreteDark"] = v2.ConcreteDark,
	["paving"] = "#8C8D89",
	["seam"] = "#6E6F6C",
	["steel"] = v2.Steel,
	["steelDeck"] = v2.SteelDeck,
	["steelLight"] = "#565B62",
	["hazard"] = v2.HazardAmber,
	["hazardInk"] = v2.HazardInk,
	["white"] = v2.ConstructWhite,
	["ink"] = v2.ConstructInk,
	["red"] = v2.SignalRed,
	["cyan"] = v2.ScanCyan,
	["glass"] = v2.GlassTube,
	["lens"] = "#1C1D20",
	["housing"] = "#D9DDE0",
	["beacon"] = v2.SignalRed,
	["booth"] = "#141A20",
	["kerb"] = "#9A774F",
	["kerbInk"] = "#17181A",
	["leaf"] = "#3E7A34",
	["whitePetal"] = "#F2EFE6",
	["whiteCore"] = "#E5322D",
	["redPetal"] = "#D9473F",
	["redCore"] = "#17181A",
	["amberPetal"] = "#F2B33D",
	["amberCore"] = "#ECEBE6",
	["wildYellow"] = "#E8C547",
	["wildViolet"] = "#9C6ADE",
	["wildWhite"] = "#F2EEE4",
	["cloud"] = "#F8FAFC",
	["posterRed"] = "#D7261E",
	["posterCream"] = "#EFE4CB",
	["posterInk"] = "#1C1C1C",
	["posterMustard"] = "#E2A72E"
})
local v4 = table.freeze({
	["font"] = "rbxasset://fonts/families/Oswald.json",
	["weight"] = "Bold"
})
local v5 = table.freeze({
	["length"] = 160,
	["width"] = 80,
	["bay"] = 16,
	["seam"] = 0.4,
	["thick"] = 2
})
local v6 = {
	{
		["name"] = "free",
		["at"] = nil,
		["size"] = nil,
		["top"] = 4.6,
		["at"] = { 34, -15.5 },
		["size"] = { 6, 6 }
	},
	{
		["name"] = "social",
		["at"] = nil,
		["size"] = nil,
		["top"] = 4.6,
		["at"] = { 41, -20.5 },
		["size"] = { 5.4, 5.4 }
	},
	{
		["name"] = "sewerGrate",
		["at"] = nil,
		["size"] = nil,
		["top"] = 0.3,
		["at"] = { -102, -10 },
		["size"] = { 6, 6 }
	},
	{
		["name"] = "sewerHatch",
		["at"] = nil,
		["size"] = nil,
		["top"] = 0.6,
		["at"] = { 0, 50 },
		["size"] = { 5, 5 }
	},
	{
		["name"] = "tree",
		["at"] = nil,
		["size"] = nil,
		["top"] = 46.5,
		["at"] = { -16, 59 },
		["size"] = { 11.6, 11.6 }
	}
}
for _, v7 in v6 do
	table.freeze(v7.at)
	table.freeze(v7.size)
	table.freeze(v7)
end
table.freeze(v6)
local v8 = table.freeze({
	["approach"] = table.freeze({
		["x0"] = 80,
		["x1"] = 120,
		["halfWidth"] = 20
	}),
	["aisle"] = table.freeze({
		["z"] = 10,
		["width"] = 0.4,
		["cut"] = 14
	}),
	["bounds"] = table.freeze({
		["margin"] = 6,
		["yMin"] = -40,
		["yMax"] = 200
	}),
	["reserved"] = v6
})
local v9 = table.freeze({
	["squares"] = table.freeze({
		["columns"] = 6,
		["rows"] = 4,
		["x"] = -56,
		["pitch"] = 4.5,
		["size"] = 3,
		["line"] = 0.2,
		["transparency"] = 0.35
	})
})
local v10 = table.freeze
local v11 = {
	["x"] = nil,
	["z"] = 17,
	["base"] = nil,
	["pole"] = nil,
	["collar"] = nil,
	["crossArm"] = nil,
	["housing"] = nil,
	["x"] = table.freeze({ -48, 48 }),
	["base"] = table.freeze({
		["size"] = 3,
		["height"] = 1.2
	}),
	["pole"] = table.freeze({
		["size"] = 1.2,
		["height"] = 38
	}),
	["collar"] = table.freeze({
		["size"] = 1.4,
		["height"] = 1,
		["y"] = nil,
		["y"] = table.freeze({ 1.7, 2.7, 3.7 })
	}),
	["crossArm"] = table.freeze({
		["length"] = 6,
		["size"] = 0.6,
		["y"] = 37
	}),
	["housing"] = table.freeze({
		["width"] = 1.6,
		["height"] = 1.2,
		["depth"] = 1
	})
}
local v12 = v10(v11)
local v13 = table.freeze({
	["depth"] = 16,
	["width"] = 48,
	["height"] = 3,
	["steps"] = 3,
	["step"] = 1.3,
	["pedestal"] = nil,
	["pedestal"] = table.freeze({
		["width"] = 4,
		["depth"] = 2.4,
		["height"] = 4.2,
		["ward"] = 2.6
	})
})
local v14 = table.freeze({
	["width"] = 48,
	["height"] = 22,
	["bottom"] = 13,
	["depth"] = 0.6,
	["bezel"] = 1,
	["pixelsPerStud"] = 24,
	["maxDistance"] = 320,
	["brightness"] = 1.6,
	["light"] = nil,
	["light"] = table.freeze({
		["color"] = "#BFEFFF",
		["brightness"] = 1.1,
		["range"] = 34,
		["angle"] = 110
	})
})
local v15 = table.freeze({
	["at"] = 1798315200,
	["title"] = "NEXT MAJOR UPDATE",
	["after"] = "COMING SOON",
	["units"] = nil,
	["band"] = 0.27,
	["rule"] = 0.025,
	["figureRow"] = nil,
	["unitRow"] = nil,
	["foot"] = 0.09,
	["inset"] = 0.04,
	["gap"] = 0.03,
	["fill"] = 0.8,
	["lightInfluence"] = 0,
	["brightness"] = 1,
	["pixelsPerStud"] = 12,
	["units"] = table.freeze({
		"DAYS",
		"HOURS",
		"MINUTES",
		"SECONDS"
	}),
	["figureRow"] = table.freeze({ 0.34, 0.71 }),
	["unitRow"] = table.freeze({ 0.72, 0.84 })
})
local v16 = table.freeze({
	["x"] = -80.8,
	["leg"] = nil,
	["header"] = nil,
	["back"] = nil,
	["bannerArm"] = nil,
	["leg"] = table.freeze({
		["size"] = 2.4,
		["height"] = 40,
		["z"] = 26.2
	}),
	["header"] = table.freeze({
		["size"] = 2.4,
		["length"] = 55,
		["y"] = 38.8
	}),
	["back"] = table.freeze({
		["x"] = -81.1,
		["thick"] = 0.6,
		["height"] = 24,
		["width"] = 50,
		["y"] = 24
	}),
	["bannerArm"] = table.freeze({
		["size"] = 0.4,
		["y"] = 36.6
	})
})
local v17 = table.freeze({
	["count"] = 8,
	["z"] = 34,
	["glass"] = nil,
	["pad"] = nil,
	["ring"] = nil,
	["cap"] = nil,
	["idleTransparency"] = 0.78,
	["litTransparency"] = 0,
	["light"] = nil,
	["sign"] = nil,
	["band"] = nil,
	["rampS"] = 0.6,
	["pulseHz"] = 0.8,
	["pulseDepth"] = 0.35,
	["holdS"] = 6,
	["glass"] = table.freeze({
		["diameter"] = 5.6,
		["height"] = 9,
		["transparency"] = 0.6
	}),
	["pad"] = table.freeze({
		["diameter"] = 7,
		["height"] = 0.6,
		["rim"] = 7.8
	}),
	["ring"] = table.freeze({
		["diameter"] = 6.2,
		["thickness"] = 0.12
	}),
	["cap"] = table.freeze({
		["diameter"] = 6.6,
		["height"] = 0.9
	}),
	["light"] = table.freeze({
		["range"] = 12,
		["brightness"] = 0.45,
		["litBrightness"] = 2.2
	}),
	["sign"] = table.freeze({
		["y"] = 13.2,
		["height"] = 2.4,
		["pixelsPerStud"] = 20
	}),
	["band"] = table.freeze({
		["z"] = 25,
		["width"] = 3,
		["stripe"] = 3,
		["cover"] = 2.3
	})
})
local v18 = table.freeze({
	["bays"] = 8,
	["panel"] = nil,
	["rib"] = nil,
	["coping"] = nil,
	["returns"] = nil,
	["plinth"] = nil,
	["panel"] = table.freeze({
		["width"] = 15.2,
		["height"] = 14.6,
		["thick"] = 1.2,
		["face"] = 40.6
	}),
	["rib"] = table.freeze({
		["width"] = 0.3,
		["y0"] = 7.4,
		["y1"] = 12.6,
		["transparency"] = 0.25
	}),
	["coping"] = table.freeze({
		["height"] = 0.6,
		["depth"] = 1.6
	}),
	["returns"] = table.freeze({
		["width"] = 1.2,
		["depth"] = 4
	}),
	["plinth"] = table.freeze({
		["height"] = 6.6,
		["out"] = 0.5,
		["line"] = 0.25
	})
})
local v19 = table.freeze({
	["spans"] = nil,
	["front"] = 26,
	["back"] = 40,
	["gate"] = 7,
	["rail"] = nil,
	["bench"] = nil,
	["band"] = nil,
	["spans"] = table.freeze({
		{ -56, -24 },
		{ -16, 16 },
		{ 24, 56 }
	}),
	["rail"] = table.freeze({
		["height"] = 3.2,
		["post"] = 0.4,
		["every"] = 6,
		["bar"] = 0.3
	}),
	["bench"] = table.freeze({
		["length"] = 9,
		["depth"] = 1.6,
		["seat"] = 1.6,
		["rows"] = 2
	}),
	["band"] = table.freeze({
		["width"] = 2,
		["stripe"] = 2,
		["cover"] = 1.6
	})
})
local v20 = table.freeze({
	["columns"] = nil,
	["rows"] = nil,
	["diameter"] = 5,
	["rim"] = 5.6,
	["height"] = 0.3,
	["mark"] = 0.35,
	["eye"] = 4.5,
	["respawnS"] = 1.5,
	["columns"] = table.freeze({ 58, 64, 70 }),
	["rows"] = table.freeze({
		-4.5,
		4.5,
		13.5,
		-13.5
	})
})
local v21 = table.freeze({
	["x"] = 120,
	["pylon"] = nil,
	["leaves"] = nil,
	["lintel"] = nil,
	["band"] = nil,
	["beacon"] = nil,
	["booth"] = nil,
	["sign"] = nil,
	["pylon"] = table.freeze({
		["size"] = 6,
		["height"] = 30,
		["z"] = 21
	}),
	["leaves"] = table.freeze({
		["width"] = 36,
		["height"] = 26,
		["thick"] = 0.8
	}),
	["lintel"] = table.freeze({
		["length"] = 48,
		["height"] = 3,
		["depth"] = 6,
		["y"] = 31.5
	}),
	["band"] = table.freeze({
		["height"] = 3,
		["stripe"] = 3,
		["cover"] = 2.3,
		["bottom"] = 2.4
	}),
	["beacon"] = table.freeze({
		["size"] = 1.4,
		["range"] = 16,
		["brightness"] = 1.2,
		["lit"] = false
	}),
	["booth"] = table.freeze({
		["width"] = 22,
		["height"] = 6,
		["depth"] = 3,
		["bottom"] = 33
	}),
	["sign"] = table.freeze({
		["height"] = 2.6,
		["pixelsPerStud"] = 20
	})
})
local v22 = table.freeze
local v23 = {
	["x"] = 120,
	["z"] = 75,
	["opening"] = 24,
	["post"] = nil,
	["cap"] = nil,
	["base"] = nil,
	["bars"] = nil,
	["blocker"] = nil,
	["clearance"] = 16,
	["tallWalkable"] = 2,
	["post"] = table.freeze({
		["size"] = 0.6,
		["height"] = 7.4,
		["every"] = 12
	}),
	["cap"] = table.freeze({
		["size"] = 0.7,
		["height"] = 0.35
	}),
	["base"] = table.freeze({
		["height"] = 1,
		["thick"] = 0.8
	}),
	["bars"] = table.freeze({
		["size"] = 0.25,
		["y"] = nil,
		["y"] = table.freeze({ 2.6, 4.4, 6.2 })
	}),
	["blocker"] = table.freeze({
		["thick"] = 0.4,
		["height"] = 16,
		["inset"] = 0.5
	})
}
local v24 = v22(v23)
local v25 = table.freeze
local v26 = {
	["material"] = "Grass",
	["slab"] = nil,
	["rim"] = nil,
	["lawn"] = nil,
	["lift"] = 2,
	["perimeter"] = nil,
	["aviation"] = nil,
	["slab"] = table.freeze({
		["at"] = table.freeze({ 0, -6.2, 0 }),
		["size"] = table.freeze({ 680, 12, 580 })
	}),
	["rim"] = table.freeze({
		["foot"] = 60,
		["min"] = 6,
		["max"] = 22,
		["base"] = 14,
		["amp"] = 8,
		["knolls"] = 4,
		["circle"] = 0.9,
		["seed"] = 41,
		["saddle"] = nil,
		["noise"] = nil,
		["crest"] = nil,
		["saddle"] = table.freeze({
			["halfDeg"] = 18
		}),
		["noise"] = table.freeze({
			["amp"] = 1.2,
			["wavelength"] = 64
		}),
		["crest"] = table.freeze({
			["grid"] = 16,
			["apart"] = 60
		})
	}),
	["lawn"] = table.freeze({
		["material"] = "LeafyGrass",
		["depth"] = 4
	})
}
local v27 = table.freeze
local v28 = {
	["x"] = 300,
	["z"] = 250,
	["panel"] = nil,
	["coping"] = nil,
	["tower"] = nil,
	["ward"] = nil,
	["panel"] = table.freeze({
		["length"] = 40,
		["thick"] = 3,
		["bottom"] = -8,
		["top"] = 44
	}),
	["coping"] = table.freeze({
		["height"] = 1.2
	}),
	["tower"] = table.freeze({
		["size"] = 10,
		["height"] = 64,
		["cap"] = nil,
		["housings"] = 2,
		["light"] = 1,
		["cap"] = table.freeze({
			["size"] = 12,
			["height"] = 2
		})
	}),
	["ward"] = table.freeze({
		["size"] = 24,
		["plate"] = 30,
		["y"] = 25
	})
}
v26.perimeter = v27(v28)
v26.aviation = table.freeze({
	["hz"] = 1,
	["onS"] = 0.15,
	["offTransparency"] = 0.5
})
local v29 = v25(v26)
local v30 = {
	{
		["index"] = 1,
		["poster"] = 7,
		["at"] = nil,
		["facing"] = nil,
		["bottom"] = 17,
		["supports"] = "posts",
		["postX"] = nil,
		["slogan"] = "YOU ARE SAFE",
		["at"] = { 0, -41 },
		["facing"] = { 0, 1 },
		["postX"] = { -9, 9 }
	}
}
table.freeze(v30)
local v31 = table.freeze
local v32 = {
	["spots"] = nil,
	["images"] = nil,
	["face"] = nil,
	["imageAspect"] = 1.7777777777777777,
	["frame"] = nil,
	["ledge"] = nil,
	["lampArms"] = 2,
	["post"] = nil,
	["leg"] = nil,
	["sloganMax"] = 40,
	["band"] = nil,
	["fallback"] = nil,
	["spots"] = v30,
	["images"] = v_u_1.billboards,
	["face"] = table.freeze({
		["width"] = 30,
		["height"] = 20
	}),
	["frame"] = table.freeze({
		["width"] = 31.6,
		["height"] = 21.6,
		["depth"] = 0.8
	}),
	["ledge"] = table.freeze({
		["width"] = 30,
		["height"] = 0.3,
		["depth"] = 1.2
	}),
	["post"] = table.freeze({
		["size"] = 1.2,
		["top"] = 38
	}),
	["leg"] = table.freeze({
		["size"] = 1.2,
		["offset"] = 9
	}),
	["band"] = table.freeze({
		["height"] = 0.15625,
		["colour"] = nil,
		["textColour"] = nil,
		["inset"] = 0.04,
		["fill"] = 0.92,
		["lines"] = 2,
		["stretch"] = 1.6,
		["advance"] = 0.37,
		["wrap"] = 0.85,
		["colour"] = v2.HazardInk,
		["textColour"] = v3.posterCream
	}),
	["fallback"] = table.freeze({
		["pixelsPerStud"] = 24,
		["stripe"] = 0.05,
		["margin"] = 0.06,
		["ward"] = 0.7,
		["bars"] = nil,
		["barLengths"] = nil,
		["rule"] = 0.025,
		["lightInfluence"] = 1,
		["maxDistance"] = 300,
		["bars"] = table.freeze({ 0.1, 0.06, 0.035 }),
		["barLengths"] = table.freeze({ 0.9, 0.62, 0.4 })
	})
}
local v33 = v31(v32)
local v34 = {
	{
		["x"] = -90,
		["z"] = -52,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "cool",
		["group"] = "north"
	},
	{
		["x"] = -54,
		["z"] = -52,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "cool",
		["group"] = "north"
	},
	{
		["x"] = -18,
		["z"] = -52,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "cool",
		["group"] = "north"
	},
	{
		["x"] = 18,
		["z"] = -52,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "cool",
		["group"] = "north"
	},
	{
		["x"] = 54,
		["z"] = -52,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "cool",
		["group"] = "north"
	},
	{
		["x"] = 90,
		["z"] = -52,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "cool",
		["group"] = "north"
	},
	{
		["x"] = -90,
		["z"] = 50,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "south"
	},
	{
		["x"] = -43,
		["z"] = 50,
		["length"] = 12,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "south"
	},
	{
		["x"] = -18,
		["z"] = 50,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "south"
	},
	{
		["x"] = 18,
		["z"] = 50,
		["length"] = 26,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "south"
	},
	{
		["x"] = 47.5,
		["z"] = 50,
		["length"] = 13,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "south"
	},
	{
		["x"] = 95.5,
		["z"] = 50,
		["length"] = 15,
		["width"] = 4,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "south"
	},
	{
		["x"] = 100,
		["z"] = -25.5,
		["length"] = 32,
		["width"] = 3,
		["along"] = "x",
		["palette"] = "peony",
		["group"] = "approach"
	},
	{
		["x"] = 100,
		["z"] = 25.5,
		["length"] = 32,
		["width"] = 3,
		["along"] = "x",
		["palette"] = "peony",
		["group"] = "approach"
	},
	{
		["x"] = -100,
		["z"] = -38,
		["length"] = 22,
		["width"] = 4,
		["along"] = "z",
		["palette"] = "cool",
		["group"] = "lawn"
	},
	{
		["x"] = -100,
		["z"] = 37,
		["length"] = 20,
		["width"] = 4,
		["along"] = "z",
		["palette"] = "cool",
		["group"] = "lawn"
	},
	{
		["x"] = -49.75,
		["z"] = 23.5,
		["length"] = 12,
		["width"] = 2,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "pens"
	},
	{
		["x"] = -30.25,
		["z"] = 23.5,
		["length"] = 12,
		["width"] = 2,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "pens"
	},
	{
		["x"] = -9.75,
		["z"] = 23.5,
		["length"] = 12,
		["width"] = 2,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "pens"
	},
	{
		["x"] = 9.75,
		["z"] = 23.5,
		["length"] = 12,
		["width"] = 2,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "pens"
	},
	{
		["x"] = 30.25,
		["z"] = 23.5,
		["length"] = 12,
		["width"] = 2,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "pens"
	},
	{
		["x"] = 49.75,
		["z"] = 23.5,
		["length"] = 12,
		["width"] = 2,
		["along"] = "x",
		["palette"] = "warm",
		["group"] = "pens"
	}
}
table.freeze(v34)
local v35 = table.freeze({
	["High"] = {
		["flowerRows"] = 1,
		["wild"] = 64,
		["drifts"] = 22,
		["trees"] = 34,
		["corners"] = 4,
		["outcrops"] = 3,
		["wreath"] = true,
		["budget"] = 2920
	},
	["Mid"] = {
		["flowerRows"] = 2,
		["wild"] = 48,
		["drifts"] = 16,
		["trees"] = 28,
		["corners"] = 4,
		["outcrops"] = 3,
		["wreath"] = true,
		["budget"] = 1600
	},
	["Low"] = {
		["flowerRows"] = 2,
		["wild"] = 32,
		["drifts"] = 10,
		["trees"] = 20,
		["corners"] = 4,
		["outcrops"] = 0,
		["wreath"] = false,
		["budget"] = 1380
	},
	["Potato"] = {
		["flowerRows"] = 0,
		["wild"] = 0,
		["drifts"] = 0,
		["trees"] = 12,
		["corners"] = 0,
		["outcrops"] = 0,
		["wreath"] = false,
		["budget"] = 320
	}
})
local v36 = table.freeze
local v37 = {
	["folder"] = "IntakeGarden",
	["bloom"] = nil,
	["cultivars"] = nil,
	["planter"] = nil,
	["beds"] = nil,
	["flowers"] = nil,
	["wardGarden"] = nil,
	["wreath"] = nil,
	["wild"] = nil,
	["drifts"] = nil,
	["trees"] = nil,
	["tiers"] = nil,
	["slice"] = nil,
	["settleS"] = 5,
	["bloom"] = table.freeze({
		["petal"] = nil,
		["petalY"] = 1,
		["core"] = nil,
		["coreY"] = 1.12,
		["turnDeg"] = 45,
		["petal"] = table.freeze({ 0.9, 0.18, 0.9 }),
		["core"] = table.freeze({ 0.38, 0.22, 0.38 })
	})
}
local v38 = table.freeze
local v39 = {
	["WHITE"] = table.freeze({
		["petal"] = v3.whitePetal,
		["core"] = v3.whiteCore
	}),
	["RED"] = table.freeze({
		["petal"] = v3.redPetal,
		["core"] = v3.redCore
	}),
	["AMBER"] = table.freeze({
		["petal"] = v3.amberPetal,
		["core"] = v3.amberCore
	})
}
v37.cultivars = v38(v39)
v37.planter = table.freeze({
	["kerb"] = table.freeze({
		["height"] = 0.45,
		["width"] = 0.3,
		["sink"] = 0.2,
		["material"] = "WoodPlanks"
	}),
	["bed"] = table.freeze({
		["thick"] = 0.3,
		["inset"] = 0.3
	}),
	["strip"] = table.freeze({
		["width"] = 0.75,
		["thick"] = 0.22,
		["y"] = 0.75,
		["rise"] = 0.06
	})
})
v37.beds = v34
local v40 = table.freeze
local v41 = {
	["band"] = nil,
	["partsEach"] = 3,
	["heightJitter"] = 0.08,
	["mixShare"] = 0.4,
	["seed"] = 61,
	["palettes"] = nil,
	["lag"] = nil,
	["band"] = table.freeze({
		["length"] = 2,
		["width"] = 1.2
	})
}
local v42 = table.freeze
local v43 = {
	["cool"] = table.freeze({
		["model"] = "HyacinthBand",
		["colors"] = nil,
		["weights"] = nil,
		["colors"] = table.freeze({
			"#8E6CC9",
			"#B497E0",
			"#CDB9EE",
			"#8DB6E6",
			"#F2EFE6"
		}),
		["weights"] = table.freeze({
			3,
			3,
			2,
			3,
			1
		})
	}),
	["warm"] = table.freeze({
		["model"] = "HyacinthBand",
		["colors"] = nil,
		["weights"] = nil,
		["colors"] = table.freeze({
			"#EE9CC2",
			"#C9579A",
			"#B497E0",
			"#F2EFE6",
			"#F7E58A"
		}),
		["weights"] = table.freeze({
			4,
			4,
			2,
			1,
			1
		})
	}),
	["peony"] = table.freeze({
		["model"] = "PeonyBand",
		["colors"] = nil,
		["weights"] = nil,
		["colors"] = table.freeze({ "#F4EEEA", "#EFA5C0", "#F6CBD8" }),
		["weights"] = table.freeze({ 2, 3, 2 })
	})
}
v41.palettes = v42(v43)
v41.lag = table.freeze({
	["fps"] = 25,
	["windowS"] = 5,
	["graceS"] = 10,
	["windows"] = 2
})
v37.flowers = v40(v41)
v37.wardGarden = table.freeze({
	["at"] = nil,
	["size"] = 24,
	["kerb"] = nil,
	["kerbMaterial"] = "SmoothPlastic",
	["arms"] = "WHITE",
	["eye"] = "RED",
	["model"] = "HyacinthBand",
	["at"] = table.freeze({ 0, 0 }),
	["kerb"] = v3.kerbInk
})
v37.wreath = table.freeze({
	["count"] = 10,
	["radius"] = 3,
	["y"] = 3,
	["cultivars"] = nil,
	["cultivars"] = table.freeze({ "WHITE", "RED" })
})
v37.wild = table.freeze({
	["seed"] = 31,
	["tuft"] = nil,
	["bloom"] = nil,
	["blooms"] = 2,
	["lawnShare"] = 0.4,
	["fenceGap"] = 2,
	["radius"] = 200,
	["cultivarShare"] = 0.6,
	["wildColors"] = nil,
	["tuft"] = table.freeze({ 1.6, 0.35, 1.2 }),
	["bloom"] = table.freeze({ 0.7, 0.25, 0.7 }),
	["wildColors"] = table.freeze({ v3.wildYellow, v3.wildViolet, v3.wildWhite })
})
v37.drifts = table.freeze({
	["seed"] = 47,
	["clumps"] = nil,
	["spread"] = 2.6,
	["apart"] = 1.2,
	["mixShare"] = 0.25,
	["lawnShare"] = 0.35,
	["band"] = nil,
	["outMost"] = 10,
	["gateGap"] = 30,
	["rangeGap"] = 2,
	["clumps"] = table.freeze({ 3, 5 }),
	["band"] = table.freeze({ 3, 7.5 })
})
local v44 = table.freeze
local v45 = {
	["seed"] = 23,
	["kinds"] = nil,
	["tint"] = "meadow",
	["scale"] = nil,
	["spacing"] = 10,
	["fenceGap"] = 14,
	["perimeterGap"] = 12,
	["partsEach"] = 8,
	["corners"] = nil,
	["outcrop"] = "Outcrop",
	["kinds"] = table.freeze({
		table.freeze({
			["kind"] = "OakM",
			["weight"] = 0.35
		}),
		table.freeze({
			["kind"] = "OakL",
			["weight"] = 0.2
		}),
		table.freeze({
			["kind"] = "PineM",
			["weight"] = 0.2
		}),
		table.freeze({
			["kind"] = "PineL",
			["weight"] = 0.15
		}),
		table.freeze({
			["kind"] = "OakS",
			["weight"] = 0.1
		})
	}),
	["scale"] = table.freeze({ 0.95, 1.35 }),
	["corners"] = table.freeze({
		["at"] = nil,
		["kind"] = "OakL",
		["scale"] = 1.1,
		["at"] = table.freeze({
			{ 108, -66 },
			{ 108, 66 },
			{ -108, -66 },
			{ -108, 66 }
		})
	})
}
v37.trees = v44(v45)
v37.tiers = v35
v37.slice = table.freeze({
	["models"] = 16,
	["ms"] = 1.5
})
local v46 = v36(v37)
local v47 = table.freeze({
	["cameras"] = table.freeze({
		{
			-48,
			34,
			-16.3,
			0,
			1
		},
		{
			48,
			34,
			-16.3,
			0,
			1
		},
		{
			-48,
			34,
			16.3,
			0,
			-1
		},
		{
			48,
			34,
			16.3,
			0,
			-1
		},
		{
			116.9,
			28.5,
			-21,
			-1,
			0.2
		},
		{
			116.9,
			28.5,
			21,
			-1,
			-0.2
		}
	}),
	["speakers"] = table.freeze({
		{
			-48,
			30.5,
			-16.3,
			0,
			1
		},
		{
			48,
			30.5,
			-16.3,
			0,
			1
		},
		{
			-48,
			30.5,
			16.3,
			0,
			-1
		},
		{
			48,
			30.5,
			16.3,
			0,
			-1
		},
		{
			-79.4,
			30,
			-26.2,
			1,
			0
		},
		{
			-79.4,
			30,
			26.2,
			1,
			0
		}
	}),
	["camera"] = table.freeze({
		["rangeStuds"] = 120,
		["coneDeg"] = 130,
		["loseRangeMult"] = 1.12,
		["loseConeDeg"] = 8,
		["sweepDeg"] = 45,
		["sweepPeriodS"] = 12,
		["idlePitchDeg"] = -22,
		["pitchMinDeg"] = -72,
		["pitchMaxDeg"] = 18,
		["springHz"] = 3,
		["springDamping"] = 0.8,
		["maxYawRateDeg"] = 90,
		["reacquireS"] = 4,
		["droopPitchDeg"] = -78,
		["droopDamping"] = 0.35,
		["poseEpsilonRad"] = 0.0006,
		["hz"] = 30,
		["tallyOffMix"] = 0.12
	}),
	["speaker"] = table.freeze({
		["ledHz"] = 2,
		["ledOffMix"] = 0.18
	})
})
local v48 = table.freeze({
	["key"] = table.freeze({}),
	["shadowTiers"] = table.freeze({
		["High"] = true,
		["Mid"] = true
	}),
	["minorOffTiers"] = table.freeze({
		["Low"] = true,
		["Potato"] = true
	})
})
local v49 = table.freeze({
	["gantry"] = nil,
	["stripe"] = 1.2,
	["line"] = 0.3,
	["gantry"] = table.freeze({
		["z"] = 32,
		["width"] = 9,
		["height"] = 24,
		["bottom"] = 12,
		["ward"] = 6.4
	})
})
local v50 = table.freeze({
	["size"] = 4,
	["spots"] = nil,
	["spots"] = table.freeze({
		{
			104,
			-34,
			1,
			-8
		},
		{
			99.5,
			-38.5,
			1,
			30
		}
	})
})
local v51 = table.freeze({
	{
		["at"] = nil,
		["sound"] = "IntakeHum",
		["range"] = 70,
		["at"] = { 124, 8, 0 }
	},
	{
		["at"] = nil,
		["sound"] = "IntakeHum",
		["range"] = 60,
		["at"] = { 0, 9, -42 }
	},
	{
		["at"] = nil,
		["sound"] = "IntakeHum",
		["range"] = 60,
		["at"] = { -82, 22, 0 }
	}
})
local v52 = table.freeze
local v53 = {
	["title"] = "THE TRIALS",
	["hall"] = "INTAKE 07",
	["live"] = "LIVE",
	["forming"] = "CONTESTANTS FORMING",
	["waiting"] = "AWAITING CONTESTANTS",
	["selected"] = "CONTESTANTS SELECTED",
	["launch"] = "LAUNCH IN",
	["offline"] = "MATCHMAKING OFFLINE",
	["online"] = "MATCHMAKING ONLINE",
	["present"] = "PRESENT",
	["queued"] = "QUEUED",
	["linkOnline"] = "ONLINE",
	["linkOffline"] = "OFFLINE",
	["time"] = "TIME",
	["slogans"] = table.freeze({
		"PRESENT YOURSELF. BE COUNTED.",
		"TWENTY-FOUR ENTER. ONE IS RECORDED.",
		"STAND STILL. YOU ARE BEING MEASURED.",
		"THE CONSTRUCT REMEMBERS EVERY NUMBER.",
		"SURVIVAL IS PERMITTED.",
		"THE WARDBLOOM GROWS WHERE IT IS PLANTED.",
		"NAMES ARE NOT REQUIRED. NUMBERS ARE SUFFICIENT.",
		"THE CONSTRUCT THANKS YOU FOR YOUR PARTICIPATION."
	}),
	["sloganS"] = 9,
	["sloganEvery"] = 4,
	["sloganSlideS"] = 0.4,
	["typeCps"] = 28,
	["sloganSize"] = 32,
	["sloganMaxSize"] = 46,
	["sloganAdvance"] = 0.55,
	["sloganChars"] = 58,
	["sloganBand"] = 82,
	["captionSize"] = 44,
	["footerSize"] = 56,
	["seed"] = 7,
	["refreshS"] = 0.1,
	["blinkHz"] = 1,
	["cells"] = 24,
	["scanPitch"] = 6,
	["header"] = table.freeze({
		["y"] = 52,
		["right"] = 1116,
		["hallSize"] = 22,
		["clockSize"] = 38,
		["gap"] = 16
	}),
	["left"] = table.freeze({
		["count"] = nil,
		["caption"] = nil,
		["cell"] = nil,
		["right"] = 576,
		["count"] = table.freeze({
			["x"] = 36,
			["y"] = 118,
			["w"] = 540,
			["h"] = 148,
			["max"] = 140
		}),
		["caption"] = table.freeze({
			["x"] = 44,
			["y"] = 266,
			["w"] = 532
		}),
		["cell"] = table.freeze({
			["x"] = 44,
			["y"] = 318,
			["w"] = 18,
			["h"] = 28,
			["gap"] = 4
		})
	}),
	["footerTop"] = 362,
	["register"] = table.freeze({
		["title"] = "REGISTER",
		["wins"] = "WINS",
		["of"] = "OF",
		["you"] = "YOU",
		["rows"] = 6,
		["columns"] = 1,
		["pageS"] = 8,
		["nameMax"] = 15,
		["refreshS"] = 1,
		["pane"] = nil,
		["titleSize"] = 30,
		["titleW"] = 220,
		["titleBand"] = 36,
		["rule"] = 2,
		["labelSize"] = 24,
		["textSize"] = 36,
		["rowHeight"] = 39,
		["column"] = 492,
		["inset"] = 12,
		["rankW"] = 46,
		["winsW"] = 68,
		["gap"] = 12,
		["advance"] = 0.6,
		["pane"] = table.freeze({
			["x"] = 600,
			["y"] = 76,
			["w"] = 516,
			["h"] = 276,
			["stroke"] = 2,
			["transparency"] = 0.55
		})
	})
}
local v54 = v52(v53)
local v_u_55 = {
	[2] = 6.2,
	[5] = 6.6,
	[8] = 7.5
}
local function v61(p56, p57, p58) -- name: voiceLine
	-- upvalues: (copy) v_u_1, (copy) v_u_55
	local v59 = v_u_1.voice[p56]
	local v60 = v_u_55[p56]
	return table.freeze({
		["sound"] = string.format("IntakeVoice%02d", p56),
		["seconds"] = v60 or (not v59 and 0 or v59.seconds),
		["finish"] = v60,
		["text"] = p57,
		["captions"] = table.freeze(p58)
	})
end
local v62 = table.freeze({
	v61(1, "Welcome to the Intake, contestant. Please make yourself comfortable. You will be called very soon.", { "WELCOME TO THE INTAKE, CONTESTANT.", "PLEASE MAKE YOURSELF COMFORTABLE.", "YOU WILL BE CALLED VERY SOON." }),
	v61(2, "Twenty-four contestants enter the Trials. One is recorded as the victor.", { "TWENTY-FOUR CONTESTANTS ENTER THE TRIALS.", "ONE IS RECORDED AS THE VICTOR." }),
	v61(3, "When your tube rises, look to the Ward at the centre. Its chests are the richest. Its crowds are too.", { "WHEN YOUR TUBE RISES, LOOK TO THE WARD AT THE CENTRE.", "ITS CHESTS ARE THE RICHEST. ITS CROWDS ARE TOO." }),
	v61(4, "Every chest is a gift from the Construct. The rarest gifts take a little longer to unwrap.", { "EVERY CHEST IS A GIFT FROM THE CONSTRUCT.", "THE RAREST GIFTS TAKE A LITTLE LONGER TO UNWRAP." }),
	v61(5, "Your compass always points to the nearest contestant. You are never alone out there.", { "YOUR COMPASS ALWAYS POINTS TO THE NEAREST CONTESTANT.", "YOU ARE NEVER ALONE OUT THERE." }),
	v61(6, "After eight minutes, the survivors are invited into the Pit. Attendance is mandatory.", { "AFTER EIGHT MINUTES,", "THE SURVIVORS ARE INVITED INTO THE PIT.", "ATTENDANCE IS MANDATORY." }),
	v61(7, "Two may enter as one. Choose Party to pick a partner. Partners enter the Trials together.", { "TWO MAY ENTER AS ONE.", "CHOOSE PARTY TO PICK A PARTNER.", "PARTNERS ENTER THE TRIALS TOGETHER." }),
	v61(8, "Before you are called, choose your kit. Every role is valued. Every role is watched.", { "BEFORE YOU ARE CALLED, CHOOSE YOUR KIT.", "EVERY ROLE IS VALUED. EVERY ROLE IS WATCHED." }),
	v61(9, "The fallen are collected promptly by our drones. There is no need to wait for them.", { "THE FALLEN ARE COLLECTED PROMPTLY BY OUR DRONES.", "THERE IS NO NEED TO WAIT FOR THEM." }),
	v61(10, "Hide in the bushes. Climb the trees. Set your traps. We will still see you. We are so proud.", { "HIDE IN THE BUSHES. CLIMB THE TREES. SET YOUR TRAPS.", "WE WILL STILL SEE YOU. WE ARE SO PROUD." }),
	v61(11, "The Wardbloom grows only where it is planted. So do you. Remember to do your part to support the Construct!", { "THE WARDBLOOM GROWS ONLY WHERE IT IS PLANTED.", "SO DO YOU.", "REMEMBER TO DO YOUR PART TO SUPPORT THE CONSTRUCT!" }),
	v61(12, "Thank you for your patience. Thank you for your obedience. Thank you for your participation.", { "THANK YOU FOR YOUR PATIENCE.", "THANK YOU FOR YOUR OBEDIENCE.", "THANK YOU FOR YOUR PARTICIPATION." })
})
local v63 = table.freeze
local v64 = {
	["periodS"] = 180,
	["offsetS"] = 20,
	["seed"] = 11,
	["chime"] = "IntakeChime",
	["chimeLeadS"] = 1.1,
	["flatGain"] = 0.35,
	["nearest"] = 2,
	["welcome"] = nil,
	["rotation"] = nil,
	["idle"] = nil,
	["wordsPerS"] = 2.4,
	["padS"] = 0.6,
	["typeCps"] = 45,
	["shutterS"] = 0.35,
	["minHoldS"] = 0.9,
	["captionMax"] = 56,
	["duck"] = "announce",
	["lines"] = nil,
	["remember"] = "REMEMBER TO DO YOUR PART TO SUPPORT THE CONSTRUCT!",
	["cutFadeS"] = 0.15,
	["welcome"] = table.freeze({
		["line"] = 1,
		["delayS"] = 16,
		["clearS"] = 20
	}),
	["rotation"] = table.freeze({
		["lines"] = table.freeze({
			2,
			3,
			4,
			5,
			6,
			7,
			9,
			10,
			11,
			12
		})
	}),
	["idle"] = table.freeze({
		["afterS"] = 20,
		["moveStuds"] = 1.5
	}),
	["lines"] = v62
}
local v65 = v63(v64)
local v66 = table.freeze
local v67 = {
	["lighting"] = nil,
	["backlitClockTime"] = 14.5,
	["atmosphere"] = nil,
	["grade"] = nil,
	["bloom"] = nil,
	["sunRays"] = nil,
	["sunRaysOffTiers"] = nil,
	["clouds"] = nil,
	["potato"] = nil,
	["lighting"] = table.freeze({
		["Brightness"] = 2.6,
		["Ambient"] = "#5E6779",
		["OutdoorAmbient"] = "#9AABC4",
		["ColorShift_Top"] = "#FFF8EC",
		["ColorShift_Bottom"] = "#000000",
		["EnvironmentDiffuseScale"] = 1,
		["EnvironmentSpecularScale"] = 0.6,
		["ExposureCompensation"] = 0,
		["ClockTime"] = 10.5
	}),
	["atmosphere"] = table.freeze({
		["Density"] = 0.26,
		["Offset"] = 0.25,
		["Color"] = "#C6E0F3",
		["Decay"] = "#6F9ACC",
		["Glare"] = 0.2,
		["Haze"] = 1.35
	}),
	["grade"] = table.freeze({
		["Brightness"] = 0.025,
		["Contrast"] = 0.09,
		["Saturation"] = 0.04,
		["TintColor"] = "#F7FAFF"
	}),
	["bloom"] = table.freeze({
		["Intensity"] = 0.4,
		["Size"] = 24,
		["Threshold"] = 1.7
	}),
	["sunRays"] = table.freeze({
		["Intensity"] = 0.05,
		["Spread"] = 0.55
	}),
	["sunRaysOffTiers"] = table.freeze({
		["Low"] = true,
		["Potato"] = true
	}),
	["clouds"] = table.freeze({
		["Cover"] = 0.35,
		["Density"] = 0.45,
		["Color"] = nil,
		["Color"] = v3.cloud
	}),
	["potato"] = table.freeze({
		["bloom"] = false,
		["shadows"] = false,
		["sunRays"] = false
	})
}
local v68 = v66(v67)
local v69 = table.freeze({
	["hum"] = 1,
	["birds"] = "LobbyBirds",
	["birdsLevel"] = 0.55,
	["wind"] = "LobbyWind",
	["windLevel"] = 0.3,
	["bed"] = "IntakeBed",
	["bedLevel"] = 0.3,
	["bedVoiceLevel"] = 0.8,
	["bedRiseS"] = 0.4,
	["bedFallS"] = 1.2,
	["chirp"] = nil,
	["tubeHum"] = "TubeHum",
	["tubeCharge"] = "TubeCharge",
	["shutter"] = "CameraShutter",
	["selected"] = "SelectedStinger",
	["joined"] = "QueueJoined",
	["cancelled"] = "QueueCancelled",
	["party"] = nil,
	["chirp"] = table.freeze({
		["sound"] = "BirdChirp",
		["minS"] = 8,
		["maxS"] = 16,
		["range"] = 95
	}),
	["party"] = table.freeze({
		["invite"] = "PartyInvite",
		["formed"] = "PartyFormed",
		["left"] = "PartyLeft",
		["declined"] = "PartyDeclined"
	})
})
local v70 = table.freeze
local v71 = {
	["maxSize"] = 4,
	["inviteTtlS"] = 20,
	["maxIncoming"] = 3,
	["declineCooldownS"] = 10,
	["dropGuardS"] = 2,
	["expireEveryS"] = 0.5,
	["ghosts"] = nil,
	["notices"] = nil,
	["reasons"] = nil,
	["ghosts"] = table.freeze({
		["first"] = 1001,
		["last"] = 1099,
		["names"] = nil,
		["names"] = table.freeze({ "ALDER", "BRIAR", "CORA" })
	}),
	["notices"] = table.freeze({
		["sent"] = {
			["title"] = "INVITE SENT",
			["sub"] = "{NAME} HAS 20 SECONDS TO ANSWER",
			["tone"] = "Neutral"
		},
		["declined"] = {
			["title"] = "{NAME} DECLINED",
			["tone"] = "Hazard"
		},
		["expired"] = {
			["title"] = "INVITE EXPIRED",
			["sub"] = "{NAME} DID NOT ANSWER",
			["tone"] = "Neutral"
		},
		["formed"] = {
			["title"] = "PARTY FORMED",
			["sub"] = "YOU QUEUE WITH {NAME} AS RIVALS",
			["tone"] = "Friendly"
		},
		["entered"] = {
			["title"] = "YOU JOINED THE PARTY",
			["sub"] = "YOU ALL QUEUE AS RIVALS",
			["tone"] = "Friendly"
		},
		["joined"] = {
			["title"] = "{NAME} JOINED THE PARTY",
			["sub"] = "YOU ALL QUEUE AS RIVALS",
			["tone"] = "Friendly"
		},
		["left"] = {
			["title"] = "YOU LEFT THE PARTY",
			["sub"] = "YOU QUEUE SOLO NOW",
			["tone"] = "Neutral"
		},
		["memberLeft"] = {
			["title"] = "{NAME} LEFT THE PARTY",
			["tone"] = "Hazard"
		},
		["partnerLeft"] = {
			["title"] = "{NAME} LEFT THE PARTY",
			["sub"] = "YOU QUEUE SOLO NOW",
			["tone"] = "Hazard"
		},
		["closed"] = {
			["title"] = "INVITE CLOSED",
			["sub"] = "{NAME} IS IN ANOTHER PARTY",
			["tone"] = "Neutral"
		},
		["followed"] = {
			["title"] = "{NAME} JOINED YOU",
			["sub"] = "WATCHING YOU \194\183 IN YOUR PARTY NOW",
			["tone"] = "Friendly"
		},
		["watched"] = {
			["title"] = "{NAME} IS WATCHING YOU",
			["sub"] = "YOUR PARTY IS FULL",
			["tone"] = "Neutral"
		},
		["following"] = {
			["title"] = "WATCHING {NAME}",
			["sub"] = "YOU ARE IN THEIR PARTY NOW",
			["tone"] = "Friendly"
		},
		["chasing"] = {
			["title"] = "JOINING {NAME}",
			["sub"] = "TAKING YOU TO THEIR TRIAL",
			["tone"] = "Friendly"
		},
		["unreachable"] = {
			["title"] = "COULD NOT REACH {NAME}",
			["sub"] = "THEIR TRIAL IS FULL OR OVER",
			["tone"] = "Hazard"
		}
	}),
	["reasons"] = table.freeze({
		["Self"] = "THAT IS YOU",
		["NotFound"] = "NOT IN THIS INTAKE",
		["Full"] = "YOU ARE ALREADY IN A PARTY",
		["Taken"] = "ALREADY IN A PARTY",
		["PartyFull"] = "THE PARTY IS FULL",
		["Waiting"] = "WAIT FOR YOUR INVITES",
		["Busy"] = "THEY ARE IN THE QUEUE",
		["Queued"] = "LEAVE THE QUEUE FIRST",
		["Cooldown"] = "WAIT A MOMENT",
		["TooMany"] = "THEY HAVE TOO MANY INVITES",
		["Expired"] = "INVITE EXPIRED",
		["BadRequest"] = "SOMETHING WENT WRONG",
		["TooFast"] = "ONE MOMENT"
	})
}
local v72 = v70(v71)
local v73 = table.freeze
local v74 = {
	["play"] = nil,
	["start"] = nil,
	["pill"] = nil,
	["morph"] = nil,
	["drop"] = nil,
	["stats"] = nil,
	["slot"] = nil,
	["card"] = nil,
	["settings"] = nil,
	["key"] = nil,
	["badge"] = nil,
	["pulse"] = nil,
	["close"] = nil,
	["panel"] = nil,
	["invite"] = nil,
	["partnerTag"] = nil,
	["refreshS"] = 0.25,
	["fillRefreshS"] = 0.1,
	["toastGap"] = 8,
	["addressClear"] = 52,
	["gamepad"] = nil,
	["keys"] = nil,
	["padChips"] = nil,
	["queueChip"] = nil,
	["rejoining"] = nil,
	["failedSub"] = "YOU MAY QUEUE AGAIN",
	["reasons"] = nil,
	["play"] = table.freeze({
		["width"] = 320,
		["height"] = 96,
		["bottom"] = 12,
		["textSize"] = 46,
		["text"] = "PLAY",
		["duo"] = "PLAY TOGETHER",
		["joining"] = "JOINING"
	}),
	["start"] = table.freeze({
		["width"] = 260,
		["height"] = 64,
		["gap"] = 14
	})
}
local v75 = table.freeze
local v76 = {
	["width"] = 600,
	["height"] = 68,
	["bottom"] = 14,
	["cancelWidth"] = 136,
	["cancelHeight"] = 56,
	["duoPrefix"] = "DUO \194\183 ",
	["count"] = nil,
	["count"] = table.freeze({
		["swell"] = 1.12,
		["swellS"] = 0.12,
		["full"] = 1.25,
		["fullS"] = 0.2,
		["flashS"] = 0.15,
		["tick"] = "CoinTick",
		["volume"] = 0.35,
		["pitch"] = nil,
		["everyS"] = 0.08,
		["pitch"] = table.freeze({ 0.9, 1.2 })
	})
}
v74.pill = v75(v76)
v74.morph = table.freeze({
	["growS"] = 0.2,
	["shrinkS"] = 0.14,
	["cancelFrom"] = 0.85,
	["playTo"] = 0.9,
	["playS"] = 0.08,
	["playFrom"] = 0.92,
	["popS"] = 0.16,
	["startFrom"] = 0.9,
	["slotX"] = 24,
	["slotTo"] = 0.6,
	["slotS"] = 0.12,
	["slotFrom"] = 0.8,
	["keyS"] = 0.18
})
v74.drop = table.freeze({
	["text"] = "{N} CONTESTANTS. THE TRIALS BEGIN IN {S}.",
	["minJumpS"] = 5
})
v74.stats = table.freeze({
	["gap"] = 12,
	["width"] = 520,
	["minWidth"] = 300,
	["columnGap"] = 12
})
local v77 = table.freeze
local v78 = {
	["circle"] = 88,
	["ring"] = 3,
	["plus"] = 30,
	["plusBar"] = 4,
	["gap"] = 16,
	["between"] = 8,
	["jumpGap"] = 12,
	["label"] = nil,
	["compactBelow"] = 210,
	["compact"] = nil,
	["inviteWindowS"] = 600,
	["alpha"] = 0.35,
	["seats"] = nil,
	["seatRing"] = 2,
	["chip"] = nil,
	["words"] = nil,
	["label"] = table.freeze({
		["width"] = 110,
		["gap"] = 10,
		["titleSize"] = 22,
		["subSize"] = 18
	}),
	["compact"] = table.freeze({
		["circle"] = 72,
		["label"] = nil,
		["aboveBelow"] = 164,
		["label"] = table.freeze({
			["width"] = 84,
			["size"] = 18,
			["gap"] = 8
		})
	}),
	["seats"] = table.freeze({
		1,
		0.6,
		0.54,
		0.5
	}),
	["chip"] = table.freeze({
		["width"] = 22,
		["height"] = 20,
		["textSize"] = 14
	}),
	["words"] = table.freeze({
		["title"] = "INVITE",
		["sub"] = "PLAY TOGETHER",
		["compactSub"] = "FRIENDS",
		["invited"] = "INVITED",
		["invitedSub"] = "{NAME} \194\183 {N}",
		["invitedManySub"] = "{N} WAITING",
		["partnerSub"] = "YOUR PARTY",
		["compactPartnerSub"] = "PARTY",
		["partyTitle"] = "PARTY OF {N}",
		["partySub"] = "{NAME} +{N}",
		["compactPartyTitle"] = "PARTY",
		["compactPartySub"] = "OF {N}",
		["nameMax"] = 12,
		["compactNameMax"] = 7
	})
}
v74.slot = v77(v78)
v74.card = table.freeze({
	["width"] = 560,
	["height"] = 232,
	["ward"] = 56,
	["flourishS"] = 0.9,
	["pulseS"] = 2.2,
	["duo"] = "SEATED BESIDE {NAME}",
	["party"] = "YOUR PARTY"
})
v74.settings = table.freeze({
	["width"] = 600,
	["rowHeight"] = 60,
	["panelAlpha"] = 0,
	["viewLabel"] = "MATCH VIEW",
	["keys"] = nil,
	["keys"] = table.freeze({
		"sensitivity",
		"master",
		"effects",
		"ambient",
		"interface",
		"music"
	})
})
v74.key = table.freeze({
	["width"] = 212,
	["height"] = 92,
	["gap"] = 16,
	["stickGap"] = 10,
	["topClear"] = 52,
	["corner"] = 10,
	["stroke"] = 2.5,
	["alpha"] = 0.04,
	["art"] = 84,
	["artLeft"] = 6,
	["pop"] = 20,
	["emblem"] = 44,
	["strip"] = 28,
	["labelSize"] = 20,
	["textLeft"] = 96,
	["textRight"] = 8,
	["titleTop"] = 10,
	["titleSize"] = 24,
	["subSize"] = 16,
	["badge"] = nil,
	["chip"] = nil,
	["badge"] = table.freeze({
		["height"] = 22,
		["textSize"] = 15,
		["pad"] = 8,
		["inset"] = 10
	}),
	["chip"] = table.freeze({
		["width"] = 28,
		["height"] = 18,
		["textSize"] = 14,
		["inset"] = 6
	})
})
v74.badge = table.freeze({
	["size"] = 20,
	["offset"] = nil,
	["textSize"] = 13,
	["offset"] = table.freeze({ -6, 6 })
})
v74.pulse = table.freeze({
	["delayS"] = 8,
	["coverWaitS"] = 30,
	["scale"] = 1.06,
	["periodS"] = 0.6,
	["times"] = 3
})
v74.close = table.freeze({
	["face"] = 44,
	["target"] = 56,
	["bar"] = nil,
	["bar"] = table.freeze({ 3, 22 })
})
v74.panel = table.freeze({
	["width"] = 560,
	["maxHeight"] = 440,
	["gutter"] = 24,
	["vgutter"] = 16,
	["titleBand"] = 64,
	["title"] = "PARTY",
	["sub"] = "PARTIES START SIDE BY SIDE \194\183 ONLY ONE WINS",
	["titleSize"] = 28,
	["subSize"] = 13,
	["row"] = 64,
	["headshot"] = 48,
	["nameSize"] = 18,
	["handleSize"] = 13,
	["button"] = nil,
	["wide"] = nil,
	["scrollBar"] = 6,
	["labels"] = nil,
	["button"] = table.freeze({
		["width"] = 120,
		["height"] = 56
	}),
	["wide"] = table.freeze({
		["width"] = 220,
		["height"] = 56
	}),
	["labels"] = table.freeze({
		["yours"] = "YOUR PARTY",
		["invites"] = "INVITES",
		["here"] = "CONTESTANTS IN THIS INTAKE",
		["nobody"] = "NOBODY ELSE IS HERE YET",
		["inviteFriends"] = "INVITE FRIENDS",
		["invite"] = "INVITE",
		["accept"] = "ACCEPT",
		["decline"] = "DECLINE",
		["leave"] = "LEAVE PARTY",
		["leaveLocked"] = "CANCEL THE QUEUE TO LEAVE",
		["invited"] = "INVITED \194\183 {N}",
		["inParty"] = "IN A PARTY",
		["inQueue"] = "IN QUEUE",
		["queuedSolo"] = "LEAVE THE QUEUE TO PARTY UP",
		["you"] = "YOU",
		["friend"] = "FRIEND",
		["full"] = "YOUR PARTY IS FULL"
	})
})
v74.invite = table.freeze({
	["width"] = 480,
	["height"] = 136,
	["gap"] = 8,
	["headshot"] = 64,
	["inset"] = 16,
	["textLeft"] = 92,
	["nameSize"] = 18,
	["nameMax"] = 20,
	["subSize"] = 13,
	["sub"] = "WANTS TO PARTY UP",
	["button"] = nil,
	["bar"] = 4,
	["more"] = "+{N} MORE",
	["button"] = table.freeze({
		["width"] = 140,
		["height"] = 56,
		["gap"] = 12
	})
})
v74.partnerTag = table.freeze({
	["width"] = 128,
	["height"] = 28,
	["up"] = 2.6,
	["maxDistance"] = 140,
	["text"] = "PARTNER",
	["textSize"] = 16
})
v74.gamepad = table.freeze({
	["queue"] = "ButtonY",
	["start"] = "ButtonX",
	["settings"] = "ButtonSelect",
	["party"] = "ButtonR1",
	["class"] = "ButtonL1",
	["close"] = "ButtonB"
})
v74.keys = table.freeze({
	["party"] = "P",
	["class"] = "K",
	["queue"] = "Return"
})
v74.padChips = table.freeze({
	["class"] = "L1"
})
v74.queueChip = table.freeze({
	["text"] = "ENTER",
	["width"] = 58,
	["height"] = 20,
	["textSize"] = 14,
	["inset"] = 8
})
v74.rejoining = table.freeze({
	["TRANSIT FAILED"] = true
})
v74.reasons = table.freeze({
	["Offline"] = "MATCHMAKING OFFLINE",
	["AlreadyQueued"] = "ALREADY IN THE QUEUE",
	["NotReady"] = "MATCHMAKING NOT READY",
	["TooFast"] = "ONE MOMENT",
	["NotAllowed"] = "NOT ALLOWED",
	["NotPublished"] = "NOT AVAILABLE IN THIS BUILD",
	["Disabled"] = "MATCHMAKING DISABLED",
	["Error"] = "SOMETHING WENT WRONG",
	["PartnerBusy"] = "YOUR PARTNER IS NOT READY"
})
local v79 = v73(v74)
local v80 = table.freeze({
	["start"] = table.freeze({ 3, 8 }),
	["leadS"] = table.freeze({ 0.5, 1 }),
	["burst"] = table.freeze({
		35,
		30,
		22,
		13
	}),
	["pause"] = table.freeze({ 0.6, 2.2 }),
	["within"] = table.freeze({ 0.08, 0.3 })
})
local v81 = table.freeze({
	["cover"] = "#000000",
	["text"] = nil,
	["rule"] = nil,
	["ruleTransparency"] = 0.5,
	["ward"] = nil,
	["y"] = 0.49,
	["lineWidth"] = 0.8,
	["lineHeight"] = 0.045,
	["textMin"] = 12,
	["textMax"] = 26,
	["ruleWidth"] = 0.28,
	["ruleGap"] = 14,
	["wardSize"] = 0.08,
	["wardY"] = 0.36,
	["displayOrder"] = 1000,
	["fade"] = nil,
	["lines"] = nil,
	["text"] = v2.ConstructWhite,
	["rule"] = v2.ConcreteWall,
	["ward"] = v2.ConstructWhite,
	["fade"] = table.freeze({
		["coverS"] = 0.35,
		["wordsS"] = 0.15,
		["outS"] = 0.2,
		["liftS"] = 8
	}),
	["lines"] = table.freeze({
		["arena"] = "ENTERING THE TRIALS",
		["lobby"] = "RETURNING TO THE INTAKE"
	})
})
local v82 = table.freeze({
	["role"] = "snowman",
	["y"] = 7,
	["width"] = 5.5,
	["px"] = 46,
	["bob"] = 0.3,
	["bobS"] = 2.4,
	["maxDistance"] = 95,
	["room"] = 14,
	["top"] = 6,
	["barGap"] = 16,
	["barWidth"] = 180,
	["fromChests"] = 1,
	["scaleStep"] = 0.01,
	["lift"] = 4.5
})
return table.freeze({
	["colors"] = v3,
	["signage"] = v4,
	["hall"] = v5,
	["yard"] = v8,
	["marks"] = v9,
	["masts"] = v12,
	["dais"] = v13,
	["screen"] = v14,
	["countdown"] = v15,
	["gantry"] = v16,
	["tubes"] = v17,
	["terrace"] = v18,
	["pens"] = v19,
	["spawns"] = v20,
	["gate"] = v21,
	["fence"] = v24,
	["ground"] = v29,
	["billboards"] = v33,
	["garden"] = v46,
	["devices"] = v47,
	["lights"] = v48,
	["banners"] = v49,
	["crates"] = v50,
	["emitters"] = v51,
	["screenText"] = v54,
	["voice"] = v65,
	["look"] = v68,
	["ambience"] = v69,
	["party"] = v72,
	["hud"] = v79,
	["fill"] = v80,
	["transfer"] = v81,
	["snowmanCard"] = v82,
	["tags"] = table.freeze({
		["camera"] = "SurveillanceCamera",
		["speaker"] = "Speaker",
		["emitter"] = "Emitter",
		["tube"] = "LaunchTube",
		["pad"] = "SpawnPad",
		["keyLight"] = "IntakeKeyLight",
		["minorLight"] = "IntakeMinorLight",
		["billboard"] = "IntakeBillboard",
		["aviation"] = "AviationLight"
	}),
	["modelName"] = "Intake",
	["partBudget"] = 2500
})