local v1 = require("./DustwaterTerrain")
local v_u_2 = {
	-200,
	-100,
	0,
	100,
	200,
	300,
	400
}
local v_u_3 = {
	0,
	2,
	0,
	-2,
	0,
	6,
	4
}
local function v13(p4) -- name: street
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	for v5 = 1, #v_u_2 - 1 do
		local v6 = v_u_2[v5]
		local v7 = v_u_2[v5 + 1]
		if v6 > p4 or p4 > v7 then
			continue
		end
		local v8 = (p4 - v6) / (v7 - v6)
		local v9 = v_u_3[v5] + (v_u_3[v5 + 1] - v_u_3[v5]) * v8
		local v10 = v_u_3[v5 + 1] - v_u_3[v5]
		local v11 = v7 - v6
		local v12 = math.atan2(v10, v11)
		return v9, -math.deg(v12)
	end
	error((("DustwaterBlockers: x %* is off Main Street"):format(p4)))
end
local v14 = {}
local v15, v16 = v13(-166)
local v17 = {
	["kind"] = "Wagon",
	["x"] = -166,
	["z"] = nil,
	["yaw"] = nil
}
local v18 = (v15 + -3.5) * 100 + 0.5
v17.z = math.floor(v18) / 100
local v19 = (v16 + 35) * 100 + 0.5
v17.yaw = math.floor(v19) / 100
local v20, v21 = v13(-101)
local v22 = {
	["kind"] = "Wagon",
	["x"] = -101,
	["z"] = nil,
	["yaw"] = nil
}
local v23 = (v20 + 3.5) * 100 + 0.5
v22.z = math.floor(v23) / 100
local v24 = (v21 + -35) * 100 + 0.5
v22.yaw = math.floor(v24) / 100
local v25, v26 = v13(-35)
local v27 = {
	["kind"] = "Wagon",
	["x"] = -35,
	["z"] = nil,
	["yaw"] = nil
}
local v28 = (v25 + -3.5) * 100 + 0.5
v27.z = math.floor(v28) / 100
local v29 = (v26 + 35) * 100 + 0.5
v27.yaw = math.floor(v29) / 100
local v30, v31 = v13(49)
local v32 = {
	["kind"] = "Wagon",
	["x"] = 49,
	["z"] = nil,
	["yaw"] = nil
}
local v33 = (v30 + 3.5) * 100 + 0.5
v32.z = math.floor(v33) / 100
local v34 = (v31 + -35) * 100 + 0.5
v32.yaw = math.floor(v34) / 100
local v35, v36 = v13(106)
local v37 = {
	["kind"] = "Wagon",
	["x"] = 106,
	["z"] = nil,
	["yaw"] = nil
}
local v38 = (v35 + -3.5) * 100 + 0.5
v37.z = math.floor(v38) / 100
local v39 = (v36 + 35) * 100 + 0.5
v37.yaw = math.floor(v39) / 100
local v40, v41 = v13(169)
local v42 = {
	["kind"] = "Wagon",
	["x"] = 169,
	["z"] = nil,
	["yaw"] = nil
}
local v43 = (v40 + 3.5) * 100 + 0.5
v42.z = math.floor(v43) / 100
local v44 = (v41 + -35) * 100 + 0.5
v42.yaw = math.floor(v44) / 100
local v45, v46 = v13(219)
local v47 = {
	["kind"] = "Wagon",
	["x"] = 219,
	["z"] = nil,
	["yaw"] = nil
}
local v48 = (v45 + -3.5) * 100 + 0.5
v47.z = math.floor(v48) / 100
local v49 = (v46 + 35) * 100 + 0.5
v47.yaw = math.floor(v49) / 100
local v50, v51 = v13(299)
local v52 = {
	["kind"] = "Wagon",
	["x"] = 299,
	["z"] = nil,
	["yaw"] = nil
}
local v53 = (v50 + 3.5) * 100 + 0.5
v52.z = math.floor(v53) / 100
local v54 = (v51 + -35) * 100 + 0.5
v52.yaw = math.floor(v54) / 100
local v55, v56 = v13(-130)
local v57 = {
	["kind"] = "CrateStack",
	["x"] = -130,
	["z"] = nil,
	["yaw"] = nil
}
local v58 = (v55 + 10.5) * 100 + 0.5
v57.z = math.floor(v58) / 100
local v59 = (v56 + 90) * 100 + 0.5
v57.yaw = math.floor(v59) / 100
local v60, v61 = v13(-62)
local v62 = {
	["kind"] = "CrateStack",
	["x"] = -62,
	["z"] = nil,
	["yaw"] = nil
}
local v63 = (v60 + -10.5) * 100 + 0.5
v62.z = math.floor(v63) / 100
local v64 = (v61 + 90) * 100 + 0.5
v62.yaw = math.floor(v64) / 100
local v65, v66 = v13(130)
local v67 = {
	["kind"] = "CrateStack",
	["x"] = 130,
	["z"] = nil,
	["yaw"] = nil
}
local v68 = (v65 + -10.5) * 100 + 0.5
v67.z = math.floor(v68) / 100
local v69 = (v66 + 90) * 100 + 0.5
v67.yaw = math.floor(v69) / 100
local v70, v71 = v13(200)
local v72 = {
	["kind"] = "CrateStack",
	["x"] = 200,
	["z"] = nil,
	["yaw"] = nil
}
local v73 = (v70 + 10.5) * 100 + 0.5
v72.z = math.floor(v73) / 100
local v74 = (v71 + 90) * 100 + 0.5
v72.yaw = math.floor(v74) / 100
local v75, v76 = v13(270)
local v77 = {
	["kind"] = "CrateStack",
	["x"] = 270,
	["z"] = nil,
	["yaw"] = nil
}
local v78 = (v75 + -10.5) * 100 + 0.5
v77.z = math.floor(v78) / 100
local v79 = (v76 + 90) * 100 + 0.5
v77.yaw = math.floor(v79) / 100
__set_list(v14, 1, {v17, v22, v27, v32, v37, v42, v47, v52, v57, v62, v67, v72, v77, {
	["kind"] = "CrateStack",
	["x"] = -230,
	["z"] = 5.5,
	["yaw"] = 325
}, {
	["kind"] = "CrateStack",
	["x"] = -172,
	["z"] = -9,
	["yaw"] = 110
}, {
	["kind"] = "CrateStack",
	["x"] = -144,
	["z"] = 3,
	["yaw"] = 270
}})
local v80, v81 = v13(398)
local v82 = {
	["kind"] = "Wagon",
	["x"] = 398,
	["z"] = nil,
	["yaw"] = nil
}
local v83 = (v80 + -4) * 100 + 0.5
v82.z = math.floor(v83) / 100
local v84 = (v81 + 90) * 100 + 0.5
v82.yaw = math.floor(v84) / 100
local v85, v86 = v13(387)
local v87 = {
	["kind"] = "Wagon",
	["x"] = 387,
	["z"] = nil,
	["yaw"] = nil
}
local v88 = (v85 + 4) * 100 + 0.5
v87.z = math.floor(v88) / 100
local v89 = (v86 + 90) * 100 + 0.5
v87.yaw = math.floor(v89) / 100
local v90, v91 = v13(375)
local v92 = {
	["kind"] = "Wagon",
	["x"] = 375,
	["z"] = nil,
	["yaw"] = nil
}
local v93 = (v90 + -4) * 100 + 0.5
v92.z = math.floor(v93) / 100
local v94 = (v91 + 90) * 100 + 0.5
v92.yaw = math.floor(v94) / 100
local v95, v96 = v13(364)
local v97 = {
	["kind"] = "Wagon",
	["x"] = 364,
	["z"] = nil,
	["yaw"] = nil
}
local v98 = (v95 + 4) * 100 + 0.5
v97.z = math.floor(v98) / 100
local v99 = (v96 + 90) * 100 + 0.5
v97.yaw = math.floor(v99) / 100
local v100, v101 = v13(353)
local v102 = {
	["kind"] = "Wagon",
	["x"] = 353,
	["z"] = nil,
	["yaw"] = nil
}
local v103 = (v100 + -4) * 100 + 0.5
v102.z = math.floor(v103) / 100
local v104 = (v101 + 90) * 100 + 0.5
v102.yaw = math.floor(v104) / 100
local v105, v106 = v13(340)
local v107 = {
	["kind"] = "Wagon",
	["x"] = 340,
	["z"] = nil,
	["yaw"] = nil
}
local v108 = (v105 + 4) * 100 + 0.5
v107.z = math.floor(v108) / 100
local v109 = (v106 + 90) * 100 + 0.5
v107.yaw = math.floor(v109) / 100
local v110, v111 = v13(321)
local v112 = {
	["kind"] = "Wagon",
	["x"] = 321,
	["z"] = nil,
	["yaw"] = nil
}
local v113 = (v110 + -4) * 100 + 0.5
v112.z = math.floor(v113) / 100
local v114 = (v111 + 90) * 100 + 0.5
v112.yaw = math.floor(v114) / 100
__set_list(v14, 17, {{
	["kind"] = "CrateStack",
	["x"] = -78,
	["z"] = 3.5,
	["yaw"] = 290
}, {
	["kind"] = "CrateStack",
	["x"] = -62,
	["z"] = 9,
	["yaw"] = 145
}, {
	["kind"] = "CrateStack",
	["x"] = 70,
	["z"] = -1.5,
	["yaw"] = 90
}, {
	["kind"] = "CrateStack",
	["x"] = 82,
	["z"] = -9.5,
	["yaw"] = 70
}, {
	["kind"] = "CrateStack",
	["x"] = 82,
	["z"] = 6.5,
	["yaw"] = 180
}, {
	["kind"] = "CrateStack",
	["x"] = 198,
	["z"] = 2,
	["yaw"] = 325
}, {
	["kind"] = "CrateStack",
	["x"] = 211.5,
	["z"] = 10.5,
	["yaw"] = 320
}, {
	["kind"] = "AdobeWall",
	["x"] = 227,
	["z"] = 15.5,
	["yaw"] = 355
}, v82, v87, v92, v97, v102, v107, v112, {
	["kind"] = "CrateStack",
	["x"] = 311,
	["z"] = 3,
	["yaw"] = 90
}})
__set_list(v14, 33, {{
	["kind"] = "Wagon",
	["x"] = 316,
	["z"] = 18,
	["yaw"] = 80
}, {
	["kind"] = "CrateStack",
	["x"] = 327,
	["z"] = 16,
	["yaw"] = 325
}, {
	["kind"] = "Wagon",
	["x"] = 329,
	["z"] = 1,
	["yaw"] = 270
}, {
	["kind"] = "CrateStack",
	["x"] = 343,
	["z"] = -6,
	["yaw"] = 110
}, {
	["kind"] = "CrateStack",
	["x"] = 351,
	["z"] = 15,
	["yaw"] = 340
}, {
	["kind"] = "Wagon",
	["x"] = 358,
	["z"] = -8,
	["yaw"] = 110
}, {
	["kind"] = "AdobeWall",
	["x"] = -255,
	["z"] = -5,
	["yaw"] = 90
}, {
	["kind"] = "AdobeWall",
	["x"] = -238,
	["z"] = 8,
	["yaw"] = 90
}, {
	["kind"] = "AdobeWall",
	["x"] = -4,
	["z"] = 36,
	["yaw"] = 235
}, {
	["kind"] = "AdobeWall",
	["x"] = 6,
	["z"] = 36,
	["yaw"] = 0
}})
local v115 = {
	["M3"] = true,
	["M4"] = true,
	["M5"] = true
}
local v116 = {}
local v117 = {
	["Hoodoo"] = {
		["shape"] = "round",
		["r"] = 4.5,
		["h"] = 14,
		["sink"] = 0.5
	},
	["Wagon"] = {
		["shape"] = "box",
		["l"] = 10,
		["t"] = 4.5,
		["h"] = 7.5,
		["sink"] = 0.2,
		["streets"] = true
	},
	["AdobeWall"] = {
		["shape"] = "box",
		["l"] = 12,
		["t"] = 2,
		["h"] = 7,
		["sink"] = 0.3
	},
	["CrateStack"] = {
		["shape"] = "box",
		["l"] = 6,
		["t"] = 4,
		["h"] = 6.5,
		["sink"] = 0.2,
		["streets"] = true
	},
	["RockStack"] = {
		["shape"] = "round",
		["r"] = 5,
		["h"] = 8,
		["sink"] = 1
	},
	["HayWall"] = {
		["shape"] = "box",
		["l"] = 11,
		["t"] = 2.6,
		["h"] = 6.6,
		["sink"] = 0.2
	},
	["ClimbOak"] = {
		["shape"] = "round",
		["r"] = 3,
		["clearR"] = 9.5,
		["h"] = 23,
		["sink"] = 0.3
	},
	["HideBush"] = {
		["shape"] = "round",
		["r"] = 3.5,
		["h"] = 5.8,
		["sink"] = 0.3
	}
}
for _, v118 in v1.mesas do
	if not v115[v118.id] then
		continue
	end
	local v119 = v118.edge
	local v120 = v118.rx
	local v121 = v118.rz
	local v122 = 1 - v119 / math.min(v120, v121)
	local v123 = v118.rx * v122
	local v124 = v118.rz * v122
	local v125
	if v118.rz > v118.rx then
		v125 = 90
	else
		local v126 = v123
		v123 = v124
		v124 = v126
		v125 = 0
	end
	local v127 = (v118.yaw or 0) + v125
	local v128 = math.rad(v127)
	local v129 = math.cos(v128)
	local v130 = math.sin(v128)
	local v131 = (v124 * v124 - v123 * v123) / v124
	local v132 = 2 * v131 / 8
	local v133 = math.ceil(v132)
	local v134 = math.max(1, v133)
	for v135 = 0, v134 do
		local v136 = v131 <= 0 and 0 or -v131 + 2 * v131 * v135 / v134
		local v137 = v136 * v136
		local v138 = v124 * v124 - v123 * v123
		local v139 = 1 - v137 / math.max(v138, 1e-9)
		local v140 = math.max(0, v139)
		local v141 = v123 * math.sqrt(v140)
		local v142 = {}
		local v143 = (v118.x + v136 * v129) * 100 + 0.5
		v142.x = math.floor(v143) / 100
		local v144 = (v118.z - v136 * v130) * 100 + 0.5
		v142.z = math.floor(v144) / 100
		local v145 = (v141 + 4) * 100 + 0.5
		v142.r = math.floor(v145) / 100
		table.insert(v116, v142)
		if v131 > 0 then
			continue
		end
		break
		break
	end
end
local v146 = {
	["from"] = nil,
	["to"] = nil,
	["along"] = nil,
	["r"] = 8,
	["from"] = { 4.6, -287.6 },
	["to"] = { -25, -350 },
	["along"] = { 12, 24, 36 }
}
local v147 = v146.to[1] - v146.from[1]
local v148 = v146.to[2] - v146.from[2]
local v149 = v147 * v147 + v148 * v148
local v150 = math.sqrt(v149)
for _, v151 in v146.along do
	local v152 = {}
	local v153 = (v146.from[1] + v147 / v150 * v151) * 100 + 0.5
	v152.x = math.floor(v153) / 100
	local v154 = (v146.from[2] + v148 / v150 * v151) * 100 + 0.5
	v152.z = math.floor(v154) / 100
	v152.r = v146.r
	table.insert(v116, v152)
end
local v155 = v1.canyons[1]
local v156 = table.clone(v155.xs)
local v157 = table.clone(v155.zs)
local v158 = {
	["town"] = {
		["spacing"] = 46,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "CrateStack",
				["weight"] = 0.5
			},
			{
				["kind"] = "AdobeWall",
				["weight"] = 0.5
			}
		}
	},
	["railyard"] = {
		["spacing"] = 46,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "CrateStack",
				["weight"] = 0.4
			},
			{
				["kind"] = "Wagon",
				["weight"] = 0.3
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.3
			}
		}
	},
	["dunes"] = {
		["spacing"] = 46,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 0.5
			},
			{
				["kind"] = "Hoodoo",
				["weight"] = 0.2
			},
			{
				["kind"] = "Wagon",
				["weight"] = 0.3
			}
		}
	},
	["flats"] = {
		["spacing"] = 44,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Hoodoo",
				["weight"] = 0.6
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.4
			}
		}
	},
	["canyon"] = {
		["spacing"] = 80,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 1
			}
		}
	},
	["mine"] = {
		["spacing"] = 56,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 0.6
			},
			{
				["kind"] = "CrateStack",
				["weight"] = 0.4
			}
		}
	},
	["mesas"] = {
		["spacing"] = 52,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 0.5
			},
			{
				["kind"] = "Hoodoo",
				["weight"] = 0.5
			}
		}
	},
	["boneyard"] = {
		["spacing"] = 42,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "AdobeWall",
				["weight"] = 0.4
			},
			{
				["kind"] = "RockStack",
				["weight"] = 0.4
			},
			{
				["kind"] = "Wagon",
				["weight"] = 0.2
			}
		}
	},
	["ranch"] = {
		["spacing"] = 40,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "Wagon",
				["weight"] = 0.3
			},
			{
				["kind"] = "AdobeWall",
				["weight"] = 0.3
			},
			{
				["kind"] = "HayWall",
				["weight"] = 0.4
			}
		}
	},
	["oasis"] = {
		["spacing"] = 38,
		["weights"] = nil,
		["weights"] = {
			{
				["kind"] = "RockStack",
				["weight"] = 0.5
			},
			{
				["kind"] = "AdobeWall",
				["weight"] = 0.5
			}
		}
	}
}
for _, v159 in {
	{ 1, 2 },
	{ #v156, #v156 - 1 }
} do
	local v160 = v159[1]
	local v161 = v159[2]
	local v162 = v156[v161] - v156[v160]
	local v163 = v157[v161] - v157[v160]
	local v164 = v162 * v162 + v163 * v163
	local v165 = math.sqrt(v164)
	local v166 = (v156[v160] + v162 / v165 * 24) * 100 + 0.5
	v156[v160] = math.floor(v166) / 100
	local v167 = (v157[v160] + v163 / v165 * 24) * 100 + 0.5
	v157[v160] = math.floor(v167) / 100
end
local v168 = {
	["xs"] = nil,
	["zs"] = nil,
	["half"] = 9,
	["xs"] = v156,
	["zs"] = v157
}
local v169 = {}
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "town",
	["count"] = 4,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "town",
	["count"] = 4,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "town",
	["count"] = 4,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "railyard",
	["count"] = 4,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "railyard",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "railyard",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "railyard",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "dunes",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "dunes",
	["count"] = 18,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "dunes",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "dunes",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "flats",
	["count"] = 8,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "flats",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "flats",
	["count"] = 4,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "flats",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "canyon",
	["count"] = 8,
	["spacing"] = 9,
	["within"] = nil,
	["within"] = v168
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "canyon",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil,
	["within"] = v168
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "canyon",
	["count"] = 4,
	["spacing"] = 5,
	["within"] = nil,
	["within"] = v168
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "canyon",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil,
	["within"] = v168
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "mine",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "mine",
	["count"] = 8,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "mine",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "mine",
	["count"] = 5,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "mesas",
	["count"] = 22,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "mesas",
	["count"] = 7,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "mesas",
	["count"] = 8,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "mesas",
	["count"] = 7,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "boneyard",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "boneyard",
	["count"] = 14,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "boneyard",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "boneyard",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "Cactus",
	["zone"] = "ranch",
	["count"] = 8,
	["spacing"] = 9,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "BarrelCactus",
	["zone"] = "ranch",
	["count"] = 6,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "PricklyPear",
	["zone"] = "ranch",
	["count"] = 7,
	["spacing"] = 5,
	["within"] = nil
})
table.insert(v169, {
	["kind"] = "CactusSapling",
	["zone"] = "ranch",
	["count"] = 7,
	["spacing"] = 5,
	["within"] = nil
})
return {
	["kinds"] = nil,
	["fixed"] = nil,
	["zones"] = nil,
	["climb"] = nil,
	["hide"] = nil,
	["counted"] = nil,
	["scatter"] = nil,
	["clear"] = nil,
	["exclude"] = nil,
	["leavesHalf"] = 7.5,
	["hideRadius"] = 3.2,
	["kinds"] = v117,
	["fixed"] = v14,
	["zones"] = v158,
	["climb"] = {
		["draws"] = 20000,
		["topUpStep"] = 6,
		["spacing"] = 69,
		["pathFrom"] = 9,
		["pathTo"] = 160,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "oasis",
				["count"] = 5,
				["within"] = nil
			},
			{
				["zone"] = "ranch",
				["count"] = 3,
				["within"] = nil
			},
			{
				["zone"] = "boneyard",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "canyon",
				["count"] = 2,
				["within"] = nil,
				["within"] = v168
			},
			{
				["zone"] = "railyard",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "mine",
				["count"] = 2,
				["within"] = nil
			}
		}
	},
	["hide"] = {
		["draws"] = 20000,
		["topUpStep"] = 6,
		["spacing"] = 46,
		["pathFrom"] = 8,
		["pathTo"] = 160,
		["quota"] = nil,
		["quota"] = {
			{
				["zone"] = "ranch",
				["count"] = 3,
				["within"] = nil
			},
			{
				["zone"] = "oasis",
				["count"] = 3,
				["within"] = nil
			},
			{
				["zone"] = "mesas",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "boneyard",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "mine",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "railyard",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "dunes",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "flats",
				["count"] = 2,
				["within"] = nil
			},
			{
				["zone"] = "canyon",
				["count"] = 2,
				["within"] = nil,
				["within"] = v168
			}
		}
	},
	["counted"] = v169,
	["scatter"] = {
		["draws"] = 40000
	},
	["clear"] = {
		["edge"] = 483,
		["minR"] = 36,
		["landmark"] = 4,
		["chest"] = 9,
		["maxRise"] = 3,
		["grow"] = 1.5,
		["fromFixed"] = 30,
		["crossRole"] = 12,
		["hideFromBlocker"] = 10,
		["streetLane"] = 6
	},
	["exclude"] = v116
}