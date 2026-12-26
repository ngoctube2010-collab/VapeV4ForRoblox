local v_u_1 = require("./DeckText")
local v2 = require("../Config/Lobby")
require("../Types/Roles")
local v_u_3 = require("./RolesText")
local v_u_4 = v2.snowmanCard
return {
	["state"] = function(p5, p6, p7) -- name: state
		-- upvalues: (copy) v_u_4, (copy) v_u_3, (copy) v_u_1
		local v8 = v_u_4.role
		if not p7 or p5 == nil then
			return {
				["show"] = false,
				["role"] = nil,
				["role"] = v8
			}
		end
		if not v_u_3.shown(p5, v8, p6) or v_u_3.levelOf(p5, v8) ~= nil then
			return {
				["show"] = false,
				["role"] = nil,
				["role"] = v8
			}
		end
		local v9 = v_u_1.endsAt(p5, v8)
		if v9 == nil or v9 <= p6 then
			return {
				["show"] = false,
				["role"] = nil,
				["role"] = v8
			}
		end
		if not v_u_1.isCards(p5) then
			return {
				["show"] = true,
				["role"] = nil,
				["endsAt"] = nil,
				["role"] = v8,
				["endsAt"] = v9
			}
		end
		if v_u_1.progress(p5, v8).soon then
			return {
				["show"] = false,
				["role"] = nil,
				["role"] = v8
			}
		end
		local v10 = v_u_1.limitedOf(p5, v8)
		local v11
		if v10 then
			local v12 = v10.n
			local v13 = math.floor(v12)
			v11 = math.max(0, v13)
		else
			v11 = 0
		end
		local v14
		if v_u_4.fromChests <= v11 then
			v14 = v_u_1.limitedBar(p5)
		else
			v14 = nil
		end
		if v14 and v14.role ~= v8 then
			v14 = nil
		end
		return {
			["show"] = true,
			["role"] = nil,
			["bar"] = nil,
			["n"] = nil,
			["endsAt"] = nil,
			["role"] = v8,
			["bar"] = v14,
			["n"] = v11,
			["endsAt"] = v9
		}
	end
}