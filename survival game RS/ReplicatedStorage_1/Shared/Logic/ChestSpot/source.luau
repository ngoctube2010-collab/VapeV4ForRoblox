local v_u_45 = {
	["worth"] = function(p1, p2, p3, p4, p5) -- name: worth
		if p4 then
			return false
		end
		if p1 == "closed" then
			return true
		end
		if p1 == "open" then
			return not p5
		end
		if p1 ~= "revealing" then
			return false
		end
		local v6
		if p2 == p3 and p3 ~= 0 then
			v6 = not p5
		else
			v6 = false
		end
		return v6
	end,
	["active"] = function(p7, p8, p9, p10, p11) -- name: active
		local v12 = type(p7) == "string" and (p8[p7] == true and not p9)
		if v12 then
			if not p10 then
				p11 = p10
			end
		else
			p11 = v12
		end
		return p11
	end,
	["inSight"] = function(p13, p14, p15) -- name: inSight
		local v16
		if p13 == nil then
			v16 = false
		else
			v16 = p14 - p13 <= p15
		end
		return v16
	end,
	["past"] = function(p17, p18, p19, p20, p21) -- name: past
		return p17 - (p18 + p19) - math.max(0, p20) * p21
	end,
	["qualifies"] = function(p22, p23, p24) -- name: qualifies
		if not p22.worth or (p22.distance ~= p22.distance or p22.past ~= p22.past) then
			return false
		end
		local v25
		if (p22.range or p24.range) + (not p23 and 0 or p24.hysteresis) >= p22.distance then
			v25 = p22.past > (p23 and 0 or p24.nearSlack)
		else
			v25 = false
		end
		return v25
	end,
	["pick"] = function(p26, p27, p28, p29) -- name: pick
		-- upvalues: (copy) v_u_45
		local v30 = false
		local v31 = (1 / 0)
		local v32 = nil
		local v33 = false
		local v34 = false
		for _, v35 in p26 do
			local v36
			if p27 == nil then
				v36 = false
			else
				v36 = v35.id == p27
			end
			if not v_u_45.qualifies(v35, v36, p28) then
				continue
			end
			if v36 then
				v34 = v35.sight
				v33 = true
			end
			local v37 = v35.distance - (not v36 and 0 or p28.hysteresis)
			if v32 == nil then
				v36 = true
			elseif v35.sight == v30 then
				if v37 < v31 then
					v36 = true
				elseif v37 ~= v31 then
					v36 = false
				end
			else
				v36 = v35.sight
			end
			if not v36 then
				continue
			end
			v32 = v35.id
			v30 = v35.sight
			v31 = v37
		end
		if v33 and (p29 < p28.holdS and (v34 or not v30)) then
			return p27
		else
			return v32
		end
	end,
	["onScreen"] = function(p38, p39, p40, p41, p42) -- name: onScreen
		if p40 >= 0 then
			return false
		end
		local v43 = -p40
		local v44
		if math.abs(p39) <= v43 * p41 then
			v44 = math.abs(p38) <= v43 * p41 * p42
		else
			v44 = false
		end
		return v44
	end
}
return v_u_45