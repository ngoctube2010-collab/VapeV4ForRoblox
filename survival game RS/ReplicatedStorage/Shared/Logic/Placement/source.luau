local v_u_40 = {
	["above"] = function(p1, p2) -- name: above
		if p1.alive == p2.alive then
			if not p1.alive then
				local v3 = p1.diedAt or (-1 / 0)
				local v4 = p2.diedAt or (-1 / 0)
				if v3 ~= v4 then
					return v4 < v3
				end
			end
			if p1.damage == p2.damage then
				return p1.ref < p2.ref
			else
				return p1.damage > p2.damage
			end
		else
			return p1.alive
		end
	end,
	["standings"] = function(p5) -- name: standings
		-- upvalues: (copy) v_u_40
		local v6 = table.clone(p5)
		table.sort(v6, v_u_40.above)
		return v6
	end,
	["places"] = function(p7) -- name: places
		-- upvalues: (copy) v_u_40
		local v8 = {}
		for v9, v10 in v_u_40.standings(p7) do
			v8[v10.ref] = v9
		end
		return v8
	end,
	["batch"] = function(p11, p12) -- name: batch
		-- upvalues: (copy) v_u_40
		local v13 = {}
		for v14, v15 in v_u_40.standings(p11) do
			local v16 = {
				["ref"] = v15.ref,
				["place"] = math.max(p12, 0) + v14
			}
			table.insert(v13, v16)
		end
		return v13
	end,
	["victor"] = function(p17) -- name: victor
		-- upvalues: (copy) v_u_40
		local v18 = 0
		local v19 = nil
		for _, v20 in p17 do
			if not v20.alive then
				continue
			end
			v18 = v18 + 1
			v19 = v20
		end
		if v18 == 1 then
			return v19.ref
		elseif v18 > 1 or #p17 <= 1 then
			return nil
		else
			return v_u_40.standings(p17)[1].ref
		end
	end,
	["lead"] = function(p21) -- name: lead
		-- upvalues: (copy) v_u_40
		if #p21 == 0 then
			return nil
		else
			return v_u_40.standings(p21)[1].ref
		end
	end,
	["teamEntries"] = function(p22) -- name: teamEntries
		local v23 = 0
		for _, v24 in p22 do
			local v25 = v24.team
			if not v25 or v23 >= v25 then
				continue
			end
			v23 = v25
		end
		local v26 = {}
		local v27 = {}
		local v28 = {}
		for _, v29 in p22 do
			local v30 = v29.team
			if not v30 or v30 < 1 then
				v30 = v23 + 1
				v23 = v30
			end
			v26[v29.ref] = v30
			local v31 = v27[v30]
			if v31 == nil then
				v31 = {
					["ref"] = nil,
					["alive"] = false,
					["diedAt"] = nil,
					["damage"] = 0,
					["team"] = nil,
					["ref"] = v30,
					["team"] = v30
				}
				v27[v30] = v31
				table.insert(v28, v31)
			end
			v31.damage = v31.damage + v29.damage
			if v29.alive then
				v31.alive = true
				v31.diedAt = nil
			else
				if v31.alive then
					continue
				end
				local v32 = v29.diedAt
				if not v32 or v31.diedAt ~= nil and v31.diedAt >= v32 then
					continue
				end
				v31.diedAt = v32
			end
		end
		return v28, v26
	end,
	["ordinal"] = function(p33) -- name: ordinal
		local v34 = math.floor(p33)
		local v35 = math.max(0, v34)
		local v36 = v35 % 100
		local v37 = "TH"
		if v36 < 11 or v36 > 13 then
			local v38 = v35 % 10
			v37 = v38 == 1 and "ST" or (v38 == 2 and "ND" or (v38 == 3 and "RD" or v37))
		end
		return ("%*%*"):format(v35, v37)
	end,
	["ordinalLower"] = function(p39) -- name: ordinalLower
		-- upvalues: (copy) v_u_40
		return string.lower(v_u_40.ordinal(p39))
	end
}
return v_u_40