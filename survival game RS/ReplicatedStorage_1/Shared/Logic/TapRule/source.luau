local v_u_9 = {
	["isTap"] = function(p1, p2, p3) -- name: isTap
		local v4 = p2.t - p1.t
		if v4 ~= v4 or (v4 < 0 or p3.maxS < v4) then
			return false
		end
		local v5 = p2.x - p1.x
		local v6 = p2.y - p1.y
		return v5 * v5 + v6 * v6 <= p3.maxPx * p3.maxPx
	end,
	["inCounter"] = function(p7) -- name: inCounter
		if p7 and p7.counter then
			return (p7.kind == "slowdown" or p7.kind == "counter") and true or p7.kind == "slam"
		else
			return false
		end
	end,
	["action"] = function(p8) -- name: action
		-- upvalues: (copy) v_u_9
		return (p8.done or not v_u_9.inCounter(p8.step)) and ((p8.done or p8.faceDown <= 0) and "close" or "speed") or "none"
	end
}
return v_u_9