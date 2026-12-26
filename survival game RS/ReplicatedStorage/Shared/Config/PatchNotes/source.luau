local v1 = require("./Cards")
local v2 = require("./Palette")
local v3 = require("./Present")
local v4 = {}
local v5 = {
	["id"] = "winter26",
	["title"] = "\226\157\132\239\184\143 WINTER UPDATE",
	["from"] = 1797638400,
	["lines"] = nil,
	["more"] = nil,
	["lines"] = {
		{
			["emoji"] = "\240\159\151\186\239\184\143",
			["head"] = "NEW MAP: ICY PEAKS!",
			["text"] = "SLED RUNS \240\159\155\183, A FROZEN LAKE \240\159\167\138 AND FALLING SNOW"
		},
		{
			["emoji"] = "\226\155\132",
			["head"] = "SNOWMAN: LIMITED CLASS!",
			["text"] = "FIGHTS BESIDE YOU, UP TO 3 SNOWBALLS AT ONCE! UNTIL DEC 31 \226\143\179",
			["untilAt"] = nil,
			["untilAt"] = v1.limited.snowman.endsAt
		},
		{
			["emoji"] = "\240\159\145\165",
			["head"] = "CLANS!",
			["text"] = "TEAM UP WITH UP TO 30, EARN A 4-LETTER TAG \240\159\143\183\239\184\143 AND WIN WEEKEND CLAN BATTLES \226\154\148\239\184\143"
		},
		{
			["emoji"] = "\240\159\155\161\239\184\143",
			["head"] = "NEW CLASS: TANK!",
			["text"] = "TAKES LESS DAMAGE AND STARTS ARMOURED \240\159\146\170"
		},
		{
			["emoji"] = "\240\159\165\182",
			["head"] = "SNOWBALLS!",
			["text"] = "FIND THEM, THROW THEM. EVERY HIT SLOWS"
		},
		{
			["emoji"] = "\240\159\147\139",
			["head"] = "A NEW CLASS MENU!",
			["text"] = "EVERY CLASS IN ONE GRID"
		},
		{
			["emoji"] = "\240\159\142\132",
			["head"] = "A WINTRY LOBBY!",
			["text"] = "A FREE PRESENT \240\159\142\129 AT THE TREE EVERY DAY, SNOW AND MUSIC \240\159\142\181",
			["untilAt"] = nil,
			["untilAt"] = v3.endsAt
		},
		{
			["emoji"] = "\240\159\164\171",
			["head"] = "ICY PEAKS HIDES SECRETS...",
			["text"] = "CAN YOU FIND THEM? \240\159\148\141"
		}
	},
	["more"] = {
		["emoji"] = "\240\159\148\167",
		["head"] = "MORE VARIOUS CHANGES & FIXES",
		["text"] = ""
	}
}
__set_list(v4, 1, {v5})
local v6 = table.freeze
local v7 = {
	["updates"] = nil,
	["mark"] = "notes",
	["due"] = "notesdue",
	["idMax"] = 24,
	["pollS"] = 2,
	["auto"] = nil,
	["key"] = nil,
	["notify"] = nil,
	["panel"] = nil,
	["updates"] = v4,
	["auto"] = table.freeze({
		["afterCoverS"] = 6,
		["quietS"] = 2.5,
		["coverWaitS"] = 30,
		["pollS"] = 0.25
	}),
	["key"] = table.freeze({
		["word"] = "UPDATES",
		["textSize"] = 17,
		["em"] = 0.36,
		["padRight"] = 14,
		["gap"] = 8,
		["stroke"] = 1.5,
		["bar"] = 0.08
	}),
	["notify"] = table.freeze({
		["enabled"] = true,
		["word"] = "\240\159\148\148 GET NOTIFICATIONS",
		["textSize"] = 17,
		["keyH"] = 44,
		["keyW"] = 200,
		["band"] = 56,
		["inset"] = 8,
		["optIn"] = nil,
		["optIn"] = table.freeze({
			["recheckS"] = 20,
			["closeWaitS"] = 60
		})
	})
}
local v8 = table.freeze
local v9 = {
	["width"] = 480,
	["margin"] = 12,
	["heightShare"] = 0.9,
	["padding"] = 14,
	["footPad"] = 22,
	["titleBand"] = 46,
	["titleSize"] = 24,
	["rowGap"] = 4,
	["emojiW"] = 32,
	["emojiSize"] = 18,
	["lineSize"] = 16,
	["moreSize"] = 15,
	["scrollBar"] = 5,
	["backdropAlpha"] = 0.45,
	["panelAlpha"] = 0.08,
	["z"] = 44,
	["colors"] = nil,
	["colors"] = table.freeze({
		["accent"] = "#9FD8FF",
		["head"] = nil,
		["text"] = nil,
		["more"] = "#9FD8FF",
		["head"] = v2.Bone,
		["text"] = v2.BoneDim
	})
}
v7.panel = v8(v9)
return v6(v7)