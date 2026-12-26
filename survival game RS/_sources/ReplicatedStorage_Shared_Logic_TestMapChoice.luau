local v_u_1 = {
	["RANDOM"] = "random",
	["MIN_PREFIX"] = 3
}
local v_u_2 = {
	["random"] = true,
	["any"] = true
}
function v_u_1.parse(p3, p4) -- name: parse
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	if type(p3) == "string" then
		local v5 = string.lower((string.gsub(p3, "%s+", "")))
		if v5 == "" then
			return nil
		elseif v_u_2[v5] then
			return v_u_1.RANDOM
		else
			for _, v6 in p4 do
				if v5 ~= string.lower(v6.id) then
					local v7 = v6.name
					if v5 ~= string.lower((string.gsub(v7, "%s+", ""))) then
						continue
					end
				end
				return v6.id
			end
			if #v5 < v_u_1.MIN_PREFIX then
				return nil
			else
				local v8 = nil
				for _, v9 in p4 do
					local v10 = string.lower(v9.id)
					local v11 = v9.name
					local v12 = string.lower((string.gsub(v11, "%s+", "")))
					local v13 = #v5
					if string.sub(v10, 1, v13) ~= v5 then
						local v14 = #v5
						if string.sub(v12, 1, v14) ~= v5 then
							continue
						end
					end
					if v8 ~= nil and v8.id ~= v9.id then
						return nil
					end
					v8 = v9
				end
				if v8 then
					return v8.id
				else
					return nil
				end
			end
		end
	else
		return nil
	end
end
function v_u_1.decode(p15, p16) -- name: decode
	-- upvalues: (copy) v_u_1
	if type(p15) ~= "table" then
		return nil
	end
	local v17 = p15.id
	if type(v17) ~= "string" then
		return nil
	end
	if v17 == v_u_1.RANDOM then
		v20 = p15.by
		v21 = p15.at
		v22 = {
			["id"] = v17
		}
		if type(v20) ~= "number" then
			v20 = nil
		end
		v22.by = v20
		if type(v21) ~= "number" then
			v21 = nil
		end
		v22.at = v21
		return v22
	end
	for _, v19 in p16 do
		if v19.id ~= v17 then
			continue
		end
	end
	local v19 = nil
	if v19 == nil then
		return nil
	end
	local v20 = p15.by
	local v21 = p15.at
	local v22 = {
		["id"] = v17
	}
	if type(v20) ~= "number" then
		v20 = nil
	end
	v22.by = v20
	if type(v21) ~= "number" then
		v21 = nil
	end
	v22.at = v21
	return v22
end
function v_u_1.encode(p23, p24, p25) -- name: encode
	return {
		["id"] = p23,
		["by"] = p24,
		["at"] = p25
	}
end
function v_u_1.label(p26, p27) -- name: label
	-- upvalues: (copy) v_u_1
	if p26 == v_u_1.RANDOM then
		return "RANDOM"
	else
		for _, v29 in p27 do
			if v29.id ~= p26 then
				continue
			end
		end
		local v29 = nil
		if v29 then
			return v29.name
		else
			return string.upper(p26)
		end
	end
end
function v_u_1.words(p30) -- name: words
	-- upvalues: (copy) v_u_1
	local v31 = {}
	for _, v32 in p30 do
		local v33 = string.match(v32.name, "^%S+") or v32.name
		if v_u_1.parse(v33, p30) ~= v32.id then
			local v34 = v32.name
			v33 = string.lower((string.gsub(v34, "%s+", "")))
		end
		local v35 = string.upper
		table.insert(v31, v35(v33))
	end
	return v31
end
return v_u_1