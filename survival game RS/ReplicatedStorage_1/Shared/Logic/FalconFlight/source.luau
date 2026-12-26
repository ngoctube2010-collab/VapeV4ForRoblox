local v_u_1 = require("../Config/Falcon")
local v_u_2 = require("./Hash")
local v_u_3 = v_u_1.flight
local v_u_4 = v_u_1.idle
local v5 = {}
local function v_u_13(p6, p7) -- name: unit
	-- upvalues: (copy) v_u_2
	local v8
	if p6 == p6 and p6 > (-1 / 0) then
		v8 = p6 < (1 / 0)
	else
		v8 = false
	end
	local v9
	if v8 then
		local v10 = math.abs(p6)
		v9 = math.floor(v10) % 4294967296
	else
		v9 = 0
	end
	local v11
	if p7 == p7 and p7 > (-1 / 0) then
		v11 = p7 < (1 / 0)
	else
		v11 = false
	end
	local v12 = not v11 and 0 or math.floor(p7) % 4294967296
	return v_u_2.fmix(v_u_2.step(v9, v12)) / 4294967296
end
function v5.lift(p14) -- name: lift
	-- upvalues: (copy) v_u_3
	local v15
	if p14 == p14 and p14 > (-1 / 0) then
		v15 = p14 < (1 / 0)
	else
		v15 = false
	end
	local v16 = (not v15 and 0 or math.max(0, p14)) * v_u_3.lift
	local v17 = v_u_3.liftMin
	local v18 = v_u_3.liftMax
	return math.clamp(v16, v17, v18)
end
function v5.arc(p19, p20, p21, p22, p23, p24, p25, p26) -- name: arc
	local v27 = math.clamp(p26, 0, 1)
	local v28 = 1 - v27
	local v29 = (p19 + p22) / 2
	local v30 = (p20 + p23) / 2 + p25 * 2
	local v31 = (p21 + p24) / 2
	local v32 = v28 * v28
	local v33 = v28 * 2 * v27
	local v34 = v27 * v27
	return v32 * p19 + v33 * v29 + v34 * p22, v32 * p20 + v33 * v30 + v34 * p23, v32 * p21 + v33 * v31 + v34 * p24
end
function v5.ease(p35) -- name: ease
	return math.clamp(p35, 0, 1) ^ 1.6
end
function v5.legS(p36, p37) -- name: legS
	-- upvalues: (copy) v_u_3
	local v38
	if p36 == p36 and p36 > (-1 / 0) then
		v38 = p36 < (1 / 0)
	else
		v38 = false
	end
	if v38 then
		local v39
		if p37 == p37 and p37 > (-1 / 0) then
			v39 = p37 < (1 / 0)
		else
			v39 = false
		end
		if v39 then
			local v40 = v_u_3.minLegS
			local v41 = p37 - p36
			return math.max(v40, v41)
		end
	end
	return v_u_3.minLegS
end
function v5.hover(p42, p43, p44, p45, p46) -- name: hover
	-- upvalues: (copy) v_u_3
	local v47 = v_u_3.hover
	local v48
	if p45 == p45 and p45 > (-1 / 0) then
		v48 = p45 < (1 / 0)
	else
		v48 = false
	end
	local v49 = p46 + (not v48 and 0 or p45) / v47.turnS * 2 * 3.141592653589793
	return p42 + math.cos(v49) * v47.radius, p43 + v47.up, p44 + math.sin(v49) * v47.radius
end
function v5.flap(p50, p51) -- name: flap
	-- upvalues: (copy) v_u_3
	local v52 = 1 - (1 - v_u_3.flapDive) * math.clamp(p51 or 0, 0, 1)
	local v53
	if p50 == p50 and p50 > (-1 / 0) then
		v53 = p50 < (1 / 0)
	else
		v53 = false
	end
	local v54 = v_u_3.flapDeg * v52
	local v55 = (not v53 and 0 or p50) * v_u_3.flapHz * 2 * 3.141592653589793
	return v54 * math.sin(v55)
end
local v_u_56 = (v_u_4.lookS[1] + v_u_4.lookS[2]) / 2
local function v_u_59(p57, p58) -- name: look
	-- upvalues: (copy) v_u_13, (copy) v_u_4
	return v_u_13(p57, p58 * 2 + 1) < 0.33 and 0 or (v_u_13(p57, p58 * 2 + 2) * 2 - 1) * v_u_4.lookDeg, (v_u_13(p57, p58 * 2 + 7) * 2 - 1) * v_u_4.pitchDeg
end
local v_u_60 = (v_u_4.ruffleEvery[1] + v_u_4.ruffleEvery[2]) / 2
function v5.idleFresh(p61, p62) -- name: idleFresh
	-- upvalues: (copy) v_u_56, (copy) v_u_4, (copy) v_u_13, (copy) v_u_59, (copy) v_u_60
	local v63
	if p62 == p62 and p62 > (-1 / 0) then
		v63 = p62 < (1 / 0)
	else
		v63 = false
	end
	local v64 = not v63 and 0 or p62
	local v65 = v64 / v_u_56
	local v66 = math.floor(v65)
	local v67 = v66 - 1
	local v68 = (v_u_4.lookS[2] - v_u_4.lookS[1]) / 2
	local v69 = v66 * v_u_56 + v_u_13(p61, v66 * 2 + 5) * v68
	local v70
	if v64 < v69 then
		v67 = v66 - 2
		v70 = v66 - 1
		local v71 = v66 - 1
		local v72 = (v_u_4.lookS[2] - v_u_4.lookS[1]) / 2
		v69 = v71 * v_u_56 + v_u_13(p61, v71 * 2 + 5) * v72
	else
		v70 = v66
	end
	local v73, v74 = v_u_59(p61, v67)
	local v75, v76 = v_u_59(p61, v70)
	local v77 = (v64 - v69) / v_u_4.turnS
	local v78 = math.clamp(v77, 0, 1)
	local v79 = v78 * v78 * (3 - v78 * 2)
	local v80 = v64 / v_u_60
	local v81 = math.floor(v80)
	local v82 = (v64 - (v81 * v_u_60 + v_u_13(p61, v81 * 3 + 1000003) * (v_u_60 - v_u_4.ruffleS))) / v_u_4.ruffleS
	local v83 = v73 + (v75 - v73) * v79
	local v84 = v74 + (v76 - v74) * v79
	if v82 < 0 or v82 > 1 then
		return v83, v84, 0
	end
	local v85 = v82 * 3.141592653589793
	return v83, v84, math.sin(v85)
end
local v_u_86 = {}
local v_u_87 = 0
function v5.idle(p88, p89) -- name: idle
	-- upvalues: (copy) v_u_56, (copy) v_u_60, (copy) v_u_86, (ref) v_u_87, (copy) v_u_4, (copy) v_u_13, (copy) v_u_59
	local v90
	if p89 == p89 and p89 > (-1 / 0) then
		v90 = p89 < (1 / 0)
	else
		v90 = false
	end
	local v91 = not v90 and 0 or p89
	local v92 = v91 / v_u_56
	local v93 = math.floor(v92)
	local v94 = v91 / v_u_60
	local v95 = math.floor(v94)
	local v96 = v_u_86[p88]
	if v96 == nil then
		if v_u_87 >= 64 then
			local v97 = v_u_86
			table.clear(v97)
			v_u_87 = 0
		end
		v96 = {
			["k"] = (1 / 0),
			["turn"] = 0,
			["after"] = nil,
			["start"] = 0,
			["y0"] = 0,
			["p0"] = 0,
			["y1"] = 0,
			["p1"] = 0,
			["j"] = (1 / 0),
			["rStart"] = 0
		}
		v_u_86[p88] = v96
		v_u_87 = v_u_87 + 1
	end
	if v96.k ~= v93 then
		v96.k = v93
		local v98 = (v_u_4.lookS[2] - v_u_4.lookS[1]) / 2
		v96.turn = v93 * v_u_56 + v_u_13(p88, v93 * 2 + 5) * v98
		v96.after = nil
	end
	local v99 = v96.turn <= v91
	if v96.after ~= v99 then
		v96.after = v99
		local v100 = v93 - 1
		v96.start = v96.turn
		local v101
		if v99 then
			v101 = v93
		else
			v100 = v93 - 2
			v101 = v93 - 1
			local v102 = v93 - 1
			local v103 = (v_u_4.lookS[2] - v_u_4.lookS[1]) / 2
			v96.start = v102 * v_u_56 + v_u_13(p88, v102 * 2 + 5) * v103
		end
		local v104, v105 = v_u_59(p88, v100)
		v96.y0 = v104
		v96.p0 = v105
		local v106, v107 = v_u_59(p88, v101)
		v96.y1 = v106
		v96.p1 = v107
	end
	local v108 = (v91 - v96.start) / v_u_4.turnS
	local v109 = math.clamp(v108, 0, 1)
	local v110 = v109 * v109 * (3 - v109 * 2)
	local v111 = v96.y0 + (v96.y1 - v96.y0) * v110
	local v112 = v96.p0 + (v96.p1 - v96.p0) * v110
	if v96.j ~= v95 then
		v96.j = v95
		v96.rStart = v95 * v_u_60 + v_u_13(p88, v95 * 3 + 1000003) * (v_u_60 - v_u_4.ruffleS)
	end
	local v113 = (v91 - v96.rStart) / v_u_4.ruffleS
	local v114
	if v113 >= 0 and v113 <= 1 then
		local v115 = v113 * 3.141592653589793
		v114 = math.sin(v115)
	else
		v114 = 0
	end
	return v111, v112, v114
end
function v5.idleNext(p116, p117) -- name: idleNext
	-- upvalues: (copy) v_u_56, (copy) v_u_4, (copy) v_u_13, (copy) v_u_60
	local v118
	if p117 == p117 and p117 > (-1 / 0) then
		v118 = p117 < (1 / 0)
	else
		v118 = false
	end
	local v119 = not v118 and 0 or p117
	local v120 = v119 / v_u_56
	local v121 = math.floor(v120)
	local v122 = (v_u_4.lookS[2] - v_u_4.lookS[1]) / 2
	local v123 = v121 * v_u_56 + v_u_13(p116, v121 * 2 + 5) * v122
	local v124 = false
	local v125 = (1 / 0)
	local v126 = (1 / 0)
	if v123 <= v119 and v119 < v123 + v_u_4.turnS then
		v125 = v123 + v_u_4.turnS
		v124 = true
	elseif v119 < v123 then
		v126 = v123
	else
		local v127 = v121 + 1
		local v128 = (v_u_4.lookS[2] - v_u_4.lookS[1]) / 2
		v126 = v127 * v_u_56 + v_u_13(p116, v127 * 2 + 5) * v128
	end
	local v129 = v119 / v_u_60
	local v130 = math.floor(v129)
	local v131 = v130 * v_u_60 + v_u_13(p116, v130 * 3 + 1000003) * (v_u_60 - v_u_4.ruffleS)
	if v131 <= v119 and v119 <= v131 + v_u_4.ruffleS then
		local v132 = v131 + v_u_4.ruffleS
		v125 = math.min(v125, v132)
		v124 = true
	else
		local v133 = (v130 + 1) * v_u_60 + v_u_13(p116, (v130 + 1) * 3 + 1000003) * (v_u_60 - v_u_4.ruffleS)
		if v119 < v131 then
			v133 = v131
		end
		v126 = math.min(v126, v133)
	end
	if v124 then
		return true, v125
	else
		return false, v126
	end
end
function v5.tier(p134) -- name: tier
	-- upvalues: (copy) v_u_1
	local v135 = v_u_1.tiers
	local v136
	if p134 then
		v136 = v135[p134]
	else
		v136 = nil
	end
	return v136 or v135.Mid
end
return v5