require("./BotSense")
local v_u_1 = require("./Hash")
require("../Types/Match")
local v_u_2 = require("./Rng")
local v_u_3 = require("../Config/Weather")
return {
	["roll"] = function(p4, p5, p6, p7, p8) -- name: roll
		-- upvalues: (copy) v_u_2, (copy) v_u_1, (copy) v_u_3
		return v_u_2.new(v_u_1.fork(v_u_1.root(tostring(p4), p6), p7 or v_u_3.label)):next() >= p5 and "clear" or (p8 or "rain")
	end,
	["mapRow"] = function(p9) -- name: mapRow
		-- upvalues: (copy) v_u_3
		if p9 == nil then
			return nil
		else
			return v_u_3.maps[p9]
		end
	end,
	["parse"] = function(p10) -- name: parse
		return p10 == "clear" and "clear" or (p10 == "rain" and "rain" or (p10 == "snow" and "snow" or nil))
	end,
	["raining"] = function(p11) -- name: raining
		return p11 == "rain"
	end,
	["snowing"] = function(p12) -- name: snowing
		return p12 == "snow"
	end,
	["falling"] = function(p13) -- name: falling
		return p13 == "rain" and true or p13 == "snow"
	end,
	["botView"] = function(p14, p15) -- name: botView
		local v16 = table.clone(p14)
		v16.range = p14.range * p15.range
		v16.halfStuds = p14.halfStuds * p15.halfStuds
		return v16
	end
}