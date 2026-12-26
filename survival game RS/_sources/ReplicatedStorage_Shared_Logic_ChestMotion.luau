local v1 = require("../Config/Cards")
local v_u_2 = v1.ui.chest.model
local v_u_3 = v1.ui.chest.reveal
local v_u_4 = v_u_2.times
local v_u_5 = v_u_3.shake.pulseS
local v_u_11 = {
	["TIMES"] = v_u_4,
	["PULSE"] = v_u_5,
	["SPARK_LIFE"] = 0.7,
	["kind"] = function(p6) -- name: kind
		return p6 == "crate" and "chest" or "crate"
	end,
	["lights"] = function(p7) -- name: lights
		-- upvalues: (copy) v_u_2
		local v8 = v_u_2.lights[p7] or v_u_2.lights.worn
		return {
			["color"] = v8.color,
			["seam"] = v8.seam,
			["peak"] = v8.peak,
			["rest"] = v8.rest,
			["flash"] = v8.flash,
			["leak"] = v8.leak or 0,
			["core"] = v8.core
		}
	end,
	["wind"] = function(p9) -- name: wind
		-- upvalues: (copy) v_u_3
		local v10 = v_u_3.wind
		return v10[p9] or v10.worn
	end,
	["rest"] = function() -- name: rest
		return {
			["sx"] = 1,
			["sy"] = 1,
			["sz"] = 1,
			["hop"] = 0,
			["roll"] = 0,
			["yaw"] = 0,
			["pitch"] = 0,
			["lid"] = 0,
			["lift"] = 0,
			["fly"] = -1,
			["lidAlpha"] = 0,
			["leak"] = 0,
			["light"] = 0,
			["flash"] = 0,
			["rays"] = 0,
			["gem"] = 0,
			["lining"] = 0,
			["spark"] = -1
		}
	end
}
local function v_u_21(p12, p13) -- name: keys
	if p12 <= p13[1][1] then
		return p13[1][2]
	end
	for v14 = 1, #p13 - 1 do
		local v15 = p13[v14]
		local v16 = p13[v14 + 1]
		if p12 > v16[1] then
			continue
		end
		local v17 = v15[2]
		local v18 = v16[2] - v15[2]
		local v19 = (p12 - v15[1]) / (v16[1] - v15[1])
		local v20 = math.clamp(v19, 0, 1)
		return v17 + v18 * (v20 * v20 * (3 - v20 * 2))
	end
	return p13[#p13][2]
end
local function v_u_46(p22, p23, p24) -- name: drop
	-- upvalues: (copy) v_u_4, (copy) v_u_11
	local v25 = v_u_4.land
	if p23 < v25 then
		local v26 = math.max(0, p23) / v25
		p22.hop = v_u_4.fall * (1 - v26 * v26)
		p22.sy = 1 + 0.16 * v26
		p22.sx = 1 - 0.07 * v26
		p22.sz = p22.sx
		p22.pitch = -4 * v26
	else
		local v27 = p23 - v25
		local v28 = -v27 / 0.16
		local v29 = math.exp(v28) * -0.28
		local v30 = 6.283185307179586 * v27 / 0.34
		local v31 = v29 * math.cos(v30)
		p22.sy = v31 + 1
		p22.sx = 1 - v31 * 0.55
		p22.sz = p22.sx
		local v32
		if v27 > 0.08 and v27 < 0.32 then
			local v33 = 3.141592653589793 * (v27 - 0.08) / 0.24
			local v34 = math.sin(v33)
			v32 = math.max(0, v34) * 0.34
		else
			v32 = 0
		end
		p22.hop = v32
		local v35 = -v27 / 0.1
		local v36 = math.exp(v35) * 3
		local v37 = 6.283185307179586 * v27 / 0.2
		p22.pitch = v36 * math.sin(v37)
		local v38 = 6.283185307179586 * (v27 - 0.03) / 0.22
		local v39 = math.sin(v38)
		local v40 = math.max(0, v39)
		local v41 = -v27 / 0.12
		local v42 = v40 * math.exp(v41)
		p22.lid = v42 * 6
		p22.lift = v42 * 0.06
		local v43 = v_u_11.lights(p24).leak
		local v44 = v27 / 0.4
		local v45 = math.clamp(v44, 0, 1)
		p22.leak = v43 * (v45 * v45 * (3 - v45 * 2))
	end
end
local function v_u_93(p47, p48, p49, p50) -- name: wind
	-- upvalues: (copy) v_u_11, (copy) v_u_4, (copy) v_u_5
	local v51 = v_u_11.wind(p49)
	local v52 = v_u_4.crouchS
	local v53 = (p50 or v51) - v52
	local v54 = math.max(0, p48) / v_u_5
	local v55 = math.floor(v54)
	local v56 = math.max(0, p48) - v55 * v_u_5
	local v57 = (v51 - v52) / v_u_5
	local v58 = math.floor(v57)
	local v59 = math.max(0, v58)
	local v60 = v59 <= 0 and 1 or math.min(v55, v59) / v59
	local v61 = v60 * 8 + 6
	local v62 = 1 - v56 / 0.34
	local v63 = math.clamp(v62, 0, 1)
	local v64 = 6.283185307179586 * v56 / 0.17
	local v65 = math.sin(v64) * v63
	local v66
	if p50 == nil or v53 >= p48 then
		v66 = 0
	else
		local v67 = (p48 - v53) / v52
		local v68 = math.clamp(v67, 0, 1)
		v66 = v68 * v68 * (3 - v68 * 2)
	end
	local v69 = 1 - v66
	local v70 = v61 * v65 * v69
	local v71 = 6.283185307179586 * p48 * 19
	p47.roll = v70 + math.sin(v71) * 2.2 * v66
	local v72 = v61 * 0.4
	local v73 = 6.283185307179586 * v56 / 0.17 + 0.9
	p47.yaw = v72 * math.sin(v73) * v63 * v69
	local v74 = v56 / 0.16
	local v75 = math.clamp(v74, 0, 1)
	local v76
	if v56 < 0.16 then
		local v77 = v60 * 0.13 + 0.12
		local v78 = 3.141592653589793 * v75
		v76 = v77 * math.sin(v78) * v69
	else
		v76 = 0
	end
	p47.hop = v76
	local v79 = v56 - 0.16
	local v80
	if v79 > 0 then
		local v81 = (v60 * 0.5 + 1) * -0.08
		local v82 = -v79 / 0.07
		local v83 = v81 * math.exp(v82)
		local v84 = 6.283185307179586 * v79 / 0.18
		v80 = v83 * math.cos(v84)
	else
		local v85 = 3.141592653589793 * v75
		v80 = math.sin(v85) * 0.05
	end
	p47.sy = v80 * v69 + 1 - v66 * 0.17
	p47.sx = 1 - v80 * 0.5 * v69 + v66 * 0.08
	p47.sz = p47.sx
	local v86 = 6.283185307179586 * v56 / 0.17
	local v87 = math.sin(v86)
	local v88 = math.abs(v87) * v63
	if v_u_11.kind(p49) == "chest" then
		p47.lid = (v60 * 4 + 3) * v88 * v69
		p47.lift = (v60 * 0.04 + 0.04) * v88 * v69
	else
		p47.lid = (v60 * 2 + 1.5) * v88 * v69
		p47.lift = (v60 * 0.04 + 0.12) * v88 * v69
	end
	local v89 = v_u_11.lights(p49).leak + 0.2
	local v90 = p48 / v51
	local v91 = v89 + math.clamp(v90, 0, 1) * 0.35 + v88 * 0.6 * v69 + v66 * 0.4
	p47.leak = math.clamp(v91, 0, 1)
	p47.light = v88 * 0.25 * v69
	local v92 = p48 / v51
	p47.gem = math.clamp(v92, 0, 1)
end
local function v_u_100(p94, p95, p96) -- name: burst
	-- upvalues: (copy) v_u_21, (copy) v_u_11
	p94.sy = v_u_21(p95, {
		{ 0, 0.83 },
		{ 0.06, 1.14 },
		{ 0.16, 0.93 },
		{ 0.27, 1.035 },
		{ 0.4, 1 }
	})
	p94.sx = v_u_21(p95, {
		{ 0, 1.08 },
		{ 0.06, 0.94 },
		{ 0.16, 1.035 },
		{ 0.27, 0.985 },
		{ 0.4, 1 }
	})
	p94.sz = p94.sx
	p94.hop = v_u_21(p95, {
		{ 0, 0 },
		{ 0.08, 0.24 },
		{ 0.19, 0 },
		{ 0.25, 0.04 },
		{ 0.31, 0 }
	})
	p94.roll = 0
	p94.yaw = 0
	local v97 = v_u_11.lights(p96)
	if v_u_11.kind(p96) == "chest" then
		p94.lid = v_u_21(p95, {
			{ 0, 0 },
			{ 0.09, 128 },
			{ 0.2, 95 },
			{ 0.3, 110 },
			{ 0.42, 102 },
			{ 0.56, 105 }
		})
		local v98 = (p95 - 0.03) / 0.08
		p94.lining = math.clamp(v98, 0, 1)
	elseif p95 < 0.05 then
		p94.lid = math.max(0, p95) / 0.05 * 38
		p94.lift = math.max(0, p95) / 0.05 * 0.2
	else
		p94.lid = 38
		p94.lift = 0.2
		p94.fly = p95 - 0.05
		local v99 = (p95 - 0.26) / 0.2
		p94.lidAlpha = math.clamp(v99, 0, 1)
	end
	p94.flash = v_u_21(p95, {
		{ 0, 0 },
		{ 0.04, 1 },
		{ 0.22, 0.75 },
		{ 0.6, 0 }
	})
	p94.rays = v_u_21(p95, {
		{ 0, 0.1 },
		{ 0.06, 1 },
		{ 0.6, 1.1 }
	})
	p94.light = v_u_21(p95, {
		{ 0, 0.3 },
		{ 0.04, 1 },
		{ 0.5, v97.rest }
	})
	p94.leak = v_u_21(p95, {
		{ 0, 1 },
		{ 0.06, 0 }
	})
	p94.gem = v_u_21(p95, {
		{ 0, 1 },
		{ 0.3, 1 },
		{ 0.6, 0 }
	})
	p94.spark = p95
end
function v_u_11.at(p101, p102, p103, p104) -- name: at
	-- upvalues: (copy) v_u_11, (copy) v_u_46, (copy) v_u_4, (copy) v_u_93, (copy) v_u_100
	local v105 = v_u_11.rest()
	if p102 == "drop" then
		v_u_46(v105, p103, p101)
		return v105
	elseif p102 == "idle" then
		local v106 = 6.283185307179586 * p103 / v_u_4.idleS
		local v107 = math.sin(v106)
		v105.sy = v107 * 0.018 + 1
		v105.sx = 1 - v107 * 0.009
		v105.sz = v105.sx
		v105.leak = v_u_11.lights(p101).leak * (v107 * 0.15 + 0.85)
		return v105
	elseif p102 == "wind" then
		v_u_93(v105, p103, p101, p104)
		return v105
	else
		if p102 == "open" then
			v_u_100(v105, p103, p101)
			local v108 = v_u_4.restS
			if v108 < p103 then
				local v109 = 6.283185307179586 * (p103 - v108) / v_u_4.idleS
				local v110 = math.sin(v109)
				v105.sy = v110 * 0.012 + 1
				v105.sx = 1 - v110 * 0.006
				v105.sz = v105.sx
			end
		end
		return v105
	end
end
local v_u_111 = table.freeze(v_u_11.rest())
function v_u_11.idleInto(p112, p113, p114) -- name: idleInto
	-- upvalues: (copy) v_u_111, (copy) v_u_4, (copy) v_u_11
	for v115, v116 in v_u_111 do
		p112[v115] = v116
	end
	local v117 = 6.283185307179586 * p114 / v_u_4.idleS
	local v118 = math.sin(v117)
	p112.sy = v118 * 0.018 + 1
	p112.sx = 1 - v118 * 0.009
	p112.sz = p112.sx
	p112.leak = v_u_11.lights(p113).leak * (v118 * 0.15 + 0.85)
	return p112
end
function v_u_11.opened(p119) -- name: opened
	-- upvalues: (copy) v_u_11
	local v120 = v_u_11.rest()
	local v121 = v_u_11.lights(p119)
	if v_u_11.kind(p119) == "chest" then
		v120.lid = 105
		v120.lining = 1
	else
		v120.lid = 38
		v120.lift = 0.2
		v120.fly = 2
		v120.lidAlpha = 1
	end
	v120.light = v121.rest
	return v120
end
function v_u_11.cracked(p122, p123) -- name: cracked
	-- upvalues: (copy) v_u_11
	local v124 = math.clamp(p123, 0, 1)
	if v124 >= 1 then
		return v_u_11.opened(p122)
	end
	local v125 = v_u_11.rest()
	local v126 = v_u_11.lights(p122)
	if v_u_11.kind(p122) == "chest" then
		v125.lid = v124 * 105
		v125.lining = v124
	else
		v125.lid = v124 * 38
		v125.lift = v124 * 0.2
	end
	local v127 = v126.leak
	v125.leak = math.max(v127, v124)
	v125.light = v126.rest * v124
	return v125
end
local v_u_128 = { 1, 9.5, 6 }
function v_u_11.flight(p129) -- name: flight
	-- upvalues: (copy) v_u_128
	local v130 = v_u_128[1] * p129
	local v131 = v_u_128[2] * p129 - p129 * 13 * p129
	local v132 = v_u_128[3] * p129
	local v133 = p129 * 520
	local v134 = math.rad(v133)
	local v135 = p129 * 70
	local v136 = math.rad(v135)
	local v137 = p129 * -160
	return v130, v131, v132, v134, v136, math.rad(v137)
end
function v_u_11.spark(p138, p139) -- name: spark
	-- upvalues: (copy) v_u_2
	if p139 < 0 or p139 > 0.7 then
		return nil
	end
	local v140 = v_u_2.sparks
	local v141 = (p138 - 1) / v140 * 2 * 3.141592653589793 + 0.5
	local v142 = math.cos(v141) * (p138 % 3 * 1.5 + 7)
	local v143 = p138 % 2 * 2 + 10
	local v144 = math.sin(v141) * 4.5
	local v145 = 1 - p139 / 0.7
	local v146 = math.clamp(v145, 0, 1)
	return {
		["x"] = v142 * p139,
		["y"] = v143 * p139 - p139 * 15 * p139,
		["z"] = v144 * p139,
		["size"] = v146 * 0.75 + 0.45,
		["spin"] = p139 * 400 * (p138 % 2 == 0 and 1 or -1) + 45,
		["alpha"] = 1 - v146 * 0.92
	}
end
function v_u_11.segment(p147, p148, p149) -- name: segment
	-- upvalues: (copy) v_u_2
	local v150 = p149 * p148
	local v151 = math.max(0.03, v150) / 3
	local v152 = v_u_2.rayW[1]
	return {
		["length"] = v151,
		["width"] = v152 + (v_u_2.rayW[2] - v152) * p147 / 3,
		["up"] = (p147 - 0.5) * v151,
		["alpha"] = v_u_2.rayAlpha[p147] or 0.8
	}
end
function v_u_11.shine(p153, p154) -- name: shine
	-- upvalues: (copy) v_u_11
	if p154.rays <= 0.01 then
		return 0
	end
	local v155 = p154.flash * 1.6
	return math.clamp(v155, 0, 1) * v_u_11.lights(p153).flash
end
function v_u_11.glow(p156) -- name: glow
	local v157 = p156.light
	local v158 = p156.leak * 0.6
	local v159 = p156.flash
	local v160 = math.max(v157, v158, v159)
	return math.clamp(v160, 0, 1)
end
function v_u_11.gap(p161, p162) -- name: gap
	if p161.fly >= 0 or p161.lid > 20 then
		return 0
	end
	local v163 = p161.lift
	local v164 = p162 * 0.5
	local v165 = p161.lid
	local v166 = math.max(0, v165)
	local v167 = math.rad(v166)
	return v163 + v164 * math.sin(v167)
end
return v_u_11