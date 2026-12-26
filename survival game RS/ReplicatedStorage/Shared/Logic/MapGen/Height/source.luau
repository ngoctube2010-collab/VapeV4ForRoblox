local v_u_1 = require("./Geo")
local v_u_2 = require("../Hash")
local v_u_3 = require("../Noise")
require("./Types")
local v_u_4 = v_u_1.smoothstep
local v_u_5 = v_u_1.lerp
local v_u_6 = {}
local function v_u_18(p7, p8, p9) -- name: mesaWeight
	-- upvalues: (copy) v_u_1, (copy) v_u_3, (copy) v_u_4
	local v10 = p7.row
	local v11, v12 = v_u_1.toLocal(v10.x, v10.z, v10.yaw or 0, p8, p9)
	local v13 = v11 / v10.rx
	local v14 = v12 / v10.rz
	local v15 = v13 * v13 + v14 * v14
	if v15 > 2.25 then
		return 0
	end
	local v16 = v10.noiseWavelength or 60
	local v17 = math.sqrt(v15) * (1 + (v10.noise or 0) * v_u_3.noise2(p7.noise, p8 / v16, p9 / v16))
	return v_u_4(1, p7.inner, v17)
end
local function v_u_71(p19, p20, p21, p22) -- name: land
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_1, (copy) v_u_3, (copy) v_u_18
	local v23 = p19.cfg
	local v24 = v23.base
	local v25 = v_u_4
	local v26 = v24.wallDamp
	local v27 = v24.wall
	local v28 = math.abs(p20)
	local v29 = math.abs(p21)
	local v30 = v25(0, v26, v27 - math.max(v28, v29))
	for _, v31 in v23.calm or {} do
		local v32 = p20 - v31.x
		local v33 = p21 - v31.z
		local v34 = v_u_4
		local v35 = v31.inner
		local v36 = v31.outer
		local v37 = v32 * v32 + v33 * v33
		local v38 = v34(v35, v36, (math.sqrt(v37)))
		v30 = v30 * v_u_5(v31.factor, 1, v38)
	end
	local v39 = v24.wave
	local v40 = v24.ripple
	local v41 = v24.y + v24.rim * v_u_4(v24.rimFrom, v24.rimTo, v_u_1.squircle(p20, p21)) + v30 * (v39.amp * v_u_3.fbm2(p19.wave, p20 / v39.wavelength, p21 / v39.wavelength, v39.octaves, v39.gain) + v40.amp * v_u_3.noise2(p19.ripple, p20 / v40.wavelength, p21 / v40.wavelength))
	for _, v42 in v23.hills or {} do
		local v43 = p20 - v42.x
		local v44 = p21 - v42.z
		local v45 = v43 * v43 + v44 * v44
		local v46 = math.sqrt(v45)
		if v46 >= v42.radius then
			continue
		end
		v41 = v41 + v42.height * v_u_4(v42.radius, v42.radius * v42.core, v46)
	end
	for _, v47 in v23.highlands or {} do
		local v48 = p20 - v47.x
		local v49 = p21 - v47.z
		local v50 = v_u_4
		local v51 = v47.inner
		local v52 = v47.outer
		local v53 = v48 * v48 + v49 * v49
		local v54 = 1 - v50(v51, v52, (math.sqrt(v53)))
		if v54 <= 0 then
			continue
		end
		local v55 = v47.ridged
		v41 = v41 + v54 * (v47.height + v55.amp * v_u_3.ridged2(p19.ridged, p20 / v55.wavelength, p21 / v55.wavelength, v55.octaves, v55.gain))
	end
	for _, v56 in p19.ridges do
		local v57 = v_u_1.distance(v56.track, p20, p21)
		local v58 = v56.row
		if v57 >= v58.outer then
			continue
		end
		local v59 = v58.noiseWavelength or 80
		local v60 = 1 + (v58.noise or 0) * v_u_3.noise2(v56.noise, p20 / v59, p21 / v59)
		v41 = v41 + v58.height * v60 * (1 - v_u_4(v58.inner, v58.outer, v57))
	end
	if not p22 then
		for _, v61 in p19.mesas do
			local v62 = v_u_18(v61, p20, p21)
			if v62 <= 0 then
				continue
			end
			v41 = v_u_5(v41, v61.top, v62)
		end
	end
	local v63 = v23.marsh
	local v64
	if v63 == nil then
		v64 = 0
	else
		local v65 = p20 - v63.x
		local v66 = p21 - v63.z
		local v67 = v_u_4
		local v68 = v63.inner
		local v69 = v63.outer
		local v70 = v65 * v65 + v66 * v66
		v64 = 1 - v67(v68, v69, (math.sqrt(v70)))
	end
	if v64 > 0 then
		v41 = v_u_5(v41, v23.marsh.y, v64)
	end
	return v41
end
function v_u_6.field(p72, p73) -- name: field
	-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_6, (copy) v_u_3, (copy) v_u_71
	local v74 = v_u_2.root(p72.seed, p72.genVersion)
	local v75 = {}
	local v76 = {}
	for _, v77 in p72.paths or {} do
		local v78 = v77.half or p72.path.half
		local v79 = v_u_1.track
		local v80 = v77.xs
		local v81 = v77.zs
		local v82 = v78 + p72.path.edge
		table.insert(v75, v79(v80, v81, v82))
		table.insert(v76, v78)
	end
	local v83 = p72.stream
	local v84 = p72.creek
	local v85 = {}
	for _, v86 in p72.canyons or {} do
		local v87 = { 0 }
		for v88 = 1, #v86.xs - 1 do
			local v89 = v86.xs[v88 + 1] - v86.xs[v88]
			local v90 = v86.zs[v88 + 1] - v86.zs[v88]
			local v91 = v87[v88]
			local v92 = v89 * v89 + v90 * v90
			local v93 = v91 + math.sqrt(v92)
			table.insert(v87, v93)
		end
		local v94 = {
			["row"] = v86,
			["track"] = v_u_1.track(v86.xs, v86.zs, v86.half + v86.wall),
			["at"] = v87,
			["length"] = v87[#v87]
		}
		table.insert(v85, v94)
	end
	local v95 = p73 or {}
	local v96 = {}
	for v97, v98 in v95 do
		v96[v97] = v_u_6.padReach(v98)
	end
	local v99 = {}
	for _, v100 in p72.ridges or {} do
		local v101 = {
			["row"] = v100,
			["track"] = v_u_1.track(v100.xs, v100.zs, v100.outer)
		}
		local v102 = "ridge:" .. v100.id
		v101.noise = v_u_3.new(v_u_2.fork(v74, "terrain:" .. v102))
		table.insert(v99, v101)
	end
	local v103 = {}
	for _, v104 in p72.grades or {} do
		local v105 = #v104.ys == #v104.xs
		local v106 = ("MapGen.Height: grade %* needs a height at every point"):format(v104.id)
		assert(v105, v106)
		local v107 = {
			["row"] = v104,
			["track"] = v_u_1.track(v104.xs, v104.zs, v104.half + v104.blend)
		}
		table.insert(v103, v107)
	end
	local v108 = {
		["cfg"] = p72,
		["pads"] = v95,
		["padReach"] = v96
	}
	local v109
	if v83 then
		v109 = v_u_1.track(v83.xs, v83.zs, v83.half + 24)
	else
		v109 = nil
	end
	v108.stream = v109
	local v110
	if v84 then
		v110 = v_u_1.track(v84.xs, v84.zs, v84.half + 24)
	else
		v110 = nil
	end
	v108.creek = v110
	v108.paths = v75
	v108.pathHalf = v76
	v108.mesas = {}
	v108.canyons = v85
	v108.ridges = v99
	v108.grades = v103
	v108.wave = v_u_3.new(v_u_2.fork(v74, "terrain:wave"))
	v108.ripple = v_u_3.new(v_u_2.fork(v74, "terrain:ripple"))
	v108.ridged = v_u_3.new(v_u_2.fork(v74, "terrain:ridged"))
	v108.plateauNoise = v_u_3.new(v_u_2.fork(v74, "terrain:plateau"))
	v108.edge = v_u_3.new(v_u_2.fork(v74, "terrain:edge"))
	v108.lakeEdge = v_u_3.new(v_u_2.fork(v74, "terrain:lake"))
	v108.island = v_u_3.new(v_u_2.fork(v74, "terrain:island"))
	v108.pools = v_u_3.new(v_u_2.fork(v74, "terrain:pools"))
	v108.dither = v_u_3.new(v_u_2.fork(v74, "terrain:dither"))
	v108.patch = v_u_3.new(v_u_2.fork(v74, "terrain:patch"))
	v108.lakeMean = not p72.lake and 0 or (p72.lake.ra + p72.lake.rb) / 2
	for _, v111 in p72.mesas or {} do
		local v112 = v_u_71(v108, v111.x, v111.z, true) + v111.height
		local v113 = v108.mesas
		local v114 = {
			["row"] = v111,
			["top"] = v112
		}
		local v115 = "mesa:" .. v111.id
		v114.noise = v_u_3.new(v_u_2.fork(v74, "terrain:" .. v115))
		local v116 = v111.edge
		local v117 = v111.rx
		local v118 = v111.rz
		v114.inner = 1 - v116 / math.min(v117, v118)
		table.insert(v113, v114)
	end
	return v108
end
function v_u_6.lakeQ(p119, p120, p121) -- name: lakeQ
	-- upvalues: (copy) v_u_3
	local v122 = p119.cfg.lake
	if v122 == nil then
		return (1 / 0)
	end
	local v123 = (p120 - v122.x) / v122.ra
	local v124 = (p121 - v122.z) / v122.rb
	local v125 = v123 * v123 + v124 * v124
	return math.sqrt(v125) * (1 + v122.noise * v_u_3.noise2(p119.lakeEdge, p120 / v122.noiseWavelength, p121 / v122.noiseWavelength))
end
function v_u_6.plateau(p126, p127, p128) -- name: plateau
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_5
	local v129 = p126.cfg.plateau
	if v129 == nil then
		return 0
	end
	local v130 = v_u_4(v129.west0, v129.west1, p127)
	if v130 <= 0 then
		return 0
	end
	local v131 = v129.edgeZ + v129.edgeNoise * v_u_3.noise2(p126.edge, p127 / v129.edgeWavelength, 0.37)
	return v130 * v_u_4(v131, v131 - v_u_5(v129.gentle, v129.cliff, v_u_4(v129.cliffFrom, v129.cliffTo, p127)), p128)
end
local function v_u_151(p132, p133, p134, p135, p136) -- name: lakeCut
	-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_5
	local v137 = p132.cfg.lake
	local v138 = p132.cfg.level
	local v139
	if p136 < 1 then
		v139 = v138 + v137.beach - (v137.depth + v137.beach) * v_u_4(1, v137.inner, p136)
	else
		v139 = v138 + v137.beach + (p136 - 1) * p132.lakeMean * v137.outSlope
	end
	if v139 >= p135 then
		v139 = p135
	end
	local v140 = v137.island
	local v141
	if p136 < 1.1 and v140 then
		local v142 = p133 - v140.x
		local v143 = p134 - v140.z
		local v144 = v142 * v142 + v143 * v143
		local v145 = math.sqrt(v144)
		if v145 < v140.radius then
			v141 = v_u_5(v140.top + v140.noise * v_u_3.noise2(p132.island, p133 / 9, p134 / 9), v138 - v137.depth, v_u_4(v140.radius * (v140.flat or 0.45), v140.radius, v145))
			if v139 >= v141 then
				v141 = v139
			end
		else
			v141 = v139
		end
	else
		v141 = v139
	end
	local v146 = v137.pool
	if p136 < 1.1 and v146 then
		local v147 = p133 - v146.x
		local v148 = p134 - v146.z
		local v149 = v147 * v147 + v148 * v148
		local v150 = math.sqrt(v149)
		if v150 < v146.radius then
			v141 = v141 - v146.depth * v_u_4(v146.radius, 0, v150)
		end
	end
	return v141
end
local function v_u_185(p152, p153, p154) -- name: shaped
	-- upvalues: (copy) v_u_71, (copy) v_u_6, (copy) v_u_151, (copy) v_u_1, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
	local v155 = p152.cfg
	local v156 = v_u_71(p152, p153, p154)
	local v157 = v_u_6.lakeQ(p152, p153, p154)
	if v157 < 2 then
		v156 = v_u_151(p152, p153, p154, v156, v157)
	end
	local v158 = p152.stream
	local v159 = not v158 and (1 / 0) or v_u_1.distance(v158, p153, p154)
	local v160
	if v159 < (1 / 0) then
		local v161 = v155.stream
		local v162 = (v155.level + v161.bank - v161.bed) * v_u_4(v161.half * 0.35, v161.half, v159)
		local v163 = v161.bed + v162
		local v164 = v159 - v161.half
		v160 = v163 + math.max(0, v164) * v161.outSlope
		if v160 >= v156 then
			v160 = v156
		end
	else
		v160 = v156
	end
	local v165 = 0
	for _, v166 in p152.canyons do
		local v167, v168, v169 = v_u_1.distance(v166.track, p153, p154)
		if v167 >= (1 / 0) then
			continue
		end
		local v170 = v166.row
		local v171 = v166.at[v168] + (v166.at[v168 + 1] - v166.at[v168]) * v169
		local v172 = v166.length - v171
		local v173 = math.min(v171, v172)
		local v174 = (1 - v_u_4(v170.half, v170.half + v170.wall, v167)) * v_u_4(0, v170.taper, v173)
		if v174 <= 0 then
			continue
		end
		v160 = v160 - v170.depth * v174
		v165 = math.max(v165, v174)
	end
	local v175 = 0
	for _, v176 in p152.grades do
		local v177, v178, v179 = v_u_1.distance(v176.track, p153, p154)
		if v177 >= (1 / 0) then
			continue
		end
		local v180 = v176.row
		local v181 = 1 - v_u_4(v180.half, v180.half + v180.blend, v177)
		if v181 <= 0 then
			continue
		end
		local v182 = v180.ys
		v160 = v_u_5(v160, v182[v178] + (v182[v178 + 1] - v182[v178]) * v179, v181)
		v175 = math.max(v175, v181)
	end
	local v183 = v_u_6.plateau(p152, p153, p154)
	if v183 > 0 then
		local v184 = v155.plateau
		v160 = v_u_5(v160, v184.topY + v184.noise * v_u_3.noise2(p152.plateauNoise, p153 / v184.noiseWavelength, p154 / v184.noiseWavelength), v183)
	end
	return v160, v157, v159, v165, v175
end
function v_u_6.natural(p186, p187, p188) -- name: natural
	-- upvalues: (copy) v_u_185
	return v_u_185(p186, p187, p188)
end
function v_u_6.gradeAt(p189, p190) -- name: gradeAt
	local v191 = math.max(0, p190)
	for v192 = 1, #p189.xs - 1 do
		local v193 = p189.xs[v192 + 1] - p189.xs[v192]
		local v194 = p189.zs[v192 + 1] - p189.zs[v192]
		local v195 = v193 * v193 + v194 * v194
		local v196 = math.sqrt(v195)
		if v191 <= v196 or v192 == #p189.xs - 1 then
			local v197
			if v196 > 0 then
				local v198 = v191 / v196
				v197 = math.min(v198, 1)
			else
				v197 = 0
			end
			return p189.ys[v192] + (p189.ys[v192 + 1] - p189.ys[v192]) * v197
		end
		v191 = v191 - v196
	end
	return p189.ys[1]
end
function v_u_6.berm(p199, p200) -- name: berm
	-- upvalues: (copy) v_u_4
	return (p200 <= p199.inner or p199.outer <= p200) and 0 or p199.height * v_u_4(p199.inner, p199.crest0, p200) * (1 - v_u_4(p199.crest1, p199.outer, p200))
end
function v_u_6.padReach(p201) -- name: padReach
	local v202 = p201.box
	local v203 = p201.flat + p201.blend
	if v202 then
		local v204 = v202.hx * v202.hx + v202.hz * v202.hz
		v203 = v203 + math.sqrt(v204)
	elseif p201.berm then
		local v205 = p201.berm.outer
		v203 = math.max(v203, v205)
	end
	return v203 + 1
end
local function v_u_220(p206, p207, p208, p209) -- name: padded
	-- upvalues: (copy) v_u_1, (copy) v_u_5, (copy) v_u_4, (copy) v_u_6
	local v210 = p206.padReach
	for v211, v212 in p206.pads do
		local v213 = v210[v211]
		local v214 = p207 - v212.x
		local v215 = p208 - v212.z
		if v213 < v214 or (v214 < -v213 or (v213 < v215 or v215 < -v213)) then
			continue
		end
		local v216 = v212.box
		local v217
		if v216 then
			v217 = v_u_1.boxDistance(p207, p208, v212.x, v212.z, v216.hx, v216.hz, v216.yaw)
		else
			local v218 = v214 * v214 + v215 * v215
			v217 = math.sqrt(v218)
		end
		if v217 < v212.flat + v212.blend then
			p209 = v_u_5(p209, v212.y, 1 - v_u_4(v212.flat, v212.flat + v212.blend, v217))
		end
		local v219 = v212.berm
		if not v219 or v216 ~= nil then
			continue
		end
		p209 = p209 + v_u_6.berm(v219, v217)
	end
	return p209
end
function v_u_6.column(p221, p222, p223) -- name: column
	-- upvalues: (copy) v_u_185, (copy) v_u_220, (copy) v_u_1, (copy) v_u_4, (copy) v_u_3, (copy) v_u_6
	local v224 = p221.cfg
	local v225 = v224.level
	local v226, v227, v228, v229, v230 = v_u_185(p221, p222, p223)
	local v231 = v_u_220(p221, p222, p223, v226)
	local v232 = v224.creek
	local v233 = p221.creek
	local v234 = not v233 and (1 / 0) or v_u_1.distance(v233, p222, p223)
	local v235
	if v234 < (1 / 0) then
		local v236 = (v232.level + v232.bank - v232.bed) * v_u_4(v232.half * 0.35, v232.half, v234)
		local v237 = v232.bed + v236
		local v238 = v234 - v232.half
		v235 = v237 + math.max(0, v238) * v232.outSlope
		if v235 >= v231 then
			v235 = v231
		end
	else
		v235 = v231
	end
	local v239 = v224.marsh
	local v240
	if v239 == nil then
		v240 = 0
	else
		local v241 = p222 - v239.x
		local v242 = p223 - v239.z
		local v243 = v_u_4
		local v244 = v239.inner
		local v245 = v239.outer
		local v246 = v241 * v241 + v242 * v242
		v240 = 1 - v243(v244, v245, (math.sqrt(v246)))
	end
	if v240 > 0 then
		local v247 = v224.marsh.pools
		local v248 = v_u_3.fbm2(p221.pools, p222 / v247.wavelength, p223 / v247.wavelength, 2, 0.5)
		v235 = v235 - v247.depth * v_u_4(v247.threshold, v247.full, v248) * v_u_4(0.2, 0.6, v240)
	end
	local v249 = nil
	local v250 = nil
	local v251 = v224.stream
	if v232 and (v234 < v232.half + 1.5 and (v235 < v232.level and v_u_6.plateau(p221, p222, p223) > 0.97)) then
		v249 = v232.level
		v250 = "creek"
	elseif v227 < 1.02 and v235 < v225 then
		if v224.lake.frozen then
			v235 = v225
			v250 = "ice"
		else
			v249 = v225
			v250 = "lake"
		end
	elseif v251 and (v228 < v251.half + 2 and v235 < v225) then
		v249 = v225
		v250 = "stream"
	elseif v240 > 0.25 and v235 < v225 then
		v249 = v225
		v250 = "marsh"
	elseif v227 < 1.12 and v235 < v225 + v224.lake.beach + 1.4 then
		v250 = "lake"
	elseif v251 and v228 < v251.half + 3 then
		v250 = "stream"
	elseif v240 > 0.25 then
		v250 = "marsh"
	elseif v232 and v234 < v232.half + 3 then
		v250 = "creek"
	elseif v229 >= 0.5 then
		v250 = "wash"
	elseif v230 >= 0.5 then
		v250 = "run"
	end
	local v252 = 0
	if v249 == nil then
		local v253 = v224.path
		for v254, v255 in p221.paths do
			local v256 = p221.pathHalf[v254]
			local v257 = v_u_1.distance(v255, p222, p223)
			if v257 >= v256 + v253.edge then
				continue
			end
			local v258 = 1 - v_u_4(v256, v256 + v253.edge, v257)
			if v252 >= v258 then
				continue
			end
			v252 = v258
		end
		v235 = v235 - v253.sink * v252
	end
	return v235, v249, v252, v250
end
function v_u_6.at(p259, p260, p261) -- name: at
	-- upvalues: (copy) v_u_6
	return v_u_6.column(p259, p260, p261)
end
function v_u_6.water(p262, p263, p264) -- name: water
	-- upvalues: (copy) v_u_6
	local _, v265 = v_u_6.column(p262, p263, p264)
	return v265
end
return v_u_6