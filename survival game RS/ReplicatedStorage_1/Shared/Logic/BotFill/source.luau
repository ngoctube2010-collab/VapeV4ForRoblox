local v_u_1 = require("../Config/BotLooks")
local v_u_13 = {
	["count"] = function(p2, p3) -- name: count
		-- upvalues: (copy) v_u_1
		local v4 = p3 or v_u_1.fill
		if type(p2) ~= "number" or (p2 ~= p2 or p2 < 1) then
			return 0
		end
		local v5 = math.floor(p2)
		local v6 = v4.maxContestants
		local v7 = math.floor(v6) - v5
		local v8 = math.max(0, v7)
		local v9 = v4.to
		local v10 = math.floor(v9) - v5
		return math.clamp(v10, 0, v8)
	end,
	["forMatch"] = function(p11, _, p12) -- name: forMatch
		-- upvalues: (copy) v_u_13
		return v_u_13.count(p11, p12)
	end
}
return v_u_13