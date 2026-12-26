local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Combat)
local v_u_3 = {
	["TAG"] = v2.leaves.tag
}
local v_u_4 = v2.leaves.sightNear
function v_u_3.is(p5) -- name: is
	-- upvalues: (copy) v_u_3
	return p5:HasTag(v_u_3.TAG)
end
function v_u_3.group(p6) -- name: group
	-- upvalues: (copy) v_u_3
	local v7 = { p6 }
	local v8 = p6.Parent
	if v8 == nil then
		return v7
	end
	for _, v9 in v8:GetChildren() do
		if v9 == p6 or not v9:HasTag(v_u_3.TAG) then
			continue
		end
		table.insert(v7, v9)
	end
	return v7
end
function v_u_3.open(p10, p11, p12, p13) -- name: open
	-- upvalues: (copy) v_u_4
	if (p11 - p12).Magnitude <= v_u_4 then
		return true
	end
	if p13 == nil or p13 == "" then
		return false
	end
	local v14 = p10.Parent
	for _ = 1, 3 do
		if v14 == nil then
			return false
		end
		if v14:HasTag("ClimbTree") then
			return v14:GetAttribute("ClimbId") == p13
		end
		v14 = v14.Parent
	end
	return false
end
return table.freeze(v_u_3)