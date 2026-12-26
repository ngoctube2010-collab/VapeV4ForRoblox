return {
	["landS"] = function(p1) -- name: landS
		return p1.breakS + p1.riseS + p1.settleS * p1.landAt
	end,
	["pose"] = function(p2, p3, p4, p5) -- name: pose
		if p5 then
			local v6 = p2 / p4.plainS
			local v7 = math.clamp(v6, 0, 1)
			return {
				["up"] = nil,
				["pitch"] = 0,
				["roll"] = 0,
				["shake"] = 0,
				["done"] = nil,
				["up"] = -p3 * (1 - v7) ^ 3,
				["done"] = v7 >= 1
			}
		end
		local v8 = p4.breakS
		local v9 = v8 + p4.riseS
		if v9 + p4.settleS <= p2 then
			return {
				["up"] = 0,
				["pitch"] = 0,
				["roll"] = 0,
				["shake"] = 0,
				["done"] = true
			}
		end
		local v10
		if p2 < v8 then
			v10 = -p3
		elseif p2 < v9 then
			v10 = -p3 + (p3 + p4.over) * (1 - (1 - (p2 - v8) / p4.riseS) ^ 5)
		else
			local v11 = (p2 - v9) / p4.settleS
			if v11 < p4.landAt then
				local v12 = v11 / p4.landAt
				v10 = p4.over * (1 - v12 * v12)
			else
				local v13 = (v11 - p4.landAt) / ((1 - p4.landAt) * 0.75)
				local v14 = math.min(v13, 1)
				local v15 = p4.hop
				local v16 = 3.141592653589793 * v14
				v10 = v15 * math.sin(v16)
			end
		end
		local v17 = p2 - v8
		local v18 = math.max(0, v17)
		local v19
		if p2 < v8 then
			v19 = 0
		else
			local v20 = -v18 / p4.decayS
			v19 = math.exp(v20)
		end
		local v21 = {
			["up"] = nil,
			["pitch"] = nil,
			["roll"] = nil,
			["shake"] = nil,
			["done"] = false,
			["up"] = v10
		}
		local v22 = p4.pitch * v19
		local v23 = 6.283185307179586 * v18 / p4.wobbleS
		v21.pitch = v22 * math.sin(v23)
		local v24 = p4.roll * v19
		local v25 = 6.283185307179586 * v18 / (p4.wobbleS * 1.35)
		v21.roll = v24 * math.sin(v25)
		v21.shake = p2 >= v8 and 0 or p4.shake
		return v21
	end,
	["rest"] = function(p26, p27, p28, p29) -- name: rest
		if #p27 == 0 then
			return p26 + p28
		end
		local v30 = (1 / 0)
		for _, v31 in p27 do
			v30 = math.min(v30, v31)
		end
		local v32 = p26 + p29
		return math.clamp(v30, p26, v32)
	end
}