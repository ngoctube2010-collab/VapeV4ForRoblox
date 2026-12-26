local v_u_1 = {}
v_u_1.__index = v_u_1
local v_u_3 = not task and function(p2, ...)
	p2(...)
	return nil
end or task.spawn
function v_u_1.new() -- name: new
	-- upvalues: (copy) v_u_1
	local v4 = v_u_1
	return setmetatable({
		["_handlers"] = {}
	}, v4)
end
function v_u_1.Connect(p_u_5, p6) -- name: Connect
	local v9 = {
		["Connected"] = true,
		["_handler"] = nil,
		["Disconnect"] = nil,
		["_handler"] = p6,
		["Disconnect"] = function(p7) -- name: Disconnect
			-- upvalues: (copy) p_u_5
			if p7.Connected then
				p7.Connected = false
				local v8 = table.find(p_u_5._handlers, p7)
				if v8 then
					table.remove(p_u_5._handlers, v8)
				end
			end
		end
	}
	local v10 = p_u_5._handlers
	table.insert(v10, v9)
	return v9
end
function v_u_1.Once(p11, p_u_12) -- name: Once
	-- upvalues: (copy) v_u_1
	local v_u_13 = nil
	v_u_13 = v_u_1.Connect(p11, function(...)
		-- upvalues: (ref) v_u_13, (copy) p_u_12
		v_u_13:Disconnect()
		p_u_12(...)
	end)
	return v_u_13
end
function v_u_1.Fire(p14, ...) -- name: Fire
	-- upvalues: (copy) v_u_3
	for _, v15 in table.clone(p14._handlers) do
		if not v15.Connected then
			continue
		end
		v_u_3(v15._handler, ...)
	end
end
function v_u_1.Wait(p16) -- name: Wait
	-- upvalues: (copy) v_u_1
	local v17 = coroutine.isyieldable()
	assert(v17, "Signal:Wait must be called from a yieldable thread")
	local v_u_18 = coroutine.running()
	v_u_1.Once(p16, function(...)
		-- upvalues: (copy) v_u_18
		if task then
			task.spawn(v_u_18, ...)
		else
			coroutine.resume(v_u_18, ...)
		end
	end)
	return coroutine.yield()
end
function v_u_1.DisconnectAll(p19) -- name: DisconnectAll
	for _, v20 in table.clone(p19._handlers) do
		v20:Disconnect()
	end
end
v_u_1.Destroy = v_u_1.DisconnectAll
return v_u_1