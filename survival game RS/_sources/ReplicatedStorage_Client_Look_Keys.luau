local v_u_1 = require("./Color")
local v_u_2 = {}
local function v_u_4(p3) -- name: frameOf
	-- upvalues: (copy) v_u_1
	return {
		["daylight"] = p3.daylight,
		["brightness"] = p3.brightness,
		["ambient"] = v_u_1.hex(p3.ambient),
		["outdoorAmbient"] = v_u_1.hex(p3.outdoorAmbient),
		["colorShiftTop"] = v_u_1.hex(p3.colorShiftTop),
		["density"] = p3.atmosphere.density,
		["atmosphereColor"] = v_u_1.hex(p3.atmosphere.color),
		["decay"] = v_u_1.hex(p3.atmosphere.decay),
		["haze"] = p3.atmosphere.haze,
		["glare"] = p3.atmosphere.glare,
		["gradeBrightness"] = p3.grade.brightness,
		["contrast"] = p3.grade.contrast,
		["saturation"] = p3.grade.saturation,
		["tint"] = v_u_1.hex(p3.grade.tint),
		["cloud"] = v_u_1.hex(p3.cloud)
	}
end
function v_u_2.wrap(p5) -- name: wrap
	local v6 = p5 % 24
	return v6 ~= v6 and 12 or v6
end
function v_u_2.compile(p7) -- name: compile
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v8 = {}
	for _, v9 in p7 do
		local v10 = v_u_4(v9)
		local v11 = {
			["hour"] = v_u_2.wrap(v9.hour),
			["frame"] = v10,
			["name"] = v9.name
		}
		table.insert(v8, v11)
		if v9.holdTo == nil then
			continue
		end
		local v12 = {
			["hour"] = v_u_2.wrap(v9.holdTo),
			["frame"] = v10,
			["name"] = v9.name
		}
		table.insert(v8, v12)
	end
	table.sort(v8, function(p13, p14)
		return p13.hour < p14.hour
	end)
	return {
		["points"] = v8
	}
end
local function v_u_27(p15, p16, p17) -- name: blend
	-- upvalues: (copy) v_u_1
	local v18 = {}
	local v19 = p15.daylight
	v18.daylight = v19 + (p16.daylight - v19) * p17
	local v20 = p15.brightness
	v18.brightness = v20 + (p16.brightness - v20) * p17
	v18.ambient = v_u_1.lerp(p15.ambient, p16.ambient, p17)
	v18.outdoorAmbient = v_u_1.lerp(p15.outdoorAmbient, p16.outdoorAmbient, p17)
	v18.colorShiftTop = v_u_1.lerp(p15.colorShiftTop, p16.colorShiftTop, p17)
	local v21 = p15.density
	v18.density = v21 + (p16.density - v21) * p17
	v18.atmosphereColor = v_u_1.lerp(p15.atmosphereColor, p16.atmosphereColor, p17)
	v18.decay = v_u_1.lerp(p15.decay, p16.decay, p17)
	local v22 = p15.haze
	v18.haze = v22 + (p16.haze - v22) * p17
	local v23 = p15.glare
	v18.glare = v23 + (p16.glare - v23) * p17
	local v24 = p15.gradeBrightness
	v18.gradeBrightness = v24 + (p16.gradeBrightness - v24) * p17
	local v25 = p15.contrast
	v18.contrast = v25 + (p16.contrast - v25) * p17
	local v26 = p15.saturation
	v18.saturation = v26 + (p16.saturation - v26) * p17
	v18.tint = v_u_1.lerp(p15.tint, p16.tint, p17)
	v18.cloud = v_u_1.lerp(p15.cloud, p16.cloud, p17)
	return v18
end
function v_u_2.sample(p28, p29) -- name: sample
	-- upvalues: (copy) v_u_2, (copy) v_u_27
	local v30 = p28.points
	local v31 = #v30
	local v32 = v_u_2.wrap(p29)
	local v33 = v31
	for v34 = 1, v31 do
		if v30[v34].hour > v32 then
			break
		end
		v31 = v34
	end
	local v35 = v30[v31]
	local v36 = v30[v31 == v33 and 1 or v31 + 1]
	local v37 = v35.hour
	local v38 = v36.hour
	if v38 <= v37 then
		v38 = v38 + 24
	end
	if v32 < v37 then
		v32 = v32 + 24
	end
	local v39 = v38 - v37
	if v39 <= 0 then
		return v35.frame
	end
	local v40 = (v32 - v37) / v39
	if v40 <= 0 then
		return v35.frame
	end
	local v41 = v_u_27
	local v42 = v35.frame
	local v43 = v36.frame
	local v44 = math.min(v40, 1)
	return v41(v42, v43, v44 * v44 * (3 - v44 * 2))
end
function v_u_2.nameAt(p45, p46) -- name: nameAt
	-- upvalues: (copy) v_u_2
	local v47 = p45.points
	local v48 = v_u_2.wrap(p46)
	local v49 = v47[#v47].name
	for _, v50 in v47 do
		if v50.hour > v48 then
			break
		end
		v49 = v50.name
	end
	return v49
end
return v_u_2