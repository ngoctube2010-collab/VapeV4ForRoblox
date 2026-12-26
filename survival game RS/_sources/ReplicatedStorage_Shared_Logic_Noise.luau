local v_u_1 = require("./Rng")
local v_u_139 = {
	["new"] = function(p2) -- name: new
		-- upvalues: (copy) v_u_1
		local v3 = v_u_1.new(p2)
		local v4 = table.create(256, 0)
		for v5 = 1, 256 do
			v4[v5] = v5 - 1
		end
		for v6 = 256, 2, -1 do
			local v7 = v3:int(1, v6)
			local v8 = v4[v7]
			local v9 = v4[v6]
			v4[v6] = v8
			v4[v7] = v9
		end
		local v10 = table.create(512, 0)
		for v11 = 1, 512 do
			v10[v11] = v4[(v11 - 1) % 256 + 1]
		end
		return {
			["seed"] = p2,
			["perm"] = v10
		}
	end,
	["noise2"] = function(p12, p13, p14) -- name: noise2
		local v15 = p12.perm
		local v16 = math.floor(p13)
		local v17 = math.floor(p14)
		local v18 = v16 % 256
		local v19 = v17 % 256
		local v20 = p13 - v16
		local v21 = p14 - v17
		local v22 = v20 * v20 * v20 * (v20 * (v20 * 6 - 15) + 10)
		local v23 = v21 * v21 * v21 * (v21 * (v21 * 6 - 15) + 10)
		local v24 = v15[v18 + 1]
		local v25 = v15[v18 + 2]
		local v26 = v15[v24 + v19 + 1]
		local v27 = v15[v24 + v19 + 2]
		local v28 = v15[v25 + v19 + 1]
		local v29 = v15[v25 + v19 + 2]
		local v30 = v26 % 8
		local v31
		if v30 == 0 then
			v31 = v20 + v21
		elseif v30 == 1 then
			v31 = -v20 + v21
		elseif v30 == 2 then
			v31 = v20 - v21
		elseif v30 == 3 then
			v31 = -v20 - v21
		elseif v30 == 4 then
			v31 = v20
		elseif v30 == 5 then
			v31 = -v20
		elseif v30 == 6 then
			v31 = v21
		else
			v31 = -v21
		end
		local v32 = v20 - 1
		local v33 = v28 % 8
		if v33 == 0 then
			v32 = v32 + v21
		elseif v33 == 1 then
			v32 = -v32 + v21
		elseif v33 == 2 then
			v32 = v32 - v21
		elseif v33 == 3 then
			v32 = -v32 - v21
		elseif v33 ~= 4 then
			if v33 == 5 then
				v32 = -v32
			elseif v33 == 6 then
				v32 = v21
			else
				v32 = -v21
			end
		end
		local v34 = v31 + v22 * (v32 - v31)
		local v35 = v21 - 1
		local v36 = v27 % 8
		if v36 == 0 then
			v35 = v20 + v35
		elseif v36 == 1 then
			v35 = -v20 + v35
		elseif v36 == 2 then
			v35 = v20 - v35
		elseif v36 == 3 then
			v35 = -v20 - v35
		elseif v36 == 4 then
			v35 = v20
		elseif v36 == 5 then
			v35 = -v20
		elseif v36 ~= 6 then
			v35 = -v35
		end
		local v37 = v20 - 1
		local v38 = v21 - 1
		local v39 = v29 % 8
		if v39 == 0 then
			v38 = v37 + v38
		elseif v39 == 1 then
			v38 = -v37 + v38
		elseif v39 == 2 then
			v38 = v37 - v38
		elseif v39 == 3 then
			v38 = -v37 - v38
		elseif v39 == 4 then
			v38 = v37
		elseif v39 == 5 then
			v38 = -v37
		elseif v39 ~= 6 then
			v38 = -v38
		end
		return v34 + v23 * (v35 + v22 * (v38 - v35) - v34)
	end,
	["noise3"] = function(p40, p41, p42, p43) -- name: noise3
		local v44 = p40.perm
		local v45 = math.floor(p41)
		local v46 = math.floor(p42)
		local v47 = math.floor(p43)
		local v48 = v45 % 256
		local v49 = v46 % 256
		local v50 = v47 % 256
		local v51 = p41 - v45
		local v52 = p42 - v46
		local v53 = p43 - v47
		local v54 = v51 * v51 * v51 * (v51 * (v51 * 6 - 15) + 10)
		local v55 = v52 * v52 * v52 * (v52 * (v52 * 6 - 15) + 10)
		local v56 = v53 * v53 * v53 * (v53 * (v53 * 6 - 15) + 10)
		local v57 = v44[v48 + 1] + v49
		local v58 = v44[v57 + 1] + v50
		local v59 = v44[v57 + 2] + v50
		local v60 = v44[v48 + 2] + v49
		local v61 = v44[v60 + 1] + v50
		local v62 = v44[v60 + 2] + v50
		local v63 = v44[v58 + 1] % 16
		local v64
		if v63 < 8 then
			v64 = v51
		else
			v64 = v52
		end
		local v65
		if v63 < 4 then
			v65 = v52
		elseif v63 == 12 or v63 == 14 then
			v65 = v51
		else
			v65 = v53
		end
		if v63 % 2 ~= 0 then
			v64 = -v64
		end
		if v63 % 4 >= 2 then
			v65 = -v65
		end
		local v66 = v64 + v65
		local v67 = v44[v61 + 1]
		local v68 = v51 - 1
		local v69 = v67 % 16
		local v70
		if v69 < 8 then
			v70 = v68
		else
			v70 = v52
		end
		if v69 < 4 then
			v68 = v52
		elseif v69 ~= 12 and v69 ~= 14 then
			v68 = v53
		end
		if v69 % 2 ~= 0 then
			v70 = -v70
		end
		if v69 % 4 >= 2 then
			v68 = -v68
		end
		local v71 = v66 + v54 * (v70 + v68 - v66)
		local v72 = v44[v59 + 1]
		local v73 = v52 - 1
		local v74 = v72 % 16
		local v75
		if v74 < 8 then
			v75 = v51
		else
			v75 = v73
		end
		if v74 >= 4 then
			if v74 == 12 or v74 == 14 then
				v73 = v51
			else
				v73 = v53
			end
		end
		if v74 % 2 ~= 0 then
			v75 = -v75
		end
		if v74 % 4 >= 2 then
			v73 = -v73
		end
		local v76 = v75 + v73
		local v77 = v44[v62 + 1]
		local v78 = v51 - 1
		local v79 = v52 - 1
		local v80 = v77 % 16
		local v81
		if v80 < 8 then
			v81 = v78
		else
			v81 = v79
		end
		if v80 < 4 then
			v78 = v79
		elseif v80 ~= 12 and v80 ~= 14 then
			v78 = v53
		end
		if v80 % 2 ~= 0 then
			v81 = -v81
		end
		if v80 % 4 >= 2 then
			v78 = -v78
		end
		local v82 = v71 + v55 * (v76 + v54 * (v81 + v78 - v76) - v71)
		local v83 = v44[v58 + 2]
		local v84 = v53 - 1
		local v85 = v83 % 16
		local v86
		if v85 < 8 then
			v86 = v51
		else
			v86 = v52
		end
		if v85 < 4 then
			v84 = v52
		elseif v85 == 12 or v85 == 14 then
			v84 = v51
		end
		if v85 % 2 ~= 0 then
			v86 = -v86
		end
		if v85 % 4 >= 2 then
			v84 = -v84
		end
		local v87 = v86 + v84
		local v88 = v44[v61 + 2]
		local v89 = v51 - 1
		local v90 = v53 - 1
		local v91 = v88 % 16
		local v92
		if v91 < 8 then
			v92 = v89
		else
			v92 = v52
		end
		if v91 < 4 then
			v89 = v52
		elseif v91 ~= 12 and v91 ~= 14 then
			v89 = v90
		end
		if v91 % 2 ~= 0 then
			v92 = -v92
		end
		if v91 % 4 >= 2 then
			v89 = -v89
		end
		local v93 = v87 + v54 * (v92 + v89 - v87)
		local v94 = v44[v59 + 2]
		local v95 = v52 - 1
		local v96 = v53 - 1
		local v97 = v94 % 16
		local v98
		if v97 < 8 then
			v98 = v51
		else
			v98 = v95
		end
		if v97 < 4 then
			v96 = v95
		elseif v97 == 12 or v97 == 14 then
			v96 = v51
		end
		if v97 % 2 ~= 0 then
			v98 = -v98
		end
		if v97 % 4 >= 2 then
			v96 = -v96
		end
		local v99 = v98 + v96
		local v100 = v44[v62 + 2]
		local v101 = v51 - 1
		local v102 = v52 - 1
		local v103 = v53 - 1
		local v104 = v100 % 16
		local v105
		if v104 < 8 then
			v105 = v101
		else
			v105 = v102
		end
		if v104 < 4 then
			v101 = v102
		elseif v104 ~= 12 and v104 ~= 14 then
			v101 = v103
		end
		if v104 % 2 ~= 0 then
			v105 = -v105
		end
		if v104 % 4 >= 2 then
			v101 = -v101
		end
		return v82 + v56 * (v93 + v55 * (v99 + v54 * (v105 + v101 - v99) - v93) - v82)
	end,
	["fbm2"] = function(p106, p107, p108, p109, p110) -- name: fbm2
		-- upvalues: (copy) v_u_139
		local v111 = 0
		local v112 = 1
		local v113 = 1
		local v114 = 0
		for v115 = 0, p109 - 1 do
			v114 = v114 + v113 * v_u_139.noise2(p106, p107 * v112 + v115 * 37.719, p108 * v112 + v115 * -51.383)
			v111 = v111 + v113
			v113 = v113 * p110
			v112 = v112 * 2
		end
		return v114 / v111
	end,
	["fbm3"] = function(p116, p117, p118, p119, p120, p121) -- name: fbm3
		-- upvalues: (copy) v_u_139
		local v122 = 0
		local v123 = 0
		local v124 = 1
		local v125 = 1
		for v126 = 0, p120 - 1 do
			v122 = v122 + v125 * v_u_139.noise3(p116, p117 * v124 + v126 * 37.719, p118 * v124 + v126 * -51.383, p119 * v124 + v126 * 23.071)
			v123 = v123 + v125
			v125 = v125 * p121
			v124 = v124 * 2
		end
		return v122 / v123
	end,
	["ridged2"] = function(p127, p128, p129, p130, p131) -- name: ridged2
		-- upvalues: (copy) v_u_139
		local v132 = 0
		local v133 = 1
		local v134 = 1
		local v135 = 0
		for v136 = 0, p130 - 1 do
			local v137 = v_u_139.noise2(p127, p128 * v133 + v136 * 37.719, p129 * v133 + v136 * -51.383)
			local v138 = 1 - math.abs(v137)
			v135 = v135 + v134 * v138 * v138
			v132 = v132 + v134
			v134 = v134 * p131
			v133 = v133 * 2
		end
		return v135 / v132
	end
}
return v_u_139