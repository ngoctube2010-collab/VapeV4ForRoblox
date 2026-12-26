local v_u_45 = {
	["axis"] = function(p1) -- name: axis
		local v2 = #p1
		if v2 < 2 then
			return 0, 0, 0
		end
		local v3 = 0
		local v4 = 0
		for _, v5 in p1 do
			v3 = v3 + v5[1]
			v4 = v4 + v5[2]
		end
		local v6 = v3 / v2
		local v7 = v4 / v2
		local v8 = 0
		local v9 = 0
		local v10 = 0
		for _, v11 in p1 do
			local v12 = v11[1] - v6
			local v13 = v11[2] - v7
			v8 = v8 + v12 * v12
			v9 = v9 + v13 * v13
			v10 = v10 + v12 * v13
		end
		local v14 = v10 * 2
		local v15 = v8 - v9
		local v16 = math.atan2(v14, v15) * 0.5
		local v17 = math.cos(v16)
		local v18 = math.sin(v16)
		local v19 = (1 / 0)
		local v20 = (-1 / 0)
		local v21 = (1 / 0)
		local v22 = (-1 / 0)
		for _, v23 in p1 do
			local v24 = v17 * v23[1] + v18 * v23[2]
			local v25 = -v18 * v23[1] + v17 * v23[2]
			v19 = math.min(v19, v24)
			v20 = math.max(v20, v24)
			v21 = math.min(v21, v25)
			v22 = math.max(v22, v25)
		end
		return v16, v20 - v19, v22 - v21
	end,
	["roll"] = function(p26, p27) -- name: roll
		-- upvalues: (copy) v_u_45
		local v28, v29, v30 = v_u_45.axis(p26)
		if v29 <= 0 or v29 < p27 * math.max(v30, 1e-6) then
			return 0, false
		else
			return v28 - 0.7853981633974483, true
		end
	end,
	["shape"] = function(p_u_31, p32, p33) -- name: shape
		local v34 = { 1, 2, 3 }
		table.sort(v34, function(p35, p36)
			-- upvalues: (copy) p_u_31
			if p_u_31[p35] == p_u_31[p36] then
				return p35 < p36
			else
				return p_u_31[p35] < p_u_31[p36]
			end
		end)
		local v37 = v34[1]
		local v38 = v34[2]
		local v39 = v34[3]
		local v40 = "solid"
		local v41 = p_u_31[v39]
		local v42 = p_u_31[v38]
		if p32 * math.max(v42, 1e-6) <= v41 then
			return "long", v37, v38, v39
		end
		local v43 = p_u_31[v38]
		local v44 = p_u_31[v37]
		return p33 * math.max(v44, 1e-6) <= v43 and "flat" or v40, v37, v38, v39
	end
}
return v_u_45