local v_u_22 = {
	["held"] = function(p1, p2, p3) -- name: held
		local v4 = {}
		for _, v5 in p1 do
			if not p2(v5) or p3(v5) <= 0 then
				continue
			end
			table.insert(v4, v5)
		end
		return v4
	end,
	["choices"] = function(p6, p7) -- name: choices
		local v8 = {}
		for _, v9 in p6 do
			if not p7(v9) then
				continue
			end
			table.insert(v8, v9)
		end
		return v8
	end,
	["pick"] = function(p10, p11, p12, p13) -- name: pick
		-- upvalues: (copy) v_u_22
		if p13 and (p11(p13) and p12(p13) > 0) then
			return p13
		else
			return v_u_22.held(p10, p11, p12)[1]
		end
	end,
	["step"] = function(p14, p15, p16, p17) -- name: step
		-- upvalues: (copy) v_u_22
		local v18 = v_u_22.held(p14, p15, p16)
		if #v18 == 0 then
			return nil
		end
		local v19
		if p17 then
			v19 = table.find(v18, p17)
		else
			v19 = nil
		end
		if v19 ~= nil then
			return v18[v19 % #v18 + 1]
		end
		local v20
		if p17 then
			v20 = table.find(p14, p17)
		else
			v20 = nil
		end
		if v20 then
			for _, v21 in v18 do
				if v20 >= table.find(p14, v21) then
					continue
				end
				return v21
			end
		end
		return v18[1]
	end
}
return table.freeze(v_u_22)