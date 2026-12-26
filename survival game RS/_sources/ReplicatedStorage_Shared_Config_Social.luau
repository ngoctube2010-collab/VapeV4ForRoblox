local v1 = require("./Palette")
local v2 = table.freeze
local v3 = {
	["modelName"] = "IntakeSocial",
	["at"] = nil,
	["faces"] = nil,
	["top"] = 4.6,
	["pedestal"] = nil,
	["crate"] = nil,
	["sparkles"] = nil,
	["label"] = nil,
	["prompt"] = nil,
	["tapReach"] = 14,
	["at"] = table.freeze({
		["x"] = 41,
		["z"] = -20.5
	}),
	["faces"] = table.freeze({
		["x"] = 64,
		["z"] = 0
	}),
	["pedestal"] = table.freeze({
		["size"] = 5,
		["base"] = 1,
		["line"] = 0.12,
		["lineOut"] = 0.06,
		["cap"] = 0.08,
		["capSize"] = 4.7,
		["color"] = nil,
		["lineColor"] = "#E8B53A",
		["capColor"] = nil,
		["color"] = v1.ConcreteWall,
		["capColor"] = v1.ConcreteDark
	}),
	["crate"] = table.freeze({
		["look"] = "gilded",
		["width"] = 4,
		["stepHz"] = 20,
		["near"] = 120,
		["phase"] = 1.3,
		["pick"] = nil,
		["pick"] = table.freeze({
			["grow"] = 0.3
		})
	}),
	["sparkles"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["rate"] = nil,
		["lifetime"] = nil,
		["speed"] = nil,
		["size"] = nil,
		["from"] = "#FFE7A3",
		["to"] = "#E8B53A",
		["rate"] = table.freeze({
			["High"] = 3,
			["Mid"] = 2
		}),
		["lifetime"] = { 1.2, 2 },
		["speed"] = { 1.5, 3 },
		["size"] = { 0.25, 0.4, 0 }
	}),
	["label"] = table.freeze({
		["width"] = 6,
		["band"] = 2.2,
		["plate"] = 0.85,
		["gap"] = 0.15,
		["y"] = 6.2,
		["maxDistance"] = 140,
		["bandColor"] = nil,
		["inkColor"] = nil,
		["ruleColor"] = "#F2C14E",
		["strokeColor"] = nil,
		["plateColor"] = nil,
		["plateText"] = nil,
		["plateWidth"] = 0.86,
		["bandColor"] = v1.SignalRed,
		["inkColor"] = v1.ConstructWhite,
		["strokeColor"] = v1.SignalRedInk,
		["plateColor"] = v1.ConstructInk,
		["plateText"] = v1.Bone
	}),
	["prompt"] = table.freeze({
		["distance"] = 8,
		["action"] = "OPEN",
		["object"] = "FREE CRATE",
		["key"] = "E",
		["forward"] = 2.7,
		["up"] = 1.6
	})
}
local v4 = v2(v3)
local v5 = table.freeze
local v6 = {
	["width"] = 600,
	["padding"] = 20,
	["gap"] = 12,
	["titleBand"] = 58,
	["titleSize"] = 28,
	["art"] = 160,
	["nameSize"] = 15,
	["row"] = nil,
	["claim"] = nil,
	["minText"] = 11,
	["gutter"] = 24,
	["vgutter"] = 24,
	["addressClear"] = 56,
	["corner"] = 8,
	["colors"] = nil,
	["backdropAlpha"] = 0.45,
	["panelAlpha"] = 0.08,
	["z"] = 40,
	["dots"] = nil,
	["openingWaitS"] = 10,
	["favoriteWaitS"] = 90,
	["coinPack"] = "coins2",
	["row"] = table.freeze({
		["h"] = 76,
		["mark"] = 40,
		["titleSize"] = 19,
		["subSize"] = 13,
		["key"] = nil,
		["key"] = table.freeze({
			["w"] = 124,
			["h"] = 48
		})
	}),
	["claim"] = table.freeze({
		["h"] = 56,
		["textSize"] = 22
	}),
	["colors"] = table.freeze({
		["row"] = nil,
		["line"] = nil,
		["done"] = nil,
		["todo"] = nil,
		["accent"] = "#E8B53A",
		["coin"] = "#F2C14E",
		["row"] = v1.SootSoft,
		["line"] = v1.Line,
		["done"] = v1.Good,
		["todo"] = v1.Hostile
	}),
	["dots"] = table.freeze({
		["budget"] = 90,
		["alpha"] = 0.62
	})
}
local v7 = {
	["source"] = "social",
	["tier"] = "gilded",
	["key"] = "likefav-1",
	["fromGames"] = 1,
	["mark"] = "social",
	["reach"] = 16,
	["pollS"] = 2,
	["display"] = nil,
	["menu"] = nil,
	["text"] = nil,
	["display"] = v4,
	["menu"] = v5(v6),
	["text"] = table.freeze({
		["title"] = "FREE GILDED CRATE",
		["titleCoins"] = "FREE COINS",
		["sub"] = "LIKE + FAVORITE",
		["prize"] = "GILDED CRATE",
		["coins"] = "%s COINS",
		["like"] = "LIKE THE GAME",
		["likeSub"] = "TAP LIKE ON THE GAME\'S PAGE",
		["favorite"] = "FAVORITE THE GAME",
		["favoriteSub"] = "TAP FAVORITE TO SAVE IT",
		["favoriteKey"] = "FAVORITE",
		["favoriteDone"] = "SAVED",
		["claim"] = "CLAIM",
		["claiming"] = "...",
		["claimHint"] = "COMPLETE BOTH STEPS",
		["plate"] = "LIKE + FAVORITE",
		["wait"] = "ONE MOMENT",
		["opening"] = "OPENING ...",
		["toastCoins"] = "+%s COINS",
		["toastSub"] = "THANKS FOR THE SUPPORT",
		["waiting"] = "YOUR CRATE IS WAITING",
		["reasons"] = nil,
		["reasons"] = table.freeze({
			["NotDone"] = "COMPLETE BOTH STEPS",
			["Claimed"] = "ALREADY CLAIMED",
			["Hidden"] = "NOT NOW",
			["TooFar"] = "GET CLOSER",
			["NotReady"] = "ONE MOMENT",
			["Busy"] = "ONE MOMENT",
			["Offline"] = "TRY AGAIN SOON",
			["Locked"] = "NOT ON THE WAY TO A MATCH",
			["Full"] = "OPEN YOUR CRATES FIRST",
			["NotAllowed"] = "NOT NOW",
			["Failed"] = "FAVORITE DID NOT GO THROUGH",
			["Error"] = "TRY AGAIN SOON"
		})
	})
}
return table.freeze(v7)