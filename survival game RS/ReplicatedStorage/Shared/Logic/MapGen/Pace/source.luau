return {
	["budgetMs"] = function(p1, p2) -- name: budgetMs
		if p1 then
			return p2.budgetPresentMs
		else
			return p2.budgetEmptyMs
		end
	end,
	["slabRows"] = function(p3, p4, p5, p6) -- name: slabRows
		if p5 <= 0 or p4 ~= p4 then
			return p3
		end
		local v7 = p4 / p5
		local v8 = math.max(v7, 0.001)
		local v9 = p6.slabTargetMs / v8
		local v10 = math.floor(v9)
		local v11 = p6.slabRowsMin
		local v12 = p3 // 2
		local v13 = math.max(v11, v12)
		local v14 = p6.slabRowsMax
		local v15 = p3 * 2
		local v16 = math.min(v14, v15)
		local v17 = math.min(v13, v16)
		return math.clamp(v10, v17, v16)
	end
}