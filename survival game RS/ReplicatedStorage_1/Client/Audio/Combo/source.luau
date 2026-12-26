return {
	["new"] = function() -- name: new
		return {
			["count"] = 0,
			["last"] = (-1 / 0)
		}
	end,
	["hit"] = function(p1, p2, p3, p4) -- name: hit
		if p2 == "end" then
			p1.count = 0
			p1.last = (-1 / 0)
			return 1
		end
		if p3 - p1.last > p4.window then
			p1.count = 0
		else
			p1.count = p1.count + 1
		end
		p1.last = p3
		if p2 == "continue" then
			return 1
		end
		local v5 = p4.step
		local v6 = p1.count
		local v7 = p4.maxSteps
		return v5 * math.min(v6, v7) + 1
	end,
	["reset"] = function(p8) -- name: reset
		p8.count = 0
		p8.last = (-1 / 0)
	end
}