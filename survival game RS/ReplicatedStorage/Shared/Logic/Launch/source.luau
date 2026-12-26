local v1 = {}
local v_u_2 = require("../Config/Map/Mechanics").carry
function v1.ease(p3, p4, p5) -- name: ease
	-- upvalues: (copy) v_u_2
	local v6
	if p5 then
		v6 = v_u_2.groundDrag
	else
		v6 = v_u_2.airDrag
	end
	local v7 = -v6 * math.max(p4, 0)
	return p3 * math.exp(v7)
end
function v1.over(p8, p9, p10) -- name: over
	-- upvalues: (copy) v_u_2
	return p8 <= p9 and true or v_u_2.maxS <= p10
end
function v1.reach(p11) -- name: reach
	-- upvalues: (copy) v_u_2
	if p11 <= 0 or p11 >= (1 / 0) then
		return 0
	end
	local v12 = -v_u_2.airDrag * v_u_2.maxS
	return p11 * (1 - math.exp(v12)) / v_u_2.airDrag
end
return v1