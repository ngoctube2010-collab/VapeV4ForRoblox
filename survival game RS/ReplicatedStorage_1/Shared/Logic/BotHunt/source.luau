return {
	["track"] = function(p1, p2, p3, p4) -- name: track
		if p1 == nil then
			return {
				["mark"] = nil,
				["stall"] = 0,
				["at"] = nil,
				["mark"] = p2,
				["at"] = p3
			}, false
		end
		local v5 = p3 - p1.at
		local v6 = p4.gapS
		local v7 = math.clamp(v5, 0, v6)
		p1.at = p3
		if p2 <= p1.mark - p4.progressStuds then
			p1.mark = p2
			p1.stall = 0
		else
			if p1.mark < p2 then
				p1.mark = p2
			end
			p1.stall = p1.stall + v7
		end
		return p1, p1.stall >= p4.stallS
	end,
	["ring"] = function(p8, p9, p10, p11, p12) -- name: ring
		local v13 = p10 - p8
		local v14 = p11 - p9
		local v15 = v13 * v13 + v14 * v14
		local v16 = math.sqrt(v15)
		if v16 < 1e-6 then
			return p8 + p12, p9
		else
			return p8 + v13 / v16 * p12, p9 + v14 / v16 * p12
		end
	end
}