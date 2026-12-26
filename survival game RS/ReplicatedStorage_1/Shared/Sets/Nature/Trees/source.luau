local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Map.Build)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_5 = require(script.Parent.Prims)
local v_u_6 = {
	["TAG"] = "SetDressTree"
}
local v_u_7 = v_u_4.nature.dressed.kinds
local v_u_8 = {
	["Bush"] = {
		["Leaves"] = true
	},
	["Fern"] = {
		["Blades"] = true
	},
	["DesertScrub"] = {
		["Leaves"] = true
	}
}
local v_u_9 = {
	["DesertScrub"] = 0.3
}
local v_u_10 = {
	["CactusSapling"] = 1
}
local v_u_11 = {
	["Canopy"] = "Grass",
	["Leaves"] = "Grass",
	["Moss"] = "Grass",
	["Blades"] = "Grass",
	["Stalks"] = "Grass",
	["Stone"] = "Slate",
	["Crust"] = "Salt"
}
local v_u_12 = {
	["Trunk"] = true,
	["Stone"] = true,
	["Bark"] = true,
	["Stem"] = true,
	["Barrel"] = true,
	["Pads"] = true,
	["Crust"] = true
}
local v_u_13 = {
	["BirchM"] = true,
	["Bush"] = true,
	["DeadTree"] = true,
	["GreatOak"] = true,
	["OakL"] = true,
	["OakM"] = true,
	["OakS"] = true,
	["PineL"] = true,
	["PineM"] = true,
	["PineS"] = true,
	["WillowL"] = true,
	["WillowM"] = true,
	["WillowS"] = true,
	["PalmL"] = true,
	["PalmM"] = true,
	["Kapok"] = true,
	["Redwood"] = true,
	["Acacia"] = true,
	["Cactus"] = true,
	["DesertScrub"] = true
}
local v_u_14 = {
	["BoulderL"] = 1.2,
	["BoulderM"] = 0.8,
	["BoulderS"] = 0.5,
	["Stump"] = 0.2,
	["Outcrop"] = 1.4,
	["Flowers"] = 0,
	["CactusStump"] = 0.2,
	["SaltCrustL"] = 0,
	["SaltCrustM"] = 0,
	["SaltCrustS"] = 0,
	["BonePile"] = 0.1
}
local v_u_15 = {
	["Log"] = 3,
	["HayBale"] = 3,
	["Crate"] = 3,
	["Rubble"] = 3,
	["Flowers"] = 4,
	["Outcrop"] = 5,
	["Reeds"] = 3
}
local v_u_16 = {
	"#E8C547",
	"#F2EEE4",
	"#D9534F",
	"#9C6ADE",
	"#F08A3C"
}
function v_u_6.stick(p17, p18) -- name: stick
	-- upvalues: (copy) v_u_4
	local v19 = v_u_4.nature
	local v20 = p17.X
	local v21 = p17.Y
	local v22 = p17.Z
	local v23 = math.max(v20, v21, v22)
	if v23 < v19.stickFrom then
		return p17
	end
	local v24 = v19.minStick * p18
	local v25 = p17.X
	if v25 ~= v23 then
		v25 = math.max(v25, v24)
	end
	local v26 = p17.Y
	if v26 ~= v23 then
		v26 = math.max(v26, v24)
	end
	local v27 = p17.Z
	if v27 ~= v23 then
		v27 = math.max(v27, v24)
	end
	return Vector3.new(v25, v26, v27)
end
function v_u_6.dressed(p28) -- name: dressed
	-- upvalues: (copy) v_u_7
	return v_u_7[p28]
end
function v_u_6.meshMaterials(p29) -- name: meshMaterials
	-- upvalues: (copy) v_u_5, (copy) v_u_7, (copy) v_u_11
	local v30 = {}
	local v31 = v_u_5[p29]
	if v31 then
		for _, v32 in v31.prims do
			local v33 = v32.part
			local v34 = v_u_7[p29]
			local v35 = v32.part
			local v36
			if v34 and v34.materials then
				v36 = v34.materials[v35]
			else
				v36 = nil
			end
			v30[v33] = v36 or (v_u_11[v35] or "SmoothPlastic")
		end
	end
	return v30
end
function v_u_6.parts(p37, p38) -- name: parts
	-- upvalues: (copy) v_u_15, (copy) v_u_5, (copy) v_u_4, (copy) v_u_8, (copy) v_u_10
	local v39 = v_u_15[p37]
	if v39 then
		return v39
	end
	local v40 = v_u_5[p37]
	if v40 == nil then
		return 0
	end
	local v41
	if p38 then
		v41 = v_u_4.rocks[p38]
	else
		v41 = nil
	end
	local v42 = 0
	for _, v43 in v40.prims do
		local v44 = v_u_8[p37]
		local v45
		if v44 and not v44[v43.part] then
			v45 = false
		else
			local v46 = v41 and not v41.moss
			if v46 then
				v46 = v43.part == "Moss"
			end
			v45 = not v46
		end
		if not v45 then
			continue
		end
		v42 = v42 + 1
	end
	local v47 = v_u_10[p37] or v42
	local v48 = math.min(v42, v47)
	local v49
	if p38 then
		v49 = v_u_4.snow[p38]
	else
		v49 = nil
	end
	local v50
	if v49 then
		v50 = v49.tiers[p37]
	else
		v50 = nil
	end
	return v48 + (v50 and #v50 or 0)
end
local function v_u_105(p51, p52, p53, p54, p55, p56, p57, p58) -- name: fromPrims
	-- upvalues: (copy) v_u_5, (copy) v_u_10, (copy) v_u_8, (copy) v_u_12, (copy) v_u_2, (copy) v_u_9, (copy) v_u_11, (copy) v_u_3, (copy) v_u_6
	local v59 = v_u_5[p53]
	local v60 = {}
	local v61
	if p58 then
		v61 = p58.tiers[p53]
	else
		v61 = nil
	end
	for _, v62 in v61 or {} do
		v60[v62] = true
	end
	local v63 = 0
	local v64 = v_u_10[p53] or (1 / 0)
	local v65
	if p56 then
		v65 = p56.trunk
	else
		v65 = nil
	end
	local v66 = 0
	local v67 = false
	local v68 = 0
	for _, v69 in v59.prims do
		v63 = v63 + 1
		local v70 = v_u_8[p53]
		local v71
		if v70 and not v70[v69.part] then
			v71 = false
		else
			local v72 = p57 and not p57.moss
			if v72 then
				v72 = v69.part == "Moss"
			end
			v71 = not v72
		end
		if not v71 then
			continue
		end
		v68 = v68 + 1
		if v64 < v68 then
			break
		end
		local v73 = v69.cf
		local v74
		if #v73 >= 12 then
			v74 = CFrame.new(v73[1] * p54, v73[2] * p54, v73[3] * p54, v73[4], v73[5], v73[6], v73[7], v73[8], v73[9], v73[10], v73[11], v73[12])
		else
			v74 = CFrame.new(v73[1] * p54, v73[2] * p54, v73[3] * p54)
		end
		local v75
		if v69.tint == "Foliage" then
			v75 = p55.foliage
		elseif v69.tint == "Trunk" then
			v75 = p55.trunk
		else
			v75 = nil
		end
		local v76
		if v_u_12[v69.part] == true then
			local v77 = v69.size[1]
			local v78 = v69.size[2]
			local v79 = v69.size[3]
			v76 = math.max(v77, v78, v79) >= v_u_2.decorMax
		else
			v76 = false
		end
		local v80 = v69.size[1]
		local v81 = v69.size[2]
		local v82 = v69.size[3]
		local v83 = Vector3.new(v80, v81, v82)
		local v84 = v_u_9[p53]
		local v85 = v73[2] - v69.size[2] / 2 + (v84 or 0)
		if v84 and (#v73 < 12 and v85 > 0) then
			local v86 = v83.X
			local v87 = v83.Y + v85
			local v88 = v83.Z
			v83 = Vector3.new(v86, v87, v88)
			v74 = CFrame.new(v73[1] * p54, (v73[2] - v85 / 2) * p54, v73[3] * p54)
		end
		if v65 and (v69.part == "Trunk" and not v67) then
			local v89 = v83.Y
			v83 = Vector3.new(v65, v89, v65)
			v67 = true
		end
		local v90 = v59.colors[v69.color]
		local v91 = v69.part
		local v92
		if p56 and p56.materials then
			v92 = p56.materials[v91]
		else
			v92 = nil
		end
		local v93 = v92 or (v_u_11[v91] or "SmoothPlastic")
		if p57 and v69.part == "Stone" then
			v66 = v66 + 1
			v90 = p57.stone[(v66 - 1) % #p57.stone + 1]
			v93 = p57.material
		end
		local v94 = v_u_3.color(v90)
		if v75 ~= nil then
			local v95 = v_u_3.color(v75)
			v94 = Color3.new(v94.R * v95.R, v94.G * v95.G, v94.B * v95.B)
		end
		if p57 and (p57.cap and v69.part == "Moss") then
			v94 = v_u_3.color(p57.cap)
			v93 = p57.capMaterial or v93
		end
		local v96 = {
			["rgb"] = v94,
			["material"] = v93,
			["decor"] = not v76,
			["shadow"] = v76 or v69.part == "Canopy"
		}
		local v97 = p52 * v74
		local v98 = v_u_6.stick(v83 * p54, p54)
		if v69.shape == "Wedge" then
			v_u_3.wedge(p51, v69.part, v97, v98, "stone", v96)
		else
			v96.shape = v69.shape
			v_u_3.part(p51, v69.part, v97, v98, "stone", v96)
		end
		if not (p58 and v60[v63]) then
			continue
		end
		local v99 = (v83.Y * p54 + p58.thick * p54) / 2 - p58.sink * p54
		local v100 = v_u_3.part
		local v101 = v97 * CFrame.new(0, v99, 0)
		local v102 = v83.X * p58.inset
		local v103 = p58.thick
		local v104 = v83.Z * p58.inset
		v100(p51, "Snow", v101, Vector3.new(v102, v103, v104) * p54, "stone", {
			["rgb"] = nil,
			["material"] = nil,
			["decor"] = true,
			["shadow"] = false,
			["rgb"] = v_u_3.color(p58.color),
			["material"] = p58.material
		}):SetAttribute("SetDressKeep", true)
	end
end
local function v_u_145(p_u_106, p107, p_u_108, p_u_109) -- name: reeds
	-- upvalues: (copy) v_u_4, (copy) v_u_3
	local v_u_110 = v_u_4.nature.reeds
	local function v127(p111, p112, p113, p114) -- name: stalk
		-- upvalues: (copy) v_u_110, (copy) p_u_108, (ref) v_u_3, (copy) p_u_106, (copy) p_u_109
		local v115 = v_u_110.thin
		local v116 = p113[1] * p_u_108
		local v117 = math.max(v115, v116)
		local v118 = v_u_3.part
		local v119 = p_u_106
		local v120 = p113[2] * p_u_108
		local v121 = Vector3.new(v117, v120, v117)
		local v122 = "moss"
		local v123 = {
			["rgb"] = nil,
			["material"] = "SmoothPlastic",
			["decor"] = true,
			["shadow"] = false
		}
		local v124 = p_u_109.foliage
		local v125 = v_u_3.color(p114)
		if v124 ~= nil then
			local v126 = v_u_3.color(v124)
			v125 = Color3.new(v125.R * v126.R, v125.G * v126.G, v125.B * v126.B)
		end
		v123.rgb = v125
		return v118(v119, p111, p112, v121, v122, v123)
	end
	local v128 = v_u_110.stalkA
	local v129 = p107 * CFrame.new(0, v128.y * p_u_108, 0)
	local v130 = CFrame.Angles
	local v131 = v128.roll
	local v132 = v127("StalkA", v129 * v130(0, 0, (math.rad(v131))), v128.size, v_u_110.stalkTint)
	local v133 = v_u_110.stalkB
	local v134 = p107 * CFrame.new(v133.at[1] * p_u_108, v133.at[2] * p_u_108, v133.at[3] * p_u_108)
	local v135 = CFrame.Angles
	local v136 = v133.pitch
	local v137 = math.rad(v136)
	local v138 = v133.roll
	v127("StalkB", v134 * v135(v137, 0, (math.rad(v138))), v133.size, v_u_110.stalkBTint)
	local v139 = v_u_110.head
	local v140 = v_u_3.part
	local v141 = v132.CFrame * CFrame.new(0, v139.y * p_u_108, 0)
	local v142 = v139.size[1]
	local v143 = v139.size[2]
	local v144 = v139.size[3]
	v140(p_u_106, "Head", v141, Vector3.new(v142, v143, v144) * p_u_108, "moss", {
		["color"] = nil,
		["material"] = "SmoothPlastic",
		["decor"] = true,
		["shadow"] = false,
		["color"] = v139.color
	})
end
local function v_u_177(p146, p147, p148, p149, p150, p151, p152) -- name: custom
	-- upvalues: (copy) v_u_3, (copy) v_u_145, (copy) v_u_16
	local v153
	if p152 == nil then
		v153 = false
	else
		v153 = p152.cap ~= nil
	end
	if p148 == "Reeds" then
		v_u_145(p146, p147, p149, p150)
		return
	elseif p148 == "Log" then
		local v154 = p147 * CFrame.new(0, p149 * 0.9, 0) * CFrame.Angles(0, 0, p151 and 0 or 0.06981317007977318)
		v_u_3.part(p146, "Log", v154, Vector3.new(11, 1.8, 1.8) * p149, "log")
		v_u_3.part(p146, "Cut", v154 * CFrame.new(p149 * 5.55, 0, 0), Vector3.new(0.12, 1.5, 1.5) * p149, "woodLight", {
			["decor"] = true
		})
		local v155 = v_u_3.part
		local v156 = "Moss"
		local v157 = v154 * CFrame.new(p149 * -1.5, p149 * 0.9, 0)
		local v158 = Vector3.new(4, 0.3, 1.4) * p149
		local v159 = "moss"
		local v160 = {
			["decor"] = true,
			["shadow"] = false
		}
		if p152 and p152.cap then
			v160.rgb = v_u_3.color(p152.cap)
			v160.material = p152.capMaterial
		end
		v155(p146, v156, v157, v158, v159, v160)
		return
	elseif p148 == "HayBale" then
		v_u_3.part(p146, "Bale", p147 * CFrame.new(0, 1.1, 0), Vector3.new(3.6, 2.2, 2.4), "hay")
		v_u_3.part(p146, "Bale", p147 * CFrame.new(0.6, 3.2, 0.1) * CFrame.Angles(0, 0.24434609527920614, 0), Vector3.new(3.6, 2, 2.4), "hay")
		v_u_3.part(p146, "Twine", p147 * CFrame.new(0, 1.1, 0), Vector3.new(0.2, 2.25, 2.45), "rope", {
			["decor"] = true
		})
		return
	elseif p148 == "Crate" then
		v_u_3.part(p146, "Crate", p147 * CFrame.new(0, 1.3, 0), Vector3.new(2.6, 2.6, 2.6), "woodLight")
		v_u_3.part(p146, "Slat", p147 * CFrame.new(0, 1.3, -1.32), Vector3.new(2.7, 0.5, 0.12), "woodDark", {
			["decor"] = true
		})
		v_u_3.part(p146, "Crate", p147 * CFrame.new(-0.4, 3.2, 0.2) * CFrame.Angles(0, 0.3490658503988659, 0), Vector3.new(1.8, 1.2, 1.8), "wood")
		return
	elseif p148 == "Flowers" then
		local v161 = v_u_16
		local v162 = p149 * 1000
		local v163 = v161[math.floor(v162) % #v_u_16 + 1]
		v_u_3.part(p146, "Leaves", p147 * CFrame.new(0, 0.2, 0), Vector3.new(2.4, 0.5, 2) * p149, "moss", {
			["decor"] = true,
			["shadow"] = false
		})
		local v164 = p149 * 0.25 + 0.2
		for v165, v166 in {
			{ -0.6, 0.4 },
			{ 0.5, -0.3 },
			{ 0.2, 0.7 }
		} do
			local v167 = v_u_3.part
			local v168 = p147 * CFrame.new(v166[1] * p149, v164 + 0.1 + (v165 - 1) * 0.02, v166[2] * p149)
			local v169 = CFrame.Angles
			local v170 = v165 * 30
			v167(p146, "Bloom", v168 * v169(0, math.rad(v170), 0), Vector3.new(0.55, 0.3, 0.55), "moss", {
				["decor"] = true,
				["shadow"] = false,
				["color"] = nil,
				["material"] = "SmoothPlastic",
				["color"] = v163
			})
		end
		return
	elseif p148 == "Outcrop" then
		v_u_3.part(p146, "Stone", p147 * CFrame.new(0, 2, 0), Vector3.new(9, 4, 7) * p149, "stone", p152 and v153 and {
			["rgb"] = v_u_3.color(p152.stone[0 % #p152.stone + 1]),
			["material"] = p152.material
		} or nil)
		v_u_3.part(p146, "Stone", p147 * CFrame.new(p149 * 1.2, p149 * 5.6, p149 * -0.6) * CFrame.Angles(0, 0.20943951023931956, 0), Vector3.new(6, 3.4, 5) * p149, "stoneMid", p152 and v153 and {
			["rgb"] = v_u_3.color(p152.stone[1 % #p152.stone + 1]),
			["material"] = p152.material
		} or nil)
		v_u_3.part(p146, "Stone", p147 * CFrame.new(p149 * 0.6, p149 * 8.6, p149 * -0.3) * CFrame.Angles(0, -0.13962634015954636, 0), Vector3.new(4, 2.8, 3.8) * p149, "stoneDark", p152 and v153 and {
			["rgb"] = v_u_3.color(p152.stone[2 % #p152.stone + 1]),
			["material"] = p152.material
		} or nil)
		local v171 = v_u_3.part
		local v172 = "Cap"
		local v173 = p147 * CFrame.new(p149 * 0.6, p149 * 10.25, p149 * -0.3) * CFrame.Angles(0, -0.13962634015954636, 0)
		local v174 = Vector3.new(4.4, 0.6, 4.2) * p149
		local v175 = "moss"
		local v176 = {
			["shadow"] = false
		}
		if p152 and p152.cap then
			v176.rgb = v_u_3.color(p152.cap)
			v176.material = p152.capMaterial
		end
		v171(p146, v172, v173, v174, v175, v176)
		v_u_3.part(p146, "Foot", p147 * CFrame.new(p149 * -5, 0.6, p149 * 2.4) * CFrame.Angles(0.24434609527920614, 0.5235987755982988, -0.3141592653589793), Vector3.new(3, 2.2, 3) * p149, "stoneDeep", p152 and v153 and {
			["rgb"] = v_u_3.color(p152.stone[2 % #p152.stone + 1]),
			["material"] = p152.material
		} or nil)
	elseif p148 == "Rubble" then
		v_u_3.part(p146, "Block", p147 * CFrame.new(0, 0.8, 0) * CFrame.Angles(0.13962634015954636, 0, -0.20943951023931956), Vector3.new(3.4, 2, 2.6), "marbleDark")
		v_u_3.part(p146, "Block", p147 * CFrame.new(1.6, 0.5, 1) * CFrame.Angles(0, 0.5235987755982988, 0.3141592653589793), Vector3.new(2.2, 1.4, 1.8), "marble")
		v_u_3.part(p146, "Moss", p147 * CFrame.new(0, 1.85, 0), Vector3.new(2.6, 0.25, 2), "moss", {
			["decor"] = true,
			["shadow"] = false
		})
	end
end
function v_u_6.lie(p178, p179, p180) -- name: lie
	-- upvalues: (copy) v_u_4
	local v181 = v_u_4.nature.rest.lie[p178.kind] or v_u_4.nature.rest.lie.Log
	local v182 = v181.half * p178.scale
	local v183 = v181.side * p178.scale
	local v184 = CFrame.new(p178.x, 0, p178.z)
	local v185 = CFrame.Angles
	local v186 = p178.yaw
	local v187 = v184 * v185(0, math.rad(v186), 0)
	local v188 = -v182
	local v189 = v187 * Vector3.new(v188, 0, 0)
	local v190 = p179(v189.X, v189.Z)
	local v191 = v187 * Vector3.new(v182, 0, 0)
	local v192 = p179(v191.X, v191.Z)
	local v193 = -v183
	local v194 = v187 * Vector3.new(0, 0, v193)
	local v195 = p179(v194.X, v194.Z)
	local v196 = v187 * Vector3.new(0, 0, v183)
	local v197 = p179(v196.X, v196.Z)
	local v198 = p179(p178.x, p178.z)
	local v199 = (v190 + v192) / 2
	local v200 = (v195 + v197) / 2
	local v201 = math.min(v198, v199, v200) - p180
	local v202 = v192 - v190
	local v203 = 2 * v182
	local v204 = math.atan2(v202, v203)
	local v205 = v197 - v195
	local v206 = 2 * v183
	local v207 = -math.atan2(v205, v206)
	local v208 = CFrame.new(p178.x, v201, p178.z)
	local v209 = CFrame.Angles
	local v210 = p178.yaw
	return v208 * v209(0, math.rad(v210), 0) * CFrame.Angles(v207, 0, v204)
end
function v_u_6.gap(p211, p212, p213) -- name: gap
	local v214 = (1 / 0)
	local v215 = (-1 / 0)
	local v216 = {}
	local v217 = {}
	for _, v218 in p211:GetDescendants() do
		if not v218:IsA("BasePart") then
			continue
		end
		local v219 = v218.CFrame
		local v220 = v218.Size / 2
		local v221 = {}
		for _, v222 in { -1, 1 } do
			for _, v223 in { -1, 1 } do
				for _, v224 in { -1, 1 } do
					local v225 = v222 * v220.X
					local v226 = v223 * v220.Y
					local v227 = v224 * v220.Z
					local v228 = v219 * Vector3.new(v225, v226, v227)
					table.insert(v221, v228)
					local v229 = v228.Y
					v214 = math.min(v214, v229)
					local v230 = v228.Y
					v215 = math.max(v215, v230)
				end
			end
		end
		table.sort(v221, function(p231, p232)
			return p231.Y < p232.Y
		end)
		v216[v218] = v221
		table.insert(v217, v218)
	end
	local v233 = (-1 / 0)
	for _, v234 in v217 do
		local v235 = v216[v234]
		if v235[1].Y > v214 + p213 then
			continue
		end
		for v236 = 1, 4 do
			local v237 = v235[v236]
			local v238 = v237.Y - p212(v237.X, v237.Z)
			v233 = math.max(v233, v238)
		end
	end
	return v233, v215 - v214
end
function v_u_6.settle(p239, p240) -- name: settle
	-- upvalues: (copy) v_u_4, (copy) v_u_6
	local v241 = v_u_4.nature.rest
	local v242, v243 = v_u_6.gap(p239, p240, v241.foot)
	if v242 <= v241.allow then
		return 0
	end
	local v244 = v242 - v241.allow
	local v245 = v243 * v241.share
	local v246 = math.min(v244, v245)
	local v247 = -v246
	local v248 = Vector3.new(0, v247, 0)
	for _, v249 in p239:GetDescendants() do
		if not v249:IsA("BasePart") then
			continue
		end
		v249.CFrame = v249.CFrame + v248
	end
	p239.WorldPivot = p239.WorldPivot + v248
	return v246
end
function v_u_6.build(p250, p251, p252) -- name: build
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_14, (copy) v_u_6, (copy) v_u_15, (copy) v_u_177, (copy) v_u_5, (copy) v_u_105, (copy) v_u_7, (copy) v_u_13
	local v253 = v_u_3.model(p251.kind, p250, "Atomic")
	local v254 = v_u_4.tints[p251.tint] or v_u_4.tints.meadow
	local v255 = (v_u_14[p251.kind] or 0.3) * p251.scale
	local v256 = CFrame.new(p251.x, p251.y - v255, p251.z)
	local v257 = CFrame.Angles
	local v258 = p251.yaw
	local v259 = v256 * v257(0, math.rad(v258), 0)
	local v260
	if p252 == nil then
		v260 = false
	else
		v260 = v_u_4.nature.rest.lie[p251.kind] ~= nil
	end
	if p252 and v260 then
		v259 = v_u_6.lie(p251, p252, v255)
	end
	if v_u_15[p251.kind] then
		v_u_177(v253, v259, p251.kind, p251.scale, v254, v260, v_u_4.rocks[p251.tint])
	elseif v_u_5[p251.kind] then
		v_u_105(v253, v259, p251.kind, p251.scale, v254, v_u_7[p251.kind], v_u_4.rocks[p251.tint], v_u_4.snow[p251.tint])
	end
	v253.WorldPivot = v259
	if p252 and v_u_4.nature.rest.kinds[p251.kind] then
		v_u_6.settle(v253, p252)
	end
	if v_u_13[p251.kind] then
		v253:AddTag("CameraFade")
	end
	local v261 = v_u_7[p251.kind]
	if v261 then
		v253:SetAttribute("Model", v261.model)
		v253:SetAttribute("Tint", not v_u_4.tints[p251.tint] and "meadow" or p251.tint)
		if p251.scale ~= 1 then
			v253:SetAttribute("Scale", p251.scale)
		end
		v253:AddTag(v_u_6.TAG)
	end
	return v253
end
return v_u_6