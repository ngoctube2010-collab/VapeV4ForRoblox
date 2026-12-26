return {
	["due"] = function(p1, p2, p3, p4) -- name: due
		if p2 < 2 then
			return nil
		end
		local v5 = nil
		for _, v6 in p4 do
			if p2 > v6 or (v6 >= p3 or p1[v6]) then
				continue
			end
			p1[v6] = true
			if v6 ~= p2 then
				continue
			end
			v5 = v6
		end
		return v5
	end,
	["key"] = function(p7, p8, p9) -- name: key
		return ("%*%*"):format(p7[p8] or (p7.solo or "remain"), (math.floor(p9)))
	end
}