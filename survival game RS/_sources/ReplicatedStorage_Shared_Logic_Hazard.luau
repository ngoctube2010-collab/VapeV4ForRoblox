local v_u_1 = {}
local v_u_2 = require("../Config/Map/Mechanics").hazard
function v_u_1.touchR(p3, p4) -- name: touchR
	-- upvalues: (copy) v_u_2
	local v5 = v_u_2.kinds[p3]
	if v5 == nil then
		return nil
	else
		return v5.halfWidth * (p4 or 1) + v_u_2.bodyPad
	end
end
function v_u_1.piece(p6, p7, p8, p9, p10) -- name: piece
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v11 = v_u_2.kinds[p6]
	local v12 = v_u_1.touchR(p6, p10)
	return v11 ~= nil and v12 ~= nil and {
		["kind"] = p6,
		["x"] = p7,
		["z"] = p9,
		["y0"] = p8,
		["y1"] = p8 + v11.height * (p10 or 1),
		["touchR"] = v12
	} or nil
end
function v_u_1.touches(p13, p14, p15, p16) -- name: touches
	-- upvalues: (copy) v_u_2
	if p15 < p13.y0 - v_u_2.band.below or p13.y1 + v_u_2.band.above < p15 then
		return false
	end
	local v17 = p14 - p13.x
	local v18 = p16 - p13.z
	return v17 * v17 + v18 * v18 <= p13.touchR * p13.touchR
end
function v_u_1.first(p19, p20, p21, p22) -- name: first
	-- upvalues: (copy) v_u_1
	local v23 = (1 / 0)
	local v24 = nil
	for _, v25 in p19 do
		if not v_u_1.touches(v25, p20, p21, p22) then
			continue
		end
		local v26 = p20 - v25.x
		local v27 = p22 - v25.z
		local v28 = v26 * v26 + v27 * v27
		if v28 >= v23 then
			continue
		end
		v24 = v25
		v23 = v28
	end
	return v24
end
function v_u_1.ready(p29, p30) -- name: ready
	-- upvalues: (copy) v_u_2
	return p29 == nil and true or p30 - p29 >= v_u_2.everyS - 0.001
end
function v_u_1.credit(p31, p32, p33) -- name: credit
	-- upvalues: (copy) v_u_2
	if p31 == nil or (p32 == nil or p31 == 0) then
		return nil
	elseif p33 - p32 > v_u_2.creditS then
		return nil
	else
		return p31
	end
end
function v_u_1.region(p34) -- name: region
	-- upvalues: (copy) v_u_2
	local v35 = p34.y1 - p34.y0
	return p34.touchR + v_u_2.region.pad, v35, p34.x, p34.y0 + v35 / 2, p34.z
end
function v_u_1.keepOut(p36) -- name: keepOut
	-- upvalues: (copy) v_u_2
	return p36.touchR + v_u_2.keepOut
end
return v_u_1