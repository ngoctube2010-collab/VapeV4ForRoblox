local v_u_5 = {
	["before"] = function(p1, p2) -- name: before
		local v3 = p1.Priority or 100
		local v4 = p2.Priority or 100
		if v3 == v4 then
			return p1.Name < p2.Name
		else
			return v3 < v4
		end
	end
}
local function v_u_15(p_u_6) -- name: attempt
	local v11 = coroutine.create(function()
		-- upvalues: (copy) p_u_6
		local v7 = p_u_6
		local v8 = debug.traceback
		local v9, v10 = xpcall(v7, v8)
		if v9 then
			return v9, nil
		else
			return v9, tostring(v10)
		end
	end)
	local v12, v13, v14 = coroutine.resume(v11)
	if v12 then
		if coroutine.status(v11) == "dead" then
			if v13 == false then
				return "error", v14
			else
				return "ok", nil
			end
		else
			return "yielded", nil
		end
	else
		return "error", tostring(v13)
	end
end
local function v_u_17(p16) -- name: defaultSpawn
	task.spawn(p16)
end
function v_u_5.run(p18) -- name: run
	-- upvalues: (copy) v_u_17, (copy) v_u_5, (copy) v_u_15
	local v_u_19 = p18.label or "Loader"
	local v20 = p18.mode
	local v21 = p18.require or require
	local v22 = p18.spawn or v_u_17
	local v_u_23 = p18.report or warn
	local v24 = p18.clock
	local v25 = {}
	local v26 = {}
	local v_u_27 = {
		["registry"] = {},
		["ordered"] = {},
		["skipped"] = {},
		["failures"] = {},
		["timings"] = {}
	}
	local v28 = {}
	for _, v29 in p18.folders do
		for _, v30 in v29:GetChildren() do
			if v30:IsA("ModuleScript") then
				table.insert(v25, v30)
			else
				if not v30:IsA("Folder") then
					continue
				end
				for _, v31 in v30:GetChildren() do
					if not v31:IsA("ModuleScript") then
						continue
					end
					table.insert(v25, v31)
				end
			end
		end
	end
	for _, v32 in v25 do
		local v33 = not v24 and 0 or v24()
		local v34, v35 = pcall(v21, v32)
		local v36 = not v24 and 0 or (v24() - v33) * 1000
		if v34 then
			local v37, v38
			if type(v35) == "table" then
				local v39 = v35.Name
				if type(v39) == "string" then
					if v_u_27.registry[v35.Name] == nil then
						local v40 = v35.modes
						if v40 == nil and true or table.find(v40, v20) ~= nil then
							v_u_27.registry[v35.Name] = v35
							local v41 = v_u_27.ordered
							table.insert(v41, v35)
							v26[v35.Name] = v36
						else
							local v42 = v_u_27.skipped
							local v43 = v35.Name
							table.insert(v42, v43)
						end
					else
						local v44 = ("[%*] %*"):format(v_u_19, (("duplicate name %* in %*"):format(v35.Name, (v32:GetFullName()))))
						local v45 = v_u_27.failures
						table.insert(v45, v44)
						v_u_23(v44)
					end
				else
					v37 = ("[%*] %*"):format(v_u_19, (("%* must return a table with a string Name"):format((v32:GetFullName()))))
					v38 = v_u_27.failures
					table.insert(v38, v37)
					v_u_23(v37)
				end
			else
				v37 = ("[%*] %*"):format(v_u_19, (("%* must return a table with a string Name"):format((v32:GetFullName()))))
				v38 = v_u_27.failures
				table.insert(v38, v37)
				v_u_23(v37)
			end
		else
			local v46 = ("[%*] %*"):format(v_u_19, (("failed to load %*: %*"):format(v32:GetFullName(), v35)))
			local v47 = v_u_27.failures
			table.insert(v47, v46)
			v_u_23(v46)
		end
	end
	table.sort(v_u_27.ordered, v_u_5.before)
	if v24 then
		for _, v48 in v_u_27.ordered do
			local v49 = {
				["name"] = nil,
				["requireMs"] = nil,
				["initMs"] = 0,
				["startMs"] = 0,
				["name"] = v48.Name,
				["requireMs"] = v26[v48.Name] or 0
			}
			v28[v48.Name] = v49
			local v50 = v_u_27.timings
			table.insert(v50, v49)
		end
	end
	for _, v51 in v_u_27.ordered do
		local v52 = v51.init
		if not v52 then
			continue
		end
		local v53 = not v24 and 0 or v24()
		local v54, v55 = v_u_15(v52)
		local v56 = v28[v51.Name]
		if v56 then
			v56.initMs = not v24 and 0 or (v24() - v53) * 1000
		end
		if v54 == "error" then
			local v57 = ("[%*] %*"):format(v_u_19, (("%*.init failed: %*"):format(v51.Name, v55)))
			local v58 = v_u_27.failures
			table.insert(v58, v57)
			v_u_23(v57)
		else
			if v54 ~= "yielded" then
				continue
			end
			local v59 = ("[%*] %*"):format(v_u_19, (("%*.init yielded (init must not yield; move the wait to start)"):format(v51.Name)))
			local v60 = v_u_27.failures
			table.insert(v60, v59)
			v_u_23(v59)
		end
	end
	local v61 = p18.install
	if v61 then
		local v62 = debug.traceback
		local v63 = v_u_27.registry
		local v64, v65 = xpcall(v61, v62, v63)
		if not v64 then
			local v66 = ("[%*] %*"):format(v_u_19, (("install failed: %*"):format(v65)))
			local v67 = v_u_27.failures
			table.insert(v67, v66)
			v_u_23(v66)
		end
	end
	for _, v_u_68 in v_u_27.ordered do
		local v_u_69 = v_u_68.start
		if not v_u_69 then
			continue
		end
		local v70 = not v24 and 0 or v24()
		v22(function()
			-- upvalues: (copy) v_u_69, (copy) v_u_68, (copy) v_u_19, (copy) v_u_27, (copy) v_u_23
			local v71 = v_u_69
			local v72 = debug.traceback
			local v73, v74 = xpcall(v71, v72)
			if not v73 then
				local v75 = ("[%*] %*"):format(v_u_19, (("%*.start failed: %*"):format(v_u_68.Name, v74)))
				local v76 = v_u_27.failures
				table.insert(v76, v75)
				v_u_23(v75)
			end
		end)
		local v77 = v28[v_u_68.Name]
		if not v77 then
			continue
		end
		v77.startMs = not v24 and 0 or (v24() - v70) * 1000
	end
	return v_u_27
end
return v_u_5