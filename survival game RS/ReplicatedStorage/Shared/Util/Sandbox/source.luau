local v_u_1 = game:GetService("RunService")
local v_u_2 = game:GetService("Workspace")
local v_u_3 = {
	[10774025360] = true
}
local v_u_4 = {
	["SURVIVAL_UNIVERSE"] = 10777148863,
	["UNIVERSES"] = table.freeze(table.clone(v_u_3)),
	["STORE_PREFIX"] = "SGTEST_",
	["DEV_ATTRIBUTE"] = "DevSandbox"
}
local v_u_5 = nil
local function v_u_6() -- name: inStudio
	-- upvalues: (copy) v_u_1
	return v_u_1:IsStudio()
end
function v_u_4.universe() -- name: universe
	-- upvalues: (ref) v_u_5, (copy) v_u_1, (copy) v_u_2, (copy) v_u_4, (copy) v_u_3
	local v7 = v_u_5
	if v7 == false then
		return nil
	end
	if type(v7) == "number" then
		return v7
	end
	local v8 = nil
	local v9
	if v_u_1:IsStudio() then
		local function v10()
			-- upvalues: (ref) v_u_2, (ref) v_u_4
			return v_u_2:GetAttribute(v_u_4.DEV_ATTRIBUTE)
		end
		local v11
		v11, v9 = pcall(v10)
		if v11 then
			if v9 == true then
				v9 = 10774025360
			else
				local v12
				if type(v9) == "number" and (v9 ~= 0 and v9 ~= 10777148863) then
					v12 = v_u_3[v9] == true
				else
					v12 = false
				end
				if not v12 then
					v9 = nil
				end
			end
		else
			v9 = nil
		end
	else
		local v13
		v13, v9 = pcall(function()
			return game.GameId
		end)
		if v13 then
			local v14
			if type(v9) == "number" and (v9 ~= 0 and v9 ~= 10777148863) then
				v14 = v_u_3[v9] == true
			else
				v14 = false
			end
			if not v14 then
				v9 = v8
			end
		else
			v9 = v8
		end
	end
	local v15
	if v9 == nil then
		v15 = false
	else
		v15 = v9
	end
	v_u_5 = v15
	return v9
end
function v_u_4.live() -- name: live
	-- upvalues: (copy) v_u_4
	return v_u_4.universe() ~= nil
end
function v_u_4.studio() -- name: studio
	-- upvalues: (copy) v_u_1, (copy) v_u_4
	return v_u_1:IsStudio() or v_u_4.live()
end
function v_u_4.stubs() -- name: stubs
	-- upvalues: (copy) v_u_6
	return v_u_6()
end
function v_u_4.storeName(p16) -- name: storeName
	-- upvalues: (copy) v_u_4
	if v_u_4.live() then
		return v_u_4.STORE_PREFIX .. p16
	else
		return p16
	end
end
return v_u_4