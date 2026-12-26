require("./LobbyLayout")
local v_u_1 = {}
local function v_u_15(p2, p3, p4) -- name: along
	local v5 = p3.x - p2.x
	local v6 = p3.z - p2.z
	local v7 = v5 * v5 + v6 * v6
	local v8 = math.sqrt(v7) / p4 - 1e-9
	local v9 = math.ceil(v8)
	local v10 = math.max(1, v9)
	local v11 = {}
	for v12 = 0, v10 do
		local v13 = v12 / v10
		local v14 = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = p2.x + v5 * v13,
			["z"] = p2.z + v6 * v13
		}
		table.insert(v11, v14)
	end
	return v11
end
local function v_u_57(p16) -- name: racksOf
	local v17 = p16.rack
	local v18 = v17.facing[1]
	local v19 = v17.facing[2]
	local v20 = v18 * v18 + v19 * v19
	local v21 = math.sqrt(v20)
	local v22 = v21 < 1e-9 and {
		["x"] = 1,
		["y"] = 0,
		["z"] = 0
	} or {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v18 / v21,
		["z"] = v19 / v21
	}
	local v23 = {}
	for v24, v25 in p16.racks do
		local v26 = v25.at[1]
		local v27 = v25.at[2]
		local v28 = v17.plinth.width
		local v29 = v17.plinth.depth
		local v30 = v17.plinth.height
		local v31 = v22.x
		local v32 = math.abs(v31) > 0.5
		local v33
		if v32 then
			v33 = v29
		else
			v33 = v28
		end
		if v32 then
			v29 = v28
		end
		local v34 = {
			["at"] = {
				["x"] = v26,
				["y"] = v30 / 2 + 0,
				["z"] = v27
			},
			["size"] = {
				["x"] = v33,
				["y"] = v30,
				["z"] = v29
			}
		}
		local v35 = v17.plinth.depth / 2 - v17.plate.thick / 2
		local v36 = v26 - v22.x * v35
		local v37 = v27 - v22.z * v35
		local v38 = v17.plate.width
		local v39 = v17.plate.thick
		local v40 = v17.plinth.height
		local v41 = v17.plate.height
		local v42 = v22.x
		local v43 = math.abs(v42) > 0.5
		local v44
		if v43 then
			v44 = v39
		else
			v44 = v38
		end
		if v43 then
			v39 = v38
		end
		local v45 = {
			["at"] = {
				["x"] = v36,
				["y"] = v40 + v41 / 2,
				["z"] = v37
			},
			["size"] = {
				["x"] = v44,
				["y"] = v41,
				["z"] = v39
			}
		}
		local v46 = v17.plate.thick / 2 + 0.35
		local v47 = v36 + v22.x * v46
		local v48 = v37 + v22.z * v46
		local v49 = {
			["index"] = v24,
			["item"] = v25.item,
			["at"] = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = v26,
				["z"] = v27
			},
			["facing"] = v22,
			["plinth"] = v34,
			["plate"] = v45
		}
		local v50 = v17.pick.width
		local v51 = v17.pick.depth
		local v52 = v17.plinth.height
		local v53 = v17.pick.height
		local v54 = v22.x
		local v55 = math.abs(v54) > 0.5
		local v56
		if v55 then
			v56 = v51
		else
			v56 = v50
		end
		if v55 then
			v51 = v50
		end
		v49.pick = {
			["at"] = {
				["x"] = v47,
				["y"] = v52 + v53 / 2,
				["z"] = v48
			},
			["size"] = {
				["x"] = v56,
				["y"] = v53,
				["z"] = v51
			}
		}
		v49.grip = {
			["x"] = v47,
			["y"] = v17.item.y,
			["z"] = v48
		}
		table.insert(v23, v49)
	end
	return v23
end
local function v_u_95(p58) -- name: dummiesOf
	local v59 = p58.dummies
	local v60 = v59.facing[1]
	local v61 = v59.facing[2]
	local v62 = v60 * v60 + v61 * v61
	local v63 = math.sqrt(v62)
	local v_u_64 = v63 < 1e-9 and {
		["x"] = 1,
		["y"] = 0,
		["z"] = 0
	} or {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v60 / v63,
		["z"] = v61 / v63
	}
	local v_u_65 = -v_u_64.z
	local v_u_66 = v_u_64.x
	local v67 = {}
	for v68, v69 in v59.spots do
		local v_u_70 = v69[1]
		local v_u_71 = v69[2]
		local v72 = v59.base.height + v59.pole.height
		local v73 = v59.leg[2]
		local v74 = v59.torso[2]
		local v75 = v59.head[2]
		local v76 = v72 + v73
		local v77 = v76 + v74
		local v_u_78 = {}
		local function v91(p79, p80, p81, p82) -- name: limb
			-- upvalues: (copy) v_u_70, (copy) v_u_65, (copy) v_u_71, (copy) v_u_66, (copy) v_u_64, (copy) v_u_78
			local v83 = v_u_70 + v_u_65 * p81
			local v84 = v_u_71 + v_u_66 * p81
			local v85 = v_u_64.x
			local v86 = math.abs(v85) > 0.5
			local v87
			if v86 then
				v87 = p80[3]
			else
				v87 = p80[1]
			end
			local v88
			if v86 then
				v88 = p80[1]
			else
				v88 = p80[3]
			end
			local v89 = v_u_78
			local v90 = {
				["name"] = p79,
				["box"] = {
					["at"] = {
						["x"] = v83,
						["y"] = p82,
						["z"] = v84
					},
					["size"] = {
						["x"] = v87,
						["y"] = p80[2],
						["z"] = v88
					}
				}
			}
			table.insert(v89, v90)
		end
		v91("Torso", v59.torso, 0, v76 + v74 / 2)
		v91("Head", v59.head, 0, v77 + v75 / 2)
		local v92 = v59.torso[1] / 2 + v59.arm[1] / 2
		v91("Right Arm", v59.arm, v92, v77 - v59.arm[2] / 2)
		v91("Left Arm", v59.arm, -v92, v77 - v59.arm[2] / 2)
		local v93 = v59.torso[1] / 4
		v91("Right Leg", v59.leg, v93, v72 + v73 / 2)
		v91("Left Leg", v59.leg, -v93, v72 + v73 / 2)
		local v94 = {
			["index"] = v68,
			["at"] = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = v_u_70,
				["z"] = v_u_71
			},
			["facing"] = v_u_64,
			["base"] = {
				["at"] = {
					["x"] = v_u_70,
					["y"] = v59.base.height / 2,
					["z"] = v_u_71
				},
				["size"] = {
					["x"] = v59.base.diameter,
					["y"] = v59.base.height,
					["z"] = v59.base.diameter
				}
			},
			["pole"] = {
				["at"] = {
					["x"] = v_u_70,
					["y"] = v59.base.height + v59.pole.height / 2,
					["z"] = v_u_71
				},
				["size"] = {
					["x"] = v59.pole.size,
					["y"] = v59.pole.height,
					["z"] = v59.pole.size
				}
			},
			["foot"] = v72,
			["parts"] = v_u_78,
			["headY0"] = v77,
			["legY1"] = v76,
			["top"] = v77 + v75
		}
		table.insert(v67, v94)
	end
	return v67
end
local function v_u_109(p96) -- name: targetsOf
	local v97 = p96.target
	local v98 = p96.lane.line.z
	local v99 = {
		["x"] = 0,
		["y"] = 0,
		["z"] = 1
	}
	local v100 = {}
	for v101, v102 in p96.targets do
		local v103 = v98 - v102.distance
		local v104 = v102.y - v102.radius * 0.5
		local v105 = v97.thick / 2 + v97.post / 2
		local v106 = {
			["index"] = v101,
			["distance"] = v102.distance,
			["at"] = {
				["x"] = v102.x,
				["y"] = v102.y,
				["z"] = v103
			},
			["facing"] = v99,
			["radius"] = v102.radius,
			["bull"] = v102.radius * v97.bull
		}
		local v107 = {
			["at"] = {
				["x"] = v102.x,
				["y"] = v104 / 2,
				["z"] = v103 - v105
			},
			["size"] = {
				["x"] = v97.post,
				["y"] = v104,
				["z"] = v97.post
			}
		}
		v106.post = v107
		local v108 = {
			["at"] = {
				["x"] = v102.x,
				["y"] = v97.foot.height / 2,
				["z"] = v103 - v105
			},
			["size"] = {
				["x"] = v97.foot.size,
				["y"] = v97.foot.height,
				["z"] = v97.foot.size
			}
		}
		v106.foot = v108
		table.insert(v100, v106)
	end
	return v100
end
local function v_u_130(p110, p111) -- name: railOf
	-- upvalues: (copy) v_u_15
	local v112 = p110.rail
	local v113 = p111.at.z - p111.size.z / 2
	local v114 = p111.at.z + p111.size.z / 2
	local v115 = p111.at.x - p111.size.x / 2
	local v116 = p111.at.x + p111.size.x / 2
	local v117 = math.min(v116, 116.6)
	local v118 = {}
	local v119 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v115,
			["z"] = v113
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v117,
			["z"] = v113
		}
	}
	local v120 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v115,
			["z"] = v114
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v117,
			["z"] = v114
		}
	}
	__set_list(v118, 1, {v119, v120})
	if v113 < v112.gap.z0 then
		local v121 = {
			["a"] = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = v115,
				["z"] = v113
			}
		}
		local v122 = v112.gap.z0
		v121.b = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v115,
			["z"] = math.min(v122, v114)
		}
		table.insert(v118, v121)
	end
	if v112.gap.z1 < v114 then
		local v123 = {}
		local v124 = v112.gap.z1
		v123.a = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v115,
			["z"] = math.max(v124, v113)
		}
		v123.b = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v115,
			["z"] = v114
		}
		table.insert(v118, v123)
	end
	local v125 = {}
	local v126 = {}
	for _, v127 in v118 do
		for _, v128 in v_u_15(v127.a, v127.b, v112.every) do
			local v129 = string.format("%.3f,%.3f", v128.x, v128.z)
			if v125[v129] then
				continue
			end
			v125[v129] = true
			table.insert(v126, v128)
		end
	end
	return v118, v126
end
local function v_u_157(p131) -- name: signOf
	local v132 = p131.sign
	local v133 = v132.facing[1]
	local v134 = v132.facing[2]
	local v135 = v133 * v133 + v134 * v134
	local v136 = math.sqrt(v135)
	local v137 = v136 < 1e-9 and {
		["x"] = 1,
		["y"] = 0,
		["z"] = 0
	} or {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v133 / v136,
		["z"] = v134 / v136
	}
	local v138 = v132.at[1]
	local v139 = v132.at[2]
	local v140 = v132.board
	local v141 = v140.width
	local v142 = v140.thick
	local v143 = v140.bottom
	local v144 = v140.height
	local v145 = v137.x
	local v146 = math.abs(v145) > 0.5
	local v147
	if v146 then
		v147 = v142
	else
		v147 = v141
	end
	if v146 then
		v142 = v141
	end
	local v148 = {
		["at"] = {
			["x"] = v138,
			["y"] = v143 + v144 / 2,
			["z"] = v139
		},
		["size"] = {
			["x"] = v147,
			["y"] = v144,
			["z"] = v142
		}
	}
	local v149 = -v137.z
	local v150 = v137.x
	local v151 = {}
	for _, v152 in { -1, 1 } do
		local v153 = v152 * (v140.width / 2 - v132.post)
		local v154 = v138 + v149 * v153 - v137.x * (v140.thick / 2 + v132.post / 2)
		local v155 = v139 + v150 * v153 - v137.z * (v140.thick / 2 + v132.post / 2)
		local v156 = {
			["at"] = {
				["x"] = v154,
				["y"] = (v140.bottom + v140.height) / 2,
				["z"] = v155
			},
			["size"] = {
				["x"] = v132.post,
				["y"] = v140.bottom + v140.height,
				["z"] = v132.post
			}
		}
		table.insert(v151, v156)
	end
	return {
		["at"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v138,
			["z"] = v139
		},
		["facing"] = v137,
		["board"] = v148,
		["posts"] = v151
	}
end
function v_u_1.compute(p158) -- name: compute
	-- upvalues: (copy) v_u_130, (copy) v_u_57, (copy) v_u_95, (copy) v_u_109, (copy) v_u_157
	local v159 = p158.zone
	local v160 = v159.x0
	local v161 = v159.z0
	local v162 = v159.x1
	local v163 = v159.z1
	local v164 = {
		["at"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = (v160 + v162) / 2,
			["z"] = (v161 + v163) / 2
		}
	}
	local v165 = v162 - v160
	local v166 = math.abs(v165)
	local v167 = v163 - v161
	v164.size = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v166,
		["z"] = math.abs(v167)
	}
	local v168 = p158.lane
	local v169 = {}
	for _, v170 in v168.stations do
		local v171 = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v170,
			["z"] = v168.stationZ
		}
		table.insert(v169, v171)
	end
	local v172, v173 = v_u_130(p158, v164)
	local v174 = v_u_57(p158)
	local v175 = {}
	for _, v176 in v174 do
		local v177 = v176.item
		table.insert(v175, v177)
	end
	local v178 = {
		["zone"] = v164,
		["racks"] = v174,
		["dummies"] = v_u_95(p158),
		["targets"] = v_u_109(p158)
	}
	local v179 = v168.line.x0
	local v180 = v168.line.z - v168.line.width / 2
	local v181 = v168.line.x1
	local v182 = v168.line.z + v168.line.width / 2
	local v183 = {
		["at"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = (v179 + v181) / 2,
			["z"] = (v180 + v182) / 2
		}
	}
	local v184 = v181 - v179
	local v185 = math.abs(v184)
	local v186 = v182 - v180
	v183.size = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v185,
		["z"] = math.abs(v186)
	}
	v178.line = v183
	v178.stations = v169
	v178.runs = v172
	v178.posts = v173
	v178.sign = v_u_157(p158)
	v178.items = v175
	return v178
end
function v_u_1.inside(p187, p188, p189, p190) -- name: inside
	local v191 = p190 or 0
	local v192
	if p187.x0 - v191 <= p188 and (p188 <= p187.x1 + v191 and p187.z0 - v191 <= p189) then
		v192 = p189 <= p187.z1 + v191
	else
		v192 = false
	end
	return v192
end
function v_u_1.markIndex(p193, p194, p195) -- name: markIndex
	if p194 == "dummy" then
		return p195
	else
		return #p193.dummies + p195
	end
end
function v_u_1.columns(p196) -- name: columns
	-- upvalues: (copy) v_u_1
	local v197 = {}
	for _, v198 in p196.dummies do
		local v199 = {
			["index"] = nil,
			["kind"] = "dummy",
			["x"] = nil,
			["z"] = nil,
			["y0"] = nil,
			["y1"] = nil,
			["radius"] = 1,
			["headY0"] = nil,
			["legY1"] = nil,
			["index"] = v_u_1.markIndex(p196, "dummy", v198.index),
			["x"] = v198.at.x,
			["z"] = v198.at.z,
			["y0"] = v198.foot,
			["y1"] = v198.top,
			["headY0"] = v198.headY0,
			["legY1"] = v198.legY1
		}
		table.insert(v197, v199)
	end
	for _, v200 in p196.targets do
		local v201 = {
			["index"] = nil,
			["kind"] = "target",
			["x"] = nil,
			["z"] = nil,
			["y0"] = nil,
			["y1"] = nil,
			["radius"] = nil,
			["headY0"] = (1 / 0),
			["legY1"] = (-1 / 0),
			["index"] = v_u_1.markIndex(p196, "target", v200.index),
			["x"] = v200.at.x,
			["z"] = v200.at.z,
			["y0"] = v200.at.y - v200.radius,
			["y1"] = v200.at.y + v200.radius,
			["radius"] = v200.radius
		}
		table.insert(v197, v201)
	end
	return v197
end
function v_u_1.solids(p202, p203) -- name: solids
	local v204 = {}
	for _, v205 in p202.racks do
		local v206 = v205.plinth
		table.insert(v204, v206)
		local v207 = v205.plate
		table.insert(v204, v207)
	end
	for _, v208 in p202.dummies do
		local v209 = v208.base
		table.insert(v204, v209)
		local v210 = v208.pole
		table.insert(v204, v210)
		for _, v211 in v208.parts do
			local v212 = v211.box
			table.insert(v204, v212)
		end
	end
	for _, v213 in p202.targets do
		local v214 = v213.foot
		table.insert(v204, v214)
	end
	local v215 = p203.rail
	for _, v216 in p202.posts do
		local v217 = {
			["at"] = {
				["x"] = v216.x,
				["y"] = v215.height / 2,
				["z"] = v216.z
			},
			["size"] = {
				["x"] = v215.post,
				["y"] = v215.height,
				["z"] = v215.post
			}
		}
		table.insert(v204, v217)
	end
	for _, v218 in p202.sign.posts do
		table.insert(v204, v218)
	end
	local v219 = p202.sign.board
	table.insert(v204, v219)
	return v204
end
return v_u_1