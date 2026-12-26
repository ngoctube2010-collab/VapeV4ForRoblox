local v_u_41 = {
	["row"] = function(p1, p2) -- name: row
		return p1[p2] or p1.Mid
	end,
	["auraOn"] = function(p3) -- name: auraOn
		return p3 == "closed"
	end,
	["color"] = function(p4, p5) -- name: color
		local v6
		if type(p5) == "string" then
			v6 = p4[p5]
		else
			v6 = nil
		end
		return v6 or p4.standard
	end,
	["picker"] = function() -- name: picker
		return {
			["ids"] = nil,
			["ranks"] = nil,
			["count"] = 0,
			["n"] = 0,
			["ids"] = {},
			["ranks"] = {}
		}
	end,
	["reset"] = function(p7, p8) -- name: reset
		local v9 = p7.ids
		table.clear(v9)
		local v10 = p7.ranks
		table.clear(v10)
		p7.count = 0
		local v11 = math.floor(p8)
		p7.n = math.max(0, v11)
	end,
	["offer"] = function(p12, p13, p14) -- name: offer
		local v15 = p12.n
		local v16 = p12.count
		if v15 > 0 and p14 == p14 then
			local v17 = p12.ids
			local v18 = p12.ranks
			if v15 <= v16 then
				if v18[v16] <= p14 then
					return
				end
				v16 = v16 - 1
			end
			local v19 = v16
			while v16 >= 1 and p14 < v18[v16] do
				v17[v16 + 1] = v17[v16]
				v18[v16 + 1] = v18[v16]
				v16 = v16 - 1
			end
			v17[v16 + 1] = p13
			v18[v16 + 1] = p14
			p12.count = v19 + 1
		end
	end,
	["chosen"] = function(p20) -- name: chosen
		local v21 = {}
		for v22 = 1, p20.count do
			v21[p20.ids[v22]] = true
		end
		return v21
	end,
	["nearest"] = function(p23, p24, p25) -- name: nearest
		-- upvalues: (copy) v_u_41
		local v26 = v_u_41.picker()
		v_u_41.reset(v26, p24)
		for _, v27 in p23 do
			local v28 = not v27.chosen and 0 or p25
			if v27.distance > v27.within + v28 then
				continue
			end
			v_u_41.offer(v26, v27.id, v27.distance - v28)
		end
		return v_u_41.chosen(v26)
	end,
	["usable"] = function(p29, p30, p31, p32) -- name: usable
		return p29 <= p30 + (not p31 and 0 or p32)
	end,
	["target"] = function(p33, p34) -- name: target
		local v35 = 1
		for v36 = 2, #p33 do
			if p34 < p33[v36] then
				break
			end
			v35 = v36
		end
		return v35
	end,
	["outlineColor"] = function(p37, p38, p39) -- name: outlineColor
		local v40
		if type(p37) == "string" then
			v40 = p38[p37]
		else
			v40 = nil
		end
		return v40 or p39
	end
}
return v_u_41