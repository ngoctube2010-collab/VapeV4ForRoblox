local v1 = {
	["x"] = 2000,
	["y"] = 0,
	["z"] = 0,
	["floorRadius"] = 45,
	["wallHeight"] = 12,
	["wallThickness"] = 3,
	["wallSegments"] = 24,
	["spawnRadius"] = 39,
	["spawns"] = 24,
	["spawnStartDeg"] = 90,
	["gallery"] = nil,
	["booth"] = nil,
	["bowl"] = nil,
	["screens"] = nil,
	["pillars"] = nil,
	["lowWalls"] = nil,
	["floodlights"] = nil,
	["cameras"] = nil,
	["speakers"] = nil,
	["zone"] = nil,
	["gallery"] = {
		["x"] = 2000,
		["y"] = 42,
		["z"] = 70,
		["lookX"] = 2000,
		["lookY"] = 2,
		["lookZ"] = 0
	},
	["booth"] = {
		["back"] = 8,
		["width"] = 14,
		["height"] = 8,
		["depth"] = 8
	},
	["bowl"] = {
		["segments"] = 24,
		["base"] = 10,
		["tiers"] = nil,
		["wall"] = nil,
		["pilasterEvery"] = 2,
		["tiers"] = {
			{
				["inner"] = 48,
				["outer"] = 58,
				["top"] = 12.3,
				["look"] = "concreteDark"
			},
			{
				["inner"] = 58,
				["outer"] = 70,
				["top"] = 20,
				["look"] = "concreteWorn"
			},
			{
				["inner"] = 70,
				["outer"] = 82,
				["top"] = 28,
				["look"] = "concrete"
			}
		},
		["wall"] = {
			["inner"] = 82,
			["thickness"] = 3,
			["top"] = 48
		}
	},
	["screens"] = {
		["angles"] = nil,
		["y"] = 38,
		["width"] = 15,
		["height"] = 9,
		["ward"] = 5.4,
		["angles"] = { 0, 180, 270 }
	},
	["pillars"] = {
		["radius"] = 21,
		["count"] = 4,
		["startDeg"] = 45,
		["sx"] = 6,
		["sy"] = 14,
		["sz"] = 6
	},
	["lowWalls"] = {
		["radius"] = 29,
		["count"] = 4,
		["startDeg"] = 0,
		["sx"] = 12,
		["sy"] = 4,
		["sz"] = 2
	},
	["floodlights"] = {
		["radius"] = 60,
		["count"] = 4,
		["startDeg"] = 45,
		["height"] = 36
	},
	["cameras"] = {
		["count"] = 6,
		["startDeg"] = 15
	},
	["speakers"] = {
		["count"] = 3,
		["startDeg"] = 75
	},
	["zone"] = {
		["y"] = 40,
		["size"] = 480,
		["height"] = 200
	}
}
return v1