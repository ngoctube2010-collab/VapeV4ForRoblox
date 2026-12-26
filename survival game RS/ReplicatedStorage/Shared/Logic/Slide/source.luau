local v_u_1 = {}
local v_u_2 = require("../Config/Combat").movement.slide
local v_u_3 = v_u_2.slope
local v_u_4 = {
	["peak"] = v_u_2.peak,
	["tail"] = v_u_2.tail,
	["slideS"] = v_u_2.slideS,
	["standS"] = v_u_2.standS,
	["power"] = v_u_2.power
}
local v_u_5 = {
	["peak"] = v_u_2.walk.peak,
	["tail"] = v_u_2.walk.tail,
	["slideS"] = v_u_2.walk.slideS,
	["standS"] = v_u_2.walk.standS,
	["power"] = v_u_2.power
}
function v_u_1.kindOf(p6) -- name: kindOf
	return p6 == "walk" and "walk" or "sprint"
end
function v_u_1.slideS(p7) -- name: slideS
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v8
	if p7 == "walk" then
		v8 = v_u_5
	else
		v8 = v_u_4
	end
	return v8.slideS
end
function v_u_1.windowS(p9) -- name: windowS
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v10
	if p9 == "walk" then
		v10 = v_u_5
	else
		v10 = v_u_4
	end
	return v10.slideS + v10.standS
end
function v_u_1.cycleS() -- name: cycleS
	-- upvalues: (copy) v_u_2
	return v_u_2.slideS + v_u_2.standS + v_u_2.cooldownS
end
function v_u_1.f(p11, p12, p13) -- name: f
	-- upvalues: (copy) v_u_5, (copy) v_u_4
	local v14
	if p13 == "walk" then
		v14 = v_u_5
	else
		v14 = v_u_4
	end
	local v15 = p12 or 1
	if p11 < 0 then
		return 1
	elseif p11 < v14.slideS then
		local v16 = 1 - p11 / v14.slideS
		return v14.tail + (v14.peak - v14.tail) * v16 ^ v14.power
	elseif p11 < v14.slideS + v14.standS then
		return v14.tail + (v15 - v14.tail) * (p11 - v14.slideS) / v14.standS
	else
		return v15
	end
end
function v_u_1.speed(p17, p18, p19, p20) -- name: speed
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v21 = v_u_1.f(p17, p19, p20)
	local v22
	if p18 <= 0 then
		v22 = (1 / 0)
	else
		local v23 = v_u_2.maxSpeed
		v22 = math.max(v23, p18) / p18
	end
	return math.min(v21, v22) * p18
end
local function v_u_44(p24, p25, p26, p27) -- name: area
	if p25 <= 0 then
		return p25
	end
	local v28 = p24.slideS
	local v29
	if p26 < p24.peak then
		local v30 = (p26 - p24.tail) / (p24.peak - p24.tail)
		v29 = v28 * (1 - math.max(0, v30) ^ (1 / p24.power))
	else
		v29 = 0
	end
	if p25 <= v29 then
		return p26 * p25
	end
	local v31 = p26 * v29
	local v32 = 1 - v29 / p24.slideS
	local v33 = p24.power
	local v34 = v31 - (p24.tail * v29 + (p24.peak - p24.tail) * p24.slideS / (v33 + 1) * (1 - v32 ^ (v33 + 1)))
	if p25 <= v28 then
		local v35 = 1 - p25 / p24.slideS
		local v36 = p24.power
		return v34 + (p24.tail * p25 + (p24.peak - p24.tail) * p24.slideS / (v36 + 1) * (1 - v35 ^ (v36 + 1)))
	end
	local v37 = 1 - v28 / p24.slideS
	local v38 = p24.power
	local v39 = v34 + (p24.tail * v28 + (p24.peak - p24.tail) * p24.slideS / (v38 + 1) * (1 - v37 ^ (v38 + 1)))
	local v40 = p24.standS
	local v41 = p25 - v28
	local v42 = math.min(v41, v40)
	local v43 = v39 + (p24.tail * v42 + (p27 - p24.tail) * v42 * v42 / (v40 * 2))
	if v28 + v40 < p25 then
		v43 = v43 + p27 * (p25 - v28 - v40)
	end
	return v43
end
function v_u_1.covered(p45, p46, p47, p48, p49) -- name: covered
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_2, (copy) v_u_44
	local v50
	if p49 == "walk" then
		v50 = v_u_5
	else
		v50 = v_u_4
	end
	local v51
	if p47 <= 0 then
		v51 = (1 / 0)
	else
		local v52 = v_u_2.maxSpeed
		v51 = math.max(v52, p47) / p47
	end
	local v53 = p48 or 1
	return (v_u_44(v50, p46, v51, v53) - v_u_44(v50, p45, v51, v53)) * p47
end
function v_u_1.meanSpeed(p54, p55, p56, p57, p58) -- name: meanSpeed
	-- upvalues: (copy) v_u_1
	if p55 - p54 <= 1e-6 then
		return v_u_1.speed(p54, p56, p57, p58)
	else
		return v_u_1.covered(p54, p55, p56, p57, p58) / (p55 - p54)
	end
end
function v_u_1.phase(p59, p60) -- name: phase
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_1
	local v61
	if p60 == "walk" then
		v61 = v_u_5
	else
		v61 = v_u_4
	end
	return p59 < v61.slideS and "slide" or (p59 < v61.slideS + v61.standS and "stand" or (p59 < v_u_1.cycleS() - 1e-6 and "cooldown" or "done"))
end
function v_u_1.newRun(p62, p63, p64) -- name: newRun
	return {
		["t0"] = nil,
		["ended"] = false,
		["kind"] = nil,
		["lag"] = 0,
		["extra"] = nil,
		["rate"] = 1,
		["t0"] = p62,
		["kind"] = p63 or "sprint",
		["extra"] = (not p64 or (p64 ~= p64 or p64 <= 0)) and 0 or p64
	}
end
function v_u_1.top(p65, _) -- name: top
	-- upvalues: (copy) v_u_3
	local v66 = v_u_3.top * p65
	local v67 = v_u_3.maxSpeed
	local v68 = math.max(v67, p65)
	return math.min(v66, v68)
end
function v_u_1.downhill(p69, p70, p71, p72, p73) -- name: downhill
	local v74 = p72 * p72 + p73 * p73
	local v75 = math.sqrt(v74)
	if v75 < 1e-6 or p70 < 1e-6 then
		return 0
	end
	local v76 = (p69 * p72 + p71 * p73) / v75 / p70
	local v77 = v76 * v76 + 1
	return v76 / math.sqrt(v77)
end
function v_u_1.ground(p78, p79, p80, p81, p82) -- name: ground
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_3, (copy) v_u_1
	local v83
	if p78.kind == "walk" then
		v83 = v_u_5
	else
		v83 = v_u_4
	end
	if p78.ended or (p80 <= 0 or (p81 == nil or (p81 ~= p81 or p79 - p78.t0 - p78.lag >= v83.slideS))) then
		p78.rate = 1
	else
		if v_u_3.minSine < p81 then
			local v84 = v_u_1.top(p82, p78.kind) - v83.tail * p82
			local v85 = math.max(0, v84)
			local v86 = p78.extra + v_u_3.gravity * p81 * p80
			p78.extra = math.min(v86, v85)
			local v87 = 1 - v_u_3.stretch * p81
			local v88 = v_u_3.minRate
			p78.rate = math.max(v87, v88)
		elseif p81 < -v_u_3.minSine then
			local v89 = p78.extra - (v_u_3.decay - v_u_3.gravity * p81) * p80
			p78.extra = math.max(0, v89)
			local v90 = 1 - v_u_3.climb * p81
			local v91 = v_u_3.maxRate
			p78.rate = math.min(v90, v91)
		else
			local v92 = p78.extra - v_u_3.decay * p80
			p78.extra = math.max(0, v92)
			p78.rate = 1
		end
		local v93 = p78.lag + (1 - p78.rate) * p80
		local v94 = -v_u_3.shortenS
		local v95 = v_u_3.extendS
		p78.lag = math.clamp(v93, v94, v95)
		if p78.lag >= v_u_3.extendS - 1e-6 then
			local v96 = p78.rate
			p78.rate = math.max(v96, 1)
		end
	end
end
function v_u_1.step(p97, p98, p99, p100, p101, p102) -- name: step
	-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_1
	if p97.ended then
		return nil, "done"
	end
	local v103 = p98 - p97.t0
	local v104 = p97.kind == "walk" and "walk" or "sprint"
	local v105
	if v104 == "walk" then
		v105 = v_u_5
	else
		v105 = v_u_4
	end
	local v106 = v103 - p97.lag
	local v107 = "slide"
	if v105.slideS + v105.standS <= v106 then
		return nil, v103 < v_u_1.cycleS() - 1e-6 and "cooldown" or "done"
	end
	local v108 = v105.slideS <= v106 and "stand" or v107
	local v109 = v108 ~= "slide" and 1 or p97.rate
	local v110 = v106 + math.max(p99, 0) * v109
	local v111 = v_u_1.windowS
	local v112 = math.min(v110, v111(v104))
	local v113 = v_u_1.meanSpeed(v106, v112, p100, p102, v104)
	local v114 = p97.extra
	if v114 > 0 then
		local v115 = v113 + v114 * (v108 == "slide" and 1 or 1 - (v106 - v105.slideS) / v105.standS)
		local v116 = v_u_1.top
		v113 = math.min(v115, v116(p100, v104))
	end
	if p101 == nil then
		p101 = v113
	elseif p101 >= v113 then
		p101 = v113
	end
	return p101, v108
end
function v_u_1.endsOn(p117) -- name: endsOn
	return (p117 == "death" or (p117 == "root" or p117 == "freeze")) and true or p117 == "break"
end
function v_u_1.breaks(p118, p119) -- name: breaks
	-- upvalues: (copy) v_u_2
	local v120
	if v_u_2.breaks[p118] == true then
		v120 = p119 < 1
	else
		v120 = false
	end
	return v120
end
function v_u_1.newHold() -- name: newHold
	return {
		["airSince"] = nil
	}
end
function v_u_1.hold(p121, p122, p123) -- name: hold
	-- upvalues: (copy) v_u_2
	if p123 then
		p121.airSince = nil
		return true
	end
	local v124 = p121.airSince
	if v124 ~= nil then
		return p122 - v124 < v_u_2.airGrace
	end
	p121.airSince = p122
	return true
end
function v_u_1.kindFor(p125) -- name: kindFor
	-- upvalues: (copy) v_u_2
	return p125.sprinting and (p125.vs > 0 and (p125.speed == p125.speed and p125.speed >= v_u_2.minShare * p125.vs)) and "sprint" or "walk"
end
function v_u_1.canStart(p126, p127) -- name: canStart
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v128 = p127 or v_u_1.kindFor(p126)
	if p126.alive then
		if p126.frozen then
			return false, "Frozen", v128
		elseif p126.rooted then
			return false, "Rooted", v128
		elseif p126.hidden then
			return false, "Hidden", v128
		elseif p126.climbing then
			return false, "Climb", v128
		elseif p126.perched then
			return false, "Perch", v128
		elseif p126.acting then
			return false, "Act", v128
		elseif v128 == "sprint" and not p126.sprinting then
			return false, "Sprint", v128
		elseif p126.grounded then
			if p126.speed == p126.speed and (v128 ~= "sprint" or p126.vs > 0 and p126.speed >= v_u_2.minShare * p126.vs) then
				if p126.now - p126.lastStart < (p126.gap or v_u_1.cycleS()) - 1e-6 then
					return false, "Cycle", v128
				else
					return true, nil, v128
				end
			else
				return false, "Slow", v128
			end
		else
			return false, "Air", v128
		end
	else
		return false, "Dead", v128
	end
end
function v_u_1.readyIn(p129, p130) -- name: readyIn
	-- upvalues: (copy) v_u_1
	local v131 = p129 + v_u_1.cycleS() - p130
	return v131 <= 1e-6 and 0 or v131
end
function v_u_1.startSlack(p132) -- name: startSlack
	-- upvalues: (copy) v_u_2
	local v133 = v_u_2.startSlack
	local v134 = ((p132 ~= p132 or (p132 < 0 or p132 >= (1 / 0))) and 0 or p132) + v133.pingAdd
	local v135 = v133.min
	local v136 = v133.max
	return math.clamp(v134, v135, v136)
end
function v_u_1.startTime(p137, p138, p139) -- name: startTime
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	if type(p137) == "number" and (p137 == p137 and (p137 ~= (1 / 0) and p137 ~= (-1 / 0))) then
		if p137 < p138 - v_u_1.startSlack(p139) then
			return false, "Late"
		elseif p138 + v_u_2.aheadSlack < p137 then
			return false, "Ahead"
		else
			return true, nil
		end
	else
		return false, "Bad"
	end
end
function v_u_1.serverGap() -- name: serverGap
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	return v_u_1.cycleS() - v_u_2.gapSlack
end
function v_u_1.spaced(p140, p141) -- name: spaced
	-- upvalues: (copy) v_u_1
	return p140 - p141 >= v_u_1.serverGap() - 1e-6
end
return v_u_1