return {
	["new"] = function(p1) -- name: new
		return {
			["items"] = {},
			["max"] = math.max(1, p1)
		}
	end,
	["size"] = function(p2) -- name: size
		return #p2.items
	end,
	["push"] = function(p3, p4, p5) -- name: push
		if p4.number then
			for v6 = #p3.items, 1, -1 do
				if not p3.items[v6].number then
					continue
				end
				table.remove(p3.items, v6)
			end
			local v7 = p3.items
			table.insert(v7, 1, p4)
			return "interrupt"
		end
		if p5 and (not p5.number and p5.text == p4.text) then
			return "dropped"
		end
		local v8 = p3.items[#p3.items]
		if v8 and (not v8.number and v8.text == p4.text) then
			return "dropped"
		end
		local v9 = p3.items
		table.insert(v9, p4)
		local v10 = 0
		for _, v11 in p3.items do
			if v11.number then
				continue
			end
			v10 = v10 + 1
		end
		if p3.max < v10 then
			for v12, v13 in p3.items do
				if v13.number then
					continue
				end
				table.remove(p3.items, v12)
			end
		end
		return "queued"
	end,
	["pop"] = function(p14) -- name: pop
		return table.remove(p14.items, 1)
	end,
	["clear"] = function(p15) -- name: clear
		local v16 = p15.items
		table.clear(v16)
	end
}