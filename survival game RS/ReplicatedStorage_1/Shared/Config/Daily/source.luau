local v1 = require("./Palette")
local v2 = table.freeze
local v3 = {
	["modelName"] = "IntakeDaily",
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
		["x"] = 34,
		["z"] = -15.5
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
			["High"] = 4,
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
		["plateShare"] = 0.7,
		["gap"] = 0.15,
		["y"] = 5.8,
		["maxDistance"] = 140,
		["bandColor"] = nil,
		["inkColor"] = nil,
		["ruleColor"] = "#F2C14E",
		["strokeColor"] = nil,
		["plateColor"] = nil,
		["plateText"] = nil,
		["badge"] = 1,
		["badgeColor"] = nil,
		["badgeInk"] = nil,
		["pulseHz"] = 1.1,
		["pulse"] = 0.12,
		["bandColor"] = v1.SignalRed,
		["inkColor"] = v1.ConstructWhite,
		["strokeColor"] = v1.SignalRedInk,
		["plateColor"] = v1.ConstructInk,
		["plateText"] = v1.Bone,
		["badgeColor"] = v1.HazardAmber,
		["badgeInk"] = v1.ConstructInk
	}),
	["prompt"] = table.freeze({
		["distance"] = 8,
		["action"] = "OPEN",
		["object"] = "DAILY REWARD",
		["key"] = "E",
		["forward"] = 2.7,
		["up"] = 1.6
	})
}
local v4 = v2(v3)
local v5 = table.freeze
local v6 = {
	["padding"] = 22,
	["gap"] = 10,
	["titleBand"] = 62,
	["titleSize"] = 30,
	["subSize"] = 15,
	["footer"] = 46,
	["footSize"] = 15,
	["ruleSize"] = 13,
	["minText"] = 11,
	["addressClear"] = 56,
	["gutter"] = 24,
	["vgutter"] = 24,
	["card"] = nil,
	["colors"] = nil,
	["backdropAlpha"] = 0.45,
	["panelAlpha"] = 0.08,
	["z"] = 40,
	["dots"] = nil,
	["openingWaitS"] = 10,
	["tickS"] = 0.35,
	["coinPack"] = nil,
	["card"] = table.freeze({
		["w"] = 132,
		["minW"] = 100,
		["h"] = 214,
		["wide"] = 1.35,
		["dayH"] = 30,
		["daySize"] = 19,
		["nameSize"] = 13,
		["art"] = 0.74,
		["key"] = nil,
		["corner"] = 8,
		["stroke"] = 1,
		["todayStroke"] = 3,
		["lockedFade"] = 0.45,
		["claimedFade"] = 0.55,
		["key"] = table.freeze({
			["h"] = 46,
			["inset"] = 8,
			["textSize"] = 20
		})
	}),
	["colors"] = table.freeze({
		["card"] = nil,
		["line"] = nil,
		["today"] = nil,
		["claimed"] = nil,
		["locked"] = nil,
		["chest"] = "#E8B53A",
		["coin"] = "#F2C14E",
		["card"] = v1.SootSoft,
		["line"] = v1.Line,
		["today"] = v1.Ember,
		["claimed"] = v1.Good,
		["locked"] = v1.Ash
	}),
	["dots"] = table.freeze({
		["budget"] = 100,
		["alpha"] = 0.62
	}),
	["coinPack"] = table.freeze({
		["worn"] = "coins1",
		["iron"] = "coins1",
		["gilded"] = "coins2",
		["construct"] = "coins4"
	})
}
local v7 = v5(v6)
local v8 = table.freeze({
	["title"] = "DAILY REWARD",
	["day"] = "DAY %d",
	["dayOf"] = "DAY %d OF 7",
	["claim"] = "CLAIM",
	["claiming"] = "...",
	["claimed"] = "ALREADY CLAIMED",
	["coins"] = "%s COINS",
	["ready"] = "A NEW REWARD EVERY DAY",
	["next"] = "NEXT REWARD IN %s",
	["rule"] = "CLAIM WITHIN %dH TO KEEP YOUR STREAK",
	["keyNext"] = "NEXT %s",
	["wait"] = "ONE MOMENT",
	["opening"] = "OPENING ...",
	["plateNext"] = "NEXT %s",
	["toastCoins"] = "+%s COINS",
	["toastSub"] = "DAY %d REWARD",
	["waiting"] = "YOUR CRATE IS WAITING",
	["reasons"] = nil,
	["reasons"] = table.freeze({
		["Claimed"] = "NEXT IN %s",
		["Changed"] = "STREAK RESET: TRY AGAIN",
		["TooFar"] = "GET CLOSER",
		["NotReady"] = "ONE MOMENT",
		["Busy"] = "ONE MOMENT",
		["Offline"] = "TRY AGAIN SOON",
		["Locked"] = "NOT ON THE WAY TO A MATCH",
		["Full"] = "OPEN YOUR CRATES FIRST",
		["NotAllowed"] = "NOT NOW",
		["Error"] = "TRY AGAIN SOON"
	})
})
return table.freeze({
	["source"] = "daily",
	["days"] = 7,
	["rewards"] = nil,
	["firstCooldownS"] = 43200,
	["cooldownS"] = 79200,
	["windowS"] = 172800,
	["mark"] = "daily",
	["reach"] = 16,
	["pollS"] = 2,
	["display"] = nil,
	["menu"] = nil,
	["text"] = nil,
	["rewards"] = table.freeze({
		{
			["kind"] = "crate",
			["tier"] = "worn"
		},
		{
			["kind"] = "crate",
			["tier"] = "iron"
		},
		{
			["kind"] = "crate",
			["tier"] = "gilded"
		},
		{
			["kind"] = "crate",
			["tier"] = "gilded"
		},
		{
			["kind"] = "crate",
			["tier"] = "gilded"
		},
		{
			["kind"] = "crate",
			["tier"] = "gilded"
		},
		{
			["kind"] = "chest",
			["tier"] = "construct"
		}
	}),
	["display"] = v4,
	["menu"] = v7,
	["text"] = v8
})