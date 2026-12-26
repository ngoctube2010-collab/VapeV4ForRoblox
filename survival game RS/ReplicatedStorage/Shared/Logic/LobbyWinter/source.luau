local v_u_1 = require("./Rng")
return {
	["cap"] = function(p2, p3, p4, p5) -- name: cap
		local v6 = -1
		local v7 = p2[7]
		local v8 = math.abs(v7)
		local v9
		if v6 < v8 then
			v9 = 1
		else
			v8 = v6
			v9 = 2
		end
		local v10 = p2[8]
		local v11 = math.abs(v10)
		if v8 < v11 then
			v9 = 2
		else
			v11 = v8
		end
		local v12 = p2[9]
		local v13 = math.abs(v12)
		if v11 < v13 then
			v9 = 3
		else
			v13 = v11
		end
		if v13 < p5.level then
			return nil
		end
		if p4 == "Cylinder" and v9 ~= 1 then
			return nil
		end
		if p4 ~= "Block" and p4 ~= "Cylinder" then
			return nil
		end
		local v14 = p2[v9 + 6] >= 0 and 1 or -1
		local v15 = {}
		if v9 ~= 1 then
			table.insert(v15, 1)
		end
		if v9 ~= 2 then
			table.insert(v15, 2)
		end
		if v9 ~= 3 then
			table.insert(v15, 3)
		end
		local v16 = v15[1]
		local v17
		if v16 == 1 then
			v17 = p3.x
		elseif v16 == 2 then
			v17 = p3.y
		else
			v17 = p3.z
		end
		local v18 = v15[2]
		local v19
		if v18 == 1 then
			v19 = p3.x
		elseif v18 == 2 then
			v19 = p3.y
		else
			v19 = p3.z
		end
		local v20 = math.max(v17, v19)
		local v21 = math.min(v17, v19)
		local v22
		if p4 == "Cylinder" then
			v22 = 3.141592653589793 * (v21 / 2) ^ 2
		else
			v22 = v17 * v19
		end
		if v21 < p5.minFace or v22 < p5.minArea then
			return nil
		end
		local v23 = {
			["x"] = p2[v9 + 3],
			["y"] = p2[v9 + 6],
			["z"] = p2[v9 + 9]
		}
		local v24
		if v9 == 1 then
			v24 = p3.x
		elseif v9 == 2 then
			v24 = p3.y
		else
			v24 = p3.z
		end
		local v25 = v24 / 2
		local v26 = {
			["x"] = p2[1] + v23.x * v14 * v25,
			["y"] = p2[2] + v23.y * v14 * v25,
			["z"] = p2[3] + v23.z * v14 * v25
		}
		local v27 = v26.y
		if v27 < p5.minTop then
			return nil
		end
		local v28 = v21 * p5.thick.share
		local v29 = p5.thick.min
		local v30 = p5.thick.max
		local v31 = math.clamp(v28, v29, v30)
		local v32 = v14 * (v25 + v31 / 2 - 0.02)
		local v33 = table.clone(p2)
		v33[1] = p2[1] + v23.x * v32
		v33[2] = p2[2] + v23.y * v32
		v33[3] = p2[3] + v23.z * v32
		local v34 = p5.inset * 2
		local v35 = { 0, 0, 0 }
		for v36 = 1, 3 do
			if v36 == v9 then
				v35[v36] = v31
			elseif p4 == "Cylinder" then
				local v37 = v21 - v34
				v35[v36] = math.max(0.05, v37)
			else
				local v38 = 0.05
				local v39
				if v36 == 1 then
					v39 = p3.x
				elseif v36 == 2 then
					v39 = p3.y
				else
					v39 = p3.z
				end
				local v40 = v39 - v34
				v35[v36] = math.max(v38, v40)
			end
		end
		local v41
		if v19 <= v17 then
			v41 = v15[1]
		else
			v41 = v15[2]
		end
		local v42
		if v19 <= v17 then
			v42 = v15[2]
		else
			v42 = v15[1]
		end
		return {
			["frame"] = v33,
			["size"] = {
				["x"] = v35[1],
				["y"] = v35[2],
				["z"] = v35[3]
			},
			["shape"] = p4 == "Cylinder" and "Cylinder" or "Block",
			["area"] = v22,
			["top"] = v27,
			["axis"] = v9,
			["sign"] = v14,
			["long"] = v20,
			["short"] = v21,
			["centre"] = v26,
			["longDir"] = {
				["x"] = p2[v41 + 3],
				["y"] = p2[v41 + 6],
				["z"] = p2[v41 + 9]
			},
			["shortDir"] = {
				["x"] = p2[v42 + 3],
				["y"] = p2[v42 + 6],
				["z"] = p2[v42 + 9]
			},
			["thick"] = v31
		}
	end,
	["icicles"] = function(p43, p44, p45) -- name: icicles
		-- upvalues: (copy) v_u_1
		local v46 = {}
		if p43.shape ~= "Block" or (p43.top < p45.minHigh or p43.long < p45.minLong) then
			return v46
		end
		local v47 = v_u_1.new(p44)
		local v48 = p43.longDir
		for _, v49 in { 1, -1 } do
			local v50 = p43.shortDir.x * v49
			local v51 = p43.shortDir.z * v49
			local v52 = v50 * v50 + v51 * v51
			local v53 = math.sqrt(v52)
			if v53 < 1e-6 then
				continue
			end
			local v54 = v50 / v53
			local v55 = v51 / v53
			local v56 = v48.x
			local v57 = v48.z
			local v58 = v56 * v56 + v57 * v57
			local v59 = math.sqrt(v58)
			if v59 < 1e-6 then
				continue
			end
			local _ = v56 / v59
			local _ = v57 / v59
			local v60 = -v55
			local v61 = -p43.long / 2
			local v62 = p45.every
			local v63 = v61 + (v62.min + (v62.max - v62.min) * v47:next()) / 2
			local v64 = v54
			while v63 < p43.long / 2 - 0.3 do
				local v65 = p45.length
				local v66 = v65.min + (v65.max - v65.min) * v47:next()
				local v67 = p43.short / 2
				local v68 = p43.centre.x + v48.x * v63 + v64 * v67
				local v69 = p43.centre.z + v48.z * v63 + v55 * v67
				local v70 = p45.thick
				local v71 = v68 + v64 * (v70 / 2 + 0.02)
				local v72 = v69 + v55 * (v70 / 2 + 0.02)
				local v73 = {
					["frame"] = {
						v71,
						p43.top - v66 / 2 + 0.05,
						v72,
						-v60,
						0,
						-v64,
						0,
						-1,
						0,
						-v54,
						0,
						-v55
					},
					["size"] = {
						["x"] = p45.width,
						["y"] = v66,
						["z"] = v70
					},
					["anchor"] = {
						["x"] = v68 + v64 * 0.12,
						["y"] = p43.top - 0.1,
						["z"] = v69 + v55 * 0.12
					}
				}
				table.insert(v46, v73)
				local v74 = p45.every
				v63 = v63 + (v74.min + (v74.max - v74.min) * v47:next())
			end
		end
		return v46
	end,
	["mound"] = function(p75, p76, p77, p78) -- name: mound
		local v79 = {
			["x"] = p75,
			["z"] = p76
		}
		local v80 = p78.radius
		v79.radius = v80.min + (v80.max - v80.min) * p77:next()
		local v81 = p78.height
		v79.height = v81.min + (v81.max - v81.min) * p77:next()
		return v79
	end,
	["treeMound"] = function(p82, p83, p84, p85) -- name: treeMound
		local v86 = p84:next() * 2 * 3.141592653589793
		local v87 = p85.treeOff
		local v88 = v87.min + (v87.max - v87.min) * p84:next()
		local v89 = {
			["x"] = p82 + math.cos(v86) * v88,
			["z"] = p83 + math.sin(v86) * v88
		}
		local v90 = p85.radius
		v89.radius = v90.min + (v90.max - v90.min) * p84:next()
		local v91 = p85.height
		v89.height = v91.min + (v91.max - v91.min) * p84:next()
		return v89
	end,
	["fenceDrifts"] = function(p92, p93) -- name: fenceDrifts
		-- upvalues: (copy) v_u_1
		local v94 = v_u_1.new(p93)
		local v95 = p92.fence.x
		local v96 = p92.fence.z
		local v97 = {}
		for _, v98 in {
			{
				["x0"] = nil,
				["z0"] = nil,
				["dx"] = 1,
				["dz"] = 0,
				["length"] = nil,
				["nx"] = 0,
				["nz"] = 1,
				["x0"] = -v95,
				["z0"] = -v96,
				["length"] = v95 * 2
			},
			{
				["x0"] = nil,
				["z0"] = nil,
				["dx"] = 1,
				["dz"] = 0,
				["length"] = nil,
				["nx"] = 0,
				["nz"] = -1,
				["x0"] = -v95,
				["z0"] = v96,
				["length"] = v95 * 2
			},
			{
				["x0"] = nil,
				["z0"] = nil,
				["dx"] = 0,
				["dz"] = 1,
				["length"] = nil,
				["nx"] = 1,
				["nz"] = 0,
				["x0"] = -v95,
				["z0"] = -v96,
				["length"] = v96 * 2
			},
			{
				["x0"] = nil,
				["z0"] = nil,
				["dx"] = 0,
				["dz"] = 1,
				["length"] = nil,
				["nx"] = -1,
				["nz"] = 0,
				["x0"] = v95,
				["z0"] = -v96,
				["length"] = v96 * 2
			}
		} do
			for _, v99 in { 1, -1 } do
				local v100 = p92.every
				local v101 = (v100.min + (v100.max - v100.min) * v94:next()) / 2 + 2
				while v101 < v98.length - 2 do
					local v102 = p92.off
					local v103 = (v102.min + (v102.max - v102.min) * v94:next()) * v99
					local v104 = v98.x0 + v98.dx * v101 + v98.nx * v103
					local v105 = v98.z0 + v98.dz * v101 + v98.nz * v103
					local v106
					if v98.x0 == v95 and v98.dx == 0 then
						v106 = math.abs(v105) < p92.fence.gate
					else
						v106 = false
					end
					if not v106 then
						local v107 = {
							["x"] = v104,
							["z"] = v105
						}
						local v108 = p92.radius
						v107.radius = v108.min + (v108.max - v108.min) * v94:next()
						local v109 = p92.height
						v107.height = v109.min + (v109.max - v109.min) * v94:next()
						table.insert(v97, v107)
					end
					local v110 = p92.every
					v101 = v101 + (v110.min + (v110.max - v110.min) * v94:next())
				end
			end
		end
		return v97
	end,
	["meadowDrifts"] = function(p111, p112) -- name: meadowDrifts
		-- upvalues: (copy) v_u_1
		local v113 = v_u_1.new(p112 + 1)
		local v114 = p111.fence.x
		local v115 = p111.fence.z
		local v116 = {}
		for _ = 1, p111.meadow do
			local v117 = v113:next() * 2 * 3.141592653589793
			local v118 = math.cos(v117)
			local v119 = math.sin(v117)
			local v120 = math.abs(v118) <= 1e-6 and (1 / 0) or v114 / math.abs(v118)
			local v121 = math.abs(v119) <= 1e-6 and (1 / 0) or v115 / math.abs(v119)
			local v122 = math.min(v120, v121)
			local v123 = p111.meadowOut
			local v124 = v122 + (v123.min + (v123.max - v123.min) * v113:next())
			local v125 = {
				["x"] = v118 * v124,
				["z"] = v119 * v124
			}
			local v126 = p111.radius
			v125.radius = v126.min + (v126.max - v126.min) * v113:next()
			local v127 = p111.height
			v125.height = v127.min + (v127.max - v127.min) * v113:next()
			v125.radius = v125.radius * 1.25
			v125.height = v125.height * 0.85
			table.insert(v116, v125)
		end
		return v116
	end,
	["best"] = function(p_u_128, p129) -- name: best
		local v130 = {}
		for v131 = 1, #p_u_128 do
			v130[v131] = v131
		end
		table.sort(v130, function(p132, p133)
			-- upvalues: (copy) p_u_128
			if p_u_128[p132].area == p_u_128[p133].area then
				return p132 < p133
			else
				return p_u_128[p132].area > p_u_128[p133].area
			end
		end)
		local v134 = #v130
		local v135 = {}
		for v136 = 1, math.min(p129, v134) do
			local v137 = p_u_128[v130[v136]]
			table.insert(v135, v137)
		end
		return v135
	end,
	["allot"] = function(p138, p139) -- name: allot
		local v140 = #p138
		local v141 = table.create(v140, 0)
		local v142 = math.floor(p139)
		local v143 = math.max(0, v142)
		if v143 > 0 then
			local v144 = 0
			for v145, v146 in p138 do
				local v147 = p138[v145]
				local v148
				if v147.share > 0 and (v147.cost > 0 and v141[v145] < v147.count) then
					v148 = v147.cost <= v143
				else
					v148 = false
				end
				if not v148 then
					continue
				end
				v144 = v144 + v146.share
			end
			if v144 > 0 then
				local v149 = v143
				local v150 = false
				for v151, v152 in p138 do
					local v153 = p138[v151]
					local v154
					if v153.share > 0 and (v153.cost > 0 and v141[v151] < v153.count) then
						v154 = v153.cost <= v143
					else
						v154 = false
					end
					if not v154 then
						continue
					end
					local v155 = v152.count - v141[v151]
					local v156 = v149 * v152.share / v144 / v152.cost
					local v157 = math.floor(v156)
					local v158 = v143 / v152.cost
					local v159 = math.floor(v158)
					local v160 = math.min(v155, v157, v159)
					if v160 <= 0 then
						continue
					end
					v141[v151] = v141[v151] + v160
					v143 = v143 - v160 * v152.cost
					v150 = true
				end
				if v150 then
					break
				end
				for v161, v162 in p138 do
					local v163 = p138[v161]
					local v164
					if v163.share > 0 and (v163.cost > 0 and v141[v161] < v163.count) then
						v164 = v163.cost <= v143
					else
						v164 = false
					end
					if not v164 then
						continue
					end
					v141[v161] = v141[v161] + 1
					v143 = v143 - v162.cost
					v150 = true
				end
				if v150 then
					break
				end
			end
		end
		return v141
	end,
	["spread"] = function(p165, p166) -- name: spread
		local v167 = math.min(p166, p165)
		local v168 = {}
		for v169 = 1, v167 do
			local v170 = (v169 - 0.5) * p165 / v167
			local v171 = math.floor(v170) + 1
			table.insert(v168, v171)
		end
		return v168
	end
}