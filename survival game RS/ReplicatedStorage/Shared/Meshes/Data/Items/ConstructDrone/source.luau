local v1 = {
	["name"] = "ConstructDrone",
	["group"] = "Items",
	["class"] = "gear",
	["triangles"] = 2976,
	["hash"] = "0de5b4889d935e9a",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"ECEBE6",
		"1C1D20",
		"8E8D88",
		"17181A",
		"3B3F44",
		"6E747B",
		"F4F1E6",
		"34363B",
		"C9C8C2",
		"E5322D"
	},
	["joints"] = {
		{
			["name"] = "RotorFL",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				-2.6,
				0.5,
				-2.6,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		},
		{
			["name"] = "RotorFR",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				2.6,
				0.5,
				-2.6,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		},
		{
			["name"] = "RotorBL",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				-2.6,
				0.5,
				2.6,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		},
		{
			["name"] = "RotorBR",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				2.6,
				0.5,
				2.6,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		},
		{
			["name"] = "ClawL",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				-0.7,
				-1.1,
				0,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		},
		{
			["name"] = "ClawR",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0.7,
				-1.1,
				0,
				1,
				0,
				0,
				0,
				1,
				0,
				0,
				0,
				1
			}
		}
	}
}
local v2 = {}
local v3 = {
	["name"] = "Hull",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 770,
	["triangles"] = 1352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -3.94, -0.5, -3.94 },
	["hi"] = { 3.94, 0.62, 3.94 },
	["areas"] = {
		[1] = 47.955,
		[2] = 4.644,
		[3] = 0.159,
		[4] = 4.044,
		[5] = 13.058,
		[6] = 0.176,
		[8] = 6.778,
		[9] = 2.114
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 3.6, 1, 3.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 4,
			["cframe"] = { 0, 0.515, 0 },
			["size"] = { 1.4, 0.04, 1.4 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.54, 0 },
			["size"] = { 0.42, 0.04, 0.42 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-2.6,
				0.26,
				-2.6,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.46, 0.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-2.2,
				0.15,
				-2.2,
				0.7071,
				0,
				-0.7071,
				0,
				1,
				0,
				0.7071,
				0,
				0.7071
			},
			["size"] = { 1.3, 0.3, 0.3 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				2.6,
				0.26,
				-2.6,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.46, 0.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				2.2,
				0.15,
				-2.2,
				0.7071,
				0,
				0.7071,
				0,
				1,
				0,
				-0.7071,
				0,
				0.7071
			},
			["size"] = { 1.3, 0.3, 0.3 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-2.6,
				0.26,
				2.6,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.46, 0.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				-2.2,
				0.15,
				2.2,
				0.7071,
				0,
				0.7071,
				0,
				1,
				0,
				-0.7071,
				0,
				0.7071
			},
			["size"] = { 1.3, 0.3, 0.3 }
		},
		{
			["shape"] = "Cylinder",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				2.6,
				0.26,
				2.6,
				0,
				0,
				1,
				1,
				0,
				0,
				0,
				1,
				0
			},
			["size"] = { 0.46, 0.5, 0.5 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				2.2,
				0.15,
				2.2,
				0.7071,
				0,
				-0.7071,
				0,
				1,
				0,
				0.7071,
				0,
				0.7071
			},
			["size"] = { 1.3, 0.3, 0.3 }
		}
	}
}
local v4 = {
	["name"] = "Belly",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 304,
	["triangles"] = 540,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.201, -1.2747, -1.3747 },
	["hi"] = { 1.201, -0.48, 1.2 },
	["areas"] = {
		[2] = 1.692,
		[5] = 17.25,
		[6] = 1.547,
		[7] = 0.488,
		[8] = 0.998
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0, -0.8, 0 },
			["size"] = { 2.4, 0.6, 2.4 }
		}
	}
}
local v5 = {
	["name"] = "Lens",
	["joint"] = nil,
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 50,
	["triangles"] = 96,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.27, -1.22, -1.59 },
	["hi"] = { 0.27, -0.68, -1.33 },
	["areas"] = {
		[10] = 0.655
	},
	["prims"] = {
		{
			["shape"] = "Ball",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 0, -0.95, -1.05 },
			["size"] = { 0.7, 0.7, 0.7 }
		}
	}
}
local v6 = {
	["name"] = "RotorFL",
	["joint"] = "RotorFL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.18, -0.045, -1.18 },
	["hi"] = { 1.18, 0.1, 1.18 },
	["areas"] = { 2.517, 0.177 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 2.4, 0.06, 0.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				0,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 2.4, 0.06, 0.28 }
		}
	}
}
local v7 = {
	["name"] = "RotorFR",
	["joint"] = "RotorFR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.18, -0.045, -1.18 },
	["hi"] = { 1.18, 0.1, 1.18 },
	["areas"] = { 2.517, 0.177 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 2.4, 0.06, 0.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				0,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 2.4, 0.06, 0.28 }
		}
	}
}
local v8 = {
	["name"] = "RotorBL",
	["joint"] = "RotorBL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.18, -0.045, -1.18 },
	["hi"] = { 1.18, 0.1, 1.18 },
	["areas"] = { 2.517, 0.177 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 2.4, 0.06, 0.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				0,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 2.4, 0.06, 0.28 }
		}
	}
}
local v9 = {
	["name"] = "RotorBR",
	["joint"] = "RotorBR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 80,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.18, -0.045, -1.18 },
	["hi"] = { 1.18, 0.1, 1.18 },
	["areas"] = { 2.517, 0.177 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 2.4, 0.06, 0.28 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0,
				0,
				0,
				0,
				1,
				0,
				1,
				0,
				-1,
				0,
				0
			},
			["size"] = { 2.4, 0.06, 0.28 }
		}
	}
}
local v10 = {
	["name"] = "ClawL",
	["joint"] = "ClawL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 128,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.2698, -0.656, -0.57 },
	["hi"] = { 0.0924, 0.0924, 0.57 },
	["areas"] = {
		[5] = 1.321,
		[6] = 0.742,
		[8] = 0.499
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { -0.1, -0.5, 0 },
			["size"] = { 0.25, 1.1, 1.4 }
		}
	}
}
local v11 = {
	["name"] = "ClawLTip",
	["joint"] = "ClawL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 51,
	["triangles"] = 86,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.2593, -1.1771, -0.62 },
	["hi"] = { 0.48, -0.65, 0.62 },
	["areas"] = {
		[2] = 2.522,
		[6] = 0.262
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0.1, -1.05, 0 },
			["size"] = { 0.6, 0.25, 1.4 }
		}
	}
}
local v12 = {
	["name"] = "ClawR",
	["joint"] = "ClawR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 128,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0924, -0.656, -0.57 },
	["hi"] = { 0.2698, 0.0924, 0.57 },
	["areas"] = {
		[5] = 1.321,
		[6] = 0.742,
		[8] = 0.499
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { 0.1, -0.5, 0 },
			["size"] = { 0.25, 1.1, 1.4 }
		}
	}
}
local v13 = {
	["name"] = "ClawRTip",
	["joint"] = "ClawR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 51,
	["triangles"] = 86,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.48, -1.1771, -0.62 },
	["hi"] = { 0.2593, -0.65, 0.62 },
	["areas"] = {
		[2] = 2.522,
		[6] = 0.262
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = { -0.1, -1.05, 0 },
			["size"] = { 0.6, 0.25, 1.4 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13})
v1.parts = v2
v1.sockets = {
	{
		["name"] = "Carry",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			-2.4,
			0,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	},
	{
		["name"] = "Eye",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			-0.95,
			-1.05,
			1,
			0,
			0,
			0,
			1,
			0,
			0,
			0,
			1
		}
	},
	{
		["name"] = "Lamp",
		["joint"] = nil,
		["frame"] = nil,
		["frame"] = {
			0,
			-1.15,
			0.6,
			1,
			0,
			0,
			0,
			0,
			1,
			0,
			-1,
			0
		}
	}
}
return v1