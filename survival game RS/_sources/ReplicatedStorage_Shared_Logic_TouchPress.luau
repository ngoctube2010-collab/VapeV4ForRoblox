local v_u_27 = {
	["fresh"] = function(p1, p2, p3, p4) -- name: fresh
		if p2 == nil then
			return p1
		end
		local v5 = p3.X - p2.X
		local v6 = p3.Y - p2.Y
		return v5 * v5 + v6 * v6 <= p4 * p4
	end,
	["inside"] = function(p7, p8, p9) -- name: inside
		local v10 = p9 or 0
		local v11
		if p7.X >= p8.x - v10 and (p7.X <= p8.x + p8.w + v10 and p7.Y >= p8.y - v10) then
			v11 = p7.Y <= p8.y + p8.h + v10
		else
			v11 = false
		end
		return v11
	end,
	["activates"] = function(p12, p13, p14, p15) -- name: activates
		-- upvalues: (copy) v_u_27
		if p12 == nil then
			return p13 == nil and true or v_u_27.inside(p13, p14, p15)
		else
			return p12
		end
	end,
	["isTap"] = function(p16, p17, p18, p19, p20) -- name: isTap
		local v21
		if p18 <= p20 then
			local v22 = p17.X - p16.X
			local v23 = p17.Y - p16.Y
			local v24 = v22 * v22 + v23 * v23 > p19 * p19
			v21 = not v24
		else
			v21 = false
		end
		return v21
	end,
	["tapHolds"] = function(p25, p26) -- name: tapHolds
		return p25 <= p26 + 0.001
	end
}
return v_u_27