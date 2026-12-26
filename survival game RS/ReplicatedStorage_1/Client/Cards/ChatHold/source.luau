local v_u_1 = game:GetService("StarterGui")
local v_u_2 = game:GetService("TextChatService")
local v_u_3 = {
	["classes"] = table.freeze({ "ChatWindowConfiguration", "ChatInputBarConfiguration" })
}
local v_u_4 = {}
local v_u_5 = {}
local function v_u_9() -- name: wanted
	-- upvalues: (copy) v_u_4
	local v6 = {}
	for _, v7 in v_u_4 do
		for v8 in v7 do
			v6[v8] = true
		end
	end
	return v6
end
local v_u_10 = nil
local function v_u_18(p11) -- name: holdList
	-- upvalues: (ref) v_u_10, (copy) v_u_1
	if p11 then
		if v_u_10 ~= nil then
			return
		end
		local function v12()
			-- upvalues: (ref) v_u_1
			return v_u_1:GetCoreGuiEnabled(Enum.CoreGuiType.PlayerList)
		end
		local v13, v14 = pcall(v12)
		if v13 then
			v13 = v14 == true
		end
		v_u_10 = v13
		if v_u_10 then
			local function v15()
				-- upvalues: (ref) v_u_1
				v_u_1:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, false)
			end
			pcall(v15)
			return
		end
	elseif v_u_10 ~= nil then
		local v16 = v_u_10
		v_u_10 = nil
		if v16 then
			local function v17()
				-- upvalues: (ref) v_u_1
				v_u_1:SetCoreGuiEnabled(Enum.CoreGuiType.PlayerList, true)
			end
			pcall(v17)
		end
	end
end
local function v_u_28() -- name: apply
	-- upvalues: (copy) v_u_9, (copy) v_u_18, (copy) v_u_5, (copy) v_u_3, (copy) v_u_2
	local v19 = v_u_9()
	v_u_18(next(v19) ~= nil)
	for v_u_20, v_u_21 in v_u_5 do
		if v19[v_u_20.ClassName] then
			continue
		end
		v_u_5[v_u_20] = nil
		pcall(function()
			-- upvalues: (copy) v_u_20, (copy) v_u_21
			v_u_20.Enabled = v_u_21
		end)
	end
	for _, v_u_22 in v_u_3.classes do
		local v_u_23
		if v19[v_u_22] then
			local function v24()
				-- upvalues: (ref) v_u_2, (copy) v_u_22
				return v_u_2:FindFirstChildOfClass(v_u_22)
			end
			local v25
			v25, v_u_23 = pcall(v24)
			if not v25 then
				v_u_23 = nil
			end
		else
			v_u_23 = nil
		end
		if not v_u_23 then
			continue
		end
		local function v27()
			-- upvalues: (copy) v_u_23, (ref) v_u_5
			local v26 = v_u_23
			if v_u_5[v_u_23] == nil then
				v_u_5[v_u_23] = v26.Enabled == true
			end
			v26.Enabled = false
		end
		pcall(v27)
	end
end
function v_u_3.hide(p29, p30) -- name: hide
	-- upvalues: (copy) v_u_3, (copy) v_u_4, (copy) v_u_28
	local v31 = {}
	for _, v32 in p30 or v_u_3.classes do
		v31[v32] = true
	end
	v_u_4[p29] = v31
	v_u_28()
end
function v_u_3.release(p33) -- name: release
	-- upvalues: (copy) v_u_4, (copy) v_u_28
	if v_u_4[p33] ~= nil then
		v_u_4[p33] = nil
		v_u_28()
	end
end
function v_u_3.held(p34) -- name: held
	-- upvalues: (copy) v_u_4
	if p34 == nil then
		for _, v35 in v_u_4 do
			if next(v35) == nil then
				continue
			end
			return true
		end
		return false
	end
	local v36 = v_u_4[p34]
	local v37
	if v36 == nil then
		v37 = false
	else
		v37 = next(v36) ~= nil
	end
	return v37
end
function v_u_3.rect(p_u_38) -- name: rect
	-- upvalues: (copy) v_u_2
	local function v39()
		-- upvalues: (ref) v_u_2, (copy) p_u_38
		return v_u_2:FindFirstChildOfClass(p_u_38)
	end
	local v40, v_u_41 = pcall(v39)
	if not v40 then
		v_u_41 = nil
	end
	if v_u_41 == nil then
		return nil
	end
	local v42, v43 = pcall(function()
		-- upvalues: (copy) v_u_41
		return v_u_41.Enabled == true
	end)
	if v42 and not v43 then
		return nil
	end
	local v45, v46, v47 = pcall(function()
		-- upvalues: (copy) v_u_41
		local v44 = v_u_41
		return v44.AbsolutePosition, v44.AbsoluteSize
	end)
	return v45 and (typeof(v46) == "Vector2" and typeof(v47) == "Vector2") and {
		["x"] = v46.X,
		["y"] = v46.Y,
		["w"] = v47.X,
		["h"] = v47.Y
	} or false
end
return v_u_3