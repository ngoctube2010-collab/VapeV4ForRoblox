require("./Bracket")
local v_u_1 = {
	["KINDS"] = table.freeze({ "computer", "touch", "console" }),
	["START"] = 2
}
local v_u_2 = {
	["computer"] = "computer",
	["touch"] = "touch",
	["console"] = "console"
}
function v_u_1.kind(p3) -- name: kind
	-- upvalues: (copy) v_u_2
	if type(p3) == "string" then
		return v_u_2[p3]
	else
		return nil
	end
end
function v_u_1.classify(p4) -- name: classify
	return p4.tenFoot == true and "console" or (p4.keyboard == true and p4.mouse == true and "computer" or (p4.touch == true and "touch" or "console"))
end
function v_u_1.due(p5, p6) -- name: due
	local v7
	if p6 == "computer" and p5 ~= nil then
		v7 = p5.start == nil
	else
		v7 = false
	end
	return v7
end
function v_u_1.seed(p8, p9, p10) -- name: seed
	-- upvalues: (copy) v_u_1
	if p8 == nil then
		return nil
	end
	if p9 ~= "computer" then
		return p8
	end
	local v11 = p10 or v_u_1.START
	local v12 = math.floor(v11)
	local v13 = math.clamp(v12, 1, 3)
	return math.max(p8, v13)
end
function v_u_1.apply(p14, p15, p16, p17) -- name: apply
	-- upvalues: (copy) v_u_1
	if p14.start ~= nil then
		return nil, false
	end
	local v18 = p17 or v_u_1.START
	local v19 = math.floor(v18)
	local v20 = math.clamp(v19, 1, 3)
	if p14.tier == nil then
		if p15 == nil then
			return nil, false
		end
		p14.tier = math.max(p15, v20)
		p14.poor = 0
		p14.start = "seeded"
		return "seeded", false
	end
	if p14.tier >= v20 then
		p14.start = "kept"
		return "kept", false
	end
	p14.tier = v20
	p14.poor = 0
	local v21 = p16 and "seeded" or "lifted"
	p14.start = v21
	return v21, true
end
function v_u_1.admin(p22) -- name: admin
	p22.start = "admin"
end
return v_u_1