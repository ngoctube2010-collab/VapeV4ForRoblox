require("./Rng")
return {
	["path"] = function(p1, p2, p3, p4, p5) -- name: path
		local v6 = math.floor(p3)
		local v7 = math.max(0, v6)
		local v8 = {
			{
				["x"] = p1.x,
				["y"] = p1.y,
				["z"] = p1.z
			}
		}
		local v9 = p1.y
		for v10 = 1, v7 do
			local v11 = v10 / (v7 + 1)
			local v12 = v11 * 3.141592653589793
			local v13 = p4 * math.sin(v12)
			local v14 = p5:range(0, 6.283185307179586)
			local v15 = p5:range(0.35, 1) * v13
			local v16 = p1.y
			local v17 = v16 + (p2.y - v16) * v11
			v9 = math.min(v17, v9)
			local v18 = {}
			local v19 = p1.x
			v18.x = v19 + (p2.x - v19) * v11 + math.cos(v14) * v15
			v18.y = v9
			local v20 = p1.z
			v18.z = v20 + (p2.z - v20) * v11 + math.sin(v14) * v15
			table.insert(v8, v18)
		end
		local v21 = {
			["x"] = p2.x,
			["y"] = p2.y,
			["z"] = p2.z
		}
		table.insert(v8, v21)
		return v8
	end,
	["forks"] = function(p22, p23, p24, p25) -- name: forks
		local v26 = {}
		local v27 = #p22 - 2
		if v27 < 1 or p23 < 1 then
			return v26
		end
		local v28 = v27 * 2 / 3
		local v29 = math.floor(v28)
		local v30 = math.max(1, v29)
		for _ = 1, math.floor(p23) do
			local v31 = p22[1 + p25:int(1, v30)]
			local v32 = p25:range(0, 6.283185307179586)
			local v33 = math.cos(v32)
			local v34 = math.sin(v32)
			local v35 = {
				["x"] = v31.x + v33 * p24 * 0.5,
				["y"] = v31.y - p24 * p25:range(0.5, 0.9),
				["z"] = v31.z + v34 * p24 * 0.5
			}
			local v36 = {
				["x"] = v35.x + v33 * p24 * p25:range(0.3, 0.6),
				["y"] = v35.y - p24 * p25:range(0.4, 0.8),
				["z"] = v35.z + v34 * p24 * p25:range(0.3, 0.6)
			}
			local v37 = {
				{
					["x"] = v31.x,
					["y"] = v31.y,
					["z"] = v31.z
				},
				v35,
				v36
			}
			table.insert(v26, v37)
		end
		return v26
	end,
	["seed"] = function(p38, p39) -- name: seed
		local v40 = 5381
		for v41 = 1, #p38 do
			v40 = (v40 * 33 + string.byte(p38, v41)) % 2147483647
		end
		local v42 = p39 * 1000
		return (v40 + math.floor(v42)) % 2147483647
	end,
	["ground"] = function(p43, p44) -- name: ground
		local v45 = math.floor(p44)
		local v46 = {}
		for _ = 1, math.max(1, v45) do
			local v47, v48 = p43(v46)
			if v47 == nil then
				return nil
			end
			if v48 == nil then
				return v47
			end
			table.insert(v46, v48)
		end
		return nil
	end
}