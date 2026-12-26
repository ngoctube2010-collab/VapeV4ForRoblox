return {
	["config"] = require("../Config/Bots").habits,
	["gap"] = function(p1, p2, p3) -- name: gap
		if p2 <= 0 then
			return (1 / 0)
		end
		local v4 = 1 / p2
		local v5 = -v4
		local v6 = 1 - math.clamp(p1, 0, 1)
		local v7 = math.max(v6, 1e-6)
		local v8 = v5 * math.log(v7)
		local v9 = v4 * 4
		local v10 = math.max(v9, p3 or 0)
		return math.clamp(v8, p3 or 0, v10)
	end,
	["react"] = function(p11, p12, p13, p14, p15) -- name: react
		if p12 >= p14 then
			return p11
		end
		local v16 = p15.lateS
		return p11 + (v16[1] + (v16[2] - v16[1]) * math.clamp(p13, 0, 1))
	end,
	["flick"] = function(p17, p18, p19) -- name: flick
		if p18 <= 0 or math.abs(p17) < p19.flickDeg then
			return 0
		else
			local v20 = math.abs(p17) / (p19.flickDeg * 2)
			local v21 = math.clamp(v20, 0.5, 1)
			local v22 = p19.flickMax * math.clamp(p18, 0, 1) * v21
			if p17 < 0 then
				return -v22
			else
				return v22
			end
		end
	end,
	["aimLeft"] = function(p23, p24) -- name: aimLeft
		local v25 = math.clamp(p24, 0, 1)
		return p23 * (1 - v25) * (1 - v25)
	end,
	["burst"] = function(p26, p27, p28) -- name: burst
		local v29
		if p26 then
			v29 = p28.burstOnS
		else
			v29 = p28.burstOffS
		end
		return v29[1] + (v29[2] - v29[1]) * math.clamp(p27, 0, 1)
	end,
	["fidget"] = function(p30, p31, p32) -- name: fidget
		local v33 = {}
		local v34 = {}
		for _, v35 in p30 do
			if v35 == p31 or (v35 == "" or v33[v35]) then
				continue
			end
			v33[v35] = true
			table.insert(v34, v35)
		end
		if #v34 == 0 then
			return nil
		end
		local v36 = math.clamp(p32, 0, 1) * #v34
		local v37 = math.floor(v36) + 1
		local v38 = #v34
		return v34[math.clamp(v37, 1, v38)]
	end,
	["curious"] = function(p39, p40) -- name: curious
		if p39.busy or (p39.combat or (p39.curious <= 0 or p39.studs > p40.curiousStuds)) then
			return false
		else
			local v41 = p39.offDeg
			if v41 == nil or p40.curiousDeg >= v41 then
				return p39.u < p39.curious
			else
				return false
			end
		end
	end
}