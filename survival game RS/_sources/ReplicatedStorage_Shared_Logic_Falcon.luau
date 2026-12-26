local v1 = require("../Config/Falcon")
local v_u_2 = {}
local v_u_3 = {
	["strikes"] = v1.strikes,
	["gapS"] = v1.gapS,
	["retargetS"] = v1.retargetS,
	["catchUp"] = v1.catchUp,
	["minShare"] = v1.minShare,
	["fly"] = v1.fly
}
function v_u_2.new() -- name: new
	return {
		["targets"] = nil,
		["turn"] = 1,
		["nextAt"] = nil,
		["targets"] = {}
	}
end
function v_u_2.owed(p4, p5, p6) -- name: owed
	-- upvalues: (copy) v_u_3
	if type(p4) == "number" and type(p5) == "number" then
		local v7
		if p4 == p4 and p4 > (-1 / 0) then
			v7 = p4 < (1 / 0)
		else
			v7 = false
		end
		if v7 then
			local v8
			if p5 == p5 and p5 > (-1 / 0) then
				v8 = p5 < (1 / 0)
			else
				v8 = false
			end
			if v8 then
				if p4 <= 0 or p5 <= 0 then
					return 0
				end
				local v9 = p4 * p5
				return (p6 or v_u_3).minShare > v9 and 0 or v9
			end
		end
	end
	return 0
end
function v_u_2.flightS(p10, p11) -- name: flightS
	-- upvalues: (copy) v_u_3
	local v12 = (p11 or v_u_3).fly
	local v13, v14, v15
	if type(p10) == "number" then
		local v16
		if p10 == p10 and p10 > (-1 / 0) then
			v16 = p10 < (1 / 0)
		else
			v16 = false
		end
		if v16 then
			v13 = math.max(0, p10) / v12.speed
			v14 = v12.minS
			v15 = v12.maxS
			return math.clamp(v13, v14, v15)
		else
			v13 = v12.maxS
			v14 = v12.minS
			v15 = v12.maxS
			return math.clamp(v13, v14, v15)
		end
	else
		v13 = v12.maxS
		v14 = v12.minS
		v15 = v12.maxS
		return math.clamp(v13, v14, v15)
	end
end
function v_u_2.busy(p17) -- name: busy
	local v18
	if p17.nextAt == nil then
		v18 = false
	else
		v18 = #p17.targets > 0
	end
	return v18
end
function v_u_2.nextRef(p19) -- name: nextRef
	-- upvalues: (copy) v_u_2
	if v_u_2.busy(p19) then
		local v20 = p19.targets[p19.turn]
		if v20 then
			return v20.ref
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_2.owes(p21, p22) -- name: owes
	for v25, v24 in p21.targets do
		if v24.ref ~= p22 then
			continue
		end
	end
	local v25 = nil
	return not v25 and 0 or p21.targets[v25].pool
end
function v_u_2.add(p26, p27, p28, p29, p30, p31) -- name: add
	-- upvalues: (copy) v_u_3
	if type(p28) == "number" then
		local v32
		if p28 == p28 and p28 > (-1 / 0) then
			v32 = p28 < (1 / 0)
		else
			v32 = false
		end
		if v32 and (p28 > 0 and type(p27) == "number") then
			local v33 = p31 or v_u_3
			for v36, v35 in p26.targets do
				if v35.ref ~= p27 then
					continue
				end
			end
			local v36 = nil
			if v36 then
				local v37 = p26.targets[v36]
				v37.pool = v37.pool + p28
				v37.left = v33.strikes
			else
				local v38 = p26.targets
				local v39 = {
					["ref"] = p27,
					["pool"] = p28,
					["left"] = v33.strikes
				}
				table.insert(v38, v39)
			end
			if p26.nextAt ~= nil then
				return false
			end
			for v42, v41 in p26.targets do
				if v41.ref ~= p27 then
					continue
				end
			end
			local v42 = nil
			p26.turn = v42 or 1
			p26.nextAt = p29 + math.max(0, p30)
			return true
		end
	end
	return false
end
function v_u_2.due(p43, p44) -- name: due
	-- upvalues: (copy) v_u_2
	local v45 = p43.nextAt
	if v45 == nil or p44 < v45 then
		return nil
	else
		return v_u_2.nextRef(p43)
	end
end
function v_u_2.strike(p46, p47, p48) -- name: strike
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v49 = p46.nextAt
	local v50 = v_u_2.due(p46, p47)
	if v50 == nil or v49 == nil then
		return nil, 0
	end
	local v51 = p48 or v_u_3
	local v52 = p46.turn
	local v53 = p46.targets[v52]
	local v54 = v53.left
	local v55 = math.max(1, v54)
	local v56 = v53.pool / v55
	v53.pool = v53.pool - v56
	v53.left = v55 - 1
	if v53.left <= 0 then
		table.remove(p46.targets, v52)
		local v57 = #p46.targets
		if v57 == 0 then
			p46.turn = 1
			p46.nextAt = nil
		else
			if v52 < p46.turn then
				p46.turn = p46.turn - 1
			end
			if v57 < p46.turn then
				p46.turn = 1
			end
		end
	else
		p46.turn = #p46.targets <= v52 and 1 or v52 + 1
	end
	if #p46.targets > 0 then
		local v58 = v49 + v51.gapS
		local v59 = p47 + v51.gapS * v51.catchUp
		p46.nextAt = math.max(v58, v59)
	end
	return v50, v56
end
function v_u_2.drop(p60, p61, p62, p63) -- name: drop
	-- upvalues: (copy) v_u_3
	for v66, v65 in p60.targets do
		if v65.ref ~= p61 then
			continue
		end
	end
	local v66 = nil
	if v66 == nil then
		return 0
	end
	local v67 = v66 == p60.turn
	local v68 = p60.targets[v66].pool
	table.remove(p60.targets, v66)
	local v69 = #p60.targets
	if v69 == 0 then
		p60.turn = 1
		p60.nextAt = nil
	else
		if v66 < p60.turn then
			p60.turn = p60.turn - 1
		end
		if v69 < p60.turn then
			p60.turn = 1
		end
	end
	local v70 = p60.nextAt
	if v67 and v70 ~= nil then
		local v71 = p62 + (p63 or v_u_3).retargetS
		p60.nextAt = math.max(v70, v71)
	end
	return v68
end
function v_u_2.clear(p72) -- name: clear
	local v73 = 0
	for _, v74 in p72.targets do
		v73 = v73 + v74.pool
	end
	local v75 = p72.targets
	table.clear(v75)
	p72.turn = 1
	p72.nextAt = nil
	return v73
end
return v_u_2