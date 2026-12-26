return {
	["new"] = function(p1, p2) -- name: new
		return {
			["config"] = p1,
			["kinds"] = p2,
			["target"] = {},
			["level"] = {},
			["running"] = {}
		}
	end,
	["setTargets"] = function(p_u_3, p4, p5) -- name: setTargets
		local v6 = p5 or p_u_3.config.maxBeds
		local v_u_7 = {}
		local v8 = {}
		for v9, v10 in p4 do
			local v11 = p_u_3.kinds[v9]
			if v11 == nil or (v10 ~= v10 or v10 <= 0) then
				continue
			end
			v_u_7[v9] = math.clamp(v10, 0, 1)
			if v11 ~= "bed" then
				continue
			end
			table.insert(v8, v9)
		end
		table.sort(v8, function(p12, p13)
			-- upvalues: (copy) v_u_7, (copy) p_u_3
			local v14 = v_u_7[p12]
			local v15 = v_u_7[p13]
			if v14 == v15 then
				local v16 = p_u_3.running[p12] == true
				if v16 == (p_u_3.running[p13] == true) then
					return p12 < p13
				else
					return v16
				end
			else
				return v15 < v14
			end
		end)
		for v17 = v6 + 1, #v8 do
			v_u_7[v8[v17]] = nil
		end
		p_u_3.target = v_u_7
	end,
	["step"] = function(p18, p19) -- name: step
		local v20 = p18.config
		local v21 = v20.fadeS <= 0 and 1 or p19 / v20.fadeS
		local v22 = {}
		local v23 = {}
		for v24 in p18.target do
			v22[v24] = true
		end
		for v25 in p18.level do
			v22[v25] = true
		end
		local v26 = {}
		for v27 in v22 do
			table.insert(v26, v27)
		end
		table.sort(v26)
		local v28 = p18.config.maxBeds + v20.spareFading
		for _, v29 in v26 do
			local v30 = p18.level[v29] or 0
			local v31 = p18.target[v29] or 0
			local v32 = p18.running[v29] == true
			local v33 = false
			local v34 = false
			local v35, v36, v37
			if v32 or v20.enterAt > v31 then
				if not v32 then
					continue
				end
				if v30 < v31 then
					v35 = v30 + v21
					v36 = math.min(v31, v35)
				else
					v37 = v30 - v21
					v36 = math.max(v31, v37)
				end
				if v36 < v20.minLevel and v31 < v20.minLevel then
					p18.running[v29] = nil
					v36 = 0
					v34 = true
				end
				if v36 > 0 then
					p18.level[v29] = v36
				else
					p18.level[v29] = nil
				end
				if not v33 and (not v34 and v36 == v30) then
					continue
				end
				table.insert(v23, {
					["name"] = v29,
					["level"] = v36,
					["started"] = v33,
					["stopped"] = v34
				})
			else
				if p18.kinds[v29] ~= "bed" then
					p18.running[v29] = true
					v33 = true
					v32 = true
					goto l5
				end
				local v38 = 0
				for v39 in p18.running do
					if p18.kinds[v39] ~= "bed" then
						continue
					end
					v38 = v38 + 1
				end
				if v38 < v28 then
					p18.running[v29] = true
					v33 = true
					v32 = true
					::l5::
					if not v32 then
						continue
					end
					if v30 < v31 then
						v35 = v30 + v21
						v36 = math.min(v31, v35)
					else
						v37 = v30 - v21
						v36 = math.max(v31, v37)
					end
					if v36 < v20.minLevel and v31 < v20.minLevel then
						p18.running[v29] = nil
						v36 = 0
						v34 = true
					end
					if v36 > 0 then
						p18.level[v29] = v36
					else
						p18.level[v29] = nil
					end
					if not v33 and (not v34 and v36 == v30) then
						continue
					end
					table.insert(v23, {
						["name"] = v29,
						["level"] = v36,
						["started"] = v33,
						["stopped"] = v34
					})
				else
					if not v32 then
						continue
					end
					if v30 < v31 then
						v35 = v30 + v21
						v36 = math.min(v31, v35)
					else
						v37 = v30 - v21
						v36 = math.max(v31, v37)
					end
					if v36 < v20.minLevel and v31 < v20.minLevel then
						p18.running[v29] = nil
						v36 = 0
						v34 = true
					end
					if v36 > 0 then
						p18.level[v29] = v36
					else
						p18.level[v29] = nil
					end
					if not v33 and (not v34 and v36 == v30) then
						continue
					end
					table.insert(v23, {
						["name"] = v29,
						["level"] = v36,
						["started"] = v33,
						["stopped"] = v34
					})
				end
			end
		end
		return v23
	end,
	["levelOf"] = function(p40, p41) -- name: levelOf
		return p40.level[p41] or 0
	end,
	["runningCount"] = function(p42) -- name: runningCount
		local v43 = 0
		for _ in p42.running do
			v43 = v43 + 1
		end
		return v43
	end,
	["runningBedCount"] = function(p44) -- name: runningBedCount
		local v45 = 0
		for v46 in p44.running do
			if p44.kinds[v46] ~= "bed" then
				continue
			end
			v45 = v45 + 1
		end
		return v45
	end
}