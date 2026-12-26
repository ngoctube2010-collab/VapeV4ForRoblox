local v_u_37 = {
	["quality"] = function(p1, p2) -- name: quality
		return p1 ~= "High" and (p1 ~= "Mid" and (p1 ~= "Low" and p1 ~= "Potato")) and (p2 and "Mid" or "High") or p1
	end,
	["voiceLimit"] = function(p3, p4, p5) -- name: voiceLimit
		if p4 == "Potato" then
			return p3.maxVoices3dPotato or p3.maxVoices3dPhone
		elseif p5 or p4 == "Low" then
			return p3.maxVoices3dPhone
		elseif p4 == "Mid" then
			return p3.maxVoices3dMid
		else
			return p3.maxVoices3d
		end
	end,
	["arrival"] = function(p6, p7, p8) -- name: arrival
		if p6 <= 0 or p7 <= 0 then
			return 0
		end
		local v9 = p6 / p7
		return math.min(v9, p8)
	end,
	["occluded"] = function(p10, p11, p12, p13, p14) -- name: occluded
		if p11 and p12 < p10 then
			return p13, p14
		else
			return nil, 1
		end
	end,
	["groupVolume"] = function(p15, p16, p17) -- name: groupVolume
		if p17 == false then
			return 0
		end
		local v18 = type(p16) ~= "number" and 1 or math.clamp(p16, 0, 1)
		return math.max(p15, 0) * v18
	end,
	["minDistance"] = function(p19, p20) -- name: minDistance
		if p20 == nil or (p20 ~= p20 or p20 <= 0) then
			local v21 = p19 * 0.08
			return math.max(6, v21)
		else
			local v22 = p19 * 0.95
			return math.min(p20, v22)
		end
	end,
	["rolloffGain"] = function(p23, p24, p25, p26) -- name: rolloffGain
		-- upvalues: (copy) v_u_37
		local v27 = v_u_37.minDistance(p24, p25)
		if p24 <= p23 then
			return 0
		elseif p23 <= v27 then
			return 1
		elseif p26 == "Linear" then
			return (p24 - p23) / (p24 - v27)
		else
			return v27 / p23 * ((p24 - p23) / (p24 - v27))
		end
	end,
	["duckLevels"] = function(p28) -- name: duckLevels
		local v29 = {}
		for _, v30 in p28 do
			for v31, v32 in v30 do
				if type(v32) ~= "number" or v32 ~= v32 then
					continue
				end
				local v33 = math.clamp(v32, 0, 1)
				local v34 = v29[v31]
				if v34 ~= nil and v33 >= v34 then
					continue
				end
				v29[v31] = v33
			end
		end
		return v29
	end,
	["duckFactor"] = function(p35, p36) -- name: duckFactor
		-- upvalues: (copy) v_u_37
		return v_u_37.duckLevels(p35)[p36] or 1
	end
}
return v_u_37