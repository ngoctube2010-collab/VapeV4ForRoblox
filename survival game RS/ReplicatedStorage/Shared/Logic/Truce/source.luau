local v_u_1 = require("../Config/Truce")
local v2 = {}
local v_u_3 = {
	["press"] = true,
	["equip"] = true,
	["attack"] = true,
	["throw"] = true,
	["slide"] = true,
	["chest"] = true,
	["died"] = true,
	["frozen"] = true,
	["bot"] = true
}
local v_u_4 = {
	["equip"] = true,
	["died"] = true
}
local v_u_5 = {
	["attack"] = true,
	["draw"] = true,
	["throw"] = true,
	["slide"] = true,
	["sprint"] = true,
	["hold"] = true
}
function v2.request(p6) -- name: request
	if type(p6) == "boolean" then
		return p6
	else
		return nil
	end
end
function v2.canRaise(p7) -- name: canRaise
	-- upvalues: (copy) v_u_1
	if p7.alive then
		if p7.frozen then
			return false, "Frozen"
		elseif p7.phase == nil or v_u_1.phases[p7.phase] ~= true then
			return false, "Phase"
		elseif p7.contestant then
			return true, nil
		else
			return false, "NotFound"
		end
	else
		return false, "Dead"
	end
end
function v2.lowers(p8) -- name: lowers
	-- upvalues: (copy) v_u_3
	return v_u_3[p8] == true
end
function v2.restores(p9) -- name: restores
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v10
	if v_u_3[p9] == true then
		v10 = not v_u_4[p9]
	else
		v10 = false
	end
	return v10
end
function v2.blocks(p11) -- name: blocks
	-- upvalues: (copy) v_u_5
	return v_u_5[p11] == true
end
return v2