local v_u_38 = {
	["BODY"] = 1,
	["BEHIND"] = 1,
	["level"] = function(p1, p2) -- name: level
		local v3 = p1 * p1 + p2 * p2
		local v4 = math.sqrt(v3)
		return v4 >= 0.0001 and {
			["x"] = nil,
			["y"] = 0,
			["z"] = nil,
			["x"] = p1 / v4,
			["z"] = p2 / v4
		} or nil
	end,
	["quakeStart"] = function(p5, p6, p7) -- name: quakeStart
		return {
			["x"] = p6.x + p7.x * p5.startAt,
			["y"] = p6.y,
			["z"] = p6.z + p7.z * p5.startAt
		}
	end,
	["quakeMeets"] = function(p8, p9, p10, p11, p12) -- name: quakeMeets
		-- upvalues: (copy) v_u_38
		local v13 = p11.x - p9.x
		local v14 = p11.z - p9.z
		local v15 = v13 * p10.x + v14 * p10.z
		if v15 < -v_u_38.BEHIND or p8.length < v15 then
			return nil
		else
			local v16 = v13 - p10.x * v15
			local v17 = v14 - p10.z * v15
			local v18 = v16 * v16 + v17 * v17
			if math.sqrt(v18) > p8.halfWidth + v_u_38.BODY then
				return nil
			else
				local v19 = p12 - p9.y
				if math.abs(v19) > p8.rise then
					return nil
				else
					return math.max(0, v15)
				end
			end
		end
	end,
	["quakeDelay"] = function(p20, p21) -- name: quakeDelay
		return math.max(0, p21) / p20.speed
	end,
	["quakeEndAt"] = function(p22) -- name: quakeEndAt
		return p22.length / p22.speed
	end,
	["quakeDamage"] = function(p23, p24) -- name: quakeDamage
		return (p24 ~= p24 or p24 <= 0) and 0 or p24 * p23.share
	end,
	["shove"] = function(p25, p26) -- name: shove
		if p26 ~= p26 or p25.radius < p26 then
			return 0, 0
		end
		local v27 = p26 / p25.radius
		local v28 = math.clamp(v27, 0, 1)
		local v29 = (p25.edge - 1) * v28 + 1
		return p25.horizontal * v29, p25.up * v29
	end,
	["undying"] = function(p30, p31) -- name: undying
		local v32
		if type(p30) == "number" then
			v32 = p31 < p30
		else
			v32 = false
		end
		return v32
	end,
	["slotOf"] = function(p33, p34) -- name: slotOf
		for v35, v36 in p33 do
			if type(v36) ~= "table" or v36.item ~= p34 then
				continue
			end
			local v37 = v36.count
			if (tonumber(v37) or 0) <= 0 then
				continue
			end
			return v35
		end
		return nil
	end
}
return v_u_38