local v1 = table.freeze
local v2 = {
	["range"] = 25,
	["slack"] = 3,
	["cooldownS"] = 3,
	["cooldownSlack"] = 0.15,
	["dashS"] = 0.24,
	["stop"] = 2.6,
	["cone"] = 32,
	["coneSlack"] = 14,
	["facingArc"] = 100,
	["rise"] = 7,
	["ground"] = 6,
	["path"] = nil,
	["kinds"] = nil,
	["fxRange"] = 320,
	["lateS"] = 1.5,
	["mark"] = nil,
	["look"] = nil,
	["tiers"] = nil,
	["sounds"] = nil,
	["path"] = table.freeze({
		["knee"] = 1.8,
		["halfWidth"] = 0.8
	}),
	["kinds"] = table.freeze({
		["melee"] = true,
		["arrow"] = true,
		["dart"] = true,
		["spear"] = true
	}),
	["mark"] = table.freeze({
		["color"] = "#E5322D",
		["outline"] = "#121314",
		["size"] = 13,
		["gap"] = 5,
		["stroke"] = 2
	}),
	["look"] = table.freeze({
		["smear"] = "#2B1240",
		["core"] = "#0E0814",
		["glow"] = "#8A4FD0",
		["edge"] = "#3D1A63",
		["edgeAlpha"] = 0.5,
		["coreShare"] = 0.62,
		["burst"] = "#160B22",
		["smearS"] = 0.45,
		["burstS"] = 0.55,
		["ownBurstS"] = 1.1,
		["ownRise"] = 4.5,
		["ownNear"] = 1.5,
		["ownFirstView"] = 16,
		["streakWidth"] = 1.6,
		["burstSize"] = 7,
		["ringSize"] = 11,
		["lightRange"] = 16,
		["lightBrightness"] = 3
	}),
	["tiers"] = table.freeze({
		["Potato"] = table.freeze({
			["ghosts"] = 0,
			["motes"] = 0,
			["light"] = false,
			["ring"] = false
		}),
		["Low"] = table.freeze({
			["ghosts"] = 2,
			["motes"] = 10,
			["light"] = false,
			["ring"] = true
		}),
		["Mid"] = table.freeze({
			["ghosts"] = 4,
			["motes"] = 18,
			["light"] = true,
			["ring"] = true
		}),
		["High"] = table.freeze({
			["ghosts"] = 6,
			["motes"] = 28,
			["light"] = true,
			["ring"] = true
		})
	}),
	["sounds"] = table.freeze({
		["dash"] = "ExecuteDash",
		["kill"] = "ExecuteKill"
	})
}
return v1(v2)