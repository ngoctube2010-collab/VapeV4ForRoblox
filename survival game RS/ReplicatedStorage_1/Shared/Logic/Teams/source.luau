local v_u_11 = {
	["of"] = function(p1) -- name: of
		return (type(p1) ~= "number" or (p1 ~= p1 or (p1 < 1 or p1 == (1 / 0)))) and 0 or (p1 ~= math.floor(p1) and 0 or p1)
	end,
	["same"] = function(p2, p3) -- name: same
		-- upvalues: (copy) v_u_11
		local v4 = v_u_11.of(p2)
		local v5 = v_u_11.of(p3)
		local v6
		if v4 > 0 then
			v6 = v4 == v5
		else
			v6 = false
		end
		return v6
	end,
	["mates"] = function(p7, p8, p9, p10) -- name: mates
		-- upvalues: (copy) v_u_11
		if p7 == nil or p7 ~= p9 then
			return v_u_11.same(p8, p10)
		else
			return false
		end
	end
}
return table.freeze(v_u_11)