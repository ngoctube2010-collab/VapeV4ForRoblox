return {
	["is"] = function(p1, p2) -- name: is
		if p2 == true and type(p1) == "table" then
			local v3 = p1.wins
			if type(v3) == "number" then
				return v3 == 0
			else
				return false
			end
		else
			return false
		end
	end
}