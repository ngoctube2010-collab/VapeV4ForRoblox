local v_u_1 = {}
local function v_u_14(p2, p3, p4, p5, p6, p7) -- name: box
	local v8 = {
		["at"] = {
			["x"] = (p2 + p5) / 2,
			["y"] = (p3 + p6) / 2,
			["z"] = (p4 + p7) / 2
		}
	}
	local v9 = p5 - p2
	local v10 = math.abs(v9)
	local v11 = p6 - p3
	local v12 = math.abs(v11)
	local v13 = p7 - p4
	v8.size = {
		["x"] = v10,
		["y"] = v12,
		["z"] = math.abs(v13)
	}
	return v8
end
local function v_u_21(p15, p16) -- name: multiples
	local v17 = -p15 / p16
	local v18 = math.ceil(v17)
	local v19 = {}
	while v18 * p16 < p15 do
		local v20 = v18 * p16
		if -p15 < v20 then
			table.insert(v19, v20)
		end
		v18 = v18 + 1
	end
	return v19
end
function v_u_1.overflow(p22) -- name: overflow
	return p22 / 1.4142135623730951
end
function v_u_1.stripeLength(p23, p24) -- name: stripeLength
	return p23 * 1.4142135623730951 + p24
end
function v_u_1.stripes(p25, p26, p27, p28) -- name: stripes
	local v29 = p28 or p27 * 2 * 1.4142135623730951
	local v30 = p26 / 2 + p27 / 1.4142135623730951
	local v31 = p25 - v30 * 2
	local v32 = {}
	if v31 < 0 or v29 <= 0 then
		return v32
	end
	local v33 = v31 / v29 + 1e-9
	local v34 = math.floor(v33) + 1
	local v35 = v30 + (v31 - (v34 - 1) * v29) / 2
	for v36 = 0, v34 - 1 do
		local v37 = v35 + v36 * v29
		table.insert(v32, v37)
	end
	return v32
end
local function v_u_47(p38) -- name: mounts
	local v39 = {}
	for v40, v41 in p38 do
		local v42 = {
			["index"] = v40,
			["at"] = {
				["x"] = v41[1],
				["y"] = v41[2],
				["z"] = v41[3]
			}
		}
		local v43 = v41[4]
		local v44 = v41[5]
		local v45 = v43 * v43 + v44 * v44
		local v46 = math.sqrt(v45)
		v42.facing = v46 < 1e-9 and {
			["x"] = 1,
			["y"] = 0,
			["z"] = 0
		} or {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v43 / v46,
			["z"] = v44 / v46
		}
		table.insert(v39, v42)
	end
	return v39
end
local function v_u_58(p48) -- name: masts
	local v49 = p48.masts
	local v50 = {}
	for _, v51 in { -1, 1 } do
		for _, v52 in v49.x do
			local v53 = v51 * v49.z
			local v54 = {
				["index"] = #v50 + 1,
				["at"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = v52,
					["z"] = v53
				}
			}
			local v55 = {
				["at"] = {
					["x"] = v52,
					["y"] = v49.base.height / 2,
					["z"] = v53
				},
				["size"] = {
					["x"] = v49.base.size,
					["y"] = v49.base.height,
					["z"] = v49.base.size
				}
			}
			v54.base = v55
			local v56 = {
				["at"] = {
					["x"] = v52,
					["y"] = v49.pole.height / 2,
					["z"] = v53
				},
				["size"] = {
					["x"] = v49.pole.size,
					["y"] = v49.pole.height,
					["z"] = v49.pole.size
				}
			}
			v54.pole = v56
			local v57 = {
				["at"] = {
					["x"] = v52,
					["y"] = v49.crossArm.y,
					["z"] = v53
				},
				["size"] = {
					["x"] = v49.crossArm.length,
					["y"] = v49.crossArm.size,
					["z"] = v49.crossArm.size
				}
			}
			v54.crossArm = v57
			table.insert(v50, v54)
		end
	end
	return v50
end
local function v_u_67(p59) -- name: gantry
	local v60 = p59.gantry
	local v61 = {}
	for _, v62 in { -1, 1 } do
		local v63 = {
			["at"] = {
				["x"] = v60.x,
				["y"] = v60.leg.height / 2,
				["z"] = v62 * v60.leg.z
			},
			["size"] = {
				["x"] = v60.leg.size,
				["y"] = v60.leg.height,
				["z"] = v60.leg.size
			}
		}
		table.insert(v61, v63)
	end
	local v64 = {
		["legs"] = v61
	}
	local v65 = {
		["at"] = {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = v60.x,
			["y"] = v60.header.y
		},
		["size"] = {
			["x"] = v60.header.size,
			["y"] = v60.header.size,
			["z"] = v60.header.length
		}
	}
	v64.header = v65
	local v66 = {
		["at"] = {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = v60.back.x,
			["y"] = v60.back.y
		},
		["size"] = {
			["x"] = v60.back.thick,
			["y"] = v60.back.height,
			["z"] = v60.back.width
		}
	}
	v64.back = v66
	return v64
end
local function v_u_90(p68, p69) -- name: terrace
	-- upvalues: (copy) v_u_14
	local v70 = p68.terrace
	local v71 = v70.panel
	local v72 = -v71.face
	local v73 = v72 - v71.thick
	local v74 = (v72 + v73) / 2
	local v75 = v71.thick + 0.2
	local v76 = {}
	local v77 = {}
	for _, v78 in p69 do
		local v79 = {
			["at"] = {
				["x"] = (v78.x0 + v78.x1) / 2,
				["y"] = v71.height / 2,
				["z"] = v74
			},
			["size"] = {
				["x"] = v71.width,
				["y"] = v71.height,
				["z"] = v71.thick
			}
		}
		table.insert(v76, v79)
		local v80 = {
			["at"] = {
				["x"] = v78.x0,
				["y"] = (v70.rib.y0 + v70.rib.y1) / 2,
				["z"] = v74
			},
			["size"] = {
				["x"] = v70.rib.width,
				["y"] = v70.rib.y1 - v70.rib.y0,
				["z"] = v75
			}
		}
		table.insert(v77, v80)
	end
	local v81 = p69[1].x0
	local v82 = p69[#p69].x1
	local v83 = {
		["at"] = {
			["x"] = v82,
			["y"] = (v70.rib.y0 + v70.rib.y1) / 2,
			["z"] = v74
		},
		["size"] = {
			["x"] = v70.rib.width,
			["y"] = v70.rib.y1 - v70.rib.y0,
			["z"] = v75
		}
	}
	table.insert(v77, v83)
	local v84 = {}
	for _, v85 in { v81 - v70.returns.width / 2, v82 + v70.returns.width / 2 } do
		local v86 = v_u_14(v85 - v70.returns.width / 2, 0, v73, v85 + v70.returns.width / 2, v71.height, v73 + v70.returns.depth)
		table.insert(v84, v86)
	end
	local v87 = v70.plinth.height
	local v88 = {
		["panels"] = v76,
		["ribs"] = v77
	}
	local v89 = {
		["at"] = {
			["x"] = (v81 + v82) / 2,
			["y"] = v71.height + v70.coping.height / 2,
			["z"] = v74
		},
		["size"] = {
			["x"] = v82 - v81,
			["y"] = v70.coping.height,
			["z"] = v70.coping.depth
		}
	}
	v88.coping = v89
	v88.returns = v84
	v88.plinth = v_u_14(v81, 0, v72, v82, v87, v72 + v70.plinth.out)
	return v88
end
local function v_u_101(p91) -- name: gateOf
	-- upvalues: (copy) v_u_14
	local v92 = p91.gate
	local v93 = {}
	for _, v94 in { -1, 1 } do
		local v95 = {
			["at"] = {
				["x"] = v92.x,
				["y"] = v92.pylon.height / 2,
				["z"] = v94 * v92.pylon.z
			},
			["size"] = {
				["x"] = v92.pylon.size,
				["y"] = v92.pylon.height,
				["z"] = v92.pylon.size
			}
		}
		table.insert(v93, v95)
	end
	local v96 = v92.lintel.y - v92.lintel.height / 2
	local v97 = v_u_14(v92.x - v92.booth.depth / 2, v92.booth.bottom, -v92.booth.width / 2, v92.x + v92.booth.depth / 2, v92.booth.bottom + v92.booth.height, v92.booth.width / 2)
	local v98 = {}
	local v99 = {
		["at"] = {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = v92.x,
			["y"] = v92.leaves.height / 2
		},
		["size"] = {
			["x"] = v92.leaves.thick,
			["y"] = v92.leaves.height,
			["z"] = v92.leaves.width
		}
	}
	v98.leaves = v99
	v98.pylons = v93
	local v100 = {
		["at"] = {
			["x"] = nil,
			["y"] = nil,
			["z"] = 0,
			["x"] = v92.x,
			["y"] = v96 + v92.lintel.height / 2
		},
		["size"] = {
			["x"] = v92.lintel.depth,
			["y"] = v92.lintel.height,
			["z"] = v92.lintel.length
		}
	}
	v98.lintel = v100
	return v98, v97
end
local function v_u_115(p102, p103, p104) -- name: along
	local v105 = p103.x - p102.x
	local v106 = p103.z - p102.z
	local v107 = v105 * v105 + v106 * v106
	local v108 = math.sqrt(v107) / p104 - 1e-9
	local v109 = math.ceil(v108)
	local v110 = math.max(1, v109)
	local v111 = {}
	for v112 = 0, v110 do
		local v113 = v112 / v110
		local v114 = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = p102.x + v105 * v113,
			["z"] = p102.z + v106 * v113
		}
		table.insert(v111, v114)
	end
	return v111
end
local function v_u_133(p116) -- name: fenceOf
	-- upvalues: (copy) v_u_115
	local v117 = p116.fence
	local v118 = v117.x
	local v119 = v117.z
	local v120 = v117.opening
	local v121 = {}
	local v122 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = -v118,
			["z"] = -v119
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v118,
			["z"] = -v119
		}
	}
	local v123 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = -v118,
			["z"] = v119
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v118,
			["z"] = v119
		}
	}
	local v124 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = -v118,
			["z"] = -v119
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = -v118,
			["z"] = v119
		}
	}
	local v125 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v118,
			["z"] = -v119
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v118,
			["z"] = -v120
		}
	}
	local v126 = {
		["a"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v118,
			["z"] = v120
		},
		["b"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v118,
			["z"] = v119
		}
	}
	__set_list(v121, 1, {v122, v123, v124, v125, v126})
	local v127 = {}
	local v128 = {}
	for _, v129 in v121 do
		for _, v130 in v_u_115(v129.a, v129.b, v117.post.every) do
			local v131 = string.format("%.3f,%.3f", v130.x, v130.z)
			if v127[v131] then
				continue
			end
			v127[v131] = true
			table.insert(v128, v130)
		end
	end
	local v132 = {
		["posts"] = v128,
		["runs"] = v121,
		["opening"] = {
			["x"] = v118,
			["z0"] = -v120,
			["z1"] = v120
		}
	}
	return v132
end
local function v_u_168(p134) -- name: billboardsOf
	-- upvalues: (copy) v_u_14
	local v135 = p134.billboards
	local v136 = p134.terrace.panel.height
	local v137 = {}
	for _, v138 in v135.spots do
		local v139 = v138.facing[1]
		local v140 = v138.facing[2]
		local v141 = v139 * v139 + v140 * v140
		local v142 = math.sqrt(v141)
		local v143 = v142 < 1e-9 and {
			["x"] = 1,
			["y"] = 0,
			["z"] = 0
		} or {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = v139 / v142,
			["z"] = v140 / v142
		}
		local v144 = v135.face.width
		local v145 = v135.face.height
		local v146 = {
			["x"] = v138.at[1],
			["y"] = v138.bottom + v145 / 2,
			["z"] = v138.at[2]
		}
		local v147 = v135.frame.depth
		local v148 = v143.z
		local v149 = math.abs(v148) > 0.5
		local v150
		if v149 then
			v150 = v135.frame.width
		else
			v150 = v147
		end
		local v151
		if v149 then
			v151 = v147
		else
			v151 = v135.frame.width
		end
		local v152 = {
			["at"] = {
				["x"] = v146.x - v143.x * v147 / 2,
				["y"] = v146.y,
				["z"] = v146.z - v143.z * v147 / 2
			},
			["size"] = {
				["x"] = v150,
				["y"] = v135.frame.height,
				["z"] = v151
			}
		}
		local v153 = {}
		local v154 = v138.supports == "posts"
		local v155
		if v154 then
			v155 = v135.post.size
		else
			v155 = v135.leg.size
		end
		local v156 = v147 + v155 / 2
		local v157 = v146.x - v143.x * v156
		local v158 = v146.z - v143.z * v156
		local v159 = not v154 and 0 or v136
		local v160
		if v154 then
			v160 = v135.post.top
		else
			v160 = v138.bottom + v145
		end
		if v154 then
			for _, v161 in v138.postX or {} do
				local v162 = v_u_14(v161 - v155 / 2, v159, v158 - v155 / 2, v161 + v155 / 2, v160, v158 + v155 / 2)
				table.insert(v153, v162)
			end
		else
			for _, v163 in { -1, 1 } do
				local v164 = not v149 and 0 or v163 * v135.leg.offset
				local v165 = v149 and 0 or v163 * v135.leg.offset
				local v166 = v_u_14(v157 + v164 - v155 / 2, v159, v158 + v165 - v155 / 2, v157 + v164 + v155 / 2, v160, v158 + v165 + v155 / 2)
				table.insert(v153, v166)
			end
		end
		local v167 = {
			["index"] = v138.index,
			["poster"] = v138.poster,
			["at"] = v146,
			["facing"] = v143,
			["width"] = v144,
			["height"] = v145,
			["frame"] = v152,
			["supports"] = v153,
			["onTerrace"] = v154,
			["slogan"] = v138.slogan,
			["image"] = v135.images[v138.poster] or 0
		}
		table.insert(v137, v167)
	end
	return v137
end
function v_u_1.compute(p169) -- name: compute
	-- upvalues: (copy) v_u_21, (copy) v_u_14, (copy) v_u_58, (copy) v_u_101, (copy) v_u_67, (copy) v_u_90, (copy) v_u_47, (copy) v_u_133, (copy) v_u_168
	local v170 = p169.hall
	local v171 = v170.length / 2
	local v172 = v170.width / 2
	local v173 = v_u_21(v171, v170.bay)
	local v174 = {}
	for v175 = 1, #v173 - 1 do
		local v176 = {
			["x0"] = v173[v175],
			["x1"] = v173[v175 + 1]
		}
		table.insert(v174, v176)
	end
	local v177 = p169.tubes
	local v178 = (#v174 - v177.count) / 2
	local v179 = math.floor(v178)
	local v180 = math.max(0, v179)
	local v181 = v177.count
	local v182 = #v174
	local v183 = {}
	local v184 = {}
	for v185 = 1, math.min(v181, v182) do
		local v186 = v174[v180 + v185]
		table.insert(v183, v186)
		local v187 = {
			["index"] = v185,
			["at"] = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = (v186.x0 + v186.x1) / 2,
				["z"] = -v177.z
			},
			["bay"] = v186
		}
		table.insert(v184, v187)
	end
	local v188 = v177.band
	local v189 = v184[1].bay
	local v190 = v184[#v184].bay
	local v191 = v189.x0
	local v192 = -v188.z - v188.width / 2
	local v193 = v190.x1
	local v194 = -v188.z + v188.width / 2
	local v195 = {
		["at"] = {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = (v191 + v193) / 2,
			["z"] = (v192 + v194) / 2
		}
	}
	local v196 = v193 - v191
	local v197 = math.abs(v196)
	local v198 = v194 - v192
	v195.size = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v197,
		["z"] = math.abs(v198)
	}
	local v199 = p169.pens
	local v200 = {}
	for v201, v202 in v199.spans do
		local v203 = v202[1]
		local v204 = v202[2]
		local v205 = v199.front
		local v206 = v199.back
		local v207 = (v203 + v204) / 2
		local v208 = v199.bench
		local v209 = v204 - v203
		local v210 = (v209 - 4) / (v208.length + 2)
		local v211 = math.floor(v210)
		local v212 = math.max(1, v211)
		local v213 = (v209 - v212 * v208.length) / (v212 + 1)
		local v214 = v206 - v205
		local v215 = {}
		for v216 = 1, v208.rows do
			local v217 = v205 + v214 * v216 / (v208.rows + 1) + 1
			for v218 = 1, v212 do
				local v219 = v203 + v213 * v218 + v208.length * (v218 - 1)
				local v220 = v_u_14(v219, 0, v217 - v208.depth / 2, v219 + v208.length, v208.seat, v217 + v208.depth / 2)
				table.insert(v215, v220)
			end
		end
		local v221 = {
			["index"] = v201,
			["x0"] = v203,
			["x1"] = v204,
			["z0"] = v205,
			["z1"] = v206,
			["gate"] = {
				["x0"] = v207 - v199.gate / 2,
				["x1"] = v207 + v199.gate / 2
			},
			["benches"] = v215
		}
		table.insert(v200, v221)
	end
	local v222 = p169.spawns
	local v223 = {}
	for _, v224 in v222.rows do
		for _, v225 in v222.columns do
			local v226 = {
				["index"] = #v223 + 1,
				["at"] = {
					["x"] = v225,
					["y"] = v222.height,
					["z"] = v224
				},
				["facing"] = {
					["x"] = -1,
					["y"] = 0,
					["z"] = 0
				}
			}
			table.insert(v223, v226)
		end
	end
	local v227 = v_u_58(p169)
	local v228 = p169.banners.gantry
	local v229 = {}
	for _, v230 in { -1, 1 } do
		local v231 = {
			["index"] = nil,
			["at"] = nil,
			["width"] = nil,
			["height"] = nil,
			["facing"] = nil,
			["hanging"] = true,
			["index"] = #v229 + 1,
			["at"] = {
				["x"] = p169.gantry.x,
				["y"] = v228.bottom + v228.height / 2,
				["z"] = v230 * v228.z
			},
			["width"] = v228.width,
			["height"] = v228.height,
			["facing"] = {
				["x"] = 1,
				["y"] = 0,
				["z"] = 0
			}
		}
		table.insert(v229, v231)
	end
	local v232 = p169.dais
	local v233 = -v171 + v232.depth
	local v234 = {}
	for v235 = 1, v232.steps do
		local v236 = v232.height - v235
		if v236 <= 0 then
			break
		end
		local v237 = v233 + v232.step * (v235 - 1)
		local v238 = v_u_14(v237, 0, -v232.width / 2 + v235, v237 + v232.step, v236, v232.width / 2 - v235)
		table.insert(v234, v238)
	end
	local v239 = v232.pedestal
	local v240 = -v171 + v232.depth / 2
	local v241 = v_u_14(v240 - v239.depth / 2, v232.height, -v239.width / 2, v240 + v239.depth / 2, v232.height + v239.height, v239.width / 2)
	local v242 = p169.screen
	local v243 = v_u_14(-v171, v242.bottom, -v242.width / 2, -v171 + v242.depth, v242.bottom + v242.height, v242.width / 2)
	local v244 = {}
	for _, v245 in p169.crates.spots do
		for v246 = 1, v245[3] do
			local v247 = {
				["at"] = {
					["x"] = v245[1],
					["y"] = p169.crates.size * (v246 - 0.5),
					["z"] = v245[2]
				},
				["size"] = p169.crates.size
			}
			local v248 = v245[4] + (v246 - 1) * 9
			v247.yaw = math.rad(v248)
			table.insert(v244, v247)
		end
	end
	local v249 = p169.marks.squares
	local v250 = {}
	for v251 = 0, v249.columns - 1 do
		for v252 = 0, v249.rows - 1 do
			local v253 = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = v249.x + v251 * v249.pitch,
				["z"] = (v252 - (v249.rows - 1) / 2) * v249.pitch
			}
			table.insert(v250, v253)
		end
	end
	local v254 = p169.yard.aisle
	local v255 = v233 + v232.steps * v232.step
	local v256 = v222.columns[1] - v222.rim
	local v257 = {}
	for _, v258 in { -1, 1 } do
		local v259 = v258 * v254.z
		for _, v260 in {
			{ v255, -v254.cut },
			{ v254.cut, v256 }
		} do
			local v261 = v260[1]
			local v262 = v259 - v254.width / 2
			local v263 = v260[2]
			local v264 = v259 + v254.width / 2
			local v265 = {
				["at"] = {
					["x"] = nil,
					["y"] = 0,
					["z"] = nil,
					["x"] = (v261 + v263) / 2,
					["z"] = (v262 + v264) / 2
				}
			}
			local v266 = v263 - v261
			local v267 = math.abs(v266)
			local v268 = v264 - v262
			v265.size = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = v267,
				["z"] = math.abs(v268)
			}
			table.insert(v257, v265)
		end
	end
	local v269 = {}
	for _, v270 in p169.emitters do
		local v271 = {
			["at"] = {
				["x"] = v270.at[1],
				["y"] = v270.at[2],
				["z"] = v270.at[3]
			},
			["sound"] = v270.sound,
			["range"] = v270.range
		}
		table.insert(v269, v271)
	end
	local v272 = {}
	for _, v273 in p169.yard.reserved or {} do
		local v274 = {
			["name"] = v273.name,
			["box"] = {
				["at"] = {
					["x"] = v273.at[1],
					["y"] = v273.top / 2,
					["z"] = v273.at[2]
				},
				["size"] = {
					["x"] = v273.size[1],
					["y"] = v273.top,
					["z"] = v273.size[2]
				}
			}
		}
		table.insert(v272, v274)
	end
	local v275, v276 = v_u_101(p169)
	local v277 = p169.yard.approach
	local v278 = v170.thick
	local v279 = p169.garden.wardGarden
	return {
		["plaza"] = v_u_14(-v171, -v278, -v172, v171, 0, v172),
		["approach"] = v_u_14(v277.x0, -v278, -v277.halfWidth, v277.x1, 0, v277.halfWidth),
		["seams"] = {
			["x"] = v173,
			["z"] = v_u_21(v172, v170.bay)
		},
		["aisle"] = v257,
		["masts"] = v227,
		["gantry"] = v_u_67(p169),
		["terrace"] = v_u_90(p169, v183),
		["tubes"] = v184,
		["tubeBand"] = v195,
		["pens"] = v200,
		["pads"] = v223,
		["cameras"] = v_u_47(p169.devices.cameras),
		["speakers"] = v_u_47(p169.devices.speakers),
		["banners"] = v229,
		["dais"] = {
			["top"] = v_u_14(-v171, 0, -v232.width / 2, v233, v232.height, v232.width / 2),
			["steps"] = v234
		},
		["pedestal"] = v241,
		["screen"] = v243,
		["gate"] = v275,
		["booth"] = v276,
		["fence"] = v_u_133(p169),
		["billboards"] = v_u_168(p169),
		["wardGarden"] = {
			["at"] = {
				["x"] = nil,
				["y"] = 0,
				["z"] = nil,
				["x"] = v279.at[1],
				["z"] = v279.at[2]
			},
			["size"] = v279.size
		},
		["crates"] = v244,
		["emitters"] = v269,
		["squares"] = v250,
		["reserved"] = v272
	}
end
function v_u_1.structures(p280) -- name: structures
	local v281 = {}
	for _, v282 in p280.masts do
		for _, v283 in { v282.base, v282.pole, v282.crossArm } do
			table.insert(v281, v283)
		end
	end
	for _, v284 in p280.banners do
		local v285 = v284.facing
		local v286 = v284.at.x
		local v287 = v284.at.y
		local v288 = v284.at.z
		local v289 = v285.x
		local v290 = math.abs(v289) > 0.5 and 0.4 or v284.width
		local v291 = v284.height
		local v292 = v285.x
		local v293 = math.abs(v292) <= 0.5 and 0.4 or v284.width
		table.insert(v281, {
			["at"] = {
				["x"] = v286,
				["y"] = v287,
				["z"] = v288
			},
			["size"] = {
				["x"] = v290,
				["y"] = v291,
				["z"] = v293
			}
		})
	end
	for _, v294 in p280.gantry.legs do
		table.insert(v281, v294)
	end
	for _, v295 in { p280.gantry.header, p280.gantry.back, p280.screen } do
		table.insert(v281, v295)
	end
	for _, v296 in p280.terrace.panels do
		table.insert(v281, v296)
	end
	for _, v297 in p280.terrace.returns do
		table.insert(v281, v297)
	end
	for _, v298 in { p280.terrace.coping, p280.terrace.plinth } do
		table.insert(v281, v298)
	end
	for _, v299 in p280.tubes do
		local v300 = {
			["at"] = {
				["x"] = nil,
				["y"] = 5.25,
				["z"] = nil,
				["x"] = v299.at.x,
				["z"] = v299.at.z
			},
			["size"] = {
				["x"] = 7.8,
				["y"] = 10.5,
				["z"] = 7.8
			}
		}
		table.insert(v281, v300)
	end
	for _, v301 in p280.pens do
		local v302 = v301.x0
		local v303 = v301.z0
		local v304 = v301.x1
		local v305 = v301.z1
		local v306 = {
			["at"] = {
				["x"] = nil,
				["y"] = 1.6,
				["z"] = nil,
				["x"] = (v302 + v304) / 2,
				["z"] = (v303 + v305) / 2
			}
		}
		local v307 = v304 - v302
		local v308 = math.abs(v307)
		local v309 = v305 - v303
		v306.size = {
			["x"] = nil,
			["y"] = 3.2,
			["z"] = nil,
			["x"] = v308,
			["z"] = math.abs(v309)
		}
		table.insert(v281, v306)
	end
	for _, v310 in { p280.dais.top } do
		table.insert(v281, v310)
	end
	for _, v311 in p280.dais.steps do
		table.insert(v281, v311)
	end
	for _, v312 in { p280.pedestal } do
		table.insert(v281, v312)
	end
	for _, v313 in p280.gate.pylons do
		table.insert(v281, v313)
	end
	for _, v314 in { p280.gate.leaves, p280.gate.lintel, p280.booth } do
		table.insert(v281, v314)
	end
	for _, v315 in p280.crates do
		local v316 = {
			["at"] = {
				["x"] = v315.at.x,
				["y"] = v315.at.y,
				["z"] = v315.at.z
			},
			["size"] = {
				["x"] = v315.size * 1.42,
				["y"] = v315.size,
				["z"] = v315.size * 1.42
			}
		}
		table.insert(v281, v316)
	end
	return v281
end
function v_u_1.ray(p317, p318, p319) -- name: ray
	local v320 = { p318.x - p317.x, p318.y - p317.y, p318.z - p317.z }
	local v321 = { p317.x, p317.y, p317.z }
	local v322 = (1 / 0)
	local v323 = nil
	for v324, v325 in p319 do
		local v326 = { v325.at.x - v325.size.x / 2, v325.at.y - v325.size.y / 2, v325.at.z - v325.size.z / 2 }
		local v327 = { v325.at.x + v325.size.x / 2, v325.at.y + v325.size.y / 2, v325.at.z + v325.size.z / 2 }
		local v328 = 0
		local v329 = 1
		local v330 = true
		for v331 = 1, 3 do
			local v332 = v320[v331]
			if math.abs(v332) < 1e-12 then
				if v321[v331] > v326[v331] and v321[v331] < v327[v331] then
					continue
				end
				v330 = false
			else
				local v333 = (v326[v331] - v321[v331]) / v320[v331]
				local v334 = (v327[v331] - v321[v331]) / v320[v331]
				if v334 >= v333 then
					local v335 = v333
					v333 = v334
					v334 = v335
				end
				v328 = math.max(v328, v334)
				v329 = math.min(v329, v333)
				if v329 > v328 then
					continue
				end
				v330 = false
			end
		end
		if not v330 or v328 >= v322 then
			break
		end
		v323 = v324
		v322 = v328
	end
	return v323
end
function v_u_1.outside(p336, p337) -- name: outside
	local v338 = p336.yard.bounds
	if p337.y < v338.yMin or p337.y > v338.yMax then
		return true
	end
	local v339 = p337.x
	local v340
	if math.abs(v339) > p336.fence.x + v338.margin then
		v340 = true
	else
		local v341 = p337.z
		v340 = math.abs(v341) > p336.fence.z + v338.margin
	end
	return v340
end
function v_u_1.overlaps(p342, p343) -- name: overlaps
	local v344 = p342.at.x - p343.at.x
	local v345
	if math.abs(v344) * 2 < p342.size.x + p343.size.x then
		local v346 = p342.at.y - p343.at.y
		if math.abs(v346) * 2 < p342.size.y + p343.size.y then
			local v347 = p342.at.z - p343.at.z
			v345 = math.abs(v347) * 2 < p342.size.z + p343.size.z
		else
			v345 = false
		end
	else
		v345 = false
	end
	return v345
end
function v_u_1.toRun(p348, p349) -- name: toRun
	local v350 = p349.a.x
	local v351 = p349.a.z
	local v352 = p349.b.x - v350
	local v353 = p349.b.z - v351
	local v354 = v352 * v352 + v353 * v353
	local v355
	if v354 > 0 then
		local v356 = ((p348.x - v350) * v352 + (p348.z - v351) * v353) / v354
		v355 = math.clamp(v356, 0, 1)
	else
		v355 = 0
	end
	local v357 = v350 + v352 * v355 - p348.x
	local v358 = v351 + v353 * v355 - p348.z
	local v359 = v357 * v357 + v358 * v358
	return math.sqrt(v359)
end
function v_u_1.sloganFit(p360) -- name: sloganFit
	local v361 = p360.billboards
	local v362 = v361.band
	local v363 = v361.fallback.pixelsPerStud
	local v364 = v361.face.width * v363
	local v365 = v361.face.height * v363
	local v366 = v365 * v362.height
	local v367 = v364 * (1 - 2 * v362.inset)
	local v368 = v366 * v362.fill
	local v369 = {
		["face"] = {
			["width"] = v364,
			["height"] = v365
		},
		["band"] = {
			["width"] = v364,
			["height"] = v366
		},
		["box"] = {
			["width"] = v367,
			["height"] = v368
		}
	}
	local v370 = v368 / (v362.lines + 1)
	v369.minText = math.floor(v370) + 1
	local v371 = math.floor(v368)
	v369.maxText = math.min(100, v371)
	return v369
end
function v_u_1.sloganLines(p372, p373, p374) -- name: sloganLines
	-- upvalues: (copy) v_u_1
	local v375 = p372.billboards.band
	local v376 = v_u_1.sloganFit(p372)
	local v377 = p373 * v375.advance * p374
	if v377 <= v376.box.width then
		return 1
	end
	local v378 = v377 / (v376.box.width * v375.wrap)
	return math.ceil(v378)
end
return v_u_1