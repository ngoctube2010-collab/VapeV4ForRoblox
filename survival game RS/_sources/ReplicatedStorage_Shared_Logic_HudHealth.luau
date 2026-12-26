local v_u_34 = {
	["line"] = function(p1, p2) -- name: line
		local v3 = p2.lowShare
		return not v3 and (p2.lowHp or 0) or v3 * ((p1 ~= p1 or p1 <= 0) and 0 or p1)
	end,
	["text"] = function(p4) -- name: text
		if p4 ~= p4 or p4 <= 0 then
			return "0"
		end
		local v5 = p4 - 1e-6
		local v6 = math.ceil(v5)
		return tostring(v6)
	end,
	["new"] = function(p7, p8) -- name: new
		return {
			["hp"] = nil,
			["max"] = nil,
			["ghost"] = nil,
			["drainAt"] = 0,
			["hp"] = p7,
			["max"] = p8,
			["ghost"] = p7
		}
	end,
	["change"] = function(p9, p10, p11, p12, p13) -- name: change
		-- upvalues: (copy) v_u_34
		local v14 = p10 ~= p10 and 0 or math.max(p10, 0)
		if p11 ~= p11 or p11 <= 0 then
			p11 = p13.maxHp
		end
		local v15 = p9.hp
		local v16 = v14 < v15 - 1e-6
		local v17 = v15 + 1e-6 < v14
		if v16 then
			if p9.drainAt <= p12 then
				p9.ghost = v15
			end
			p9.drainAt = p12 + p13.ghostHoldS
		elseif v17 or p9.ghost <= v14 then
			p9.ghost = v14
			p9.drainAt = 0
		end
		p9.hp = v14
		p9.max = p11
		if p9.ghost < v14 then
			p9.ghost = v14
		end
		local v18 = {}
		local v19
		if p11 <= 0 then
			v19 = 0
		else
			local v20 = v14 / p11
			v19 = math.clamp(v20, 0, 1)
		end
		v18.fill = v19
		local v21 = p9.ghost
		local v22
		if p11 <= 0 then
			v22 = 0
		else
			local v23 = v21 / p11
			v22 = math.clamp(v23, 0, 1)
		end
		v18.ghost = v22
		local v24
		if v14 < p9.ghost then
			v24 = p9.drainAt
		else
			v24 = nil
		end
		v18.drainAt = v24
		v18.hurt = v16
		v18.healed = v17
		local v25
		if v14 > 0 then
			v25 = v14 < v_u_34.line(p11, p13)
		else
			v25 = false
		end
		v18.low = v25
		v18.text = v_u_34.text(v14)
		return v18
	end,
	["pulse"] = function(p26, p27, p28) -- name: pulse
		-- upvalues: (copy) v_u_34
		local v29 = v_u_34.line(p28 or 100, p27)
		if p26 ~= p26 or (p26 <= 0 or v29 <= p26) then
			return nil
		end
		local v30 = p26 - 1
		local v31 = v29 - 1
		local v32 = v30 / math.max(v31, 1)
		local v33 = math.clamp(v32, 0, 1)
		return p27.fastestS + (p27.periodS - p27.fastestS) * v33
	end
}
return v_u_34