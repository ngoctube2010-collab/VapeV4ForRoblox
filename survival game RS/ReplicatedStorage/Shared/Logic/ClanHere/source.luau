local v_u_1 = require("./ClanChat")
local v_u_55 = {
	["key"] = function(p2, p3) -- name: key
		return ("%*:%*"):format(p2, p3)
	end,
	["entry"] = function(p4, p5) -- name: entry
		-- upvalues: (copy) v_u_1
		local v6 = v_u_1.stored(p5)
		return {
			["u"] = p4,
			["g"] = v6,
			["c"] = #v6 < #p5 and true or nil
		}
	end,
	["bounds"] = function(p7) -- name: bounds
		return ("%*:"):format(p7), ("%*;"):format(p7)
	end,
	["read"] = function(p8, p9) -- name: read
		-- upvalues: (copy) v_u_55, (copy) v_u_1
		local v10 = ("%*:"):format(p9)
		local v11 = {}
		local v12 = {}
		for _, v13 in p8 do
			local v14 = v13.value
			local v15 = v13.key
			if type(v15) ~= "string" then
				continue
			end
			local v16 = v13.key
			local v17 = #v10
			if string.sub(v16, 1, v17) ~= v10 or type(v14) ~= "table" then
				continue
			end
			local v18 = v14.u
			if type(v18) ~= "number" or (v14.u <= 0 or v13.key ~= v_u_55.key(p9, v14.u)) then
				continue
			end
			local v19 = v_u_1.groups(v14.g)
			if not v19 or #v19 <= 0 then
				continue
			end
			v11[v14.u] = v19
			if v14.c ~= true then
				continue
			end
			v12[v14.u] = true
		end
		return v11, v12
	end,
	["ledger"] = function() -- name: ledger
		return {}
	end,
	["put"] = function(p20, p21, p22, p23) -- name: put
		local v24 = p20[p21]
		if v24 == nil then
			v24 = {}
			p20[p21] = v24
		end
		local v25 = v24[p22]
		v24[p22] = p23
		if v25 == nil or v25 == p23 then
			return nil
		else
			return v25
		end
	end,
	["kept"] = function(p26, p27, p28, p29) -- name: kept
		local v30 = p26[p27]
		local v31
		if v30 == nil then
			v31 = false
		else
			v31 = v30[p28] == p29
		end
		return v31
	end,
	["drop"] = function(p32, p33, p34) -- name: drop
		local v35 = p32[p33]
		if v35 == nil then
			return nil
		end
		local v36 = v35[p34]
		v35[p34] = nil
		if next(v35) == nil then
			p32[p33] = nil
		end
		return v36
	end,
	["leave"] = function(p37, p38) -- name: leave
		local v39 = {}
		local v40 = p37[p38]
		p37[p38] = nil
		if v40 then
			for v41, v42 in v40 do
				table.insert(v39, {
					["map"] = v41,
					["key"] = v42
				})
			end
			table.sort(v39, function(p43, p44)
				return p43.map < p44.map
			end)
		end
		return v39
	end,
	["keys"] = function(p45, p46) -- name: keys
		local v47 = p45[p46]
		return not v47 and {} or table.clone(v47)
	end,
	["players"] = function(p48) -- name: players
		local v49 = {}
		for v50 in p48 do
			table.insert(v49, v50)
		end
		table.sort(v49)
		return v49
	end,
	["forget"] = function(p51, p52) -- name: forget
		p51[p52] = nil
		for _, v53 in p51 do
			local v54 = table.find(v53.ids, p52)
			while v54 do
				table.remove(v53.ids, v54)
				v54 = table.find(v53.ids, p52)
			end
		end
	end
}
return table.freeze(v_u_55)