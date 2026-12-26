local v_u_1 = {
	["lid"] = true
}
local function v68(p2) -- name: wooden
	-- upvalues: (copy) v_u_1
	local v3 = p2.scale
	local v4 = v3 * 4.2
	local v5 = v3 * 1.9
	local v6 = v3 * 2.8
	local v7 = v3 * 0.6
	local v8 = v3 * 0.3
	local v9 = v3 * 1.4
	local v10 = p2.rope and {} or {
		["material"] = "Metal"
	}
	local v11 = p2.rope and {
		["lid"] = true
	} or {
		["lid"] = true,
		["material"] = "Metal"
	}
	local v12
	if p2.rope then
		v12 = v3 * 0.2
	else
		v12 = v3 * 0.28
	end
	local v13
	if p2.rope then
		v13 = v3 * 0.22
	else
		v13 = v3 * 0.3
	end
	local v14 = {}
	local v15 = {
		["size"] = { v4, v5, v6 },
		["at"] = { 0, v5 / 2, 0 },
		["color"] = p2.wood
	}
	local v16 = {
		["size"] = { v4 + 0.2, v3 * 0.25, v6 + 0.2 },
		["at"] = { 0, v3 * 0.125, 0 },
		["color"] = p2.dark
	}
	local v17 = {
		["size"] = { v12, v5 + 0.05, v6 + 0.1 },
		["at"] = { -v9, (v5 + 0.05) / 2, 0 },
		["color"] = p2.strap
	}
	if v10 then
		for v18, v19 in v10 do
			v17[v18] = v19
		end
	end
	local v20 = {
		["size"] = { v12, v5 + 0.05, v6 + 0.1 },
		["at"] = { v9, (v5 + 0.05) / 2, 0 },
		["color"] = p2.strap
	}
	if v10 then
		for v21, v22 in v10 do
			v20[v21] = v22
		end
	end
	local v23 = {
		["size"] = { v4 - 0.3, v3 * 0.1, 0.06 },
		["at"] = { 0, v5 * 0.62, -v6 / 2 - 0.01 },
		["color"] = p2.dark
	}
	local v24 = {
		["neon"] = true,
		["glow"] = true
	}
	local v25 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#FFD58A",
		["size"] = { v4 - 0.5, 0.06, v6 - 0.5 },
		["at"] = { 0, v5 - 0.05, 0 }
	}
	if v24 then
		for v26, v27 in v24 do
			v25[v26] = v27
		end
	end
	local v28 = v_u_1
	local v29 = {
		["size"] = { v4 + 0.05, v7, v6 + 0.05 },
		["at"] = { 0, v5 + v7 / 2, 0 },
		["color"] = p2.wood
	}
	if v28 then
		for v30, v31 in v28 do
			v29[v30] = v31
		end
	end
	local v32 = v_u_1
	local v33 = {
		["size"] = { v4 - 0.25, v8, v6 - 0.5 },
		["at"] = { 0, v5 + v7 + v8 / 2, 0 },
		["color"] = p2.light
	}
	if v32 then
		for v34, v35 in v32 do
			v33[v34] = v35
		end
	end
	local v36 = {
		["size"] = { v13, v7 + v8 + 0.04, v6 + 0.15 },
		["at"] = { -v9, v5 + (v7 + v8 + 0.04) / 2, 0 },
		["color"] = p2.strap
	}
	if v11 then
		for v37, v38 in v11 do
			v36[v37] = v38
		end
	end
	local v39 = {
		["size"] = { v13, v7 + v8 + 0.04, v6 + 0.15 },
		["at"] = { v9, v5 + (v7 + v8 + 0.04) / 2, 0 },
		["color"] = p2.strap
	}
	if v11 then
		for v40, v41 in v11 do
			v39[v40] = v41
		end
	end
	__set_list(v14, 1, {v15, v16, v17, v20, v23, v25, v29, v33, v36, v39})
	if p2.rope then
		local v42 = v_u_1
		local v43 = {
			["size"] = { v3 * 0.12, v3 * 0.42, 0.08 },
			["at"] = { 0, v5 + 0.02, -v6 / 2 - 0.065 },
			["color"] = p2.strap
		}
		if v42 then
			for v44, v45 in v42 do
				v43[v44] = v45
			end
		end
		table.insert(v14, v43)
		local v46 = v_u_1
		local v47 = {
			["size"] = { v3 * 0.46, v3 * 0.13, 0.16 },
			["at"] = { 0, v5 - v3 * 0.16, -v6 / 2 - 0.08 },
			["color"] = p2.latch
		}
		if v46 then
			for v48, v49 in v46 do
				v47[v48] = v49
			end
		end
		table.insert(v14, v47)
	else
		local v50 = {
			["lid"] = true,
			["material"] = "Metal"
		}
		local v51 = {
			["size"] = { v3 * 0.5, v3 * 0.62, 0.16 },
			["at"] = { 0, v5 + 0.02, -v6 / 2 - 0.08 },
			["color"] = p2.latch
		}
		if v50 then
			for v52, v53 in v50 do
				v51[v52] = v53
			end
		end
		table.insert(v14, v51)
	end
	local v54 = p2.brass
	if v54 then
		local v55 = {
			["lid"] = true,
			["material"] = "Metal"
		}
		local v56 = {
			["size"] = { v4 + 0.09, v3 * 0.12, v6 + 0.09 },
			["at"] = { 0, v5 + v3 * 0.08, 0 },
			["color"] = v54
		}
		if v55 then
			for v57, v58 in v55 do
				v56[v57] = v58
			end
		end
		table.insert(v14, v56)
		local v59 = v3 * 0.36
		local v60 = v5 + v7 + 0.025 - v3 * 0.15
		for _, v61 in {
			{ -1, -1 },
			{ 1, -1 },
			{ -1, 1 },
			{ 1, 1 }
		} do
			local v62 = v61[1] * ((v4 + 0.05) / 2 + 0.025 - v59 / 2)
			local v63 = v61[2] * ((v6 + 0.05) / 2 + 0.025 - v59 / 2)
			local v64 = {
				["lid"] = true,
				["material"] = "Metal"
			}
			local v65 = {
				["size"] = { v59, v3 * 0.3, v59 },
				["at"] = { v62, v60, v63 },
				["color"] = v54
			}
			if v64 then
				for v66, v67 in v64 do
					v65[v66] = v67
				end
			end
			table.insert(v14, v65)
		end
	end
	return {
		["size"] = nil,
		["hinge"] = nil,
		["lidAngle"] = 105,
		["glowColor"] = "#FFD58A",
		["prims"] = nil,
		["size"] = { v4, v5, v6 },
		["hinge"] = { 0, v5, v6 / 2 },
		["prims"] = v14
	}
end
local function v115(p69, p70) -- name: crate
	-- upvalues: (copy) v_u_1
	local v71 = p69 * 4.8
	local v72 = p69 * 2.2
	local v73 = p69 * 3.2
	local v74 = p69 * 0.7
	local v75 = {}
	local v76 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#ECEBE6",
		["size"] = { v71, v72, v73 },
		["at"] = { 0, v72 / 2, 0 }
	}
	local v77 = {
		["material"] = "Metal"
	}
	local v78 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#3B3F44",
		["size"] = { v71 + 0.3, p69 * 0.32, v73 + 0.3 },
		["at"] = { 0, p69 * 0.16, 0 }
	}
	if v77 then
		for v79, v80 in v77 do
			v78[v79] = v80
		end
	end
	local v81 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#D2D0C8",
		["size"] = { v71 * 0.7, v72 * 0.5, 0.08 },
		["at"] = { 0, v72 * 0.5, -v73 / 2 - 0.02 }
	}
	local v82 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#D2D0C8",
		["size"] = { v71 * 0.7, v72 * 0.5, 0.08 },
		["at"] = { 0, v72 * 0.5, v73 / 2 + 0.02 }
	}
	local v83 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#E5322D",
		["size"] = { p69 * 0.5, p69 * 0.5, 0.06 },
		["at"] = { 0, v72 * 0.5, -v73 / 2 - 0.07 }
	}
	local v84 = {
		["neon"] = true
	}
	local v85 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#E5322D",
		["size"] = { v71 + 0.04, 0.08, v73 + 0.04 },
		["at"] = { 0, v72 - 0.02, 0 }
	}
	if v84 then
		for v86, v87 in v84 do
			v85[v86] = v87
		end
	end
	local v88 = {
		["neon"] = true,
		["glow"] = true
	}
	local v89 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#BFEFFF",
		["size"] = { v71 - 0.5, 0.06, v73 - 0.5 },
		["at"] = { 0, v72 - 0.06, 0 }
	}
	if v88 then
		for v90, v91 in v88 do
			v89[v90] = v91
		end
	end
	local v92 = v_u_1
	local v93 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#ECEBE6",
		["size"] = { v71 + 0.08, v74, v73 + 0.08 },
		["at"] = { 0, v72 + v74 / 2, 0 }
	}
	if v92 then
		for v94, v95 in v92 do
			v93[v94] = v95
		end
	end
	local v96 = {
		["lid"] = true,
		["material"] = "Metal"
	}
	local v97 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#3B3F44",
		["size"] = { v71 * 0.82, p69 * 0.14, p69 * 0.5 },
		["at"] = { 0, v72 + v74 + p69 * 0.07, 0 }
	}
	if v96 then
		for v98, v99 in v96 do
			v97[v98] = v99
		end
	end
	local v100 = v_u_1
	local v101 = {
		["size"] = { v71 * 0.5, 0.12, 0.1 },
		["at"] = { 0, v72 + v74 * 0.5, -v73 / 2 - 0.06 },
		["color"] = p70
	}
	if v100 then
		for v102, v103 in v100 do
			v101[v102] = v103
		end
	end
	__set_list(v75, 1, {v76, v78, v81, v82, v83, v85, v89, v93, v97, v101})
	for _, v104 in {
		{ -1, -1 },
		{ 1, -1 },
		{ -1, 1 },
		{ 1, 1 }
	} do
		local v105 = { v104[1] * (v71 / 2), (v72 - 0.01) / 2, v104[2] * (v73 / 2) }
		local v106 = {
			["material"] = "Metal"
		}
		local v107 = {
			["size"] = nil,
			["at"] = nil,
			["color"] = "#3B3F44",
			["size"] = { p69 * 0.34, v72 + 0.01, p69 * 0.34 },
			["at"] = v105
		}
		if v106 then
			for v108, v109 in v106 do
				v107[v108] = v109
			end
		end
		table.insert(v75, v107)
		local v110 = { v104[1] * (v71 / 2), v72 + (v74 + 0.02) / 2, v104[2] * (v73 / 2) }
		local v111 = {
			["lid"] = true,
			["material"] = "Metal"
		}
		local v112 = {
			["size"] = nil,
			["at"] = nil,
			["color"] = "#3B3F44",
			["size"] = { p69 * 0.36, v74 + 0.02, p69 * 0.36 },
			["at"] = v110
		}
		if v111 then
			for v113, v114 in v111 do
				v112[v113] = v114
			end
		end
		table.insert(v75, v112)
	end
	return {
		["size"] = nil,
		["hinge"] = nil,
		["lidAngle"] = 98,
		["glowColor"] = "#BFEFFF",
		["prims"] = nil,
		["size"] = { v71, v72, v73 },
		["hinge"] = { 0, v72, v73 / 2 },
		["prims"] = v75
	}
end
local v116 = {}
local v117 = v68({
	["scale"] = 1,
	["wood"] = "#B98A55",
	["light"] = "#C99C68",
	["dark"] = "#8A6440",
	["strap"] = "#857456",
	["latch"] = "#5A3D24",
	["rope"] = true
})
v117.model = "ChestStandard"
v116.standard = v117
local v118 = v68({
	["scale"] = 1.14,
	["wood"] = "#7A4E2D",
	["light"] = "#946139",
	["dark"] = "#5E3B22",
	["strap"] = "#3B3F44",
	["latch"] = "#C9A23A",
	["brass"] = "#C9A23A"
})
v118.model = "ChestLandmark"
v116.landmark = v118
local v167 = (function() -- name: cache
	-- upvalues: (copy) v_u_1
	local v119 = {}
	local v120 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#4E3420",
		["size"] = { 4.6, 2.1, 3 },
		["at"] = { 0, 1.05, 0 }
	}
	local v121 = {
		["material"] = "Metal"
	}
	local v122 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#2E3236",
		["size"] = { 4.84, 0.3, 3.24 },
		["at"] = { 0, 0.15, 0 }
	}
	if v121 then
		for v123, v124 in v121 do
			v122[v123] = v124
		end
	end
	local v125 = {
		["material"] = "Metal"
	}
	local v126 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#2E3236",
		["size"] = { 4.68, 0.22, 3.08 },
		["at"] = { 0, 1.9000000000000001, 0 }
	}
	if v125 then
		for v127, v128 in v125 do
			v126[v127] = v128
		end
	end
	local v129 = {
		["neon"] = true,
		["glow"] = true
	}
	local v130 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#FFE3A0",
		["size"] = { 4.1, 0.06, 2.5 },
		["at"] = { 0, 2.0500000000000003, 0 }
	}
	if v129 then
		for v131, v132 in v129 do
			v130[v131] = v132
		end
	end
	local v133 = v_u_1
	local v134 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#4E3420",
		["size"] = { 4.68, 0.72, 3.08 },
		["at"] = { 0, 2.46, 0 }
	}
	if v133 then
		for v135, v136 in v133 do
			v134[v135] = v136
		end
	end
	local v137 = v_u_1
	local v138 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#5E4128",
		["size"] = { 4.3, 0.32, 2.4 },
		["at"] = { 0, 2.98, 0 }
	}
	if v137 then
		for v139, v140 in v137 do
			v138[v139] = v140
		end
	end
	local v141 = {
		["lid"] = true,
		["material"] = "Metal"
	}
	local v142 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#2E3236",
		["size"] = { 4.739999999999999, 0.18, 3.14 },
		["at"] = { 0, 2.24, 0 }
	}
	if v141 then
		for v143, v144 in v141 do
			v142[v143] = v144
		end
	end
	local v145 = {
		["lid"] = true,
		["material"] = "Metal"
	}
	local v146 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#D6A936",
		["size"] = { 0.72, 0.84, 0.2 },
		["at"] = { 0, 2.18, -1.62 }
	}
	if v145 then
		for v147, v148 in v145 do
			v146[v147] = v148
		end
	end
	local v149 = {
		["lid"] = true
	}
	local v150 = {
		["size"] = nil,
		["at"] = nil,
		["color"] = "#17181A",
		["size"] = { 0.24, 0.24, 0.08 },
		["at"] = { 0, 2.08, -1.76 }
	}
	if v149 then
		for v151, v152 in v149 do
			v150[v151] = v152
		end
	end
	__set_list(v119, 1, {v120, v122, v126, v130, v134, v138, v142, v146, v150})
	for _, v153 in { -1.55, 0, 1.55 } do
		local v154 = {
			["material"] = "Metal"
		}
		local v155 = {
			["size"] = nil,
			["at"] = nil,
			["color"] = "#2E3236",
			["size"] = { 0.34, 2.14, 3.12 },
			["at"] = { v153, 1.07, 0 }
		}
		if v154 then
			for v156, v157 in v154 do
				v155[v156] = v157
			end
		end
		table.insert(v119, v155)
		local v158 = {
			["lid"] = true,
			["material"] = "Metal"
		}
		local v159 = {
			["size"] = nil,
			["at"] = nil,
			["color"] = "#2E3236",
			["size"] = { 0.36, 1.08, 3.18 },
			["at"] = { v153, 2.64, 0 }
		}
		if v158 then
			for v160, v161 in v158 do
				v159[v160] = v161
			end
		end
		table.insert(v119, v159)
	end
	for _, v162 in {
		{ -1, -1 },
		{ 1, -1 },
		{ -1, 1 },
		{ 1, 1 }
	} do
		local v163 = {
			["material"] = "Metal"
		}
		local v164 = {
			["size"] = nil,
			["at"] = nil,
			["color"] = "#2E3236",
			["size"] = { 0.3, 2.12, 0.3 },
			["at"] = { v162[1] * 2.3, 1.05, v162[2] * 1.5 }
		}
		if v163 then
			for v165, v166 in v163 do
				v164[v165] = v166
			end
		end
		table.insert(v119, v164)
	end
	return {
		["size"] = nil,
		["hinge"] = nil,
		["lidAngle"] = 100,
		["glowColor"] = "#FFE3A0",
		["prims"] = nil,
		["size"] = { 4.6, 2.1, 3 },
		["hinge"] = { 0, 2.1, 1.5 },
		["prims"] = v119
	}
end)()
v167.model = "ChestCache"
v116.cache = v167
v116.cornucopia = v115(1, "#3B3F44")
local v168 = v115(1.18, "#FFB000")
v168.model = "ChestVault"
v116.vault = v168
local v169 = v115(1.3, "#A86BE0")
v169.model = "ChestSupply"
v116.supply = v169
return v116