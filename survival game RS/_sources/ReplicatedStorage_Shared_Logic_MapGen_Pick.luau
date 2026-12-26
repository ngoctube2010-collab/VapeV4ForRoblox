local v_u_1 = require("../Hash")
local v_u_2 = require("../Rng")
return {
	["unit"] = function(p3) -- name: unit
		-- upvalues: (copy) v_u_2, (copy) v_u_1
		return v_u_2.new(v_u_1.fork(v_u_1.root(p3, 1), "map")):next()
	end,
	["pick"] = function(p4, p5, p6, p7, p8, p9, p10) -- name: pick
		local v11 = #p4 > 0
		assert(v11, "MapGen.Pick: no maps")
		local v13
		if p8 == nil or p8 == "" then
			v13 = nil
		else
			for _, v13 in p4 do
				if v13.id ~= p8 then
					continue
				end
			end
			v13 = nil
		end
		local v14 = v13 or p4[1]
		local v16
		if p7 == nil or p7 == "" then
			v16 = nil
		else
			for _, v16 in p4 do
				if v16.id ~= p7 then
					continue
				end
			end
			v16 = nil
		end
		if v16 then
			return v16, "dev", false
		end
		local v17
		if p7 == nil then
			v17 = false
		else
			v17 = p7 ~= ""
		end
		if p6 then
			return v14, "default", v17
		end
		local v18 = 0
		for _, v19 in p4 do
			if not v19.live then
				continue
			end
			local v20 = v19.boost
			local v21
			if v20 and (p9 and p9 < v20.untilAt) then
				v21 = v20.weight
			else
				v21 = v19.rookieWeight
				if p10 ~= true or v21 == nil then
					v21 = v19.weight
				end
			end
			if v21 <= 0 then
				continue
			end
			local v22 = v19.boost
			local v23
			if v22 and (p9 and p9 < v22.untilAt) then
				v23 = v22.weight
			else
				v23 = v19.rookieWeight
				if p10 ~= true or v23 == nil then
					v23 = v19.weight
				end
			end
			v18 = v18 + v23
		end
		if v18 <= 0 then
			return v14, "fallback", v17
		end
		local v24 = math.clamp(p5, 0, 1) * v18
		local v25 = nil
		for _, v26 in p4 do
			if not v26.live then
				continue
			end
			local v27 = v26.boost
			local v28
			if v27 and (p9 and p9 < v27.untilAt) then
				v28 = v27.weight
			else
				v28 = v26.rookieWeight
				if p10 ~= true or v28 == nil then
					v28 = v26.weight
				end
			end
			if v28 <= 0 then
				continue
			end
			local v29 = v26.boost
			local v30
			if v29 and (p9 and p9 < v29.untilAt) then
				v30 = v29.weight
			else
				v30 = v26.rookieWeight
				if p10 ~= true or v30 == nil then
					v30 = v26.weight
				end
			end
			v24 = v24 - v30
			if v24 < 0 then
				return v26, "weight", v17
			end
			v25 = v26
		end
		return v25 or v14, "weight", v17
	end
}