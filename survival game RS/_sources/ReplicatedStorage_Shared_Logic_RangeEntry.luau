local v_u_1 = require("./RangeLayout")
return {
	["new"] = function() -- name: new
		return {
			["inside"] = false,
			["owed"] = false
		}
	end,
	["step"] = function(p2, p3, p4, p5, p6) -- name: step
		-- upvalues: (copy) v_u_1
		if p2.inside then
			if v_u_1.inside(p3, p4, p5, p6.leaveMargin) then
				return nil
			end
			p2.inside = false
			return "leave"
		else
			if not v_u_1.inside(p3, p4, p5, -p6.enterInset) then
				return nil
			end
			p2.inside = true
			return "enter"
		end
	end,
	["issues"] = function(p7, p8, p9, p10) -- name: issues
		if p8 == "enter" then
			p7.owed = true
		end
		if not p7.inside then
			p7.owed = false
			return false
		end
		if not p7.owed or p10 then
			return false
		end
		p7.owed = false
		return not p9
	end,
	["owe"] = function(p11) -- name: owe
		if not p11.inside then
			return false
		end
		p11.owed = true
		return true
	end,
	["rackOf"] = function(p12, p13) -- name: rackOf
		for v14, v15 in p12 do
			if v15 ~= p13 then
				continue
			end
			return v14
		end
		return nil
	end
}