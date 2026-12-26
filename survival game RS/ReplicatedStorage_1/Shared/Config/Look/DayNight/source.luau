local v1 = {
	{
		["name"] = "predawn",
		["hour"] = 5,
		["daylight"] = 0.1,
		["brightness"] = 1.5,
		["ambient"] = "#4C5880",
		["outdoorAmbient"] = "#9AA4C8",
		["colorShiftTop"] = "#C0A8C8",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#7C7090",
		["atmosphere"] = {
			["density"] = 0.34,
			["color"] = "#4A5678",
			["decay"] = "#2A3452",
			["haze"] = 1.5,
			["glare"] = 0
		},
		["grade"] = {
			["brightness"] = 0,
			["contrast"] = 0.1,
			["saturation"] = -0.1,
			["tint"] = "#E8EAFF"
		}
	},
	{
		["name"] = "dawn",
		["hour"] = 6,
		["daylight"] = 0.5,
		["brightness"] = 1.6,
		["ambient"] = "#5E6482",
		["outdoorAmbient"] = "#9A8EAA",
		["colorShiftTop"] = "#FFB98A",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#C8A08C",
		["atmosphere"] = {
			["density"] = 0.36,
			["color"] = "#E8C7B0",
			["decay"] = "#8A6A78",
			["haze"] = 1.6,
			["glare"] = 0.6
		},
		["grade"] = {
			["brightness"] = 0,
			["contrast"] = 0.06,
			["saturation"] = -0.05,
			["tint"] = "#FFF0E4"
		}
	},
	{
		["name"] = "morning",
		["hour"] = 8.5,
		["daylight"] = 1,
		["brightness"] = 2.5,
		["ambient"] = "#5C6476",
		["outdoorAmbient"] = "#98A8C0",
		["colorShiftTop"] = "#FFF4E2",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#F6F8FA",
		["atmosphere"] = {
			["density"] = 0.27,
			["color"] = "#C8E0F2",
			["decay"] = "#7098C8",
			["haze"] = 1.4,
			["glare"] = 0.25
		},
		["grade"] = {
			["brightness"] = 0.02,
			["contrast"] = 0.09,
			["saturation"] = 0.03,
			["tint"] = "#FFFFFF"
		}
	},
	{
		["name"] = "noon",
		["hour"] = 12.5,
		["daylight"] = 1,
		["brightness"] = 2.8,
		["ambient"] = "#606A7E",
		["outdoorAmbient"] = "#9CAEC8",
		["colorShiftTop"] = "#FFFCF4",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#F8FAFC",
		["atmosphere"] = {
			["density"] = 0.25,
			["color"] = "#C4E0F4",
			["decay"] = "#6F9BD0",
			["haze"] = 1.3,
			["glare"] = 0.15
		},
		["grade"] = {
			["brightness"] = 0.03,
			["contrast"] = 0.09,
			["saturation"] = 0.05,
			["tint"] = "#FFFFFF"
		}
	},
	{
		["name"] = "golden",
		["hour"] = 17,
		["daylight"] = 1,
		["brightness"] = 2.2,
		["ambient"] = "#565058",
		["outdoorAmbient"] = "#98889A",
		["colorShiftTop"] = "#FFC890",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#C8A08C",
		["atmosphere"] = {
			["density"] = 0.31,
			["color"] = "#E6CDB2",
			["decay"] = "#7C6A78",
			["haze"] = 1.5,
			["glare"] = 0.6
		},
		["grade"] = {
			["brightness"] = 0.01,
			["contrast"] = 0.11,
			["saturation"] = 0.03,
			["tint"] = "#FFF5E8"
		}
	},
	{
		["name"] = "dusk",
		["hour"] = 18.6,
		["daylight"] = 0.5,
		["brightness"] = 1.4,
		["ambient"] = "#505670",
		["outdoorAmbient"] = "#8878A0",
		["colorShiftTop"] = "#FF8E6A",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#9A7A86",
		["atmosphere"] = {
			["density"] = 0.38,
			["color"] = "#B98E9A",
			["decay"] = "#4B3A55",
			["haze"] = 1.8,
			["glare"] = 0.8
		},
		["grade"] = {
			["brightness"] = -0.02,
			["contrast"] = 0.08,
			["saturation"] = -0.04,
			["tint"] = "#F4E6F0"
		}
	},
	{
		["name"] = "night",
		["hour"] = 20.5,
		["holdTo"] = 4.5,
		["daylight"] = 0,
		["brightness"] = 1.4,
		["ambient"] = "#44507A",
		["outdoorAmbient"] = "#7C8CB8",
		["colorShiftTop"] = "#A8BCFF",
		["atmosphere"] = nil,
		["grade"] = nil,
		["cloud"] = "#6A7698",
		["atmosphere"] = {
			["density"] = 0.28,
			["color"] = "#2C3A62",
			["decay"] = "#18203A",
			["haze"] = 1.2,
			["glare"] = 0
		},
		["grade"] = {
			["brightness"] = 0.05,
			["contrast"] = 0.08,
			["saturation"] = -0.05,
			["tint"] = "#DCE8FF"
		}
	}
}
for _, v2 in v1 do
	table.freeze(v2.atmosphere)
	table.freeze(v2.grade)
	table.freeze(v2)
end
table.freeze(v1)
return table.freeze({
	["keys"] = nil,
	["updateEveryS"] = 0.25,
	["nightFloor"] = "#4A5878",
	["keys"] = v1
})