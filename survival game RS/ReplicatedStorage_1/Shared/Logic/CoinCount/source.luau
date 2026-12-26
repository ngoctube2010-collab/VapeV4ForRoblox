return {
	["tier"] = function(p1, p2) -- name: tier
		return p2 and "plain" or (p1 and "light" or "full")
	end,
	["plan"] = function(p3, p4, p5, p6) -- name: plan
		local v7
		if p3 == nil or p3 ~= p3 then
			v7 = 0
		else
			local v8 = math.floor(p3)
			v7 = math.max(0, v8)
		end
		local v9
		if p4 == nil then
			v9 = nil
		elseif p4 == nil or p4 ~= p4 then
			v9 = 0
		else
			local v10 = math.floor(p4)
			v9 = math.max(0, v10)
		end
		local v11
		if v9 == nil then
			v11 = nil
		else
			local v12 = v9 - v7
			v11 = math.max(0, v12)
		end
		if v7 == 0 then
			local v13 = {
				["earned"] = 0,
				["from"] = nil,
				["to"] = nil,
				["steps"] = nil,
				["coins"] = nil,
				["flyS"] = 0,
				["pop"] = nil,
				["from"] = v11,
				["to"] = v9
			}
			local v14 = {}
			local v15 = p6.pitchTo
			__set_list(v14, 1, {{
	["t"] = 0,
	["earned"] = 0,
	["wallet"] = nil,
	["pitch"] = nil,
	["wallet"] = not v11 and 0 or v11 + 0,
	["pitch"] = v15
}})
			v13.steps = v14
			v13.coins = {}
			return v13
		end
		local v16 = p6.countS
		local v17 = math.max(0, v16)
		if p5 == "plain" or v17 <= 0 then
			local v18 = {
				["earned"] = nil,
				["from"] = nil,
				["to"] = nil,
				["steps"] = nil,
				["coins"] = nil,
				["flyS"] = 0,
				["pop"] = 0,
				["earned"] = v7,
				["from"] = v11,
				["to"] = v9
			}
			local v19 = {}
			local v20 = p6.pitchTo
			__set_list(v19, 1, {{
	["t"] = 0,
	["earned"] = nil,
	["wallet"] = nil,
	["pitch"] = nil,
	["earned"] = v7,
	["wallet"] = not v11 and 0 or v11 + v7,
	["pitch"] = v20
}})
			v18.steps = v19
			v18.coins = {}
			return v18
		end
		local v21 = p6.step
		local v22 = v17 / math.max(v21, 0.001) - 1e-6
		local v23 = math.ceil(v22)
		local v24 = math.min(v7, v23)
		local v25 = math.max(1, v24)
		local v26 = {}
		for v27 = 1, v25 do
			local v28 = v27 / v25
			local v29
			if v27 == v25 then
				v29 = v7
			else
				local v30 = 1 - math.clamp(v28, 0, 1)
				local v31 = v7 * (1 - v30 * v30 * v30) + 0.5
				local v32 = math.floor(v31)
				v29 = math.min(v7, v32)
			end
			local v33 = v25 == 1 and 1 or (v27 - 1) / (v25 - 1)
			local v34 = v17 * v28
			local v35 = p6.pitchFrom + (p6.pitchTo - p6.pitchFrom) * v33
			local v36 = {
				["t"] = v34,
				["earned"] = v29,
				["wallet"] = not v11 and 0 or v11 + v29,
				["pitch"] = v35
			}
			table.insert(v26, v36)
		end
		local v37 = 0
		local v38
		if p5 == "light" then
			v38 = p6.coins.light
		else
			v38 = p6.coins.full
		end
		local v39 = math.max(v37, v38)
		local v40 = math.min(v7, v39)
		local v41 = p6.flyS
		local v42 = math.clamp(v41, 0, v17)
		local v43 = v17 - v42
		local v44 = {}
		for v45 = 1, v40 do
			local v46
			if v40 == 1 then
				v46 = v43
			else
				v46 = v43 * (v45 - 1) / (v40 - 1)
			end
			table.insert(v44, v46)
		end
		return {
			["earned"] = v7,
			["from"] = v11,
			["to"] = v9,
			["steps"] = v26,
			["coins"] = v44,
			["flyS"] = v42,
			["pop"] = v17
		}
	end,
	["at"] = function(p47, p48) -- name: at
		local v49 = p47.from
		local v50 = 0
		for _, v51 in p47.steps do
			if v51.t > p48 + 1e-9 then
				break
			end
			v50 = v51.earned
			if p47.from then
				v49 = v51.wallet
			else
				v49 = nil
			end
		end
		return v50, v49
	end,
	["arc"] = function(p52, p53, p54, p55) -- name: arc
		local v56 = math.clamp(p55, 0, 1)
		local v57 = (p52.x + p53.x) / 2
		local v58 = p52.y
		local v59 = p53.y
		local v60 = math.min(v58, v59) - p54
		local v61 = (1 - v56) * (1 - v56)
		local v62 = (1 - v56) * 2 * v56
		local v63 = v56 * v56
		return v61 * p52.x + v62 * v57 + v63 * p53.x, v61 * p52.y + v62 * v60 + v63 * p53.y
	end
}