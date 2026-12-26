local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Logic.MapGen.Geo)
local v_u_4 = require(v1.Shared.Logic.MapGen.Height)
local v_u_5 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Plan)
require(v1.Shared.Logic.MapGen.Types)
return {
	["StiltHut"] = function(_, p6, _) -- name: StiltHut
		-- upvalues: (copy) v_u_2, (copy) v_u_5
		local v7 = v_u_2.origin(p6)
		local v8 = v_u_5.model("StiltHut", nil, "Atomic")
		v_u_2.dress(v8, "StiltHut", v7, 0, 0, 0)
		return v8
	end,
	["SunkenCart"] = function(_, p9, p10) -- name: SunkenCart
		-- upvalues: (copy) v_u_2, (copy) v_u_5
		local v11 = v_u_2.origin(p9)
		local v12 = v_u_5.model("SunkenCart", nil, "Atomic")
		local v13 = p10.dims.cart
		v_u_2.dress(v12, "WreckedCart", v11, v13[1], 0, v13[2], v13[3])
		return v12
	end,
	["boardwalk"] = function(p14, p15) -- name: boardwalk
		-- upvalues: (copy) v_u_5, (copy) v_u_3, (copy) v_u_4
		local v16 = p15.cfg.boardwalk
		local v17 = v_u_5.model("Boardwalk", p14, "Atomic")
		local v18 = p15.landmarks.stilthut
		local v19 = v_u_3.length(v16.xs, v16.zs)
		local v20 = v19 / 5
		local v21 = math.ceil(v20)
		local v22 = nil
		for _, v23 in p15.cfg.landmarks do
			if v23.id ~= "stilthut" then
				continue
			end
			v22 = v23
		end
		local v24
		if v18 and v22 then
			v24 = v18.y + v22.dims.floor
		else
			v24 = v16.y
		end
		for v25 = 0, v21 - 1 do
			local v26 = v25 * 5
			local v27 = (v25 + 1) * 5
			local v28 = math.min(v19, v27)
			local v29, v30 = v_u_3.along(v16.xs, v16.zs, v26)
			local v31, v32 = v_u_3.along(v16.xs, v16.zs, v28)
			local v33 = v26 / v19
			local v34 = v28 / v19
			local v35 = v16.y
			local v36 = v24 - v16.y
			local v37 = (v33 - 0.82) / 0.18
			local v38 = v35 + v36 * math.clamp(v37, 0, 1) - 0.2
			local v39 = Vector3.new(v29, v38, v30)
			local v40 = v16.y
			local v41 = v24 - v16.y
			local v42 = (v34 - 0.82) / 0.18
			local v43 = v40 + v41 * math.clamp(v42, 0, 1) - 0.2
			local v44 = Vector3.new(v31, v43, v32)
			local v45 = CFrame.lookAt((v39 + v44) / 2, v44) * CFrame.new(0, v25 % 2 == 1 and 0.1 or 0, 0)
			local v46 = CFrame.Angles
			local v47 = (v25 % 3 - 1) * 1.5
			local v48 = v45 * v46(0, 0, (math.rad(v47)))
			local v49 = v_u_5.part
			local v50 = v16.width
			local v51 = (v44 - v39).Magnitude + 0.15
			v49(v17, "Planks", v48, Vector3.new(v50, 0.4, v51), v25 % 2 == 0 and "woodGrey" or "wood")
			if v25 % 2 ~= 0 then
				continue
			end
			for _, v52 in { -1, 1 } do
				local v53 = v52 * (v16.width / 2 - 0.3)
				local v54 = -(v44 - v39).Magnitude / 2 + 0.3
				local v55 = v48 * Vector3.new(v53, 0, v54)
				local v56 = v_u_4.at(p15.field, v55.X, v55.Z)
				local v57 = v55.Y - 0.2
				local v58 = v_u_5.part
				local v59 = CFrame.new(v55.X, (v56 - 1.5 + v57) / 2, v55.Z)
				local v60 = v57 - v56 + 1.5
				v58(v17, "Post", v59, Vector3.new(0.5, v60, 0.5), "woodGrey", {
					["shadow"] = false
				})
			end
		end
	end
}