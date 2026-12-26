return table.freeze({
	["axis"] = function(p1, p2, p3, p4, p5, p6, p7) -- name: axis
		local v8 = -p4
		local v9 = -p5
		local v10 = -p6
		local v11 = v8 * v8 + v9 * v9 + v10 * v10
		local v12 = math.sqrt(v11)
		local v13, v14, v15
		if v12 < 1e-6 then
			v12 = 0
			v13 = 0
			v14 = 0
			v15 = 0
		else
			v13 = v8 / v12
			v14 = v9 / v12
			v15 = v10 / v12
		end
		local v16 = p1 * p1 + p2 * p2 + p3 * p3
		local v17 = math.sqrt(v16)
		local v18, v19, v20
		if v17 < 1e-6 then
			v17 = 0
			v18 = 0
			v19 = 0
			v20 = 0
		else
			v18 = p1 / v17
			v19 = p2 / v17
			v20 = p3 / v17
		end
		if v17 == 0 then
			if v12 == 0 then
				return 0, 1, 0
			else
				return v13, v14, v15
			end
		elseif v12 == 0 then
			return v18, v19, v20
		else
			if v18 * v13 + v19 * v14 + v20 * v15 < 0 then
				v18 = -v18
				v19 = -v19
				v20 = -v20
			end
			local v21 = math.clamp(p7, 0, 1)
			local v22 = v18 * (1 - v21) + v13 * v21
			local v23 = v19 * (1 - v21) + v14 * v21
			local v24 = v20 * (1 - v21) + v15 * v21
			local v25 = v22 * v22 + v23 * v23 + v24 * v24
			local v26 = math.sqrt(v25)
			local v27, v28, v29
			if v26 < 1e-6 then
				v26 = 0
				v27 = 0
				v28 = 0
				v29 = 0
			else
				v27 = v22 / v26
				v28 = v23 / v26
				v29 = v24 / v26
			end
			if v26 == 0 then
				return v18, v19, v20
			else
				return v27, v28, v29
			end
		end
	end,
	["fresh"] = function() -- name: fresh
		return {
			["n"] = 0,
			["x"] = 0,
			["y"] = 0,
			["z"] = 0
		}
	end,
	["take"] = function(p30, p31, p32, p33, p34, p35) -- name: take
		if p34 <= p30.n then
			return false
		end
		if p30.n > 0 then
			local v36 = p31 - p30.x
			local v37 = p32 - p30.y
			local v38 = p33 - p30.z
			if v36 * v36 + v37 * v37 + v38 * v38 <= p35 * p35 then
				return false
			end
		end
		p30.n = p30.n + 1
		p30.x = p31
		p30.y = p32
		p30.z = p33
		return true
	end,
	["window"] = function(p39, p40, p41, p42) -- name: window
		if p41 < p40 - p39.at then
			p39.at = p40
			p39.n = 0
		end
		if p42 <= p39.n then
			return false
		end
		p39.n = p39.n + 1
		return true
	end,
	["exit"] = function(p43, p44, p45, p46, p47, p48, p49, p50, p51) -- name: exit
		if p49 < math.abs(p43) or (p50 < math.abs(p44) or p51 < math.abs(p45)) then
			return nil, 0, 0, 0
		end
		local v52 = (1 / 0)
		local v53 = 0
		local v54 = 0
		local v55 = 0
		local v56, v57, v58
		if math.abs(p46) < 1e-9 then
			v56 = v55
			v57 = v54
			v58 = v53
		else
			local v59 = p46 > 0 and 1 or -1
			local v60 = (v59 * p49 - p43) / p46
			if v60 < v52 then
				v52 = v60
				v53 = v59 * 1
				v54 = v59 * 0
				v55 = v59 * 0
				v56 = v55
				v57 = v54
				v58 = v53
			else
				v56 = v55
				v57 = v54
				v58 = v53
			end
		end
		if math.abs(p47) >= 1e-9 then
			local v61 = p47 > 0 and 1 or -1
			local v62 = (v61 * p50 - p44) / p47
			if v62 < v52 then
				v52 = v62
				v53 = v61 * 0
				v54 = v61 * 1
				v55 = v61 * 0
				v56 = v55
				v57 = v54
				v58 = v53
			end
		end
		if math.abs(p48) >= 1e-9 then
			local v63 = p48 > 0 and 1 or -1
			local v64 = (v63 * p51 - p45) / p48
			if v64 < v52 then
				v52 = v64
				v53 = v63 * 0
				v54 = v63 * 0
				v55 = v63 * 1
				v56 = v55
				v57 = v54
				v58 = v53
			end
		end
		if v52 == (1 / 0) then
			return nil, 0, 0, 0
		end
		local v65 = v52
		return math.max(0, v65), v58, v57, v56
	end
})