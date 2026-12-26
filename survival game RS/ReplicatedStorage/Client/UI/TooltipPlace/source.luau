return {
	["place"] = function(p1, p2, p3, p4, p5) -- name: place
		local v6 = p3.w - p5 - p2.w
		local v7 = p3.h - p5 - p2.h
		local v8 = p1.x + p1.w + p4
		local v9 = p1.x - p4 - p2.w
		local v10 = p1.y
		local v11 = math.min(v10, v7)
		local v12 = math.max(p5, v11)
		if v8 <= v6 then
			return v8, v12, "right"
		elseif p5 <= v9 then
			return v9, v12, "left"
		else
			local v13 = p1.x
			local v14 = math.min(v13, v6)
			local v15 = math.max(p5, v14)
			local v16 = p1.y + p1.h + p4
			local v17 = p1.y - p4 - p2.h
			if v16 <= v7 then
				return v15, v16, "below"
			elseif p5 <= v17 then
				return v15, v17, "above"
			elseif p3.w - (p1.x + p1.w) >= p1.x then
				local v18 = math.min(v8, v6)
				return math.max(p5, v18), v12, "right"
			else
				local v19 = math.min(v9, v6)
				return math.max(p5, v19), v12, "left"
			end
		end
	end
}