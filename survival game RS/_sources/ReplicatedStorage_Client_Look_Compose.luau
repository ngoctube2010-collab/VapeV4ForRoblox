require("./Blend")
local v_u_1 = require("./Color")
require("./Keys")
return {
	["final"] = function(p2, p3, p4, p5, p6, p7) -- name: final
		-- upvalues: (copy) v_u_1
		local v8 = p2.daylight
		local v9 = math.clamp(v8, 0, 1)
		local v10 = p7.nightColorWeight + (1 - p7.nightColorWeight) * v9
		local v11 = v_u_1.add(p2.atmosphereColor, v_u_1.scale(v_u_1.sub(p3.atmosphere, p4.atmosphere), v10))
		local v12 = v_u_1.add(p2.decay, v_u_1.scale(v_u_1.sub(p3.decay, p4.decay), v10))
		local v13 = (p3.dayHold or 0) * v9
		if v13 ~= 0 then
			v11 = v_u_1.sub(v11, v_u_1.scale(v_u_1.sub(p2.atmosphereColor, p4.atmosphere), v13))
		end
		local v14 = (p3.decayHold or 0) * v9
		if v14 ~= 0 then
			v12 = v_u_1.sub(v12, v_u_1.scale(v_u_1.sub(p2.decay, p4.decay), v14))
		end
		local v15 = p3.fogShare
		local v16 = math.clamp(v15, 0, 1)
		local v17 = v9 * 0.7 + 0.3
		local v18 = v_u_1.lerp(v11, v_u_1.scale(p5.tint, v17), p5.tintAmount * v16 * v17)
		local v19 = v_u_1.lerp
		local v20 = p7.grey
		local v21 = p7.greyAmount
		local v22 = v19(v18, v20, math.clamp(v21, 0, 1) * v9 * v16)
		local v23 = p2.density + p3.densityAdd + p7.matchAdd + p5.densityAdd * v16
		local v24 = math.max(v23, p6)
		local v25 = p7.maxDensity
		local v26 = math.min(v24, v25)
		local v27 = math.max(v26, 0)
		local v28 = v_u_1.lerp
		local v29 = p2.cloud
		local v30 = p7.cloudDark
		local v31 = p5.cloudDarken * v16
		local v32 = v28(v29, v30, (math.clamp(v31, 0, 1)))
		local v33 = 1 + (p5.dim - 1) * v16
		local v34 = p7.specular
		local v35 = {
			["brightness"] = p2.brightness * v33 * p3.dim,
			["ambient"] = v_u_1.clamp(v_u_1.scale(v_u_1.mul(p2.ambient, p3.ambient), p3.ambientGain)),
			["outdoorAmbient"] = v_u_1.clamp(v_u_1.scale(v_u_1.mul(v_u_1.max(p2.outdoorAmbient, p7.nightFloor), p3.ambient), p3.outdoorGain)),
			["colorShiftTop"] = p2.colorShiftTop,
			["density"] = v27,
			["offset"] = p7.atmosphereOffset,
			["atmosphereColor"] = v_u_1.clamp(v22),
			["decay"] = v_u_1.clamp(v12),
			["haze"] = p2.haze + (p7.hazeAdd + p5.hazeAdd) * v16
		}
		local v36 = p2.glare * (1 + (p5.glare - 1) * v16)
		v35.glare = math.max(v36, 0)
		v35.gradeBrightness = p2.gradeBrightness
		v35.contrast = p2.contrast
		local v37 = p2.saturation + p5.saturation * v16
		v35.saturation = math.clamp(v37, -1, 1)
		v35.tint = v_u_1.clamp(v_u_1.mul(p2.tint, p3.tint))
		local v38 = p3.cloudCover
		local v39 = p5.cloudCover * v16
		local v40 = math.max(v38, v39)
		v35.cloudCover = math.clamp(v40, 0, 1)
		v35.cloudColor = v32
		local v41 = p7.cloudDensity + p5.cloudDensityAdd * v16
		v35.cloudDensity = math.clamp(v41, 0, 1)
		v35.exposure = p3.exposure
		local v42
		if v34 then
			local v43 = v34 + p5.specularAdd * v16
			v42 = math.clamp(v43, 0, 1)
		else
			v42 = nil
		end
		v35.specular = v42
		return v35
	end
}