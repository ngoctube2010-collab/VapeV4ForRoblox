local v1 = require("./Palette")
local v2 = {}
local v3 = {
	["modelName"] = "IntakeCrate",
	["at"] = nil,
	["faces"] = nil,
	["top"] = 6.6,
	["plinth"] = nil,
	["plaque"] = nil,
	["pool"] = nil,
	["box"] = nil,
	["mouth"] = nil,
	["lid"] = nil,
	["cards"] = nil,
	["glow"] = "EPIC",
	["beams"] = nil,
	["sparkles"] = nil,
	["detail"] = nil,
	["pick"] = nil,
	["prompt"] = nil,
	["tapReach"] = 30,
	["fromGames"] = 1,
	["stepHz"] = 30,
	["words"] = nil,
	["at"] = {
		["x"] = 27.5,
		["z"] = 19
	},
	["faces"] = {
		["x"] = 64,
		["z"] = 0
	},
	["plinth"] = {
		["size"] = 6,
		["base"] = 1,
		["line"] = 0.1,
		["lineOut"] = 0.05,
		["cap"] = 0.25,
		["capSize"] = 5.6,
		["color"] = nil,
		["lineColor"] = nil,
		["capColor"] = nil,
		["color"] = v1.ConcreteWall,
		["lineColor"] = v1.HazardAmber,
		["capColor"] = v1.Steel
	},
	["plaque"] = {
		["width"] = 5.6,
		["height"] = 0.96,
		["depth"] = 0.06,
		["color"] = nil,
		["maxDistance"] = 34,
		["pixelsPerStud"] = 50,
		["title"] = 0.44,
		["price"] = 0.36,
		["titleColor"] = nil,
		["priceColor"] = "#E8B53A",
		["dimColor"] = nil,
		["color"] = v1.SteelDeck,
		["titleColor"] = v1.Bone,
		["dimColor"] = v1.BoneDim
	},
	["pool"] = {
		["size"] = 5,
		["height"] = 0.05,
		["transparency"] = 0.45
	},
	["box"] = {
		["width"] = 4.6,
		["height"] = 1.46,
		["depth"] = 3,
		["post"] = 0.34,
		["rim"] = 0.24,
		["rimDepth"] = 0.26,
		["foot"] = 0.22,
		["seams"] = 2,
		["seam"] = 0.1,
		["lock"] = 0.9,
		["lockDepth"] = 0.14,
		["keyhole"] = nil,
		["keyhole"] = { 0.18, 0.36, 0.05 }
	},
	["mouth"] = {
		["inset"] = 0.3,
		["height"] = 0.08,
		["transparency"] = 0.2
	},
	["lid"] = {
		["thick"] = 0.42,
		["open"] = 100,
		["strap"] = 0.34,
		["edge"] = 0.22,
		["edgeOut"] = 0.1,
		["inner"] = 0.35,
		["innerInset"] = 0.3
	},
	["cards"] = {
		["size"] = nil,
		["face"] = nil,
		["tilt"] = 18,
		["spread"] = 1.15,
		["y"] = nil,
		["behind"] = 0.3,
		["bob"] = 0.2,
		["bobHz"] = 0.33,
		["diamond"] = 0.45,
		["diamondDepth"] = 0.16,
		["pale"] = nil,
		["rarity"] = nil,
		["size"] = { 1.6, 2.2, 0.1 },
		["face"] = { 1.4, 2, 0.14 },
		["y"] = { 4.15, 4.45, 4.15 },
		["pale"] = { "#BFE0FF", "#FFF1B8", "#E3C8FF" },
		["rarity"] = { "RARE", "LEGENDARY", "EPIC" }
	},
	["beams"] = {
		["top"] = 64,
		["lean"] = 5,
		["sway"] = 3,
		["periodS"] = 10,
		["width0"] = 1,
		["width1"] = 3.2,
		["transparency"] = nil,
		["lightEmission"] = 0.6,
		["brightness"] = 2,
		["shine"] = nil,
		["count"] = nil,
		["sweep"] = nil,
		["order"] = nil,
		["transparency"] = {
			{ 0, 0.6 },
			{ 0.27, 0.6 },
			{ 0.4, 0.45 },
			{ 1, 1 }
		},
		["shine"] = {
			["peak"] = 6,
			["s"] = 1.2,
			["emit"] = 8
		},
		["count"] = {
			["High"] = 3,
			["Mid"] = 3,
			["Low"] = 3,
			["Potato"] = 1
		},
		["sweep"] = {
			["High"] = true,
			["Mid"] = true
		},
		["order"] = {
			{
				["rarity"] = "RARE",
				["side"] = 1
			},
			{
				["rarity"] = "LEGENDARY",
				["side"] = 0
			},
			{
				["rarity"] = "EPIC",
				["side"] = -1
			}
		}
	},
	["sparkles"] = {
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["rate"] = nil,
		["lifetime"] = nil,
		["speed"] = nil,
		["size"] = nil,
		["from"] = "#E8B53A",
		["to"] = "#A35BE6",
		["rate"] = {
			["High"] = 6,
			["Mid"] = 3
		},
		["lifetime"] = { 1.2, 2 },
		["speed"] = { 2, 4 },
		["size"] = { 0.3, 0.5, 0 }
	},
	["detail"] = {
		["High"] = true,
		["Mid"] = true,
		["Low"] = false,
		["Potato"] = false
	},
	["pick"] = {
		["width"] = 6.2,
		["height"] = 7,
		["depth"] = 6.2
	},
	["prompt"] = {
		["distance"] = 12,
		["action"] = "VIEW",
		["key"] = "E"
	},
	["words"] = {
		["title"] = "CARD CHEST",
		["price"] = "R$ {N}",
		["first"] = "R$ {N} \194\183 YOUR FIRST CHEST",
		["notForSale"] = "NOT FOR SALE YET",
		["object"] = "{TITLE} \194\183 {PRICE}"
	}
}
v2.crate = v3
local v4 = {
	["radius"] = 120,
	["variants"] = nil,
	["classWord"] = nil,
	["throttle"] = nil,
	["timeline"] = nil,
	["size"] = nil,
	["proportion"] = nil,
	["ball"] = nil,
	["bestScale"] = nil,
	["card"] = nil,
	["fan"] = nil,
	["row"] = nil,
	["beam"] = nil,
	["beamAlpha"] = 0.25,
	["beamGap"] = nil,
	["ray"] = nil,
	["budget"] = nil,
	["beamReach"] = 120,
	["sound"] = nil,
	["spot"] = nil,
	["dust"] = nil,
	["cutS"] = 0.2,
	["label"] = nil,
	["words"] = nil,
	["folder"] = "IntakeShows",
	["variants"] = {
		["coins"] = false,
		["cards"] = true
	},
	["classWord"] = {
		["coins"] = false,
		["cards"] = true
	},
	["throttle"] = {
		["gapS"] = 4,
		["holdS"] = 6,
		["window"] = 4,
		["perWindow"] = 8,
		["tickS"] = 0.25
	}
}
local v5 = {
	["drop"] = 0.25,
	["dropHeight"] = 3,
	["land"] = 0.08,
	["dip"] = 0.12,
	["shakeEnd"] = 1.15,
	["shake"] = nil,
	["hops"] = nil,
	["hop"] = 0.18,
	["hopS"] = 0.12,
	["tellAt"] = 0.6,
	["burstLid"] = 0.12,
	["lidOpen"] = 110,
	["ballS"] = 0.35,
	["ringS"] = 0.5,
	["ring"] = nil,
	["raysS"] = 0.4,
	["dealAt"] = 1.2,
	["dealGap"] = 0.12,
	["rise"] = 0.45,
	["overshoot"] = 0.05,
	["labelAt"] = 0.25,
	["hold"] = 3,
	["bigHold"] = 2.2,
	["fade"] = 0.4,
	["bob"] = 0.12,
	["bobHz"] = 0.5,
	["beamRise"] = 0.2,
	["popS"] = 0.15,
	["pop"] = 1.3,
	["crate"] = nil,
	["plain"] = nil,
	["shake"] = {
		["from"] = 2,
		["degrees"] = 9,
		["hz"] = 18
	},
	["hops"] = { 0.65, 0.95 },
	["ring"] = {
		["from"] = 2,
		["to"] = 10
	},
	["crate"] = {
		["shakeEnd"] = 1,
		["tellAt"] = 0.45,
		["fountainGap"] = 0.06,
		["fountainS"] = 0.9,
		["stacksAfter"] = 0.2,
		["hold"] = 1.95,
		["arc"] = nil,
		["out"] = nil,
		["arc"] = { 6, 9 },
		["out"] = { 3, 5 }
	},
	["plain"] = {
		["appear"] = 0.15,
		["open"] = 0.3,
		["ballS"] = 0.3,
		["ball"] = 3,
		["ballAlpha"] = 0.6,
		["beamIn"] = 0.2,
		["small"] = 2.5,
		["big"] = 3.5,
		["fade"] = 0.4
	}
}
v4.timeline = v5
v4.size = {
	["worn"] = 3.2,
	["iron"] = 3.4,
	["gilded"] = 3.6,
	["construct"] = 3.8,
	["crate"] = 4
}
v4.proportion = {
	["height"] = 0.46,
	["depth"] = 0.65,
	["lid"] = 0.13
}
v4.ball = {
	["COMMON"] = 5,
	["RARE"] = 6,
	["EPIC"] = 8,
	["LEGENDARY"] = 10
}
v4.bestScale = {
	["COMMON"] = 1.2,
	["RARE"] = 1.2,
	["EPIC"] = 1.35,
	["LEGENDARY"] = 1.5
}
v4.card = {
	["width"] = 1,
	["height"] = 1.4,
	["depth"] = 0.06,
	["border"] = 0.08
}
v4.fan = {
	["degrees"] = 30,
	["gapDegrees"] = 10,
	["low"] = 4.5,
	["high"] = 6.5,
	["best"] = 7,
	["radius"] = 4
}
v4.row = {
	["up"] = 4.8,
	["bestUp"] = 5.1,
	["gap"] = 0.2
}
v4.beam = {
	["EPIC"] = {
		["width"] = 1.2,
		["height"] = 40,
		["s"] = 1.8
	},
	["LEGENDARY"] = {
		["width"] = 1.8,
		["height"] = 64,
		["s"] = 2.4,
		["ring"] = 18,
		["ringS"] = 0.6
	}
}
v4.beamGap = {
	["low"] = 3.4,
	["over"] = 0.4
}
v4.ray = {
	["width"] = 0.15,
	["length"] = 4,
	["reach"] = 3
}
v4.budget = {
	["High"] = {
		["live"] = 4,
		["full"] = 90,
		["cards"] = 5,
		["fountain"] = 12,
		["rays"] = 8,
		["particles"] = true,
		["beamOnly"] = true
	},
	["Mid"] = {
		["live"] = 3,
		["full"] = 75,
		["cards"] = 5,
		["fountain"] = 8,
		["rays"] = 6,
		["particles"] = true,
		["beamOnly"] = true
	},
	["Low"] = {
		["live"] = 2,
		["full"] = 60,
		["cards"] = 3,
		["fountain"] = 5,
		["rays"] = 0,
		["particles"] = false,
		["beamOnly"] = false
	},
	["Potato"] = {
		["live"] = 1,
		["full"] = 45,
		["cards"] = 3,
		["fountain"] = 3,
		["rays"] = 0,
		["particles"] = false,
		["beamOnly"] = false
	}
}
v4.sound = {
	["nearest"] = 2,
	["open"] = "LobbyChestOpen",
	["card"] = "LobbyCardClick",
	["loud"] = nil,
	["loud"] = {
		["EPIC"] = true,
		["LEGENDARY"] = true
	}
}
v4.spot = {
	["ahead"] = 2.8,
	["probe"] = 3,
	["down"] = 10,
	["fallback"] = 3
}
v4.dust = {
	["texture"] = "rbxasset://textures/particles/smoke_main.dds",
	["emit"] = 6
}
v4.label = {
	["y"] = 7.8,
	["big"] = 18,
	["title"] = 15,
	["name"] = 13,
	["nameMax"] = 14,
	["full"] = 45,
	["gone"] = 65,
	["width"] = 170,
	["height"] = 64,
	["plate"] = nil,
	["plateAlpha"] = 0.45,
	["corner"] = 4,
	["padY"] = 4,
	["padX"] = 8,
	["step"] = 0.1,
	["em"] = 0.56,
	["forward"] = 1.5,
	["minText"] = 9,
	["nameColor"] = nil,
	["plate"] = v1.Soot,
	["nameColor"] = v1.Bone
}
v4.words = {
	["big"] = "{RARITY} \194\183 {CLASS}",
	["bigPlain"] = "{RARITY}",
	["crate"] = nil,
	["ellipsis"] = "\226\128\166",
	["crate"] = {
		["cards"] = "CARD CHEST",
		["coins"] = "THE CONSTRUCT PROVIDES"
	}
}
v2.show = v4
return v2