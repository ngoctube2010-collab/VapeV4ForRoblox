local v1 = {}
local v_u_2 = {}
function v1.rgb(p3, p4, p5) -- name: rgb
	return {
		["r"] = p3,
		["g"] = p4,
		["b"] = p5
	}
end
function v1.hex(p6) -- name: hex
	-- upvalues: (copy) v_u_2
	local v7 = v_u_2[p6]
	if v7 then
		return v7
	end
	local v8 = string.match(p6, "^#?(%x%x%x%x%x%x)$")
	if v8 == nil then
		error(("not a #RRGGBB colour: %*"):format(p6), 2)
	end
	local v9 = tonumber(v8, 16)
	local v10 = table.freeze({
		["r"] = v9 // 65536 / 255,
		["g"] = v9 // 256 % 256 / 255,
		["b"] = v9 % 256 / 255
	})
	v_u_2[p6] = v10
	return v10
end
function v1.lerp(p11, p12, p13) -- name: lerp
	return {
		["r"] = p11.r + (p12.r - p11.r) * p13,
		["g"] = p11.g + (p12.g - p11.g) * p13,
		["b"] = p11.b + (p12.b - p11.b) * p13
	}
end
function v1.add(p14, p15) -- name: add
	return {
		["r"] = p14.r + p15.r,
		["g"] = p14.g + p15.g,
		["b"] = p14.b + p15.b
	}
end
function v1.sub(p16, p17) -- name: sub
	return {
		["r"] = p16.r - p17.r,
		["g"] = p16.g - p17.g,
		["b"] = p16.b - p17.b
	}
end
function v1.mul(p18, p19) -- name: mul
	return {
		["r"] = p18.r * p19.r,
		["g"] = p18.g * p19.g,
		["b"] = p18.b * p19.b
	}
end
function v1.scale(p20, p21) -- name: scale
	return {
		["r"] = p20.r * p21,
		["g"] = p20.g * p21,
		["b"] = p20.b * p21
	}
end
function v1.clamp(p22) -- name: clamp
	local v23 = {}
	local v24 = p22.r
	v23.r = math.clamp(v24, 0, 1)
	local v25 = p22.g
	v23.g = math.clamp(v25, 0, 1)
	local v26 = p22.b
	v23.b = math.clamp(v26, 0, 1)
	return v23
end
function v1.max(p27, p28) -- name: max
	local v29 = {}
	local v30 = p27.r
	local v31 = p28.r
	v29.r = math.max(v30, v31)
	local v32 = p27.g
	local v33 = p28.g
	v29.g = math.max(v32, v33)
	local v34 = p27.b
	local v35 = p28.b
	v29.b = math.max(v34, v35)
	return v29
end
function v1.distance(p36, p37) -- name: distance
	local v38 = p36.r - p37.r
	local v39 = p36.g - p37.g
	local v40 = p36.b - p37.b
	local v41 = v38 * v38 + v39 * v39 + v40 * v40
	return math.sqrt(v41)
end
function v1.toHex(p42) -- name: toHex
	local v43 = string.format
	local v44 = p42.r
	local v45 = math.clamp(v44, 0, 1) * 255 + 0.5
	local v46 = math.floor(v45)
	local v47 = p42.g
	local v48 = math.clamp(v47, 0, 1) * 255 + 0.5
	local v49 = math.floor(v48)
	local v50 = p42.b
	local v51 = math.clamp(v50, 0, 1) * 255 + 0.5
	return v43("#%02X%02X%02X", v46, v49, (math.floor(v51)))
end
return v1