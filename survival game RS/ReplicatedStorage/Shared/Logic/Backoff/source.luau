local v_u_19 = {
	["isRetryable"] = function(p1, p2) -- name: isRetryable
		if p1 == 0 or p1 == 429 then
			return true
		elseif p1 >= 500 then
			return p2 ~= false
		else
			return false
		end
	end,
	["maxRetries"] = function(p3) -- name: maxRetries
		return #p3.delaysS
	end,
	["delayS"] = function(p4, p5, p6, p7) -- name: delayS
		if p4 < 1 or #p7.delaysS < p4 then
			return nil
		end
		if p5 == nil or p5 < 0 then
			return p7.delaysS[p4] * (p7.jitter * (p6 * 2 - 1) + 1)
		end
		local v8 = p5 / 1000
		local v9 = p7.maxRetryAfterS
		return math.min(v8, v9) * (p7.jitter * p6 + 1)
	end,
	["parseRetryAfter"] = function(p10) -- name: parseRetryAfter
		if p10 == nil then
			return nil
		else
			local v11 = string.match(p10, "^%s*(.-)%s*$")
			if v11 == nil or not string.match(v11, "^%d+%.?%d*$") then
				return nil
			else
				local v12 = tonumber(v11)
				if v12 == nil then
					return nil
				else
					return v12 * 1000
				end
			end
		end
	end,
	["retryAfterMs"] = function(p13, p14) -- name: retryAfterMs
		-- upvalues: (copy) v_u_19
		if type(p14) == "table" then
			local v15 = p14.error
			if type(v15) == "table" then
				local v16 = v15.retryAfterMs
				if type(v16) == "number" and v15.retryAfterMs >= 0 then
					return v15.retryAfterMs
				end
			end
		end
		if p13 then
			for v17, v18 in p13 do
				if string.lower(v17) ~= "retry-after" then
					continue
				end
				return v_u_19.parseRetryAfter(v18)
			end
		end
		return nil
	end
}
return v_u_19