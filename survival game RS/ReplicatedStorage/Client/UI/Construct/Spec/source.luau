local v1 = table.freeze
local v2 = {
	["motion"] = table.freeze({
		["typeCps"] = 45,
		["cursorBlinkS"] = 0.5,
		["shutterWipeS"] = 0.22,
		["shutterFlickerS"] = 0.033,
		["shutterFlickerOpacity"] = 0.4,
		["shutterFlickers"] = 2,
		["tickRollS"] = 0.06,
		["tickRollOffset"] = 6,
		["blinkHz"] = 1
	}),
	["scan"] = table.freeze({
		["opacity"] = 0.02,
		["pitch"] = 3,
		["maxLines"] = 240,
		["sweepPeriodS"] = 6,
		["sweepHeight"] = 28,
		["sweepOpacity"] = 0.05
	}),
	["brackets"] = table.freeze({
		["stroke"] = 2,
		["length"] = 12,
		["inset"] = 0
	}),
	["address"] = table.freeze({
		["width"] = 640,
		["minWidth"] = 280,
		["fitSlack"] = 4,
		["charEstimate"] = 0.47,
		["height"] = 44,
		["countHeight"] = 120,
		["countTextSize"] = 96,
		["textSize"] = 16,
		["holdS"] = 4,
		["countHoldS"] = 1.2,
		["maxQueued"] = 4,
		["holdMaxS"] = 8,
		["wardSize"] = 24,
		["wardLeft"] = 12,
		["dotSize"] = 8,
		["dotRight"] = 15,
		["padLeft"] = 46,
		["padRight"] = 30,
		["padY"] = 12,
		["fillTransparency"] = 0.08,
		["zIndex"] = 60,
		["layerZIndex"] = 90
	})
}
local v3 = table.freeze
local v4 = {
	["criticalS"] = 10,
	["height"] = 36,
	["textSize"] = 20,
	["padX"] = 14,
	["refreshS"] = 0.25,
	["fillTransparency"] = 0,
	["phases"] = nil,
	["phases"] = table.freeze({
		["live"] = table.freeze({
			["tone"] = "calm"
		}),
		["countdown"] = table.freeze({
			["tone"] = "warn",
			["critical"] = true
		}),
		["deathmatch"] = table.freeze({
			["tone"] = "warn",
			["critical"] = true
		})
	})
}
v2.countdown = v3(v4)
return v1(v2)