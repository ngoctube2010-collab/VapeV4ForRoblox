local v1 = {}
local v_u_2 = require("../Config/Gym").pump
function v1.new(p3) -- name: new
	-- upvalues: (copy) v_u_2
	return {
		["nextAt"] = nil,
		["offer"] = 0,
		["at"] = 0,
		["til"] = 0,
		["used"] = true,
		["from"] = 0,
		["untilAt"] = 0,
		["nextAt"] = p3 + v_u_2.everyS
	}
end
function v1.due(p4, p5) -- name: due
	return p4.nextAt <= p5
end
function v1.open(p6, p7, p8) -- name: open
	-- upvalues: (copy) v_u_2
	p6.offer = p7
	p6.at = p8
	p6.til = p8 + v_u_2.openS
	p6.used = false
	p6.nextAt = p6.til + v_u_2.everyS
end
function v1.take(p9, p10, p11) -- name: take
	-- upvalues: (copy) v_u_2
	if p9.offer == 0 or (p10 ~= p9.offer or (p9.used or (p11 < p9.at or p9.til + v_u_2.graceS < p11))) then
		return false, "NoOffer"
	end
	p9.used = true
	p9.from = p11
	p9.untilAt = p11 + v_u_2.activeS
	p9.nextAt = p11 + v_u_2.everyS
	return true, nil
end
function v1.pause(p12) -- name: pause
	p12.used = true
	p12.untilAt = 0
end
function v1.resume(p13, p14) -- name: resume
	-- upvalues: (copy) v_u_2
	p13.nextAt = p14 + v_u_2.everyS
end
function v1.pumping(p15, p16) -- name: pumping
	local v17
	if p15.from <= p16 then
		v17 = p16 < p15.untilAt
	else
		v17 = false
	end
	return v17
end
function v1.mult(p18, p19, p20) -- name: mult
	-- upvalues: (copy) v_u_2
	local v21 = p20 - p19
	if v21 <= 0 then
		return 1
	end
	local v22 = p18.untilAt
	local v23 = math.min(p20, v22)
	local v24 = p18.from
	local v25 = v23 - math.max(p19, v24)
	local v26 = math.max(0, v25)
	local v27 = v_u_2.mult - 1
	local v28 = v26 / v21
	return 1 + v27 * math.clamp(v28, 0, 1)
end
return v1