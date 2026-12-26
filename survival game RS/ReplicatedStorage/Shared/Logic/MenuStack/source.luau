local v_u_16 = {
	["new"] = function() -- name: new
		return {
			["order"] = {}
		}
	end,
	["top"] = function(p1) -- name: top
		return p1.order[#p1.order]
	end,
	["plan"] = function(p2) -- name: plan
		local v3 = p2.order
		local v4 = {}
		for v5 = 1, #v3 - 1 do
			v4[v3[v5]] = true
		end
		local v6 = v3[#v3]
		return {
			["top"] = v6,
			["hud"] = v6 == nil,
			["hidden"] = v4,
			["order"] = table.clone(v3)
		}
	end,
	["settle"] = function(p7, p8, p9) -- name: settle
		-- upvalues: (copy) v_u_16
		local v10 = {}
		for _, v11 in p9 do
			v10[v11] = true
		end
		local v12 = {}
		local v13 = {}
		for _, v14 in p7.order do
			if not v10[v14] or (p8[v14] ~= true or v12[v14]) then
				continue
			end
			v12[v14] = true
			table.insert(v13, v14)
		end
		for _, v15 in p9 do
			if p8[v15] ~= true or v12[v15] then
				continue
			end
			v12[v15] = true
			table.insert(v13, v15)
		end
		p7.order = v13
		return v_u_16.plan(p7)
	end
}
return v_u_16