local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Logic.MapGen.Geo)
local v_u_4 = require(v1.Shared.Logic.MapGen.Height)
local v_u_5 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
local v_u_56 = {
	["SAILS"] = "MillSails",
	["HUB"] = "Hub",
	["Farmstead"] = function(_, p6, _) -- name: Farmstead
		-- upvalues: (copy) v_u_2, (copy) v_u_5
		local v7 = v_u_2.origin(p6)
		local v8 = v_u_5.model("Farmstead", nil, "Atomic")
		v_u_2.dress(v8, "Farmstead", v7, 0, 0, 0)
		return v8
	end,
	["Barn"] = function(_, p9, _) -- name: Barn
		-- upvalues: (copy) v_u_2, (copy) v_u_5
		local v10 = v_u_2.origin(p9)
		local v11 = v_u_5.model("Barn", nil, "Atomic")
		v_u_2.dress(v11, "Barn", v10, 0, 0, 0)
		return v11
	end,
	["Windmill"] = function(p12, p13, p14) -- name: Windmill
		-- upvalues: (copy) v_u_2, (copy) v_u_5, (copy) v_u_56
		local v15 = v_u_2.origin(p13)
		local v16 = v_u_5.model("Windmill", nil, "Atomic")
		v_u_2.dress(v16, "Windmill", v15, 0, 0, 0, nil, {
			["except"] = {
				["Sails"] = true
			},
			["decor"] = {
				["Ladders"] = true
			}
		})
		local v17 = v_u_2.dress(v16, "Windmill", v15, 0, 0, 0, nil, {
			["name"] = "Sails",
			["only"] = nil,
			["decor"] = nil,
			["only"] = {
				["Sails"] = true
			},
			["decor"] = {
				["Sails"] = true
			}
		})
		local v18 = v_u_2.socket("Windmill", "SailHub") or CFrame.new(0, 36.4, -6.4)
		v17:SetAttribute(v_u_56.HUB, v15 * v18)
		v17:AddTag(v_u_56.SAILS)
		local v19 = p12.plan.switches[p14.switch.index]
		local v20 = v_u_2.switch
		local v21 = CFrame.new(v19.x, v19.y, v19.z)
		local v22 = CFrame.Angles
		local v23 = v19.yaw
		v20(p12, v16, v21 * v22(0, math.rad(v23), 0), v19.index)
		return v16
	end,
	["fields"] = function(p24, p25) -- name: fields
		-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_4
		local v26 = p25.cfg.terrain
		local v27 = v26.furrow.every
		local v28 = v27 - v26.furrow.width - 0.4
		for v29, v30 in v26.fields do
			local v31 = v_u_5.model(("Wheat%*"):format(v29), p24, "Atomic")
			local v32 = 2 * v30.hx / v27
			local v33 = math.floor(v32)
			local v34 = 2 * v30.hz / 18
			local v35 = math.floor(v34)
			local v36 = math.max(1, v35)
			for v37 = 0, v33 - 1 do
				local v38 = -v30.hx + v37 * v27 + v26.furrow.width + v28 / 2 + 0.2
				for v39 = 0, v36 - 1 do
					local v40 = -v30.hz + v39 * (2 * v30.hz / v36)
					local v41 = v40 + 2 * v30.hz / v36
					local v42, v43 = v_u_3.toWorld(v30.x, v30.z, v30.yaw, v38, (v40 + v41) / 2)
					local v44 = v_u_4.at(p25.field, v42, v43)
					local v45 = v_u_5.part
					local v46 = CFrame.new(v42, v44 + 0.7, v43)
					local v47 = CFrame.Angles
					local v48 = v30.yaw
					local v49 = v46 * v47(0, math.rad(v48), 0)
					local v50 = v41 - v40 - 0.6
					v45(v31, "Wheat", v49, Vector3.new(v28, 1.6, v50), "wheat", {
						["decor"] = true,
						["shadow"] = true
					})
				end
			end
		end
		local v51 = v26.fields[1]
		local v52, v53 = v_u_3.toWorld(v51.x, v51.z, v51.yaw, 4, -4)
		local v54 = v_u_4.at(p25.field, v52, v53)
		local v55 = v_u_5.model("Scarecrow", p24, "Atomic")
		v_u_5.part(v55, "Pole", CFrame.new(v52, v54 + 2.95, v53), Vector3.new(0.5, 6.4, 0.5), "woodDark")
		v_u_5.part(v55, "Arms", CFrame.new(v52, v54 + 4.6, v53), Vector3.new(5, 0.5, 0.5), "woodDark")
		v_u_5.part(v55, "Coat", CFrame.new(v52, v54 + 3.9, v53), Vector3.new(2, 2.4, 0.8), "cloth")
		v_u_5.part(v55, "Head", CFrame.new(v52, v54 + 5.7, v53), Vector3.new(1.1, 1.1, 1.1), "thatch")
	end
}
return v_u_56