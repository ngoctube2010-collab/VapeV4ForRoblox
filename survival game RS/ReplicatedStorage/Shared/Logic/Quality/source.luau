local v_u_1 = {}
local v_u_2 = {
	["Potato"] = "Potato",
	["Low"] = "Low",
	["Mid"] = "Mid",
	["High"] = "High"
}
function v_u_1.choice(p3) -- name: choice
	-- upvalues: (copy) v_u_2
	local v4
	if type(p3) == "string" then
		v4 = v_u_2[p3]
	else
		v4 = nil
	end
	return v4 or "Auto"
end
function v_u_1.phone(p5, p6, p7) -- name: phone
	if p5 then
		p7 = not p6 or p7
	end
	return p7
end
function v_u_1.potato(p8) -- name: potato
	-- upvalues: (copy) v_u_1
	return v_u_1.choice(p8) == "Potato"
end
function v_u_1.tier(p9, p10) -- name: tier
	-- upvalues: (copy) v_u_1
	local v11 = v_u_1.choice(p9)
	return v11 == "Auto" and (p10 and "Mid" or "High") or v11
end
function v_u_1.nature(p12, p13, p14) -- name: nature
	-- upvalues: (copy) v_u_1
	local v15 = v_u_1.choice(p12)
	return v15 == "Auto" and (p13 and p13 >= 1 and (p13 <= 3 and "Low" or (p13 <= 7 and "Mid" or "High")) or (p14 and "Low" or "Mid")) or v15
end
function v_u_1.dress(p16, p17, p18) -- name: dress
	-- upvalues: (copy) v_u_1
	return not p18 and "High" or v_u_1.nature(p16, p17, p18)
end
function v_u_1.key(p19) -- name: key
	-- upvalues: (copy) v_u_1
	return v_u_1.choice(p19)
end
function v_u_1.low(p20, p21) -- name: low
	-- upvalues: (copy) v_u_1
	local v22 = v_u_1.choice(p20)
	return p21 or (v22 == "Low" and true or v22 == "Potato")
end
function v_u_1.base(p23) -- name: base
	return p23 == "Potato" and "Low" or p23
end
return v_u_1