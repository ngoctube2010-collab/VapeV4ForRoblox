local v_u_1 = require("../Config/Reveal")
local v_u_2 = {}
local v_u_3 = v_u_1.counter
local v_u_4 = 1
local v_u_5 = 1
local function v_u_14() -- name: solve
	-- upvalues: (ref) v_u_3, (ref) v_u_4, (ref) v_u_5
	local v6 = v_u_3.anchor.at
	local v7 = v_u_3.anchor.value / (v_u_3.rate * v6 + 1)
	local v8 = math.log10(v7)
	local v9 = v_u_3.top.at
	local v10 = v_u_3.top.value / (v_u_3.rate * v9 + 1)
	local v11 = math.log10(v10) / v8
	local v12 = math.log(v11)
	local v13 = v_u_3.top.at / v_u_3.anchor.at
	v_u_4 = v12 / math.log(v13)
	v_u_5 = v8 / v_u_3.anchor.at ^ v_u_4
end
function v_u_2.sync(p15) -- name: sync
	-- upvalues: (ref) v_u_3, (copy) v_u_1, (copy) v_u_14
	v_u_3 = p15 or v_u_1.counter
	v_u_14()
end
v_u_14()
function v_u_2.shape() -- name: shape
	-- upvalues: (ref) v_u_5, (ref) v_u_4
	return v_u_5, v_u_4
end
local function v_u_25(p16) -- name: tauOf
	-- upvalues: (ref) v_u_3, (ref) v_u_5, (ref) v_u_4
	if p16 <= 1 then
		return 0
	end
	local v17 = math.log10(p16)
	local v18 = 1
	local v19 = 0
	while true do
		local v20 = math.max(v18, 0)
		local v21 = v_u_3.rate * v20 + 1
		if math.log10(v21) + v_u_5 * v20 ^ v_u_4 >= v17 or v18 >= 10000 then
			break
		end
		v18 = v18 * 2
	end
	for _ = 1, 64 do
		local v22 = (v19 + v18) / 2
		local v23 = math.max(v22, 0)
		local v24 = v_u_3.rate * v23 + 1
		if math.log10(v24) + v_u_5 * v23 ^ v_u_4 < v17 then
			v19 = v22
		else
			v18 = v22
		end
	end
	return v18
end
function v_u_2.plays(p26) -- name: plays
	-- upvalues: (ref) v_u_3
	return v_u_3.minOneIn <= p26
end
function v_u_2.target(p27) -- name: target
	local v28 = p27 + 0.5
	local v29 = math.floor(v28)
	return math.max(1, v29)
end
function v_u_2.counterSeconds(p30) -- name: counterSeconds
	-- upvalues: (copy) v_u_2, (ref) v_u_3, (copy) v_u_25
	if not v_u_2.plays(p30) then
		return 0
	end
	local v31 = v_u_3.secret
	if v31 == nil or p30 < v31.from then
		v31 = nil
	else
		local v32 = v31.from - 1
		local v33 = v_u_25((math.max(v32, 1)))
		local v34 = v33 * (v_u_3.top.at >= v33 and 1 or v_u_3.top.at / v33)
		local v35 = v_u_3.hold + v34
		local v36 = v_u_3.maxSeconds
		math.min(v35, v36)
	end
	if not v31 then
		local v37 = v_u_3.secret
		local v38
		if v37 == nil or p30 < v37.from then
			v37 = nil
			v38 = 0
		else
			local v39 = v37.from - 1
			local v40 = v_u_25((math.max(v39, 1)))
			local v41 = v40 * (v_u_3.top.at >= v40 and 1 or v_u_3.top.at / v40)
			local v42 = v_u_3.hold + v41
			local v43 = v_u_3.maxSeconds
			v38 = math.min(v42, v43)
		end
		local v44
		if v37 then
			v44 = v38 + v37.stallS + v37.surgeS
		else
			local v45 = v_u_25((math.max(p30, 1)))
			local v46 = v45 * (v_u_3.top.at >= v45 and 1 or v_u_3.top.at / v45)
			v44 = v_u_3.hold + v46
		end
		local v47 = v_u_3.maxSeconds
		return math.min(v44, v47)
	end
	local v48 = v_u_3.secret
	local v49
	if v48 == nil or p30 < v48.from then
		v48 = nil
		v49 = 0
	else
		local v50 = v48.from - 1
		local v51 = v_u_25((math.max(v50, 1)))
		local v52 = v51 * (v_u_3.top.at >= v51 and 1 or v_u_3.top.at / v51)
		local v53 = v_u_3.hold + v52
		local v54 = v_u_3.maxSeconds
		v49 = math.min(v53, v54)
	end
	if v48 then
		return v49 + v48.stallS + v48.surgeS
	end
	local v55 = v_u_25((math.max(p30, 1)))
	local v56 = v55 * (v_u_3.top.at >= v55 and 1 or v_u_3.top.at / v55)
	return v_u_3.hold + v56
end
function v_u_2.uncover(p57, p58, p59) -- name: uncover
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v60 = v_u_1.silhouette
	local v61 = (type(p59) ~= "number" or p59 <= 0) and 1 or p59
	local v62 = (v_u_1.slowdown.seconds + v_u_2.counterSeconds(p57)) * v61 - v60.early
	if v62 <= 0 or v62 <= p58 then
		return 1
	end
	if p58 <= 0 then
		return 0
	end
	local v63 = (p58 / v62) ^ v60.power
	return math.clamp(v63, 0, 1)
end
function v_u_2.counterValue(p64, p65, p66) -- name: counterValue
	-- upvalues: (ref) v_u_3, (copy) v_u_25, (copy) v_u_2, (ref) v_u_5, (ref) v_u_4
	if p66 <= 0 or p66 <= p65 then
		return p64
	end
	local v67 = v_u_3.secret
	local v68
	if v67 == nil or p64 < v67.from then
		v67 = nil
		v68 = 0
	else
		local v69 = v67.from - 1
		local v70 = v_u_25((math.max(v69, 1)))
		local v71 = v70 * (v_u_3.top.at >= v70 and 1 or v_u_3.top.at / v70)
		local v72 = v_u_3.hold + v71
		local v73 = v_u_3.maxSeconds
		v68 = math.min(v72, v73)
	end
	if not v67 then
		local v74 = v_u_25((math.max(p64, 1)))
		local v75 = v_u_3.top.at >= v74 and 1 or v_u_3.top.at / v74
		local v76 = v74 * v75
		local v77 = math.max(p65, 0) * (v_u_3.hold + v76) / p66
		if v77 < v_u_3.hold then
			return 1
		end
		local v78 = (v77 - v_u_3.hold) / v75
		local v79 = math.max(v78, 0)
		local v80 = v_u_3.rate * v79 + 1
		local v81 = 10 ^ (math.log10(v80) + v_u_5 * v79 ^ v_u_4) + 1e-9
		local v82 = math.floor(v81)
		local v83 = math.min(p64, v82)
		return math.max(1, v83)
	end
	local v84 = math.max(p65, 0)
	local v85 = v_u_3.secret
	local v86
	if v85 == nil or p64 < v85.from then
		v85 = nil
		v86 = 0
	else
		local v87 = v85.from - 1
		local v88 = v_u_25((math.max(v87, 1)))
		local v89 = v88 * (v_u_3.top.at >= v88 and 1 or v_u_3.top.at / v88)
		local v90 = v_u_3.hold + v89
		local v91 = v_u_3.maxSeconds
		v86 = math.min(v90, v91)
	end
	local v92
	if v85 then
		v92 = v86 + v85.stallS + v85.surgeS
	else
		local v93 = v_u_25((math.max(p64, 1)))
		local v94 = v93 * (v_u_3.top.at >= v93 and 1 or v_u_3.top.at / v93)
		v92 = v_u_3.hold + v94
	end
	local v95 = v84 * v92 / p66
	local v96 = v67.from - 1
	if v95 < v68 then
		local v97 = v_u_2.counterValue
		return math.min(v96, v97(v96, v95, v68))
	end
	if v95 < v68 + v67.stallS then
		return v96
	end
	local v98 = v95 - v68 - v67.stallS
	local v99 = v67.surgeS
	local v100 = v98 / math.max(v99, 1e-6)
	local v101 = math.clamp(v100, 0, 1)
	local v102 = v67.from
	local v103 = math.log10(v102)
	local v104 = math.log10(p64)
	local v105 = v67.from
	local v106 = 10 ^ (v103 + (v104 - v103) * v101 * v101) + 1e-9
	local v107 = math.floor(v106)
	local v108 = math.min(p64, v107)
	return math.max(v105, v108)
end
function v_u_2.reachAt(p109, p110) -- name: reachAt
	-- upvalues: (copy) v_u_2, (ref) v_u_3, (copy) v_u_25
	local v111 = v_u_2.counterSeconds(p109)
	if v111 <= 0 or p109 < p110 then
		return nil
	end
	if p110 <= 1 then
		return 0
	end
	local v112 = v_u_3.secret
	local v113
	if v112 == nil or p109 < v112.from then
		v112 = nil
		v113 = 0
	else
		local v114 = v112.from - 1
		local v115 = v_u_25((math.max(v114, 1)))
		local v116 = v115 * (v_u_3.top.at >= v115 and 1 or v_u_3.top.at / v115)
		local v117 = v_u_3.hold + v116
		local v118 = v_u_3.maxSeconds
		v113 = math.min(v117, v118)
	end
	if not v112 then
		local v119 = v_u_25((math.max(p109, 1)))
		local v120 = v_u_3.top.at >= v119 and 1 or v_u_3.top.at / v119
		local v121 = v119 * v120
		local v122 = (v_u_3.hold + v_u_25(p110) * v120) * v111 / (v_u_3.hold + v121)
		return math.min(v122, v111)
	end
	local v123 = v_u_3.secret
	local v124
	if v123 == nil or p109 < v123.from then
		v123 = nil
		v124 = 0
	else
		local v125 = v123.from - 1
		local v126 = v_u_25((math.max(v125, 1)))
		local v127 = v126 * (v_u_3.top.at >= v126 and 1 or v_u_3.top.at / v126)
		local v128 = v_u_3.hold + v127
		local v129 = v_u_3.maxSeconds
		v124 = math.min(v128, v129)
	end
	local v130
	if v123 then
		v130 = v124 + v123.stallS + v123.surgeS
	else
		local v131 = v_u_25((math.max(p109, 1)))
		local v132 = v131 * (v_u_3.top.at >= v131 and 1 or v_u_3.top.at / v131)
		v130 = v_u_3.hold + v132
	end
	local v133 = v111 / v130
	if p110 < v112.from then
		local v134 = v_u_2.reachAt(v112.from - 1, p110) or 0
		local v135 = v_u_2.counterSeconds(v112.from - 1)
		return v134 * (v135 <= 0 and 1 or v113 / v135) * v133
	end
	local v136 = v112.from
	local v137 = math.log10(v136)
	local v138 = math.log10(p109)
	local v139
	if v137 < v138 then
		local v140 = (math.log10(p110) - v137) / (v138 - v137)
		local v141 = math.clamp(v140, 0, 1)
		v139 = math.sqrt(v141)
	else
		v139 = 1
	end
	local v142 = (v113 + v112.stallS + v112.surgeS * v139) * v133
	return math.min(v142, v111)
end
function v_u_2.tickPitch(p143) -- name: tickPitch
	local v144 = math.max(p143, 1)
	return math.log10(v144) * 0.18 + 1
end
function v_u_2.shouldTick(p145, p146, p147) -- name: shouldTick
	-- upvalues: (ref) v_u_3
	if p147 then
		p147 = p146 - p145 >= 1 / v_u_3.tickRate - 1e-6
	end
	return p147
end
return v_u_2