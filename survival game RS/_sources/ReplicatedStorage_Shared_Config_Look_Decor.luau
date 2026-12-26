local v1 = {
	["rangeStuds"] = 140,
	["coneDeg"] = 120,
	["loseRangeMult"] = 1.12,
	["loseConeDeg"] = 8,
	["sweepDeg"] = 50,
	["sweepPeriodS"] = 12,
	["idlePitchDeg"] = -24,
	["pitchMinDeg"] = -72,
	["pitchMaxDeg"] = 18,
	["springHz"] = 3,
	["springDamping"] = 0.8,
	["maxYawRateDeg"] = 90,
	["reacquireS"] = 4,
	["droopPitchDeg"] = -78,
	["droopDamping"] = 0.35,
	["builtPitchDeg"] = -24,
	["poseEpsilonRad"] = 0.0006,
	["aimHeight"] = 1.5,
	["tallyOn"] = "#E5322D",
	["tallyOffMix"] = 0.12,
	["shutter"] = "CameraShutter",
	["shutterGapS"] = 6,
	["tiers"] = nil,
	["tiers"] = {
		["High"] = {
			["fastCount"] = 8,
			["fastHz"] = 30,
			["slowHz"] = 5,
			["drawStuds"] = 280
		},
		["Mid"] = {
			["fastCount"] = 6,
			["fastHz"] = 30,
			["slowHz"] = 5,
			["drawStuds"] = 240
		},
		["Low"] = {
			["fastCount"] = 4,
			["fastHz"] = 20,
			["slowHz"] = 4,
			["drawStuds"] = 180
		},
		["Potato"] = {
			["fastCount"] = 2,
			["fastHz"] = 15,
			["slowHz"] = 2,
			["drawStuds"] = 140
		}
	}
}
local v2 = {
	["ledOn"] = "#E5322D",
	["ledOffMix"] = 0.18,
	["ledHz"] = 2,
	["holdMinS"] = 3,
	["holdCharsPerS"] = 14,
	["holdExtraS"] = 1.5,
	["checkHz"] = 10,
	["drawStuds"] = nil,
	["drawStuds"] = {
		["High"] = 200,
		["Mid"] = 160,
		["Low"] = 120,
		["Potato"] = 80
	}
}
local v3 = {
	["onAtHour"] = 16.3,
	["offAtHour"] = 6.5,
	["staggerS"] = 4,
	["pitZone"] = "pit",
	["lensOn"] = "#F4F1E6",
	["lensOff"] = "#6E6C64",
	["lensOffMaterial"] = "SmoothPlastic",
	["spotRange"] = 320,
	["spots"] = nil,
	["refreshS"] = 0.5,
	["clunk"] = "FloodlightClunk",
	["clunkRange"] = 140,
	["spots"] = {
		["High"] = 8,
		["Mid"] = 6,
		["Low"] = 4,
		["Potato"] = 2
	}
}
local v4 = {
	["minDaylight"] = 0.45,
	["zones"] = nil,
	["tiers"] = nil,
	["anchorStuds"] = nil,
	["reanchorStuds"] = 240,
	["heightStuds"] = nil,
	["ringStuds"] = nil,
	["spreadStuds"] = 6,
	["angularSpeed"] = 0.32,
	["bobStuds"] = 1.6,
	["flapHz"] = 2.4,
	["flapDeg"] = 28,
	["wing"] = nil,
	["color"] = "#2A2724",
	["updateHz"] = 20,
	["drawStuds"] = 360,
	["viewMarginDeg"] = 15,
	["zones"] = {
		["cornucopia"] = true,
		["pinewood"] = true,
		["falls"] = true,
		["lake"] = true,
		["goldfields"] = true,
		["outpost"] = true,
		["fenmarsh"] = true,
		["greyrock"] = true,
		["ruins"] = true,
		["brookway"] = true,
		["plaza"] = true,
		["stacks"] = true,
		["heights"] = true,
		["market"] = true,
		["canal"] = true,
		["lagoon"] = true,
		["temple"] = true,
		["rootworks"] = true,
		["station"] = true,
		["gardens"] = true,
		["town"] = true,
		["railyard"] = true,
		["dunes"] = true,
		["flats"] = true,
		["canyon"] = true,
		["mine"] = true,
		["mesas"] = true,
		["boneyard"] = true,
		["ranch"] = true,
		["oasis"] = true,
		["basin"] = true,
		["runs"] = true,
		["teeth"] = true,
		["array"] = true,
		["pinewall"] = true,
		["kestrel"] = true,
		["deepwood"] = true,
		["glass"] = true,
		["drifts"] = true
	},
	["tiers"] = {
		["High"] = {
			["flocks"] = 2,
			["birds"] = 6
		},
		["Mid"] = {
			["flocks"] = 2,
			["birds"] = 5
		},
		["Low"] = {
			["flocks"] = 1,
			["birds"] = 4
		},
		["Potato"] = {
			["flocks"] = 1,
			["birds"] = 3
		}
	},
	["anchorStuds"] = { 70, 150 },
	["heightStuds"] = { 42, 70 },
	["ringStuds"] = { 18, 34 },
	["wing"] = { 1.1, 0.1, 0.5 }
}
local v5 = {
	["kind"] = "crow",
	["kinds"] = nil,
	["sets"] = nil,
	["updateHz"] = 20,
	["drawStuds"] = 420,
	["viewMarginDeg"] = 15
}
local v6 = {
	["crow"] = {
		["minDaylight"] = 0.15,
		["birds"] = nil,
		["count"] = 6,
		["ring"] = 12,
		["ringSpread"] = 2,
		["spreadStuds"] = 3,
		["angularSpeed"] = 0.42,
		["bobStuds"] = 1.4,
		["flapHz"] = 1.8,
		["flapDeg"] = 34,
		["wing"] = nil,
		["color"] = "#141417",
		["birds"] = {
			["High"] = 6,
			["Mid"] = 6,
			["Low"] = 5,
			["Potato"] = 4
		},
		["wing"] = { 1.9, 0.14, 0.8 }
	},
	["vulture"] = {
		["minDaylight"] = 0.15,
		["birds"] = nil,
		["count"] = 6,
		["ring"] = 14,
		["ringSpread"] = 2.5,
		["spreadStuds"] = 4,
		["angularSpeed"] = 0.2,
		["bobStuds"] = 2.2,
		["flapHz"] = 0.35,
		["flapDeg"] = 9,
		["wing"] = nil,
		["color"] = "#2A211C",
		["birds"] = {
			["High"] = 6,
			["Mid"] = 6,
			["Low"] = 5,
			["Potato"] = 4
		},
		["wing"] = { 3.4, 0.16, 1.4 }
	}
}
local v7 = {
	["minDaylight"] = 0,
	["birds"] = nil,
	["count"] = 10,
	["ring"] = 6,
	["ringSpread"] = 2.5,
	["spreadStuds"] = 3,
	["angularSpeed"] = 1.5,
	["bobStuds"] = 1.8,
	["flapHz"] = 9,
	["flapDeg"] = 55,
	["wing"] = nil,
	["color"] = "#18141A",
	["burst"] = nil,
	["birds"] = {
		["High"] = 10,
		["Mid"] = 8,
		["Low"] = 6,
		["Potato"] = 4
	},
	["wing"] = { 0.8, 0.06, 0.45 },
	["burst"] = {
		["everyS"] = nil,
		["lastS"] = 9,
		["emergeS"] = 2.2,
		["staggerS"] = 0.22,
		["out"] = 16,
		["climb"] = 10,
		["everyS"] = { 25, 45 }
	}
}
v6.bat = v7
v5.kinds = v6
v5.sets = {
	["OpenGrave"] = {
		["kind"] = "vulture",
		["up"] = 30
	}
}
local v8 = {
	["rpm"] = 8,
	["sense"] = -1,
	["reach"] = 13.2,
	["updateHz"] = nil,
	["drawStuds"] = 700,
	["viewMarginDeg"] = 15,
	["updateHz"] = {
		["High"] = 60,
		["Mid"] = 60,
		["Low"] = 30,
		["Potato"] = 20
	}
}
local v9 = {
	["models"] = nil,
	["updateHz"] = nil,
	["drawStuds"] = 400,
	["viewMarginDeg"] = 15,
	["models"] = {
		["Windpump"] = {
			["part"] = "Wheel",
			["socket"] = "Wheel",
			["rpm"] = 24,
			["sense"] = -1,
			["reach"] = 4.2
		},
		["MineHeadframe"] = {
			["part"] = "Wheel",
			["socket"] = "Wheel",
			["rpm"] = 7,
			["sense"] = 1,
			["reach"] = 2.9
		},
		["Chapel"] = {
			["part"] = "Bell",
			["socket"] = "Bell",
			["swingDeg"] = 8,
			["periodS"] = 3.6,
			["reach"] = 1.7
		},
		["Mission"] = {
			["part"] = "Bell",
			["socket"] = "Bell",
			["swingDeg"] = 8,
			["periodS"] = 4.4,
			["reach"] = 2.9
		}
	},
	["updateHz"] = {
		["High"] = 30,
		["Mid"] = 30,
		["Low"] = 20,
		["Potato"] = 10
	}
}
local v10 = {
	["updateHz"] = nil,
	["pickS"] = 0.25,
	["viewMarginDeg"] = 15,
	["color"] = "#C8AE7C",
	["alphaStep"] = 0.1,
	["shadow"] = nil,
	["rustle"] = "TumbleRustle",
	["updateHz"] = {
		["High"] = 60,
		["Mid"] = 60,
		["Low"] = 30,
		["Potato"] = 20
	},
	["shadow"] = {
		["High"] = true,
		["Mid"] = true,
		["Low"] = false,
		["Potato"] = false
	}
}
local v11 = {
	["models"] = nil,
	["segment"] = 1.4,
	["width"] = 0.2,
	["color"] = "#35562C",
	["leaf"] = nil,
	["swayDeg"] = 6,
	["bend"] = 0.6,
	["periodS"] = nil,
	["lagS"] = 0.35,
	["updateHz"] = nil,
	["drawStuds"] = 160,
	["viewMarginDeg"] = 15,
	["models"] = {
		["MarketHall"] = {
			{
				-7,
				12.27,
				-4,
				3.2
			},
			{
				-7,
				10.27,
				-10,
				2
			},
			{
				4,
				12.1,
				-4.5,
				3
			},
			{
				4,
				10.1,
				10.5,
				1.8
			},
			{
				15.5,
				11.93,
				5,
				3
			},
			{
				15.5,
				9.93,
				-11,
				1.8
			},
			{
				-2,
				10.6,
				9,
				2.2
			},
			{
				-8,
				9.6,
				12,
				1.4
			},
			{
				-18,
				10.77,
				-8.5,
				2.4
			},
			{
				10.5,
				13.27,
				0.8,
				3.4
			},
			{
				-17,
				8.4,
				-15.1,
				0.9
			},
			{
				-7,
				8.4,
				-15.1,
				0.8
			},
			{
				3,
				8.4,
				-15.1,
				0.7
			},
			{
				13.3,
				8.4,
				-15.1,
				0.9
			}
		},
		["StationHall"] = {
			{
				-12,
				15.7,
				-3,
				4.4
			},
			{
				-4,
				15.1,
				6,
				3.4
			},
			{
				-4,
				14.5,
				-9,
				4.8
			},
			{
				4,
				16.3,
				0,
				4
			},
			{
				4,
				14.5,
				9,
				3.2
			},
			{
				12,
				15.1,
				-6,
				4.2
			},
			{
				12,
				13.8,
				12,
				2.6
			},
			{
				20,
				15.7,
				3,
				5.2
			},
			{
				20,
				14.5,
				-9,
				3
			},
			{
				-20,
				13.8,
				-12,
				2.6
			},
			{
				-12,
				9.9,
				-14.1,
				1.4
			},
			{
				0,
				9.9,
				-14.1,
				1.8
			},
			{
				12,
				9.9,
				-14.1,
				1.2
			}
		}
	},
	["leaf"] = {
		["size"] = { 0.8, 0.5, 0.08 },
		["colors"] = { "#3E7A3A", "#2F5A2C" }
	},
	["periodS"] = { 3.2, 5 },
	["updateHz"] = {
		["High"] = 20,
		["Mid"] = 20,
		["Low"] = 12,
		["Potato"] = 8
	}
}
local v12 = {
	["models"] = nil,
	["thickness"] = 0.16,
	["color"] = "#7A5232",
	["material"] = "WoodPlanks",
	["maxOpenDeg"] = 82,
	["stiffness"] = 60,
	["damping"] = 2.2,
	["bodyRadius"] = 1.2,
	["bodyBelow"] = 3.5,
	["bodyAbove"] = 2.5,
	["stepDeg"] = 3,
	["maxStepS"] = 0.03333333333333333,
	["updateHz"] = nil,
	["drawStuds"] = 140,
	["viewMarginDeg"] = 15
}
local v13 = {
	["Saloon"] = {
		["sockets"] = nil,
		["size"] = "BatwingSize",
		["sockets"] = { "Batwing1", "Batwing2" }
	}
}
v12.models = v13
v12.updateHz = {
	["High"] = 60,
	["Mid"] = 60,
	["Low"] = 30,
	["Potato"] = 20
}
local v14 = {
	["models"] = nil,
	["hands"] = nil,
	["thickness"] = 0.06,
	["color"] = "#1C1E1D",
	["updateHz"] = nil,
	["drawStuds"] = 600,
	["viewMarginDeg"] = 15
}
local v15 = {
	["ClockTower"] = {
		["faces"] = {
			{ 0, 0, -1 },
			{ 0, 0, 1 },
			{ 1, 0, 0 }
		}
	}
}
v14.models = v15
v14.hands = {
	{
		["length"] = 0.85,
		["tail"] = 0.12,
		["width"] = 0.22,
		["lift"] = 0.08,
		["rpm"] = 6
	},
	{
		["length"] = 0.55,
		["tail"] = 0.1,
		["width"] = 0.36,
		["lift"] = 0.03,
		["rpm"] = 0.5
	}
}
v14.updateHz = {
	["High"] = 30,
	["Mid"] = 30,
	["Low"] = 20,
	["Potato"] = 10
}
local v16 = {
	["zones"] = nil,
	["tiers"] = nil,
	["lift"] = 3,
	["depth"] = 4,
	["groundStuds"] = 300,
	["readsPerStep"] = 1,
	["per10k"] = 1.5,
	["texture"] = "rbxasset://textures/particles/smoke_main.dds",
	["colors"] = nil,
	["size"] = nil,
	["transparency"] = nil,
	["lifetime"] = nil,
	["speed"] = nil,
	["spreadDeg"] = 80,
	["drift"] = 0.12,
	["rotSpeed"] = 4,
	["zones"] = {
		["flats"] = true
	},
	["tiers"] = {
		["High"] = true
	},
	["colors"] = { "#F7F0E2", "#EADFC8" },
	["size"] = { 20, 36 },
	["transparency"] = { 1, 0.82, 1 },
	["lifetime"] = { 16, 24 },
	["speed"] = { 0.2, 0.6 }
}
local v17 = {
	["marginDeg"] = 12
}
local function v_u_20(p18) -- name: deepFreeze
	-- upvalues: (copy) v_u_20
	if type(p18) == "table" and not table.isfrozen(p18) then
		for _, v19 in p18 do
			v_u_20(v19)
		end
		table.freeze(p18)
	end
	return p18
end
v_u_20(v1)
v_u_20(v2)
v_u_20(v3)
v_u_20(v4)
v_u_20(v5)
v_u_20(v8)
v_u_20(v9)
v_u_20(v10)
v_u_20(v11)
v_u_20(v12)
v_u_20(v14)
v_u_20(v16)
v_u_20(v17)
return table.freeze({
	["camera"] = nil,
	["speaker"] = nil,
	["floodlight"] = nil,
	["birds"] = nil,
	["roost"] = nil,
	["sails"] = nil,
	["spinners"] = nil,
	["tumbleweeds"] = nil,
	["vines"] = nil,
	["batwings"] = nil,
	["clocks"] = nil,
	["haze"] = nil,
	["view"] = nil,
	["folder"] = "LookDecor",
	["camera"] = v1,
	["speaker"] = v2,
	["floodlight"] = v3,
	["birds"] = v4,
	["roost"] = v5,
	["sails"] = v8,
	["spinners"] = v9,
	["tumbleweeds"] = v10,
	["vines"] = v11,
	["batwings"] = v12,
	["clocks"] = v14,
	["haze"] = v16,
	["view"] = v17
})