local v_u_1 = {
	["config"] = require("../Config/Bots").aim
}
local v_u_2 = {
	"early",
	"stale",
	"turn",
	"feint"
}
function v_u_1.traits(p3, p4, p5, p6, p7) -- name: traits
	if p3 == "plain" then
		return {
			["slow"] = false,
			["turn"] = 1,
			["lagS"] = 0,
			["weights"] = nil,
			["weights"] = p7.weights
		}
	end
	local v8 = p7.archetypes[p3]
	local v9
	if v8 then
		v9 = v8.slow
	else
		v9 = p7.slowShare
	end
	local v10 = p4 < v9
	local v11 = {
		["slow"] = v10
	}
	local v12
	if v10 then
		v12 = p7.slowTurn
	else
		v12 = p7.quickTurn
	end
	v11.turn = v12[1] + (v12[2] - v12[1]) * math.clamp(p5, 0, 1)
	local v13
	if v10 then
		v13 = p7.slowLagS
	else
		v13 = p7.quickLagS
	end
	v11.lagS = v13[1] + (v13[2] - v13[1]) * math.clamp(p6, 0, 1)
	v11.weights = v8 and v8.weights or p7.weights
	return v11
end
function v_u_1.turnOf(p14, p15) -- name: turnOf
	if p15 <= 1.000000001 then
		return p14
	end
	local v16 = table.clone(p14)
	v16.baseS = p14.baseS * p15
	v16.perS = p14.perS * p15
	v16.peakDegS = p14.peakDegS / p15
	v16.correctS = { p14.correctS[1] * p15, p14.correctS[2] * p15 }
	local v17 = math.sqrt(p15)
	v16.tolDeg = { p14.tolDeg[1] * v17, p14.tolDeg[2] * v17 }
	v16.holdS = { p14.holdS[1] * v17, p14.holdS[2] * v17 }
	return v16
end
function v_u_1.cone(p18, p19, p20, p21) -- name: cone
	local v22 = math.max(p18, 0) * 0.5
	local v23 = p21.bodyStuds + math.max(p19, 0)
	local v24 = math.max(p20, 0.5)
	local v25 = math.atan2(v23, v24)
	return v22 + math.deg(v25)
end
function v_u_1.clear(p26, p27, p28, p29) -- name: clear
	local v30 = p29.bodyStuds + math.max(p27, 0)
	if p28 <= v30 then
		return 180
	end
	local v31 = math.max(p26, 0) * 0.5
	local v32 = v30 / p28
	local v33 = math.asin(v32)
	local v34 = v31 + math.deg(v33)
	return math.min(v34, 180)
end
function v_u_1.angle(p35, p36, p37, p38) -- name: angle
	local v39 = p35 * p35 + p36 * p36
	local v40 = math.sqrt(v39)
	local v41 = p37 * p37 + p38 * p38
	local v42 = math.sqrt(v41)
	if v40 < 1e-6 or v42 < 1e-6 then
		return 0
	end
	local v43 = (p35 * p37 + p36 * p38) / (v40 * v42)
	local v44 = math.clamp(v43, -1, 1)
	local v45 = math.acos(v44)
	return math.deg(v45)
end
function v_u_1.geo(p46, p47, p48, p49, p50, p51, p52, p53) -- name: geo
	-- upvalues: (copy) v_u_1
	local v54 = p48.x - p46.x
	local v55 = p48.y - p46.y
	local v56 = p48.z - p46.z
	local v57 = v54 * v54 + v56 * v56
	local v58 = math.sqrt(v57)
	local v59 = v54 * v54 + v55 * v55 + v56 * v56
	local v60 = math.sqrt(v59)
	local v61 = v58 < 0.5 and 0 or v_u_1.angle(p47.x, p47.z, v54, v56)
	local v62 = v58 < 0.001 and 0 or (p49.x * v54 + p49.z * v56) / v58
	return {
		["dist"] = v60,
		["flat"] = v58,
		["off"] = v61,
		["cone"] = v_u_1.cone(p51, p52, v58, p53),
		["clear"] = v_u_1.clear(p51, p52, v58, p53),
		["reachS"] = p50,
		["away"] = v62
	}
end
function v_u_1.connects(p63) -- name: connects
	local v64
	if p63.dist <= p63.reachS then
		v64 = p63.off <= p63.cone
	else
		v64 = false
	end
	return v64
end
function v_u_1.wide(p65, p66, p67) -- name: wide
	local v68 = p66.missDeg + (not p67 and 0 or p66.spareDeg)
	local v69 = p65.clear + v68
	local v70 = p65.clear + p66.wideMax
	local v71 = p66.wideFacing
	return v69, math.min(v70, v71)
end
function v_u_1.turnAim(p72, p73, p74, p75) -- name: turnAim
	-- upvalues: (copy) v_u_1
	local v76, v77 = v_u_1.wide(p72, p74, p75)
	if v77 - v76 < p74.turnRoom then
		return nil
	end
	local v78 = p74.turnRoom / 3
	local v79 = p72.clear + p73 + (not p75 and 0 or p74.spareDeg)
	local v80 = v76 + v78
	local v81 = v77 - v78
	return math.clamp(v79, v80, v81)
end
function v_u_1.kinds(p82, p83, p84, p85, p86) -- name: kinds
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	local v87, v88 = v_u_1.wide(p82, p84, p86)
	local v89 = {}
	local v90 = {}
	for _, v91 in v_u_2 do
		local v92 = true
		if v91 == "early" then
			v92 = p82.dist > p82.reachS and true or p82.away >= p84.awayVel
		elseif v91 == "stale" then
			if v87 <= p83 then
				v92 = v88 - v87 >= p84.turnRoom
			else
				v92 = false
			end
		elseif v91 == "turn" then
			if p82.dist <= p82.reachS + p84.nearStuds then
				v92 = v_u_1.turnAim(p82, p84.turnDeg[1], p84, p86) ~= nil
			else
				v92 = false
			end
		end
		if not v92 then
			continue
		end
		table.insert(v89, v91)
		if v91 == "feint" then
			continue
		end
		table.insert(v90, v91)
	end
	if p85 and #v90 > 0 then
		return v90
	else
		return v89
	end
end
function v_u_1.pick(p93, p94, p95) -- name: pick
	local v96 = 0
	for _, v97 in p94 do
		local v98 = p93[v97] or 0
		v96 = v96 + math.max(v98, 0)
	end
	if v96 <= 0 then
		return "feint"
	end
	local v99 = math.clamp(p95, 0, 0.999999999) * v96
	for _, v100 in p94 do
		local v101 = p93[v100] or 0
		local v102 = math.max(v101, 0)
		if v102 <= 0 then
			continue
		end
		if v99 < v102 then
			return v100
		end
		v99 = v99 - v102
	end
	return "feint"
end
function v_u_1.ready(p103, p104, p105, p106, p107) -- name: ready
	-- upvalues: (copy) v_u_1
	if p103 == "land" then
		local v108
		if p104.dist <= p104.reachS then
			local v109 = p104.off
			local v110 = p104.cone - p106.innerDeg
			v108 = v109 <= math.max(v110, 0)
		else
			v108 = false
		end
		return v108
	elseif p103 == "feint" then
		return false
	else
		local v111 = p106.missStuds + (not p107 and 0 or p106.spareStuds)
		local v112
		if p104.dist >= p104.reachS + v111 then
			v112 = p104.dist <= p104.reachS + p106.earlyMax
		else
			v112 = false
		end
		local v113, v114 = v_u_1.wide(p104, p106, p107)
		local v115
		if v113 <= p104.off and p104.off <= v114 then
			v115 = p104.dist <= p104.reachS + p106.nearStuds
		else
			v115 = false
		end
		if p103 == "early" then
			if v112 then
				v112 = p104.off <= p104.cone + p106.facingDeg
			end
			return v112
		else
			if p105 <= p106.facingDeg then
				if v115 then
					v112 = v115
				elseif v112 then
					v112 = p104.off <= p104.cone + p106.wideMax
				end
			else
				v112 = false
			end
			return v112
		end
	end
end
function v_u_1.push(p116, p117, p118, p119, p120, p121) -- name: push
	local v122 = p116[#p116]
	if v122 and p117 <= v122.t then
		v122.x = p118
		v122.y = p119
		v122.z = p120
	else
		table.insert(p116, {
			["t"] = p117,
			["x"] = p118,
			["y"] = p119,
			["z"] = p120
		})
	end
	while #p116 > 2 and p121 < p117 - p116[2].t do
		table.remove(p116, 1)
	end
end
function v_u_1.past(p123, p124) -- name: past
	local v125 = #p123
	if v125 == 0 then
		return nil, nil, nil
	end
	if p123[v125].t <= p124 then
		local v126 = p123[v125]
		return v126.x, v126.y, v126.z
	end
	if p124 <= p123[1].t then
		local v127 = p123[1]
		return v127.x, v127.y, v127.z
	end
	for v128 = v125 - 1, 1, -1 do
		local v129 = p123[v128]
		if v129.t > p124 then
			continue
		end
		local v130 = p123[v128 + 1]
		local v131 = v130.t <= v129.t and 1 or (p124 - v129.t) / (v130.t - v129.t)
		return v129.x + (v130.x - v129.x) * v131, v129.y + (v130.y - v129.y) * v131, v129.z + (v130.z - v129.z) * v131
	end
	local v132 = p123[1]
	return v132.x, v132.y, v132.z
end
return v_u_1