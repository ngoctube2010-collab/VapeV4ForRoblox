local v1 = require("./Palette")
local v2 = table.freeze({
	["coinStep"] = 10,
	["tickS"] = 0.25,
	["wordS"] = 1,
	["maxStepS"] = 5,
	["tiers"] = nil,
	["odds"] = nil,
	["mark"] = "gym",
	["coinKey"] = "gym_",
	["tiers"] = table.freeze({
		["worn"] = 0.074,
		["iron"] = 0.282,
		["gilded"] = 0.47,
		["construct"] = 0.174
	}),
	["odds"] = table.freeze({
		["epic"] = 0.01,
		["legendary"] = 0.0002
	})
})
local v3 = table.freeze({
	["x0"] = 57.5,
	["x1"] = 83.5,
	["z0"] = 30,
	["z1"] = 65.5,
	["top"] = 0.05,
	["thick"] = 0.35
})
local v4 = table.freeze({
	["z"] = nil,
	["columns"] = 3,
	["x0"] = 62,
	["pitch"] = 8.5,
	["head"] = 1,
	["z"] = table.freeze({
		34.5,
		43.5,
		52.5,
		61.5
	})
})
local v5 = table.freeze
local v6 = {
	["bench"] = nil,
	["rack"] = nil,
	["bar"] = nil,
	["seat"] = nil,
	["tile"] = nil,
	["prompt"] = nil,
	["stand"] = nil,
	["reach"] = 11,
	["bench"] = table.freeze({
		["top"] = 1.3,
		["pad"] = nil,
		["rail"] = nil,
		["legs"] = nil,
		["leg"] = 0.3,
		["foot"] = nil,
		["pad"] = table.freeze({
			["z0"] = -2.5,
			["z1"] = 0.9,
			["width"] = 1.2,
			["thick"] = 0.3
		}),
		["rail"] = table.freeze({
			["width"] = 0.4,
			["thick"] = 0.25,
			["inset"] = 0.2
		}),
		["legs"] = table.freeze({ -2.15, 0.55 }),
		["foot"] = table.freeze({
			["width"] = 1.6,
			["height"] = 0.15,
			["depth"] = 0.3
		})
	})
}
local v7 = table.freeze
local v8 = {
	["x"] = 2.2,
	["z"] = -2.65,
	["size"] = 0.35,
	["height"] = 4.6,
	["solid"] = 1.8,
	["hook"] = nil,
	["cap"] = nil,
	["base"] = nil,
	["hook"] = table.freeze({
		["y"] = 3.45,
		["z"] = -2.4,
		["size"] = nil,
		["size"] = table.freeze({ 0.3, 0.2, 0.45 })
	}),
	["cap"] = table.freeze({
		["size"] = 0.45,
		["height"] = 0.15
	}),
	["base"] = table.freeze({
		["height"] = 0.2,
		["depth"] = 0.5
	})
}
v6.rack = v7(v8)
v6.bar = table.freeze({
	["length"] = 7.2,
	["diameter"] = 0.2,
	["home"] = nil,
	["inner"] = nil,
	["outer"] = nil,
	["home"] = table.freeze({ 0, 3.66, -2.4 }),
	["inner"] = table.freeze({
		["x"] = 2.75,
		["thick"] = 0.25,
		["diameter"] = 1.3
	}),
	["outer"] = table.freeze({
		["x"] = 3.05,
		["thick"] = 0.3,
		["diameter"] = 1.8
	})
})
v6.seat = table.freeze({
	["size"] = nil,
	["z"] = -0.4,
	["size"] = table.freeze({ 1, 0.2, 1 })
})
v6.tile = table.freeze({
	["width"] = 7.6,
	["z0"] = -3.4,
	["z1"] = 2.4,
	["thick"] = 0.06
})
v6.prompt = table.freeze({
	["y"] = 4.2,
	["distance"] = 7,
	["key"] = "E"
})
v6.stand = table.freeze({
	["x"] = 2,
	["z"] = 0.8,
	["holdS"] = 0.3
})
local v9 = v5(v6)
local v10 = table.freeze({
	["torso"] = nil,
	["shoulder"] = nil,
	["grip"] = 0.3,
	["lockout"] = 3.55,
	["depth"] = 1.15,
	["hip"] = nil,
	["foot"] = nil,
	["periodS"] = 2.9,
	["down"] = 0.5,
	["up"] = 0.33,
	["unrackS"] = 0.6,
	["rerackS"] = 0.4,
	["nearStuds"] = 150,
	["lodStuds"] = 60,
	["lodFrames"] = 3,
	["torso"] = table.freeze({
		["y"] = 1.8,
		["z"] = -0.6
	}),
	["shoulder"] = table.freeze({
		["x"] = 1.5,
		["z"] = -1.1
	}),
	["hip"] = table.freeze({
		["x"] = 0.5,
		["z"] = 0.4
	}),
	["foot"] = table.freeze({
		["x"] = 1.25,
		["y"] = 0.05
	})
})
local v11 = table.freeze({
	["eye"] = nil,
	["look"] = nil,
	["priority"] = 40,
	["blendIn"] = 0.35,
	["blendOut"] = 0.35,
	["eye"] = table.freeze({ 5.5, 4.8, 4.5 }),
	["look"] = table.freeze({ 0, 2.5, -1.2 })
})
local v12 = table.freeze({
	["pad"] = "#8C8D89",
	["padEdge"] = nil,
	["tile"] = "#24262A",
	["cushion"] = "#1F2124",
	["cushionTrim"] = nil,
	["steel"] = nil,
	["steelLight"] = "#565B62",
	["bar"] = "#B9BDC2",
	["plate"] = nil,
	["plateInner"] = nil,
	["cap"] = nil,
	["hazard"] = nil,
	["ink"] = nil,
	["white"] = nil,
	["pop"] = nil,
	["barSteel"] = "#DCE1E6",
	["barBlack"] = "#2A2C30",
	["barGold"] = "#D2A73F",
	["plateSteel"] = "#4E5864",
	["plateRed"] = "#C62B26",
	["plateGold"] = "#D2A73F",
	["plateWhite"] = nil,
	["collar"] = "#8F959C",
	["padEdge"] = v1.SteelDeck,
	["cushionTrim"] = v1.SignalRed,
	["steel"] = v1.Steel,
	["plate"] = v1.HazardInk,
	["plateInner"] = v1.SignalRed,
	["cap"] = v1.SignalRed,
	["hazard"] = v1.HazardAmber,
	["ink"] = v1.ConstructInk,
	["white"] = v1.ConstructWhite,
	["pop"] = v1.HazardAmber,
	["plateWhite"] = v1.ConstructWhite
})
local v13 = table.freeze({
	["everyS"] = 6,
	["openS"] = 2,
	["graceS"] = 0.4,
	["activeS"] = 2.5,
	["mult"] = 2,
	["key"] = "F",
	["pad"] = "ButtonR2"
})
local v14 = table.freeze
local v15 = {
	["ladder"] = nil,
	["bonus"] = 0.05,
	["mark"] = "bell",
	["x0"] = 2.625,
	["gap"] = 0.025,
	["looks"] = nil,
	["collar"] = nil,
	["flashS"] = 1.6,
	["ladder"] = table.freeze({
		table.freeze({
			["kind"] = "kills",
			["n"] = 2
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 4
		}),
		table.freeze({
			["kind"] = "wins",
			["n"] = 1
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 6
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 8
		}),
		table.freeze({
			["kind"] = "wins",
			["n"] = 2
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 10
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 12
		}),
		table.freeze({
			["kind"] = "wins",
			["n"] = 3
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 14
		}),
		table.freeze({
			["kind"] = "kills",
			["n"] = 16
		}),
		table.freeze({
			["kind"] = "wins",
			["n"] = 4
		})
	}),
	["looks"] = table.freeze({
		table.freeze({
			["bar"] = "bar",
			["length"] = 7.2,
			["plates"] = nil,
			["plates"] = table.freeze({ table.freeze({
					["d"] = 1.3,
					["t"] = 0.25,
					["c"] = "plateInner"
				}), table.freeze({
					["d"] = 1.8,
					["t"] = 0.3,
					["c"] = "plate"
				}) })
		}),
		table.freeze({
			["bar"] = "bar",
			["length"] = 7.2,
			["plates"] = nil,
			["plates"] = table.freeze({ table.freeze({
					["d"] = 1.3,
					["t"] = 0.25,
					["c"] = "plateInner"
				}), table.freeze({
					["d"] = 1.8,
					["t"] = 0.3,
					["c"] = "plate"
				}), table.freeze({
					["d"] = 1.45,
					["t"] = 0.22,
					["c"] = "plate"
				}) })
		}),
		table.freeze({
			["bar"] = "bar",
			["length"] = 7.2,
			["plates"] = nil,
			["plates"] = table.freeze({ table.freeze({
					["d"] = 1.4,
					["t"] = 0.25,
					["c"] = "plateInner"
				}), table.freeze({
					["d"] = 1.95,
					["t"] = 0.3,
					["c"] = "plate"
				}), table.freeze({
					["d"] = 1.55,
					["t"] = 0.22,
					["c"] = "plate"
				}) })
		}),
		table.freeze({
			["bar"] = "barSteel",
			["length"] = 7.5,
			["collar"] = "collar",
			["plates"] = nil,
			["plates"] = table.freeze({ table.freeze({
					["d"] = 1.4,
					["t"] = 0.25,
					["c"] = "plateInner"
				}), table.freeze({
					["d"] = 1.95,
					["t"] = 0.3,
					["c"] = "plateSteel"
				}), table.freeze({
					["d"] = 1.6,
					["t"] = 0.22,
					["c"] = "plateSteel"
				}) })
		}),
		table.freeze({
			["bar"] = "barSteel",
			["length"] = 7.8,
			["collar"] = "collar",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 1.95,
					["t"] = 0.28,
					["c"] = "plateSteel"
				}),
				table.freeze({
					["d"] = 1.95,
					["t"] = 0.28,
					["c"] = "plateSteel"
				}),
				table.freeze({
					["d"] = 1.6,
					["t"] = 0.2,
					["c"] = "plateInner"
				}),
				table.freeze({
					["d"] = 1.3,
					["t"] = 0.18,
					["c"] = "plateSteel"
				})
			})
		}),
		table.freeze({
			["bar"] = "barSteel",
			["length"] = 7.8,
			["collar"] = "collar",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.05,
					["t"] = 0.28,
					["c"] = "plateSteel"
				}),
				table.freeze({
					["d"] = 2.05,
					["t"] = 0.28,
					["c"] = "plateSteel"
				}),
				table.freeze({
					["d"] = 1.65,
					["t"] = 0.2,
					["c"] = "plateInner"
				}),
				table.freeze({
					["d"] = 1.35,
					["t"] = 0.18,
					["c"] = "plateSteel"
				})
			})
		}),
		table.freeze({
			["bar"] = "barBlack",
			["length"] = 7.8,
			["collar"] = "collar",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.05,
					["t"] = 0.28,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 2.05,
					["t"] = 0.28,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 1.65,
					["t"] = 0.2,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.35,
					["t"] = 0.18,
					["c"] = "plateRed"
				})
			})
		}),
		table.freeze({
			["bar"] = "barBlack",
			["length"] = 8,
			["collar"] = "collar",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.1,
					["t"] = 0.26,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 2.1,
					["t"] = 0.26,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 1.75,
					["t"] = 0.2,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 1.5,
					["t"] = 0.18,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.25,
					["t"] = 0.16,
					["c"] = "plateRed"
				})
			})
		}),
		table.freeze({
			["bar"] = "barBlack",
			["length"] = 8,
			["collar"] = "collar",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.2,
					["t"] = 0.26,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 2.2,
					["t"] = 0.26,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 1.85,
					["t"] = 0.2,
					["c"] = "plateRed"
				}),
				table.freeze({
					["d"] = 1.55,
					["t"] = 0.18,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.3,
					["t"] = 0.16,
					["c"] = "plateRed"
				})
			})
		}),
		table.freeze({
			["bar"] = "barGold",
			["length"] = 8,
			["collar"] = "barGold",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.2,
					["t"] = 0.26,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 2.2,
					["t"] = 0.26,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.85,
					["t"] = 0.2,
					["c"] = "plateGold"
				}),
				table.freeze({
					["d"] = 1.55,
					["t"] = 0.18,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.3,
					["t"] = 0.16,
					["c"] = "plate"
				})
			})
		}),
		table.freeze({
			["bar"] = "barGold",
			["length"] = 8,
			["collar"] = "barGold",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.25,
					["t"] = 0.26,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 2.25,
					["t"] = 0.26,
					["c"] = "plateGold"
				}),
				table.freeze({
					["d"] = 1.9,
					["t"] = 0.2,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.6,
					["t"] = 0.18,
					["c"] = "plateGold"
				}),
				table.freeze({
					["d"] = 1.35,
					["t"] = 0.16,
					["c"] = "plate"
				})
			})
		}),
		table.freeze({
			["bar"] = "barGold",
			["length"] = 8,
			["collar"] = "barGold",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.25,
					["t"] = 0.26,
					["c"] = "plateWhite"
				}),
				table.freeze({
					["d"] = 2.25,
					["t"] = 0.26,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.9,
					["t"] = 0.2,
					["c"] = "plateWhite"
				}),
				table.freeze({
					["d"] = 1.6,
					["t"] = 0.18,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.35,
					["t"] = 0.16,
					["c"] = "plateGold"
				})
			})
		}),
		table.freeze({
			["bar"] = "barGold",
			["length"] = 8,
			["collar"] = "plateWhite",
			["plates"] = nil,
			["plates"] = table.freeze({
				table.freeze({
					["d"] = 2.3,
					["t"] = 0.26,
					["c"] = "plateGold"
				}),
				table.freeze({
					["d"] = 2.3,
					["t"] = 0.26,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.95,
					["t"] = 0.2,
					["c"] = "plateGold"
				}),
				table.freeze({
					["d"] = 1.6,
					["t"] = 0.18,
					["c"] = "plate"
				}),
				table.freeze({
					["d"] = 1.35,
					["t"] = 0.16,
					["c"] = "plateGold"
				})
			})
		})
	}),
	["collar"] = table.freeze({
		["d"] = 0.5,
		["t"] = 0.12
	})
}
local v16 = v14(v15)
local v17 = table.freeze
local v18 = {
	["pump"] = table.freeze({
		["size"] = 96,
		["icon"] = 0.4,
		["textSize"] = 22,
		["timer"] = 5,
		["timerGap"] = 6,
		["area"] = nil,
		["gap"] = 14,
		["grid"] = 12,
		["move"] = 120,
		["right"] = 12,
		["y"] = 0.56,
		["area"] = table.freeze({
			["x0"] = 0.26,
			["x1"] = 0.74,
			["y0"] = 0.2,
			["y1"] = 0.68
		})
	}),
	["upgrade"] = table.freeze({
		["left"] = 0,
		["top"] = 6,
		["width"] = 196,
		["height"] = 46,
		["bar"] = 6,
		["textSize"] = 16,
		["ready"] = nil,
		["chatGap"] = 10,
		["chatEveryS"] = 0.5,
		["ready"] = table.freeze({
			["textSize"] = 22,
			["subSize"] = 13,
			["pulse"] = 1.05,
			["pulseS"] = 1.2,
			["pad"] = "ButtonL2",
			["padChip"] = "L2"
		})
	}),
	["next"] = table.freeze({
		["gap"] = 6,
		["height"] = 10,
		["mark"] = 14,
		["leadS"] = 3,
		["easeS"] = 0.3,
		["slack"] = 0.08,
		["crawl"] = 0.25,
		["reset"] = 0.25,
		["cap"] = 0.995,
		["fillS"] = 0.15,
		["fullS"] = 0.25
	}),
	["chip"] = table.freeze({
		["gap"] = 8,
		["width"] = 156,
		["height"] = 62,
		["face"] = 52,
		["nameSize"] = 16,
		["countSize"] = 15,
		["bar"] = 5,
		["inS"] = 0.15,
		["glintS"] = 0.45,
		["holdS"] = 1.6,
		["outS"] = 0.3,
		["pill"] = nil,
		["merge"] = nil,
		["pill"] = table.freeze({
			["w"] = 36,
			["h"] = 16,
			["text"] = 12
		}),
		["merge"] = table.freeze({
			["flashS"] = 0.25,
			["brace"] = 0.05,
			["punch"] = 0.14,
			["hz"] = 4,
			["damp"] = 11,
			["fillAt"] = 0.06,
			["fillS"] = 0.3,
			["fullS"] = 0.22,
			["pill"] = 0.35
		})
	}),
	["card"] = table.freeze({
		["w"] = 92,
		["h"] = 128,
		["stage"] = nil,
		["riseS"] = 0.28,
		["flipS"] = 0.22,
		["holdS"] = 0.6,
		["holdBusyS"] = 0.3,
		["flyS"] = 0.38,
		["landScale"] = 0.42,
		["white"] = 0.55,
		["queue"] = 6,
		["coinSize"] = 46,
		["stage"] = table.freeze({
			["x"] = 52,
			["y"] = 140
		})
	})
}
local v19 = v17(v18)
local v20 = table.freeze
local v21 = {
	["color"] = v1.ClearGreen,
	["notice"] = table.freeze({
		["width"] = 218,
		["height"] = 48,
		["y"] = 0.44,
		["touchTop"] = 4,
		["arrow"] = 26,
		["textSize"] = 16,
		["subSize"] = 12
	}),
	["beacon"] = table.freeze({
		["width"] = 2.4,
		["height"] = 36,
		["alpha"] = 0.55,
		["breathe"] = 0.2,
		["breatheS"] = 1.8,
		["board"] = nil,
		["board"] = table.freeze({
			["width"] = 9,
			["height"] = 5.4,
			["y"] = 24,
			["bob"] = 1.2,
			["bobS"] = 1.4,
			["maxDistance"] = 420
		})
	})
}
local v22 = v20(v21)
local v23 = table.freeze({
	["at"] = nil,
	["facing"] = nil,
	["board"] = nil,
	["plate"] = 0.1,
	["arm"] = 0.3,
	["mast"] = nil,
	["pixelsPerStud"] = 32,
	["maxDistance"] = 100,
	["title"] = "CONDITIONING",
	["sub"] = "GET STRONGER",
	["at"] = table.freeze({ 78, 30.15 }),
	["facing"] = table.freeze({ 0, -1 }),
	["board"] = table.freeze({
		["width"] = 10,
		["height"] = 3.2,
		["thick"] = 0.3,
		["bottom"] = 14.5
	}),
	["mast"] = table.freeze({
		["reach"] = 17,
		["size"] = 0.6,
		["over"] = 0.4
	})
})
local v24 = table.freeze({
	["lift"] = "LIFT",
	["object"] = "GET STRONGER",
	["card"] = "+%d %s",
	["coins"] = "+%d COINS",
	["pump"] = "PUMP",
	["upgrade"] = "UPGRADE",
	["ready"] = "UPGRADE",
	["readySub"] = "TO BAR %d",
	["chipCount"] = "%d/%d",
	["chipLevel"] = "LV %d",
	["chipUp"] = "LEVEL UP",
	["chipNew"] = "UNLOCKED",
	["chipCoins"] = "COINS",
	["guide"] = "BAR UPGRADE READY",
	["guideSub"] = "LIFT AT THE GYM",
	["beacon"] = "UPGRADE",
	["kills"] = "%d/%d KILLS",
	["kill"] = "%d/%d KILL",
	["wins"] = "%d/%d WINS",
	["win"] = "%d/%d WIN",
	["top"] = "MAX",
	["level"] = "BAR %d",
	["leveled"] = "BAR UPGRADED",
	["reasons"] = nil,
	["upgradeBusy"] = "TRY AGAIN",
	["reasons"] = table.freeze({
		["Taken"] = "STATION IN USE",
		["TooFar"] = "TOO FAR",
		["Busy"] = "ENTERING THE TRIALS",
		["Seated"] = "ALREADY LIFTING",
		["NotReady"] = "NOT READY",
		["NotFound"] = "LIFT TO UPGRADE",
		["Top"] = "BAR AT MAX"
	})
})
local v25 = table.freeze
local v26 = {
	["pay"] = nil,
	["zone"] = nil,
	["rows"] = nil,
	["station"] = nil,
	["pose"] = nil,
	["view"] = nil,
	["colors"] = nil,
	["sign"] = nil,
	["text"] = nil,
	["pump"] = nil,
	["bell"] = nil,
	["hud"] = nil,
	["guide"] = nil,
	["sounds"] = nil,
	["pop"] = nil,
	["modelName"] = "Gym",
	["tags"] = nil,
	["partBudget"] = 300,
	["pay"] = v2,
	["zone"] = v3,
	["rows"] = v4,
	["station"] = v9,
	["pose"] = v10,
	["view"] = v11,
	["colors"] = v12,
	["sign"] = v23,
	["text"] = v24,
	["pump"] = v13,
	["bell"] = v16,
	["hud"] = v19,
	["guide"] = v22,
	["sounds"] = table.freeze({
		["card"] = "GymCard",
		["rare"] = "GymCardRare",
		["epic"] = "GymCardEpic",
		["fly"] = "GymCardFly",
		["tick"] = "GymCardTick",
		["coins"] = "CoinTick",
		["offer"] = "GymOffer",
		["pump"] = "GymPump",
		["bell"] = "GymBell"
	}),
	["pop"] = table.freeze({
		["texture"] = "rbxasset://textures/particles/sparkles_main.dds",
		["count"] = 16,
		["y"] = 3.6,
		["lifetime"] = nil,
		["speed"] = nil,
		["drag"] = 5,
		["rise"] = 1.5,
		["size"] = 0.9,
		["spread"] = 180,
		["hold"] = 0.55,
		["lightEmission"] = 0.3,
		["lifetime"] = table.freeze({ 0.9, 1.3 }),
		["speed"] = table.freeze({ 8, 12 })
	}),
	["tags"] = table.freeze({
		["station"] = "GymStation"
	})
}
return v25(v26)