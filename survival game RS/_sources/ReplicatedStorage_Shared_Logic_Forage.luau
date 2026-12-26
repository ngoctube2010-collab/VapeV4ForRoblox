local v_u_1 = require("../Config/Items")
require("../Types/Roles")
local v2 = require("../Config/Roles")
require("./Rng")
local v_u_3 = v2.forage
local v_u_4 = {}
local v_u_5 = {
	["live"] = true,
	["countdown"] = true
}
local v_u_6 = {
	["fire"] = true,
	["venom"] = true,
	["bleed"] = true
}
local v_u_7 = {
	["nothing"] = "NOTHING HERE",
	["Cap"] = "FORAGED OUT",
	["Done"] = "FORAGED ALREADY",
	["TooFar"] = "TOO FAR",
	["Blocked"] = "BLOCKED",
	["Cancelled"] = "STOPPED",
	["Frozen"] = "NOT YET",
	["Dead"] = "NOT NOW",
	["NotAllowed"] = "NOT YET",
	["NotFound"] = "GONE"
}
function v_u_4.kindOf(p8) -- name: kindOf
	return p8 == "bush" and "bush" or (p8 == "tree" and "tree" or nil)
end
function v_u_4.allowed(p9, p10) -- name: allowed
	local v11 = p9.forage
	if v11 == nil then
		return false
	elseif p10 == "tree" then
		return v11.tree == true
	elseif p10 == "bush" then
		return v11.bush == true
	else
		return v11.bush == true and true or v11.tree == true
	end
end
function v_u_4.cap(p12) -- name: cap
	local v13 = p12.forage
	if v13 then
		local v14 = v13.cap
		if type(v14) == "number" then
			return v13.cap
		end
	end
	return 0
end
function v_u_4.check(p15) -- name: check
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_3
	if v_u_4.allowed(p15.perks, nil) then
		if p15.alive then
			if p15.frozen or not v_u_5[p15.phase] then
				return false, "Frozen"
			else
				local v16 = v_u_4.kindOf(p15.kind)
				if v16 == nil then
					return false, "NotFound"
				elseif v_u_4.allowed(p15.perks, v16) then
					local v17 = p15.distance
					if v17 == nil or (v17 ~= v17 or v_u_3.reach + v_u_3.slack < v17) then
						return false, "TooFar"
					elseif p15.sees == true then
						if p15.done then
							return false, "Done"
						elseif p15.count >= v_u_4.cap(p15.perks) then
							return false, "Cap"
						elseif p15.since < v_u_3.gapS then
							return false, "TooFast"
						else
							return true, nil
						end
					else
						return false, "Blocked"
					end
				else
					return false, "NotAllowed"
				end
			end
		else
			return false, "Dead"
		end
	else
		return false, "NotAllowed"
	end
end
function v_u_4.roll(p18, p19) -- name: roll
	-- upvalues: (copy) v_u_3
	local v20 = p18:next()
	local v21 = nil
	local v22 = 0
	local v23
	if p19 == "tree" then
		v23 = v_u_3.tree
	else
		v23 = v_u_3.bush
	end
	for _, v24 in v23 do
		v22 = v22 + v24.p
		if v20 >= v22 then
			continue
		end
		v21 = {
			["item"] = v24.item,
			["count"] = v24.count
		}
	end
	if v21 == nil then
		return nil
	else
		return p18:next() < 1 / v_u_3.goldenOneIn and {
			["item"] = "golden_apple",
			["count"] = 1,
			["golden"] = true
		} or v21
	end
end
function v_u_4.expected(p25) -- name: expected
	-- upvalues: (copy) v_u_3, (copy) v_u_1
	local v26 = 0
	local v27
	if p25 == "tree" then
		v27 = v_u_3.tree
	else
		v27 = v_u_3.bush
	end
	for _, v28 in v27 do
		local v29 = v28.p * v28.count
		local v30 = v28.item
		local v31 = v_u_1.def(v30)
		local v32
		if v31 then
			v32 = v31.food
		else
			v32 = nil
		end
		v26 = v26 + v29 * (v32 == nil and 0 or v32.heal + (not v32.regen and 0 or v32.regen.perS * v32.regen.seconds))
	end
	return v26
end
function v_u_4.cancels(p33) -- name: cancels
	-- upvalues: (copy) v_u_6
	local v34
	if type(p33) == "string" then
		v34 = not v_u_6[p33]
	else
		v34 = false
	end
	return v34
end
function v_u_4.toast(p35, p36) -- name: toast
	-- upvalues: (copy) v_u_7, (copy) v_u_1
	if p36 ~= nil then
		return v_u_7[p36]
	end
	if p35 == nil then
		return "NOTHING HERE"
	end
	local v37 = v_u_1.def(p35.item)
	local v38
	if v37 then
		v38 = v37.name
	else
		v38 = string.upper(p35.item)
	end
	return ("+%* %*"):format(p35.count, v38)
end
return v_u_4