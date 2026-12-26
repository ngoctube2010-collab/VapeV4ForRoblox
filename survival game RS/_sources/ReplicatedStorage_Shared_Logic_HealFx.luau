local v_u_1 = require("../Config/Look/HealFx")
return {
	["kindOf"] = function(p2) -- name: kindOf
		-- upvalues: (copy) v_u_1
		local v3 = v_u_1.sources
		local v4
		if p2 == nil then
			v4 = nil
		else
			v4 = v3[p2]
		end
		if v4 == nil then
			v4 = v3.other
		end
		return v4 == "flash" and "flash" or "none"
	end,
	["judge"] = function(p5, p6, p7, p8) -- name: judge
		-- upvalues: (copy) v_u_1
		local v9 = p8 or v_u_1
		local v10
		if p6 == p6 and p6 ~= (1 / 0) then
			v10 = p6 ~= (-1 / 0)
		else
			v10 = false
		end
		if v10 then
			local v11
			if p7 == p7 and p7 ~= (1 / 0) then
				v11 = p7 ~= (-1 / 0)
			else
				v11 = false
			end
			if v11 and p6 >= v9.minHp then
				if p5 ~= nil then
					local v12
					if p5 == p5 and p5 ~= (1 / 0) then
						v12 = p5 ~= (-1 / 0)
					else
						v12 = false
					end
					if v12 then
						local v13
						if v9.bigHp <= p6 then
							v13 = v9.bigGapS
						else
							v13 = v9.gapS
						end
						return v13 <= p7 - p5
					end
				end
				return true
			end
		end
		return false
	end,
	["strength"] = function(p14, p15) -- name: strength
		-- upvalues: (copy) v_u_1
		local v16 = p15 or v_u_1
		if p14 ~= p14 then
			return v16.minStrength
		end
		local v17 = v16.fullHp - v16.minHp
		local v18
		if v17 > 0 then
			local v19 = (p14 - v16.minHp) / v17
			v18 = math.clamp(v19, 0, 1)
		else
			v18 = v16.fullHp <= p14 and 1 or 0
		end
		return v16.minStrength + (1 - v16.minStrength) * v18
	end,
	["length"] = function(p20) -- name: length
		-- upvalues: (copy) v_u_1
		local v21 = p20 or v_u_1
		return v21.inS + v21.holdS + v21.outS
	end,
	["curve"] = function(p22, p23) -- name: curve
		-- upvalues: (copy) v_u_1
		local v24 = p23 or v_u_1
		if p22 ~= p22 or p22 < 0 then
			return 0
		end
		if p22 < v24.inS then
			return v24.inS <= 0 and 1 or p22 / v24.inS
		end
		local v25 = v24.inS + v24.holdS
		if p22 <= v25 then
			return 1
		end
		if v24.outS <= 0 or v25 + v24.outS <= p22 then
			return 0
		end
		local v26 = (p22 - v25) / v24.outS
		return (1 - v26) * (1 - v26)
	end,
	["levels"] = function(p27, p28, p29) -- name: levels
		-- upvalues: (copy) v_u_1
		local v30 = p29 or v_u_1
		local v31 = p27 ~= p27 and 0 or p27
		local v32 = math.clamp(v31, 0, 1)
		local v33 = p28 ~= p28 and 0 or p28
		local v34 = v32 * math.clamp(v33, 0, 1)
		return 1 - (1 - v30.fillPeak) * v34, 1 - (1 - v30.outlinePeak) * v34
	end,
	["newGate"] = function() -- name: newGate
		return {
			["last"] = {},
			["starts"] = {}
		}
	end,
	["admit"] = function(p35, p36, p37, p38, p39) -- name: admit
		-- upvalues: (copy) v_u_1
		local v40 = p39 or v_u_1
		local v41 = p35.last[p36]
		if v41 ~= nil and (p37 - v41 < v40.clientGapS and v41 <= p37) then
			return false
		end
		local v42 = p35.starts
		local v43 = 0
		for v44 = 1, #v42 do
			if p37 - v42[v44] >= 1 then
				continue
			end
			v43 = v43 + 1
			v42[v43] = v42[v44]
		end
		for v45 = #v42, v43 + 1, -1 do
			v42[v45] = nil
		end
		if not p38 and #v42 >= v40.perSecond then
			return false
		end
		p35.last[p36] = p37
		table.insert(v42, p37)
		return true
	end,
	["slot"] = function(p46, p47, p48, p49, p50, p51) -- name: slot
		-- upvalues: (copy) v_u_1
		local v52 = p51 or v_u_1
		if p47 <= 0 then
			return nil
		end
		local v53 = 0
		local v54 = nil
		for v55, v56 in p46 do
			if v56.ref == p48 then
				return v55
			end
			if v56.ref == nil then
				if v54 ~= nil then
					continue
				end
				v54 = v55
			else
				v53 = v53 + 1
			end
		end
		if v53 < p47 then
			return v54 or #p46 + 1
		end
		local v57 = v52.inS + v52.holdS
		local v58 = (1 / 0)
		local v59 = nil
		for v60, v61 in p46 do
			if v61.ref == nil or (v61.own or (v61.at >= v58 or not p49 and v57 > p50 - v61.at)) then
				continue
			end
			v58 = v61.at
			v59 = v60
		end
		return v59
	end
}