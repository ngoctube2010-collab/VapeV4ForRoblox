local v1 = {
	["Grass"] = "#4C9141",
	["LeafyGrass"] = "#3A7A36",
	["Ground"] = "#6B5640",
	["Mud"] = "#4A3B2A",
	["Sand"] = "#CDB27F",
	["Sandstone"] = "#B5835A",
	["Rock"] = "#BCBEBE",
	["Slate"] = "#7A7E84",
	["Basalt"] = "#2F2D2C",
	["Limestone"] = "#BDB8A6",
	["Snow"] = "#EEF2F4",
	["Glacier"] = "#A9D2E0",
	["Ice"] = "#8EB9CF",
	["Salt"] = "#DAD4C8",
	["CrackedLava"] = "#7A2A14",
	["WoodPlanks"] = "#7A5A3C",
	["Cobblestone"] = "#8C8478",
	["Brick"] = "#8A4B3A",
	["Pavement"] = "#9E9C94",
	["Concrete"] = "#8E8F8C",
	["Asphalt"] = "#3B3D40"
}
local v2 = {
	["color"] = "#2E5B5E",
	["transparency"] = 0.65,
	["reflectance"] = 0.35,
	["waveSize"] = 0.12,
	["waveSpeed"] = 8
}
table.freeze(v1)
table.freeze(v2)
local v3 = {
	["dustwater"] = {
		["materialColors"] = {
			["Sand"] = "#D8B680",
			["Sandstone"] = "#B9784A",
			["Ground"] = "#8A6A48",
			["Rock"] = "#A8907A",
			["Salt"] = "#B8AC94",
			["Grass"] = "#8E9A4E",
			["LeafyGrass"] = "#6C8A44",
			["Mud"] = "#5A4632"
		},
		["water"] = {
			["color"] = "#3E6E62"
		}
	},
	["hoarfell"] = {
		["materialColors"] = {
			["Snow"] = "#EEF2F4",
			["Glacier"] = "#A9D2E0",
			["Ice"] = "#8EB9CF",
			["Ground"] = "#7D7368",
			["Slate"] = "#5E646C",
			["Rock"] = "#8A9096",
			["Concrete"] = "#9A9EA2",
			["Mud"] = "#5A5048",
			["Sand"] = "#C8C4BA"
		},
		["water"] = {}
	}
}
for _, v4 in v3 do
	table.freeze(v4.materialColors)
	table.freeze(v4.water)
	table.freeze(v4)
end
return table.freeze({
	["materialColors"] = v1,
	["water"] = v2,
	["maps"] = table.freeze(v3),
	["project"] = table.freeze({
		["Decoration"] = true,
		["GrassLength"] = 0.6
	})
})