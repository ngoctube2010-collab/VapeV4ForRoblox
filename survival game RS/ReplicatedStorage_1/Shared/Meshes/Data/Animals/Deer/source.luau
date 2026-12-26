local v1 = {
	["name"] = "Deer",
	["group"] = "Animals",
	["class"] = "animal",
	["triangles"] = 1916,
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"8E5E36",
		"E6D7BA",
		"F2ECDF",
		"744C2E",
		"E4D4B6",
		"2A2422",
		"161414",
		"F4F1EA",
		"D9B8A0",
		"CDB68A",
		"F0E7D0",
		"6E4A2E",
		"2E2826"
	},
	["joints"] = {
		{
			["name"] = "Body",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				2.62,
				0.05,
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
			["name"] = "Neck",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.1,
				-1.2,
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
			["name"] = "Head",
			["parent"] = "Neck",
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.43,
				-1,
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
			["name"] = "EarL",
			["parent"] = "Head",
			["pivot"] = nil,
			["pivot"] = {
				-0.2,
				0.16,
				-0.1,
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
			["name"] = "EarR",
			["parent"] = "Head",
			["pivot"] = nil,
			["pivot"] = {
				0.2,
				0.16,
				-0.1,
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
			["name"] = "Tail",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.48,
				1.37,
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
			["name"] = "LegFL",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				-0.34,
				-0.17,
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
			["name"] = "LegBL",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				-0.39,
				-0.07,
				0.93,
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
			["name"] = "LegFR",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				0.34,
				-0.17,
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
			["name"] = "LegBR",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				0.39,
				-0.07,
				0.93,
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
	["name"] = "Body",
	["joint"] = "Body",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.53, -0.63, -1.48 },
	["hi"] = { 0.53, 0.73, 1.37 },
	["areas"] = { 18.093, 3.771, 1.522 },
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.06, 0 },
			["size"] = { 1.06, 1.22, 2.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, 0.08, -1.17 },
			["size"] = { 1, 1.3, 0.62 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, -0.58, -0.05 },
			["size"] = { 0.84, 0.1, 2 }
		}
	}
}
local v4 = {
	["name"] = "Neck",
	["joint"] = "Neck",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.28, -0.2403, -1.2846 },
	["hi"] = { 0.28, 1.6493, 0.2981 },
	["areas"] = {
		[1] = 4.955,
		[2] = 1.049,
		[4] = 0.65
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				0.704,
				-0.493,
				1,
				0,
				0,
				0,
				0.5736,
				-0.8192,
				0,
				0.8192,
				0.5736
			},
			["size"] = { 0.56, 0.7, 1.95 }
		}
	}
}
local v5 = {
	["name"] = "Head",
	["joint"] = "Head",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 192,
	["triangles"] = 352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.293, -0.4901, -1.1875 },
	["hi"] = { 0.293, 0.2582, 0.0684 },
	["areas"] = {
		[1] = 1.864,
		[4] = 0.357,
		[5] = 0.554,
		[6] = 0.164,
		[7] = 0.088,
		[8] = 0.013
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0,
				-0.08,
				-0.4,
				1,
				0,
				0,
				0,
				0.9613,
				0.2756,
				0,
				-0.2756,
				0.9613
			},
			["size"] = { 0.5, 0.5, 0.88 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 5,
			["cframe"] = {
				0,
				-0.302,
				-0.919,
				1,
				0,
				0,
				0,
				0.9613,
				0.2756,
				0,
				-0.2756,
				0.9613
			},
			["size"] = { 0.34, 0.32, 0.36 }
		}
	}
}
local v6 = {
	["name"] = "EarL",
	["joint"] = "EarL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 32,
	["triangles"] = 56,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.4659, -0.0604, -0.075 },
	["hi"] = { 0.0259, 0.3404, 0.02 },
	["areas"] = {
		[1] = 0.299,
		[9] = 0.09
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				-0.22,
				0.14,
				-0.02,
				0.8829,
				-0.4695,
				0,
				0.4695,
				0.8829,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.44, 0.22, 0.08 }
		}
	}
}
local v7 = {
	["name"] = "EarR",
	["joint"] = "EarR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 32,
	["triangles"] = 56,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.0259, -0.0604, -0.075 },
	["hi"] = { 0.4659, 0.3404, 0.02 },
	["areas"] = {
		[1] = 0.299,
		[9] = 0.09
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = {
				0.22,
				0.14,
				-0.02,
				0.8829,
				0.4695,
				0,
				-0.4695,
				0.8829,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.44, 0.22, 0.08 }
		}
	}
}
local v8 = {
	["name"] = "Antlers",
	["joint"] = "Head",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 224,
	["triangles"] = 352,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.923, 0.1496, -0.6488 },
	["hi"] = { 0.923, 2.2389, 0.0876 },
	["areas"] = {
		[10] = 4.255,
		[11] = 0.47
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 0, 1.18, -0.13 },
			["size"] = { 1.3, 1.9, 0.4 }
		}
	}
}
local v9 = {
	["name"] = "Tail",
	["joint"] = "Tail",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 48,
	["triangles"] = 88,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.14, -0.54, -0.015 },
	["hi"] = { 0.14, 0.02, 0.145 },
	["areas"] = {
		[1] = 0.48,
		[3] = 0.283
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.26, 0.08 },
			["size"] = { 0.28, 0.56, 0.13 }
		}
	}
}
local v10 = {
	["name"] = "LegFL",
	["joint"] = "LegFL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.15, -2.45, -0.23 },
	["hi"] = { 0.15, -0.07, 0.15 },
	["areas"] = {
		[1] = 1.628,
		[12] = 0.949,
		[13] = 0.256
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.67, -0.04 },
			["size"] = { 0.3, 1.2, 0.38 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 0, -1.83, -0.04 },
			["size"] = { 0.18, 0.92, 0.2 }
		}
	}
}
local v11 = {
	["name"] = "LegBL",
	["joint"] = "LegBL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.18, -2.55, -0.18 },
	["hi"] = { 0.18, 0.025, 0.4502 },
	["areas"] = {
		[1] = 2.326,
		[12] = 1.275,
		[13] = 0.256
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.55, 0.12 },
			["size"] = { 0.36, 1.15, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = {
				0,
				-1.25,
				0.26,
				1,
				0,
				0,
				0,
				0.9781,
				0.2079,
				0,
				-0.2079,
				0.9781
			},
			["size"] = { 0.24, 0.5, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 0, -1.93, 0.18 },
			["size"] = { 0.18, 0.95, 0.2 }
		}
	}
}
local v12 = {
	["name"] = "LegFR",
	["joint"] = "LegFR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.15, -2.45, -0.23 },
	["hi"] = { 0.15, -0.07, 0.15 },
	["areas"] = {
		[1] = 1.628,
		[12] = 0.949,
		[13] = 0.256
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.67, -0.04 },
			["size"] = { 0.3, 1.2, 0.38 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 0, -1.83, -0.04 },
			["size"] = { 0.18, 0.92, 0.2 }
		}
	}
}
local v13 = {
	["name"] = "LegBR",
	["joint"] = "LegBR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.18, -2.55, -0.18 },
	["hi"] = { 0.18, 0.025, 0.4502 },
	["areas"] = {
		[1] = 2.326,
		[12] = 1.275,
		[13] = 0.256
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.55, 0.12 },
			["size"] = { 0.36, 1.15, 0.6 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = {
				0,
				-1.25,
				0.26,
				1,
				0,
				0,
				0,
				0.9781,
				0.2079,
				0,
				-0.2079,
				0.9781
			},
			["size"] = { 0.24, 0.5, 0.3 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 12,
			["cframe"] = { 0, -1.93, 0.18 },
			["size"] = { 0.18, 0.95, 0.2 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13})
v1.parts = v2
v1.meta = {
	["capsuleA"] = nil,
	["capsuleB"] = nil,
	["capsuleRadius"] = 0.8,
	["height"] = 6.3889,
	["length"] = 4.9025,
	["deadRoot"] = nil,
	["deadLegFL"] = nil,
	["deadLegFR"] = nil,
	["deadLegBL"] = nil,
	["deadLegBR"] = nil,
	["deadNeck"] = nil,
	["deadHead"] = nil,
	["deadEarL"] = nil,
	["deadEarR"] = nil,
	["grazeHead"] = nil,
	["grazeEarL"] = nil,
	["grazeEarR"] = nil,
	["grazeNeck"] = nil,
	["capsuleA"] = { 0, 2.62, 1.2 },
	["capsuleB"] = { 0, 3.9, -2.3 },
	["deadRoot"] = {
		2.62,
		0.822,
		0,
		0,
		0,
		1.5708
	},
	["deadLegFL"] = { 0.384, 0, -0.1745 },
	["deadLegFR"] = { 0.6981, 0, -0.4538 },
	["deadLegBL"] = { -0.3142, 0, -0.1396 },
	["deadLegBR"] = { -0.5934, 0, -0.4189 },
	["deadNeck"] = { -0.8378, 0.1745, 0 },
	["deadHead"] = { -0.2443, 0.1047, 0 },
	["deadEarL"] = { 0.6109, 0, 0.1745 },
	["deadEarR"] = { 0.6109, 0, -0.1745 },
	["grazeHead"] = { 0.5934, 0, 0 },
	["grazeEarL"] = { -0.1745, 0, 0 },
	["grazeEarR"] = { -0.1745, 0, 0 },
	["grazeNeck"] = { -2.1063, 0, 0 }
}
v1.sockets = {
	{
		["name"] = "Mouth",
		["joint"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			3.7067,
			-3.2365,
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
		["name"] = "Centre",
		["joint"] = "Body",
		["frame"] = nil,
		["frame"] = {
			0,
			2.62,
			0.05,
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
		["name"] = "Top",
		["joint"] = "Body",
		["frame"] = nil,
		["frame"] = {
			0,
			3.7,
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
return v1