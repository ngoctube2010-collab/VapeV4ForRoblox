local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(script.Parent.Eggs)
local v_u_4 = require(v1.Shared.Sets.Construct.Kit)
local v_u_5 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
return {
	["Mine"] = function(p6, p7, p8) -- name: Mine
		-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
		local v9 = p8.dims
		local v10 = v_u_2.origin(p7)
		local v11 = v_u_4.model("Mine", nil, "Atomic")
		v_u_2.dress(v11, "MineGallery", v10, 0, 0, 0, 0, {
			["decor"] = {
				["Track"] = true
			}
		})
		local v12 = v_u_2.props(v11)
		for _, v13 in {
			{ 2.7, 6 },
			{ -2.7, 18 },
			{ 2.7, 30 },
			{ -4.2, 42.4 }
		} do
			v_u_2.lantern(v12, v10 * CFrame.new(v13[1], v9.floor + 5.2, v13[2]), v_u_5.lights.lantern)
		end
		v_u_3.mine(p6, v11, v10, v9)
		return v11
	end,
	["MineOffice"] = function(_, p14, _) -- name: MineOffice
		-- upvalues: (copy) v_u_2, (copy) v_u_4
		local v15 = v_u_2.origin(p14)
		local v16 = v_u_4.model("MineOffice", nil, "Atomic")
		v_u_2.dress(v16, "MineOffice", v15, 0, 0, 0)
		return v16
	end,
	["Lookout"] = function(_, p17, _) -- name: Lookout
		-- upvalues: (copy) v_u_2, (copy) v_u_4
		local v18 = v_u_2.origin(p17)
		local v19 = v_u_4.model("Lookout", nil, "Atomic")
		v_u_2.dress(v19, "LookoutCairn", v18, 0, 0, 0)
		return v19
	end,
	["Cairn"] = function(_, p20, _) -- name: Cairn
		-- upvalues: (copy) v_u_2, (copy) v_u_4, (copy) v_u_5
		local v21 = v_u_2.origin(p20)
		local v22 = v_u_4.model("Cairn", nil, "Atomic")
		local v23 = v_u_2.dress
		local v24 = {
			["solid"] = {
				["Boulders"] = true
			},
			["materials"] = {
				["Moss"] = v_u_5.nature.dressed.canopyMaterial
			}
		}
		v23(v22, "Cairn", v21, 0, 0, 0, 0, v24)
		return v22
	end
}