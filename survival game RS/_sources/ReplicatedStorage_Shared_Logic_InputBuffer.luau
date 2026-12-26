return {
	["new"] = function() -- name: new
		return {}
	end,
	["press"] = function(p1, p2, p3, p4, p5, p6) -- name: press
		p1[p2] = {
			["kind"] = nil,
			["at"] = nil,
			["slot"] = nil,
			["item"] = nil,
			["released"] = false,
			["kind"] = p3,
			["at"] = p4,
			["slot"] = p5,
			["item"] = p6 or ""
		}
	end,
	["release"] = function(p7, p8, p9) -- name: release
		local v10 = p7[p8]
		if v10 == nil then
			return
		else
			local v11 = p9[v10.kind]
			if ((not v11 or (v11.tapS ~= v11.tapS or v11.tapS <= 0)) and 0 or v11.tapS) <= 0 then
				p7[p8] = nil
			else
				v10.released = true
			end
		end
	end,
	["drop"] = function(p12, p13) -- name: drop
		if p13 == nil then
			table.clear(p12)
		else
			p12[p13] = nil
		end
	end,
	["peek"] = function(p14, p15) -- name: peek
		return p14[p15]
	end,
	["take"] = function(p16, p17, p18, p19, p20, p21, p22, p23) -- name: take
		local v24 = p16[p17]
		if v24 == nil then
			return nil
		end
		if v24.slot ~= p21 or v24.item ~= (p22 or "") then
			p16[p17] = nil
			return nil
		end
		if p20 then
			p20 = not v24.released
		end
		if not p20 then
			local v25 = p23[v24.kind]
			local v26 = (not v25 or (v25.tapS ~= v25.tapS or v25.tapS <= 0)) and 0 or v25.tapS
			if v26 <= 0 or v26 < p18 - v24.at then
				p16[p17] = nil
				return nil
			end
		end
		if not p19 then
			return nil
		end
		p16[p17] = nil
		return v24.kind
	end
}