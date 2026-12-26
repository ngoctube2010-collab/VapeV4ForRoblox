local v_u_1 = require("./Height")
local v_u_2 = require("./Paint")
require("./Types")
local v7 = {
	["new"] = function(p3, p4) -- name: new
		-- upvalues: (copy) v_u_2
		local v5 = p3.cfg
		local v6 = v5.regionStuds == 32 * v5.voxel
		assert(v6, "MapGen.Columns: a region is 32 columns of one voxel")
		return {
			["field"] = nil,
			["painter"] = nil,
			["voxel"] = nil,
			["side"] = 32,
			["half"] = nil,
			["extent"] = nil,
			["regions"] = nil,
			["regionStuds"] = nil,
			["floorY"] = nil,
			["steps"] = nil,
			["surfaceDepth"] = nil,
			["soilDepth"] = nil,
			["lift"] = nil,
			["bulk"] = nil,
			["field"] = p3,
			["painter"] = p4,
			["voxel"] = v5.voxel,
			["half"] = v5.half,
			["extent"] = v5.extent,
			["regions"] = v5.regions,
			["regionStuds"] = v5.regionStuds,
			["floorY"] = v5.floorY,
			["steps"] = v5.steps,
			["surfaceDepth"] = v5.surfaceDepth,
			["soilDepth"] = v5.soilDepth,
			["lift"] = v5.drawLift or 0,
			["bulk"] = v_u_2.code(p4, v5.bulk)
		}
	end
}
local function v_u_24(p8, p9, p10, p11, p12, p13) -- name: voxelOf
	local v14 = p8.steps
	local v15 = p8.voxel
	local v16 = (p10 - p8.lift - p9) / v15
	local v17
	if v16 <= 0 then
		v17 = 0
	elseif v16 >= 1 then
		v17 = v14
	else
		local v18 = v16 * v14 + 0.5
		v17 = math.floor(v18)
	end
	if v17 > 0 then
		local v19 = p10 - (p9 + v15 / 2)
		if v19 < p8.surfaceDepth then
			p13 = p12
		elseif v19 >= p8.soilDepth then
			p13 = p8.bulk
		end
	else
		p13 = 0
	end
	local v20
	if p11 and p9 < p11 then
		local v21 = (p11 - p9) / v15
		if v21 < 1 then
			local v22 = v21 * v14 + 0.5
			v14 = math.floor(v22)
		end
		local v23 = v14 - v17
		v20 = math.max(0, v23)
	else
		v20 = 0
	end
	return p13, v17, v20
end
function v7.region(p25, p26, p27) -- name: region
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_24
	local v28 = p25.field
	local v29 = p25.painter
	local v30 = p25.voxel
	local v31 = p27 * p25.regions + p26 + 1
	local v32 = -p25.half + p26 * p25.regionStuds
	local v33 = -p25.half + p27 * p25.regionStuds
	local v34 = table.create(1089, 0)
	local v35 = table.create(1024, (-1 / 0))
	local v36 = table.create(1024, 0)
	local v37 = table.create(1024, "")
	local v38 = table.create(1024, false)
	local v39 = (-1 / 0)
	local v40 = (-1 / 0)
	local v41 = (1 / 0)
	for v42 = 0, 32 do
		local v43 = v33 + v30 * v42 + v30 / 2
		for v44 = 0, 32 do
			local v45 = v32 + v30 * v44 + v30 / 2
			if v44 < 32 and v42 < 32 then
				local v46 = v42 * 32 + v44 + 1
				local v47
				if math.abs(v45) < p25.extent then
					v47 = math.abs(v43) < p25.extent
				else
					v47 = false
				end
				if not v47 then
					continue
				end
				local v48, v49, v50, v51 = v_u_1.column(v28, v45, v43)
				v34[v42 * 33 + v44 + 1] = v48
				v38[v46] = true
				v36[v46] = v50
				v37[v46] = v51 or ""
				if v49 then
					v35[v46] = v49
					if v40 >= v49 then
						v49 = v40
					end
				else
					v49 = v40
				end
				if v48 < v41 then
					v41 = v48
				end
				if v39 < v48 then
					v40 = v49
					v39 = v48
				else
					v40 = v49
				end
			else
				v34[v42 * 33 + v44 + 1] = v_u_1.at(v28, v45, v43)
			end
		end
	end
	for v52 = 0, 31 do
		for v53 = 0, 31 do
			if v38[v52 * 32 + v53 + 1] then
				continue
			end
			v34[v52 * 33 + v53 + 1] = v_u_1.at(v28, v32 + v30 * v53 + v30 / 2, v33 + v30 * v52 + v30 / 2)
		end
	end
	if v41 == (1 / 0) then
		v41 = p25.floorY
		v39 = p25.floorY
	end
	local v54 = (v41 - p25.soilDepth - v30 / 2) / v30
	local v55 = math.floor(v54)
	local v56 = p25.floorY
	local v57 = v30 * (v55 + 1)
	local v58 = math.max(v56, v57)
	local v59 = math.max(v39, v40) / v30
	local v60 = v30 * math.ceil(v59)
	local v61 = (math.max(v58, v60) - v58) // v30
	local v62 = buffer.create
	local v63 = v61 * 1024
	local v64 = v62((math.max(1, v63)))
	local v65 = buffer.create
	local v66 = v61 * 1024
	local v67 = v65((math.max(1, v66)))
	local v68
	if v40 > (-1 / 0) then
		local v69 = buffer.create
		local v70 = v61 * 1024
		v68 = v69((math.max(1, v70)))
	else
		v68 = nil
	end
	for v71 = 0, 31 do
		local v72 = v33 + v30 * v71 + v30 / 2
		for v73 = 0, 31 do
			local v74 = v71 * 32 + v73 + 1
			if not v38[v74] then
				continue
			end
			local v75 = v32 + v30 * v73 + v30 / 2
			local v76 = v34[v71 * 33 + v73 + 1]
			local v77 = v35[v74]
			local v78
			if v77 > (-1 / 0) then
				v78 = v77
			else
				v78 = nil
			end
			local v79 = v34[v71 * 33 + v73 + 2]
			local v80 = v34[(v71 + 1) * 33 + v73 + 1]
			local v81 = v79 - v76
			local v82 = v80 - v76
			local v83 = v81 * v81 + v82 * v82
			local v84 = math.sqrt(v83) / v30
			local v85 = v37[v74]
			local v86 = v_u_2.column
			local v87 = v36[v74]
			if v85 == "" then
				v85 = nil
			end
			local v88, v89 = v86(v29, v75, v72, v76, v78, v87, v85, v84)
			local v90 = math.max(v76, v77)
			local v91 = v61 - 1
			local v92 = (v90 - v58) / v30
			local v93 = math.ceil(v92)
			local v94 = math.min(v91, v93)
			local v95 = v71 * 32 + v73
			for v96 = 0, v94 do
				local v97, v98, v99 = v_u_24(p25, v58 + v96 * v30, v76, v78, v88, v89)
				local v100 = v96 * 1024 + v95
				if v98 > 0 then
					buffer.writeu8(v64, v100, v97)
					buffer.writeu8(v67, v100, v98)
				end
				if v99 <= 0 or not v68 then
					continue
				end
				buffer.writeu8(v68, v100, v99)
			end
		end
	end
	local v101 = {
		["rx"] = nil,
		["ry"] = nil,
		["index"] = nil,
		["x0"] = nil,
		["z0"] = nil,
		["size"] = 32,
		["steps"] = nil,
		["bands"] = nil,
		["y0"] = nil,
		["rows"] = nil,
		["material"] = nil,
		["solid"] = nil,
		["liquid"] = nil,
		["surfaceMin"] = nil,
		["surfaceMax"] = nil,
		["waterMax"] = nil,
		["rx"] = p26,
		["ry"] = p27,
		["index"] = v31,
		["x0"] = v32,
		["z0"] = v33,
		["steps"] = p25.steps,
		["bands"] = {
			{
				["material"] = p25.bulk,
				["y0"] = p25.floorY,
				["y1"] = v58
			}
		},
		["y0"] = v58,
		["rows"] = v61,
		["material"] = v64,
		["solid"] = v67,
		["liquid"] = v68,
		["surfaceMin"] = v41,
		["surfaceMax"] = v39
	}
	if v40 <= (-1 / 0) then
		v40 = nil
	end
	v101.waterMax = v40
	return v101
end
function v7.voxel(p102, p103, p104, p105) -- name: voxel
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_24
	local v106 = p102.voxel
	local v107 = p103 / v106
	local v108 = math.floor(v107) * v106 + v106 / 2
	local v109 = p105 / v106
	local v110 = math.floor(v109) * v106 + v106 / 2
	local v111
	if math.abs(v108) < p102.extent then
		v111 = math.abs(v110) < p102.extent
	else
		v111 = false
	end
	if not v111 then
		return 0, 0, 0
	end
	local v112 = p104 / v106
	local v113 = math.floor(v112) * v106
	if v113 < p102.floorY then
		return 0, 0, 0
	end
	local v114 = p102.field
	local v115, v116, v117, v118 = v_u_1.column(v114, v108, v110)
	local v119 = v_u_1.at(v114, v108 + v106, v110)
	local v120 = v_u_1.at(v114, v108, v110 + v106)
	local v121 = v119 - v115
	local v122 = v120 - v115
	local v123 = v121 * v121 + v122 * v122
	local v124 = math.sqrt(v123) / v106
	local v125, v126 = v_u_2.column(p102.painter, v108, v110, v115, v116, v117, v118, v124)
	return v_u_24(p102, v113, v115, v116, v125, v126)
end
function v7.surface(p127, p128, p129) -- name: surface
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v130 = p127.voxel
	local v131 = p128 / v130
	local v132 = math.floor(v131) * v130 + v130 / 2
	local v133 = p129 / v130
	local v134 = math.floor(v133) * v130 + v130 / 2
	local v135 = p127.field
	local v136, v137, v138, v139 = v_u_1.column(v135, v132, v134)
	local v140 = v_u_1.at(v135, v132 + v130, v134)
	local v141 = v_u_1.at(v135, v132, v134 + v130)
	local v142 = v140 - v136
	local v143 = v141 - v136
	local v144 = v142 * v142 + v143 * v143
	local v145 = math.sqrt(v144) / v130
	local v146, v147 = v_u_2.column(p127.painter, v132, v134, v136, v137, v138, v139, v145)
	return v146, v147, v136, v137
end
function v7.offset(p148, p149, p150) -- name: offset
	return (p149 * 32 + p150) * 32 + p148
end
function v7.slab(p151, p152, p153, p154, p155, p156, p157) -- name: slab
	local v158 = p151.material
	local v159 = p151.solid
	local v160 = p151.liquid
	local v161 = p151.steps
	for v162 = 0, 31 do
		local v163 = p154[v162 + 1]
		local v164 = p155[v162 + 1]
		local v165
		if p156 then
			v165 = p156[v162 + 1]
		else
			v165 = nil
		end
		for v166 = 0, p153 - 1 do
			local v167 = v163[v166 + 1]
			local v168 = v164[v166 + 1]
			local v169
			if v165 then
				v169 = v165[v166 + 1]
			else
				v169 = nil
			end
			local v170 = (p152 + v166) * 1024 + v162
			for v171 = 0, 31 do
				local v172 = v170 + v171 * 32
				v167[v171 + 1] = p157[buffer.readu8(v158, v172)]
				v168[v171 + 1] = buffer.readu8(v159, v172) / v161
				if not v169 then
					continue
				end
				v169[v171 + 1] = not v160 and 0 or buffer.readu8(v160, v172) / v161
			end
		end
	end
end
return v7