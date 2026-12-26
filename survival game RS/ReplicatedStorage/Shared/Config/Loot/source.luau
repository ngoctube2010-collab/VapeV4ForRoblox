require("../Types/Items")
require("../Types/Chest")
local v1 = {
	["scavenger"] = {
		["minLevel"] = 12,
		["counts"] = nil,
		["counts"] = {
			["arrow"] = 1.75,
			["barbed_arrow"] = 1.75,
			["fire_arrow"] = 1.75,
			["dart"] = 1.75,
			["venom_dart"] = 1.75
		}
	}
}
local v2 = {
	["standard"] = {
		["slots"] = nil,
		["luck"] = 0.8,
		["slots"] = { 2, 3 }
	},
	["cornucopia"] = {
		["slots"] = nil,
		["luck"] = 1.5,
		["big"] = true,
		["slots"] = { 3, 5 }
	},
	["landmark"] = {
		["slots"] = nil,
		["luck"] = 1.3,
		["slots"] = { 3, 4 }
	},
	["cache"] = {
		["slots"] = nil,
		["luck"] = 2.5,
		["minTier"] = "RARE",
		["big"] = true,
		["luckCap"] = nil,
		["slots"] = { 4, 5 },
		["luckCap"] = {
			["LEGENDARY"] = 2.2,
			["SECRET"] = 1.8
		}
	},
	["vault"] = {
		["slots"] = nil,
		["luck"] = 4,
		["minTier"] = "EPIC",
		["big"] = true,
		["luckCap"] = nil,
		["slots"] = { 5, 5 },
		["luckCap"] = {
			["LEGENDARY"] = 3,
			["SECRET"] = 2.5
		}
	},
	["satchel"] = {
		["slots"] = nil,
		["luck"] = 1,
		["slots"] = { 0, 0 }
	},
	["supply"] = {
		["slots"] = nil,
		["luck"] = 3,
		["minTier"] = "EPIC",
		["floorTier"] = "UNCOMMON",
		["big"] = true,
		["slots"] = { 5, 6 }
	}
}
return {
	["tiers"] = nil,
	["entries"] = nil,
	["staged"] = nil,
	["roleEntries"] = nil,
	["roleCounts"] = nil,
	["kinds"] = nil,
	["mix"] = nil,
	["solver"] = nil,
	["restockLuck"] = 2,
	["duplicateClassRerolls"] = 3,
	["tiers"] = {
		{
			["tier"] = "COMMON",
			["from"] = 1,
			["color"] = "#B8B4A8",
			["counter"] = false,
			["showOneIn"] = false
		},
		{
			["tier"] = "UNCOMMON",
			["from"] = 25,
			["color"] = "#6FBF5A",
			["counter"] = false,
			["showOneIn"] = false
		},
		{
			["tier"] = "RARE",
			["from"] = 60,
			["color"] = "#4D9DE0",
			["counter"] = true,
			["showOneIn"] = true
		},
		{
			["tier"] = "EPIC",
			["from"] = 300,
			["color"] = "#A86BE0",
			["counter"] = true,
			["showOneIn"] = true
		},
		{
			["tier"] = "LEGENDARY",
			["from"] = 2000,
			["color"] = "#E8B53A",
			["counter"] = true,
			["showOneIn"] = true
		},
		{
			["tier"] = "SECRET",
			["from"] = 10000,
			["color"] = "#FF2D55",
			["counter"] = true,
			["showOneIn"] = true,
			["luckPower"] = 3
		}
	},
	["entries"] = {
		{
			["item"] = "berries",
			["count"] = 2,
			["target"] = 16.56
		},
		{
			["item"] = "apple",
			["count"] = 2,
			["target"] = 17.38
		},
		{
			["item"] = "stone_sword",
			["count"] = 1,
			["target"] = 17.38
		},
		{
			["item"] = "wooden_spear",
			["count"] = 1,
			["target"] = 18.47
		},
		{
			["item"] = "leather_cap",
			["count"] = 1,
			["target"] = 18.47
		},
		{
			["item"] = "stone_dagger",
			["count"] = 1,
			["target"] = 19.55
		},
		{
			["item"] = "bread",
			["count"] = 1,
			["target"] = 19.55
		},
		{
			["item"] = "leather_tunic",
			["count"] = 1,
			["target"] = 19.55
		},
		{
			["item"] = "shortbow",
			["count"] = 1,
			["target"] = 21.72
		},
		{
			["item"] = "arrow",
			["count"] = 12,
			["target"] = 24
		},
		{
			["item"] = "snowball",
			["count"] = 6,
			["target"] = 24
		},
		{
			["item"] = "dart",
			["count"] = 6,
			["target"] = 32
		},
		{
			["item"] = "blowgun",
			["count"] = 1,
			["target"] = 32
		},
		{
			["item"] = "iron_sword",
			["count"] = 1,
			["target"] = 34
		},
		{
			["item"] = "smoked_fish",
			["count"] = 1,
			["target"] = 34
		},
		{
			["item"] = "hunting_spear",
			["count"] = 1,
			["target"] = 38
		},
		{
			["item"] = "bronze_helm",
			["count"] = 1,
			["target"] = 40
		},
		{
			["item"] = "bear_trap",
			["count"] = 1,
			["target"] = 40
		},
		{
			["item"] = "iron_dagger",
			["count"] = 1,
			["target"] = 42
		},
		{
			["item"] = "bronze_cuirass",
			["count"] = 1,
			["target"] = 44
		},
		{
			["item"] = "arrow",
			["count"] = 24,
			["target"] = 48
		},
		{
			["item"] = "hide_bush",
			["count"] = 1,
			["target"] = 48.3
		},
		{
			["item"] = "longbow",
			["count"] = 1,
			["target"] = 50
		},
		{
			["item"] = "barbed_arrow",
			["count"] = 10,
			["target"] = 52
		},
		{
			["item"] = "honeycomb",
			["count"] = 1,
			["target"] = 55
		},
		{
			["item"] = "venom_dart",
			["count"] = 4,
			["target"] = 56
		},
		{
			["item"] = "fire_arrow",
			["count"] = 6,
			["target"] = 59
		},
		{
			["item"] = "iron_helm",
			["count"] = 1,
			["target"] = 80
		},
		{
			["item"] = "iron_plate",
			["count"] = 1,
			["target"] = 110
		},
		{
			["item"] = "warden_bow",
			["count"] = 1,
			["target"] = 150
		},
		{
			["item"] = "construct_stim",
			["count"] = 1,
			["target"] = 200
		},
		{
			["item"] = "bone_glaive",
			["count"] = 1,
			["target"] = 200
		},
		{
			["item"] = "ironbark_tonic",
			["count"] = 1,
			["target"] = 250
		},
		{
			["item"] = "construct_ration",
			["count"] = 1,
			["target"] = 400
		},
		{
			["item"] = "construct_visor",
			["count"] = 1,
			["target"] = 600
		},
		{
			["item"] = "construct_vest",
			["count"] = 1,
			["target"] = 700
		},
		{
			["item"] = "construct_blade",
			["count"] = 1,
			["target"] = 800
		},
		{
			["item"] = "construct_needle",
			["count"] = 1,
			["target"] = 900
		},
		{
			["item"] = "rose_spear",
			["count"] = 1,
			["target"] = 1000
		},
		{
			["item"] = "vital_serum",
			["count"] = 1,
			["target"] = 2500
		},
		{
			["item"] = "arbiter_bow",
			["count"] = 1,
			["target"] = 4000
		},
		{
			["item"] = "gilded_spear",
			["count"] = 1,
			["target"] = 5000
		},
		{
			["item"] = "victors_laurel",
			["count"] = 1,
			["target"] = 6000
		},
		{
			["item"] = "arbiter_mask",
			["count"] = 1,
			["target"] = 50200
		},
		{
			["item"] = "verdict",
			["count"] = 1,
			["target"] = 36120
		},
		{
			["item"] = "construct_heart",
			["count"] = 1,
			["target"] = 28100
		}
	},
	["staged"] = {},
	["roleEntries"] = {
		["baker"] = {
			{
				["item"] = "golden_apple",
				["count"] = 1,
				["target"] = 100,
				["minLevel"] = 6
			}
		},
		["fighter"] = {
			{
				["item"] = "war_blade",
				["count"] = 1,
				["target"] = 1700,
				["minLevel"] = 20
			},
			{
				["item"] = "war_blade",
				["count"] = 1,
				["target"] = 3400,
				["minLevel"] = 19,
				["maxLevel"] = 19
			}
		}
	},
	["roleCounts"] = v1,
	["kinds"] = v2,
	["mix"] = {
		{
			["kind"] = "standard",
			["count"] = 64
		},
		{
			["kind"] = "landmark",
			["count"] = 20
		}
	},
	["solver"] = {
		["rounds"] = 60,
		["tolerance"] = 0.01
	}
}