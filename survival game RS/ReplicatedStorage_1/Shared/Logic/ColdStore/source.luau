return {
	["route"] = function(p1, p2, p3, p4, p5, p6) -- name: route
		local v7 = p3 - p1
		local v8 = p4 - p2
		local v9 = v7 * v7 + v8 * v8
		local v10 = math.sqrt(v9)
		local v11 = p6.segment - (p6.overlap or 0)
		local v12 = v10 / math.max(v11, 0.5)
		local v13 = math.ceil(v12)
		local v14 = math.max(1, v13)
		local v15 = p6.sink or 0
		local v16 = table.create(v14)
		local v17 = p5(p1, p2) - v15
		local v18 = p2
		local v19 = p1
		for v20 = 1, v14 do
			local v21 = v20 / v14
			local v22 = v19 + v7 * v21
			local v23 = v18 + v8 * v21
			local v24 = p5(v22, v23) - v15
			local v25 = v22 - p1
			local v26 = v24 - v17
			local v27 = v23 - p2
			local v28 = {
				["ax"] = p1,
				["ay"] = v17,
				["az"] = p2,
				["bx"] = v22,
				["by"] = v24,
				["bz"] = v23
			}
			local v29 = v25 * v25 + v26 * v26 + v27 * v27
			v28.length = math.sqrt(v29)
			table.insert(v16, v28)
			p2 = v23
			v17 = v24
			p1 = v22
		end
		return v16
	end,
	["pull"] = function(p30) -- name: pull
		if p30 == "shut" then
			return true, nil
		else
			return false, "Taken"
		end
	end,
	["lamp"] = function(p31, p32, p33, p34) -- name: lamp
		if p31 == "open" then
			return "green"
		end
		if p31 ~= "rising" then
			return "red"
		end
		local v35 = p33 - (p32 or p33)
		local v36 = math.max(0, v35) * p34 * 2
		return math.floor(v36) % 2 == 0 and "amber" or "off"
	end
}