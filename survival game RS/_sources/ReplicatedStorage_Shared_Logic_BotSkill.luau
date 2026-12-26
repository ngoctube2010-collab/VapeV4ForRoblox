local v_u_52 = {
	["config"] = require("../Config/Bots").skill,
	["counts"] = function(p1, p2, p3) -- name: counts
		if p2 == nil or p3 == nil then
			return nil
		else
			return p2 > 0 and (p3 < 0 and p1 ~= "lightning") and "dealt" or (p2 < 0 and p3 > 0 and "taken" or nil)
		end
	end,
	["of"] = function(p4, p5) -- name: of
		local v6
		if p4 then
			v6 = p5.byTier[p4]
		else
			v6 = nil
		end
		if v6 == nil then
			return p5
		end
		local v7 = table.clone(p5)
		local v8 = v6.start
		local v9 = v6.perTaken
		local v10 = v6.gear or p5.gear
		v7.start = v8
		v7.perTaken = v9
		v7.gear = v10
		return v7
	end,
	["dealt"] = function(p11, p12, p13) -- name: dealt
		local v14 = p11 + p13.perDealt * math.max(p12, 0)
		if v14 ~= v14 then
			v14 = p13.start
		end
		local v15 = p13.min
		local v16 = p13.max
		return math.clamp(v14, v15, v16)
	end,
	["taken"] = function(p17, p18, p19) -- name: taken
		local v20 = p17 - p19.perTaken * math.max(p18, 0)
		if v20 ~= v20 then
			v20 = p19.start
		end
		local v21 = p19.min
		local v22 = p19.max
		return math.clamp(v20, v21, v22)
	end,
	["at"] = function(p23, p24, p25) -- name: at
		if p23 <= 1 then
			return 1, 1, 0
		end
		local v26 = (p25 ~= p25 and 0 or p25) - p24
		local v27 = p23 - 1
		local v28 = math.clamp(v26, 0, v27)
		local v29 = math.floor(v28)
		local v30 = p23 - 2
		local v31 = math.min(v29, v30)
		return v31 + 1, v31 + 2, v28 - v31
	end,
	["lerp"] = function(p32, p33, p34) -- name: lerp
		-- upvalues: (copy) v_u_52
		local v35 = #p32
		if v35 == 0 then
			return 0
		end
		local v36, v37, v38 = v_u_52.at(v35, p33, p34)
		return p32[v36] + (p32[v37] - p32[v36]) * v38
	end,
	["lethal"] = function(p39, p40, p41) -- name: lethal
		local v42
		if p40 > 0 then
			v42 = p40 + math.max(p41, 0) <= p39
		else
			v42 = false
		end
		return v42
	end,
	["grace"] = function(p43, p44, p45) -- name: grace
		local v46 = p45.none - p44
		local v47 = p45.none - p45.full
		return p43 < v46 / math.max(v47, 1e-6) and 1 or 0
	end,
	["shared"] = function(p48, p49, p50) -- name: shared
		if p49 <= 1 then
			return p48
		end
		local v51 = p50.pair
		return math.min(p48, v51)
	end
}
return v_u_52