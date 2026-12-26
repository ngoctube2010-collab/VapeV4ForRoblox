local v_u_1 = require("../Config/DeathInvite")
local v_u_10 = {
	["can"] = function(p2, p3) -- name: can
		if p2 == nil then
			return false, "NotInClan"
		elseif p2.role == "owner" or p2.role == "admin" then
			if p2.members < p3 then
				return true, nil
			else
				return false, "Full"
			end
		else
			return false, "NotAllowed"
		end
	end,
	["offer"] = function(p4) -- name: offer
		-- upvalues: (copy) v_u_10
		local v5 = p4.killer
		if v5 == nil or (v5 == 0 or (v5 ~= v5 or v5 == p4.victim)) then
			return false
		elseif p4.sameTeam or p4.killerInClan then
			return false
		else
			return v_u_10.can(p4.seat, p4.seats)
		end
	end,
	["answer"] = function(p6, p7) -- name: answer
		-- upvalues: (copy) v_u_1
		if p6 then
			return v_u_1.words.sent, false
		else
			local v8 = type(p7) ~= "string" and "Error" or p7
			local v9 = v_u_1.reasons[v8]
			if v9 == nil then
				return v_u_1.words.again, true
			else
				return v9, v_u_1.retry[v8] == true
			end
		end
	end
}
return table.freeze(v_u_10)