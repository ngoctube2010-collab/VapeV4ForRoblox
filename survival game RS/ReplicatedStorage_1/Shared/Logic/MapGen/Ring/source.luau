local v_u_1 = require("./Geo")
require("./Types")
return {
	["around"] = function(p2, p3, p4, p5, p6, p7) -- name: around
		-- upvalues: (copy) v_u_1
		local v8 = table.create(p6)
		for v9 = 1, p6 do
			local v10 = math.rad(p7) + (v9 - 1) / p6 * 3.141592653589793 * 2
			local v11 = p2 + math.cos(v10) * p5
			local v12 = p4 + math.sin(v10) * p5
			local v13 = {
				["index"] = v9,
				["x"] = v11,
				["y"] = p3,
				["z"] = v12,
				["yaw"] = v_u_1.yawToward(v11, v12, p2, p4)
			}
			table.insert(v8, v13)
		end
		return v8
	end,
	["spacing"] = function(p14, p15) -- name: spacing
		local v16 = p14 * 2
		local v17 = 3.141592653589793 / p15
		return v16 * math.sin(v17)
	end
}