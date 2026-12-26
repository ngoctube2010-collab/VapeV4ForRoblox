return {
	["pick"] = function(p1, p2, p3) -- name: pick
		if p1 ~= nil then
			for _, v4 in p2 do
				if v4.id ~= p1 or not v4.usable then
					continue
				end
				return p1
			end
		end
		local v5 = (1 / 0)
		local v6 = nil
		for _, v7 in p2 do
			local v8 = v7.screen
			if not v7.usable or (v8 ~= v8 or (v8 > p3.slopPx or v8 >= v5)) then
				continue
			end
			v6 = v7.id
			v5 = v8
		end
		return v6
	end
}