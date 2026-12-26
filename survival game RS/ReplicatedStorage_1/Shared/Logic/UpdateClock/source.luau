return {
	["left"] = function(p1, p2) -- name: left
		local v3 = p1 - p2
		if v3 ~= v3 then
			return 0
		end
		local v4 = math.ceil(v3)
		return math.max(0, v4)
	end,
	["parts"] = function(p5) -- name: parts
		local v6 = math.floor(p5)
		local v7 = math.max(0, v6)
		return {
			v7 // 86400,
			v7 % 86400 // 3600,
			v7 % 3600 // 60,
			v7 % 60
		}
	end,
	["figure"] = function(p8) -- name: figure
		return string.format("%02d", p8)
	end
}