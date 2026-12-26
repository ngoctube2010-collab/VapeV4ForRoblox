local v_u_79 = {
	["MAX_DT"] = 0.1,
	["new"] = function(p1, p2, p3) -- name: new
		local v4 = p3 or 0
		return {
			["x"] = nil,
			["v"] = 0,
			["target"] = nil,
			["frequency"] = nil,
			["damping"] = nil,
			["x"] = v4,
			["target"] = v4,
			["frequency"] = p1,
			["damping"] = p2
		}
	end,
	["solve"] = function(p5, p6, p7, p8, p9, p10) -- name: solve
		if p10 <= 0 or p8 <= 0 then
			return p5, p6
		else
			local v11 = 6.283185307179586 * p8
			local v12 = p5 - p7
			local v13 = p9 - 1
			if math.abs(v13) < 0.0001 then
				local v14 = -v11 * p10
				local v15 = math.exp(v14)
				local v16 = p6 + v11 * v12
				return p7 + (v12 + v16 * p10) * v15, (p6 - v11 * v16 * p10) * v15
			elseif p9 < 1 then
				local v17 = math.max(p9, 0)
				local v18 = v17 * v11
				local v19 = 1 - v17 * v17
				local v20 = v11 * math.sqrt(v19)
				local v21 = -v18 * p10
				local v22 = math.exp(v21)
				local v23 = v20 * p10
				local v24 = math.cos(v23)
				local v25 = v20 * p10
				local v26 = math.sin(v25)
				return p7 + v22 * (v12 * v24 + (p6 + v18 * v12) / v20 * v26), v22 * (p6 * v24 - (v18 * p6 + v11 * v11 * v12) / v20 * v26)
			else
				local v27 = p9 * p9 - 1
				local v28 = math.sqrt(v27)
				local v29 = -v11 * (p9 - v28)
				local v30 = -v11 * (p9 + v28)
				local v31 = (p6 - v30 * v12) / (v29 - v30)
				local v32 = v12 - v31
				local v33 = v29 * p10
				local v34 = math.exp(v33)
				local v35 = v30 * p10
				local v36 = math.exp(v35)
				return p7 + v31 * v34 + v32 * v36, v29 * v31 * v34 + v30 * v32 * v36
			end
		end
	end,
	["step"] = function(p37, p38) -- name: step
		-- upvalues: (copy) v_u_79
		local v39 = v_u_79.solve
		local v40 = p37.x
		local v41 = p37.v
		local v42 = p37.target
		local v43 = p37.frequency
		local v44 = p37.damping
		local v45 = v_u_79.MAX_DT
		local v46, v47 = v39(v40, v41, v42, v43, v44, (math.min(p38, v45)))
		p37.x = v46
		p37.v = v47
		return p37.x
	end,
	["reach"] = function(p48, p49) -- name: reach
		local v50 = 6.283185307179586 * p48
		if v50 <= 0 then
			return 0
		end
		local v51 = p49 - 1
		if math.abs(v51) < 0.0001 then
			return 1 / (v50 * 2.718281828459045)
		end
		if p49 < 1 then
			local v52 = math.max(p49, 0.001)
			local v53 = 1 - v52 * v52
			local v54 = math.sqrt(v53)
			local v55 = -v52 / v54 * math.atan2(v54, v52)
			return math.exp(v55) / v50
		end
		local v56 = p49 * p49 - 1
		local v57 = math.sqrt(v56)
		local v58 = -v50 * (p49 - v57)
		local v59 = -v50 * (p49 + v57)
		local v60 = v59 / v58
		local v61 = math.log(v60) / (v58 - v59)
		local v62 = v58 * v61
		local v63 = math.exp(v62)
		local v64 = v59 * v61
		return (v63 - math.exp(v64)) / (v58 - v59)
	end,
	["impulse"] = function(p65, p66, p67) -- name: impulse
		-- upvalues: (copy) v_u_79
		local v68 = v_u_79.reach(p66, p67)
		return v68 <= 0 and 0 or p65 / v68
	end,
	["kick"] = function(p69, p70) -- name: kick
		-- upvalues: (copy) v_u_79
		p69.v = p69.v + v_u_79.impulse(p70, p69.frequency, p69.damping)
	end,
	["snap"] = function(p71, p72) -- name: snap
		p71.x = p72
		p71.v = 0
		p71.target = p72
	end,
	["settled"] = function(p73, p74) -- name: settled
		local v75 = p74 or 0.001
		local v76 = p73.x - p73.target
		local v77
		if math.abs(v76) < v75 then
			local v78 = p73.v
			v77 = math.abs(v78) < v75
		else
			v77 = false
		end
		return v77
	end
}
return v_u_79