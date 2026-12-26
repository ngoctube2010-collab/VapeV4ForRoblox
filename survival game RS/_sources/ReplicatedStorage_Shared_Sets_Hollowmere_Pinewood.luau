local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
return {
	["RangerTower"] = function(_, p5, _) -- name: RangerTower
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
		local v6 = v_u_2.origin(p5)
		local v7 = v_u_3.model("RangerTower", nil, "Atomic")
		v_u_2.dress(v7, "RangerTower", v6, 0, 0, 0)
		local v8 = v_u_2.socket("RangerTower", "Lantern")
		local v9 = not v8 and Vector3.new(0, 32.4, 0) or v8.Position
		v_u_2.lantern(v_u_2.props(v7), v6 * CFrame.new(v9), v_u_4.lights.lantern)
		return v7
	end,
	["WoodcutterHut"] = function(_, p10, _) -- name: WoodcutterHut
		-- upvalues: (copy) v_u_2, (copy) v_u_3
		local v11 = v_u_2.origin(p10)
		local v12 = v_u_3.model("WoodcutterHut", nil, "Atomic")
		v_u_2.dress(v12, "AbandonedCabin", v11, 0, 0, 0)
		return v12
	end,
	["HollowOak"] = function(_, p13, _) -- name: HollowOak
		-- upvalues: (copy) v_u_2, (copy) v_u_3
		local v14 = v_u_2.origin(p13)
		local v15 = v_u_3.model("HollowOak", nil, "Atomic")
		v_u_2.dress(v15, "HollowOak", v14, 0, 0, 0)
		return v15
	end
}