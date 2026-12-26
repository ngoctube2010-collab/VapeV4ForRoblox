require("./Rng")
return {
	["shuffled"] = function(p1, p2) -- name: shuffled
		local v3 = table.clone(p1)
		for v4 = #v3, 2, -1 do
			local v5 = p2:int(1, v4)
			local v6 = v3[v5]
			local v7 = v3[v4]
			v3[v4] = v6
			v3[v5] = v7
		end
		return v3
	end,
	["next"] = function(p8, p9, p10) -- name: next
		local v11 = (1 / 0)
		local v12 = nil
		for _, v13 in p8 do
			local v14 = p9[v13] or 0
			if v14 >= v11 or not p10(v13) then
				continue
			end
			if v14 == 0 then
				v12 = v13
				break
			end
			v12 = v13
			v11 = v14
		end
		return v12
	end
}