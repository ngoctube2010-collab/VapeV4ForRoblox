local v1 = {
	["name"] = "Snowman",
	["group"] = "Companions",
	["class"] = "animal",
	["triangles"] = 1650,
	["hash"] = "c9bcc6dec48def24",
	["colors"] = nil,
	["joints"] = nil,
	["parts"] = nil,
	["meta"] = nil,
	["sockets"] = nil,
	["colors"] = {
		"AFC0CD",
		"E6ECF0",
		"F5F8FA",
		"C2CFD9",
		"2B2E35",
		"F4F1EA",
		"FFB3DA",
		"D07A36",
		"A85A2C",
		"9FD8FF",
		"6B4A2F",
		"543A25",
		"5DAED6",
		"A9DDF1",
		"7FC0E0"
	},
	["joints"] = {
		{
			["name"] = "Root",
			["parent"] = nil,
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.84,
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
			["name"] = "Body",
			["parent"] = "Root",
			["pivot"] = nil,
			["pivot"] = {
				0,
				0.76,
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
			["name"] = "Head",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				0,
				1.3,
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
			["name"] = "ArmL",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				-0.7,
				0.88,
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
			["name"] = "ArmR",
			["parent"] = "Body",
			["pivot"] = nil,
			["pivot"] = {
				0.7,
				0.88,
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
	["name"] = "SnowBase",
	["joint"] = "Root",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 176,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.23, -0.84, -1.12 },
	["hi"] = { 1.23, 0.76, 1.12 },
	["areas"] = {
		13.296,
		17.078,
		6.687,
		9.868
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 1,
			["cframe"] = { 0, -0.67, 0 },
			["size"] = { 2.46, 0.34, 2.24 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0, 0 },
			["size"] = { 2.1, 1.4, 1.9 }
		}
	}
}
local v4 = {
	["name"] = "SnowMiddle",
	["joint"] = "Body",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 124,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.78, 0, -0.77 },
	["hi"] = { 0.78, 1.3, 0.7 },
	["areas"] = {
		[2] = 10.057,
		[3] = 3.634,
		[5] = 0.456
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.62, 0 },
			["size"] = { 1.56, 1.24, 1.4 }
		}
	}
}
local v5 = {
	["name"] = "SnowHead",
	["joint"] = "Head",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 224,
	["triangles"] = 376,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.72, -0.121, -1.2491 },
	["hi"] = { 0.72, 1.14, 0.68 },
	["areas"] = {
		[2] = 6.679,
		[3] = 2.285,
		[5] = 0.503,
		[6] = 0.024,
		[7] = 4.526,
		[8] = 0.43,
		[9] = 0.276,
		[10] = 5.23
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 2,
			["cframe"] = { 0, 0.54, 0 },
			["size"] = { 1.24, 1.08, 1.16 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 8,
			["cframe"] = {
				0,
				0.5,
				-0.92,
				1,
				0,
				0,
				0,
				0.9903,
				0.1392,
				0,
				-0.1392,
				0.9903
			},
			["size"] = { 0.24, 0.24, 0.66 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 0, 0.06, 0 },
			["size"] = { 1.4, 0.3, 1.32 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = {
				-0.36,
				0.05,
				-0.72,
				0.9848,
				-0.1736,
				0,
				0.1736,
				0.9848,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.34, 0.3, 0.16 }
		}
	}
}
local v6 = {
	["name"] = "StickL",
	["joint"] = "ArmL",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 168,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.7578, -0.1284, -0.2595 },
	["hi"] = { 0.1798, 1.1114, 0.2322 },
	["areas"] = {
		[11] = 1.701,
		[12] = 1.111
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = {
				-0.325,
				0.1,
				-0.02,
				0.047,
				0.2285,
				0.9724,
				0,
				0.9735,
				-0.2288,
				-0.9989,
				0.0108,
				0.0458
			},
			["size"] = { 0.26, 0.26, 0.994 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = {
				-1.035,
				0.46,
				-0.07,
				0.1047,
				0.6682,
				0.7365,
				0,
				0.7406,
				-0.6719,
				-0.9945,
				0.0703,
				0.0775
			},
			["size"] = { 0.22, 0.22, 0.874 }
		}
	}
}
local v7 = {
	["name"] = "StickR",
	["joint"] = "ArmR",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 96,
	["triangles"] = 168,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.1798, -0.1284, -0.2595 },
	["hi"] = { 1.7578, 1.1114, 0.2322 },
	["areas"] = {
		[11] = 1.701,
		[12] = 1.111
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = {
				0.325,
				0.1,
				-0.02,
				0.047,
				-0.2285,
				-0.9724,
				0,
				0.9735,
				-0.2288,
				0.9989,
				0.0108,
				0.0458
			},
			["size"] = { 0.26, 0.26, 0.994 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 11,
			["cframe"] = {
				1.035,
				0.46,
				-0.07,
				0.1047,
				-0.6682,
				-0.7365,
				0,
				0.7406,
				-0.6719,
				0.9945,
				0.0703,
				0.0775
			},
			["size"] = { 0.22, 0.22, 0.874 }
		}
	}
}
local v8 = {
	["name"] = "ScarfTail",
	["joint"] = "Body",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 120,
	["triangles"] = 212,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.6445, 0.1462, -0.84 },
	["hi"] = { 0.6047, 1.33, 0.879 },
	["areas"] = {
		[7] = 0.559,
		[10] = 1.534
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = {
				-0.4,
				0.8,
				-0.77,
				0.9945,
				-0.1045,
				0,
				0.1045,
				0.9945,
				0,
				0,
				0,
				1
			},
			["size"] = { 0.36, 0.96, 0.1 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = {
				0.36,
				0.94,
				0.76,
				0.9848,
				0.1736,
				0,
				-0.172,
				0.9752,
				0.1392,
				0.0242,
				-0.1371,
				0.9903
			},
			["size"] = { 0.34, 0.74, 0.1 }
		}
	}
}
local v9 = {
	["name"] = "Beanie",
	["joint"] = "Head",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 72,
	["triangles"] = 132,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.66, 1.12, -0.61 },
	["hi"] = { 0.66, 1.94, 0.65 },
	["areas"] = {
		[3] = 0.563,
		[7] = 4.153,
		[10] = 4.059
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 7,
			["cframe"] = { 0, 1.41, 0.02 },
			["size"] = { 1.14, 0.5, 1.08 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 10,
			["cframe"] = { 0, 1.22, 0.02 },
			["size"] = { 1.32, 0.2, 1.26 }
		},
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 3,
			["cframe"] = {
				0,
				1.78,
				0.02,
				0.9397,
				0,
				0.342,
				0,
				1,
				0,
				-0.342,
				0,
				0.9397
			},
			["size"] = { 0.36, 0.32, 0.36 }
		}
	}
}
local v10 = {
	["name"] = "Frost",
	["joint"] = "Root",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 90,
	["triangles"] = 140,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -1.4908, -0.6487, -1.426 },
	["hi"] = { 1.4908, 1.1291, 1.3782 },
	["areas"] = {
		[13] = 1.031,
		[14] = 1.137
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 14,
			["cframe"] = {
				0.98,
				0.88,
				-0.86,
				0.8988,
				0.4384,
				0,
				-0.4119,
				0.8446,
				0.342,
				0.1499,
				-0.3074,
				0.9397
			},
			["size"] = { 0.24, 0.5, 0.24 }
		}
	}
}
local v11 = {
	["name"] = "Crown",
	["joint"] = "Head",
	["tint"] = nil,
	["lo"] = nil,
	["hi"] = nil,
	["vertices"] = 95,
	["triangles"] = 154,
	["areas"] = nil,
	["prims"] = nil,
	["lo"] = { -0.6575, 1.1056, -0.64 },
	["hi"] = { 0.6575, 2.1182, 0.6266 },
	["areas"] = {
		[7] = 0.133,
		[13] = 0.915,
		[14] = 1.012,
		[15] = 3.549
	},
	["prims"] = {
		{
			["shape"] = "Block",
			["cframe"] = nil,
			["size"] = nil,
			["color"] = 15,
			["cframe"] = { 0, 1.24, 0 },
			["size"] = { 1.2, 0.24, 1.14 }
		}
	}
}
__set_list(v2, 1, {v3, v4, v5, v6, v7, v8, v9, v10, v11})
v1.parts = v2
v1.meta = {
	["rootUp"] = 0.84,
	["stack"] = 1.3,
	["hand"] = nil,
	["height"] = 4.04,
	["boxRoot"] = nil,
	["boxBody"] = nil,
	["boxHead"] = nil,
	["hand"] = { 2.02, 3.2, -0.1 },
	["boxRoot"] = {
		0,
		0.84,
		0,
		2.1,
		1.4,
		1.9
	},
	["boxBody"] = {
		0,
		2.22,
		0,
		1.56,
		1.24,
		1.4
	},
	["boxHead"] = {
		0,
		3.44,
		0,
		1.24,
		1.08,
		1.16
	}
}
v1.sockets = {
	{
		["name"] = "Hand",
		["joint"] = "ArmR",
		["frame"] = nil,
		["frame"] = {
			2.02,
			3.2,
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
		["name"] = "Top",
		["joint"] = "Head",
		["frame"] = nil,
		["frame"] = {
			0,
			4.34,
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