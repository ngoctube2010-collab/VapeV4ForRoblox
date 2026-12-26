local v_u_1 = {}
local v_u_2 = require("../Config/Combat").health.regen
function v_u_1.since(p3, p4) -- name: since
	if p3 ~= p3 or p3 == (-1 / 0) then
		return (1 / 0)
	end
	local v5 = p4 - p3
	return math.max(0, v5)
end
function v_u_1.resting(p6, p7, p8) -- name: resting
	-- upvalues: (copy) v_u_1, (copy) v_u_2
	return v_u_1.since(p6, p7) >= (p8 or v_u_2).afterS
end
function v_u_1.amount(p9, p10, p11, p12) -- name: amount
	-- upvalues: (copy) v_u_2
	local v13 = p12 or v_u_2
	if p10 ~= p10 or (p11 ~= p11 or (p11 <= p10 or v13.perS <= 0)) then
		return 0
	end
	if p9 == p9 and p9 ~= (-1 / 0) then
		local v14 = p9 + v13.afterS
		p10 = math.max(p10, v14)
	end
	return p11 <= p10 and 0 or (p11 - p10) * v13.perS
end
function v_u_1.heal(p15, p16, p17, p18, p19, p20) -- name: heal
	-- upvalues: (copy) v_u_1
	if p15 ~= p15 or (p15 <= 0 or (p16 ~= p16 or p16 <= p15)) then
		return 0
	end
	local v21 = v_u_1.amount(p17, p18, p19, p20)
	local v22 = p16 - p15
	return math.min(v21, v22)
end
return v_u_1