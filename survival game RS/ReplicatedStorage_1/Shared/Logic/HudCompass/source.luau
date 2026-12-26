local v_u_1 = {}
local v_u_2 = {
	["idle"] = "idle",
	["live"] = "live",
	["alert"] = "alert"
}
function v_u_1.wrap(p3) -- name: wrap
	local v4 = p3 % 360
	if v4 > 180 then
		v4 = v4 - 360
	end
	return v4
end
function v_u_1.bearing(p5, p6) -- name: bearing
	if p5 == 0 and p6 == 0 then
		return 0
	end
	local v7 = -p6
	local v8 = math.atan2(p5, v7)
	return math.deg(v8) % 360
end
function v_u_1.heading(p9, p10) -- name: heading
	-- upvalues: (copy) v_u_1
	return v_u_1.bearing(p9, p10)
end
function v_u_1.needle(p11, p12) -- name: needle
	-- upvalues: (copy) v_u_1
	return v_u_1.wrap(p11 - p12)
end
function v_u_1.follow(p13, p14, p15, p16) -- name: follow
	-- upvalues: (copy) v_u_1
	local v17 = v_u_1.wrap(p14 - p13)
	if math.abs(v17) < 0.01 or p15 <= 0 then
		return v_u_1.wrap(p14)
	end
	local v18 = -p15 * math.max(p16, 0)
	local v19 = 1 - math.exp(v18)
	return v_u_1.wrap(p13 + v17 * v19)
end
function v_u_1.metres(p20, p21, p22) -- name: metres
	local v23 = p20 * p20 + p21 * p21
	local v24 = math.sqrt(v23) * p22 + 0.5
	return math.floor(v24)
end
function v_u_1.label(p25, p26, p27, p28, p29) -- name: label
	-- upvalues: (copy) v_u_1
	if p25 then
		return ("%*M"):format((v_u_1.metres(p26, p27, p28)))
	else
		return p29
	end
end
function v_u_1.tone(p30, p31) -- name: tone
	-- upvalues: (copy) v_u_2
	local v32 = p31[p30]
	if v32 == nil then
		return nil
	else
		return v_u_2[v32]
	end
end
function v_u_1.ease(p33, p34, p35, p36, p37) -- name: ease
	local v38 = math.clamp(p37, 0, 1)
	return p33 + (p35 - p33) * v38, p34 + (p36 - p34) * v38
end
function v_u_1.valid(p39, p40) -- name: valid
	local v41
	if type(p39) == "number" and (type(p40) == "number" and (p39 == p39 and (p40 == p40 and math.abs(p39) < 10000000))) then
		v41 = math.abs(p40) < 10000000
	else
		v41 = false
	end
	return v41
end
return v_u_1