return table.freeze({
	["new"] = function() -- name: new
		return {
			["hidden"] = false,
			["since"] = nil,
			["blockedUntil"] = 0,
			["revealedAt"] = nil,
			["ambushUsed"] = false
		}
	end,
	["inside"] = function(p1, p2, p3, p4, p5, p6, p7, p8) -- name: inside
		local v9 = p1 - p4
		local v10 = p3 - p6
		local v11 = v9 * v9 + v10 * v10
		local v12 = math.sqrt(v11)
		if v12 ~= v12 or p7 - p8.inset < v12 then
			return false
		end
		local v13 = p2 - p5
		local v14
		if v13 == v13 and p8.band[1] <= v13 then
			v14 = v13 <= p8.band[2]
		else
			v14 = false
		end
		return v14
	end,
	["step"] = function(p15, p16, p17, p18, p19, p20) -- name: step
		if p19 then
			if p17 then
				if p18 == p18 and p18 <= p20.stillSpeed then
					p17 = p15.blockedUntil <= p16
				else
					p17 = false
				end
			end
		else
			p17 = p19
		end
		if p17 then
			local v21 = p15.since
			if v21 == nil then
				p15.since = p16
				v21 = p16
			end
			if p15.hidden or p16 - v21 < p20.settleS - 1e-9 then
				return p15.hidden, false
			end
			p15.hidden = true
			p15.ambushUsed = false
			return true, true
		else
			local v22 = false
			p15.since = nil
			if not p15.hidden then
				return v22, false
			end
			p15.hidden = false
			p15.revealedAt = p16
			return v22, true
		end
	end,
	["reveal"] = function(p23, p24, p25) -- name: reveal
		if p25 == p25 and p25 > 0 then
			local v26 = p23.blockedUntil
			local v27 = p24 + p25
			p23.blockedUntil = math.max(v26, v27)
		end
		p23.since = nil
		if not p23.hidden then
			return false
		end
		p23.hidden = false
		p23.revealedAt = p24
		return true
	end,
	["ambushReady"] = function(p28, p29, p30) -- name: ambushReady
		local v31 = p28.revealedAt
		local v32 = v31 ~= nil and not p28.ambushUsed
		if v32 then
			if p29 - v31 >= 0 then
				v32 = p29 - v31 <= p30
			else
				v32 = false
			end
		end
		return v32
	end,
	["useAmbush"] = function(p33) -- name: useAmbush
		p33.ambushUsed = true
	end
})