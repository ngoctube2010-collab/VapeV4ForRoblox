local v_u_1 = require("./Projectile")
local v_u_44 = {
	["zero"] = function(p2, p3, p4, p5, p6, p7, p8) -- name: zero
		-- upvalues: (copy) v_u_1
		if p4 == nil then
			return p3
		end
		local v9 = p4.x - p2.x
		local v10 = p4.y - p2.y
		local v11 = p4.z - p2.z
		local v12
		if v9 == v9 and v9 > (-1 / 0) then
			v12 = v9 < (1 / 0)
		else
			v12 = false
		end
		if v12 then
			local v13
			if v10 == v10 and v10 > (-1 / 0) then
				v13 = v10 < (1 / 0)
			else
				v13 = false
			end
			if v13 then
				local v14
				if v11 == v11 and v11 > (-1 / 0) then
					v14 = v11 < (1 / 0)
				else
					v14 = false
				end
				if v14 then
					local v15 = v9 * v9 + v10 * v10 + v11 * v11
					local v16 = math.sqrt(v15)
					if v16 < p8 or p7 < v16 then
						return p3
					end
					local v17 = v9 * v9 + v11 * v11
					local v18 = math.sqrt(v17)
					if v18 < 1e-6 or p5 <= 0 then
						return p3
					end
					local v19 = v_u_1.pitchFor(v18, v10, p5, p6)
					if v19 ~= nil then
						local v20
						if v19 == v19 and v19 > (-1 / 0) then
							v20 = v19 < (1 / 0)
						else
							v20 = false
						end
						if v20 then
							local v21 = math.cos(v19)
							local v22 = math.sin(v19)
							return {
								["x"] = v21 * v9 / v18,
								["y"] = v22,
								["z"] = v21 * v11 / v18
							}
						end
					end
					return p3
				end
			end
		end
		return p3
	end,
	["sight"] = function(p23, p24, p25, p26) -- name: sight
		-- upvalues: (copy) v_u_44
		if p26 > 0 then
			local v27
			if p26 == p26 and p26 > (-1 / 0) then
				v27 = p26 < (1 / 0)
			else
				v27 = false
			end
			if v27 then
				local v28 = {
					["x"] = p23.x * p26,
					["y"] = p23.y * p26,
					["z"] = p23.z * p26
				}
				return v_u_44.zero({
					["x"] = 0,
					["y"] = 0,
					["z"] = 0
				}, p23, v28, p24, p25, p26 + 1, 0)
			end
		end
		return p23
	end,
	["drawLook"] = function(p29, p30) -- name: drawLook
		if p29 == p29 and p30 > 0 then
			local v31
			if p30 == p30 and p30 > (-1 / 0) then
				v31 = p30 < (1 / 0)
			else
				v31 = false
			end
			if v31 then
				local v32 = math.clamp(p29, 0, 1)
				return (p30 - 1) * v32 * v32 * (3 - v32 * 2) + 1
			end
		end
		return 1
	end,
	["arcAt"] = function(p33, p34, p35, p36, p37) -- name: arcAt
		-- upvalues: (copy) v_u_1
		local v38 = (p35.x - p33.x) ^ 2 + (p35.z - p33.z) ^ 2
		local v39 = math.sqrt(v38)
		local v40 = v_u_1.timeTo(v39, p34.x, p34.y, p34.z, p36)
		if v40 == (1 / 0) then
			return nil
		end
		local v41, v42, v43 = v_u_1.position(p33.x, p33.y, p33.z, p34.x, p34.y, p34.z, p36, p37, v40)
		return {
			["x"] = v41,
			["y"] = v42,
			["z"] = v43
		}
	end
}
return table.freeze(v_u_44)