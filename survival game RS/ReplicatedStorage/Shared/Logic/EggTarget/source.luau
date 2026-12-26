local v1 = {}
local v_u_2 = require("../Config/Map/Mechanics").glass.melee
function v1.swing(p3, p4, p5, p6, p7, p8, p9, p10, p11) -- name: swing
	-- upvalues: (copy) v_u_2
	local v12 = p11 or v_u_2
	local v13 = p7 * p7 + p8 * p8
	local v14 = math.sqrt(v13)
	if v14 < 1e-6 or p9 <= 0 then
		return nil, (1 / 0)
	end
	local v15 = p7 / v14
	local v16 = p8 / v14
	local v17 = p5 + v12.lift
	local v18
	if p10 then
		v18 = v12.narrowWidth
	else
		v18 = v12.width
	end
	local v19 = v18 / 2
	local v20 = v12.height / 2
	local v21 = (1 / 0)
	local v22 = nil
	for v23, v24 in p3 do
		local v25 = v24.x - p4
		local v26 = v24.z - p6
		local v27 = v25 * v15 + v26 * v16
		local v28 = v25 * -v16 + v26 * v15
		local v29 = math.abs(v28)
		local v30 = v24.y - v17
		local v31 = math.abs(v30)
		if v27 + v24.r < 0 or p9 < v27 - v24.r then
			continue
		end
		local v32
		if v27 < 0 then
			v32 = -v27
		else
			v32 = p9 >= v27 and 0 or v27 - p9
		end
		local v33 = v29 - v19
		local v34 = math.max(0, v33)
		local v35 = v31 - v20
		local v36 = math.max(0, v35)
		if v32 * v32 + v34 * v34 + v36 * v36 > v24.r * v24.r then
			continue
		end
		local v37 = v27 - v24.r
		local v38 = math.max(0, v37)
		if v38 >= v21 then
			continue
		end
		v22 = v23
		v21 = v38
	end
	return v22, v21
end
function v1.takes(p39, p40) -- name: takes
	if type(p40) == "string" then
		return p39 == nil and true or table.find(p39, p40) ~= nil
	else
		return false
	end
end
function v1.ready(p41, p42, p43) -- name: ready
	return p41 == nil and true or p43 <= p42 - p41
end
return v1