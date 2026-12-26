local v1 = table.freeze
local v2 = {
	["spotlight"] = table.freeze({
		["over"] = 7.3,
		["size"] = nil,
		["light"] = nil,
		["size"] = { 1, 0.4, 1 },
		["light"] = table.freeze({
			["color"] = "#FFF1D6",
			["range"] = 12,
			["brightness"] = 2.5,
			["angle"] = 50
		})
	}),
	["spark"] = table.freeze({
		["size"] = 0.5,
		["color"] = "#7FD4FF",
		["light"] = nil,
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["rate"] = 12,
		["particle"] = 0.55,
		["lifetime"] = nil,
		["light"] = table.freeze({
			["color"] = "#7FD4FF",
			["range"] = 14,
			["brightness"] = 3
		}),
		["lifetime"] = { 0.2, 0.6 }
	}),
	["mist"] = table.freeze({
		["at"] = nil,
		["color"] = "#DCE6EE",
		["texture"] = "rbxasset://textures/particles/smoke_main.dds",
		["rate"] = 8,
		["particle"] = nil,
		["lifetime"] = nil,
		["transparency"] = nil,
		["at"] = {
			{ 0, 0.5, 15 },
			{ 0, 0.5, -15 }
		},
		["particle"] = { 3, 9 },
		["lifetime"] = { 4, 6 },
		["transparency"] = { 0.4, 1 }
	})
}
local v3 = v1(v2)
local v4 = table.freeze
local v5 = {
	["tells"] = v3,
	["terrainColors"] = table.freeze({
		["materialColors"] = table.freeze({
			["Grass"] = "#3F8A3A",
			["LeafyGrass"] = "#2F6E33",
			["Asphalt"] = "#45474A",
			["Pavement"] = "#8F8D86",
			["Concrete"] = "#8A8C86",
			["Cobblestone"] = "#7E7A70",
			["Mud"] = "#4A3B2A",
			["Brick"] = "#7A4535"
		}),
		["water"] = table.freeze({
			["color"] = "#2E5B4E"
		})
	})
}
return v4(v5)