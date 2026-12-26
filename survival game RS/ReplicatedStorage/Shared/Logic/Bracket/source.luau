local v_u_1 = {
	["VERSION"] = 1,
	["PREFIX"] = "b_"
}
local v_u_2 = {
	["tiers"] = 3,
	["top"] = 3,
	["firstTop"] = 1,
	["poorInRow"] = 2,
	["seedWon"] = 3,
	["debutKills"] = 5,
	["debutTier"] = 3,
	["ladder"] = nil,
	["ladder"] = {
		{
			["kills"] = 5,
			["tier"] = 3
		},
		{
			["kills"] = 3,
			["tier"] = 2
		},
		{
			["kills"] = 0,
			["tier"] = 1
		}
	}
}
local v_u_3 = {
	["seeded"] = "seeded",
	["lifted"] = "lifted",
	["kept"] = "kept",
	["admin"] = "admin"
}
function v_u_1.key(p4, p5) -- name: key
	-- upvalues: (copy) v_u_1
	return ("%*%*"):format(p5 or v_u_1.PREFIX, p4)
end
function v_u_1.new() -- name: new
	-- upvalues: (copy) v_u_1
	return {
		["v"] = nil,
		["tier"] = nil,
		["poor"] = 0,
		["at"] = 0,
		["start"] = nil,
		["v"] = v_u_1.VERSION
	}
end
function v_u_1.copy(p6) -- name: copy
	return {
		["v"] = p6.v,
		["tier"] = p6.tier,
		["poor"] = p6.poor,
		["at"] = p6.at,
		["start"] = p6.start
	}
end
function v_u_1.read(p7) -- name: read
	-- upvalues: (copy) v_u_1, (copy) v_u_2, (copy) v_u_3
	if p7 == nil then
		return v_u_1.new(), nil
	end
	if type(p7) ~= "table" then
		return v_u_1.new(), "not a table"
	end
	local v8 = p7.v
	if type(v8) == "number" and v_u_1.VERSION < v8 then
		return nil, "Newer"
	end
	local v9 = {
		["v"] = v_u_1.VERSION
	}
	local v10 = p7.tier
	local v11 = v_u_2.tiers
	local v12
	if type(v10) == "number" and (v10 == v10 and (v10 ~= (1 / 0) and v10 ~= (-1 / 0))) then
		v12 = math.floor(v10)
		if v12 < 0 or v11 < v12 then
			v12 = nil
		end
	else
		v12 = nil
	end
	v9.tier = v12
	local v13 = p7.poor
	local v14
	if type(v13) == "number" and (v13 == v13 and (v13 ~= (1 / 0) and v13 ~= (-1 / 0))) then
		v14 = math.floor(v13)
		if v14 < 0 or v14 > 1000 then
			v14 = nil
		end
	else
		v14 = nil
	end
	v9.poor = v14 or 0
	local v15 = p7.at
	local v16
	if type(v15) == "number" and (v15 == v15 and (v15 ~= (1 / 0) and v15 ~= (-1 / 0))) then
		v16 = math.floor(v15)
		if v16 < 0 or v16 > 9007199254740992 then
			v16 = nil
		end
	else
		v16 = nil
	end
	v9.at = v16 or 0
	local v17 = p7.start
	local v18
	if type(v17) == "string" then
		v18 = v_u_3[v17]
	else
		v18 = nil
	end
	v9.start = v18
	return v9, nil
end
function v_u_1.encode(p19) -- name: encode
	-- upvalues: (copy) v_u_1
	return {
		["v"] = v_u_1.VERSION,
		["tier"] = p19.tier,
		["poor"] = p19.poor,
		["at"] = p19.at,
		["start"] = p19.start
	}
end
function v_u_1.seed(p20, p21, p22) -- name: seed
	-- upvalues: (copy) v_u_2
	if p21 == true and type(p20) == "table" then
		local v23 = p20.wins
		if type(v23) == "number" then
			return v23 <= 0 and 1 or (p22 or v_u_2).seedWon
		else
			return nil
		end
	else
		return nil
	end
end
function v_u_1.poor(p24) -- name: poor
	if p24.left then
		return true
	end
	local v25 = p24.place
	local v26 = p24.of / 2
	return math.ceil(v26) < v25
end
function v_u_1.top(p27, p28, p29) -- name: top
	-- upvalues: (copy) v_u_2
	local v30 = p28 or v_u_2
	local v31
	if p29 == nil or p29 > 1 then
		v31 = v30.top
	else
		v31 = v30.firstTop
	end
	local v32 = not p27.left
	if v32 then
		if p27.place >= 1 then
			v32 = p27.place <= v31
		else
			v32 = false
		end
	end
	return v32
end
function v_u_1.move(p33, p34, p35, p36) -- name: move
	-- upvalues: (copy) v_u_2, (copy) v_u_1
	local v37 = p36 or v_u_2
	local v38 = not p35.left
	if v38 then
		v38 = p35.place == 1
	end
	if p33 < 1 then
		if not v38 then
			return p33, 0, nil
		end
		for _, v39 in v37.ladder or v_u_2.ladder do
			if (p35.kills or 0) < v39.kills then
				continue
			end
			return v39.tier, 0, "up"
		end
		return 1, 0, "up"
	elseif p35.first == true and (v38 and ((p35.kills or 0) >= v37.debutKills and p33 < v37.debutTier)) then
		return v37.debutTier, 0, "up"
	elseif v_u_1.top(p35, v37, p33) then
		if p33 < v37.tiers then
			return p33 + 1, 0, "up"
		else
			return p33, 0, nil
		end
	elseif v_u_1.poor(p35) then
		local v40 = p34 + 1
		if v40 < v37.poorInRow then
			return p33, v40, nil
		elseif p33 > 1 then
			return p33 - 1, 0, "down"
		else
			return p33, 0, nil
		end
	else
		return p33, 0, nil
	end
end
function v_u_1.apply(p41, p42, p43, p44) -- name: apply
	-- upvalues: (copy) v_u_1
	if p42.at <= p41.at then
		return nil
	end
	local v45 = p41.tier or p43
	if v45 == nil then
		return nil
	end
	local v46, v47, v48 = v_u_1.move(v45, p41.poor, p42, p44)
	p41.tier = v46
	p41.poor = v47
	p41.at = p42.at
	return v48
end
function v_u_1.view(p49, p50) -- name: view
	return p49 ~= nil and p49.tier ~= nil and {
		["tier"] = p49.tier,
		["poor"] = p49.poor,
		["moved"] = p50
	} or nil
end
function v_u_1.line(p51, p52) -- name: line
	if p51 == nil or p51.moved == nil then
		return nil
	end
	local v53 = string.format
	local v54
	if p51.moved == "up" then
		v54 = p52.up
	else
		v54 = p52.down
	end
	return v53(v54, p51.tier)
end
function v_u_1.lane(p55) -- name: lane
	return p55 < 1 and "tier0" or (p55 <= 1 and "rookie" or (p55 == 2 and "tier2" or "solo"))
end
function v_u_1.party(p56) -- name: party
	local v57 = nil
	for _, v58 in p56 do
		if v58 == nil or v57 ~= nil and v57 >= v58 then
			continue
		end
		v57 = v58
	end
	return v57
end
return v_u_1