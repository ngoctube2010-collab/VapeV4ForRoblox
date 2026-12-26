local v1 = {}
local v_u_2 = require("../Config/Combat").feel
local v_u_3 = v_u_2.hurtKick
local v_u_4 = v_u_2.hurtSound
local v_u_5 = v_u_2.kickSum
function v1.bearing(p6, p7, p8, p9) -- name: bearing
	-- upvalues: (copy) v_u_3
	local v10 = p6 * p6 + p7 * p7
	local v11 = math.sqrt(v10)
	local v12 = p8 * p8 + p9 * p9
	local v13 = math.sqrt(v12)
	if v_u_3.near > v11 or v13 <= 0.001 then
		return 0, 0
	end
	local v14 = 1 / (v11 * v13)
	return (p6 * p9 - p7 * p8) * v14, (p6 * p8 + p7 * p9) * v14
end
function v1.side(p15, p16) -- name: side
	-- upvalues: (copy) v_u_3
	return math.abs(p15) >= v_u_3.sure and (p15 > 0 and 1 or -1) or (p16 > 0 and -1 or 1)
end
function v1.hurt(p17, p18, p19, p20) -- name: hurt
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	if p17 == 0 and p18 == 0 then
		return v_u_2.hurt[1], v_u_2.hurt[2], v_u_2.hurt[3]
	end
	local v21 = p20 / v_u_3.per
	local v22 = v_u_3.least
	local v23 = v_u_3.most
	local v24 = math.clamp(v21, v22, v23)
	return v_u_3.pitch * p17 * v24, -v_u_3.yaw * p18 * v24, (v_u_3.roll * p18 + v_u_3.tilt * math.abs(p17) * p19) * v24
end
function v1.dot() -- name: dot
	-- upvalues: (copy) v_u_2
	local v25 = v_u_2.hurtDot
	return v_u_2.hurt[1] * v25, v_u_2.hurt[2] * v25, v_u_2.hurt[3] * v25
end
function v1.sound(p26) -- name: sound
	-- upvalues: (copy) v_u_4
	local v27 = (p26 - v_u_4.from) / (v_u_4.to - v_u_4.from)
	local v28 = math.clamp(v27, 0, 1)
	local v29 = v_u_4.volume
	local v30 = v_u_4.pitch
	return v29[1] + (v29[2] - v29[1]) * v28, v30[1] + (v30[2] - v30[1]) * v28
end
function v1.fit(p31, p32, p33) -- name: fit
	-- upvalues: (copy) v_u_5
	local v34 = -v_u_5.fade * math.max(p33, 0)
	local v35 = p32 * math.exp(v34)
	local v36 = v_u_5.most - v35
	local v37 = math.max(v36, 0)
	local v38 = -v37
	local v39 = math.clamp(p31, v38, v37)
	return v39, v35 + math.abs(v39)
end
function v1.strike(p40, p41) -- name: strike
	-- upvalues: (copy) v_u_2
	local v42 = v_u_2.cuts[p40]
	local v43
	if v42 and p41 then
		v43 = v42[p41]
	else
		v43 = nil
	end
	return v43 or v_u_2[p40]
end
return table.freeze(v1)