local v_u_21 = {
	["sounds"] = function(p1, p2) -- name: sounds
		local v3
		if p1 == "closed" then
			v3 = p2 ~= true
		else
			v3 = false
		end
		return v3
	end,
	["pitch"] = function(p4, p5) -- name: pitch
		local v6
		if type(p5) == "string" then
			v6 = p4[p5]
		else
			v6 = nil
		end
		local v7 = v6 or p4.standard
		local v8
		if type(v7) == "table" then
			v8 = v7.glow
		else
			v8 = nil
		end
		local v9
		if type(v8) == "table" then
			v9 = v8.pitch
		else
			v9 = nil
		end
		return (type(v9) ~= "number" or v9 <= 0) and 1 or v9
	end,
	["gain"] = function(p10, p11, p12) -- name: gain
		if p11 <= p10 then
			return 0
		end
		local v13 = p11 * 0.95
		local v14 = math.min(p12, v13)
		return p10 <= v14 and 1 or v14 / p10 * ((p11 - p10) / (p11 - v14))
	end,
	["reach"] = function(p15) -- name: reach
		return (type(p15) ~= "number" or (p15 < 1 or p15 >= (1 / 0))) and 1 or p15
	end,
	["keen"] = function(p16, p17) -- name: keen
		-- upvalues: (copy) v_u_21
		local v18 = v_u_21.reach(p17)
		return {
			["range"] = p16.range * v18,
			["hysteresis"] = p16.hysteresis,
			["holdS"] = p16.holdS,
			["pickS"] = p16.pickS,
			["idleS"] = p16.idleS,
			["idleMargin"] = p16.idleMargin,
			["fadeOutS"] = p16.fadeOutS
		}
	end,
	["new"] = function() -- name: new
		return {
			["sounding"] = nil,
			["fading"] = nil,
			["starts"] = nil,
			["stops"] = nil,
			["nextAt"] = 0,
			["nearest"] = (1 / 0),
			["ids"] = nil,
			["ranks"] = nil,
			["count"] = 0,
			["chosen"] = nil,
			["sounding"] = {},
			["fading"] = {},
			["starts"] = {},
			["stops"] = {},
			["ids"] = {},
			["ranks"] = {},
			["chosen"] = {}
		}
	end,
	["due"] = function(p19, p20) -- name: due
		return p19.nextAt <= p20
	end
}
local function v_u_30(p22, p23, p24, p25) -- name: offer
	local v26 = p22.count
	if p23 > 0 and p25 == p25 then
		local v27 = p22.ids
		local v28 = p22.ranks
		if p23 <= v26 then
			if v28[v26] <= p25 then
				return
			end
			v26 = v26 - 1
		end
		local v29 = v26
		while v26 >= 1 and p25 < v28[v26] do
			v27[v26 + 1] = v27[v26]
			v28[v26 + 1] = v28[v26]
			v26 = v26 - 1
		end
		v27[v26 + 1] = p24
		v28[v26 + 1] = p25
		p22.count = v29 + 1
	end
end
function v_u_21.pick(p31, p32, p33, p34, p35, p36, p37, p38) -- name: pick
	-- upvalues: (copy) v_u_30
	local v39 = p31.starts
	table.clear(v39)
	local v40 = p31.stops
	table.clear(v40)
	local v41 = 0
	for v42, v43 in p31.fading do
		if v43 <= p32 then
			p31.fading[v42] = nil
		else
			v41 = v41 + 1
		end
	end
	local v44 = math.floor(p37)
	local v45 = math.max(0, v44)
	p31.count = 0
	local v46 = (1 / 0)
	if p33 and (p34 and p35) then
		local v47 = p38.range
		for _, v48 in p36 do
			if not v48.live then
				continue
			end
			local v49 = v48.x - p33
			local v50 = v48.y - p34
			local v51 = v48.z - p35
			local v52 = v49 * v49 + v50 * v50 + v51 * v51
			local v53 = math.sqrt(v52)
			if v53 < v46 then
				v46 = v53
			end
			local v54 = v48.id
			if p31.fading[v54] ~= nil then
				continue
			end
			local v55 = p31.sounding[v54]
			local v56 = v55 == nil and 0 or p38.hysteresis
			if v53 > v47 + v56 then
				continue
			end
			local v57 = v53 - v56
			if v55 ~= nil and p32 - v55 < p38.holdS then
				v57 = v57 - (v47 + p38.hysteresis)
			end
			v_u_30(p31, v45, v54, v57)
		end
	end
	local v58 = p31.chosen
	table.clear(v58)
	for v59 = 1, p31.count do
		v58[p31.ids[v59]] = true
	end
	local v60 = 0
	for v61 in p31.sounding do
		if v58[v61] then
			v60 = v60 + 1
		else
			p31.sounding[v61] = nil
			p31.fading[v61] = p32 + p38.fadeOutS
			v41 = v41 + 1
			local v62 = p31.stops
			table.insert(v62, v61)
		end
	end
	local v63 = v45 - v60 - v41
	for v64 = 1, p31.count do
		local v65 = p31.ids[v64]
		if v63 <= 0 or p31.sounding[v65] ~= nil then
			continue
		end
		p31.sounding[v65] = p32
		local v66 = p31.starts
		table.insert(v66, v65)
		v63 = v63 - 1
	end
	table.clear(v58)
	p31.nearest = v46
	local v67
	if p38.range + p38.idleMargin < v46 then
		v67 = p38.idleS
	else
		v67 = p38.pickS
	end
	p31.nextAt = p32 + v67
	return #p31.starts > 0 and true or #p31.stops > 0
end
function v_u_21.done(p68, p69, p70, p71) -- name: done
	if p68.sounding[p69] == nil then
		return false
	end
	p68.sounding[p69] = nil
	p68.fading[p69] = p70 + math.max(p71, 0)
	return true
end
function v_u_21.forget(p72, p73) -- name: forget
	p72.sounding[p73] = nil
	p72.fading[p73] = nil
end
function v_u_21.counts(p74, p75) -- name: counts
	local v76 = 0
	local v77 = 0
	for _ in p74.sounding do
		v76 = v76 + 1
	end
	for _, v78 in p74.fading do
		if p75 >= v78 then
			continue
		end
		v77 = v77 + 1
	end
	return v76, v77
end
return v_u_21