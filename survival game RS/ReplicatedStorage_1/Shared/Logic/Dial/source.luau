local v_u_1 = require("./Hash")
local v_u_2 = require("./Rng")
return {
	["turn"] = function(p3, p4, p5) -- name: turn
		return p4 < 1 and 0 or (p3 + (p5 or 1)) % p4
	end,
	["angle"] = function(p6, p7, p8) -- name: angle
		return p7 < 1 and 0 or (p8 or 1) * p6 * 2 * 3.141592653589793 / p7
	end,
	["right"] = function(p9, p10) -- name: right
		local v11
		if p9 == nil or p10 == nil then
			v11 = false
		else
			v11 = p9 == p10
		end
		return v11
	end,
	["solved"] = function(p12, p13) -- name: solved
		if #p13 == 0 then
			return false
		end
		for v14, v15 in p13 do
			if p12[v14] == v15 then
				continue
			end
			return false
		end
		return true
	end,
	["start"] = function(p16, p17, p18, p19) -- name: start
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		local v20 = v_u_2.new(v_u_1.fork(v_u_1.root(p18, 1), "dialstart", p19))
		local v21 = {}
		for v22, v23 in p17 do
			if v23 < 2 then
				v21[v22] = 0
			else
				local v24 = p16[v22]
				local v25 = v20:int(0, v23 - 2)
				if v24 ~= nil and v24 <= v25 then
					v25 = v25 + 1
				end
				v21[v22] = v25
			end
		end
		return v21
	end
}