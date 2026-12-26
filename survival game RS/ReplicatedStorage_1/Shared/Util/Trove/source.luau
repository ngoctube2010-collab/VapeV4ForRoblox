local v_u_1 = {}
v_u_1.__index = v_u_1
local function v_u_9(p2) -- name: cleanup
	local v3 = typeof(p2)
	if v3 == "function" then
		p2()
	elseif v3 == "thread" then
		if coroutine.status(p2) ~= "dead" then
			if task then
				local v4 = task.cancel
				pcall(v4, p2)
			else
				local v5 = coroutine.close
				pcall(v5, p2)
			end
		end
	else
		if v3 == "RBXScriptConnection" then
			p2:Disconnect()
			return
		end
		if v3 == "Instance" then
			p2:Destroy()
			return
		end
		if v3 == "table" then
			local v6 = p2.Destroy
			if type(v6) == "function" then
				p2:Destroy()
				return
			end
			local v7 = p2.Disconnect
			if type(v7) == "function" then
				p2:Disconnect()
				return
			end
			local v8 = p2.Clean
			if type(v8) == "function" then
				p2:Clean()
			end
		end
	end
end
function v_u_1.new() -- name: new
	-- upvalues: (copy) v_u_1
	local v10 = v_u_1
	return setmetatable({
		["_items"] = {}
	}, v10)
end
function v_u_1.Add(p11, p12) -- name: Add
	local v13 = p11._items
	table.insert(v13, p12)
	return p12
end
local v_u_14 = nil
function v_u_1.setConnectHook(p15) -- name: setConnectHook
	-- upvalues: (ref) v_u_14
	v_u_14 = p15
end
function v_u_1.Connect(p16, p17, p18) -- name: Connect
	-- upvalues: (ref) v_u_14, (copy) v_u_1
	local v19 = v_u_14
	if v19 then
		p18 = v19(p17, p18)
	end
	return v_u_1.Add(p16, p17:Connect(p18))
end
function v_u_1.Extend(p20) -- name: Extend
	-- upvalues: (copy) v_u_1
	return v_u_1.Add(p20, v_u_1.new())
end
function v_u_1.Clean(p21) -- name: Clean
	-- upvalues: (copy) v_u_9
	local v22 = p21._items
	p21._items = {}
	for v23 = #v22, 1, -1 do
		v_u_9(v22[v23])
	end
end
v_u_1.Destroy = v_u_1.Clean
return v_u_1