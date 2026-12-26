local v_u_1 = {
	["VERSION"] = 2
}
local function v_u_7(p2) -- name: entryOf
	if type(p2) ~= "table" then
		return nil
	end
	local v3 = p2.record
	if type(v3) ~= "table" then
		return nil
	end
	local v4 = {}
	local v5 = p2.at
	v4.at = type(v5) ~= "number" and 0 or p2.at
	local v6 = p2.by
	v4.by = type(v6) ~= "number" and 0 or p2.by
	v4.record = p2.record
	return v4
end
function v_u_1.entries(p8) -- name: entries
	-- upvalues: (copy) v_u_7
	local v9 = {}
	if type(p8) ~= "table" then
		return v9
	end
	local v10 = p8.resets
	if type(v10) == "table" then
		for _, v11 in p8.resets do
			local v12 = v_u_7(v11)
			if not v12 then
				continue
			end
			table.insert(v9, v12)
		end
		return v9
	end
	local v13 = v_u_7(p8)
	if v13 then
		table.insert(v9, v13)
	end
	return v9
end
function v_u_1.merge(p14, p15, p16) -- name: merge
	-- upvalues: (copy) v_u_1
	local v17 = v_u_1.entries(p14)
	local v18 = v17[#v17]
	if v18 and (v18.at == p15.at and v18.by == p15.by) then
		v17[#v17] = p15
	else
		table.insert(v17, p15)
	end
	local v19 = math.floor(p16)
	local v20 = math.max(2, v19)
	while v20 < #v17 do
		table.remove(v17, 2)
	end
	return {
		["v"] = v_u_1.VERSION,
		["resets"] = v17
	}
end
return v_u_1