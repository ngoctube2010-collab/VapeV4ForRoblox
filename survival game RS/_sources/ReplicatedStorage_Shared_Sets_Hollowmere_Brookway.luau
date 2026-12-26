local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Types)
return {
	["OldBridge"] = function(_, p4, _) -- name: OldBridge
		-- upvalues: (copy) v_u_2, (copy) v_u_3
		local v5 = v_u_2.origin(p4)
		local v6 = v_u_3.model("OldBridge", nil, "Atomic")
		v_u_2.dress(v6, "OldBridge", v5, 0, 0, 0)
		return v6
	end,
	["Footbridge"] = function(_, p7, _) -- name: Footbridge
		-- upvalues: (copy) v_u_2, (copy) v_u_3
		local v8 = v_u_2.origin(p7)
		local v9 = v_u_3.model("Footbridge", nil, "Atomic")
		v_u_2.dress(v9, "Footbridge", v8, 0, 0, 0)
		return v9
	end
}