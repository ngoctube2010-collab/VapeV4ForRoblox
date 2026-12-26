local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Config.Map.HollowmereEggs)
local v_u_4 = require(v1.Shared.Sets.Construct.Kit)
local v_u_5 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v6 = {}
local v_u_7 = Vector3.new
local function v_u_15(p8, p9, p10, p11, p12, p13) -- name: blk
	-- upvalues: (copy) v_u_4
	local v14 = not p13 and {} or table.clone(p13)
	v14.color = p12
	v14.material = v14.material or "SmoothPlastic"
	return v_u_4.part(p8, p9, p10, p11, "stone", v14)
end
local function v_u_25(p16, p17, p18, p19, p20, p21, p22, p23) -- name: lamp
	-- upvalues: (copy) v_u_15, (copy) v_u_4
	local v24 = v_u_15(p16, p17, p18, p19, p21, {
		["decor"] = true,
		["shadow"] = false,
		["material"] = "Neon"
	})
	v24:SetAttribute("EggLamp", p20)
	if p23 then
		v_u_4.pointLight(v24, {
			["color"] = p21,
			["range"] = p22.range,
			["brightness"] = p22.brightness
		})
	end
	return v24
end
local function v_u_39(p26, p27, p28) -- name: cart
	-- upvalues: (copy) v_u_4, (copy) v_u_15, (copy) v_u_7
	local v29 = p28.cart
	local v30 = v_u_4.model("OreCart", p26)
	local v31 = p27 * CFrame.new(0, 0, v29.start)
	local v32 = v29.floor + v29.wheel / 2
	local v33 = v32 - 0.05
	local v34 = v33 + 0.4
	local v35 = v34 + v29.h
	local v36 = v29.d / 2
	v30.PrimaryPart = v_u_15(v30, "Chassis", v31 * CFrame.new(0, v33 + 0.2, 0), v_u_7(v29.w - 0.8, 0.4, 2 * v29.front), "#3A3734")
	v_u_15(v30, "Bin", v31 * CFrame.new(0, (v34 + v35) / 2, 0), v_u_7(v29.w, v29.h, v29.d), "#6A4A36")
	v_u_15(v30, "Rim", v31 * CFrame.new(0, v35 - 0.1, 0), v_u_7(v29.w + 0.1, 0.4, 2 * v29.front), "#4B4743")
	v_u_15(v30, "Band", v31 * CFrame.new(0, v34 + 0.75, 0), v_u_7(v29.w + 0.08, 0.3, v29.d + 0.16), "#4A3A30")
	v_u_15(v30, "Ore", v31 * CFrame.new(0.05, v35 + 0.3, 0.1) * CFrame.Angles(0, 0.06981317007977318, 0), v_u_7(v29.w - 0.35, 0.95, v29.d - 0.45), "#4F4643")
	v_u_15(v30, "OreTop", v31 * CFrame.new(-0.15, v29.top - 0.38, -0.2) * CFrame.Angles(0.12217304763960307, -0.19198621771937624, 0.06981317007977318), v_u_7(v29.w - 1.3, 0.75, v29.d - 1.8), "#8E4A2C")
	for _, v37 in { -1, 1 } do
		for _, v38 in { -1, 1 } do
			v_u_4.cylinder(v30, "Wheel", v31 * CFrame.new(v37 * p28.rails.gauge / 2, v32, v38 * v29.wheelZ) * CFrame.Angles(0, 0, 1.5707963267948966), 0.35, v29.wheel, "stone", {
				["color"] = "#4B4743",
				["material"] = "SmoothPlastic"
			})
		end
	end
	v_u_15(v30, "Handle", v31 * CFrame.new(0, v34 + v29.h * 0.62, -v36 - 0.3), v_u_7(v29.w - 0.6, 0.32, 0.7), "#3A3734")
	v30:SetAttribute("EggPiece", 1)
	v30:SetAttribute("Egg", p28.id)
	return v30
end
local function v_u_57(p40, p41, p42, p43, p44, p45, p46) -- name: track
	-- upvalues: (copy) v_u_7, (copy) v_u_15
	local v47 = p42.rails
	for _, v48 in { -1, 1 } do
		local v49 = v48 * v47.gauge / 2 - 0.1
		local v50 = v48 * v47.gauge / 2 + 0.1
		local v51 = p43 + 0.24
		v_u_15(p40, "Rail", p41 * CFrame.new((v49 + v50) / 2, (p43 + v51) / 2, (p44 + p45) / 2), v_u_7(v50 - v49, v51 - p43, p45 - p44), "#4B4743", {
			["decor"] = true
		})
	end
	for _, v52 in p46 do
		local v53 = p43 - 0.18
		local v54 = v52 - 0.35
		local v55 = p43 + 0.02
		local v56 = v52 + 0.35
		v_u_15(p40, "Sleeper", p41 * CFrame.new(0, (v53 + v55) / 2, (v54 + v56) / 2), v_u_7(3.8, v55 - v53, v56 - v54), "#4E3A2A", {
			["decor"] = true
		})
	end
end
function v6.mine(p58, p59, p60, p61) -- name: mine
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_39, (copy) v_u_57, (copy) v_u_7, (copy) v_u_15, (copy) v_u_25, (copy) v_u_4
	local v62 = v_u_3.orecart
	local v63 = v62.rails
	local v64 = v62.rocks
	local v65 = p61.floor
	local v66 = v_u_2.props(p59)
	v_u_39(v66, p60, v62)
	local v67 = v63.first
	local v68 = {}
	while v67 < v63.to - 2 do
		table.insert(v68, v67)
		v67 = v67 + v63.every
	end
	v_u_57(v66, p60, v62, v65, v63.from, v63.to, v68)
	v_u_57(v66, p60, v62, v65, v63.end0, v63.end1, v63.junction)
	local v69 = v62.buffer.face
	local v70 = v65 + 0.6
	local v71 = v65 + 1.5
	local v72 = v69 + 0.65
	v_u_15(v66, "Buffer", p60 * CFrame.new(0, (v70 + v71) / 2, (v69 + v72) / 2), v_u_7(3.2, v71 - v70, v72 - v69), "#5C4330")
	for _, v73 in { -1, 1 } do
		local v74 = v73 * 1.25 - 0.3
		local v75 = v65 - 0.3
		local v76 = v69 + 0.65
		local v77 = v73 * 1.25 + 0.3
		local v78 = v65 + 1.9
		local v79 = v69 + 1.2
		v_u_15(v66, "BufferPost", p60 * CFrame.new((v74 + v77) / 2, (v75 + v78) / 2, (v76 + v79) / 2), v_u_7(v77 - v74, v78 - v75, v79 - v76), "#6E6358")
	end
	local v80 = v62.lamps
	local v81 = v62.lampAt.buffer
	v_u_25(v66, "CartLamp", p60 * CFrame.new(v81[1], v81[2], v81[3]), Vector3.new(0.9, 0.55, 0.45), 0, v80.idle, v80, true)
	local v82 = v64.x0 - 0.05
	local v83 = v64.top + 0.05
	local v84 = v64.z0 - 0.3
	local v85 = v64.x0 + 0.65
	local v86 = v64.top + 0.75
	local v87 = v64.z1 + 0.3
	v_u_15(v66, "Lintel", p60 * CFrame.new((v82 + v85) / 2, (v83 + v86) / 2, (v84 + v87) / 2), v_u_7(v85 - v82, v86 - v83, v87 - v84), "#6E6358")
	local v88 = v62.lampAt.rocks
	v_u_25(v66, "RockLamp", p60 * CFrame.new(v88[1], v88[2], v88[3]), Vector3.new(0.4, 0.55, 0.9), 0, v80.idle, v80, true)
	local v89 = v_u_4.model("Rockfall", p59)
	for v90, v91 in {
		{
			["x0"] = nil,
			["x1"] = nil,
			["y1"] = 4.3,
			["z0"] = nil,
			["z1"] = 38.3,
			["tilt"] = 4,
			["hex"] = "#6F6A63",
			["x0"] = v64.x0,
			["x1"] = v64.x1 - 0.05,
			["z0"] = v64.z0
		},
		{
			["x0"] = nil,
			["x1"] = nil,
			["y1"] = 3.9,
			["z0"] = 37.9,
			["z1"] = nil,
			["tilt"] = -5,
			["hex"] = "#57534D",
			["x0"] = v64.x0 + 0.1,
			["x1"] = v64.x1,
			["z1"] = v64.z1
		},
		{
			["x0"] = nil,
			["x1"] = nil,
			["y1"] = nil,
			["y0"] = 3.5,
			["z0"] = nil,
			["z1"] = nil,
			["tilt"] = 3,
			["hex"] = "#625C53",
			["x0"] = v64.x0 + 0.05,
			["x1"] = v64.x1 - 0.1,
			["y1"] = v64.top - 0.2,
			["z0"] = v64.z0 + 0.3,
			["z1"] = v64.z1 - 0.3
		}
	} do
		local v92 = v91.y0 or v65 - 0.4
		local v93 = v91.x0
		local v94 = v91.z0
		local v95 = v91.x1
		local v96 = v91.y1
		local v97 = v91.z1
		local v98 = p60 * CFrame.new((v93 + v95) / 2, (v92 + v96) / 2, (v94 + v97) / 2)
		local v99 = v_u_7(v95 - v93, v96 - v92, v97 - v94)
		local v100 = v_u_15
		local v101 = ("Rock%*"):format(v90)
		local v102 = CFrame.Angles
		local v103 = v91.tilt
		v100(v89, v101, v98 * v102(math.rad(v103), 0, 0), v99, v91.hex)
	end
	local v104 = p58.movers
	local v105 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = v64.mover,
		["model"] = v89,
		["pivot"] = p60,
		["to"] = CFrame.new(0, -v64.sink, 0),
		["seconds"] = v64.seconds,
		["sound"] = v64.sound
	}
	table.insert(v104, v105)
end
local function v_u_124(p106, p_u_107, p_u_108, p109, p_u_110, p111) -- name: bell
	-- upvalues: (copy) v_u_4
	local v_u_112 = p_u_108.bells[p109]
	local v_u_113 = v_u_4.model(("Bell%*"):format(p109), p106)
	local v_u_114 = v_u_112.h
	local v_u_115 = v_u_112.d
	local v116 = p_u_108.bronze
	local function v123(p117, p118, p119, p120, p121) -- name: ring
		-- upvalues: (copy) p_u_110, (copy) v_u_114, (ref) v_u_4, (copy) v_u_113, (copy) p_u_107, (copy) v_u_112, (copy) p_u_108, (copy) v_u_115
		local v122 = p_u_110 - (p118 + p119) / 2 * v_u_114
		v_u_4.cylinder(v_u_113, p117, p_u_107 * CFrame.new(v_u_112.x, v122, p_u_108.frame.z), (p119 - p118) * v_u_114, v_u_115 * p120, "stone", {
			["color"] = nil,
			["material"] = "SmoothPlastic",
			["query"] = true,
			["color"] = p121
		})
	end
	v123("Crown", 0, 0.18, 0.42, v116.dark)
	v123("Shoulder", 0.17, 0.48, 0.68, v116.body)
	v123("Waist", 0.47, 0.9, 0.84, v116.body)
	v123("Band", 0.56, 0.84, 0.9, v_u_112.band)
	v123("Lip", 0.88, 1, 1, v116.lip)
	v_u_113:SetAttribute("EggTarget", p109)
	v_u_113:SetAttribute("Egg", p_u_108.id)
	v_u_113:SetAttribute("Yaw", p111)
	return v_u_113
end
function v6.BellHouse(p125, p126, _) -- name: BellHouse
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_4, (copy) v_u_7, (copy) v_u_15, (copy) v_u_5, (copy) v_u_25, (copy) v_u_124
	local v127 = v_u_3.bells
	local v128 = v127.house
	local v129 = v127.frame
	local v130 = v127.lamps
	local v131 = v_u_2.origin(p126)
	local v132 = v_u_4.model("BellHouse", nil, "Atomic")
	local v133 = v128.w / 2
	local v134 = v128.d
	local v135 = v128.wall
	local v136 = v128.floor
	local v137 = v136 + v128.h
	local v138 = v128.door.w / 2
	local v139 = v128.door.h
	local v140 = -v133 - 0.3
	local v141 = v136 - 1
	local v142 = v133 + 0.3
	local v143 = v134 + 0.3
	v_u_15(v132, "Plinth", v131 * CFrame.new((v140 + v142) / 2, (v141 + v136) / 2, (v143 + -0.3) / 2), v_u_7(v142 - v140, v136 - v141, v143 - -0.3), "#7D7565")
	v_u_4.wedge(v132, "Ramp", v131 * CFrame.new(0, v136 - 0.35, -1.1), v_u_7(v128.door.w + 1, 0.7, 1.6), "stone", {
		["color"] = "#7D7565",
		["material"] = "SmoothPlastic"
	})
	for _, v144 in { -1, 1 } do
		local v145 = v144 * v138
		local v146 = v144 * v133
		local v147 = math.min(v145, v146)
		local v148 = v144 * v138
		local v149 = v144 * v133
		local v150 = math.max(v148, v149)
		v_u_15(v132, "Wall", v131 * CFrame.new((v147 + v150) / 2, (v136 + v137) / 2, (v135 + 0) / 2), v_u_7(v150 - v147, v137 - v136, v135 - 0), "#ABA18D")
		local v151 = v144 * (v133 - v135)
		local v152 = v144 * v133
		local v153 = math.min(v151, v152)
		local v154 = v144 * (v133 - v135)
		local v155 = v144 * v133
		local v156 = math.max(v154, v155)
		local v157 = v134 - v135
		v_u_15(v132, "Wall", v131 * CFrame.new((v153 + v156) / 2, (v136 + v137) / 2, (v135 + v157) / 2), v_u_7(v156 - v153, v137 - v136, v157 - v135), "#ABA18D")
	end
	local v158 = -v138
	local v159 = v136 + v139
	v_u_15(v132, "Wall", v131 * CFrame.new((v158 + v138) / 2, (v159 + v137) / 2, (v135 + 0) / 2), v_u_7(v138 - v158, v137 - v159, v135 - 0), "#ABA18D")
	local v160 = -v133
	local v161 = v134 - v135
	v_u_15(v132, "Wall", v131 * CFrame.new((v160 + v133) / 2, (v136 + v137) / 2, (v161 + v134) / 2), v_u_7(v133 - v160, v137 - v136, v134 - v161), "#ABA18D")
	local v162 = v137 - 0.7
	local v163 = v137 + 0.15
	for _, v164 in { -1, 1 } do
		local v165 = v164 < 0 and -0.3 or v134 - 0.6
		local v166 = -v133 - 0.3
		local v167 = v133 + 0.3
		local v168 = v165 + 0.9
		v_u_15(v132, "Cornice", v131 * CFrame.new((v166 + v167) / 2, (v162 + v163) / 2, (v165 + v168) / 2), v_u_7(v167 - v166, v163 - v162, v168 - v165), "#8C8372")
		local v169 = v164 * (v133 - 0.6)
		local v170 = v164 * (v133 + 0.3)
		local v171 = math.min(v169, v170)
		local v172 = v164 * (v133 - 0.6)
		local v173 = v164 * (v133 + 0.3)
		local v174 = math.max(v172, v173)
		local v175 = v134 + 0.3
		v_u_15(v132, "Cornice", v131 * CFrame.new((v171 + v174) / 2, (v162 + v163) / 2, (v175 + -0.3) / 2), v_u_7(v174 - v171, v163 - v162, v175 - -0.3), "#8C8372")
	end
	local v176 = -v133 - 0.15
	local v177 = v133 + 0.15
	local v178 = v137 + 0.7
	local v179 = v134 + 0.15
	v_u_15(v132, "Roof", v131 * CFrame.new((v176 + v177) / 2, (v137 + v178) / 2, (v179 + -0.15) / 2), v_u_7(v177 - v176, v178 - v137, v179 - -0.15), "#9A907C")
	local v180 = -v133 + 1.5
	local v181 = v137 + 0.7
	local v182 = v133 - 1.5
	local v183 = v137 + 1.3
	local v184 = v134 - 1.5
	v_u_15(v132, "Roof", v131 * CFrame.new((v180 + v182) / 2, (v181 + v183) / 2, (v184 + 1.5) / 2), v_u_7(v182 - v180, v183 - v181, v184 - 1.5), "#B3A993")
	local v185 = -v133 + 3.6
	local v186 = v137 + 1.3
	local v187 = v133 - 3.6
	local v188 = v137 + 1.75
	local v189 = v134 - 3.4
	v_u_15(v132, "Capstone", v131 * CFrame.new((v185 + v187) / 2, (v186 + v188) / 2, (v189 + 3.4) / 2), v_u_7(v187 - v185, v188 - v186, v189 - 3.4), "#8C8372")
	for _, v190 in { -1, 1 } do
		local v191 = v190 * v138
		local v192 = v190 * (v138 + 1.1)
		local v193 = math.min(v191, v192)
		local v194 = v190 * v138
		local v195 = v190 * (v138 + 1.1)
		local v196 = math.max(v194, v195)
		local v197 = v136 + v139
		v_u_15(v132, "Jamb", v131 * CFrame.new((v193 + v196) / 2, (v136 + v197) / 2, -0.14), v_u_7(v196 - v193, v197 - v136, 0.28), "#8C8372")
	end
	local v198 = -v138 - 1.3
	local v199 = v136 + v139
	local v200 = v138 + 1.3
	local v201 = v136 + v139 + 1.2
	v_u_15(v132, "Lintel", v131 * CFrame.new((v198 + v200) / 2, (v199 + v201) / 2, -0.225), v_u_7(v200 - v198, v201 - v199, 0.45), "#8C8372")
	for v202 = 1, 4 do
		local v203 = (2.5 - v202) * v128.lampGap
		v_u_15(v132, "DoorLamp", v131 * CFrame.new(v203, v136 + v139 + 0.6, -0.45), Vector3.new(0.8, 0.55, 0.2), v130.off, {
			["decor"] = true,
			["shadow"] = false,
			["material"] = "Neon"
		}):SetAttribute("EggLamp", v202)
	end
	local v204 = v_u_4.model("Door", v132)
	local v205 = -v138
	local v206 = v136 + v139
	v_u_15(v204, "Leaf", v131 * CFrame.new((v205 + v138) / 2, (v136 + v206) / 2, 0.5), v_u_7(v138 - v205, v206 - v136, 0.6000000000000001), "#6E665A")
	for _, v207 in { 0.28, 0.72 } do
		local v208 = -v138 + 0.3
		local v209 = v136 + v139 * v207 - 0.26
		local v210 = v138 - 0.3
		local v211 = v136 + v139 * v207 + 0.26
		v_u_15(v204, "Strap", v131 * CFrame.new((v208 + v210) / 2, (v209 + v211) / 2, 0.175), v_u_7(v210 - v208, v211 - v209, 0.09), "#3A3734")
	end
	local v212 = p125.movers
	local v213 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = v128.door.mover,
		["model"] = v204,
		["pivot"] = v131,
		["to"] = CFrame.new(0, -v128.door.sink, 0),
		["seconds"] = v128.door.seconds,
		["sound"] = v128.door.sound
	}
	table.insert(v212, v213)
	local v214 = v133 - v135
	for _, v215 in { -1, 1 } do
		local v216 = v215 * v214
		local v217 = v215 * (v214 - 0.15)
		local v218 = math.min(v216, v217)
		local v219 = v215 * v214
		local v220 = v215 * (v214 - 0.15)
		local v221 = math.max(v219, v220)
		local v222 = v136 + 0.6
		local v223 = v134 - v135
		v_u_15(v132, "Skirting", v131 * CFrame.new((v218 + v221) / 2, (v136 + v222) / 2, (v135 + v223) / 2), v_u_7(v221 - v218, v222 - v136, v223 - v135), "#8C8372")
		local v224 = v215 * v138
		local v225 = v215 * (v214 - 0.15)
		local v226 = math.min(v224, v225)
		local v227 = v215 * v138
		local v228 = v215 * (v214 - 0.15)
		local v229 = math.max(v227, v228)
		local v230 = v136 + 0.6
		local v231 = v135 + 0.15
		v_u_15(v132, "Skirting", v131 * CFrame.new((v226 + v229) / 2, (v136 + v230) / 2, (v135 + v231) / 2), v_u_7(v229 - v226, v230 - v136, v231 - v135), "#8C8372")
	end
	local v232 = -v214 + 0.15
	local v233 = v134 - v135 - 0.15
	local v234 = v214 - 0.15
	local v235 = v136 + 0.6
	local v236 = v134 - v135
	v_u_15(v132, "Skirting", v131 * CFrame.new((v232 + v234) / 2, (v136 + v235) / 2, (v233 + v236) / 2), v_u_7(v234 - v232, v235 - v136, v236 - v233), "#8C8372")
	for _, v237 in { v134 * 0.36, v134 * 0.68 } do
		local v238 = -v214
		local v239 = v137 - 0.7
		local v240 = v237 - 0.3
		local v241 = v237 + 0.3
		v_u_15(v132, "Rib", v131 * CFrame.new((v238 + v214) / 2, (v239 + v137) / 2, (v240 + v241) / 2), v_u_7(v214 - v238, v137 - v239, v241 - v240), "#8C8372")
	end
	local v242 = v135 + 1.2
	local v243 = v136 + 0.04
	local v244 = v134 - v135 - 1.2
	v_u_15(v132, "FloorSlab", v131 * CFrame.new(0, (v136 + v243) / 2, (v242 + v244) / 2), v_u_7(4, v243 - v136, v244 - v242), "#948A76", {
		["decor"] = true
	})
	v_u_2.lantern(v132, v131 * CFrame.new(0, v137 - 1.35, v134 * 0.68), v_u_5.lights.lantern)
	local v245 = v129.beam
	for _, v246 in { -1, 1 } do
		local v247 = v246 * v129.pier
		local v248 = v247 - 1.1
		local v249 = v129.z - 1.1
		local v250 = v247 + 1.1
		local v251 = v129.z + 1.1
		v_u_15(v132, "Footing", v131 * CFrame.new((v248 + v250) / 2, -0.07500000000000001, (v249 + v251) / 2), v_u_7(v250 - v248, 0.85, v251 - v249), "#7D7565")
		local v252 = v247 - 0.7
		local v253 = v129.z - 0.7
		local v254 = v247 + 0.7
		local v255 = v245 - 0.35
		local v256 = v129.z + 0.7
		v_u_15(v132, "Pier", v131 * CFrame.new((v252 + v254) / 2, (v255 + 0.35) / 2, (v253 + v256) / 2), v_u_7(v254 - v252, v255 - 0.35, v256 - v253), "#ABA18D")
		local v257 = v247 - 0.9
		local v258 = v245 - 0.35
		local v259 = v129.z - 0.9
		local v260 = v247 + 0.9
		local v261 = v129.z + 0.9
		v_u_15(v132, "PierCap", v131 * CFrame.new((v257 + v260) / 2, (v258 + v245) / 2, (v259 + v261) / 2), v_u_7(v260 - v257, v245 - v258, v261 - v259), "#8C8372")
	end
	local v262 = -v129.pier - 1
	local v263 = v129.z - 0.45
	local v264 = v129.pier + 1
	local v265 = v245 + 0.9
	local v266 = v129.z + 0.45
	v_u_15(v132, "Beam", v131 * CFrame.new((v262 + v264) / 2, (v245 + v265) / 2, (v263 + v266) / 2), v_u_7(v264 - v262, v265 - v245, v266 - v263), "#5C4330")
	local v267 = v245 + 0.9
	local v268 = v129.z - 0.5
	local v269 = v245 + 1.3
	local v270 = v129.z + 0.5
	v_u_15(v132, "LampBoard", v131 * CFrame.new(0, (v267 + v269) / 2, (v268 + v270) / 2), v_u_7(6.2, v269 - v267, v270 - v268), "#4E3A2A")
	for v271 = 1, 4 do
		local v272 = (2.5 - v271) * v128.lampGap
		v_u_25(v132, "BellLamp", v131 * CFrame.new(v272, v245 + 1.6, v129.z), Vector3.new(0.85, 0.6, 0.7), v271, v130.off, v130, true)
	end
	local v273 = v245 - v129.yoke
	for v274, v275 in v127.bells do
		local v276 = v275.x
		local v277 = v275.d * 0.24
		local v278 = v276 - math.max(0.5, v277)
		local v279 = v129.z - 0.4
		local v280 = v275.x
		local v281 = v275.d * 0.24
		local v282 = v280 + math.max(0.5, v281)
		local v283 = v129.z + 0.4
		v_u_15(v132, "Yoke", v131 * CFrame.new((v278 + v282) / 2, (v273 + v245) / 2, (v279 + v283) / 2), v_u_7(v282 - v278, v245 - v273, v283 - v279), v275.band)
		v_u_124(v132, v131, v127, v274, v273, p126.yaw)
	end
	return v132
end
return v6