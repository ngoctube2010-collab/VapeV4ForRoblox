local v_u_76 = {
	["eases"] = table.freeze({
		["linear"] = function(p1) -- name: linear
			return p1 < 0 and 0 or (p1 > 1 and 1 or p1)
		end,
		["in"] = function(p2)
			local v3 = p2 < 0 and 0 or (p2 > 1 and 1 or p2)
			return v3 * v3 * v3
		end,
		["out"] = function(p4) -- name: out
			local v5 = 1 - (p4 < 0 and 0 or (p4 > 1 and 1 or p4))
			return 1 - v5 * v5 * v5
		end,
		["inOut"] = function(p6) -- name: inOut
			local v7 = p6 < 0 and 0 or (p6 > 1 and 1 or p6)
			if v7 < 0.5 then
				return v7 * 4 * v7 * v7
			end
			local v8 = 2 - v7 * 2
			return 1 - v8 * v8 * v8 / 2
		end,
		["smooth"] = function(p9) -- name: smooth
			local v10 = p9 < 0 and 0 or (p9 > 1 and 1 or p9)
			return v10 * v10 * (3 - v10 * 2)
		end,
		["inBack"] = function(p11) -- name: inBack
			local v12 = p11 < 0 and 0 or (p11 > 1 and 1 or p11)
			return v12 * 2.70158 * v12 * v12 - v12 * 1.70158 * v12
		end,
		["outBack"] = function(p13) -- name: outBack
			local v14 = (p13 < 0 and 0 or (p13 > 1 and 1 or p13)) - 1
			return v14 * 2.70158 * v14 * v14 + 1 + v14 * 1.70158 * v14
		end,
		["outQuint"] = function(p15) -- name: outQuint
			local v16 = 1 - (p15 < 0 and 0 or (p15 > 1 and 1 or p15))
			return 1 - v16 * v16 * v16 * v16 * v16
		end,
		["step"] = function(p17) -- name: step
			return p17 >= 1 and 1 or 0
		end
	}),
	["key"] = function(p18, p19, p20) -- name: key
		-- upvalues: (copy) v_u_76
		local v21 = v_u_76.eases[p20 or "inOut"]
		local v22 = ("unknown ease %*"):format(p20)
		assert(v21, v22)
		return table.freeze({
			["t"] = p18,
			["v"] = p19,
			["ease"] = v21
		})
	end,
	["clip"] = function(p23, p24) -- name: clip
		local v25 = 0
		local v26 = {}
		for v27, v28 in p24 do
			local v29 = #v28 > 0
			local v30 = ("%*.%* has no keys"):format(p23, v27)
			assert(v29, v30)
			for v31 = 2, #v28 do
				local v32 = v28[v31].t >= v28[v31 - 1].t
				local v33 = ("%*.%*: keys out of order at %*"):format(p23, v27, v31)
				assert(v32, v33)
			end
			local v34 = v28[#v28].t
			v25 = math.max(v25, v34)
			table.insert(v26, v27)
			if table.isfrozen(v28) then
				break
			end
			table.freeze(v28)
		end
		table.sort(v26)
		return table.freeze({
			["name"] = p23,
			["duration"] = v25,
			["channels"] = table.freeze(p24),
			["names"] = table.freeze(v26)
		})
	end,
	["value"] = function(p35, p36) -- name: value
		local v37 = p35[1]
		if p36 <= v37.t then
			return v37.v
		end
		local v38 = #p35
		for v39 = 2, v38 do
			local v40 = p35[v39]
			if p36 >= v40.t then
				continue
			end
			local v41 = p35[v39 - 1]
			local v42 = v40.t - v41.t
			local v43 = v42 <= 0 and 1 or (p36 - v41.t) / v42
			return v41.v + (v40.v - v41.v) * v40.ease(v43)
		end
		return p35[v38].v
	end,
	["sample"] = function(p44, p45, p46, p47) -- name: sample
		-- upvalues: (copy) v_u_76
		local v48 = p47 or 1
		for v49, v50 in p44.channels do
			p46[v49] = (p46[v49] or 0) + v48 * v_u_76.value(v50, p45)
		end
	end,
	["has"] = function(p51, p52) -- name: has
		return p51.channels[p52] ~= nil
	end,
	["loop"] = function(p53, p54, p55, p56) -- name: loop
		local v57 = p55 or 0
		local v58 = p56 or p53.duration
		if p54 <= v57 then
			return p54
		else
			local v59 = v58 - v57
			if v59 <= 0 then
				return v57
			else
				return v57 + (p54 - v57) % v59
			end
		end
	end,
	["mirror"] = function(p60) -- name: mirror
		local v61 = #p60
		local v62 = table.create(v61)
		for v63, v64 in p60 do
			v62[v63] = table.freeze({
				["t"] = v64.t,
				["v"] = -v64.v,
				["ease"] = v64.ease
			})
		end
		return table.freeze(v62)
	end,
	["remap"] = function(p65, p66, p67) -- name: remap
		-- upvalues: (copy) v_u_76
		local v68 = {}
		for v72, v70 in p65.channels do
			local v71 = p67[v72]
			if v71 then
				local v72 = v71.to
			end
			local v73 = v68[v72] == nil
			local v74 = ("%*: two channels map to %*"):format(p66, v72)
			assert(v73, v74)
			local v75
			if v71 and v71.sign < 0 then
				v75 = v_u_76.mirror(v70)
			else
				v75 = table.clone(v70)
			end
			v68[v72] = v75
		end
		return v_u_76.clip(p66, v68)
	end
}
return v_u_76