local v_u_1 = require("../Config/Gym")
local v_u_2 = {}
local v_u_3 = {
	{
		["tag"] = "L",
		["sign"] = 1
	},
	{
		["tag"] = "R",
		["sign"] = -1
	}
}
local v_u_4 = v_u_1.station
local v_u_5 = v_u_4.bench
local v_u_6 = v_u_4.rack
local v_u_7 = v_u_4.bar
local v_u_8 = v_u_1.zone
function v_u_2.stations() -- name: stations
	-- upvalues: (copy) v_u_1
	local v9 = v_u_1.rows
	local v10 = {}
	for v11, v12 in v9.z do
		for v13 = 1, v9.columns do
			local v14 = {
				["index"] = (v11 - 1) * v9.columns + v13,
				["x"] = v9.x0 + (v13 - 1) * v9.pitch,
				["z"] = v12,
				["head"] = v9.head
			}
			table.insert(v10, v14)
		end
	end
	return v10
end
function v_u_2.floorY() -- name: floorY
	-- upvalues: (copy) v_u_8, (copy) v_u_4
	return v_u_8.top + v_u_4.tile.thick
end
function v_u_2.toWorld(p15, p16, p17, p18) -- name: toWorld
	-- upvalues: (copy) v_u_2
	local v19 = v_u_2.floorY()
	if p15.head > 0 then
		return p15.x - p16, v19 + p17, p15.z - p18
	else
		return p15.x + p16, v19 + p17, p15.z + p18
	end
end
function v_u_2.pieces() -- name: pieces
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_3, (copy) v_u_6
	local v20 = {}
	local v21 = v_u_4.tile
	local v22 = {
		["name"] = "Tile",
		["shape"] = "block",
		["at"] = nil,
		["size"] = nil,
		["color"] = "tile",
		["material"] = "SmoothPlastic",
		["collide"] = false,
		["hidden"] = nil,
		["at"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = -v21.thick / 2,
			["z"] = (v21.z0 + v21.z1) / 2
		},
		["size"] = {
			["x"] = v21.width,
			["y"] = v21.thick,
			["z"] = v21.z1 - v21.z0
		}
	}
	table.insert(v20, v22)
	local v23 = v_u_5.pad
	local v24 = (v23.z0 + v23.z1) / 2
	local v25 = v23.z1 - v23.z0
	local v26 = {
		["name"] = "Pad",
		["shape"] = "block",
		["at"] = nil,
		["size"] = nil,
		["color"] = "cushion",
		["material"] = "SmoothPlastic",
		["collide"] = true,
		["hidden"] = nil,
		["at"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = v_u_5.top - v23.thick / 2,
			["z"] = v24
		},
		["size"] = {
			["x"] = v23.width,
			["y"] = v23.thick,
			["z"] = v25
		}
	}
	table.insert(v20, v26)
	local v27 = v_u_5.top - v23.thick
	local v28 = v_u_5.rail
	local v29 = {
		["name"] = "Rail",
		["shape"] = "block",
		["at"] = nil,
		["size"] = nil,
		["color"] = "steel",
		["material"] = "Metal",
		["collide"] = true,
		["hidden"] = nil,
		["at"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = v27 - v28.thick / 2,
			["z"] = v24
		},
		["size"] = {
			["x"] = v28.width,
			["y"] = v28.thick,
			["z"] = v25 - 2 * v28.inset
		}
	}
	table.insert(v20, v29)
	local v30 = v27 - v28.thick
	for v31, v32 in v_u_5.legs do
		local v33 = {
			["name"] = nil,
			["shape"] = "block",
			["at"] = nil,
			["size"] = nil,
			["color"] = "steel",
			["material"] = "Metal",
			["collide"] = true,
			["hidden"] = nil,
			["name"] = ("Leg%*"):format(v31),
			["at"] = {
				["x"] = 0,
				["y"] = nil,
				["z"] = nil,
				["y"] = v30 / 2,
				["z"] = v32
			},
			["size"] = {
				["x"] = v_u_5.leg,
				["y"] = v30,
				["z"] = v_u_5.leg
			}
		}
		table.insert(v20, v33)
		local v34 = {
			["name"] = nil,
			["shape"] = "block",
			["at"] = nil,
			["size"] = nil,
			["color"] = "steel",
			["material"] = "Metal",
			["collide"] = true,
			["hidden"] = nil,
			["name"] = ("Foot%*"):format(v31),
			["at"] = {
				["x"] = 0,
				["y"] = nil,
				["z"] = nil,
				["y"] = v_u_5.foot.height / 2,
				["z"] = v32
			},
			["size"] = {
				["x"] = v_u_5.foot.width,
				["y"] = v_u_5.foot.height,
				["z"] = v_u_5.foot.depth
			}
		}
		table.insert(v20, v34)
	end
	for _, v35 in v_u_3 do
		local v36 = v_u_6.x * v35.sign
		local v37 = v35.tag
		local v38 = {
			["name"] = nil,
			["shape"] = "block",
			["at"] = nil,
			["size"] = nil,
			["color"] = "steel",
			["material"] = "Metal",
			["collide"] = true,
			["hidden"] = nil,
			["name"] = ("Upright%*"):format(v37),
			["at"] = {
				["x"] = v36,
				["y"] = v_u_6.solid / 2,
				["z"] = v_u_6.z
			},
			["size"] = {
				["x"] = v_u_6.size,
				["y"] = v_u_6.solid,
				["z"] = v_u_6.size
			}
		}
		table.insert(v20, v38)
		local v39 = {
			["name"] = nil,
			["shape"] = "block",
			["at"] = nil,
			["size"] = nil,
			["color"] = "steel",
			["material"] = "Metal",
			["collide"] = false,
			["hidden"] = nil,
			["name"] = ("Mast%*"):format(v37),
			["at"] = {
				["x"] = v36,
				["y"] = v_u_6.solid + (v_u_6.height - v_u_6.solid) / 2,
				["z"] = v_u_6.z
			},
			["size"] = {
				["x"] = v_u_6.size,
				["y"] = v_u_6.height - v_u_6.solid,
				["z"] = v_u_6.size
			}
		}
		table.insert(v20, v39)
		local v40 = v_u_6.hook.size
		local v41 = {
			["name"] = nil,
			["shape"] = "block",
			["at"] = nil,
			["size"] = nil,
			["color"] = "steelLight",
			["material"] = "Metal",
			["collide"] = false,
			["hidden"] = nil,
			["name"] = ("Hook%*"):format(v37),
			["at"] = {
				["x"] = v36,
				["y"] = v_u_6.hook.y,
				["z"] = v_u_6.hook.z
			},
			["size"] = {
				["x"] = v40[1],
				["y"] = v40[2],
				["z"] = v40[3]
			}
		}
		table.insert(v20, v41)
		local v42 = {
			["name"] = nil,
			["shape"] = "block",
			["at"] = nil,
			["size"] = nil,
			["color"] = "cap",
			["material"] = "SmoothPlastic",
			["collide"] = false,
			["hidden"] = nil,
			["name"] = ("Cap%*"):format(v37),
			["at"] = {
				["x"] = v36,
				["y"] = v_u_6.height + v_u_6.cap.height / 2,
				["z"] = v_u_6.z
			},
			["size"] = {
				["x"] = v_u_6.cap.size,
				["y"] = v_u_6.cap.height,
				["z"] = v_u_6.cap.size
			}
		}
		table.insert(v20, v42)
	end
	local v43 = {
		["name"] = "Base",
		["shape"] = "block",
		["at"] = nil,
		["size"] = nil,
		["color"] = "steel",
		["material"] = "Metal",
		["collide"] = true,
		["hidden"] = nil,
		["at"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = v_u_6.base.height / 2,
			["z"] = v_u_6.z
		},
		["size"] = {
			["x"] = 2 * v_u_6.x + v_u_6.size,
			["y"] = v_u_6.base.height,
			["z"] = v_u_6.base.depth
		}
	}
	table.insert(v20, v43)
	local v44 = v_u_4.seat.size
	local v45 = {
		["name"] = "Seat",
		["shape"] = "block",
		["at"] = nil,
		["size"] = nil,
		["color"] = "cushion",
		["material"] = "SmoothPlastic",
		["collide"] = false,
		["hidden"] = true,
		["at"] = {
			["x"] = 0,
			["y"] = nil,
			["z"] = nil,
			["y"] = v_u_5.top - v44[2] / 2,
			["z"] = v_u_4.seat.z
		},
		["size"] = {
			["x"] = v44[1],
			["y"] = v44[2],
			["z"] = v44[3]
		}
	}
	table.insert(v20, v45)
	return v20
end
function v_u_2.bar() -- name: bar
	-- upvalues: (copy) v_u_7
	local v46 = v_u_7.home
	local v47 = {
		{
			["name"] = "Shaft",
			["shape"] = "cylinder",
			["at"] = nil,
			["size"] = nil,
			["color"] = "bar",
			["material"] = "Metal",
			["collide"] = false,
			["at"] = {
				["x"] = v46[1],
				["y"] = v46[2],
				["z"] = v46[3]
			},
			["size"] = {
				["x"] = v_u_7.length,
				["y"] = v_u_7.diameter,
				["z"] = v_u_7.diameter
			}
		}
	}
	for _, v48 in { 1, -1 } do
		local v49 = v48 > 0 and "L" or "R"
		local v50 = {
			["name"] = nil,
			["shape"] = "cylinder",
			["at"] = nil,
			["size"] = nil,
			["color"] = "plateInner",
			["material"] = "SmoothPlastic",
			["collide"] = false,
			["name"] = ("Inner%*"):format(v49),
			["at"] = {
				["x"] = v46[1] + v48 * v_u_7.inner.x,
				["y"] = v46[2],
				["z"] = v46[3]
			},
			["size"] = {
				["x"] = v_u_7.inner.thick,
				["y"] = v_u_7.inner.diameter,
				["z"] = v_u_7.inner.diameter
			}
		}
		table.insert(v47, v50)
		local v51 = {
			["name"] = nil,
			["shape"] = "cylinder",
			["at"] = nil,
			["size"] = nil,
			["color"] = "plate",
			["material"] = "SmoothPlastic",
			["collide"] = false,
			["name"] = ("Outer%*"):format(v49),
			["at"] = {
				["x"] = v46[1] + v48 * v_u_7.outer.x,
				["y"] = v46[2],
				["z"] = v46[3]
			},
			["size"] = {
				["x"] = v_u_7.outer.thick,
				["y"] = v_u_7.outer.diameter,
				["z"] = v_u_7.outer.diameter
			}
		}
		table.insert(v47, v51)
	end
	return v47
end
function v_u_2.pad() -- name: pad
	-- upvalues: (copy) v_u_8
	local v52 = {
		["at"] = {
			["x"] = (v_u_8.x0 + v_u_8.x1) / 2,
			["y"] = v_u_8.top - v_u_8.thick / 2,
			["z"] = (v_u_8.z0 + v_u_8.z1) / 2
		},
		["size"] = {
			["x"] = v_u_8.x1 - v_u_8.x0,
			["y"] = v_u_8.thick,
			["z"] = v_u_8.z1 - v_u_8.z0
		}
	}
	return v52
end
function v_u_2.sign() -- name: sign
	-- upvalues: (copy) v_u_1
	local v_u_53 = v_u_1.sign
	local v54 = v_u_53.board
	local v_u_55 = v_u_53.at[1]
	local v_u_56 = v_u_53.at[2]
	local v57 = v_u_53.facing[2]
	local v_u_58 = math.abs(v57) > 0.5
	local function v69(p59, p60, p61, p62, p63, p64) -- name: box
		-- upvalues: (copy) v_u_58, (copy) v_u_55, (copy) v_u_53, (copy) v_u_56
		local v65
		if v_u_58 then
			v65 = v_u_55 + p59
		else
			v65 = v_u_55 - v_u_53.facing[1] * p60
		end
		local v66
		if v_u_58 then
			v66 = v_u_56 - v_u_53.facing[2] * p60
		else
			v66 = v_u_56 + p59
		end
		local v67 = {
			["at"] = {
				["x"] = v65,
				["y"] = p61,
				["z"] = v66
			}
		}
		local v68
		if v_u_58 then
			v68 = {
				["x"] = p62,
				["y"] = p63,
				["z"] = p64
			}
		else
			v68 = {
				["x"] = p64,
				["y"] = p63,
				["z"] = p62
			}
		end
		v67.size = v68
		return v67
	end
	local v70 = v54.bottom + v54.height
	local v71 = v54.bottom + v54.height / 2
	local v72 = v_u_53.mast.reach
	local v73 = v54.width / 2
	local v74 = v72 - v73
	local v75 = v70 + v_u_53.mast.over
	return {
		["board"] = v69(0, 0, v71, v54.width, v54.height, v54.thick),
		["back"] = v69(0, v54.thick / 2 + v_u_53.plate / 2, v71, v54.width, v54.height, v_u_53.plate),
		["stripe"] = v69(0, 0, v70 + 0.1, v54.width + 0.04, 0.2, v54.thick + 0.04),
		["arms"] = { v69(v73 + v74 / 2, 0, v70 - v_u_53.arm / 2, v74, v_u_53.arm, v_u_53.arm), (v69(v73 + v74 / 2, 0, v54.bottom + v_u_53.arm / 2, v74, v_u_53.arm, v_u_53.arm)) },
		["mast"] = v69(v72, 0, v75 / 2, v_u_53.mast.size, v75, v_u_53.mast.size),
		["facing"] = {
			["x"] = v_u_53.facing[1],
			["z"] = v_u_53.facing[2]
		}
	}
end
local function v_u_82(p76, p77) -- name: worldBox
	-- upvalues: (copy) v_u_2
	local v78, v79, v80 = v_u_2.toWorld(p76, p77.at.x, p77.at.y, p77.at.z)
	local v81 = {
		["name"] = p77.name,
		["at"] = {
			["x"] = v78,
			["y"] = v79,
			["z"] = v80
		},
		["size"] = p77.size,
		["collide"] = p77.collide,
		["station"] = p76.index
	}
	return v81
end
function v_u_2.boxes() -- name: boxes
	-- upvalues: (copy) v_u_2, (copy) v_u_82
	local v83 = {}
	local v84 = v_u_2.pad()
	local v85 = {
		["name"] = "Floor",
		["at"] = nil,
		["size"] = nil,
		["collide"] = true,
		["at"] = v84.at,
		["size"] = v84.size
	}
	table.insert(v83, v85)
	local v86 = v_u_2.pieces()
	local v87 = v_u_2.bar()
	for _, v88 in v_u_2.stations() do
		for _, v89 in v86 do
			if v89.hidden then
				continue
			end
			local v90 = v_u_82(v88, v89)
			table.insert(v83, v90)
		end
		for _, v91 in v87 do
			local v92 = v_u_82(v88, v91)
			table.insert(v83, v92)
		end
	end
	local v93 = v_u_2.sign()
	local v94 = {
		["name"] = "SignBoard",
		["at"] = nil,
		["size"] = nil,
		["collide"] = false,
		["at"] = v93.board.at,
		["size"] = v93.board.size
	}
	table.insert(v83, v94)
	local v95 = {
		["name"] = "SignBack",
		["at"] = nil,
		["size"] = nil,
		["collide"] = false,
		["at"] = v93.back.at,
		["size"] = v93.back.size
	}
	table.insert(v83, v95)
	local v96 = {
		["name"] = "SignStripe",
		["at"] = nil,
		["size"] = nil,
		["collide"] = false,
		["at"] = v93.stripe.at,
		["size"] = v93.stripe.size
	}
	table.insert(v83, v96)
	for _, v97 in v93.arms do
		local v98 = {
			["name"] = "SignArm",
			["at"] = nil,
			["size"] = nil,
			["collide"] = false,
			["at"] = v97.at,
			["size"] = v97.size
		}
		table.insert(v83, v98)
	end
	local v99 = {
		["name"] = "SignMast",
		["at"] = nil,
		["size"] = nil,
		["collide"] = true,
		["at"] = v93.mast.at,
		["size"] = v93.mast.size
	}
	table.insert(v83, v99)
	return v83
end
return v_u_2