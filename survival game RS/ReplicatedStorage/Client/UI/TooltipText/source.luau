local v_u_29 = {
	["trim"] = function(p1, p2, p3) -- name: trim
		if #p1 <= p3 then
			return p1
		end
		local v4 = 1
		local v5 = {}
		while true do
			local v6 = string.find(p1, p2, v4, true)
			if v6 == nil then
				break
			end
			local v7 = v6 - 1
			local v8 = string.sub(p1, v4, v7)
			table.insert(v5, v8)
			v4 = v6 + #p2
		end
		local v9 = string.sub(p1, v4)
		table.insert(v5, v9)
		local v10 = v5[1]
		for v11 = 2, #v5 do
			local v12 = v10 .. p2 .. v5[v11]
			if p3 < #v12 then
				break
			end
			v10 = v12
		end
		return v10
	end,
	["compose"] = function(p13, p14) -- name: compose
		-- upvalues: (copy) v_u_29
		local v15
		if p13.count and p13.count > 1 then
			v15 = ("%* \195\151%*"):format(p13.name, p13.count)
		else
			v15 = p13.name
		end
		local v16 = p13.drop
		local v17 = {}
		local v18 = { v15 }
		for _, v19 in p13.stats or {} do
			if v16 then
				local v20 = #v16
				if string.sub(v19, 1, v20) == v16 then
					continue
				end
			end
			if #v17 >= p14.stats then
				continue
			end
			table.insert(v17, v19)
		end
		if #v17 > 0 then
			local v21 = table.concat
			local v22 = p14.sep
			table.insert(v18, v21(v17, v22))
		elseif p13.about and p13.about ~= "" then
			local v23 = p13.about
			table.insert(v18, v23)
		end
		local v24 = p13.sources
		if p13.found and (v24 and v24[1]) then
			local v25 = v_u_29.trim
			local v26 = v24[1]
			local v27 = p14.sep
			local v28 = p14.sourceChars
			table.insert(v18, v25(v26, v27, v28))
		end
		return table.concat(v18, "\n")
	end
}
return v_u_29