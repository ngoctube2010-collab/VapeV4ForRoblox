local v1 = {
	["haste"] = {
		["attribute"] = "Hasted",
		["trail"] = nil,
		["motes"] = nil,
		["sound"] = "BuffHaste",
		["trail"] = {
			["texture"] = "glowSoft",
			["core"] = "#FFF4CF",
			["color"] = "#FFD54A",
			["edge"] = "#FF9F2E",
			["lifeS"] = 0.32,
			["alpha"] = 0,
			["width"] = 1.9,
			["light"] = 1
		},
		["motes"] = {
			["texture"] = "speedLine",
			["streak"] = true,
			["color"] = "#FFD54A",
			["rate"] = 18,
			["size"] = 2.4,
			["lifeS"] = 0.3,
			["speed"] = 9,
			["rise"] = 0,
			["light"] = 1,
			["alpha"] = 0
		}
	},
	["regen"] = {
		["attribute"] = "Regenerating",
		["motes"] = nil,
		["sound"] = "",
		["motes"] = {
			["texture"] = "glintSoft",
			["color"] = "#7EE06A",
			["rate"] = 5,
			["size"] = 0.7,
			["lifeS"] = 1,
			["speed"] = 1,
			["rise"] = 2,
			["light"] = 0.6,
			["alpha"] = 0.2,
			["spin"] = 60
		}
	},
	["guard"] = {
		["attribute"] = "Guarded",
		["shell"] = nil,
		["motes"] = nil,
		["sound"] = "BuffGuard",
		["shell"] = {
			["color"] = "#E0A458",
			["alpha"] = 0.76,
			["grow"] = 0.25
		},
		["motes"] = {
			["texture"] = "rockSheet",
			["color"] = "#B9793A",
			["rate"] = 9,
			["size"] = 0.4,
			["lifeS"] = 0.8,
			["speed"] = 1.5,
			["rise"] = -6,
			["light"] = 0,
			["alpha"] = 0,
			["spin"] = 180
		}
	},
	["shield"] = {
		["attribute"] = "Shielded",
		["shell"] = nil,
		["motes"] = nil,
		["sound"] = "BuffShield",
		["shell"] = {
			["color"] = "#9FD8FF",
			["alpha"] = 0.8,
			["grow"] = 0.6
		},
		["motes"] = {
			["texture"] = "glintStar",
			["color"] = "#9FD8FF",
			["rate"] = 10,
			["size"] = 0.7,
			["lifeS"] = 0.5,
			["speed"] = 0.8,
			["rise"] = 0,
			["light"] = 1,
			["alpha"] = 0.15,
			["spin"] = 90
		}
	},
	["cleanse"] = {
		["attribute"] = "Cleansed",
		["motes"] = nil,
		["sound"] = "BuffCleanse",
		["motes"] = {
			["texture"] = "glintLong",
			["color"] = "#F4F1E6",
			["rate"] = 6,
			["size"] = 0.9,
			["lifeS"] = 0.7,
			["speed"] = 1.2,
			["rise"] = 3,
			["light"] = 1,
			["alpha"] = 0.15,
			["spin"] = 40
		}
	}
}
return table.freeze({
	["marks"] = nil,
	["order"] = nil,
	["hideAt"] = 0.5,
	["drawRange"] = 220,
	["checkS"] = 0.2,
	["marks"] = table.freeze(v1),
	["order"] = table.freeze({
		"haste",
		"regen",
		"guard",
		"shield",
		"cleanse"
	})
})