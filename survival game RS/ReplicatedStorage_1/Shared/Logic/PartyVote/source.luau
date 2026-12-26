require("../Types/Party")
local v_u_20 = {
	["new"] = function() -- name: new
		return {
			["cast"] = nil,
			["endsAt"] = nil,
			["cast"] = {}
		}
	end,
	["cast"] = function(p1, p2, p3) -- name: cast
		p1.cast[p2] = p3
	end,
	["withdraw"] = function(p4, p5) -- name: withdraw
		if p4.cast[p5] == nil then
			return false
		end
		p4.cast[p5] = nil
		if next(p4.cast) == nil then
			p4.endsAt = nil
		end
		return true
	end,
	["leading"] = function(p6) -- name: leading
		local v7 = 0
		local v8 = 0
		for _, v9 in p6.cast do
			if v9 == "again" then
				v8 = v8 + 1
			else
				v7 = v7 + 1
			end
		end
		return v8 + v7 ~= 0 and (v8 < v7 and "lobby" or "again") or nil
	end,
	["step"] = function(p10, p11, p12, p13, p14) -- name: step
		-- upvalues: (copy) v_u_20
		local v15 = 0
		for v16 in table.clone(p10.cast) do
			if table.find(p11, v16) then
				v15 = v15 + 1
			else
				v_u_20.withdraw(p10, v16)
			end
		end
		local v17 = false
		for _, v18 in p11 do
			v17 = v17 or p12[v18] == true
		end
		if v15 == 0 or v17 then
			p10.endsAt = nil
			return nil
		else
			local v19 = p10.endsAt or p13 + p14
			p10.endsAt = v19
			if v15 == #p11 or v19 <= p13 then
				return v_u_20.leading(p10)
			else
				return nil
			end
		end
	end
}
return v_u_20