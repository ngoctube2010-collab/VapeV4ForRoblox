local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Kit)
local v_u_3 = require(v1.Shared.Logic.WardGeometry)
return {
	["build"] = function(p4, p5, p6, p7, p8) -- name: build
		-- upvalues: (copy) v_u_2, (copy) v_u_3
		local v9 = v_u_2.model("Ward", p4)
		local v10 = p8 or 0.12
		for v11, v12 in v_u_3.rects() do
			local v13 = (v12.x + v12.w / 2 - 0.5) * p6
			local v14 = (0.5 - (v12.y + v12.h / 2)) * p6
			local v15 = v_u_2.part
			local v16 = v_u_3.strokes[v11].name
			local v17 = p5 * CFrame.new(v13, v14, -v10 / 2)
			local v18 = v12.w * p6
			local v19 = v12.h * p6
			v15(v9, v16, v17, Vector3.new(v18, v19, v10), p7, {
				["decor"] = true,
				["shadow"] = false
			})
		end
		return v9
	end
}