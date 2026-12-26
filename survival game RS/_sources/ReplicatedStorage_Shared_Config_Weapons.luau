local function v6(p1, p2, p3, p4) -- name: dagger
	local v5 = {
		["class"] = "dagger",
		["carry"] = nil,
		["equipS"] = 0.2,
		["unequipS"] = 0.12,
		["melee"] = nil,
		["carry"] = p4,
		["melee"] = {
			["damage"] = nil,
			["interval"] = nil,
			["reach"] = nil,
			["radius"] = 0.8,
			["arc"] = 50,
			["fan"] = 3,
			["strike"] = 0.045,
			["windupShare"] = 0.02,
			["knockback"] = nil,
			["damage"] = p1,
			["interval"] = p2,
			["reach"] = p3,
			["knockback"] = {
				["horizontal"] = 8,
				["up"] = 4
			}
		}
	}
	return v5
end
local function v13(p7, p8, p9, p10) -- name: sword
	local v11 = {
		["class"] = "sword",
		["carry"] = 0.97,
		["equipS"] = 0.32,
		["unequipS"] = 0.19,
		["melee"] = nil
	}
	local v12 = {
		["damage"] = nil,
		["interval"] = nil,
		["reach"] = nil,
		["radius"] = 0.9,
		["arc"] = 70,
		["fan"] = 5,
		["strike"] = 0.05,
		["windupShare"] = 0.02,
		["knockback"] = nil,
		["damage"] = p7,
		["interval"] = p8,
		["reach"] = p9,
		["knockback"] = {
			["horizontal"] = nil,
			["up"] = 10,
			["horizontal"] = p10 or 20
		}
	}
	v11.melee = v12
	return v11
end
local function v21(p14, p15, p16, p17, p18, p19) -- name: spear
	local v20 = {
		["class"] = "spear",
		["carry"] = 0.92,
		["equipS"] = 0.5,
		["unequipS"] = 0.3,
		["melee"] = nil,
		["thrown"] = nil,
		["melee"] = {
			["damage"] = nil,
			["interval"] = nil,
			["reach"] = nil,
			["radius"] = 0.6,
			["arc"] = 10,
			["fan"] = 3,
			["strike"] = 0.045,
			["windupShare"] = 0.02,
			["knockback"] = nil,
			["damage"] = p14,
			["interval"] = p16,
			["reach"] = p17,
			["knockback"] = p19 or {
				["horizontal"] = 22,
				["up"] = 9
			}
		},
		["thrown"] = {
			["damage"] = nil,
			["speed"] = nil,
			["gravity"] = 55,
			["raiseS"] = 0.35,
			["maxFlight"] = 2.5,
			["radius"] = 0.3,
			["damage"] = p15,
			["speed"] = p18
		}
	}
	return v20
end
local function v24(p22) -- name: bow
	local v23 = {
		["class"] = "bow",
		["carry"] = 0.97,
		["equipS"] = 0.5,
		["unequipS"] = 0.3,
		["bow"] = nil,
		["bow"] = {
			["drawS"] = nil,
			["minDraw"] = 0.25,
			["baseDamage"] = nil,
			["drawDamage"] = nil,
			["speedMin"] = nil,
			["speedMax"] = nil,
			["gravity"] = nil,
			["nockS"] = nil,
			["spread"] = 0,
			["drawSpread"] = nil,
			["maxFlight"] = 3,
			["moveWhileDrawn"] = nil,
			["trail"] = nil,
			["drawS"] = p22.drawS,
			["baseDamage"] = p22.base,
			["drawDamage"] = p22.perDraw,
			["speedMin"] = p22.speedMin,
			["speedMax"] = p22.speedMax,
			["gravity"] = p22.gravity,
			["nockS"] = p22.nockS,
			["drawSpread"] = p22.spread,
			["moveWhileDrawn"] = p22.walk,
			["trail"] = p22.trail
		}
	}
	return v23
end
local v25 = {
	["stone_dagger"] = v6(14, 0.32, 5, 1.1),
	["iron_dagger"] = v6(17, 0.3, 5, 1.1),
	["construct_needle"] = v6(22, 0.28, 5.5, 1.13),
	["stone_sword"] = v13(26, 0.62, 7.5),
	["iron_sword"] = v13(34, 0.6, 7.5),
	["construct_blade"] = v13(45, 0.55, 8, 22)
}
local v26 = v13(62, 0.58, 9)
local v27 = v26.melee
v27.radius = 1
v27.arc = 90
v27.knockback = {
	["horizontal"] = 26,
	["up"] = 12
}
v27.drain = 0.2
v25.war_blade = v26
local v28 = v13(76, 0.5, 10.5)
local v29 = v28.melee
v29.radius = 1.1
v29.arc = 100
v29.fan = 7
v29.knockback = {
	["horizontal"] = 32,
	["up"] = 14
}
v29.quake = {
	["share"] = 0.45,
	["startAt"] = 1.5,
	["length"] = 18,
	["halfWidth"] = 3,
	["rise"] = 5,
	["speed"] = 60
}
v25.verdict = v28
v25.wooden_spear = v21(27, 45, 0.84, 11.25, 155)
v25.hunting_spear = v21(32, 54, 0.81, 11.7, 170)
v25.bone_glaive = v21(37, 59, 0.79, 12.6, 180, {
	["horizontal"] = 24,
	["up"] = 10
})
v25.rose_spear = v21(41, 59, 0.77, 13.05, 190, {
	["horizontal"] = 24,
	["up"] = 10
})
v25.gilded_spear = v21(44, 59, 0.75, 13.5, 200, {
	["horizontal"] = 26,
	["up"] = 12
})
v25.shortbow = v24({
	["base"] = 3.672,
	["perDraw"] = 10.098,
	["drawS"] = 0.75,
	["nockS"] = 0.35,
	["speedMin"] = 160,
	["speedMax"] = 320,
	["gravity"] = 76.8,
	["walk"] = 0.65,
	["spread"] = 1.2
})
v25.longbow = v24({
	["base"] = 4.284,
	["perDraw"] = 10.404,
	["drawS"] = 0.75,
	["nockS"] = 0.3,
	["speedMin"] = 176,
	["speedMax"] = 432,
	["gravity"] = 64,
	["walk"] = 0.6,
	["spread"] = 1.2
})
v25.warden_bow = v24({
	["base"] = 4.896,
	["perDraw"] = 12.24,
	["drawS"] = 0.75,
	["nockS"] = 0.3,
	["speedMin"] = 176,
	["speedMax"] = 384,
	["gravity"] = 70.4,
	["walk"] = 0.6,
	["spread"] = 1
})
v25.arbiter_bow = v24({
	["base"] = 8.415,
	["perDraw"] = 17.595,
	["drawS"] = 0.6,
	["nockS"] = 0.3,
	["speedMin"] = 192,
	["speedMax"] = 480,
	["gravity"] = 57.6,
	["walk"] = 0.6,
	["spread"] = 0.8,
	["trail"] = "#E5322D"
})
local v30 = {
	["class"] = "blowgun",
	["carry"] = 0.97,
	["equipS"] = 0.4,
	["unequipS"] = 0.24,
	["blowgun"] = nil,
	["blowgun"] = {
		["damage"] = 12,
		["interval"] = 0.4,
		["speed"] = 175,
		["gravity"] = 30,
		["spread"] = 0.35,
		["maxFlight"] = 1.5,
		["slow"] = nil,
		["quietRange"] = 60,
		["slow"] = {
			["mult"] = 0.85,
			["seconds"] = 1.2
		}
	}
}
v25.blowgun = v30
local v31 = {
	["class"] = "throw",
	["carry"] = 1.05,
	["equipS"] = 0.2,
	["unequipS"] = 0.12,
	["throw"] = nil,
	["throw"] = {
		["damage"] = 7,
		["interval"] = 0.6,
		["raiseS"] = 0.12,
		["speed"] = 110,
		["gravity"] = 55,
		["maxFlight"] = 1.5,
		["radius"] = 0.5,
		["knockback"] = nil,
		["knockback"] = {
			["horizontal"] = 16,
			["up"] = 7
		}
	}
}
v25.snowball = v31
local v32 = {
	["rows"] = nil,
	["staged"] = nil,
	["hands"] = nil,
	["headMult"] = nil,
	["limbMult"] = 0.85,
	["armourCap"] = 0.55,
	["ammo"] = nil,
	["fall"] = nil,
	["validation"] = nil,
	["stuck"] = nil,
	["rows"] = v25,
	["staged"] = {},
	["hands"] = {
		["damage"] = 8,
		["interval"] = 0.5,
		["reach"] = 4.5,
		["radius"] = 0.6
	},
	["headMult"] = {
		["melee"] = 1.25,
		["arrow"] = 1.5,
		["dart"] = 1.25,
		["spear"] = 1.5,
		["snowball"] = 1.5
	}
}
local v33 = {
	["arrow"] = {
		["damageMult"] = 1
	},
	["barbed_arrow"] = {
		["damageMult"] = 1.35
	},
	["fire_arrow"] = {
		["damageMult"] = 1.1,
		["burn"] = nil,
		["burn"] = {
			["perS"] = 0.612,
			["seconds"] = 4
		}
	},
	["dart"] = {
		["damageMult"] = 1
	},
	["venom_dart"] = {
		["damageMult"] = 1,
		["poison"] = nil,
		["slowSeconds"] = 3,
		["poison"] = {
			["perS"] = 3,
			["seconds"] = 6
		}
	}
}
v32.ammo = v33
v32.fall = {
	["safeStuds"] = 28,
	["perStud"] = 1.6
}
v32.validation = {
	["reachSlack"] = 2.9,
	["arcSlack"] = 17,
	["cadenceSlack"] = 0.08,
	["originSlack"] = 6,
	["aimSlack"] = 4,
	["rewindCap"] = 0.35,
	["claimSlack"] = 5,
	["projectileGrace"] = 1
}
v32.stuck = {
	["worldS"] = 20,
	["bodyMax"] = 6
}
return v32