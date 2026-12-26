local v_u_35 = {
	["setOf"] = function(p1, p2) -- name: setOf
		return p1[p2] or "Stone"
	end,
	["gaitOf"] = function(p3) -- name: gaitOf
		return (p3 == "Walk" or p3 == "Carry") and "Walk" or (p3 == "Sprint" and "Sprint" or (p3 == "Crouch" and "Crouch" or (p3 == "Climb" and "Climb" or (p3 == "Swim" and "Swim" or (p3 == "SwimFast" and "SwimFast" or nil)))))
	end,
	["step"] = function(p4, p5, p6, p7, p8) -- name: step
		-- upvalues: (copy) v_u_35
		local v9 = v_u_35.gaitOf(p6)
		if v9 == nil then
			return nil
		end
		local v10 = p4[v9]
		return v10 ~= nil and {
			["name"] = v9 == "Climb" and "LadderStep" or (v9 == "Swim" and "Swim" or (v9 == "SwimFast" and "SwimFast" or ((p8 or p7 == "Water") and "StepWater" or "Step" .. v_u_35.setOf(p5, p7)))),
			["volume"] = v10.volume,
			["range"] = v10.range,
			["pitch"] = v10.pitch
		} or nil
	end,
	["landing"] = function(p11, p12) -- name: landing
		if p12 < p11.soft then
			return nil, 0
		end
		local v13 = p11.full - p11.soft
		local v14 = math.max(v13, 1)
		local v15 = (p12 - p11.soft) / v14
		local v16 = math.clamp(v15, 0, 1)
		local v17 = p11.minVolume + (1 - p11.minVolume) * v16
		return p11.hard <= p12 and "LandHard" or "Land", v17
	end,
	["cycle"] = function() -- name: cycle
		return {
			["x"] = 0,
			["y"] = 0,
			["z"] = 0,
			["has"] = false,
			["acc"] = 0
		}
	end,
	["stride"] = function(p18, p19) -- name: stride
		if p19 == "Crouch" then
			return p18.crouch
		elseif p19 == "Walk" or p19 == "Carry" then
			return p18.walk
		elseif p19 == "Sprint" then
			return p18.sprint
		elseif p19 == "Swim" or p19 == "SwimFast" then
			return p18.swim
		elseif p19 == "Climb" then
			return p18.climb
		else
			return nil
		end
	end,
	["advance"] = function(p20, p21, p22, p23, p24, p25, p26, p27) -- name: advance
		-- upvalues: (copy) v_u_35
		if not p20.has then
			p20.x = p23
			p20.y = p24
			p20.z = p25
			p20.has = true
			return false
		end
		local v28 = p23 - p20.x
		local v29 = p24 - p20.y
		local v30 = p25 - p20.z
		p20.x = p23
		p20.y = p24
		p20.z = p25
		local v31 = v28 * v28 + v30 * v30
		local v32 = math.sqrt(v31)
		if p22 == "Climb" then
			local v33 = v32 * v32 + v29 * v29
			v32 = math.sqrt(v33)
		end
		if p27 < v32 then
			p20.acc = 0
			return false
		end
		local v34 = v_u_35.stride(p21, p22)
		if v34 == nil or (p26 <= 0 or v32 / p26 < p21.minSpeed) then
			return false
		end
		p20.acc = p20.acc + v32
		if v34 > p20.acc then
			return false
		end
		p20.acc = p20.acc % v34
		return true
	end
}
return v_u_35