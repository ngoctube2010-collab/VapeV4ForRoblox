local v_u_1 = game:GetService("ContextActionService")
local v2 = {}
local v_u_3 = Enum.ContextActionPriority.High.Value + 100
local v_u_4 = {
	Enum.UserInputType.MouseButton1,
	Enum.UserInputType.MouseButton2,
	Enum.KeyCode.ButtonA,
	Enum.KeyCode.ButtonB,
	Enum.KeyCode.ButtonR2,
	Enum.KeyCode.ButtonL2,
	Enum.KeyCode.Tab
}
local v_u_5 = {}
local v_u_6 = false
local v_u_7 = {}
local function v_u_13(_, p8, p9) -- name: sink
	-- upvalues: (copy) v_u_7
	local v10 = p9.UserInputType
	local v11
	if v10 == Enum.UserInputType.MouseButton1 or v10 == Enum.UserInputType.MouseButton2 then
		v11 = tostring(v10)
	else
		local v12 = p9.KeyCode
		v11 = tostring(v12)
	end
	if p8 == Enum.UserInputState.Begin then
		v_u_7[v11] = true
		return Enum.ContextActionResult.Sink
	end
	if not v_u_7[v11] then
		return Enum.ContextActionResult.Pass
	end
	if p8 == Enum.UserInputState.End or p8 == Enum.UserInputState.Cancel then
		v_u_7[v11] = nil
	end
	return Enum.ContextActionResult.Sink
end
local function v_u_20() -- name: sync
	-- upvalues: (copy) v_u_5, (ref) v_u_6, (copy) v_u_7, (copy) v_u_1, (copy) v_u_13, (copy) v_u_3, (copy) v_u_4
	local v14 = next(v_u_5) ~= nil
	if v14 == v_u_6 then
		return
	elseif v14 then
		local v15 = v_u_7
		table.clear(v15)
		local function v17()
			-- upvalues: (ref) v_u_1, (ref) v_u_13, (ref) v_u_3, (ref) v_u_4
			local v16 = v_u_4
			v_u_1:BindActionAtPriority("SgMenuSink", v_u_13, false, v_u_3, table.unpack(v16))
		end
		v_u_6 = pcall(v17)
	else
		v_u_6 = false
		local v18 = v_u_7
		table.clear(v18)
		local function v19()
			-- upvalues: (ref) v_u_1
			v_u_1:UnbindAction("SgMenuSink")
		end
		pcall(v19)
	end
end
function v2.hold(p21, p22) -- name: hold
	-- upvalues: (copy) v_u_5, (copy) v_u_20
	if p22 then
		v_u_5[p21] = true
	else
		v_u_5[p21] = nil
	end
	v_u_20()
end
function v2.closes(p23) -- name: closes
	return p23.KeyCode == Enum.KeyCode.Tab
end
function v2.active() -- name: active
	-- upvalues: (ref) v_u_6
	return v_u_6
end
return v2