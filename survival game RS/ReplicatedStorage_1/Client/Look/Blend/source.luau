local v_u_1 = require("./Color")
local v_u_66 = {
	["alpha"] = function(p2, p3) -- name: alpha
		if p3 <= 0 then
			return 1
		end
		local v4 = math.max(p2, 0) * -3 / p3
		return 1 - math.exp(v4)
	end,
	["normalise"] = function(p5) -- name: normalise
		local v6 = 0
		for _, v7 in p5 do
			if v7 <= 0 or (v7 ~= v7 or v7 >= (1 / 0)) then
				continue
			end
			v6 = v6 + v7
		end
		local v8 = {}
		if v6 <= 0 then
			return v8
		end
		for v9, v10 in p5 do
			if v10 <= 0 or (v10 ~= v10 or v10 >= (1 / 0)) then
				continue
			end
			v8[v9] = v10 / v6
		end
		return v8
	end,
	["ease"] = function(p11, p12, p13) -- name: ease
		-- upvalues: (copy) v_u_66
		local v14 = v_u_66.normalise(p12)
		if next(p11) == nil or p13 >= 1 then
			return v14
		end
		local v15 = {}
		for v16, v17 in p11 do
			local v18 = v14[v16] or 0
			local v19 = v17 + (v18 - v17) * p13
			if v19 <= 0.002 and v18 <= 0 then
				continue
			end
			v15[v16] = v19
		end
		for v20, v21 in v14 do
			if p11[v20] ~= nil then
				continue
			end
			v15[v20] = v21 * p13
		end
		return v_u_66.normalise(v15)
	end,
	["dominant"] = function(p22) -- name: dominant
		local v23 = 0
		local v24 = nil
		for v25, v26 in p22 do
			if v23 >= v26 and (v26 ~= v23 or (v24 == nil or v25 >= v24)) then
				continue
			end
			v24 = v25
			v23 = v26
		end
		return v24
	end,
	["mix"] = function(p27, p28, p29) -- name: mix
		-- upvalues: (copy) v_u_1
		local v30 = next(p29) == nil and {
			[p28] = 1
		} or p29
		local v31 = v_u_1.rgb(0, 0, 0)
		local v32 = v_u_1.rgb(0, 0, 0)
		local v33 = v_u_1.rgb(0, 0, 0)
		local v34 = v_u_1.rgb(0, 0, 0)
		local v35 = v_u_1.rgb(0, 0, 0)
		local v36 = 0
		local v37 = 0
		local v38 = 0
		local v39 = 0
		local v40 = 0
		local v41 = 0
		local v42 = 0
		local v43 = 0
		local v44 = 0
		local v45 = 0
		for _, v46 in v30 do
			v36 = v36 + v46
		end
		if v36 <= 0 then
			v30 = {
				[p28] = 1
			}
			v36 = 1
		end
		for v47, v48 in v30 do
			local v49 = p27[v47] or p27[p28]
			local v50 = v48 / v36
			v37 = v37 + v49.densityAdd * v50
			v38 = v38 + v49.cloudCover * v50
			v39 = v39 + (v49.dim or 1) * v50
			v40 = v40 + (v49.ambientGain or 1) * v50
			v41 = v41 + (v49.outdoorGain or 1) * v50
			v42 = v42 + (v49.exposure or 0) * v50
			v43 = v43 + (v49.fogShare or 1) * v50
			v44 = v44 + (v49.dayHold or 0) * v50
			v45 = v45 + (v49.decayHold or 0) * v50
			v35 = v_u_1.add(v35, v_u_1.scale(v_u_1.hex(v49.ambient or "#FFFFFF"), v50))
			v31 = v_u_1.add(v31, v_u_1.scale(v_u_1.hex(v49.atmosphere), v50))
			v32 = v_u_1.add(v32, v_u_1.scale(v_u_1.hex(v49.decay), v50))
			v33 = v_u_1.add(v33, v_u_1.scale(v_u_1.hex(v49.tint), v50))
			v34 = v_u_1.add(v34, v_u_1.scale(v_u_1.hex(v49.foliage), v50))
		end
		return {
			["densityAdd"] = v37,
			["cloudCover"] = v38,
			["dim"] = v39,
			["atmosphere"] = v31,
			["decay"] = v32,
			["tint"] = v33,
			["foliage"] = v34,
			["ambient"] = v35,
			["ambientGain"] = v40,
			["outdoorGain"] = v41,
			["exposure"] = v42,
			["fogShare"] = v43,
			["dayHold"] = v44,
			["decayHold"] = v45
		}
	end,
	["weather"] = function(p51) -- name: weather
		-- upvalues: (copy) v_u_1
		return {
			["dim"] = p51.dim,
			["saturation"] = p51.saturation,
			["cloudCover"] = p51.cloudCover,
			["cloudDarken"] = p51.cloudDarken,
			["tint"] = v_u_1.hex(p51.tint),
			["tintAmount"] = p51.tintAmount,
			["densityAdd"] = p51.densityAdd or 0,
			["hazeAdd"] = p51.hazeAdd or 0,
			["glare"] = p51.glare == nil and 1 or p51.glare,
			["cloudDensityAdd"] = p51.cloudDensityAdd or 0,
			["specularAdd"] = p51.specularAdd or 0
		}
	end,
	["easeWeather"] = function(p52, p53, p54) -- name: easeWeather
		-- upvalues: (copy) v_u_1
		local v55 = {}
		local v56 = p52.dim
		v55.dim = v56 + (p53.dim - v56) * p54
		local v57 = p52.saturation
		v55.saturation = v57 + (p53.saturation - v57) * p54
		local v58 = p52.cloudCover
		v55.cloudCover = v58 + (p53.cloudCover - v58) * p54
		local v59 = p52.cloudDarken
		v55.cloudDarken = v59 + (p53.cloudDarken - v59) * p54
		v55.tint = v_u_1.lerp(p52.tint, p53.tint, p54)
		local v60 = p52.tintAmount
		v55.tintAmount = v60 + (p53.tintAmount - v60) * p54
		local v61 = p52.densityAdd
		v55.densityAdd = v61 + (p53.densityAdd - v61) * p54
		local v62 = p52.hazeAdd
		v55.hazeAdd = v62 + (p53.hazeAdd - v62) * p54
		local v63 = p52.glare
		v55.glare = v63 + (p53.glare - v63) * p54
		local v64 = p52.cloudDensityAdd
		v55.cloudDensityAdd = v64 + (p53.cloudDensityAdd - v64) * p54
		local v65 = p52.specularAdd
		v55.specularAdd = v65 + (p53.specularAdd - v65) * p54
		return v55
	end
}
return v_u_66