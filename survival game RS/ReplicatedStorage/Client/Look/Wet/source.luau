local v_u_1 = require("./Color")
local v_u_2 = require("./Palette")
local v_u_3 = {}
local function v_u_11(p4) -- name: toHsv
	local v5 = p4.r
	local v6 = p4.g
	local v7 = p4.b
	local v8 = math.max(v5, v6, v7)
	local v9 = v8 - math.min(v5, v6, v7)
	local v10
	if v9 > 0 then
		if v8 == v5 then
			v10 = (v6 - v7) / v9 % 6
		elseif v8 == v6 then
			v10 = (v7 - v5) / v9 + 2
		else
			v10 = (v5 - v6) / v9 + 4
		end
	else
		v10 = 0
	end
	return v10, v8 <= 0 and 0 or v9 / v8, v8
end
local function v_u_21(p12, p13, p14) -- name: fromHsv
	-- upvalues: (copy) v_u_1
	local v15 = p14 * p13
	local v16 = p12 % 2 - 1
	local v17 = v15 * (1 - math.abs(v16))
	local v18 = p14 - v15
	local v19
	if p12 < 1 then
		v19 = v17
		v17 = 0
	elseif p12 < 2 then
		v19 = v15
		v15 = v17
		v17 = 0
	elseif p12 < 3 then
		v19 = v15
		v15 = 0
	elseif p12 < 4 then
		v19 = v17
		v17 = v15
		v15 = 0
	elseif p12 < 5 then
		local v20 = v17
		v17 = v15
		v15 = v20
		v19 = 0
	else
		v19 = 0
	end
	return v_u_1.rgb(v15 + v18, v19 + v18, v17 + v18)
end
function v_u_3.color(p22, p23, p24) -- name: color
	-- upvalues: (copy) v_u_11, (copy) v_u_1, (copy) v_u_21
	local v25, v26, v27 = v_u_11(v_u_1.hex(p22))
	local v28 = v_u_1.toHex
	local v29 = v_u_21
	local v30 = v26 * p24
	local v31 = math.clamp(v30, 0, 1)
	local v32 = v27 * p23
	return v28(v29(v25, v31, (math.clamp(v32, 0, 1))))
end
function v_u_3.colors(p33, p34) -- name: colors
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v35 = v_u_2.of(p33, nil)
	for _, v36 in p34.materials do
		local v37 = v35.materialColors[v36]
		if not v37 then
			continue
		end
		v35.materialColors[v36] = v_u_3.color(v37, p34.value, p34.saturation)
	end
	v35.water.waveSize = p34.water.waveSize
	v35.water.waveSpeed = p34.water.waveSpeed
	return v35
end
return v_u_3