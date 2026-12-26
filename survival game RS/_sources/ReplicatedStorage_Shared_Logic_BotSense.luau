local v_u_106 = {
	["config"] = require("../Config/Bots").sense,
	["loudness"] = function(p1, p2, p3) -- name: loudness
		if p3 <= p1 then
			return 0
		end
		if p1 <= p2 then
			return 1
		end
		local v4 = p2 / p1
		local v5 = p3 - p1
		local v6 = p3 - p2
		local v7 = v5 / math.max(v6, 1e-6)
		local v8 = math.min(v4, v7)
		return math.clamp(v8, 0, 1)
	end,
	["halfAngle"] = function(p9, p10) -- name: halfAngle
		if p9 <= p10.closeStuds then
			return p10.wideDeg
		end
		if p10.wideToStuds <= p9 then
			return p10.coneDeg
		end
		local v11 = p9 - p10.closeStuds
		local v12 = p10.wideToStuds - p10.closeStuds
		local v13 = v11 / math.max(v12, 1e-6)
		return p10.wideDeg + (p10.coneDeg - p10.wideDeg) * v13
	end,
	["angle"] = function(p14, p15, p16) -- name: angle
		-- upvalues: (copy) v_u_106
		local v17 = math.abs(p14)
		if v17 <= p16.focusDeg then
			return 1
		end
		if v17 > p16.coneDeg then
			return v17 > v_u_106.halfAngle(p15, p16) and 0 or p16.wideRate
		end
		local v18 = v17 - p16.focusDeg
		local v19 = p16.coneDeg - p16.focusDeg
		local v20 = v18 / math.max(v19, 1e-6)
		return 1 + (p16.periphery - 1) * v20
	end,
	["distance"] = function(p21, p22) -- name: distance
		if p22.range < p21 then
			return 0
		end
		local v23 = p22.halfStuds
		local v24 = p21 / math.max(v23, 1e-6)
		return 1 / (v24 * v24 + 1)
	end,
	["motion"] = function(p25, p26, p27) -- name: motion
		return p25 < p27.stillSpeed and "still" or (p26 and "sprinting" or "moving")
	end,
	["visible"] = function(p28, p29, p30, p31) -- name: visible
		local v32
		if p28 > 0 then
			local v33 = p30.foliage ^ p28
			local v34 = p30.foliageMin
			v32 = math.max(v33, v34)
		else
			v32 = 1
		end
		if p29 then
			v32 = v32 * p30.hidden
		end
		if p31 then
			v32 = v32 * p30.prone
		end
		return v32
	end,
	["range"] = function(p35, p36) -- name: range
		if not p36 then
			return p35.range
		end
		local v37 = p35.range
		local v38 = p35.proneStuds
		return math.min(v37, v38)
	end,
	["sight"] = function(p39, p40, p41, p42, p43, p44) -- name: sight
		-- upvalues: (copy) v_u_106
		if p42 <= 0 then
			return 0
		end
		local v45 = v_u_106.angle(p40, p39, p44) * v_u_106.distance(p39, p44)
		if v45 <= 0 then
			return 0
		end
		local v46
		if p41 == "sprinting" then
			v46 = p44.sprinting
		elseif p41 == "moving" then
			v46 = p44.moving
		else
			v46 = p44.still
		end
		return p44.rate * v45 * v46 * p42 * p43
	end,
	["step"] = function(p47, p48, p49, p50) -- name: step
		if p48 > 0 then
			local v51 = p47 + p48
			return math.min(v51, 1)
		else
			local v52 = p47 - p49 / math.max(p50, 1e-6)
			return math.max(v52, 0)
		end
	end,
	["locate"] = function(p53, p54, p55, p56, p57, p58) -- name: locate
		local v59 = p55 * p58 * math.clamp(p56, 0, 1)
		return p53 + math.cos(p57) * v59, p54 + math.sin(p57) * v59
	end,
	["react"] = function(p60, p61) -- name: react
		if p60.known then
			return "look"
		end
		local v62 = p60.aggression >= p61.boldFrom and p60.hunting
		if v62 then
			v62 = not p60.weak
		end
		return p60.news and (v62 and (p60.aggression >= p61.newsFrom and p60.studs <= p61.newsStuds) and "investigate" or "look") or (p60.combat and (p60.shy >= p61.shyFrom and p60.studs <= p61.shyStuds) and "avoid" or ((p60.combat or p60.step) and (v62 and p60.studs <= p61.lookStuds) and "investigate" or "look"))
	end,
	["honour"] = function(p63, p64, p65, p66, p67) -- name: honour
		if p65 then
			return 0
		end
		local v68 = p66.honour - math.clamp(p63, 0, 1) * p66.aggression - (not p64 and 0 or p66.hurt)
		local v69
		if p67 then
			v69 = p66.phaseScale[p67]
		else
			v69 = nil
		end
		local v70 = v68 * (v69 or 1)
		return math.clamp(v70, 0, 1)
	end,
	["raise"] = function(p71, p72, p73, p74, p75) -- name: raise
		local v76 = (p72 and 1 or 0) + (p73 and 1 or 0) + (p74 and 1 or 0)
		if p71 < p75.shyFrom or v76 == 0 then
			return 0
		end
		local v77 = p75.chance * p71 * ((v76 - 1) * 0.5 + 1)
		return math.clamp(v77, 0, 1)
	end,
	["outgunned"] = function(p78, p79, p80) -- name: outgunned
		if p78 <= 0 then
			return false
		else
			return p79 <= 0 and true or p79 * p80 <= p78
		end
	end,
	["openest"] = function(p_u_81, p82, p83, p84) -- name: openest
		local v85 = {}
		for v86 in p_u_81 do
			table.insert(v85, v86)
		end
		table.sort(v85, function(p87, p88)
			-- upvalues: (copy) p_u_81
			local v89 = p_u_81[p87].studs
			local v90 = p_u_81[p88].studs
			if v89 == v90 then
				return p87 < p88
			else
				return v90 < v89
			end
		end)
		local v91 = {}
		for _, v92 in v85 do
			if p83 <= #v91 then
				break
			end
			local v93 = p_u_81[v92].yaw
			local v94
			if p82 == nil then
				v94 = true
			else
				local v95 = (v93 - p82 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
				local v96 = math.deg(v95)
				v94 = math.abs(v96) > 60
			end
			for _, v97 in v91 do
				local v98 = (v93 - p_u_81[v97].yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
				local v99 = math.deg(v98)
				if math.abs(v99) >= p84 then
					continue
				end
				v94 = false
			end
			if not v94 then
				break
			end
			table.insert(v91, v92)
		end
		return v91
	end,
	["cell"] = function(p100, p101, p102) -- name: cell
		local v103 = p100 / p102
		local v104 = math.floor(v103)
		local v105 = p101 / p102
		return ("%*:%*"):format(v104, (math.floor(v105)))
	end
}
return v_u_106