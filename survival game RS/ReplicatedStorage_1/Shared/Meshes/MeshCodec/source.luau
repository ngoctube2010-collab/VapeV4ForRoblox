local v_u_1 = {
	["DIGITS"] = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/",
	["QUANTA"] = 4095
}
local v_u_2 = {}
for v3 = 1, #v_u_1.DIGITS do
	local v4 = v_u_1.DIGITS
	v_u_2[string.byte(v4, v3)] = v3 - 1
end
function v_u_1.decode(p5, p6, p7, p8, p9, p10) -- name: decode
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v11 = p6 * 6 + p7 * 7
	local v12 = #p5 == v11
	local v13 = ("mesh string is %* digits, expected %*"):format(#p5, v11)
	assert(v12, v13)
	local v14 = buffer.fromstring(p5)
	local v15 = 0
	local v16 = p6 * 3
	local v17 = table.create(v16)
	local v18 = v_u_1.QUANTA
	local v19 = v15
	for v20 = 0, p6 - 1 do
		for v21 = 1, 3 do
			local v22 = v20 * 3 + v21
			local v23 = p8[v21]
			local v24 = v_u_2[buffer.readu8(v14, v19)]
			local v25 = ("bad mesh digit at %*"):format(v19 + 1)
			assert(v24, v25)
			v15 = v19 + 1
			local v26 = v24 * 64
			local v27 = v15
			local v28 = v_u_2[buffer.readu8(v14, v27)]
			local v29 = ("bad mesh digit at %*"):format(v15 + 1)
			assert(v28, v29)
			v15 = v15 + 1
			v17[v22] = v23 + (v26 + v28) / v18 * (p9[v21] - p8[v21])
			v19 = v15
		end
	end
	local v30 = p7 * 3
	local v31 = table.create(v30)
	local v32 = table.create(p7)
	for v33 = 0, p7 - 1 do
		for v34 = 1, 3 do
			local v35 = v_u_2[buffer.readu8(v14, v19)]
			local v36 = ("bad mesh digit at %*"):format(v19 + 1)
			assert(v35, v36)
			v15 = v19 + 1
			local v37 = v35 * 64
			local v38 = v15
			local v39 = v_u_2[buffer.readu8(v14, v38)]
			local v40 = ("bad mesh digit at %*"):format(v15 + 1)
			assert(v39, v40)
			v15 = v15 + 1
			local v41 = v37 + v39
			local v42 = v41 < p6
			local v43 = ("triangle %* refers to vertex %* of %*"):format(v33 + 1, v41 + 1, p6)
			assert(v42, v43)
			v31[v33 * 3 + v34] = v41 + 1
			v19 = v15
		end
		local v44 = v_u_2[buffer.readu8(v14, v19)]
		local v45 = ("bad mesh digit at %*"):format(v19 + 1)
		assert(v44, v45)
		v15 = v19 + 1
		local v46 = v44 + 1
		local v47 = p10 == nil and true or v46 <= p10
		local v48 = ("triangle %* uses colour %*"):format(v33 + 1, v46)
		assert(v47, v48)
		v32[v33 + 1] = v46
		v19 = v15
	end
	return {
		["positions"] = v17,
		["triangles"] = v31,
		["colors"] = v32
	}
end
function v_u_1.encode(p49, p50, p51) -- name: encode
	-- upvalues: (copy) v_u_1
	local v52 = v_u_1.DIGITS
	local v53 = v_u_1.QUANTA
	local v54 = #p49.positions * 2 + #p49.colors * 7
	local v55 = table.create(v54)
	local v56 = p49.positions
	for v57 = 0, #v56 // 3 - 1 do
		for v58 = 1, 3 do
			local v59 = p51[v58] - p50[v58]
			local v60 = (v59 <= 0 and 0 or (v56[v57 * 3 + v58] - p50[v58]) / v59) * v53 + 0.5
			local v61 = math.floor(v60)
			local v62 = math.clamp(v61, 0, v53)
			local v63
			if v62 >= 0 then
				v63 = v62 <= v53
			else
				v63 = false
			end
			local v64 = ("value %* is out of 12 bits"):format(v62)
			assert(v63, v64)
			local v65 = v62 // 64
			local v66 = v65 + 1
			local v67 = v65 + 1
			local v68 = string.sub(v52, v66, v67)
			table.insert(v55, v68)
			local v69 = v62 % 64
			local v70 = v69 + 1
			local v71 = v69 + 1
			local v72 = string.sub(v52, v70, v71)
			table.insert(v55, v72)
		end
	end
	local v73 = p49.triangles
	for v74 = 0, #p49.colors - 1 do
		local v75 = v73[v74 * 3 + 1] - 1
		local v76
		if v75 >= 0 then
			v76 = v75 <= v53
		else
			v76 = false
		end
		local v77 = ("value %* is out of 12 bits"):format(v75)
		assert(v76, v77)
		local v78 = v75 // 64
		local v79 = v78 + 1
		local v80 = v78 + 1
		local v81 = string.sub(v52, v79, v80)
		table.insert(v55, v81)
		local v82 = v75 % 64
		local v83 = v82 + 1
		local v84 = v82 + 1
		local v85 = string.sub(v52, v83, v84)
		table.insert(v55, v85)
		local v86 = v73[v74 * 3 + 2] - 1
		local v87
		if v86 >= 0 then
			v87 = v86 <= v53
		else
			v87 = false
		end
		local v88 = ("value %* is out of 12 bits"):format(v86)
		assert(v87, v88)
		local v89 = v86 // 64
		local v90 = v89 + 1
		local v91 = v89 + 1
		local v92 = string.sub(v52, v90, v91)
		table.insert(v55, v92)
		local v93 = v86 % 64
		local v94 = v93 + 1
		local v95 = v93 + 1
		local v96 = string.sub(v52, v94, v95)
		table.insert(v55, v96)
		local v97 = v73[v74 * 3 + 3] - 1
		local v98
		if v97 >= 0 then
			v98 = v97 <= v53
		else
			v98 = false
		end
		local v99 = ("value %* is out of 12 bits"):format(v97)
		assert(v98, v99)
		local v100 = v97 // 64
		local v101 = v100 + 1
		local v102 = v100 + 1
		local v103 = string.sub(v52, v101, v102)
		table.insert(v55, v103)
		local v104 = v97 % 64
		local v105 = v104 + 1
		local v106 = v104 + 1
		local v107 = string.sub(v52, v105, v106)
		table.insert(v55, v107)
		local v108 = p49.colors[v74 + 1] - 1
		local v109
		if v108 >= 0 then
			v109 = v108 < 64
		else
			v109 = false
		end
		local v110 = ("colour %* is out of one digit"):format(v108 + 1)
		assert(v109, v110)
		local v111 = v108 + 1
		local v112 = v108 + 1
		local v113 = string.sub(v52, v111, v112)
		table.insert(v55, v113)
	end
	return table.concat(v55)
end
function v_u_1.bounds(p114) -- name: bounds
	local v115 = p114.positions
	local v116 = (1 / 0)
	local v117 = (1 / 0)
	local v118 = (1 / 0)
	local v119 = (-1 / 0)
	local v120 = (-1 / 0)
	local v121 = (-1 / 0)
	for v122 = 1, #v115, 3 do
		local v123 = v115[v122]
		local v124 = v115[v122 + 1]
		local v125 = v115[v122 + 2]
		v116 = math.min(v116, v123)
		v117 = math.min(v117, v124)
		v118 = math.min(v118, v125)
		v119 = math.max(v119, v123)
		v120 = math.max(v120, v124)
		v121 = math.max(v121, v125)
	end
	return v116, v117, v118, v119, v120, v121
end
function v_u_1.normal(p126, p127) -- name: normal
	local v128 = p126.positions
	local v129 = p126.triangles
	local v130 = (v129[p127 * 3 - 2] - 1) * 3
	local v131 = (v129[p127 * 3 - 1] - 1) * 3
	local v132 = (v129[p127 * 3] - 1) * 3
	local v133 = v128[v131 + 1] - v128[v130 + 1]
	local v134 = v128[v131 + 2] - v128[v130 + 2]
	local v135 = v128[v131 + 3] - v128[v130 + 3]
	local v136 = v128[v132 + 1] - v128[v130 + 1]
	local v137 = v128[v132 + 2] - v128[v130 + 2]
	local v138 = v128[v132 + 3] - v128[v130 + 3]
	local v139 = v134 * v138 - v135 * v137
	local v140 = v135 * v136 - v133 * v138
	local v141 = v133 * v137 - v134 * v136
	local v142 = v139 * v139 + v140 * v140 + v141 * v141
	local v143 = math.sqrt(v142)
	if v143 < 1e-12 then
		return 0, 1, 0, 0
	else
		return v139 / v143, v140 / v143, v141 / v143, v143 / 2
	end
end
function v_u_1.colorAreas(p144) -- name: colorAreas
	-- upvalues: (copy) v_u_1
	local v145 = {}
	for v146 = 1, #p144.colors do
		local _, _, _, v147 = v_u_1.normal(p144, v146)
		local v148 = p144.colors[v146]
		v145[v148] = (v145[v148] or 0) + v147
	end
	return v145
end
return v_u_1