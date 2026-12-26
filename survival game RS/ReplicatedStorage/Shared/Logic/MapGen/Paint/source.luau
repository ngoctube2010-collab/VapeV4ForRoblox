local v_u_1 = require("./Geo")
require("./Height")
local v_u_2 = require("../Noise")
require("./Types")
local v_u_3 = require("./Zones")
local v103 = {
	["new"] = function(p4, p5, p6) -- name: new
		local v7 = p4.cfg
		local v8 = {}
		for v9, v10 in v7.materials do
			v8[v10] = v9
		end
		local v11 = {}
		for _, v12 in p6.zones do
			if not v12.surface then
				continue
			end
			local v13 = v12.id
			local v14 = {}
			local v15 = v12.surface
			local v16 = v8[v15 or "Grass"]
			local v17 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v15)))
			assert(v16, v17)
			v14.surface = v16
			local v18 = v12.secondary
			local v19 = v8[v18 or "Grass"]
			local v20 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v18)))
			assert(v19, v20)
			v14.secondary = v19
			v14.share = v12.share or 0
			local v21 = v12.soil
			local v22 = v8[v21 or "Ground"]
			local v23 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v21)))
			assert(v22, v23)
			v14.soil = v22
			local v24 = v12.stone
			local v25 = v8[v24 or "Rock"]
			local v26 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v24)))
			assert(v25, v26)
			v14.stone = v25
			v11[v13] = v14
		end
		local v27 = {}
		for _, v28 in p4.pads do
			local v29 = v28.paint
			local v30 = v28.paintRings
			if v30 then
				local v31 = {}
				local v32 = 0
				for _, v33 in v30 do
					local v34 = {
						["r0"] = v33.inner,
						["r1"] = v33.outer
					}
					local v35
					if v33.material == "soil" then
						v35 = 0
					else
						local v36 = v33.material
						v35 = v8[v36 or "Ground"]
						local v37 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v36)))
						assert(v35, v37)
					end
					v34.code = v35
					table.insert(v31, v34)
					local v38 = v33.outer
					v32 = math.max(v32, v38)
				end
				local v39 = {
					["pad"] = nil,
					["code"] = 0,
					["r"] = nil,
					["rings"] = nil,
					["skip"] = nil,
					["pad"] = v28,
					["r"] = v32,
					["rings"] = v31
				}
				local v40 = v28.box
				local v41
				if v40 then
					local v42 = v40.hx * v40.hx + v40.hz * v40.hz
					v41 = math.sqrt(v42)
				else
					v41 = 0
				end
				v39.skip = v41 + v32 + 3 + 1
				table.insert(v27, v39)
			else
				if not v29 then
					continue
				end
				local v43 = v28.paintR or v28.flat
				local v44 = {
					["pad"] = v28
				}
				local v45
				if v29 == "soil" then
					v45 = 0
				else
					v45 = v8[v29 or "Ground"]
					local v46 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v29)))
					assert(v45, v46)
				end
				v44.code = v45
				v44.r = v43
				local v47 = v28.box
				local v48
				if v47 then
					local v49 = v47.hx * v47.hx + v47.hz * v47.hz
					v48 = math.sqrt(v49)
				else
					v48 = 0
				end
				v44.skip = v48 + v43 + 3 + 1
				table.insert(v27, v44)
			end
		end
		local v50 = v11.cornucopia
		if v50 == nil then
			for _, v51 in p6.zones do
				if not v11[v51.id] then
					continue
				end
				v50 = v11[v51.id]
			end
		end
		local v52 = v7.path or {}
		local v53 = v52.overgrowth
		local v54 = v7.beds or {}
		local v55 = v54.iceDrift
		local v56 = {
			["field"] = p4,
			["pads"] = v27,
			["zs"] = p5,
			["codes"] = v8,
			["rows"] = v11,
			["fallback"] = assert(v50, "MapGen.Paint: no zone has a surface")
		}
		local v57 = v8.Sand
		local v58 = ("MapGen.Paint: unknown terrain material %*"):format((tostring("Sand")))
		assert(v57, v58)
		v56.sand = v57
		local v59 = v8.Mud
		local v60 = ("MapGen.Paint: unknown terrain material %*"):format((tostring("Mud")))
		assert(v59, v60)
		v56.mud = v59
		local v61 = v8.Ground
		local v62 = ("MapGen.Paint: unknown terrain material %*"):format((tostring("Ground")))
		assert(v61, v62)
		v56.ground = v61
		local v63 = v8.Rock
		local v64 = ("MapGen.Paint: unknown terrain material %*"):format((tostring("Rock")))
		assert(v63, v64)
		v56.rock = v63
		v56.level = v7.level
		local v65 = v52.material
		local v66 = v8[v65 or "Ground"]
		local v67 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v65)))
		assert(v66, v67)
		v56.path = v66
		local v68
		if v53 then
			v68 = {}
			local v69 = v53.material
			local v70 = v8[v69 or "LeafyGrass"]
			local v71 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v69)))
			assert(v70, v71)
			v68.code = v70
			v68.share = v53.share
			v68.wavelength = v53.wavelength
		else
			v68 = nil
		end
		v56.overgrowth = v68
		local v72 = v54.lakeShallow
		local v73 = v8[v72 or "Sand"]
		local v74 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v72)))
		assert(v73, v74)
		v56.lakeShallow = v73
		local v75 = v54.lakeDeep
		local v76 = v8[v75 or "Mud"]
		local v77 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v75)))
		assert(v76, v77)
		v56.lakeDeep = v76
		local v78
		if v54.stream then
			local v79 = v54.stream
			v78 = v8[v79 or "Sand"]
			local v80 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v79)))
			assert(v78, v80)
		else
			v78 = nil
		end
		v56.stream = v78
		local v81 = v54.streamBank
		local v82 = v8[v81 or "Mud"]
		local v83 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v81)))
		assert(v82, v83)
		v56.streamBank = v82
		local v84 = v54.creek
		local v85 = v8[v84 or "Rock"]
		local v86 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v84)))
		assert(v85, v86)
		v56.creek = v85
		local v87 = v54.marsh
		local v88 = v8[v87 or "Mud"]
		local v89 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v87)))
		assert(v88, v89)
		v56.marsh = v88
		local v90 = v54.wash
		local v91 = v8[v90 or "Sand"]
		local v92 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v90)))
		assert(v91, v92)
		v56.wash = v91
		local v93 = v54.run
		local v94 = v8[v93 or "Ground"]
		local v95 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v93)))
		assert(v94, v95)
		v56.run = v94
		local v96
		if v7.lake and v7.lake.frozen then
			local v97 = v54.ice
			v96 = v8[v97 or "Ice"]
			local v98 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v97)))
			assert(v96, v98)
		else
			v96 = 0
		end
		v56.ice = v96
		local v99
		if v55 then
			v99 = {}
			local v100 = v55.material
			local v101 = v8[v100 or "Snow"]
			local v102 = ("MapGen.Paint: unknown terrain material %*"):format((tostring(v100)))
			assert(v101, v102)
			v99.code = v101
			v99.share = v55.share
		else
			v99 = nil
		end
		v56.iceDrift = v99
		v56.fieldZone = v7.fieldZone or "goldfields"
		return v56
	end
}
local function v_u_120(p104, p105, p106, p107) -- name: padPaint
	-- upvalues: (copy) v_u_1
	local v108 = (math.clamp(p107, -1, 1) + 1) * 1.5
	for _, v109 in p104.pads do
		local v110 = v109.pad
		local v111 = v109.skip
		local v112 = p105 - v110.x
		local v113 = p106 - v110.z
		if v111 < v112 or (v112 < -v111 or (v111 < v113 or v113 < -v111)) then
			continue
		end
		local v114 = v109.r + v108
		local v115 = v110.box
		local v116 = v109.rings
		if not v116 then
			if v115 then
				if v_u_1.boxDistance(p105, p106, v110.x, v110.z, v115.hx, v115.hz, v115.yaw) > v114 then
					continue
				end
				return v109.code
			else
				if v112 * v112 + v113 * v113 >= v114 * v114 then
					continue
				end
				return v109.code
			end
		end
		local v117 = v112 * v112 + v113 * v113
		if v117 >= v114 * v114 then
			continue
		end
		local v118 = math.sqrt(v117)
		for _, v119 in v116 do
			if v118 >= v119.r1 + v108 or v119.r0 > 0 and v119.r0 - v108 >= v118 then
				continue
			end
			return v119.code
		end
	end
	return nil
end
function v103.code(p121, p122) -- name: code
	local v123 = p121.codes[p122]
	local v124 = ("MapGen.Paint: unknown terrain material %*"):format(p122)
	return assert(v123, v124)
end
local function v_u_132(p125, p126, p127) -- name: field
	-- upvalues: (copy) v_u_1
	for _, v128 in p125.fields or {} do
		local v129, v130 = v_u_1.toLocal(v128.x, v128.z, v128.yaw, p126, p127)
		if math.abs(v129) > v128.hx or math.abs(v130) > v128.hz then
			continue
		end
		local v131 = p125.furrow.every
		return true, (v129 + v128.hx) % v131 < p125.furrow.width
	end
	return false, false
end
function v103.column(p133, p134, p135, p136, p137, p138, p139, p140) -- name: column
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_120, (copy) v_u_132
	local v141 = p133.field
	local v142 = v141.cfg
	local v143 = 1 / v142.ditherWavelength
	local v144 = v_u_2.noise2(v141.dither, p134 * v143, p135 * v143)
	local v145 = v142.borderJitter
	local v146 = v_u_3.ground(p133.zs, p134 + v145 * v144, p135 - v145 * v_u_2.noise2(v141.dither, p135 * v143 + 17.3, p134 * v143))
	local v147 = p133.rows[v146] or p133.fallback
	if p137 then
		if p139 == "lake" then
			if p137 - p136 < 2.5 + v144 then
				return p133.lakeShallow, p133.lakeShallow
			else
				return p133.lakeDeep, p133.lakeDeep
			end
		else
			if p139 == "marsh" then
				return p133.marsh, p133.marsh
			end
			if p139 == "creek" then
				return p133.creek, p133.creek
			end
			local v148 = p133.stream
			if v148 then
				return v148, v148
			end
			local v149
			if v144 > 0.15 then
				v149 = p133.sand
			else
				v149 = p133.ground
			end
			return v149, p133.ground
		end
	elseif v142.cliffSlope + v142.cliffDither * v144 < p140 then
		return v147.stone, v147.stone
	else
		local v150 = v_u_120(p133, p134, p135, v144)
		if v150 then
			if v150 == 0 then
				v150 = v147.soil
			end
			return v150, v147.soil
		elseif p139 == "lake" then
			return p133.lakeShallow, p133.lakeShallow
		elseif p139 == "stream" and p136 < p133.level + 1.4 then
			return p133.streamBank, v147.soil
		elseif p139 == "wash" then
			return p133.wash, p133.wash
		elseif p139 == "ice" then
			local v151 = p133.iceDrift
			if v151 and v151.share > 0 then
				local v152 = 1 / v142.patchWavelength
				if 0.5 + v_u_2.noise2(v141.patch, p134 * v152 - 31.7, p135 * v152 + 11.3) * 1.4 < v151.share then
					return v151.code, v147.soil
				end
			end
			return p133.ice, v147.soil
		elseif p139 == "run" then
			return p133.run, v147.soil
		elseif 0.55 + 0.25 * v144 < p138 then
			local v153 = p133.overgrowth
			if v153 then
				local v154 = 1 / v153.wavelength
				if 0.5 + v_u_2.noise2(v141.patch, p134 * v154 + 53.1, p135 * v154 - 17.7) * 1.4 < v153.share then
					return v153.code, v147.soil
				end
			end
			return p133.path, v147.soil
		else
			if v146 == p133.fieldZone then
				local v155, v156 = v_u_132(v142, p134, p135)
				if v155 then
					local v157
					if v156 then
						v157 = p133.ground
					else
						v157 = p133.sand
					end
					return v157, v147.soil
				end
			end
			if v147.share > 0 then
				local v158 = 1 / v142.patchWavelength
				if 0.5 + v_u_2.noise2(v141.patch, p134 * v158, p135 * v158) * 1.4 + (v142.patchDither or 0) * v144 < v147.share then
					return v147.secondary, v147.soil
				end
			end
			return v147.surface, v147.soil
		end
	end
end
return v103