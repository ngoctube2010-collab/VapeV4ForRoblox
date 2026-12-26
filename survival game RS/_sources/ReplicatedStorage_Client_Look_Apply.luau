local v_u_1 = game:GetService("Lighting")
local v_u_2 = game:GetService("TweenService")
require(script.Parent.Color)
require(script.Parent.Compose)
local v3 = {}
local function v_u_9(p4, p5, p6) -- name: ensure
	for _, v7 in p4:GetChildren() do
		if v7.ClassName ~= p5 or v7.Name ~= p6 then
			continue
		end
		return v7
	end
	local v8 = Instance.new(p5)
	v8.Name = p6
	v8.Parent = p4
	return v8
end
local function v_u_19(p10, p11, p12, p13) -- name: setColor
	local v14 = p10.memory[p11]
	if v14 == nil then
		v14 = {}
		p10.memory[p11] = v14
	end
	local v15 = v14[p12]
	if v15 == nil then
		v14[p12] = p13
		p11[p12] = Color3.new(p13.r, p13.g, p13.b)
		return
	else
		local v16 = v15.r - p13.r
		if math.abs(v16) > 0.0001 then
			v14[p12] = p13
			p11[p12] = Color3.new(p13.r, p13.g, p13.b)
			return
		else
			local v17 = v15.g - p13.g
			if math.abs(v17) > 0.0001 then
				v14[p12] = p13
				p11[p12] = Color3.new(p13.r, p13.g, p13.b)
				return
			else
				local v18 = v15.b - p13.b
				if math.abs(v18) > 0.0001 then
					v14[p12] = p13
					p11[p12] = Color3.new(p13.r, p13.g, p13.b)
				end
			end
		end
	end
end
function v3.new(p20) -- name: new
	-- upvalues: (copy) v_u_1, (copy) v_u_9
	local v21 = p20.instances
	local v22 = v_u_1
	local v23 = v21.atmosphere
	local v24 = v22:FindFirstChildOfClass("Atmosphere") or v_u_9(v22, "Atmosphere", v23)
	local v25 = v_u_9(v_u_1, "ColorCorrectionEffect", v21.grade)
	local v26 = v_u_9(v_u_1, "BloomEffect", v21.bloom)
	local v27 = v_u_9(v_u_1, "SunRaysEffect", v21.sunRays)
	local v28 = v_u_9(v_u_1, "BlurEffect", v21.blur)
	local v29 = v_u_1
	local v30 = v21.sky
	local v31 = v29:FindFirstChildOfClass("Sky") or v_u_9(v29, "Sky", v30)
	v26.Intensity = p20.bloom.intensity
	v26.Size = p20.bloom.size
	v26.Threshold = p20.bloom.threshold
	v27.Intensity = p20.sunRays.intensity
	v27.Spread = p20.sunRays.spread
	v28.Size = p20.blur.size
	v31.SunAngularSize = p20.sky.sunAngularSize
	v31.MoonAngularSize = p20.sky.moonAngularSize
	v31.StarCount = p20.sky.starCount
	v31.CelestialBodiesShown = p20.sky.celestialBodiesShown
	local v32 = workspace:FindFirstChildOfClass("Terrain")
	local v33
	if v32 then
		v33 = v32:FindFirstChildOfClass("Clouds") or v_u_9(v32, "Clouds", "Clouds")
	else
		v33 = nil
	end
	return {
		["atmosphere"] = nil,
		["grade"] = nil,
		["bloom"] = nil,
		["sunRays"] = nil,
		["blur"] = nil,
		["sky"] = nil,
		["clouds"] = nil,
		["memory"] = nil,
		["blurTween"] = nil,
		["blurSize"] = nil,
		["plain"] = false,
		["shadows"] = nil,
		["bloomOn"] = true,
		["sunRaysOn"] = true,
		["base"] = nil,
		["lift"] = nil,
		["exposure"] = nil,
		["atmosphere"] = v24,
		["grade"] = v25,
		["bloom"] = v26,
		["sunRays"] = v27,
		["blur"] = v28,
		["sky"] = v31,
		["clouds"] = v33,
		["memory"] = setmetatable({}, {
			["__mode"] = "k"
		}),
		["blurSize"] = p20.blur.size,
		["base"] = {
			["exposure"] = 0,
			["bloomIntensity"] = nil,
			["bloomSize"] = nil,
			["bloomThreshold"] = nil,
			["sunRays"] = nil,
			["bloomIntensity"] = p20.bloom.intensity,
			["bloomSize"] = p20.bloom.size,
			["bloomThreshold"] = p20.bloom.threshold,
			["sunRays"] = p20.sunRays.intensity
		},
		["exposure"] = v_u_1.ExposureCompensation
	}
end
function v3.plain(p34, p35) -- name: plain
	-- upvalues: (copy) v_u_1
	if p35 == p34.plain then
		return
	else
		p34.plain = p35
		local v36 = p34.bloom
		local v37 = p34.bloomOn
		if v37 then
			v37 = not p35
		end
		v36.Enabled = v37
		local v38 = p34.sunRays
		local v39 = p34.sunRaysOn
		if v39 then
			v39 = not p35
		end
		v38.Enabled = v39
		p34.blur.Enabled = not p35
		if p35 then
			p34.shadows = v_u_1.GlobalShadows
			v_u_1.GlobalShadows = false
		else
			local v40 = p34.shadows
			p34.shadows = nil
			v_u_1.GlobalShadows = v40 == nil and true or v40
		end
	end
end
function v3.passes(p41, p42, p43) -- name: passes
	p41.bloomOn = p42
	p41.sunRaysOn = p43
	local v44 = p41.bloom
	if p42 then
		p42 = not p41.plain
	end
	v44.Enabled = p42
	local v45 = p41.sunRays
	if p43 then
		p43 = not p41.plain
	end
	v45.Enabled = p43
end
function v3.write(p46, p47, p48) -- name: write
	-- upvalues: (copy) v_u_1, (copy) v_u_19
	-- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
	local v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80, v81, v82, v83, v84, v85, v86, v87, v88, v89, v90, v91, v92, v93, v94, v95, v96, v97, v98, v99, v100, v101, v102, v103, v104, v105, v106, v107
	local v108 = 53
	while true do
		if v108 == 1 then
			v88 = p46.atmosphere
			v56 = p47.density
			v63 = p46.memory[v88]
			if v63 == nil then
				v63 = {}
				p46.memory[v88] = v63
			end
			v95 = v63.Density
			if v95 == nil then
				v108 = 54
			else
				v108 = 26
			end
		elseif v108 == 2 then
			v64 = v_u_1
			v96 = p46.memory[v64]
			if v96 == nil then
				v96 = {}
				p46.memory[v64] = v96
			end
			v65 = v96.ClockTime
			if v65 == nil then
				v108 = 7
			else
				v108 = 6
			end
		elseif v108 == 3 then
			v66 = v_u_1
			v52 = p47.brightness
			v78 = p46.memory[v66]
			if v78 == nil then
				v78 = {}
				p46.memory[v66] = v78
			end
			v79 = v78.Brightness
			if v79 == nil then
				v108 = 8
			else
				v108 = 10
			end
		elseif v108 == 4 then
			v66 = v_u_1
			v52 = p47.brightness
			v78 = p46.memory[v66]
			if v78 == nil then
				v78 = {}
				p46.memory[v66] = v78
			end
			v79 = v78.Brightness
			if v79 == nil then
				v108 = 11
			else
				v108 = 10
			end
		elseif v108 == 5 then
			v66 = v_u_1
			v52 = p47.brightness
			v78 = p46.memory[v66]
			if v78 == nil then
				v78 = {}
				p46.memory[v66] = v78
			end
			v79 = v78.Brightness
			if v79 == nil then
				v108 = 9
			else
				v108 = 10
			end
		elseif v108 == 6 then
			v53 = v65 - p48
			if math.abs(v53) > 0.0001 then
				v108 = 13
			else
				v108 = 5
			end
		elseif v108 == 7 then
			v96.ClockTime = p48
			v64.ClockTime = p48
			v108 = 4
		elseif v108 == 8 then
			v78.Brightness = v52
			v66.Brightness = v52
			v108 = 12
		elseif v108 == 9 then
			v78.Brightness = v52
			v66.Brightness = v52
			v108 = 12
		elseif v108 == 10 then
			v55 = v79 - v52
			if math.abs(v55) > 0.0001 then
				v78.Brightness = v52
				v66.Brightness = v52
			end
			v108 = 12
		elseif v108 == 11 then
			v78.Brightness = v52
			v66.Brightness = v52
			v108 = 12
		elseif v108 == 12 then
			v_u_19(p46, v_u_1, "Ambient", p47.ambient)
			v_u_19(p46, v_u_1, "OutdoorAmbient", p47.outdoorAmbient)
			v_u_19(p46, v_u_1, "ColorShift_Top", p47.colorShiftTop)
			p46.exposure = p47.exposure
			v87 = p46.lift
			v97 = v_u_1
			v98 = p47.exposure + (not v87 and 0 or v87.exposure)
			v103 = p46.memory[v97]
			if v103 == nil then
				v103 = {}
				p46.memory[v97] = v103
			end
			v104 = v103.ExposureCompensation
			if v104 == nil then
				v108 = 17
			else
				v108 = 16
			end
		elseif v108 == 13 then
			v96.ClockTime = p48
			v64.ClockTime = p48
			v108 = 4
		elseif v108 == 14 then
			v105 = p47.specular
			if v105 == nil then
				v108 = 21
			else
				v108 = 18
			end
		elseif v108 == 15 then
			v103.ExposureCompensation = v98
			v97.ExposureCompensation = v98
			v105 = p47.specular
			if v105 == nil then
				v108 = 20
			else
				v108 = 18
			end
		elseif v108 == 16 then
			v70 = v104 - v98
			if math.abs(v70) > 0.0001 then
				v108 = 15
			else
				v108 = 14
			end
		elseif v108 == 17 then
			v103.ExposureCompensation = v98
			v97.ExposureCompensation = v98
			v105 = p47.specular
			if v105 == nil then
				v108 = 19
			else
				v108 = 18
			end
		elseif v108 == 18 then
			v50 = v_u_1
			v76 = p46.memory[v50]
			if v76 == nil then
				v76 = {}
				p46.memory[v50] = v76
			end
			v77 = v76.EnvironmentSpecularScale
			if v77 == nil then
				v108 = 23
			else
				v108 = 22
			end
		elseif v108 == 19 then
			v88 = p46.atmosphere
			v56 = p47.density
			v63 = p46.memory[v88]
			if v63 == nil then
				v63 = {}
				p46.memory[v88] = v63
			end
			v95 = v63.Density
			if v95 == nil then
				v108 = 55
			else
				v108 = 26
			end
		elseif v108 == 20 then
			v88 = p46.atmosphere
			v56 = p47.density
			v63 = p46.memory[v88]
			if v63 == nil then
				v63 = {}
				p46.memory[v88] = v63
			end
			v95 = v63.Density
			if v95 == nil then
				v108 = 29
			else
				v108 = 26
			end
		elseif v108 == 21 then
			v88 = p46.atmosphere
			v56 = p47.density
			v63 = p46.memory[v88]
			if v63 == nil then
				v63 = {}
				p46.memory[v88] = v63
			end
			v95 = v63.Density
			if v95 == nil then
				v108 = 28
			else
				v108 = 26
			end
		elseif v108 == 22 then
			v51 = v77 - v105
			if math.abs(v51) > 0.0001 then
				v108 = 24
			else
				v108 = 1
			end
		elseif v108 == 23 then
			v76.EnvironmentSpecularScale = v105
			v50.EnvironmentSpecularScale = v105
			v108 = 25
		elseif v108 == 24 then
			v76.EnvironmentSpecularScale = v105
			v50.EnvironmentSpecularScale = v105
			v108 = 25
		elseif v108 == 25 then
			v88 = p46.atmosphere
			v56 = p47.density
			v63 = p46.memory[v88]
			if v63 == nil then
				v63 = {}
				p46.memory[v88] = v63
			end
			v95 = v63.Density
			if v95 == nil then
				v108 = 27
			else
				v108 = 26
			end
		elseif v108 == 26 then
			v69 = v95 - v56
			if math.abs(v69) > 0.0001 then
				v108 = 32
			else
				v108 = 56
			end
		elseif v108 == 27 then
			v63.Density = v56
			v88.Density = v56
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 31
			else
				v108 = 30
			end
		elseif v108 == 28 then
			v63.Density = v56
			v88.Density = v56
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 40
			else
				v108 = 30
			end
		elseif v108 == 29 then
			v63.Density = v56
			v88.Density = v56
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 41
			else
				v108 = 30
			end
		elseif v108 == 30 then
			v89 = v102 - v100
			if math.abs(v89) > 0.0001 then
				v108 = 44
			else
				v108 = 59
			end
		elseif v108 == 31 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 34
			else
				v108 = 33
			end
		elseif v108 == 32 then
			v63.Density = v56
			v88.Density = v56
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 45
			else
				v108 = 30
			end
		elseif v108 == 33 then
			v71 = v91 - v57
			if math.abs(v71) > 0.0001 then
				v108 = 68
			else
				v108 = 69
			end
		elseif v108 == 34 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 36
			else
				v108 = 35
			end
		elseif v108 == 35 then
			v75 = v74 - v72
			if math.abs(v75) > 0.0001 then
				v108 = 80
			else
				v108 = 81
			end
		elseif v108 == 36 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 39
			else
				v108 = 38
			end
		elseif v108 == 37 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 61
			else
				v108 = 33
			end
		elseif v108 == 38 then
			v59 = v58 - v107
			if math.abs(v59) > 0.0001 then
				v108 = 94
			else
				v108 = 95
			end
		elseif v108 == 39 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 43
			else
				v108 = 42
			end
		elseif v108 == 40 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 64
			else
				v108 = 33
			end
		elseif v108 == 41 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 63
			else
				v108 = 33
			end
		elseif v108 == 42 then
			v61 = v93 - v60
			if math.abs(v61) > 0.0001 then
				v108 = 110
			else
				v108 = 111
			end
		elseif v108 == 43 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 47
			else
				v108 = 46
			end
		elseif v108 == 44 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 67
			else
				v108 = 33
			end
		elseif v108 == 45 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 66
			else
				v108 = 33
			end
		elseif v108 == 46 then
			v54 = v80 - v62
			if math.abs(v54) > 0.0001 then
				v94.Saturation = v62
				v106.Saturation = v62
				v_u_19(p46, v106, "TintColor", p47.tint)
				v81 = p46.clouds
				if not v81 then
					return
				end
			else
				v_u_19(p46, v106, "TintColor", p47.tint)
				v81 = p46.clouds
				if not v81 then
					return
				end
			end
			v108 = 48
		elseif v108 == 47 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 48 then
			v82 = p47.cloudCover
			v83 = p46.memory[v81]
			if v83 == nil then
				v83 = {}
				p46.memory[v81] = v83
			end
			v84 = v83.Cover
			if v84 == nil then
				v108 = 50
			else
				v108 = 49
			end
		elseif v108 == 49 then
			v85 = v84 - v82
			if math.abs(v85) > 0.0001 then
				v108 = 129
			else
				v108 = 130
			end
		elseif v108 == 50 then
			v83.Cover = v82
			v81.Cover = v82
			v86 = p47.cloudDensity
			v99 = p46.memory[v81]
			if v99 == nil then
				v99 = {}
				p46.memory[v81] = v99
			end
			v67 = v99.Density
			if v67 == nil then
				v108 = 52
			else
				v108 = 51
			end
		elseif v108 == 51 then
			v68 = v67 - v86
			if math.abs(v68) > 0.0001 then
				v99.Density = v86
				v81.Density = v86
				v_u_19(p46, v81, "Color", p47.cloudColor)
			else
				v_u_19(p46, v81, "Color", p47.cloudColor)
			end
			v108 = 128
		elseif v108 == 52 then
			v99.Density = v86
			v81.Density = v86
			v_u_19(p46, v81, "Color", p47.cloudColor)
			v108 = 128
		elseif v108 == 53 then
			if p48 == nil then
				v108 = 3
			else
				v108 = 2
			end
		elseif v108 == 54 then
			v63.Density = v56
			v88.Density = v56
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 57
			else
				v108 = 30
			end
		elseif v108 == 55 then
			v63.Density = v56
			v88.Density = v56
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 58
			else
				v108 = 30
			end
		elseif v108 == 56 then
			v100 = p47.offset
			v101 = p46.memory[v88]
			if v101 == nil then
				v101 = {}
				p46.memory[v88] = v101
			end
			v102 = v101.Offset
			if v102 == nil then
				v108 = 37
			else
				v108 = 30
			end
		elseif v108 == 57 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 62
			else
				v108 = 33
			end
		elseif v108 == 58 then
			v101.Offset = v100
			v88.Offset = v100
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 65
			else
				v108 = 33
			end
		elseif v108 == 59 then
			v_u_19(p46, v88, "Color", p47.atmosphereColor)
			v_u_19(p46, v88, "Decay", p47.decay)
			v57 = p47.haze
			v90 = p46.memory[v88]
			if v90 == nil then
				v90 = {}
				p46.memory[v88] = v90
			end
			v91 = v90.Haze
			if v91 == nil then
				v108 = 60
			else
				v108 = 33
			end
		elseif v108 == 60 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 71
			else
				v108 = 35
			end
		elseif v108 == 61 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 72
			else
				v108 = 35
			end
		elseif v108 == 62 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 73
			else
				v108 = 35
			end
		elseif v108 == 63 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 74
			else
				v108 = 35
			end
		elseif v108 == 64 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 75
			else
				v108 = 35
			end
		elseif v108 == 65 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 76
			else
				v108 = 35
			end
		elseif v108 == 66 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 77
			else
				v108 = 35
			end
		elseif v108 == 67 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 78
			else
				v108 = 35
			end
		elseif v108 == 68 then
			v90.Haze = v57
			v88.Haze = v57
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 79
			else
				v108 = 35
			end
		elseif v108 == 69 then
			v72 = p47.glare
			v73 = p46.memory[v88]
			if v73 == nil then
				v73 = {}
				p46.memory[v88] = v73
			end
			v74 = v73.Glare
			if v74 == nil then
				v108 = 70
			else
				v108 = 35
			end
		elseif v108 == 70 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 83
			else
				v108 = 38
			end
		elseif v108 == 71 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 84
			else
				v108 = 38
			end
		elseif v108 == 72 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 85
			else
				v108 = 38
			end
		elseif v108 == 73 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 86
			else
				v108 = 38
			end
		elseif v108 == 74 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 87
			else
				v108 = 38
			end
		elseif v108 == 75 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 88
			else
				v108 = 38
			end
		elseif v108 == 76 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 89
			else
				v108 = 38
			end
		elseif v108 == 77 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 90
			else
				v108 = 38
			end
		elseif v108 == 78 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 91
			else
				v108 = 38
			end
		elseif v108 == 79 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 92
			else
				v108 = 38
			end
		elseif v108 == 80 then
			v73.Glare = v72
			v88.Glare = v72
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 93
			else
				v108 = 38
			end
		elseif v108 == 81 then
			v106 = p46.grade
			v107 = p47.gradeBrightness
			v49 = p46.memory[v106]
			if v49 == nil then
				v49 = {}
				p46.memory[v106] = v49
			end
			v58 = v49.Brightness
			if v58 == nil then
				v108 = 82
			else
				v108 = 38
			end
		elseif v108 == 82 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 97
			else
				v108 = 42
			end
		elseif v108 == 83 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 98
			else
				v108 = 42
			end
		elseif v108 == 84 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 99
			else
				v108 = 42
			end
		elseif v108 == 85 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 100
			else
				v108 = 42
			end
		elseif v108 == 86 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 101
			else
				v108 = 42
			end
		elseif v108 == 87 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 102
			else
				v108 = 42
			end
		elseif v108 == 88 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 103
			else
				v108 = 42
			end
		elseif v108 == 89 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 104
			else
				v108 = 42
			end
		elseif v108 == 90 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 105
			else
				v108 = 42
			end
		elseif v108 == 91 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 106
			else
				v108 = 42
			end
		elseif v108 == 92 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 107
			else
				v108 = 42
			end
		elseif v108 == 93 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 108
			else
				v108 = 42
			end
		elseif v108 == 94 then
			v49.Brightness = v107
			v106.Brightness = v107
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 109
			else
				v108 = 42
			end
		elseif v108 == 95 then
			v60 = p47.contrast
			v92 = p46.memory[v106]
			if v92 == nil then
				v92 = {}
				p46.memory[v106] = v92
			end
			v93 = v92.Contrast
			if v93 == nil then
				v108 = 96
			else
				v108 = 42
			end
		elseif v108 == 96 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 113
			else
				v108 = 46
			end
		elseif v108 == 97 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 114
			else
				v108 = 46
			end
		elseif v108 == 98 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 115
			else
				v108 = 46
			end
		elseif v108 == 99 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 116
			else
				v108 = 46
			end
		elseif v108 == 100 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 117
			else
				v108 = 46
			end
		elseif v108 == 101 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 118
			else
				v108 = 46
			end
		elseif v108 == 102 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 119
			else
				v108 = 46
			end
		elseif v108 == 103 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 120
			else
				v108 = 46
			end
		elseif v108 == 104 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 121
			else
				v108 = 46
			end
		elseif v108 == 105 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 122
			else
				v108 = 46
			end
		elseif v108 == 106 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 123
			else
				v108 = 46
			end
		elseif v108 == 107 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 124
			else
				v108 = 46
			end
		elseif v108 == 108 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 125
			else
				v108 = 46
			end
		elseif v108 == 109 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 126
			else
				v108 = 46
			end
		elseif v108 == 110 then
			v92.Contrast = v60
			v106.Contrast = v60
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 127
			else
				v108 = 46
			end
		elseif v108 == 111 then
			v62 = p47.saturation
			v94 = p46.memory[v106]
			if v94 == nil then
				v94 = {}
				p46.memory[v106] = v94
			end
			v80 = v94.Saturation
			if v80 == nil then
				v108 = 112
			else
				v108 = 46
			end
		elseif v108 == 112 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 113 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 114 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 115 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 116 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 117 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 118 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 119 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 120 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 121 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 122 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 123 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 124 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 125 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 126 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 127 then
			v94.Saturation = v62
			v106.Saturation = v62
			v_u_19(p46, v106, "TintColor", p47.tint)
			v81 = p46.clouds
			if not v81 then
				return
			end
			v108 = 48
		elseif v108 == 128 then
			return
		elseif v108 == 129 then
			v83.Cover = v82
			v81.Cover = v82
			v86 = p47.cloudDensity
			v99 = p46.memory[v81]
			if v99 == nil then
				v99 = {}
				p46.memory[v81] = v99
			end
			v67 = v99.Density
			if v67 == nil then
				v108 = 132
			else
				v108 = 51
			end
		elseif v108 == 130 then
			v86 = p47.cloudDensity
			v99 = p46.memory[v81]
			if v99 == nil then
				v99 = {}
				p46.memory[v81] = v99
			end
			v67 = v99.Density
			if v67 == nil then
				v108 = 131
			else
				v108 = 51
			end
		elseif v108 == 131 then
			v99.Density = v86
			v81.Density = v86
			v_u_19(p46, v81, "Color", p47.cloudColor)
			v108 = 128
		else
			v99.Density = v86
			v81.Density = v86
			v_u_19(p46, v81, "Color", p47.cloudColor)
			v108 = 128
		end
	end
end
function v3.lift(p109, p110) -- name: lift
	-- upvalues: (copy) v_u_1
	-- control flow flattened: this region could not be structured without a goto (unsupported in Luau), so it was lowered to the state-machine dispatch loop below to keep the output runnable.
	local v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121, v122, v123, v124, v125, v126, v127, v128, v129, v130, v131, v132, v133, v134, v135, v136
	local v137 = 19
	while true do
		if v137 == 1 then
			v135 = p109.bloom
			v136 = v126.bloomSize
			v111 = p109.memory[v135]
			if v111 == nil then
				v111 = {}
				p109.memory[v135] = v111
			end
			v112 = v111.Size
			if v112 == nil then
				v137 = 13
			else
				v137 = 11
			end
		elseif v137 == 2 then
			v115.Intensity = v114
			v113.Intensity = v114
			v135 = p109.bloom
			v136 = v126.bloomSize
			v111 = p109.memory[v135]
			if v111 == nil then
				v111 = {}
				p109.memory[v135] = v111
			end
			v112 = v111.Size
			if v112 == nil then
				v137 = 16
			else
				v137 = 11
			end
		elseif v137 == 3 then
			v113 = p109.bloom
			v114 = v126.bloomIntensity
			v115 = p109.memory[v113]
			if v115 == nil then
				v115 = {}
				p109.memory[v113] = v115
			end
			v116 = v115.Intensity
			if v116 == nil then
				v137 = 8
			else
				v137 = 9
			end
		elseif v137 == 4 then
			v119.ExposureCompensation = v128
			v127.ExposureCompensation = v128
			v113 = p109.bloom
			v114 = v126.bloomIntensity
			v115 = p109.memory[v113]
			if v115 == nil then
				v115 = {}
				p109.memory[v113] = v115
			end
			v116 = v115.Intensity
			if v116 == nil then
				v137 = 7
			else
				v137 = 9
			end
		elseif v137 == 5 then
			v129 = v120 - v128
			if math.abs(v129) > 0.0001 then
				v137 = 4
			else
				v137 = 3
			end
		elseif v137 == 6 then
			v119.ExposureCompensation = v128
			v127.ExposureCompensation = v128
			v113 = p109.bloom
			v114 = v126.bloomIntensity
			v115 = p109.memory[v113]
			if v115 == nil then
				v115 = {}
				p109.memory[v113] = v115
			end
			v116 = v115.Intensity
			if v116 == nil then
				v137 = 10
			else
				v137 = 9
			end
		elseif v137 == 7 then
			v115.Intensity = v114
			v113.Intensity = v114
			v135 = p109.bloom
			v136 = v126.bloomSize
			v111 = p109.memory[v135]
			if v111 == nil then
				v111 = {}
				p109.memory[v135] = v111
			end
			v112 = v111.Size
			if v112 == nil then
				v137 = 17
			else
				v137 = 11
			end
		elseif v137 == 8 then
			v115.Intensity = v114
			v113.Intensity = v114
			v135 = p109.bloom
			v136 = v126.bloomSize
			v111 = p109.memory[v135]
			if v111 == nil then
				v111 = {}
				p109.memory[v135] = v111
			end
			v112 = v111.Size
			if v112 == nil then
				v137 = 20
			else
				v137 = 11
			end
		elseif v137 == 9 then
			v130 = v116 - v114
			if math.abs(v130) > 0.0001 then
				v137 = 2
			else
				v137 = 1
			end
		elseif v137 == 10 then
			v115.Intensity = v114
			v113.Intensity = v114
			v135 = p109.bloom
			v136 = v126.bloomSize
			v111 = p109.memory[v135]
			if v111 == nil then
				v111 = {}
				p109.memory[v135] = v111
			end
			v112 = v111.Size
			if v112 == nil then
				v137 = 12
			else
				v137 = 11
			end
		elseif v137 == 11 then
			v131 = v112 - v136
			if math.abs(v131) > 0.0001 then
				v137 = 21
			else
				v137 = 22
			end
		elseif v137 == 12 then
			v111.Size = v136
			v135.Size = v136
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 15
			else
				v137 = 14
			end
		elseif v137 == 13 then
			v111.Size = v136
			v135.Size = v136
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 24
			else
				v137 = 14
			end
		elseif v137 == 14 then
			v118 = v117 - v133
			if math.abs(v118) > 0.0001 then
				v134.Threshold = v133
				v132.Threshold = v133
				v121 = p109.sunRays
				v122 = v126.sunRays
				v123 = p109.memory[v121]
				if v123 == nil then
					v123 = {}
					p109.memory[v121] = v123
				end
				v124 = v123.Intensity
				if v124 == nil then
					v123.Intensity = v122
					v121.Intensity = v122
					return
				end
			else
				v121 = p109.sunRays
				v122 = v126.sunRays
				v123 = p109.memory[v121]
				if v123 == nil then
					v123 = {}
					p109.memory[v121] = v123
				end
				v124 = v123.Intensity
				if v124 == nil then
					v123.Intensity = v122
					v121.Intensity = v122
					return
				end
			end
			v137 = 18
		elseif v137 == 15 then
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		elseif v137 == 16 then
			v111.Size = v136
			v135.Size = v136
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 27
			else
				v137 = 14
			end
		elseif v137 == 17 then
			v111.Size = v136
			v135.Size = v136
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 26
			else
				v137 = 14
			end
		elseif v137 == 18 then
			v125 = v124 - v122
			if math.abs(v125) > 0.0001 then
				v123.Intensity = v122
				v121.Intensity = v122
			end
			break
		elseif v137 == 19 then
			p109.lift = p110
			v126 = p110 or p109.base
			v127 = v_u_1
			v128 = p109.exposure + v126.exposure
			v119 = p109.memory[v127]
			if v119 == nil then
				v119 = {}
				p109.memory[v127] = v119
			end
			v120 = v119.ExposureCompensation
			if v120 == nil then
				v137 = 6
			else
				v137 = 5
			end
		elseif v137 == 20 then
			v111.Size = v136
			v135.Size = v136
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 25
			else
				v137 = 14
			end
		elseif v137 == 21 then
			v111.Size = v136
			v135.Size = v136
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 28
			else
				v137 = 14
			end
		elseif v137 == 22 then
			v132 = p109.bloom
			v133 = v126.bloomThreshold
			v134 = p109.memory[v132]
			if v134 == nil then
				v134 = {}
				p109.memory[v132] = v134
			end
			v117 = v134.Threshold
			if v117 == nil then
				v137 = 23
			else
				v137 = 14
			end
		elseif v137 == 23 then
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		elseif v137 == 24 then
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		elseif v137 == 25 then
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		elseif v137 == 26 then
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		elseif v137 == 27 then
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		else
			v134.Threshold = v133
			v132.Threshold = v133
			v121 = p109.sunRays
			v122 = v126.sunRays
			v123 = p109.memory[v121]
			if v123 == nil then
				v123 = {}
				p109.memory[v121] = v123
			end
			v124 = v123.Intensity
			if v124 == nil then
				v123.Intensity = v122
				v121.Intensity = v122
				return
			end
			v137 = 18
		end
	end
end
function v3.blur(p138, p139, p140) -- name: blur
	-- upvalues: (copy) v_u_2
	local v141 = p138.blurSize - p139
	if math.abs(v141) >= 0.0001 then
		p138.blurSize = p139
		local v142 = p138.blurTween
		if v142 then
			v142:Cancel()
		end
		local v143 = v_u_2:Create(p138.blur, TweenInfo.new(p140, Enum.EasingStyle.Quad), {
			["Size"] = p139
		})
		p138.blurTween = v143
		v143:Play()
	end
end
return v3