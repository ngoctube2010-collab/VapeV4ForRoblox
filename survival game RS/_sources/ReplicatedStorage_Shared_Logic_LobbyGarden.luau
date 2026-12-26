local v_u_1 = require("../Config/Gym")
local v_u_2 = require("../Config/Range")
local v_u_3 = require("../Config/Leaderboard")
local v_u_4 = require("./Leaderboard")
local v_u_5 = require("./LobbyLayout")
local v_u_6 = require("./Noise")
local v_u_7 = require("./Rng")
local v_u_8 = require("./WardGeometry")
local v_u_9 = require("../Config/LobbyWinter")
local v_u_10 = require("../Config/Map/Looks")
local v_u_11 = {}
local v_u_12 = {}
local function v_u_24(p13) -- name: rimNoise
	-- upvalues: (copy) v_u_12, (copy) v_u_6
	local v14 = ("%*:%*"):format(p13.seed, p13.circle)
	local v15 = v_u_12[v14]
	if v15 then
		return v15
	end
	local v16 = v_u_6.new(p13.seed)
	local v17 = (1 / 0)
	local v18 = (-1 / 0)
	for v19 = 0, 719 do
		local v20 = v19 / 720 * 2 * 3.141592653589793
		local v21 = v_u_6.fbm2(v16, math.cos(v20) * p13.circle, math.sin(v20) * p13.circle, 2, 0.5)
		v17 = math.min(v17, v21)
		v18 = math.max(v18, v21)
	end
	local v22 = {
		["crest"] = v16,
		["surface"] = v_u_6.new(p13.seed + 1),
		["lo"] = v17
	}
	local v23 = v17 + 1e-6
	v22.hi = math.max(v18, v23)
	v_u_12[v14] = v22
	return v22
end
function v_u_11.rimHeight(p25, p26) -- name: rimHeight
	-- upvalues: (copy) v_u_24, (copy) v_u_6
	local v27 = p25.ground.rim
	local v28 = v_u_24(v27)
	local v29 = (v_u_6.fbm2(v28.crest, math.cos(p26) * v27.circle, math.sin(p26) * v27.circle, 2, 0.5) - v28.lo) / (v28.hi - v28.lo) * 2 - 1
	local v30 = math.clamp(v29, -1, 1)
	local v31 = v27.base + v27.amp * v30
	local v32 = v27.min
	local v33 = v27.max
	local v34 = math.clamp(v31, v32, v33)
	local v35 = v27.saddle
	local v36 = math.deg(p26)
	local v37 = math.abs(v36) - 90
	local v38 = math.abs(v37)
	if v38 < v35.halfDeg then
		local v39 = 1 - v38 / v35.halfDeg
		local v40 = math.clamp(v39, 0, 1)
		local v41 = v40 * v40 * (3 - v40 * 2)
		v34 = v34 + (v27.min - v34) * v41
	end
	return v34
end
local function v_u_54(p42, p43, p44) -- name: rimT
	local v45 = p42.ground.rim
	local v46 = p42.ground.perimeter
	local v47 = p42.fence.x + v45.foot
	local v48 = p42.fence.z + v45.foot
	local v49 = (math.abs(p43) - v47) / (v46.x - v47)
	local v50 = math.max(0, v49)
	local v51 = (math.abs(p44) - v48) / (v46.z - v48)
	local v52 = math.max(0, v51)
	if v50 <= 0 and v52 <= 0 then
		return 0
	end
	local v53 = (v50 ^ 4 + v52 ^ 4) ^ 0.25
	return math.min(1, v53)
end
function v_u_11.height(p55, p56, p57) -- name: height
	-- upvalues: (copy) v_u_54, (copy) v_u_24, (copy) v_u_11, (copy) v_u_6
	local v58 = p55.ground.slab
	local v59 = v58.at[2] + v58.size[2] / 2
	local v60 = v_u_54(p55, p56, p57)
	if v60 <= 0 then
		return v59
	end
	local v61 = p55.ground.rim
	local v62 = v_u_24(v61)
	local v63 = math.clamp(v60, 0, 1)
	local v64 = v63 * v63 * (3 - v63 * 2)
	local v65 = v_u_11.rimHeight(p55, (math.atan2(p57, p56)))
	local v66 = v61.noise.wavelength
	local v67 = v61.noise.amp
	local v68 = v_u_6.fbm2(v62.surface, p56 / v66, p57 / v66, 2, 0.5)
	return v59 + (v65 + v67 * math.clamp(v68, -1, 1)) * v64
end
function v_u_11.crests(p69, p70) -- name: crests
	-- upvalues: (copy) v_u_11
	local v71 = p69.ground.rim
	local v72 = p69.ground.perimeter
	local v73 = p69.garden.trees.perimeterGap
	local v74 = v71.crest.grid
	local v75 = (v72.x - v73) / v74
	local v76 = math.floor(v75)
	local v77 = (v72.z - v73) / v74
	local v78 = math.floor(v77)
	local v79 = {}
	for v80 = -v76, v76 do
		local v81 = {}
		for v82 = -v78, v78 do
			v81[v82] = v_u_11.height(p69, v80 * v74, v82 * v74)
		end
		v79[v80] = v81
	end
	local v83 = p69.ground.slab.at[2] + p69.ground.slab.size[2] / 2
	local v84 = {}
	for v85 = -v76, v76 do
		for v86 = -v78, v78 do
			local v87 = v79[v85][v86]
			if v87 <= v83 + 1e-6 then
				continue
			end
			local v88 = true
			for v89 = -1, 1 do
				for v90 = -1, 1 do
					local v91 = v79[v85 + v89]
					local v92
					if v91 then
						v92 = v91[v86 + v90]
					else
						v92 = nil
					end
					if v89 == 0 and v90 == 0 or (v92 == nil or v87 >= v92) then
						continue
					end
					v88 = false
				end
			end
			if not v88 then
				break
			end
			local v93 = {
				["x"] = v85 * v74,
				["y"] = v87,
				["z"] = v86 * v74
			}
			table.insert(v84, v93)
		end
	end
	table.sort(v84, function(p94, p95)
		if p94.y == p95.y then
			if p94.x == p95.x then
				return p94.z < p95.z
			else
				return p94.x < p95.x
			end
		else
			return p94.y > p95.y
		end
	end)
	local v96 = {}
	for _, v97 in v84 do
		if p70 <= #v96 then
			break
		end
		local v98 = true
		for _, v99 in v96 do
			local v100 = v99.x - v97.x
			local v101 = v99.z - v97.z
			if v100 * v100 + v101 * v101 >= v71.crest.apart * v71.crest.apart then
				continue
			end
			v98 = false
		end
		if not v98 then
			break
		end
		table.insert(v96, v97)
	end
	return v96
end
local function v_u_104(p102, p103) -- name: rectOf
	return {
		["x0"] = p102.at.x - p102.size.x / 2 - p103,
		["x1"] = p102.at.x + p102.size.x / 2 + p103,
		["z0"] = p102.at.z - p102.size.z / 2 - p103,
		["z1"] = p102.at.z + p102.size.z / 2 + p103
	}
end
local function v_u_109(p105, p106) -- name: bedRect
	local v107
	if p105.along == "x" then
		v107 = p105.length
	else
		v107 = p105.width
	end
	local v108
	if p105.along == "x" then
		v108 = p105.width
	else
		v108 = p105.length
	end
	return {
		["x0"] = p105.x - v107 / 2 - p106,
		["x1"] = p105.x + v107 / 2 + p106,
		["z0"] = p105.z - v108 / 2 - p106,
		["z1"] = p105.z + v108 / 2 + p106
	}
end
local function v_u_121(p110, p111, p112, p113, p114, p115, p116) -- name: bloom
	local v117 = p111.bloom
	local v118 = p111.cultivars[p112]
	local v119 = {
		["at"] = nil,
		["size"] = nil,
		["yaw"] = nil,
		["color"] = nil,
		["material"] = "SmoothPlastic",
		["group"] = nil,
		["at"] = {
			["x"] = p113,
			["y"] = p115 + v117.petalY,
			["z"] = p114
		},
		["size"] = {
			["x"] = v117.petal[1],
			["y"] = v117.petal[2],
			["z"] = v117.petal[3]
		},
		["yaw"] = v117.turnDeg,
		["color"] = v118.petal,
		["group"] = p116
	}
	table.insert(p110, v119)
	local v120 = {
		["at"] = nil,
		["size"] = nil,
		["yaw"] = 0,
		["color"] = nil,
		["material"] = "SmoothPlastic",
		["group"] = nil,
		["at"] = {
			["x"] = p113,
			["y"] = p115 + v117.coreY,
			["z"] = p114
		},
		["size"] = {
			["x"] = v117.core[1],
			["y"] = v117.core[2],
			["z"] = v117.core[3]
		},
		["color"] = v118.core,
		["group"] = p116
	}
	table.insert(p110, v120)
end
local function v_u_130(p122, p123) -- name: spaced
	local v124 = {}
	if p123 <= 0 then
		return v124
	end
	local v125 = p122 / p123 + 1e-9
	local v126 = math.floor(v125)
	local v127 = -(v126 - 1) * p123 / 2
	for v128 = 0, v126 - 1 do
		local v129 = v127 + v128 * p123
		table.insert(v124, v129)
	end
	return v124
end
local function v_u_190(p131, p132, p133, p134, p135, p136, p137, p138, p139, p140, p141, p142, p143, p144, p145, p146) -- name: planter
	-- upvalues: (copy) v_u_130
	local v147 = p131.planter
	local v148 = p131.flowers
	local v149 = {
		["at"] = nil,
		["size"] = nil,
		["yaw"] = 0,
		["color"] = nil,
		["material"] = nil,
		["group"] = nil,
		["at"] = {
			["x"] = p132,
			["y"] = (v147.kerb.height - v147.kerb.sink) / 2,
			["z"] = p133
		},
		["size"] = {
			["x"] = p134,
			["y"] = v147.kerb.height + v147.kerb.sink,
			["z"] = p135
		},
		["color"] = p137,
		["material"] = p138,
		["group"] = p143
	}
	table.insert(p144, v149)
	local v150 = v147.bed.inset
	local v151 = v147.kerb.height + 0.05
	local v152 = {
		["at"] = nil,
		["size"] = nil,
		["yaw"] = 0,
		["color"] = nil,
		["material"] = "Grass",
		["group"] = nil,
		["at"] = {
			["x"] = p132,
			["y"] = v151 - v147.bed.thick / 2,
			["z"] = p133
		},
		["size"] = {
			["x"] = p134 - 2 * v150,
			["y"] = v147.bed.thick,
			["z"] = p135 - 2 * v150
		},
		["color"] = p131.leaf,
		["group"] = p143
	}
	table.insert(p144, v152)
	local v153 = v147.strip
	local v154
	if p136 then
		v154 = p134
	else
		v154 = p135
	end
	local v155 = v154 - 2 * v150
	if p136 then
		p134 = p135
	end
	local v156 = p134 - 2 * v150
	local v157 = v156 / v148.band.width + 0.5
	local v158 = math.floor(v157)
	local v159 = v156 / math.max(1, v158)
	local v160 = v_u_130(v156, v159)
	local v161 = (#v160 + 1) / 2
	local v162 = v155 / v148.band.length + 0.5
	local v163 = math.floor(v162)
	local v164 = v155 / math.max(1, v163)
	local v165 = #v160 / 2
	local v166 = math.ceil(v165)
	for v167, v168 in v160 do
		local v169, v170 = p140(v167)
		local v171 = v153.rise
		local v172 = v167 - v161
		local v173 = v171 * (v161 - math.abs(v172))
		local v174 = {
			["at"] = nil,
			["size"] = nil,
			["yaw"] = 0,
			["color"] = nil,
			["material"] = "SmoothPlastic",
			["group"] = nil,
			["carpet"] = true
		}
		local v175
		if p136 then
			v175 = p132
		else
			v175 = p132 + v168
		end
		local v176 = v153.y + v173
		local v177
		if p136 then
			v177 = p133 + v168
		else
			v177 = p133
		end
		v174.at = {
			["x"] = v175,
			["y"] = v176,
			["z"] = v177
		}
		local v178
		if p136 then
			v178 = v155
		else
			v178 = v159 * v153.width
		end
		local v179 = v153.thick
		local v180
		if p136 then
			v180 = v159 * v153.width
		else
			v180 = v155
		end
		v174.size = {
			["x"] = v178,
			["y"] = v179,
			["z"] = v180
		}
		v174.color = v169
		v174.group = p143
		table.insert(p145, v174)
		if p141 <= 0 or (v167 - v166) % p141 ~= 0 then
			continue
		end
		local v181 = p142:int(0, 2)
		for _, v182 in v_u_130(v155, v164) do
			if v169 ~= v170 and p142:next() < 0.4 then
				local v183 = v181 + (p142:next() < 0.5 and -1 or 1)
				v181 = math.clamp(v183, 0, 2)
			end
			local v184 = {
				["model"] = p139
			}
			local v185
			if p136 then
				v185 = p132 + v182
			else
				v185 = p132 + v168
			end
			local v186 = v151 + v173
			local v187
			if p136 then
				v187 = p133 + v168
			else
				v187 = p133 + v182
			end
			v184.at = {
				["x"] = v185,
				["y"] = v186,
				["z"] = v187
			}
			v184.yaw = (p136 and 0 or 90) + (p142:next() < 0.5 and 180 or 0)
			v184.scale = {
				["x"] = v164 / v148.band.length,
				["y"] = 1 + p142:range(-v148.heightJitter, v148.heightJitter),
				["z"] = v159 / v148.band.width
			}
			local v188
			if v181 == 2 then
				v188 = v170
			else
				v188 = v169
			end
			v184.a = v188
			local v189
			if v181 == 0 then
				v189 = v169
			else
				v189 = v170
			end
			v184.b = v189
			v184.group = p143
			v184.thin = (v167 - v166) % 2 ~= 0
			table.insert(p146, v184)
		end
	end
end
local function v_u_196(p191, p192) -- name: weightedKind
	local v193 = {}
	for _, v194 in p192 do
		local v195 = v194.weight
		table.insert(v193, v195)
	end
	return p192[p191:weighted(v193)].kind
end
local function v_u_204(p197, p198, p199) -- name: fenceGap
	-- upvalues: (copy) v_u_5
	local v200 = (1 / 0)
	local v201 = {
		["x"] = nil,
		["y"] = 0,
		["z"] = nil,
		["x"] = p198,
		["z"] = p199
	}
	for _, v202 in p197 do
		local v203 = v_u_5.toRun
		v200 = math.min(v200, v203(v201, v202))
	end
	return v200
end
local function v_u_205() -- name: noPause end
function v_u_11.compute(p206, p207, p208) -- name: compute
	-- upvalues: (copy) v_u_205, (copy) v_u_5, (copy) v_u_7, (copy) v_u_190, (copy) v_u_8, (copy) v_u_121, (copy) v_u_11, (copy) v_u_196, (copy) v_u_104, (copy) v_u_109, (copy) v_u_1, (copy) v_u_4, (copy) v_u_3, (copy) v_u_204, (copy) v_u_2, (copy) v_u_9, (copy) v_u_10
	local v209 = p208 or v_u_205
	local v_u_210 = p206.garden
	local v211 = v_u_210.tiers[p207] or v_u_210.tiers.Mid
	local v212 = v_u_5.compute(p206)
	v209()
	local v_u_213 = {
		["tier"] = nil,
		["planters"] = nil,
		["carpets"] = nil,
		["flowers"] = nil,
		["wardBeds"] = nil,
		["wreath"] = nil,
		["wild"] = nil,
		["clumps"] = nil,
		["drifts"] = nil,
		["driftFeet"] = nil,
		["driftSizes"] = nil,
		["trees"] = nil,
		["outcrops"] = nil,
		["parts"] = 0,
		["budget"] = nil,
		["tier"] = not v_u_210.tiers[p207] and "Mid" or p207,
		["planters"] = {},
		["carpets"] = {},
		["flowers"] = {},
		["wardBeds"] = {},
		["wreath"] = {},
		["wild"] = {},
		["clumps"] = {},
		["drifts"] = {},
		["driftFeet"] = {},
		["driftSizes"] = {},
		["trees"] = {},
		["outcrops"] = {},
		["budget"] = v211.budget
	}
	local v214 = {
		["bloom"] = v_u_210.bloom,
		["cultivars"] = v_u_210.cultivars,
		["planter"] = v_u_210.planter,
		["flowers"] = v_u_210.flowers,
		["leaf"] = p206.colors.leaf
	}
	local v_u_215 = v_u_7.new(v_u_210.flowers.seed)
	local v216 = v_u_7.new(v_u_210.flowers.seed + 1)
	for v217, v218 in v_u_210.beds do
		local v219 = v218.along == "x"
		local v_u_220 = v_u_210.flowers.palettes[v218.palette]
		local v_u_221 = v_u_220.colors
		local v_u_222 = 0
		local function v228(_) -- name: colors
			-- upvalues: (ref) v_u_222, (copy) v_u_220, (copy) v_u_215, (copy) v_u_210, (copy) v_u_221
			local v223 = v_u_222
			local v224 = table.clone(v_u_220.weights)
			if v223 > 0 then
				v224[v223] = 0
			end
			local v225 = v_u_215:weighted(v224)
			v_u_222 = v225
			local v226
			if v_u_215:next() < v_u_210.flowers.mixShare then
				local v227 = table.clone(v_u_220.weights)
				if v225 > 0 then
					v227[v225] = 0
				end
				v226 = v_u_215:weighted(v227)
			else
				v226 = v225
			end
			return v_u_221[v225], v_u_221[v226]
		end
		local v229 = v_u_190
		local v230 = v218.x
		local v231 = v218.z
		local v232
		if v219 then
			v232 = v218.length
		else
			v232 = v218.width
		end
		local v233
		if v219 then
			v233 = v218.width
		else
			v233 = v218.length
		end
		v229(v214, v230, v231, v232, v233, v219, p206.colors.kerb, v_u_210.planter.kerb.material, v_u_220.model, v228, v211.flowerRows, v216, ("%*%*"):format(v218.group, v217), v_u_213.planters, v_u_213.carpets, v_u_213.flowers)
		v209()
	end
	local v234 = v_u_210.wardGarden
	local v235 = v234.size
	local v236 = v212.wardGarden.at.x
	local v237 = v212.wardGarden.at.z
	for v238, v239 in v_u_8.rects() do
		local v240 = v238 == #v_u_8.rects()
		local v241 = v239.w * v235
		local v242 = v239.h * v235
		local v243 = v236 + (v239.x + v239.w / 2 - 0.5) * v235
		local v244 = v237 + (v239.y + v239.h / 2 - 0.5) * v235
		local v245 = v_u_210.cultivars
		local v246
		if v240 then
			v246 = v234.eye
		else
			v246 = v234.arms
		end
		local v_u_247 = v245[v246].petal
		v_u_190(v214, v243, v244, v241, v242, v242 <= v241, v234.kerb, v234.kerbMaterial, v234.model, function()
			-- upvalues: (copy) v_u_247
			return v_u_247, v_u_247
		end, v211.flowerRows, v216, "ward", v_u_213.wardBeds, v_u_213.wardBeds, v_u_213.flowers)
		v209()
	end
	if v211.wreath then
		local v248 = v_u_210.wreath
		local v249 = v212.pedestal
		for v250 = 0, v248.count - 1 do
			local v251 = 6.283185307179586 * v250 / v248.count
			v_u_121(v_u_213.wreath, v214, v248.cultivars[v250 % #v248.cultivars + 1], v249.at.x + math.cos(v251) * v248.radius, v249.at.z + math.sin(v251) * v248.radius, v248.y + 0.2 - v_u_210.bloom.petalY, "wreath")
		end
		v209()
	end
	local v_u_252 = v_u_210.trees
	local v253 = v_u_7.new(v_u_252.seed)
	local v254 = v211.corners
	local v255 = #v_u_252.corners.at
	local v256 = {}
	for v257 = 1, math.min(v254, v255) do
		local v258 = v_u_252.corners.at[v257]
		local v259 = {
			["kind"] = nil,
			["x"] = nil,
			["y"] = nil,
			["z"] = nil,
			["yaw"] = nil,
			["scale"] = nil,
			["tint"] = nil,
			["corner"] = true,
			["kind"] = v_u_252.corners.kind,
			["x"] = v258[1],
			["y"] = v_u_11.height(p206, v258[1], v258[2]),
			["z"] = v258[2],
			["yaw"] = v253:range(0, 360),
			["scale"] = v_u_252.corners.scale,
			["tint"] = v_u_252.tint
		}
		table.insert(v256, v259)
	end
	local v260 = p206.ground.perimeter
	local v261 = v260.x - v_u_252.perimeterGap
	local v262 = v260.z - v_u_252.perimeterGap
	local v263 = p206.fence.x + v_u_252.fenceGap
	local v264 = p206.fence.z + v_u_252.fenceGap
	if v211.outcrops > 0 then
		for _, v265 in v_u_11.crests(p206, v211.outcrops) do
			local v266 = v_u_213.outcrops
			local v267 = {
				["kind"] = nil,
				["x"] = nil,
				["y"] = nil,
				["z"] = nil,
				["yaw"] = nil,
				["scale"] = 1,
				["tint"] = nil,
				["kind"] = v_u_252.outcrop,
				["x"] = v265.x,
				["y"] = v265.y,
				["z"] = v265.z,
				["yaw"] = v253:range(0, 360),
				["tint"] = v_u_252.tint
			}
			table.insert(v266, v267)
		end
	end
	local v_u_268 = {}
	local v269 = 0
	local function v278(p270, p271) -- name: clear
		-- upvalues: (copy) v_u_268, (copy) v_u_252, (copy) v_u_213
		for _, v272 in v_u_268 do
			local v273 = v272.x - p270
			local v274 = v272.z - p271
			if v273 * v273 + v274 * v274 >= v_u_252.spacing * v_u_252.spacing then
				continue
			end
			return false
		end
		for _, v275 in v_u_213.outcrops do
			local v276 = v275.x - p270
			local v277 = v275.z - p271
			if v276 * v276 + v277 * v277 >= v_u_252.spacing * v_u_252.spacing then
				continue
			end
			return false
		end
		return true
	end
	while #v_u_268 < v211.trees and v269 < v211.trees * 60 do
		v269 = v269 + 1
		v209()
		local v279 = v253:range(-v261, v261)
		local v280 = v253:range(-v262, v262)
		if v263 > math.abs(v279) and v264 > math.abs(v280) or not v278(v279, v280) then
			continue
		end
		local v281 = {
			["kind"] = v_u_196(v253, v_u_252.kinds),
			["x"] = v279,
			["y"] = v_u_11.height(p206, v279, v280),
			["z"] = v280,
			["yaw"] = v253:range(0, 360),
			["scale"] = v253:range(v_u_252.scale[1], v_u_252.scale[2]),
			["tint"] = v_u_252.tint
		}
		table.insert(v_u_268, v281)
	end
	for _, v282 in v_u_268 do
		local v283 = v_u_213.trees
		table.insert(v283, v282)
	end
	for _, v284 in v256 do
		local v285 = v_u_213.trees
		table.insert(v285, v284)
	end
	local v_u_286 = v_u_210.wild
	local v287 = v_u_7.new(v_u_286.seed)
	local v_u_288 = v212.fence.runs
	local v_u_289 = { v_u_104(v212.plaza, 0.6), (v_u_104(v212.approach, 0.6)) }
	for _, v290 in v_u_210.beds do
		local v291 = v_u_109(v290, 0.6)
		table.insert(v_u_289, v291)
	end
	local v292 = v_u_1.zone
	local v293 = {
		["x0"] = v292.x0 - 1,
		["x1"] = v292.x1 + 1,
		["z0"] = v292.z0 - 1,
		["z1"] = v292.z1 + 1
	}
	table.insert(v_u_289, v293)
	local v294 = v_u_104(v_u_4.layout(v_u_3.board).bounds, 1)
	table.insert(v_u_289, v294)
	for _, v295 in v212.reserved do
		local v296 = v_u_104(v295.box, 1)
		table.insert(v_u_289, v296)
	end
	local v297 = {}
	for _, v298 in v212.terrace.panels do
		table.insert(v297, v298)
	end
	for _, v299 in v212.terrace.returns do
		table.insert(v297, v299)
	end
	for _, v300 in v212.gantry.legs do
		table.insert(v297, v300)
	end
	for _, v301 in v212.gate.pylons do
		table.insert(v297, v301)
	end
	for _, v302 in v212.billboards do
		for _, v303 in v302.supports do
			table.insert(v297, v303)
		end
	end
	for _, v304 in v212.crates do
		local v305 = {
			["at"] = v304.at,
			["size"] = {
				["x"] = v304.size * 1.42,
				["y"] = v304.size,
				["z"] = v304.size * 1.42
			}
		}
		table.insert(v297, v305)
	end
	for _, v306 in v297 do
		local v307 = v_u_104(v306, 1)
		table.insert(v_u_289, v307)
	end
	local function v_u_315(p308, p309) -- name: free
		-- upvalues: (copy) v_u_289, (copy) v_u_213, (ref) v_u_204, (copy) v_u_288, (copy) v_u_286
		for _, v310 in v_u_289 do
			local v311
			if v310.x0 <= p308 and (p308 <= v310.x1 and v310.z0 <= p309) then
				v311 = p309 <= v310.z1
			else
				v311 = false
			end
			if not v311 then
				continue
			end
			return false
		end
		for _, v312 in v_u_213.trees do
			local v313 = v312.x - p308
			local v314 = v312.z - p309
			if v313 * v313 + v314 * v314 >= 16 then
				continue
			end
			return false
		end
		return v_u_204(v_u_288, p308, p309) >= v_u_286.fenceGap
	end
	local v316 = v211.wild * v_u_286.lawnShare + 0.5
	local v317 = math.floor(v316)
	local v_u_318 = p206.fence.x
	local v_u_319 = p206.fence.z
	local v320 = 0
	local v321 = 0
	while v320 < v211.wild and v321 < v211.wild * 80 do
		v321 = v321 + 1
		v209()
		local v322, v323
		if v320 < v317 then
			v322 = v287:range(-v_u_318, v_u_318)
			v323 = v287:range(-v_u_319, v_u_319)
		else
			local v324 = v287:range(0, 6.283185307179586)
			local v325 = v_u_286.radius
			local v326 = v287:next()
			local v327 = v325 * math.sqrt(v326)
			v322 = math.cos(v324) * v327
			v323 = math.sin(v324) * v327
			if math.abs(v322) <= v_u_318 and math.abs(v323) <= v_u_319 then
				continue
			end
		end
		if not v_u_315(v322, v323) then
			continue
		end
		v320 = v320 + 1
		local v328 = v_u_11.height(p206, v322, v323)
		local v329 = v287:range(0, 360)
		local v330 = v_u_286.tuft
		local v331 = v_u_213.clumps
		table.insert(v331, {
			["x"] = v322,
			["y"] = v328,
			["z"] = v323
		})
		local v332 = v_u_213.wild
		local v333 = {
			["at"] = nil,
			["size"] = nil,
			["yaw"] = nil,
			["color"] = nil,
			["material"] = "Grass",
			["group"] = "wild",
			["at"] = {
				["x"] = v322,
				["y"] = v328 + v330[2] / 2,
				["z"] = v323
			},
			["size"] = {
				["x"] = v330[1],
				["y"] = v330[2],
				["z"] = v330[3]
			},
			["yaw"] = v329,
			["color"] = p206.colors.leaf
		}
		table.insert(v332, v333)
		local v334
		if v287:next() < v_u_286.cultivarShare then
			local v335 = { "WHITE", "RED", "AMBER" }
			v334 = v_u_210.cultivars[v335[v287:int(1, #v335)]].petal
		else
			v334 = v_u_286.wildColors[v287:int(1, #v_u_286.wildColors)]
		end
		local v336 = math.rad(v329)
		for v337 = 1, v_u_286.blooms do
			local v338 = v337 % 2 == 1 and -0.45 or 0.45
			local v339 = math.cos(v336) * v338
			local v340 = -math.sin(v336) * v338
			local v341 = v_u_213.wild
			local v342 = {
				["at"] = nil,
				["size"] = nil,
				["yaw"] = nil,
				["color"] = nil,
				["material"] = "SmoothPlastic",
				["group"] = "wild",
				["at"] = {
					["x"] = v322 + v339,
					["y"] = v328 + v330[2] + v_u_286.bloom[2] / 2 + v337 * 0.05,
					["z"] = v323 + v340
				},
				["size"] = {
					["x"] = v_u_286.bloom[1],
					["y"] = v_u_286.bloom[2],
					["z"] = v_u_286.bloom[3]
				},
				["yaw"] = v329 + 45,
				["color"] = v334
			}
			table.insert(v341, v342)
		end
	end
	local v_u_343 = v_u_210.drifts
	local v344 = v_u_7.new(v_u_343.seed)
	local v345 = v_u_2
	local v346 = v_u_343.rangeGap
	local v347 = {
		["x0"] = v345.zone.x0,
		["x1"] = v345.zone.x1,
		["z0"] = v345.zone.z0,
		["z1"] = v345.zone.z1
	}
	for _, v348 in v345.targets do
		local v349 = v347.x0
		local v350 = v348.x - v348.radius
		v347.x0 = math.min(v349, v350)
		local v351 = v347.x1
		local v352 = v348.x + v348.radius
		v347.x1 = math.max(v351, v352)
		local v353 = v347.z0
		local v354 = v345.lane.line.z - v348.distance - v348.radius
		v347.z0 = math.min(v353, v354)
	end
	local v355 = v345.sign
	local v356 = v355.board.width / 2
	local v_u_357 = {
		{
			["x0"] = v347.x0 - v346,
			["x1"] = v347.x1 + v346,
			["z0"] = v347.z0 - v346,
			["z1"] = v347.z1 + v346
		},
		{
			["x0"] = v355.at[1] - v356 - v346,
			["x1"] = v355.at[1] + v356 + v346,
			["z0"] = v355.at[2] - v356 - v346,
			["z1"] = v355.at[2] + v356 + v346
		}
	}
	local v358 = v211.drifts * v_u_343.lawnShare + 0.5
	local v359 = math.floor(v358)
	local v360 = {
		2 * v_u_318,
		2 * v_u_318,
		2 * v_u_319,
		2 * v_u_319
	}
	local v361 = 0
	local v362 = 0
	local function v372(p363, p364, p365) -- name: driftFree
		-- upvalues: (copy) v_u_315, (copy) v_u_357, (copy) v_u_318, (copy) v_u_319, (copy) v_u_343
		if not v_u_315(p363, p364) then
			return false
		end
		for _, v366 in v_u_357 do
			local v367
			if v366.x0 <= p363 and (p363 <= v366.x1 and v366.z0 <= p364) then
				v367 = p364 <= v366.z1
			else
				v367 = false
			end
			if not v367 then
				continue
			end
			return false
		end
		local v368 = math.abs(p363) - v_u_318
		local v369 = math.abs(p364) - v_u_319
		local v370 = math.max(v368, v369, 0)
		if p365 then
			return v370 <= 0
		end
		if v370 <= 0 or v_u_343.outMost < v370 then
			return false
		end
		local v371
		if v_u_318 < p363 then
			v371 = math.abs(p364) < v_u_343.gateGap
		else
			v371 = false
		end
		return not v371
	end
	while true do
		if v361 >= v211.drifts or v362 >= v211.drifts * 80 then
			local v_u_373 = v_u_252.partsEach
			local v374 = 1 + v_u_286.blooms
			local function v383() -- name: total
				-- upvalues: (copy) v_u_213, (copy) v_u_210, (copy) v_u_373, (ref) v_u_9, (ref) v_u_10
				local v375 = #v_u_213.planters + #v_u_213.carpets + #v_u_213.flowers * v_u_210.flowers.partsEach + #v_u_213.wardBeds + #v_u_213.wreath + #v_u_213.wild + #v_u_213.drifts + #v_u_213.outcrops * v_u_373
				local v376 = 0
				for _, v377 in v_u_213.trees do
					local v378 = v377.kind
					local v379 = v_u_373
					local v380
					if v378 then
						v380 = v_u_9.dressing.trees[v378]
					else
						v380 = nil
					end
					local v381
					if v380 then
						v381 = v_u_10.snow[v380]
					else
						v381 = nil
					end
					local v382
					if v381 and v378 then
						v382 = v381.tiers[v378]
					else
						v382 = nil
					end
					v376 = v376 + (v379 + (v382 and #v382 or 0))
				end
				return v375 + v376
			end
			while v383() > v_u_213.budget and #v_u_213.driftSizes > 0 do
				for _ = 1, table.remove(v_u_213.driftSizes) do
					table.remove(v_u_213.driftFeet)
					for _ = 1, v374 do
						table.remove(v_u_213.drifts)
					end
				end
			end
			while v383() > v_u_213.budget and #v_u_213.clumps > 0 do
				table.remove(v_u_213.clumps)
				for _ = 1, v374 do
					table.remove(v_u_213.wild)
				end
			end
			while v383() > v_u_213.budget and (#v_u_213.trees > 0 and not v_u_213.trees[1].corner) do
				table.remove(v_u_213.trees, 1)
			end
			v_u_213.parts = v383()
			return v_u_213
		end
		v362 = v362 + 1
		v209()
		local v384 = v361 < v359
		local v385, v386
		if v384 then
			v385 = v344:range(-v_u_318, v_u_318)
			v386 = v344:range(-v_u_319, v_u_319)
		else
			local v387 = v344:weighted(v360)
			local v388 = v344:range(v_u_343.band[1], v_u_343.band[2])
			if v387 <= 2 then
				v385 = v344:range(-v_u_318 - v388, v_u_318 + v388)
				if v387 == 1 then
					v386 = -v_u_319 - v388
				else
					v386 = v_u_319 + v388
				end
			else
				v386 = v344:range(-v_u_319 - v388, v_u_319 + v388)
				if v387 == 3 then
					v385 = -v_u_318 - v388
				else
					v385 = v_u_318 + v388
				end
			end
		end
		if not v372(v385, v386, v384) then
			continue
		end
		local v389 = v344:int(v_u_343.clumps[1], v_u_343.clumps[2])
		local v390 = v_u_286.wildColors[v344:int(1, #v_u_286.wildColors)]
		local v391 = {}
		for _ = 1, v389 * 6 do
			if v389 <= #v391 then
				break
			end
			local v392 = v344:range(0, 6.283185307179586)
			local v393 = v_u_343.spread
			local v394 = v344:next()
			local v395 = v393 * math.sqrt(v394)
			local v396 = v385 + math.cos(v392) * v395
			local v397 = v386 + math.sin(v392) * v395
			local v398 = v372(v396, v397, v384)
			for _, v399 in v391 do
				if not v398 or (v399.x - v396) ^ 2 + (v399.z - v397) ^ 2 >= v_u_343.apart * v_u_343.apart then
					continue
				end
				v398 = false
			end
			if not v398 then
				break
			end
			local v400 = {
				["x"] = v396,
				["y"] = v_u_11.height(p206, v396, v397),
				["z"] = v397
			}
			table.insert(v391, v400)
		end
		if #v391 < v_u_343.clumps[1] then
			break
		end
		v361 = v361 + 1
		local v401 = v_u_213.driftSizes
		local v402 = #v391
		table.insert(v401, v402)
		for v403, v404 in v391 do
			local v405 = v344:range(0, 360)
			local v406 = (v403 - 1) % 3 * 0.02
			local v407
			if v344:next() < v_u_343.mixShare then
				local v408 = { "WHITE", "RED", "AMBER" }
				if v344:next() < 0.5 then
					v407 = v_u_286.wildColors[v344:int(1, #v_u_286.wildColors)]
				else
					v407 = v_u_210.cultivars[v408[v344:int(1, #v408)]].petal
				end
			else
				v407 = v390
			end
			local v409 = v_u_286.tuft
			local v410 = v_u_213.driftFeet
			table.insert(v410, v404)
			local v411 = v_u_213.drifts
			local v412 = {
				["at"] = nil,
				["size"] = nil,
				["yaw"] = nil,
				["color"] = nil,
				["material"] = "Grass",
				["group"] = "drift",
				["at"] = {
					["x"] = v404.x,
					["y"] = v404.y + v409[2] / 2,
					["z"] = v404.z
				},
				["size"] = {
					["x"] = v409[1],
					["y"] = v409[2],
					["z"] = v409[3]
				},
				["yaw"] = v405,
				["color"] = p206.colors.leaf
			}
			table.insert(v411, v412)
			local v413 = math.rad(v405)
			for v414 = 1, v_u_286.blooms do
				local v415 = v414 % 2 == 1 and -0.45 or 0.45
				local v416 = math.cos(v413) * v415
				local v417 = -math.sin(v413) * v415
				local v418 = v_u_213.drifts
				local v419 = {
					["at"] = nil,
					["size"] = nil,
					["yaw"] = nil,
					["color"] = nil,
					["material"] = "SmoothPlastic",
					["group"] = "drift",
					["at"] = {
						["x"] = v404.x + v416,
						["y"] = v404.y + v409[2] + v_u_286.bloom[2] / 2 + v414 * 0.06 + v406,
						["z"] = v404.z + v417
					},
					["size"] = {
						["x"] = v_u_286.bloom[1],
						["y"] = v_u_286.bloom[2],
						["z"] = v_u_286.bloom[3]
					},
					["yaw"] = v405 + 45,
					["color"] = v407
				}
				table.insert(v418, v419)
			end
		end
	end
end
return v_u_11