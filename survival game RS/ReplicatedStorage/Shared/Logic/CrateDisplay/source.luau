local v_u_1 = require("../Config/Cards")
local v_u_2 = require("./DeckText")
require("../Types/Roles")
local v_u_3 = require("./RolesText")
local v_u_4 = require("../Config/RolesUi")
local v_u_5 = require("../Config/Showcase")
local v_u_6 = {}
local function v_u_22(p7, p8, p9, p10) -- name: rotate
	local v11 = math.cos(p10)
	local v12 = math.sin(p10)
	local v13 = p7.x * v11 - p7.y * v12
	local v14 = p7.x * v12 + p7.y * v11
	local v15 = p7.z
	local v16 = math.cos(p9)
	local v17 = math.sin(p9)
	local v18 = v14 * v16 - v15 * v17
	local v19 = v14 * v17 + v15 * v16
	local v20 = math.cos(p8)
	local v21 = math.sin(p8)
	return {
		["x"] = v13 * v20 + v19 * v21,
		["y"] = v18,
		["z"] = -v13 * v21 + v19 * v20
	}
end
function v_u_6.corners(p23) -- name: corners
	-- upvalues: (copy) v_u_22
	local v24 = {
		["x"] = p23.size.x / 2,
		["y"] = p23.size.y / 2,
		["z"] = p23.size.z / 2
	}
	local v25 = {}
	for _, v26 in { -1, 1 } do
		for _, v27 in { -1, 1 } do
			for _, v28 in { -1, 1 } do
				local v29 = v_u_22({
					["x"] = v24.x * v26,
					["y"] = v24.y * v27,
					["z"] = v24.z * v28
				}, p23.yaw, p23.pitch, p23.roll)
				local v30 = p23.at
				local v31 = {
					["x"] = v30.x + v29.x,
					["y"] = v30.y + v29.y,
					["z"] = v30.z + v29.z
				}
				table.insert(v25, v31)
			end
		end
	end
	return v25
end
function v_u_6.layout(p32, p33, p34) -- name: layout
	-- upvalues: (copy) v_u_1, (copy) v_u_6
	local v35 = p32.crate
	local v36 = v35.detail[p33] == true
	local v37 = v_u_1.ui.chest
	local v38
	if type(v37) == "table" then
		local v39 = v37.crate
		v38 = type(v39) ~= "table" and {} or v37.crate
	else
		v38 = {}
	end
	local v40 = v35.glow
	local v41 = v_u_1.ui.rarity[v40]
	local v42
	if v41 then
		local v43 = v41.color
		v42 = type(v43) ~= "string" and "#FFFFFF" or v41.color
	else
		v42 = "#FFFFFF"
	end
	local v44 = v35.plinth
	local v_u_45 = {}
	local function v57(p46, p47, p48, p49, p50, p51, p52) -- name: prim
		-- upvalues: (copy) v_u_45
		local v53 = p52 or {}
		local v54 = v53.solid == true
		local v55 = {
			["name"] = p46,
			["group"] = p47,
			["shape"] = v53.shape or "Block",
			["at"] = p48,
			["size"] = p49,
			["yaw"] = v53.yaw or 0,
			["pitch"] = v53.pitch or 0,
			["roll"] = v53.roll or 0,
			["color"] = p50,
			["material"] = p51,
			["transparency"] = v53.transparency or 0,
			["collide"] = v54,
			["query"] = v54,
			["shadow"] = v54
		}
		local v56 = v_u_45
		table.insert(v56, v55)
		return v55
	end
	local v58 = v35.at.x
	local v59 = v35.at.z
	v57("PlinthBase", "plinth", {
		["x"] = v58,
		["y"] = v44.base / 2,
		["z"] = v59
	}, {
		["x"] = v44.size,
		["y"] = v44.base,
		["z"] = v44.size
	}, v44.color, "Concrete", {
		["solid"] = true
	})
	local v60 = v44.size + 2 * v44.lineOut
	v57("PlinthLine", "plinth", {
		["x"] = v58,
		["y"] = v44.base + v44.line / 2,
		["z"] = v59
	}, {
		["x"] = v60,
		["y"] = v44.line,
		["z"] = v60
	}, v44.lineColor, "SmoothPlastic")
	local v61 = v44.base + v44.line
	local v62 = v61 + v44.cap
	v57("PlinthCap", "plinth", {
		["x"] = v58,
		["y"] = v61 + v44.cap / 2,
		["z"] = v59
	}, {
		["x"] = v44.capSize,
		["y"] = v44.cap,
		["z"] = v44.capSize
	}, v44.capColor, "DiamondPlate", {
		["solid"] = true
	})
	local v63 = v35.plaque
	local v64 = v57("Plaque", "plaque", {
		["x"] = v58 + v44.size / 2 + v63.depth / 2,
		["y"] = v44.base / 2,
		["z"] = v59
	}, {
		["x"] = v63.width,
		["y"] = v63.height,
		["z"] = v63.depth
	}, v63.color, "Metal", {
		["yaw"] = -1.5707963267948966
	})
	v57("Pool", "plinth", {
		["x"] = v58,
		["y"] = v62 + v35.pool.height / 2,
		["z"] = v59
	}, {
		["x"] = v35.pool.size,
		["y"] = v35.pool.height,
		["z"] = v35.pool.size
	}, v42, "Neon", {
		["shape"] = "Disc",
		["transparency"] = nil,
		["transparency"] = v35.pool.transparency
	})
	local v65 = v35.faces.x - v58
	local v66 = v35.faces.z - v59
	local v67 = v65 * v65 + v66 * v66
	local v68 = math.sqrt(v67)
	local v69 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = v65 / v68,
		["z"] = v66 / v68
	}
	local v70 = -v69.x
	local v71 = -v69.z
	local v72 = math.atan2(v70, v71)
	local v73 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = -v69.z,
		["z"] = v69.x
	}
	local v74 = {
		["x"] = v58,
		["y"] = v62,
		["z"] = v59
	}
	local v75 = v35.box
	local v76 = v75.width / 2
	local v77 = v75.depth / 2
	local v78 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = v75.height / 2
	}
	local v79 = v78.x * 1 - v78.y * 0
	local v80 = v78.x * 0 + v78.y * 1
	local v81 = v78.z
	local v82 = v80 * 1 - v81 * 0
	local v83 = v80 * 0 + v81 * 1
	local v84 = math.cos(v72)
	local v85 = math.sin(v72)
	local v86 = {
		["x"] = v79 * v84 + v83 * v85,
		["y"] = v82,
		["z"] = -v79 * v85 + v83 * v84
	}
	local v87 = v57("Body", "crate", {
		["x"] = v74.x + v86.x,
		["y"] = v74.y + v86.y,
		["z"] = v74.z + v86.z
	}, {
		["x"] = v75.width,
		["y"] = v75.height,
		["z"] = v75.depth
	}, v38.body or "#7A4E2B", "WoodPlanks", {
		["yaw"] = nil,
		["solid"] = true,
		["yaw"] = v72
	})
	if v36 then
		for v88 = 1, v75.seams do
			local v89 = ("Seam%*"):format(v88)
			local v90 = {
				["x"] = 0,
				["y"] = nil,
				["z"] = 0,
				["y"] = v75.height * v88 / (v75.seams + 1)
			}
			local v91 = v90.x * 1 - v90.y * 0
			local v92 = v90.x * 0 + v90.y * 1
			local v93 = v90.z
			local v94 = v92 * 1 - v93 * 0
			local v95 = v92 * 0 + v93 * 1
			local v96 = math.cos(v72)
			local v97 = math.sin(v72)
			local v98 = {
				["x"] = v91 * v96 + v95 * v97,
				["y"] = v94,
				["z"] = -v91 * v97 + v95 * v96
			}
			v57(v89, "crate", {
				["x"] = v74.x + v98.x,
				["y"] = v74.y + v98.y,
				["z"] = v74.z + v98.z
			}, {
				["x"] = v75.width + 0.04,
				["y"] = v75.seam,
				["z"] = v75.depth + 0.04
			}, v38.dark or "#4A2E18", "Wood", {
				["yaw"] = v72
			})
		end
	end
	local v99 = v38.band or "#E8B53A"
	local v100 = v76 - v75.post / 2 + 0.03
	local v101 = v77 - v75.post / 2 + 0.03
	local v102 = 0
	for _, v103 in { -1, 1 } do
		for _, v104 in { -1, 1 } do
			v102 = v102 + 1
			local v105 = ("Post%*"):format(v102)
			local v106 = {
				["x"] = v103 * v100,
				["y"] = (v75.height + 0.06) / 2,
				["z"] = v104 * v101
			}
			local v107 = v106.x * 1 - v106.y * 0
			local v108 = v106.x * 0 + v106.y * 1
			local v109 = v106.z
			local v110 = v108 * 1 - v109 * 0
			local v111 = v108 * 0 + v109 * 1
			local v112 = math.cos(v72)
			local v113 = math.sin(v72)
			local v114 = {
				["x"] = v107 * v112 + v111 * v113,
				["y"] = v110,
				["z"] = -v107 * v113 + v111 * v112
			}
			v57(v105, "crate", {
				["x"] = v74.x + v114.x,
				["y"] = v74.y + v114.y,
				["z"] = v74.z + v114.z
			}, {
				["x"] = v75.post,
				["y"] = v75.height + 0.06,
				["z"] = v75.post
			}, v99, "Metal", {
				["yaw"] = v72
			})
		end
	end
	local v115 = v75.height
	local v116 = v75.width + 0.3
	local v117 = v77 + v75.rimDepth / 2 - 0.1
	local v118 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v115,
		["z"] = -v117
	}
	local v119 = v118.x * 1 - v118.y * 0
	local v120 = v118.x * 0 + v118.y * 1
	local v121 = v118.z
	local v122 = v120 * 1 - v121 * 0
	local v123 = v120 * 0 + v121 * 1
	local v124 = math.cos(v72)
	local v125 = math.sin(v72)
	local v126 = {
		["x"] = v119 * v124 + v123 * v125,
		["y"] = v122,
		["z"] = -v119 * v125 + v123 * v124
	}
	v57("RimFront", "crate", {
		["x"] = v74.x + v126.x,
		["y"] = v74.y + v126.y,
		["z"] = v74.z + v126.z
	}, {
		["x"] = v116,
		["y"] = v75.rim,
		["z"] = v75.rimDepth
	}, v99, "Metal", {
		["yaw"] = v72
	})
	local v127 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v115,
		["z"] = v117
	}
	local v128 = v127.x * 1 - v127.y * 0
	local v129 = v127.x * 0 + v127.y * 1
	local v130 = v127.z
	local v131 = v129 * 1 - v130 * 0
	local v132 = v129 * 0 + v130 * 1
	local v133 = math.cos(v72)
	local v134 = math.sin(v72)
	local v135 = {
		["x"] = v128 * v133 + v132 * v134,
		["y"] = v131,
		["z"] = -v128 * v134 + v132 * v133
	}
	v57("RimBack", "crate", {
		["x"] = v74.x + v135.x,
		["y"] = v74.y + v135.y,
		["z"] = v74.z + v135.z
	}, {
		["x"] = v116,
		["y"] = v75.rim,
		["z"] = v75.rimDepth
	}, v99, "Metal", {
		["yaw"] = v72
	})
	local v136 = v76 + v75.rimDepth / 2 - 0.1
	local v137 = v75.depth + 0.3
	local v138 = {
		["x"] = nil,
		["y"] = nil,
		["z"] = 0,
		["x"] = -v136,
		["y"] = v115
	}
	local v139 = v138.x * 1 - v138.y * 0
	local v140 = v138.x * 0 + v138.y * 1
	local v141 = v138.z
	local v142 = v140 * 1 - v141 * 0
	local v143 = v140 * 0 + v141 * 1
	local v144 = math.cos(v72)
	local v145 = math.sin(v72)
	local v146 = {
		["x"] = v139 * v144 + v143 * v145,
		["y"] = v142,
		["z"] = -v139 * v145 + v143 * v144
	}
	v57("RimLeft", "crate", {
		["x"] = v74.x + v146.x,
		["y"] = v74.y + v146.y,
		["z"] = v74.z + v146.z
	}, {
		["x"] = v75.rimDepth,
		["y"] = v75.rim,
		["z"] = v137
	}, v99, "Metal", {
		["yaw"] = v72
	})
	local v147 = {
		["x"] = nil,
		["y"] = nil,
		["z"] = 0,
		["x"] = v136,
		["y"] = v115
	}
	local v148 = v147.x * 1 - v147.y * 0
	local v149 = v147.x * 0 + v147.y * 1
	local v150 = v147.z
	local v151 = v149 * 1 - v150 * 0
	local v152 = v149 * 0 + v150 * 1
	local v153 = math.cos(v72)
	local v154 = math.sin(v72)
	local v155 = {
		["x"] = v148 * v153 + v152 * v154,
		["y"] = v151,
		["z"] = -v148 * v154 + v152 * v153
	}
	v57("RimRight", "crate", {
		["x"] = v74.x + v155.x,
		["y"] = v74.y + v155.y,
		["z"] = v74.z + v155.z
	}, {
		["x"] = v75.rimDepth,
		["y"] = v75.rim,
		["z"] = v137
	}, v99, "Metal", {
		["yaw"] = v72
	})
	local v156 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = v75.foot / 2
	}
	local v157 = v156.x * 1 - v156.y * 0
	local v158 = v156.x * 0 + v156.y * 1
	local v159 = v156.z
	local v160 = v158 * 1 - v159 * 0
	local v161 = v158 * 0 + v159 * 1
	local v162 = math.cos(v72)
	local v163 = math.sin(v72)
	local v164 = {
		["x"] = v157 * v162 + v161 * v163,
		["y"] = v160,
		["z"] = -v157 * v163 + v161 * v162
	}
	v57("Foot", "crate", {
		["x"] = v74.x + v164.x,
		["y"] = v74.y + v164.y,
		["z"] = v74.z + v164.z
	}, {
		["x"] = v116,
		["y"] = v75.foot,
		["z"] = v137
	}, v99, "Metal", {
		["yaw"] = v72
	})
	local v165 = -(v77 + v75.lockDepth / 2 - 0.02)
	local v166 = v75.height - v75.rim / 2 - 0.1 - v75.lock / 2
	local v167 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v166,
		["z"] = v165
	}
	local v168 = v167.x * 1 - v167.y * 0
	local v169 = v167.x * 0 + v167.y * 1
	local v170 = v167.z
	local v171 = v169 * 1 - v170 * 0
	local v172 = v169 * 0 + v170 * 1
	local v173 = math.cos(v72)
	local v174 = math.sin(v72)
	local v175 = {
		["x"] = v168 * v173 + v172 * v174,
		["y"] = v171,
		["z"] = -v168 * v174 + v172 * v173
	}
	v57("Lock", "crate", {
		["x"] = v74.x + v175.x,
		["y"] = v74.y + v175.y,
		["z"] = v74.z + v175.z
	}, {
		["x"] = v75.lock,
		["y"] = v75.lock,
		["z"] = v75.lockDepth
	}, v38.lock or "#E8B53A", "Metal", {
		["yaw"] = v72
	})
	local v176 = v75.keyhole
	local v177 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v166 - 0.05,
		["z"] = v165 - v75.lockDepth / 2 - v176[3] / 2 + 0.01
	}
	local v178 = v177.x * 1 - v177.y * 0
	local v179 = v177.x * 0 + v177.y * 1
	local v180 = v177.z
	local v181 = v179 * 1 - v180 * 0
	local v182 = v179 * 0 + v180 * 1
	local v183 = math.cos(v72)
	local v184 = math.sin(v72)
	local v185 = {
		["x"] = v178 * v183 + v182 * v184,
		["y"] = v181,
		["z"] = -v178 * v184 + v182 * v183
	}
	v57("Keyhole", "crate", {
		["x"] = v74.x + v185.x,
		["y"] = v74.y + v185.y,
		["z"] = v74.z + v185.z
	}, {
		["x"] = v176[1],
		["y"] = v176[2],
		["z"] = v176[3]
	}, v38.dark or "#4A2E18", "SmoothPlastic", {
		["yaw"] = v72
	})
	local v186 = v35.mouth
	local v187 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = v75.height + v186.height / 2 - 0.02
	}
	local v188 = v187.x * 1 - v187.y * 0
	local v189 = v187.x * 0 + v187.y * 1
	local v190 = v187.z
	local v191 = v189 * 1 - v190 * 0
	local v192 = v189 * 0 + v190 * 1
	local v193 = math.cos(v72)
	local v194 = math.sin(v72)
	local v195 = {
		["x"] = v188 * v193 + v192 * v194,
		["y"] = v191,
		["z"] = -v188 * v194 + v192 * v193
	}
	v57("Mouth", "crate", {
		["x"] = v74.x + v195.x,
		["y"] = v74.y + v195.y,
		["z"] = v74.z + v195.z
	}, {
		["x"] = v75.width - v186.inset,
		["y"] = v186.height,
		["z"] = v75.depth - v186.inset
	}, v42, "Neon", {
		["yaw"] = v72,
		["transparency"] = v186.transparency
	})
	local v196 = v35.lid
	local v197 = v196.open
	local v198 = math.rad(v197)
	local v199 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v75.height,
		["z"] = v77
	}
	local v200 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v196.thick / 2,
		["z"] = -v75.depth / 2
	}
	local v201 = v200.x * 1 - v200.y * 0
	local v202 = v200.x * 0 + v200.y * 1
	local v203 = v200.z
	local v204 = math.cos(v198)
	local v205 = math.sin(v198)
	local v206 = v202 * v204 - v203 * v205
	local v207 = v202 * v205 + v203 * v204
	local v208 = {
		["x"] = v201 * 1 + v207 * 0,
		["y"] = v206,
		["z"] = -v201 * 0 + v207 * 1
	}
	local v209 = {
		["x"] = v199.x + v208.x,
		["y"] = v199.y + v208.y,
		["z"] = v199.z + v208.z
	}
	local v210 = v209.x * 1 - v209.y * 0
	local v211 = v209.x * 0 + v209.y * 1
	local v212 = v209.z
	local v213 = v211 * 1 - v212 * 0
	local v214 = v211 * 0 + v212 * 1
	local v215 = math.cos(v72)
	local v216 = math.sin(v72)
	local v217 = {
		["x"] = v210 * v215 + v214 * v216,
		["y"] = v213,
		["z"] = -v210 * v216 + v214 * v215
	}
	v57("Lid", "lid", {
		["x"] = v74.x + v217.x,
		["y"] = v74.y + v217.y,
		["z"] = v74.z + v217.z
	}, {
		["x"] = v75.width,
		["y"] = v196.thick,
		["z"] = v75.depth
	}, v38.body or "#7A4E2B", "WoodPlanks", {
		["yaw"] = nil,
		["pitch"] = nil,
		["solid"] = true,
		["yaw"] = v72,
		["pitch"] = v198
	})
	local v218 = {
		["x"] = 0,
		["y"] = -0.015,
		["z"] = nil,
		["z"] = -v75.depth / 2
	}
	local v219 = v218.x * 1 - v218.y * 0
	local v220 = v218.x * 0 + v218.y * 1
	local v221 = v218.z
	local v222 = math.cos(v198)
	local v223 = math.sin(v198)
	local v224 = v220 * v222 - v221 * v223
	local v225 = v220 * v223 + v221 * v222
	local v226 = {
		["x"] = v219 * 1 + v225 * 0,
		["y"] = v224,
		["z"] = -v219 * 0 + v225 * 1
	}
	local v227 = {
		["x"] = v199.x + v226.x,
		["y"] = v199.y + v226.y,
		["z"] = v199.z + v226.z
	}
	local v228 = v227.x * 1 - v227.y * 0
	local v229 = v227.x * 0 + v227.y * 1
	local v230 = v227.z
	local v231 = v229 * 1 - v230 * 0
	local v232 = v229 * 0 + v230 * 1
	local v233 = math.cos(v72)
	local v234 = math.sin(v72)
	local v235 = {
		["x"] = v228 * v233 + v232 * v234,
		["y"] = v231,
		["z"] = -v228 * v234 + v232 * v233
	}
	v57("LidInner", "lid", {
		["x"] = v74.x + v235.x,
		["y"] = v74.y + v235.y,
		["z"] = v74.z + v235.z
	}, {
		["x"] = nil,
		["y"] = 0.04,
		["z"] = nil,
		["x"] = v75.width - 2 * v196.innerInset,
		["z"] = v75.depth - 2 * v196.innerInset
	}, v42, "Neon", {
		["yaw"] = v72,
		["pitch"] = v198,
		["transparency"] = v196.inner
	})
	if v36 then
		for v236, v237 in { -1, 1 } do
			local v238 = ("LidStrap%*"):format(v236)
			local v239 = {
				["x"] = v237 * (v76 - 0.9),
				["y"] = v196.thick / 2,
				["z"] = -v75.depth / 2
			}
			local v240 = v239.x * 1 - v239.y * 0
			local v241 = v239.x * 0 + v239.y * 1
			local v242 = v239.z
			local v243 = math.cos(v198)
			local v244 = math.sin(v198)
			local v245 = v241 * v243 - v242 * v244
			local v246 = v241 * v244 + v242 * v243
			local v247 = {
				["x"] = v240 * 1 + v246 * 0,
				["y"] = v245,
				["z"] = -v240 * 0 + v246 * 1
			}
			local v248 = {
				["x"] = v199.x + v247.x,
				["y"] = v199.y + v247.y,
				["z"] = v199.z + v247.z
			}
			local v249 = v248.x * 1 - v248.y * 0
			local v250 = v248.x * 0 + v248.y * 1
			local v251 = v248.z
			local v252 = v250 * 1 - v251 * 0
			local v253 = v250 * 0 + v251 * 1
			local v254 = math.cos(v72)
			local v255 = math.sin(v72)
			local v256 = {
				["x"] = v249 * v254 + v253 * v255,
				["y"] = v252,
				["z"] = -v249 * v255 + v253 * v254
			}
			v57(v238, "lid", {
				["x"] = v74.x + v256.x,
				["y"] = v74.y + v256.y,
				["z"] = v74.z + v256.z
			}, {
				["x"] = v196.strap,
				["y"] = v196.thick + 0.04,
				["z"] = v75.depth + 0.04
			}, v99, "Metal", {
				["yaw"] = v72,
				["pitch"] = v198
			})
		end
	end
	local v257 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = nil,
		["y"] = v196.thick / 2,
		["z"] = -(v75.depth + v196.edgeOut - 0.13)
	}
	local v258 = v257.x * 1 - v257.y * 0
	local v259 = v257.x * 0 + v257.y * 1
	local v260 = v257.z
	local v261 = math.cos(v198)
	local v262 = math.sin(v198)
	local v263 = v259 * v261 - v260 * v262
	local v264 = v259 * v262 + v260 * v261
	local v265 = {
		["x"] = v258 * 1 + v264 * 0,
		["y"] = v263,
		["z"] = -v258 * 0 + v264 * 1
	}
	local v266 = {
		["x"] = v199.x + v265.x,
		["y"] = v199.y + v265.y,
		["z"] = v199.z + v265.z
	}
	local v267 = v266.x * 1 - v266.y * 0
	local v268 = v266.x * 0 + v266.y * 1
	local v269 = v266.z
	local v270 = v268 * 1 - v269 * 0
	local v271 = v268 * 0 + v269 * 1
	local v272 = math.cos(v72)
	local v273 = math.sin(v72)
	local v274 = {
		["x"] = v267 * v272 + v271 * v273,
		["y"] = v270,
		["z"] = -v267 * v273 + v271 * v272
	}
	v57("LidEdge", "lid", {
		["x"] = v74.x + v274.x,
		["y"] = v74.y + v274.y,
		["z"] = v74.z + v274.z
	}, {
		["x"] = nil,
		["y"] = nil,
		["z"] = 0.26,
		["x"] = v75.width + 0.3,
		["y"] = v196.edge
	}, v38.trim or "#FFD66B", "Metal", {
		["yaw"] = v72,
		["pitch"] = v198
	})
	local v275 = v35.cards
	local v276 = { 1, 0, -1 }
	for v277 = 1, 3 do
		local v278 = v276[v277]
		local v279 = -v275.tilt * v278
		local v280 = math.rad(v279)
		local v281 = {
			["x"] = v278 * v275.spread,
			["y"] = v275.y[v277] - v62,
			["z"] = v275.behind
		}
		local v282 = ("card%*"):format(v277)
		local v283 = ("CardBack%*"):format(v277)
		local v284 = {
			["x"] = v281.x,
			["y"] = v281.y,
			["z"] = v281.z + 0
		}
		local v285 = v284.x * 1 - v284.y * 0
		local v286 = v284.x * 0 + v284.y * 1
		local v287 = v284.z
		local v288 = v286 * 1 - v287 * 0
		local v289 = v286 * 0 + v287 * 1
		local v290 = math.cos(v72)
		local v291 = math.sin(v72)
		local v292 = {
			["x"] = v285 * v290 + v289 * v291,
			["y"] = v288,
			["z"] = -v285 * v291 + v289 * v290
		}
		v57(v283, v282, {
			["x"] = v74.x + v292.x,
			["y"] = v74.y + v292.y,
			["z"] = v74.z + v292.z
		}, {
			["x"] = v275.size[1],
			["y"] = v275.size[2],
			["z"] = v275.size[3]
		}, v275.pale[v277], "Neon", {
			["yaw"] = v72,
			["roll"] = v280
		})
		local v293 = ("CardFace%*"):format(v277)
		local v294 = {
			["x"] = v281.x,
			["y"] = v281.y,
			["z"] = v281.z + 0
		}
		local v295 = v294.x * 1 - v294.y * 0
		local v296 = v294.x * 0 + v294.y * 1
		local v297 = v294.z
		local v298 = v296 * 1 - v297 * 0
		local v299 = v296 * 0 + v297 * 1
		local v300 = math.cos(v72)
		local v301 = math.sin(v72)
		local v302 = {
			["x"] = v295 * v300 + v299 * v301,
			["y"] = v298,
			["z"] = -v295 * v301 + v299 * v300
		}
		local v303 = {
			["x"] = v74.x + v302.x,
			["y"] = v74.y + v302.y,
			["z"] = v74.z + v302.z
		}
		local v304 = {
			["x"] = v275.face[1],
			["y"] = v275.face[2],
			["z"] = v275.face[3]
		}
		local v305 = v275.rarity[v277]
		local v306 = v_u_1.ui.rarity[v305]
		local v307
		if v306 then
			local v308 = v306.color
			v307 = type(v308) ~= "string" and "#FFFFFF" or v306.color
		else
			v307 = "#FFFFFF"
		end
		v57(v293, v282, v303, v304, v307, "SmoothPlastic", {
			["yaw"] = v72,
			["roll"] = v280
		})
		if not v36 then
			continue
		end
		local v309 = ("CardDiamond%*"):format(v277)
		local v310 = {
			["x"] = v281.x,
			["y"] = v281.y,
			["z"] = v281.z + 0
		}
		local v311 = v310.x * 1 - v310.y * 0
		local v312 = v310.x * 0 + v310.y * 1
		local v313 = v310.z
		local v314 = v312 * 1 - v313 * 0
		local v315 = v312 * 0 + v313 * 1
		local v316 = math.cos(v72)
		local v317 = math.sin(v72)
		local v318 = {
			["x"] = v311 * v316 + v315 * v317,
			["y"] = v314,
			["z"] = -v311 * v317 + v315 * v316
		}
		v57(v309, v282, {
			["x"] = v74.x + v318.x,
			["y"] = v74.y + v318.y,
			["z"] = v74.z + v318.z
		}, {
			["x"] = v275.diamond,
			["y"] = v275.diamond,
			["z"] = v275.diamondDepth
		}, "#ECEBE6", "Neon", {
			["yaw"] = v72,
			["roll"] = v280 + 0.7853981633974483
		})
	end
	local v319 = v35.pick
	local v320 = v57("Pick", "pick", {
		["x"] = v58,
		["y"] = v319.height / 2,
		["z"] = v59
	}, {
		["x"] = v319.width,
		["y"] = v319.height,
		["z"] = v319.depth
	}, "#FFFFFF", "SmoothPlastic", {
		["transparency"] = 1
	})
	v320.query = true
	local v321 = {
		["x"] = 0,
		["y"] = nil,
		["z"] = 0,
		["y"] = v75.height
	}
	local v322 = v321.x * 1 - v321.y * 0
	local v323 = v321.x * 0 + v321.y * 1
	local v324 = v321.z
	local v325 = v323 * 1 - v324 * 0
	local v326 = v323 * 0 + v324 * 1
	local v327 = math.cos(v72)
	local v328 = math.sin(v72)
	local v329 = {
		["x"] = v322 * v327 + v326 * v328,
		["y"] = v325,
		["z"] = -v322 * v328 + v326 * v327
	}
	local v330 = {
		["x"] = v74.x + v329.x,
		["y"] = v74.y + v329.y,
		["z"] = v74.z + v329.z
	}
	local v331 = v57("BeamRoot", "root", v330, {
		["x"] = 0.2,
		["y"] = 0.2,
		["z"] = 0.2
	}, "#FFFFFF", "SmoothPlastic", {
		["transparency"] = 1
	})
	local v332 = v35.beams
	local v333 = p34 and 1 or (v332.count[p33] or 3)
	local v334 = {}
	for _, v335 in v332.order do
		if v333 == 1 and v335.side ~= 0 then
			continue
		end
		local v336 = {
			["x"] = v58 + v73.x * v332.lean * v335.side,
			["y"] = v332.top,
			["z"] = v59 + v73.z * v332.lean * v335.side
		}
		local v337 = {
			["name"] = ("Beam%*"):format(v335.rarity),
			["rarity"] = v335.rarity
		}
		local v338 = v335.rarity
		local v339 = v_u_1.ui.rarity[v338]
		local v340
		if v339 then
			local v341 = v339.color
			v340 = type(v341) ~= "string" and "#FFFFFF" or v339.color
		else
			v340 = "#FFFFFF"
		end
		v337.color = v340
		v337.from = v330
		v337.to = v336
		v337.axis = v73
		v337.side = v335.side
		table.insert(v334, v337)
	end
	local v342 = (-1 / 0)
	for _, v343 in v_u_45 do
		if v343.group == "pick" or v343.group == "root" then
			continue
		end
		local v344 = (-1 / 0)
		for _, v345 in v_u_6.corners(v343) do
			local v346 = v345.y
			v344 = math.max(v344, v346)
		end
		v342 = math.max(v342, v344)
	end
	return {
		["parts"] = v_u_45,
		["beams"] = v334,
		["pick"] = v320,
		["plaque"] = v64,
		["root"] = v331,
		["body"] = v87,
		["top"] = v342,
		["yaw"] = v72,
		["look"] = v69,
		["right"] = v73
	}
end
function v_u_6.box(p347) -- name: box
	-- upvalues: (copy) v_u_6
	local v348 = (1 / 0)
	local v349 = (-1 / 0)
	local v350 = (1 / 0)
	local v351 = (-1 / 0)
	for _, v352 in v_u_6.layout(p347, "High").parts do
		if v352.group == "pick" or v352.group == "root" then
			continue
		end
		for _, v353 in v_u_6.corners(v352) do
			local v354 = v353.x
			v348 = math.min(v348, v354)
			local v355 = v353.x
			v349 = math.max(v349, v355)
			local v356 = v353.z
			v350 = math.min(v350, v356)
			local v357 = v353.z
			v351 = math.max(v351, v357)
		end
	end
	local v358 = p347.crate.top
	local v359 = {
		["at"] = {
			["x"] = (v348 + v349) / 2,
			["y"] = v358 / 2,
			["z"] = (v350 + v351) / 2
		},
		["size"] = {
			["x"] = v349 - v348,
			["y"] = v358,
			["z"] = v351 - v350
		}
	}
	return v359
end
local function v_u_363() -- name: crateWords
	-- upvalues: (copy) v_u_4
	local v360 = v_u_4.deck
	local v361
	if type(v360) == "table" then
		v361 = v360.text
	else
		v361 = nil
	end
	local v362
	if type(v361) == "table" then
		v362 = v361.crate
	else
		v362 = nil
	end
	return type(v362) ~= "table" and {} or v362
end
function v_u_6.plaque(p364) -- name: plaque
	-- upvalues: (copy) v_u_5, (copy) v_u_363, (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
	local v365 = v_u_5.crate.words
	local v366 = v_u_363()
	local v367 = v366.title
	local v368 = v365.title
	if type(v367) == "string" and v367 ~= "" then
		v368 = v367
	end
	local v369
	if p364 and v_u_2.isCards(p364) then
		v369 = p364.cards
	else
		v369 = nil
	end
	if v369 == nil or not v369.crate.forSale then
		local v370 = {
			["title"] = nil,
			["price"] = nil,
			["object"] = nil,
			["plain"] = true,
			["title"] = v368
		}
		local v371 = v366.notForSale
		local v372 = v365.notForSale
		if type(v371) == "string" and v371 ~= "" then
			v372 = v371
		end
		v370.price = v372
		v370.object = v368
		return v370
	else
		local v373 = v369.crate.robux
		local v374 = v_u_1.products
		local v375
		if v373 == v374.first.robux and v373 ~= v374.again.robux then
			v375 = v369.crates == nil and true or v369.crates == 0
		else
			v375 = false
		end
		local v376 = v_u_3.number(v373)
		local v377 = v_u_3.fill
		local v378
		if v375 then
			local v379 = v366.display
			v378 = v365.first
			if type(v379) == "string" and v379 ~= "" then
				v378 = v379
			end
		else
			v378 = v365.price
		end
		return {
			["title"] = nil,
			["price"] = nil,
			["object"] = nil,
			["plain"] = false,
			["title"] = v368,
			["price"] = v377(v378, {
				["N"] = v376
			}),
			["object"] = v_u_3.fill(v365.object, {
				["TITLE"] = v368,
				["PRICE"] = v_u_3.fill(v365.price, {
					["N"] = v376
				})
			})
		}
	end
end
function v_u_6.visible(p380, p381) -- name: visible
	-- upvalues: (copy) v_u_5, (copy) v_u_2
	if p381 == nil or p381 < v_u_5.crate.fromGames then
		return false
	else
		return v_u_2.crateOffered(p380)
	end
end
function v_u_6.bob(p382, p383, p384) -- name: bob
	-- upvalues: (copy) v_u_5
	if p384 then
		return 0
	end
	local v385 = v_u_5.crate.cards
	local v386 = v385.bob
	local v387 = 6.283185307179586 * v385.bobHz * p382 + (p383 - 1) * 2 * 3.141592653589793 / 3
	return v386 * math.sin(v387)
end
function v_u_6.sweep(p388, p389, p390, p391) -- name: sweep
	-- upvalues: (copy) v_u_5
	local v392 = v_u_5.crate.beams
	if p389 or v392.sweep[p390] ~= true then
		return {
			["lean"] = 0,
			["shine"] = 0,
			["period"] = -1,
			["fire"] = false
		}
	end
	local v393 = p388 / v392.periodS
	local v394 = math.floor(v393)
	local v395 = p388 - v394 * v392.periodS
	local v396
	if v395 < v392.shine.s then
		local v397 = 3.141592653589793 * v395 / v392.shine.s
		v396 = math.sin(v397)
	else
		v396 = 0
	end
	local v398 = {}
	local v399 = v392.sway
	local v400 = 6.283185307179586 * p388 / v392.periodS
	v398.lean = v399 * math.sin(v400)
	v398.shine = v396
	v398.period = v394
	local v401
	if p391 == nil then
		v401 = false
	else
		v401 = v394 ~= p391
	end
	v398.fire = v401
	return v398
end
return v_u_6