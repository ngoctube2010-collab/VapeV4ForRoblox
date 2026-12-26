local v1 = {
	["Potato"] = {
		["flash"] = false,
		["exposure"] = 0.15,
		["saturation"] = 0,
		["bloom"] = false,
		["sunRays"] = false,
		["drones"] = 0,
		["fireworkLight"] = false,
		["spot"] = false,
		["spotShadows"] = false,
		["ward"] = false,
		["floods"] = false
	},
	["Low"] = {
		["flash"] = true,
		["exposure"] = 0.3,
		["saturation"] = 0.12,
		["bloom"] = true,
		["sunRays"] = true,
		["confetti"] = nil,
		["drones"] = 2,
		["fireworks"] = nil,
		["fireworkLight"] = false,
		["spot"] = true,
		["spotShadows"] = false,
		["ward"] = true,
		["floods"] = true,
		["confetti"] = {
			["burst"] = 40,
			["rate"] = 12
		},
		["fireworks"] = {
			["count"] = 4,
			["everyS"] = 1.6
		}
	},
	["Mid"] = {
		["flash"] = true,
		["exposure"] = 0.3,
		["saturation"] = 0.12,
		["bloom"] = true,
		["sunRays"] = true,
		["confetti"] = nil,
		["drones"] = 4,
		["fireworks"] = nil,
		["fireworkLight"] = true,
		["spot"] = true,
		["spotShadows"] = true,
		["ward"] = true,
		["floods"] = true,
		["confetti"] = {
			["burst"] = 80,
			["rate"] = 25
		},
		["fireworks"] = {
			["count"] = 6,
			["everyS"] = 1.1
		}
	},
	["High"] = {
		["flash"] = true,
		["exposure"] = 0.3,
		["saturation"] = 0.12,
		["bloom"] = true,
		["sunRays"] = true,
		["confetti"] = nil,
		["drones"] = 4,
		["fireworks"] = nil,
		["fireworkLight"] = true,
		["spot"] = true,
		["spotShadows"] = true,
		["ward"] = true,
		["floods"] = true,
		["confetti"] = {
			["burst"] = 80,
			["rate"] = 25
		},
		["fireworks"] = {
			["count"] = 6,
			["everyS"] = 1.1
		}
	}
}
local v2 = {
	["drawStuds"] = 400,
	["pairStuds"] = 40,
	["lateS"] = 0.25,
	["groundRayStuds"] = 14,
	["recentreS"] = 0.5,
	["moveStuds"] = 0.5,
	["flash"] = nil,
	["lift"] = nil,
	["duck"] = nil,
	["pillar"] = nil,
	["ring"] = nil,
	["sweep"] = nil,
	["confetti"] = nil,
	["spot"] = nil,
	["drones"] = nil,
	["fireworks"] = nil,
	["ward"] = nil,
	["floods"] = nil,
	["folder"] = "VictoryLight",
	["tiers"] = nil,
	["flash"] = {
		["name"] = "VictoryGrade",
		["brightness"] = 0.35,
		["brightnessS"] = 0.4,
		["saturationFrom"] = -0.5,
		["saturationPeak"] = 0.15,
		["saturationPeakAt"] = 1.2,
		["saturationEndAt"] = 4,
		["contrast"] = 0.1,
		["contrastUntil"] = 4,
		["contrastReleaseS"] = 0.6
	},
	["lift"] = {
		["bloom"] = nil,
		["sunRays"] = 0.12,
		["attackS"] = 0.6,
		["holdS"] = 16,
		["releaseS"] = 1.5,
		["bloom"] = {
			["intensity"] = 0.8,
			["size"] = 32,
			["threshold"] = 1.4
		}
	},
	["duck"] = {
		["reason"] = "victory",
		["groups"] = nil,
		["attackS"] = 0.25,
		["holdS"] = 6,
		["releaseS"] = 1.5,
		["groups"] = {
			["SFX"] = 0.4,
			["Ambience"] = 0.3
		}
	}
}
local v3 = {
	["behindStuds"] = 3,
	["near"] = nil,
	["close"] = nil,
	["height"] = 260,
	["dropS"] = 0.35,
	["lightEmission"] = 1,
	["settleAt"] = 0.6,
	["settleS"] = 1.4,
	["settleKeep"] = 0.3,
	["settleKeepInner"] = 0.15,
	["outer"] = nil,
	["inner"] = nil,
	["sound"] = "VictoryBeam",
	["near"] = {
		["from"] = 3,
		["to"] = 7
	},
	["close"] = {
		["within"] = 16,
		["blend"] = 8,
		["keep"] = 0.3,
		["keepInner"] = 0.15,
		["inS"] = 0.2
	},
	["outer"] = {
		["width"] = 18,
		["color"] = "#FFF4DA",
		["transparency"] = nil,
		["transparency"] = {
			{ 0, 0.9 },
			{ 0.017, 0.35 },
			{ 0.6, 0.7 },
			{ 1, 1 }
		}
	},
	["inner"] = {
		["width"] = 8,
		["color"] = "#FFFFFF",
		["transparency"] = nil,
		["transparency"] = {
			{ 0, 0.8 },
			{ 0.017, 0.1 },
			{ 1, 0.9 }
		}
	}
}
v2.pillar = v3
v2.ring = {
	["color"] = "#E8B53A",
	["height"] = 0.08,
	["band"] = 0.8,
	["from"] = 2,
	["to"] = 16,
	["toPair"] = 24,
	["growS"] = 0.6,
	["transparencyFrom"] = 0.2,
	["transparencyTo"] = 1,
	["lift"] = 0.12
}
v2.sweep = {
	["radius"] = 24,
	["seconds"] = 0.6,
	["fadeS"] = 0.3
}
v2.confetti = {
	["at"] = 0.35,
	["fallS"] = 6,
	["height"] = 38,
	["sheet"] = 22,
	["colors"] = nil,
	["lifetime"] = nil,
	["speed"] = nil,
	["spread"] = 30,
	["rotSpeed"] = 200,
	["size"] = 0.4,
	["acceleration"] = -2,
	["drag"] = 0.6,
	["lightEmission"] = 0.2,
	["lightInfluence"] = 0.7,
	["texture"] = "rbxassetid://7337934814",
	["fallback"] = "rbxasset://textures/particles/sparkles_main.dds",
	["fallbackSize"] = 0.9,
	["checkAfterS"] = 20,
	["sound"] = "ConfettiBurst",
	["colors"] = { "#ECEBE6", "#E5322D", "#E8B53A" },
	["lifetime"] = { 5, 7 },
	["speed"] = { 6, 10 }
}
v2.spot = {
	["at"] = 0.6,
	["height"] = 30,
	["brightness"] = 5,
	["rampS"] = 0.4,
	["range"] = 45,
	["angle"] = 40,
	["color"] = "#FFF1D6",
	["tag"] = "ShadowLight"
}
v2.drones = {
	["at"] = 1,
	["flyS"] = 1.6,
	["fromHeight"] = 60,
	["fromRadius"] = 26,
	["radius"] = 16,
	["height"] = 9,
	["degPerS"] = 14,
	["startDeg"] = 20,
	["bob"] = 0.4,
	["bobHz"] = 0.6,
	["bobBlendS"] = 0.6,
	["lookHeight"] = 4,
	["parkHeight"] = 400,
	["hover"] = "DroneHover",
	["hoverLoops"] = 2
}
v2.fireworks = {
	["at"] = 1.5,
	["sparks"] = 44,
	["height"] = nil,
	["within"] = 45,
	["minOut"] = 20,
	["facingSpreadDeg"] = 70,
	["colors"] = nil,
	["lifetime"] = nil,
	["speed"] = nil,
	["drag"] = 2.5,
	["gravity"] = -9,
	["size"] = 5.5,
	["brightness"] = 1.6,
	["squash"] = 0,
	["lightEmission"] = 0.6,
	["texture"] = "sparkStreak",
	["light"] = nil,
	["sound"] = "FireworkPop",
	["height"] = { 14, 26 },
	["colors"] = { "#E5322D", "#ECEBE6", "#E8B53A" },
	["lifetime"] = { 1.2, 1.9 },
	["speed"] = { 30, 46 },
	["light"] = {
		["range"] = 60,
		["brightness"] = 3,
		["fadeS"] = 0.5
	}
}
v2.ward = {
	["at"] = 2,
	["fadeS"] = 0.6,
	["size"] = 12,
	["height"] = 0.1,
	["color"] = "#E5322D",
	["transparency"] = 0.35,
	["material"] = "Neon",
	["lift"] = 0.06
}
v2.floods = {
	["from"] = 0.2,
	["to"] = 1.4,
	["angle"] = 35,
	["brightness"] = 1.6,
	["radius"] = 140,
	["aimHeight"] = 2
}
v2.tiers = v1
local function v_u_6(p4) -- name: deepFreeze
	-- upvalues: (copy) v_u_6
	if type(p4) == "table" and not table.isfrozen(p4) then
		for _, v5 in p4 do
			v_u_6(v5)
		end
		table.freeze(p4)
	end
	return p4
end
return v_u_6(v2)