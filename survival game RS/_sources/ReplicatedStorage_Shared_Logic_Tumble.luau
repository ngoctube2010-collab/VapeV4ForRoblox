local v_u_1 = require("./Hash")
local v_u_2 = {}
local v_u_3 = require("../Config/Map/Mechanics").tumble
local v_u_4 = v_u_3.gust
local v_u_5 = (v_u_4.everyMinS + v_u_4.everyMaxS) / 2
local v_u_6 = (v_u_4.everyMaxS - v_u_4.everyMinS) / 2
local v_u_7 = (v_u_3.pauseMinS + v_u_3.pauseMaxS) / 2
local v_u_8 = (v_u_3.pauseMaxS - v_u_3.pauseMinS) / 2
function v_u_2.ends(p9) -- name: ends
	local v10 = p9.bearing
	local v11 = math.rad(v10)
	return p9.x, p9.z, p9.x + math.sin(v11) * p9.length, p9.z - math.cos(v11) * p9.length
end
function v_u_2.heading(p12) -- name: heading
	local v13 = p12.bearing
	return -math.rad(v13)
end
function v_u_2.speed(p14, p15) -- name: speed
	-- upvalues: (copy) v_u_3
	local v16 = p14 * 0.6180339887498949 % 1
	local v17 = v_u_3.speedMin + (v_u_3.speedMax - v_u_3.speedMin) * v16
	if p15 then
		return v17 * v_u_3.wet.speedMult
	else
		return v17
	end
end
function v_u_2.gust(p18) -- name: gust
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_4
	local v19 = p18 / v_u_5
	local v20 = math.floor(v19)
	local v21 = v20 * v_u_5
	local v22 = v_u_1.step(v_u_3.salt, 4294967295)
	local v23 = v_u_1.step(v22, v20 % 4294967296)
	local v24 = v_u_1.step
	local v25 = v20 / 4294967296
	local v26 = v24(v23, math.floor(v25) % 4294967296)
	local v27 = v21 + v_u_1.fmix(v26) / 4294967296 * v_u_6
	return (v27 > p18 or p18 >= v27 + v_u_4.lastS) and 1 or v_u_4.mult
end
function v_u_2.clock(p28) -- name: clock
	-- upvalues: (copy) v_u_5, (copy) v_u_1, (copy) v_u_3, (copy) v_u_6, (copy) v_u_4
	local v29 = p28 / v_u_5
	local v30 = math.floor(v29)
	local v31 = v30 * v_u_5
	local v32 = v_u_1.step(v_u_3.salt, 4294967295)
	local v33 = v_u_1.step(v32, v30 % 4294967296)
	local v34 = v_u_1.step
	local v35 = v30 / 4294967296
	local v36 = v34(v33, math.floor(v35) % 4294967296)
	local v37 = p28 - (v31 + v_u_1.fmix(v36) / 4294967296 * v_u_6)
	local v38 = v_u_4.lastS
	local v39 = math.clamp(v37, 0, v38)
	return p28 + (v_u_4.mult - 1) * (v30 * v_u_4.lastS + v39)
end
function v_u_2.shown(p40, p41) -- name: shown
	-- upvalues: (copy) v_u_3
	return not p41 and true or (p40 - 1) % v_u_3.wet.keepEvery == 0
end
function v_u_2.at(p42, p43, p44, p45) -- name: at
	-- upvalues: (copy) v_u_2, (copy) v_u_7, (copy) v_u_1, (copy) v_u_3, (copy) v_u_8
	local v46 = v_u_2.speed(p43, p45)
	if not v_u_2.shown(p43, p45) or (v46 <= 0 or p42.length <= 0) then
		return p42.x, p42.z, 0, 0, 0
	end
	local v47 = p42.length / v46
	local v48 = v47 + v_u_7
	local v49 = v_u_2.clock(p44)
	local v50 = v_u_1.step(v_u_3.salt, p43 % 4294967296)
	local v51 = v_u_1.step(v50, 4294967295)
	local v52 = v_u_1.step(v51, 4294967295)
	local v53 = v49 + v_u_1.fmix(v52) / 4294967296 * v48
	local v54 = v53 / v48
	local v55 = math.floor(v54)
	local v56 = v53 - v55 * v48
	local v57 = v_u_1.step(v_u_3.salt, p43 % 4294967296)
	local v58 = v_u_1.step(v57, v55 % 4294967296)
	local v59 = v_u_1.step
	local v60 = v55 / 4294967296
	local v61 = v59(v58, math.floor(v60) % 4294967296)
	local v62 = v56 - v_u_1.fmix(v61) / 4294967296 * v_u_8
	if v62 < 0 or v47 < v62 then
		return p42.x, p42.z, 0, 0, 0
	end
	local v63 = v46 * v62
	local v64 = p42.bearing
	local v65 = math.rad(v64)
	local v66 = p42.x + math.sin(v65) * v63
	local v67 = p42.z - math.cos(v65) * v63
	local v68 = 3.141592653589793 * v_u_3.bounce.hz * v62
	local v69 = math.sin(v68)
	local v70 = math.abs(v69) * v_u_3.bounce.height
	local v71 = v62 / v_u_3.fadeInS
	local v72 = (v47 - v62) / v_u_3.fadeOutS
	local v73 = math.min(v71, v72)
	local v74 = math.clamp(v73, 0, 1)
	return v66, v67, v70, v63 / v_u_3.radius, v74
end
function v_u_2.fits(p75, p76) -- name: fits
	-- upvalues: (copy) v_u_3, (copy) v_u_2
	local v77 = {}
	if p75.length < v_u_3.laneMin then
		table.insert(v77, "Short")
	end
	if p75.length > v_u_3.laneMax then
		table.insert(v77, "Long")
	end
	local v78 = (p75.bearing - p76 + 540) % 360 - 180
	if math.abs(v78) > v_u_3.turnMaxDeg + 1e-9 then
		table.insert(v77, "Wind")
	end
	local v79, v80, v81, v82 = v_u_2.ends(p75)
	local v83 = v_u_3.inside
	local v84 = math.abs(v79)
	local v85 = math.abs(v80)
	local v86 = math.abs(v81)
	local v87 = math.abs(v82)
	if v83 < math.max(v84, v85, v86, v87) then
		table.insert(v77, "Outside")
	end
	return v77
end
function v_u_2.draw(p88) -- name: draw
	-- upvalues: (copy) v_u_3
	local v89 = v_u_3.draw[p88] or v_u_3.draw.Mid
	return v89.range, v89.max
end
local v_u_90 = {}
function v_u_2.pick(p91, p92, p93, p94, p95, p96, p97, p98) -- name: pick
	-- upvalues: (copy) v_u_2, (copy) v_u_90
	local v99 = p96 * p96
	local v100 = 0
	for v101, v102 in p91 do
		local v103, v104, _, _, v105 = v_u_2.at(v102, v101, p92, p93)
		if v105 <= 0 then
			continue
		end
		local v106 = v103 - p94
		local v107 = v104 - p95
		local v108 = v106 * v106 + v107 * v107
		if v99 < v108 then
			continue
		end
		if p97 <= v100 then
			if p97 <= 0 or v_u_90[v100] <= v108 then
				continue
			end
			v100 = v100 - 1
		end
		local v109 = v100
		while v100 >= 1 and v108 < v_u_90[v100] do
			v_u_90[v100 + 1] = v_u_90[v100]
			p98[v100 + 1] = p98[v100]
			v100 = v100 - 1
		end
		v_u_90[v100 + 1] = v108
		p98[v100 + 1] = v101
		v100 = v109 + 1
	end
	for v110 = v100 + 1, #p98 do
		p98[v110] = nil
	end
	return v100
end
return v_u_2