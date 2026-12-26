return {
	["new"] = function(p_u_1) -- name: new
		local v_u_2 = 0
		local v_u_3 = 0
		local v_u_4 = false
		local v_u_5 = nil
		local v_u_16 = {
			["state"] = function(p6) -- name: state
				-- upvalues: (ref) v_u_4, (ref) v_u_3
				return v_u_4 and (p6 < v_u_3 and "open" or "halfOpen") or "closed"
			end,
			["isOpen"] = function(p7) -- name: isOpen
				-- upvalues: (ref) v_u_4, (ref) v_u_3
				local v8 = v_u_4
				if v8 then
					v8 = p7 < v_u_3
				end
				return v8
			end,
			["allow"] = function(p9, p10) -- name: allow
				-- upvalues: (copy) v_u_16
				return v_u_16.isOpen(p10) and (p9 == "p0" and "once" or "reject") or "go"
			end,
			["onFailure"] = function(p11, p12) -- name: onFailure
				-- upvalues: (ref) v_u_2, (ref) v_u_5, (copy) p_u_1, (ref) v_u_4, (ref) v_u_3
				v_u_2 = v_u_2 + 1
				if v_u_5 == nil then
					v_u_5 = p11
				end
				if v_u_2 < p_u_1.failures and not v_u_4 then
					return false
				end
				v_u_4 = true
				v_u_3 = p11 + p_u_1.openS * (p_u_1.jitter * (p12 * 2 - 1) + 1)
				return true
			end,
			["onSuccess"] = function() -- name: onSuccess
				-- upvalues: (ref) v_u_2, (ref) v_u_4, (ref) v_u_3, (ref) v_u_5
				v_u_2 = 0
				v_u_4 = false
				v_u_3 = 0
				v_u_5 = nil
			end,
			["degraded"] = function(p13, p14) -- name: degraded
				-- upvalues: (ref) v_u_5
				local v15
				if v_u_5 == nil then
					v15 = false
				else
					v15 = p14 <= p13 - v_u_5
				end
				return v15
			end,
			["failures"] = function() -- name: failures
				-- upvalues: (ref) v_u_2
				return v_u_2
			end,
			["reset"] = function() -- name: reset
				-- upvalues: (copy) v_u_16
				v_u_16.onSuccess()
			end
		}
		return v_u_16
	end
}