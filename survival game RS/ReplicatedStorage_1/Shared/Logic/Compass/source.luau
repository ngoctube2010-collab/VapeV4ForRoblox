require("../Types/Match")
local v_u_91 = {
	["nearest"] = function(p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) -- name: nearest
		local v11 = (1 / 0)
		local v12 = nil
		for v13 = 1, p10 do
			if p5[v13] == p3 or (p9[v13] or p4 ~= 0 and p8[v13] == p4) then
				continue
			end
			local v14 = p6[v13] - p1
			local v15 = p7[v13] - p2
			local v16 = v14 * v14 + v15 * v15
			if v16 >= v11 then
				continue
			end
			v12 = v13
			v11 = v16
		end
		if v12 == nil then
			return nil, (1 / 0)
		else
			return v12, math.sqrt(v11)
		end
	end,
	["heading"] = function(p17, p18) -- name: heading
		if p17 * p17 + p18 * p18 < 1e-6 then
			return nil
		end
		local v19 = -p18
		local v20 = math.atan2(p17, v19)
		return math.deg(v20) % 360
	end,
	["bearing"] = function(p21, p22, p23, p24) -- name: bearing
		local v25 = p23 - p21
		local v26 = p24 - p22
		if v25 * v25 + v26 * v26 < 1e-6 then
			return nil
		end
		local v27 = -v26
		local v28 = math.atan2(v25, v27)
		return math.deg(v28) % 360
	end,
	["needle"] = function(p29, p30) -- name: needle
		return (p29 - p30 + 180) % 360 - 180
	end,
	["follow"] = function(p31, p32, p33, p34) -- name: follow
		local v35 = (p32 - p31 + 180) % 360 - 180
		local v36 = -p33 * math.max(p34, 0)
		return p31 + v35 * (1 - math.exp(v36))
	end,
	["distance"] = function(p37, p38, p39, p40) -- name: distance
		local v41 = p39 - p37
		local v42 = p40 - p38
		local v43 = v41 * v41 + v42 * v42
		return math.sqrt(v43)
	end,
	["metres"] = function(p44, p45) -- name: metres
		local v46 = p44 * p45 + 0.5
		return math.floor(v46)
	end,
	["label"] = function(p47, p48) -- name: label
		-- upvalues: (copy) v_u_91
		return ("%*M"):format((v_u_91.metres(p47, p48)))
	end,
	["target"] = function(p49, p50, p51, p52, p53, p54) -- name: target
		-- upvalues: (copy) v_u_91
		if p49 == nil or (p50 == nil or (p51 == nil or (p52 == nil or p53 == nil))) then
			return {}
		end
		local v55 = {
			["id"] = p49
		}
		local v56 = (v_u_91.bearing(p50, p51, p52, p53) or 0) + 0.5
		v55.b = math.floor(v56) % 360
		v55.m = p54 and true or nil
		return v55
	end,
	["same"] = function(p57, p58) -- name: same
		if p57 == nil or p58 == nil then
			return p57 == p58
		end
		local v59
		if p57.id == p58.id and p57.b == p58.b then
			v59 = p57.m == true == (p58.m == true)
		else
			v59 = false
		end
		return v59
	end,
	["read"] = function(p60) -- name: read
		if type(p60) == "table" then
			local v61 = p60.id
			local v62 = p60.b
			if v61 == nil and v62 == nil then
				return {}
			elseif type(v61) == "number" and type(v62) == "number" then
				return v61 == v61 and (v62 == v62 and (v62 ~= (1 / 0) and v62 ~= (-1 / 0))) and {
					["id"] = v61,
					["b"] = v62 % 360,
					["m"] = p60.m == true and true or nil
				} or nil
			else
				return nil
			end
		else
			return nil
		end
	end,
	["mate"] = function(p63, p64, p65, p66, p67) -- name: mate
		if p63 == nil then
			return {}
		end
		local v68
		if p64 > 0 then
			local v69 = p64 + 0.5
			local v70 = math.floor(v69)
			v68 = math.max(1, v70)
		else
			v68 = 0
		end
		local v71 = {
			["id"] = p63,
			["hp"] = v68
		}
		local v72 = p65 + 0.5
		local v73 = math.floor(v72)
		v71.max = math.max(1, v73)
		if p66 ~= nil and p67 ~= nil then
			local v74 = p66 + 0.5
			v71.x = math.floor(v74)
			local v75 = p67 + 0.5
			v71.z = math.floor(v75)
		end
		return v71
	end,
	["sameMate"] = function(p76, p77) -- name: sameMate
		if p76 == nil or p77 == nil then
			return p76 == p77
		end
		local v78
		if p76.id == p77.id and (p76.hp == p77.hp and (p76.max == p77.max and p76.x == p77.x)) then
			v78 = p76.z == p77.z
		else
			v78 = false
		end
		return v78
	end,
	["readMate"] = function(p79) -- name: readMate
		if type(p79) ~= "table" then
			return nil
		end
		local v80 = p79.id
		local v81 = p79.hp
		local v82 = p79.max
		local v83 = p79.x
		local v84 = p79.z
		if v80 == nil and (v81 == nil and (v82 == nil and (v83 == nil and v84 == nil))) then
			return {}
		end
		local v85
		if type(v80) == "number" and (v80 == v80 and v80 ~= (1 / 0)) then
			v85 = v80 ~= (-1 / 0)
		else
			v85 = false
		end
		if v85 then
			local v86
			if type(v81) == "number" and (v81 == v81 and v81 ~= (1 / 0)) then
				v86 = v81 ~= (-1 / 0)
			else
				v86 = false
			end
			if v86 then
				local v87
				if type(v82) == "number" and (v82 == v82 and v82 ~= (1 / 0)) then
					v87 = v82 ~= (-1 / 0)
				else
					v87 = false
				end
				if v87 then
					local v88 = {
						["id"] = v80,
						["hp"] = v81,
						["max"] = v82
					}
					if v83 == nil and v84 == nil then
						return v88
					end
					local v89
					if type(v83) == "number" and (v83 == v83 and v83 ~= (1 / 0)) then
						v89 = v83 ~= (-1 / 0)
					else
						v89 = false
					end
					if v89 then
						local v90
						if type(v84) == "number" and (v84 == v84 and v84 ~= (1 / 0)) then
							v90 = v84 ~= (-1 / 0)
						else
							v90 = false
						end
						if v90 then
							v88.x = v83
							v88.z = v84
							return v88
						end
					end
					return nil
				end
			end
		end
		return nil
	end
}
return v_u_91