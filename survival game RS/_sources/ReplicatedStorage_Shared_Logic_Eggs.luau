local v_u_35 = {
	["PREFIX"] = "egg:",
	["seal"] = function(p1) -- name: seal
		-- upvalues: (copy) v_u_35
		return v_u_35.PREFIX .. p1
	end,
	["of"] = function(p2) -- name: of
		if type(p2) == "string" then
			return string.match(p2, "^egg:([%w_%-]+)$")
		else
			return nil
		end
	end,
	["payload"] = function(p3, p4, p5) -- name: payload
		if type(p3) == "string" and type(p4) == "string" then
			if #p3 < 1 or (#p3 > p5.padMax or string.match(p3, "^[%w:_%-]+$") == nil) then
				return nil, nil
			elseif #p4 == p5.digits and string.match(p4, "^%d+$") ~= nil then
				return p3, p4
			else
				return nil, nil
			end
		else
			return nil, nil
		end
	end,
	["step"] = function(p6, p7) -- name: step
		local v8
		if type(p7) == "string" then
			v8 = table.find(p6, p7) ~= nil
		else
			v8 = false
		end
		return v8
	end,
	["seconds"] = function(p9, p10) -- name: seconds
		if p9 == nil or (p9 ~= p9 or p10 ~= p10) then
			return 0
		end
		local v11 = p10 - p9
		local v12 = math.floor(v11)
		return math.max(0, v12)
	end,
	["kind"] = function(p13, p14) -- name: kind
		local v15
		if type(p13) == "table" then
			v15 = p13.kind
		else
			v15 = nil
		end
		if type(v15) == "string" and v15 ~= "" then
			return v15
		else
			return p14
		end
	end,
	["credit"] = function(p16) -- name: credit
		local v17
		if type(p16) == "number" and p16 == p16 then
			v17 = p16 > 0
		else
			v17 = false
		end
		return v17
	end,
	["sequence"] = function(p18, p19, p20) -- name: sequence
		local v21 = p18[p19 + 1]
		if v21 == nil or p20 ~= v21 then
			return "wrong", 0
		elseif p19 + 1 >= #p18 then
			return "solved", p19 + 1
		else
			return "right", p19 + 1
		end
	end,
	["sections"] = function(p22) -- name: sections
		local v23 = {}
		if type(p22) == "table" then
			local v24 = p22.ids
			if type(v24) == "table" then
				for _, v25 in p22.ids do
					local v26
					if type(v25) == "string" then
						v26 = p22[v25]
					else
						v26 = nil
					end
					if type(v26) ~= "table" then
						continue
					end
					table.insert(v23, {
						["id"] = v25,
						["section"] = v26
					})
				end
				return v23
			end
		end
		return v23
	end,
	["padOf"] = function(p27, p28) -- name: padOf
		-- upvalues: (copy) v_u_35
		if type(p28) ~= "string" then
			return nil, nil
		end
		for _, v29 in v_u_35.sections(p27) do
			if v29.section.pad ~= p28 then
				continue
			end
			return v29.id, v29.section
		end
		return nil, nil
	end,
	["union"] = function(p30) -- name: union
		local v31 = {}
		local v32 = {}
		for _, v33 in p30 do
			for _, v34 in v33 do
				if v31[v34] then
					continue
				end
				v31[v34] = true
				table.insert(v32, v34)
			end
		end
		return v32
	end
}
return v_u_35