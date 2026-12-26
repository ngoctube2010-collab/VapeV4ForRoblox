require("../Types/Combat")
local v_u_31 = {
	["tick"] = function(p1) -- name: tick
		local v2 = p1.via
		return v2 == "burn" and "burn" or (v2 == "venom" and "venom" or (v2 == "bleed" and "bleed" or nil))
	end,
	["key"] = function(p3) -- name: key
		-- upvalues: (copy) v_u_31
		local v4 = v_u_31.tick(p3)
		if v4 then
			local v5 = p3.ref
			return ("d%*:%*"):format(tostring(v5), v4)
		end
		local v6 = p3.seq
		if type(v6) == "number" and p3.seq ~= 0 then
			return ("s%*"):format(p3.seq)
		end
		local v7 = p3.ref
		return ("t%*"):format((tostring(v7)))
	end,
	["tone"] = function(p8) -- name: tone
		-- upvalues: (copy) v_u_31
		return v_u_31.tick(p8) or (p8.head and "head" or "body")
	end,
	["text"] = function(p9) -- name: text
		if type(p9) ~= "number" or (p9 ~= p9 or (p9 <= 0 or p9 == (1 / 0))) then
			return nil
		end
		local v10 = p9 + 0.5
		local v11 = math.floor(v10)
		local v12 = math.max(1, v11)
		return tostring(v12)
	end,
	["side"] = function(p13, p14) -- name: side
		return (((type(p13) ~= "number" or p13 ~= p13) and 0 or math.floor(p13)) * 7 % 5 - 2) / 2 * p14
	end,
	["risen"] = function(p15, p16, p17) -- name: risen
		if p16 <= 0 then
			return p17
		end
		local v18 = p15 / p16
		local v19 = math.clamp(v18, 0, 1)
		return p17 * (1 - (1 - v19) * (1 - v19))
	end,
	["stand"] = function(p20, p21, p22, p23, p24) -- name: stand
		local v25 = p22 - p20
		local v26 = v25.Magnitude
		if v26 == v26 and p24 >= v26 then
			if v26 < 0.001 then
				return p22
			elseif v25:Dot(p21) <= 0 then
				return nil
			else
				return p20 + v25.Unit * math.min(p23, v26)
			end
		else
			return nil
		end
	end,
	["merges"] = function(p27, p28, p29) -- name: merges
		local v30
		if p27 == nil then
			v30 = false
		else
			v30 = p28 - p27 <= p29
		end
		return v30
	end
}
return v_u_31