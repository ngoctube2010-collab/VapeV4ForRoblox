local v_u_1 = {}
local v_u_2 = require("../Config/Combat").stuckPose
function v_u_1.back(p3) -- name: back
	-- upvalues: (copy) v_u_2
	local v4
	if p3 then
		v4 = v_u_2.tip[p3]
	else
		v4 = nil
	end
	if v4 == nil then
		return nil
	else
		return v4 * (1 - v_u_2.bury)
	end
end
function v_u_1.origin(p5, p6, p7, p8, p9, p10, p11) -- name: origin
	-- upvalues: (copy) v_u_1
	local v12 = v_u_1.back(p11) or 0
	return p5 - p8 * v12, p6 - p9 * v12, p7 - p10 * v12
end
return table.freeze(v_u_1)