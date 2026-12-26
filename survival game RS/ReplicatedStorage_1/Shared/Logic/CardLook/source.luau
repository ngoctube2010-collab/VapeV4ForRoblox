local v_u_1 = require("../Config/CardFx")
local v2 = require("../Config/Cards")
local v_u_3 = require("./ChestOpen")
local v_u_4 = {}
local v_u_5 = v2.ui.chest.reveal.moment
function v_u_4.lead(p6, p7) -- name: lead
	-- upvalues: (copy) v_u_1
	if p6 == nil or (p7 == "plain" or p6.kind ~= "unlock") then
		return 0
	end
	local v8 = v_u_1.unlock.spinS
	local v9 = p6.lenS
	local v10 = math.max(0, v9) * 0.4
	return math.clamp(v8, 0, v10)
end
function v_u_4.hitAt(p11, p12, p13) -- name: hitAt
	-- upvalues: (copy) v_u_4
	local v14 = p11.steps[p12]
	return v14 == nil and (1 / 0) or p11.emergeS + p11.flipS + p11.steps[p12].startW + v_u_4.lead(v14, p13)
end
function v_u_4.hits(p15, p16, p17) -- name: hits
	-- upvalues: (copy) v_u_4
	if p15.endS <= p16 then
		return #p15.steps
	end
	local v18 = 0
	for v19 = 1, #p15.steps do
		if v_u_4.hitAt(p15, v19, p17) - 1e-9 > p16 then
			continue
		end
		v18 = v19
	end
	return v18
end
local function v_u_20() -- name: neutral
	-- upvalues: (copy) v_u_1
	return {
		["dx"] = 0,
		["dy"] = 0,
		["scale"] = 1,
		["rotation"] = 0,
		["flip"] = 1,
		["face"] = true,
		["white"] = 0,
		["stage"] = 0,
		["dark"] = 0,
		["halo"] = 0,
		["rays"] = 0,
		["reach"] = nil,
		["spin"] = 0,
		["tint"] = nil,
		["shine"] = nil,
		["slam"] = nil,
		["turn"] = nil,
		["sx"] = 0,
		["sy"] = 0,
		["burst"] = nil,
		["shimmer"] = false,
		["plus"] = nil,
		["hits"] = 0,
		["reach"] = v_u_1.rays.reach
	}
end
function v_u_4.at(p21, p22, p23, p24) -- name: at
	-- upvalues: (copy) v_u_20, (copy) v_u_4, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5
	local v25 = v_u_20()
	v25.hits = v_u_4.hits(p21, p22, p23)
	if p23 == "plain" then
		v25.halo = v_u_1.halo.strength[p21.rarity] or 0
		return v25
	end
	local v26 = p23 == "light"
	local v27 = p21.rarity
	local v28 = v27 == "LEGENDARY" and true or v27 == "LIMITED"
	local v29 = v28 or v27 == "EPIC"
	local v30 = v_u_1.land
	local v31 = p21.emergeS
	local v32 = p21.riseS
	local v33 = p21.flipS
	local v34 = v_u_1.halo.strength[v27] or 0
	local v35 = v26 and 0 or (v_u_1.rays.strength[v27] or 0) * ((v_u_1.rays.count[v27] or 0) > 0 and 1 or 0)
	if p22 < v32 then
		local v36 = v32 <= 0 and 1 or p22 / v32
		local v37 = 1 - math.clamp(v36, 0, 1)
		local v38 = 1 - v37 * v37 * v37
		local v39 = p24.mx * 0.5
		local v40 = p24.my * 0.5 - v30.arc
		local v41 = (1 - v38) * (1 - v38)
		local v42 = (1 - v38) * 2 * v38
		v25.dx = v41 * p24.mx + v42 * v39
		v25.dy = v41 * p24.my + v42 * v40
		local v43 = v30.from
		v25.scale = v43 + (v30.over - v43) * v38
		v25.rotation = v30.turn * (1 - v38)
		v25.face = false
		v25.flip = 1
		v25.halo = v34 * 0.4 * v38
		return v25
	end
	local v44 = p22 - v32
	local v45 = v30.over - 1
	local v46 = v_u_1.land
	local v47 = -v44 * v46.damp
	local v48 = v45 * math.exp(v47)
	local v49 = 6.283185307179586 * v46.springHz * v44
	v25.scale = v48 * math.cos(v49) + 1
	local v50 = v30.shake
	local v51 = v30.shakeS
	local v52 = v30.shakeHz
	local v53, v54
	if v44 < 0 or (v51 <= v44 or v50 <= 0) then
		v53 = 0
		v54 = 0
	else
		local v55 = 1 - v44 / v51
		local v56 = v55 * v55
		local v57 = v50 * v56
		local v58 = 6.283185307179586 * v52 * v44
		v54 = v57 * math.sin(v58)
		local v59 = v50 * 0.6 * v56
		local v60 = 6.283185307179586 * v52 * 1.3 * v44
		v53 = v59 * math.sin(v60)
	end
	v25.dx = v54
	v25.dy = v53
	local v61 = v31 - v32
	local v62 = math.max(0, v61)
	local v63
	if v62 > 0 then
		local v64 = (math.min(p22, v31) - v32) / v62
		v63 = math.clamp(v64, 0, 1)
	else
		v63 = 1
	end
	local v65 = (not v29 or v62 <= 0) and 0 or v_u_1.rays.holdSpin * (math.min(p22, v31) - v32)
	local v66 = v_u_1.rays.spin
	local v67 = p22 - v31
	v25.spin = v65 + v66 * math.max(0, v67)
	if p22 < v31 then
		local v68 = p22 - v32
		v25.face = false
		v25.flip = 1
		local v69 = v_u_1.hold.wobble[v27] or 0
		local v70 = 6.283185307179586 * v_u_1.hold.wobbleHz * v68
		v25.rotation = v69 * math.sin(v70)
		v25.halo = v34 * (v63 * 0.6 + 0.4)
		if v28 then
			local v71 = v25.dy
			local v72 = v_u_1.hold.rise
			local v73 = v68 / 0.3
			v25.dy = v71 - v72 * math.clamp(v73, 0, 1)
			v25.scale = v25.scale * (1 + v_u_1.hold.breathe * v63)
			local v74 = v_u_1.grand.dark
			local v75 = v68 / v_u_1.grand.darkS
			v25.dark = v74 * math.clamp(v75, 0, 1)
			v25.shimmer = not v26
		end
		if v29 and not v26 then
			v25.rays = v35 * (v63 * 0.65 + 0.35) * (v28 and 1 or 0.8)
			local v76 = v_u_1.rays.holdReach[1]
			local v77 = v_u_1.rays.holdReach[2]
			local v78 = 1 - math.clamp(v63, 0, 1)
			local v79 = 1 - v78 * v78 * v78
			v25.reach = (v76 + (v77 - v76) * v79) * (v28 and 1 or 0.8)
		end
		return v25
	end
	local v80 = v31 + v33 / 2
	local v81 = p22 - v80
	if p22 < v31 + v33 then
		local v82
		if v33 > 0 then
			local v83 = (p22 - v31) / v33
			v82 = math.clamp(v83, 0, 1)
		else
			v82 = 1
		end
		local v84 = 1 - v82 * 2
		v25.flip = math.abs(v84)
		v25.face = v82 >= 0.5
		local v85 = v25.scale
		local v86 = 3.141592653589793 * v82
		v25.scale = v85 * (math.sin(v86) * 0.06 + 1)
		if v28 then
			v25.dy = v25.dy - v_u_1.hold.rise
			v25.scale = v25.scale * (1 + v_u_1.hold.breathe)
			v25.dark = v_u_1.grand.dark
			local v87 = not v26
			if v87 then
				v87 = v82 < 0.5
			end
			v25.shimmer = v87
		end
	else
		local v88 = p22 - v31 - v33
		local v89 = v25.scale
		local v90 = v_u_1.pop
		local v91 = v_u_1.land
		local v92 = -v88 * v91.damp
		local v93 = v90 * math.exp(v92)
		local v94 = 6.283185307179586 * v91.springHz * v88
		v25.scale = v89 * (v93 * math.cos(v94) + 1)
		if v28 then
			local v95 = v88 / 0.3
			local v96 = math.clamp(v95, 0, 1)
			v25.dark = v_u_1.grand.dark * (1 - v96)
			local v97 = v25.dy
			local v98 = v_u_1.hold.rise
			local v99 = 1 - math.clamp(v96, 0, 1)
			v25.dy = v97 - v98 * (1 - (1 - v99 * v99 * v99))
		end
	end
	if v81 >= 0 and not v26 then
		local v100 = v_u_1.flash.card[v27] or 0
		local v101 = v81 / v_u_1.flash.cardS
		v25.white = v100 * (1 - math.clamp(v101, 0, 1)) ^ 1.5
		local v102 = v_u_1.flash.stage[v27] or 0
		local v103 = v81 / v_u_1.flash.stageS
		v25.stage = v102 * (1 - math.clamp(v103, 0, 1)) ^ 2
		if v29 then
			v25.burst = {
				["t0"] = nil,
				["kind"] = "flip",
				["at"] = "card",
				["t0"] = v80
			}
		end
	end
	local v104
	if v81 >= 0 then
		local v105 = v81 / v_u_1.rays.fadeS
		v104 = math.clamp(v105, 0, 1)
	else
		v104 = 0
	end
	if v29 and not v26 then
		local v106 = v_u_1.rays.holdReach[2] * (v28 and 1 or 0.8)
		v25.rays = v35 * (v28 and 1 or v104 * 0.19999999999999996 + 0.8)
		local v107 = v_u_1.rays.reach
		local v108 = 1 - math.clamp(v104, 0, 1)
		local v109 = 1 - v108 * v108 * v108
		v25.reach = v106 + (v107 - v106) * v109
	else
		v25.rays = v35 * v104
		local v110 = v_u_1.rays.reach
		local v111 = 1 - math.clamp(v104, 0, 1)
		v25.reach = v110 * ((1 - v111 * v111 * v111) * 0.4 + 0.6)
	end
	local v112 = v_u_1.halo.pulse
	local v113 = 6.283185307179586 * v_u_1.halo.pulseHz * p22
	local v114 = 1 + v112 * math.sin(v113)
	v25.halo = v34 * (p22 < v31 + v33 and 1 or v114)
	local v115 = v31 + v33
	local v116 = v_u_1.plus
	local v117 = v116.popS + v116.holdS + v116.flyS
	local v118 = v_u_3.beat(p21, p22)
	local v119 = v118.step
	local v120
	if v118.beat == "moment" and v119 ~= nil then
		v120 = v119.kind == "unlock"
	else
		v120 = false
	end
	if not p21.big and (p21.count > 0 and (v115 <= p22 and (p22 < v115 + v117 and not v120))) then
		v25.plus = (p22 - v115) / v117
	end
	if v118.beat == "moment" and v119 then
		local v121 = v118.since
		local v122 = v119.lenS
		local v123 = math.max(1e-6, v122)
		local v124 = v118.started
		local v125 = p21.emergeS + p21.flipS + p21.steps[v124].startW
		local v126 = v119.max and "max" or (v119.kind == "unlock" and "unlock" or "level")
		v25.tint = v126
		if v126 == "unlock" then
			local v127 = v_u_1.unlock
			local v128 = v_u_4.lead(v119, p23)
			local v129 = (v123 - v121) / v127.outS
			local v130 = math.clamp(v129, 0, 1)
			local v131 = v25.dark
			local v132 = v127.dark
			local v133 = v121 / v127.darkS
			local v134 = v132 * math.clamp(v133, 0, 1) * v130
			v25.dark = math.max(v131, v134)
			v25.halo = v25.halo * (v130 * 0.4 + 1)
			local v135 = v25.rays
			v25.rays = math.max(v135, v35) * (v130 * 0.3 + 1)
			v25.reach = v25.reach * ((v127.boost - 1) * v130 + 1)
			local v136
			if v121 < v128 then
				local v137 = v121 / math.max(v128, 1e-6)
				local v138 = math.clamp(v137, 0, 1)
				local v139 = 6.283185307179586 * v127.turns
				local v140 = 1 - math.clamp(v138, 0, 1)
				local v141 = v139 * (1 - v140 * v140 * v140)
				local v142 = math.cos(v141)
				v25.flip = math.abs(v142)
				v25.face = math.cos(v141) >= 0
				local v143 = v127.grow
				local v144 = 1 - math.clamp(v138, 0, 1)
				v136 = v143 * (1 - v144 * v144 * v144)
			else
				local v145 = v121 - v128
				local v146 = v127.grow
				local v147 = v127.rest
				local v148 = v145 / 0.35
				local v149 = math.clamp(v148, 0, 1)
				local v150 = 1 - math.clamp(v149, 0, 1)
				local v151 = 1 - v150 * v150 * v150
				v136 = (v146 + (v147 - v146) * v151) * v130
				local v152 = v_u_5.slamS
				local v153 = v145 / math.max(v152, 1e-6)
				v25.slam = math.clamp(v153, 0, 1)
				v25.burst = not v26 and {
					["t0"] = nil,
					["kind"] = "unlock",
					["at"] = "card",
					["t0"] = v125 + v128
				} or nil
				if not v26 then
					local v154 = v25.white
					local v155 = v145 / v_u_1.flash.cardS
					local v156 = (1 - math.clamp(v155, 0, 1)) ^ 1.5
					v25.white = math.max(v154, v156)
					local v157 = v25.stage
					local v158 = v127.stage
					local v159 = v145 / v_u_1.flash.stageS
					local v160 = v158 * (1 - math.clamp(v159, 0, 1)) ^ 2
					v25.stage = math.max(v157, v160)
					local v161 = v145 - v127.shineAt
					if v161 >= 0 and v161 < v127.shineS then
						v25.shine = v161 / v127.shineS
					end
				end
				local v162 = v127.shake
				local v163 = v127.shakeS
				local v164 = v127.shakeHz
				local v165, v166
				if v145 < 0 or (v163 <= v145 or v162 <= 0) then
					v165 = 0
					v166 = 0
				else
					local v167 = 1 - v145 / v163
					local v168 = v167 * v167
					local v169 = v162 * v168
					local v170 = 6.283185307179586 * v164 * v145
					v165 = v169 * math.sin(v170)
					local v171 = v162 * 0.6 * v168
					local v172 = 6.283185307179586 * v164 * 1.3 * v145
					v166 = v171 * math.sin(v172)
				end
				v25.sx = v165
				v25.sy = v166
			end
			v25.scale = v25.scale * (v136 + 1)
			v25.dy = v25.dy - v127.lift * p24.h * (v127.grow <= 0 and 0 or v136 / v127.grow)
		else
			local v173 = v_u_1.level
			local v174 = v173.inS
			local v175 = v121 / math.max(v174, 1e-6)
			local v176 = math.clamp(v175, 0, 1)
			local v177 = v123 - v121
			local v178 = v173.outS
			local v179 = v177 / math.max(v178, 1e-6)
			local v180 = v176 * math.clamp(v179, 0, 1)
			local v181 = 1 - math.clamp(v180, 0, 1)
			local v182 = 1 - v181 * v181 * v181
			v25.scale = v25.scale * (1 + v173.grow * v182)
			v25.dy = v25.dy - v173.lift * p24.h * v182
			v25.halo = v25.halo * (v182 * 0.6 + 1)
			local v183 = v25.rays
			local v184 = v35 * 0.6
			v25.rays = math.max(v183, v184) * (v182 * 0.25 + 1)
			local v185 = v_u_5.slamS
			local v186 = v121 / math.max(v185, 1e-6)
			v25.slam = math.clamp(v186, 0, 1)
			local v187 = v_u_5.turnS
			local v188 = v121 / math.max(v187, 1e-6)
			v25.turn = math.clamp(v188, 0, 1)
			if not v26 then
				v25.burst = {
					["t0"] = nil,
					["kind"] = nil,
					["at"] = "pill",
					["t0"] = v125,
					["kind"] = v126
				}
				if v121 < v173.shineS then
					v25.shine = v121 / v173.shineS
				end
			end
			if v126 == "max" then
				local v189 = v173.shake
				local v190 = v_u_1.unlock.shakeS
				local v191 = v_u_1.unlock.shakeHz
				local v192, v193
				if v121 < 0 or (v190 <= v121 or v189 <= 0) then
					v192 = 0
					v193 = 0
				else
					local v194 = 1 - v121 / v190
					local v195 = v194 * v194
					local v196 = v189 * v195
					local v197 = 6.283185307179586 * v191 * v121
					v192 = v196 * math.sin(v197)
					local v198 = v189 * 0.6 * v195
					local v199 = 6.283185307179586 * v191 * 1.3 * v121
					v193 = v198 * math.sin(v199)
				end
				v25.sx = v192
				v25.sy = v193
			end
		end
	elseif v118.beat == "rest" or v118.beat == "count" then
		local v200 = v118.started
		if v200 > 0 and not v26 then
			local v201 = v_u_4.hitAt(p21, v200, p23)
			local v202 = p21.steps[v200]
			if p22 - v201 < v_u_1.sparks.s then
				v25.burst = {
					["t0"] = v201,
					["kind"] = v202.max and "max" or (v202.kind == "unlock" and "unlock" or "level"),
					["at"] = v202.kind == "unlock" and "card" or "pill"
				}
			end
		end
	end
	if v25.burst and p22 - v25.burst.t0 >= v_u_1.sparks.s then
		v25.burst = nil
	end
	return v25
end
function v_u_4.spark(p203, p204, p205) -- name: spark
	-- upvalues: (copy) v_u_1
	local v206 = v_u_1.sparks
	local v207 = math.max(1, p204)
	local v208 = p203 * 137.508
	local v209 = math.rad(v208)
	local v210 = v206.reach[1]
	local v211 = v206.reach[2]
	local v212 = p203 * 7 % v207 / v207
	local v213 = v210 + (v211 - v210) * v212
	local v214 = 1 - math.clamp(p205, 0, 1)
	local v215 = 1 - v214 * v214 * v214
	local v216 = v206.size[1]
	local v217 = v206.size[2]
	local v218 = p203 * 5 % v207 / v207
	local v219 = (v216 + (v217 - v216) * v218) * (1 - math.clamp(p205, 0, 1) * 0.55)
	return {
		["x"] = math.sin(v209) * v213 * v215,
		["y"] = -math.cos(v209) * v213 * v215,
		["fall"] = v206.fall * p205 * p205,
		["size"] = v219,
		["rotation"] = p205 * 280 * (p203 % 2 == 0 and 1 or -1) + 45,
		["fade"] = math.clamp(p205, 0, 1) ^ 2
	}
end
function v_u_4.shimmer(p220, p221, p222) -- name: shimmer
	-- upvalues: (copy) v_u_1
	local v223 = v_u_1.grand.shimmer
	local v224 = math.max(1, p221)
	local v225 = v223.riseS
	local v226 = (p222 / math.max(v225, 1e-6) + (p220 - 1) / v224) % 1
	local v227 = p220 * 0.6180339887 % 1 * 2 - 1
	local v228 = 3.141592653589793 * v226
	return v227, v226, 1 - math.sin(v228)
end
function v_u_4.plusAt(p229) -- name: plusAt
	-- upvalues: (copy) v_u_1
	local v230 = v_u_1.plus
	local v231 = v230.popS + v230.holdS + v230.flyS
	local v232 = math.clamp(p229, 0, 1) * v231
	if v232 < v230.popS then
		local v233 = v232 / v230.popS
		return 1 + 2.70158 * (v233 - 1) ^ 3 + 1.70158 * (v233 - 1) ^ 2, 0, 0
	end
	if v232 < v230.popS + v230.holdS then
		return 1, 0, 0
	end
	local v234 = (v232 - v230.popS - v230.holdS) / v230.flyS
	local v235 = math.clamp(v234, 0, 1)
	local v236 = (v230.to - 1) * v235 + 1
	local v237 = 1 - math.clamp(v235, 0, 1)
	return v236, 1 - v237 * v237 * v237, v235 * v235
end
return v_u_4