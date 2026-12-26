return {
	["add"] = function(p1, p2, p3, p4) -- name: add
		local v5 = p1 or {
			["amount"] = 0,
			["at"] = nil,
			["at"] = p3 - p4
		}
		if p2 == p2 and p2 > 0 then
			v5.amount = v5.amount + p2
		end
		if p4 > p3 - v5.at or v5.amount <= 0 then
			return v5, nil
		end
		local v6 = v5.amount
		v5.amount = 0
		v5.at = p3
		return v5, v6
	end,
	["take"] = function(p7) -- name: take
		if p7 == nil or p7.amount <= 0 then
			return nil
		end
		local v8 = p7.amount
		p7.amount = 0
		return v8
	end
}