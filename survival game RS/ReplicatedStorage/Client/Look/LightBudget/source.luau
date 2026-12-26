return {
	["choose"] = function(p1, p2, p3, p4) -- name: choose
		local v5 = {}
		if p2 <= 0 then
			return v5
		end
		local v6 = {}
		for _, v7 in p1 do
			if v7.priority == true then
				local v8 = {
					["id"] = nil,
					["rank"] = (-1 / 0),
					["id"] = v7.id
				}
				table.insert(v6, v8)
			else
				if v7.distance > p3 then
					continue
				end
				local v9 = {
					["id"] = v7.id,
					["rank"] = v7.distance - (not v7.on and 0 or p4)
				}
				table.insert(v6, v9)
			end
		end
		table.sort(v6, function(p10, p11)
			return p10.rank < p11.rank
		end)
		local v12 = #v6
		for v13 = 1, math.min(p2, v12) do
			v5[v6[v13].id] = true
		end
		return v5
	end
}