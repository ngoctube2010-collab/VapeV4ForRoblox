local v1 = {
	["sources"] = nil,
	["minHp"] = 3,
	["gapS"] = 1.2,
	["bigHp"] = 15,
	["bigGapS"] = 0.6,
	["range"] = 150,
	["fill"] = "#3FD86A",
	["outline"] = "#C9FFD5",
	["fillPeak"] = 0.5,
	["outlinePeak"] = 0.15,
	["inS"] = 0.1,
	["holdS"] = 0.1,
	["outS"] = 0.35,
	["minStrength"] = 0.45,
	["fullHp"] = 25,
	["drawRange"] = 140,
	["lateS"] = 1,
	["clientGapS"] = 0.3,
	["perSecond"] = 8,
	["hideAt"] = 0.5,
	["ownHideAt"] = 0.6,
	["tiers"] = nil,
	["aura"] = nil,
	["sources"] = table.freeze({
		["food"] = "flash",
		["kill"] = "flash",
		["drain"] = "flash",
		["other"] = "flash",
		["regen"] = "none",
		["rest"] = "none",
		["armour"] = "none",
		["dev"] = "none"
	}),
	["tiers"] = table.freeze({
		["High"] = table.freeze({
			["highlights"] = 6,
			["aura"] = true
		}),
		["Mid"] = table.freeze({
			["highlights"] = 4,
			["aura"] = true
		}),
		["Low"] = table.freeze({
			["highlights"] = 2,
			["aura"] = false
		}),
		["Potato"] = table.freeze({
			["highlights"] = 0,
			["aura"] = false
		})
	}),
	["aura"] = table.freeze({
		["color"] = "#C8FFB8",
		["rate"] = 14,
		["emitS"] = 0.7,
		["size"] = 0.4,
		["lifeS"] = 1.1,
		["speed"] = 1.2,
		["rise"] = 2.5,
		["light"] = 1,
		["alpha"] = 0.2
	})
}
return table.freeze(v1)