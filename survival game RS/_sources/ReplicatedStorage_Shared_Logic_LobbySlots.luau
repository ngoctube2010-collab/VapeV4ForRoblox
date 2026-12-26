local v_u_44 = {
	["pad"] = function(p1, p2) -- name: pad
		local v3 = (1 / 0)
		local v4 = 1
		for v5, v6 in p1 do
			if v6 >= v3 then
				continue
			end
			v4 = v5
			v3 = v6
		end
		p1[v4] = p2
		return v4
	end,
	["pads"] = function(p7) -- name: pads
		local v8 = {}
		for v9 = 1, p7 do
			v8[v9] = (-1 / 0)
		end
		return v8
	end,
	["tubes"] = function(p10) -- name: tubes
		local v11 = {}
		for v12 = 1, p10 do
			v11[v12] = {
				["holder"] = 0,
				["litAt"] = 0,
				["endsAt"] = (1 / 0)
			}
		end
		return v11
	end,
	["find"] = function(p13, p14) -- name: find
		for v15, v16 in p13 do
			if v16.holder ~= p14 then
				continue
			end
			return v15
		end
		return nil
	end,
	["light"] = function(p17, p18, p19) -- name: light
		-- upvalues: (copy) v_u_44
		local v20 = v_u_44.find(p17, p18)
		if v20 then
			p17[v20].endsAt = (1 / 0)
			return v20
		end
		local v21 = nil
		for v22, v23 in p17 do
			if v23.holder ~= 0 then
				continue
			end
			v21 = v22
		end
		if v21 == nil then
			local v24 = (1 / 0)
			for v25, v26 in p17 do
				if v26.litAt >= v24 then
					continue
				end
				v24 = v26.litAt
				v21 = v25
			end
		end
		local v27 = v21 or 1
		p17[v27] = {
			["holder"] = nil,
			["litAt"] = nil,
			["endsAt"] = (1 / 0),
			["holder"] = p18,
			["litAt"] = p19
		}
		return v27
	end,
	["release"] = function(p28, p29, p30, p31) -- name: release
		-- upvalues: (copy) v_u_44
		local v32 = v_u_44.find(p28, p29)
		if v32 then
			local v33 = p28[v32]
			local v34 = v33.endsAt
			local v35 = p30 + p31
			v33.endsAt = math.min(v34, v35)
		end
		return v32
	end,
	["expire"] = function(p36, p37) -- name: expire
		local v38 = {}
		for v39, v40 in p36 do
			if v40.holder == 0 or v40.endsAt > p37 then
				continue
			end
			p36[v39] = {
				["holder"] = 0,
				["litAt"] = 0,
				["endsAt"] = (1 / 0)
			}
			table.insert(v38, v39)
		end
		return v38
	end,
	["fallback"] = function(p41, p42) -- name: fallback
		local v43 = math.floor(p42)
		return math.abs(v43) % math.max(1, p41) + 1
	end
}
return v_u_44