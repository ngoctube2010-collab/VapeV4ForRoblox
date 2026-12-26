return {
	["notch"] = function(p1) -- name: notch
		return p1 > 0 and 1 or (p1 < 0 and -1 or 0)
	end,
	["scroll"] = function(p2, p3, p4) -- name: scroll
		local v5 = p2 + (p4 > 0 and 1 or (p4 < 0 and -1 or 0))
		local v6 = math.max(p3, 0) + 1
		return math.clamp(v5, 0, v6)
	end,
	["first"] = function(p7, p8) -- name: first
		return p8 < p7
	end,
	["reach"] = function(p9, p10, p11) -- name: reach
		local v12
		if p10 >= 1 then
			v12 = p9[p10]
		else
			v12 = nil
		end
		if v12 then
			return math.min(v12, p11)
		else
			return p11
		end
	end,
	["index"] = function(p13, p14) -- name: index
		return p13 ~= "FIRST" and 0 or math.max(p14, 0) + 1
	end,
	["ready"] = function(p15, p16, p17) -- name: ready
		return p17 <= p16 - p15
	end,
	["desktop"] = function(p18, p19, p20) -- name: desktop
		if p18 then
			if p19 then
				p19 = not p20
			end
		else
			p19 = p18
		end
		return p19
	end
}