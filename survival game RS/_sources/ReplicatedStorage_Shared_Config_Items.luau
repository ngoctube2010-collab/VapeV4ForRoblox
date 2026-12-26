require("../Types/Items")
local v_u_1 = {}
local v2 = {}
local v3 = {}
for _, v4 in {
	{
		["id"] = "stone_sword",
		["name"] = "STONE SWORD",
		["category"] = "weapon",
		["tier"] = "COMMON",
		["stack"] = 1,
		["model"] = "StoneSword",
		["rank"] = 1,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "sword"
		}
	},
	{
		["id"] = "iron_sword",
		["name"] = "IRON SWORD",
		["category"] = "weapon",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "IronBroadsword",
		["rank"] = 2,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "sword"
		}
	},
	{
		["id"] = "construct_blade",
		["name"] = "CONSTRUCT BLADE",
		["category"] = "weapon",
		["tier"] = "EPIC",
		["stack"] = 1,
		["model"] = "ConstructBlade",
		["construct"] = true,
		["blurb"] = "ISSUED. NOT GIVEN.",
		["rank"] = 3,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "sword"
		}
	},
	{
		["id"] = "war_blade",
		["name"] = "THE WAR BLADE",
		["category"] = "weapon",
		["tier"] = "LEGENDARY",
		["stack"] = 1,
		["model"] = "WarBlade",
		["blurb"] = "FOR FIGHTERS.",
		["rank"] = 4,
		["role"] = "fighter",
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "sword"
		}
	},
	{
		["id"] = "verdict",
		["name"] = "THE VERDICT",
		["category"] = "weapon",
		["tier"] = "SECRET",
		["stack"] = 1,
		["model"] = "Verdict",
		["construct"] = true,
		["blurb"] = "IT SPLITS THE GROUND.",
		["rank"] = 5,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "sword"
		}
	},
	{
		["id"] = "stone_dagger",
		["name"] = "STONE DAGGER",
		["category"] = "weapon",
		["tier"] = "COMMON",
		["stack"] = 1,
		["model"] = "StoneDagger",
		["blurb"] = "FAST. GET CLOSE.",
		["rank"] = 1,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "dagger"
		}
	},
	{
		["id"] = "iron_dagger",
		["name"] = "IRON DAGGER",
		["category"] = "weapon",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "IronDagger",
		["blurb"] = "STAB THEM IN THE BACK.",
		["rank"] = 2,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "dagger"
		}
	},
	{
		["id"] = "construct_needle",
		["name"] = "CONSTRUCT NEEDLE",
		["category"] = "weapon",
		["tier"] = "EPIC",
		["stack"] = 1,
		["model"] = "ConstructNeedle",
		["construct"] = true,
		["blurb"] = "QUICK. QUIET. CLOSE.",
		["rank"] = 3,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "dagger"
		}
	},
	{
		["id"] = "wooden_spear",
		["name"] = "WOODEN SPEAR",
		["category"] = "weapon",
		["tier"] = "COMMON",
		["stack"] = 1,
		["model"] = "HardwoodSpear",
		["blurb"] = "HOLD TO THROW.",
		["rank"] = 1,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "spear"
		}
	},
	{
		["id"] = "hunting_spear",
		["name"] = "HUNTING SPEAR",
		["category"] = "weapon",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "HuntingSpear",
		["blurb"] = "HOLD TO THROW.",
		["rank"] = 2,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "spear"
		}
	},
	{
		["id"] = "bone_glaive",
		["name"] = "BONE GLAIVE",
		["category"] = "weapon",
		["tier"] = "RARE",
		["stack"] = 1,
		["model"] = "BoneGlaive",
		["blurb"] = "HOLD TO THROW.",
		["rank"] = 3,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "spear"
		}
	},
	{
		["id"] = "rose_spear",
		["name"] = "ROSE SPEAR",
		["category"] = "weapon",
		["tier"] = "EPIC",
		["stack"] = 1,
		["model"] = "RoseSpear",
		["blurb"] = "QUARTZ POINT. HOLD TO THROW.",
		["rank"] = 4,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "spear"
		}
	},
	{
		["id"] = "gilded_spear",
		["name"] = "GILDED SPEAR",
		["category"] = "weapon",
		["tier"] = "LEGENDARY",
		["stack"] = 1,
		["model"] = "GildedSpear",
		["blurb"] = "FOR VICTORS. HOLD TO THROW.",
		["rank"] = 5,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "spear"
		}
	},
	{
		["id"] = "shortbow",
		["name"] = "SHORTBOW",
		["category"] = "weapon",
		["tier"] = "COMMON",
		["stack"] = 1,
		["model"] = "Shortbow",
		["rank"] = 1,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "bow"
		}
	},
	{
		["id"] = "longbow",
		["name"] = "LONGBOW",
		["category"] = "weapon",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "Longbow",
		["rank"] = 2,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "bow"
		}
	},
	{
		["id"] = "warden_bow",
		["name"] = "WARDEN BOW",
		["category"] = "weapon",
		["tier"] = "RARE",
		["stack"] = 1,
		["model"] = "WardenBow",
		["rank"] = 3,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "bow"
		}
	},
	{
		["id"] = "arbiter_bow",
		["name"] = "ARBITER BOW",
		["category"] = "weapon",
		["tier"] = "LEGENDARY",
		["stack"] = 1,
		["model"] = "ArbiterBow",
		["construct"] = true,
		["blurb"] = "THE CONSTRUCT\'S OWN.",
		["rank"] = 4,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "bow"
		}
	},
	{
		["id"] = "blowgun",
		["name"] = "BLOWGUN",
		["category"] = "weapon",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "CaneBlowgun",
		["blurb"] = "QUIET. DARTS SLOW.",
		["rank"] = 1,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "blowgun"
		}
	},
	{
		["id"] = "snowball",
		["name"] = "SNOWBALL",
		["category"] = "weapon",
		["tier"] = "COMMON",
		["stack"] = 16,
		["model"] = "Snowball",
		["blurb"] = "THROW IT. IT STINGS.",
		["rank"] = 1,
		["weapon"] = nil,
		["weapon"] = {
			["class"] = "throw"
		}
	},
	{
		["id"] = "leather_cap",
		["name"] = "LEATHER CAP",
		["category"] = "armour",
		["tier"] = "COMMON",
		["stack"] = 1,
		["model"] = "LeatherCap",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "head",
			["reduce"] = 0.05
		}
	},
	{
		["id"] = "leather_tunic",
		["name"] = "LEATHER TUNIC",
		["category"] = "armour",
		["tier"] = "COMMON",
		["stack"] = 1,
		["model"] = "LeatherTunic",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "body",
			["reduce"] = 0.09
		}
	},
	{
		["id"] = "bronze_helm",
		["name"] = "BRONZE HELM",
		["category"] = "armour",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "BronzeHelm",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "head",
			["reduce"] = 0.08
		}
	},
	{
		["id"] = "bronze_cuirass",
		["name"] = "BRONZE CUIRASS",
		["category"] = "armour",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "BronzeCuirass",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "body",
			["reduce"] = 0.14
		}
	},
	{
		["id"] = "iron_helm",
		["name"] = "IRON HELM",
		["category"] = "armour",
		["tier"] = "RARE",
		["stack"] = 1,
		["model"] = "IronHelm",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "head",
			["reduce"] = 0.11
		}
	},
	{
		["id"] = "iron_plate",
		["name"] = "IRON PLATE",
		["category"] = "armour",
		["tier"] = "RARE",
		["stack"] = 1,
		["model"] = "IronPlate",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "body",
			["reduce"] = 0.2
		}
	},
	{
		["id"] = "construct_visor",
		["name"] = "CONSTRUCT VISOR",
		["category"] = "armour",
		["tier"] = "EPIC",
		["stack"] = 1,
		["model"] = "ConstructVisor",
		["construct"] = true,
		["armour"] = nil,
		["armour"] = {
			["slot"] = "head",
			["reduce"] = 0.15
		}
	},
	{
		["id"] = "construct_vest",
		["name"] = "CONSTRUCT VEST",
		["category"] = "armour",
		["tier"] = "EPIC",
		["stack"] = 1,
		["model"] = "ConstructVest",
		["construct"] = true,
		["armour"] = nil,
		["armour"] = {
			["slot"] = "body",
			["reduce"] = 0.27
		}
	},
	{
		["id"] = "victors_laurel",
		["name"] = "VICTOR\'S LAUREL",
		["category"] = "armour",
		["tier"] = "LEGENDARY",
		["stack"] = 1,
		["model"] = "Laurel",
		["blurb"] = "WORN BY THE LAST ONE.",
		["armour"] = nil,
		["armour"] = {
			["slot"] = "head",
			["reduce"] = 0.26,
			["regen"] = 2,
			["rest"] = 5
		}
	},
	{
		["id"] = "berries",
		["name"] = "BERRIES",
		["category"] = "food",
		["tier"] = "COMMON",
		["stack"] = 5,
		["model"] = "Berries",
		["food"] = nil,
		["food"] = {
			["heal"] = 12,
			["eatS"] = 0.8
		}
	},
	{
		["id"] = "apple",
		["name"] = "APPLE",
		["category"] = "food",
		["tier"] = "COMMON",
		["stack"] = 5,
		["model"] = "Apple",
		["food"] = nil,
		["food"] = {
			["heal"] = 16,
			["eatS"] = 0.9
		}
	},
	{
		["id"] = "bread",
		["name"] = "BREAD",
		["category"] = "food",
		["tier"] = "COMMON",
		["stack"] = 5,
		["model"] = "Bread",
		["food"] = nil,
		["food"] = {
			["heal"] = 25,
			["eatS"] = 1.2
		}
	},
	{
		["id"] = "smoked_fish",
		["name"] = "SMOKED FISH",
		["category"] = "food",
		["tier"] = "UNCOMMON",
		["stack"] = 3,
		["model"] = "SmokedFish",
		["food"] = nil,
		["food"] = {
			["heal"] = 40,
			["eatS"] = 1.4
		}
	},
	{
		["id"] = "honeycomb",
		["name"] = "HONEYCOMB",
		["category"] = "food",
		["tier"] = "UNCOMMON",
		["stack"] = 3,
		["model"] = "Honeycomb",
		["blurb"] = "HEALS OVER TIME.",
		["food"] = nil,
		["food"] = {
			["heal"] = 20,
			["eatS"] = 1,
			["regen"] = nil,
			["regen"] = {
				["perS"] = 3,
				["seconds"] = 8
			}
		}
	},
	{
		["id"] = "golden_apple",
		["name"] = "GOLDEN APPLE",
		["category"] = "food",
		["tier"] = "RARE",
		["stack"] = 2,
		["model"] = "Apple",
		["blurb"] = "SLOW. STEADY. GOLDEN.",
		["role"] = "baker",
		["food"] = nil,
		["food"] = {
			["heal"] = 9,
			["eatS"] = 1,
			["regen"] = nil,
			["stat"] = "HUGE REGEN",
			["regen"] = {
				["perS"] = 4,
				["seconds"] = 30
			}
		}
	},
	{
		["id"] = "construct_stim",
		["name"] = "CONSTRUCT STIM",
		["category"] = "food",
		["tier"] = "RARE",
		["stack"] = 2,
		["model"] = "ConstructStim",
		["construct"] = true,
		["blurb"] = "HEAL. THEN RUN.",
		["food"] = nil,
		["food"] = {
			["heal"] = 25,
			["eatS"] = 0.45,
			["speed"] = nil,
			["stat"] = "SPEED BURST",
			["speed"] = {
				["mult"] = 1.35,
				["seconds"] = 6
			}
		}
	},
	{
		["id"] = "ironbark_tonic",
		["name"] = "IRONBARK TONIC",
		["category"] = "food",
		["tier"] = "RARE",
		["stack"] = 2,
		["model"] = "IronbarkTonic",
		["blurb"] = "SKIN LIKE BARK.",
		["food"] = nil,
		["food"] = {
			["heal"] = 30,
			["eatS"] = 0.9,
			["guard"] = nil,
			["stat"] = "LESS DAMAGE",
			["guard"] = {
				["reduce"] = 0.3,
				["seconds"] = 10
			}
		}
	},
	{
		["id"] = "construct_ration",
		["name"] = "CONSTRUCT RATION",
		["category"] = "food",
		["tier"] = "EPIC",
		["stack"] = 2,
		["model"] = "Ration",
		["construct"] = true,
		["blurb"] = "FULL HEAL. PLUS SHIELD.",
		["food"] = nil,
		["food"] = {
			["heal"] = 100,
			["eatS"] = 1.8,
			["shield"] = nil,
			["stat"] = "+30 SHIELD",
			["shield"] = {
				["amount"] = 30,
				["seconds"] = 20
			}
		}
	},
	{
		["id"] = "vital_serum",
		["name"] = "VITAL SERUM",
		["category"] = "food",
		["tier"] = "LEGENDARY",
		["stack"] = 1,
		["model"] = "VitalSerum",
		["construct"] = true,
		["blurb"] = "FULL HEAL. FAST. CLEAN.",
		["food"] = nil,
		["food"] = {
			["heal"] = 100,
			["eatS"] = 1,
			["speed"] = nil,
			["regen"] = nil,
			["cleanse"] = nil,
			["speed"] = {
				["mult"] = 1.4,
				["seconds"] = 20
			},
			["regen"] = {
				["perS"] = 3,
				["seconds"] = 10
			},
			["cleanse"] = {
				["seconds"] = 20
			}
		}
	},
	{
		["id"] = "arrow",
		["name"] = "ARROWS",
		["category"] = "ammo",
		["tier"] = "COMMON",
		["stack"] = 64,
		["model"] = "PlainArrow",
		["ammo"] = nil,
		["ammo"] = {
			["kind"] = "arrow",
			["class"] = "bow"
		}
	},
	{
		["id"] = "barbed_arrow",
		["name"] = "BARBED ARROWS",
		["category"] = "ammo",
		["tier"] = "UNCOMMON",
		["stack"] = 64,
		["model"] = "BarbedArrow",
		["blurb"] = "+35% DAMAGE.",
		["ammo"] = nil,
		["ammo"] = {
			["kind"] = "barbed_arrow",
			["class"] = "bow"
		}
	},
	{
		["id"] = "fire_arrow",
		["name"] = "FIRE ARROWS",
		["category"] = "ammo",
		["tier"] = "UNCOMMON",
		["stack"] = 64,
		["model"] = "FireArrow",
		["blurb"] = "SETS THEM ALIGHT.",
		["ammo"] = nil,
		["ammo"] = {
			["kind"] = "fire_arrow",
			["class"] = "bow"
		}
	},
	{
		["id"] = "dart",
		["name"] = "DARTS",
		["category"] = "ammo",
		["tier"] = "COMMON",
		["stack"] = 64,
		["model"] = "CaneDart",
		["ammo"] = nil,
		["ammo"] = {
			["kind"] = "dart",
			["class"] = "blowgun"
		}
	},
	{
		["id"] = "venom_dart",
		["name"] = "VENOM DARTS",
		["category"] = "ammo",
		["tier"] = "UNCOMMON",
		["stack"] = 64,
		["model"] = "VenomDart",
		["blurb"] = "POISON. LONG SLOW.",
		["ammo"] = nil,
		["ammo"] = {
			["kind"] = "venom_dart",
			["class"] = "blowgun"
		}
	},
	{
		["id"] = "bear_trap",
		["name"] = "BEAR TRAP",
		["category"] = "tool",
		["tier"] = "UNCOMMON",
		["stack"] = 2,
		["model"] = "BearTrap",
		["blurb"] = "SET IT. WAIT.",
		["tool"] = nil,
		["tool"] = {
			["kind"] = "trap",
			["stat"] = "SNAPS SHUT"
		}
	},
	{
		["id"] = "hide_bush",
		["name"] = "HIDE BUSH",
		["category"] = "tool",
		["tier"] = "UNCOMMON",
		["stack"] = 1,
		["model"] = "BushBundle",
		["blurb"] = "STAND STILL INSIDE.",
		["tool"] = nil,
		["tool"] = {
			["kind"] = "bush",
			["stat"] = "HIDES YOU"
		}
	},
	{
		["id"] = "arbiter_mask",
		["name"] = "ARBITER\'S MASK",
		["category"] = "tool",
		["tier"] = "SECRET",
		["stack"] = 1,
		["model"] = "ArbiterMask",
		["construct"] = true,
		["blurb"] = "THE ARBITER SEES ALL.",
		["tool"] = nil,
		["tool"] = {
			["kind"] = "mask",
			["stat"] = "ASCEND"
		}
	},
	{
		["id"] = "construct_heart",
		["name"] = "CONSTRUCT HEART",
		["category"] = "tool",
		["tier"] = "SECRET",
		["stack"] = 1,
		["model"] = "ConstructHeart",
		["construct"] = true,
		["blurb"] = "DIE ONCE. RISE AGAIN.",
		["tool"] = nil,
		["tool"] = {
			["kind"] = "heart",
			["stat"] = "SAVES YOU ONCE"
		}
	}
} do
	local v5
	if v_u_1[v4.id] == nil then
		v5 = v2[v4.id] == nil
	else
		v5 = false
	end
	local v6 = "duplicate item id " .. v4.id
	assert(v5, v6)
	if v4.live == false then
		v2[v4.id] = v4
	else
		v_u_1[v4.id] = v4
		table.insert(v3, v4)
	end
end
local v_u_9 = {
	["list"] = v3,
	["byId"] = v_u_1,
	["ammoItem"] = {
		["arrow"] = "arrow",
		["barbed_arrow"] = "barbed_arrow",
		["fire_arrow"] = "fire_arrow",
		["dart"] = "dart",
		["venom_dart"] = "venom_dart"
	},
	["ammoFor"] = {
		["bow"] = { "arrow", "barbed_arrow", "fire_arrow" },
		["blowgun"] = { "dart", "venom_dart" }
	},
	["ammoBest"] = {
		["bow"] = { "barbed_arrow", "fire_arrow", "arrow" },
		["blowgun"] = { "venom_dart", "dart" }
	},
	["bonusAmmo"] = {
		["bow"] = {
			["item"] = "arrow",
			["count"] = 12
		},
		["blowgun"] = {
			["item"] = "dart",
			["count"] = 6
		}
	},
	["tiers"] = {
		"COMMON",
		"UNCOMMON",
		"RARE",
		"EPIC",
		"LEGENDARY",
		"SECRET"
	},
	["staged"] = v2,
	["def"] = function(p7) -- name: def
		-- upvalues: (copy) v_u_1
		return v_u_1[p7]
	end,
	["tierIndex"] = function(p8) -- name: tierIndex
		-- upvalues: (copy) v_u_9
		return table.find(v_u_9.tiers, p8) or 1
	end
}
return v_u_9