local v1 = {
	{
		["x"] = 0,
		["z"] = -4.35,
		["w"] = 2,
		["h"] = 1.9,
		["d"] = 2,
		["yaw"] = 0,
		["color"] = nil,
		["ribbon"] = "#F2C14E",
		["color"] = require("./Palette").SignalRed
	},
	{
		["x"] = -2.75,
		["z"] = -3.55,
		["w"] = 1.6,
		["h"] = 1.3,
		["d"] = 1.6,
		["yaw"] = 20,
		["color"] = "#2E8B57",
		["ribbon"] = "#E5322D"
	},
	{
		["x"] = 2.8,
		["z"] = -3.45,
		["w"] = 1.7,
		["h"] = 1.5,
		["d"] = 1.4,
		["yaw"] = -15,
		["color"] = "#2F6FD6",
		["ribbon"] = "#F2EEE4"
	},
	{
		["x"] = -4.45,
		["z"] = -0.6,
		["w"] = 1.4,
		["h"] = 1.1,
		["d"] = 1.4,
		["yaw"] = 35,
		["color"] = "#F2C14E",
		["ribbon"] = "#D7261E"
	},
	{
		["x"] = 4.4,
		["z"] = -0.3,
		["w"] = 1.5,
		["h"] = 1.8,
		["d"] = 1.5,
		["yaw"] = -30,
		["color"] = "#F2EEE4",
		["ribbon"] = "#D7261E"
	},
	{
		["x"] = 1.9,
		["z"] = 3.9,
		["w"] = 1.6,
		["h"] = 1.4,
		["d"] = 1.6,
		["yaw"] = 10,
		["color"] = "#7A4FC9",
		["ribbon"] = "#F2C14E"
	},
	{
		["x"] = -3,
		["z"] = 3.4,
		["w"] = 1.8,
		["h"] = 1.2,
		["d"] = 1.3,
		["yaw"] = -25,
		["color"] = "#D7261E",
		["ribbon"] = "#F2EEE4"
	}
}
for _, v2 in v1 do
	table.freeze(v2)
end
table.freeze(v1)
local v3 = table.freeze
local v4 = {
	["modelName"] = "IntakeTree",
	["attribute"] = "PresentTree",
	["at"] = nil,
	["faces"] = nil,
	["canopy"] = nil,
	["trunk"] = nil,
	["baubles"] = nil,
	["lights"] = nil,
	["star"] = nil,
	["skirt"] = nil,
	["collider"] = nil,
	["presents"] = nil,
	["ribbon"] = 0.32,
	["lid"] = 0.32,
	["bow"] = nil,
	["ready"] = nil,
	["open"] = nil,
	["near"] = 260,
	["stepHz"] = 20,
	["at"] = table.freeze({
		["x"] = -16,
		["z"] = 59
	}),
	["faces"] = table.freeze({
		["x"] = 64,
		["z"] = 0
	}),
	["canopy"] = table.freeze({
		["bottom"] = 6.8,
		["top"] = 42,
		["width"] = 0.9,
		["foliage"] = "#3E8A4C",
		["material"] = "Grass"
	}),
	["trunk"] = table.freeze({
		["color"] = "#6E5440",
		["width"] = 0.9,
		["top"] = 36
	}),
	["baubles"] = table.freeze({
		["size"] = 1.25,
		["inset"] = 0.9,
		["drop"] = 0.35,
		["colors"] = nil,
		["material"] = "SmoothPlastic",
		["colors"] = table.freeze({
			"#E5322D",
			"#F2C14E",
			"#3A7BE0",
			"#F2EEE4",
			"#C04BD6"
		})
	}),
	["lights"] = table.freeze({
		["size"] = 0.42,
		["out"] = 0.2,
		["heights"] = nil,
		["least"] = 9,
		["sag"] = 0.45,
		["colors"] = nil,
		["perEdge"] = nil,
		["twinkleS"] = 0.7,
		["dim"] = 0.3,
		["dimColor"] = 0.45,
		["heights"] = table.freeze({
			0.12,
			0.3,
			0.45,
			0.6,
			0.75
		}),
		["colors"] = table.freeze({
			"#FF4A3D",
			"#FFD23F",
			"#4AA8FF",
			"#7CFF6B",
			"#FFF4D6"
		}),
		["perEdge"] = table.freeze({
			["High"] = 3,
			["Mid"] = 2,
			["Low"] = 1,
			["Potato"] = 0
		})
	})
}
local v5 = table.freeze
local v6 = {
	["outer"] = 3,
	["inner"] = 1.2,
	["thick"] = 0.9,
	["over"] = 0.55,
	["color"] = "#FFD23F",
	["sparkles"] = nil,
	["sparkles"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["rate"] = nil,
		["lifetime"] = nil,
		["speed"] = nil,
		["size"] = nil,
		["from"] = "#FFF4C2",
		["to"] = "#FFD23F",
		["rate"] = table.freeze({
			["High"] = 5,
			["Mid"] = 3
		}),
		["lifetime"] = { 1, 1.8 },
		["speed"] = { 0.6, 1.6 },
		["size"] = { 0.35, 0.55, 0 }
	})
}
v4.star = v5(v6)
v4.skirt = table.freeze({
	["radius"] = 5.6,
	["inner"] = 4.9,
	["thick"] = 0.12,
	["rim"] = "#F2EEE4",
	["cloth"] = "#C42A24",
	["material"] = "Fabric"
})
v4.collider = table.freeze({
	["radius"] = 4,
	["height"] = 12
})
v4.presents = v1
v4.bow = table.freeze({
	["w"] = 0.62,
	["h"] = 0.34,
	["d"] = 0.24,
	["tilt"] = 32
})
v4.ready = table.freeze({
	["hopS"] = 2.4,
	["hop"] = 0.32,
	["hopT"] = 0.36,
	["rate"] = nil,
	["rate"] = table.freeze({
		["High"] = 4,
		["Mid"] = 2
	})
})
v4.open = table.freeze({
	["lift"] = 3.2,
	["spin"] = 220,
	["seconds"] = 0.65,
	["burst"] = 26,
	["colors"] = nil,
	["colors"] = table.freeze({
		"#E5322D",
		"#F2C14E",
		"#3A7BE0",
		"#7CFF6B",
		"#F2EEE4"
	})
})
local v7 = v3(v4)
local v8 = {
	["source"] = "present",
	["keyPrefix"] = "p",
	["dayS"] = 86400,
	["dayStart"] = 28800,
	["endsAt"] = 1798790400,
	["christmas"] = nil,
	["tiers"] = nil,
	["pollS"] = 1,
	["reach"] = 18,
	["prompt"] = nil,
	["text"] = nil,
	["openWaitS"] = 5,
	["tree"] = nil,
	["christmas"] = table.freeze({
		["from"] = 1798185600,
		["to"] = 1798272000
	}),
	["tiers"] = table.freeze({
		["normal"] = "iron",
		["christmas"] = "construct"
	}),
	["prompt"] = table.freeze({
		["action"] = "OPEN",
		["object"] = "PRESENT",
		["waiting"] = "NEXT PRESENT",
		["key"] = "E",
		["distance"] = 10,
		["up"] = 2.3
	}),
	["text"] = table.freeze({
		["coins"] = "+%s COINS",
		["reasons"] = nil,
		["reasons"] = table.freeze({
			["Locked"] = "NOT NOW",
			["Error"] = "TRY AGAIN SOON"
		})
	}),
	["tree"] = v7
}
return table.freeze(v8)