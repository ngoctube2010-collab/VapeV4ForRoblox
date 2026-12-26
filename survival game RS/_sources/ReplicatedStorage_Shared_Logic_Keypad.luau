local v_u_1 = require("./Hash")
local v_u_2 = require("./Rng")
return {
	["spot"] = function(p3, p4, p5) -- name: spot
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		return p5 < 1 and 0 or v_u_2.new(v_u_1.fork(v_u_1.root(p3, 1), "codespot", p4)):int(1, p5)
	end,
	["new"] = function() -- name: new
		return {
			["wrong"] = 0,
			["untilAt"] = (-1 / 0)
		}
	end,
	["locked"] = function(p6, p7) -- name: locked
		local v8 = p6.untilAt - p7
		if v8 > 0 then
			return true, v8
		else
			return false, 0
		end
	end,
	["miss"] = function(p9, p10, p11, p12) -- name: miss
		p9.wrong = p9.wrong + 1
		if p11 > p9.wrong then
			return false
		end
		p9.wrong = 0
		p9.untilAt = p10 + p12
		return true
	end,
	["hit"] = function(p13) -- name: hit
		p13.wrong = 0
	end,
	["press"] = function(p14, p15, p16) -- name: press
		if p15 == "clear" then
			return ""
		elseif p15 == "back" then
			return string.sub(p14, 1, -2)
		elseif #p15 == 1 and string.match(p15, "^%d$") ~= nil then
			if p16 <= #p14 then
				return p14
			else
				return p14 .. p15
			end
		else
			return p14
		end
	end,
	["ready"] = function(p17, p18) -- name: ready
		local v19
		if #p17 == p18 then
			v19 = string.match(p17, "^%d+$") ~= nil
		else
			v19 = false
		end
		return v19
	end
}