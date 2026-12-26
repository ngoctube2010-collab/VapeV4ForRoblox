local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("UserInputService")
local v_u_4 = require(v2.Shared.Logic.BracketDevice)
local v_u_5 = require(v2.Shared.Net.Remotes)
local v_u_6 = require(script.Parent.Parent.Input.Preview)
local v_u_7 = {
	["Name"] = "DeviceController",
	["Priority"] = 13
}
local v_u_8 = nil
function v_u_7.kind() -- name: kind
	-- upvalues: (copy) v_u_6, (copy) v_u_1, (copy) v_u_4, (copy) v_u_3
	if v_u_6.touch() then
		return "touch"
	end
	local function v9()
		-- upvalues: (ref) v_u_1
		return v_u_1:IsTenFootInterface()
	end
	local v10, v11 = pcall(v9)
	local v12 = v_u_4.classify
	local v13 = {
		["keyboard"] = v_u_3.KeyboardEnabled,
		["mouse"] = v_u_3.MouseEnabled,
		["touch"] = v_u_3.TouchEnabled
	}
	if v10 then
		v10 = v11 == true
	end
	v13.tenFoot = v10
	return v12(v13)
end
function v_u_7.sent() -- name: sent
	-- upvalues: (ref) v_u_8
	return v_u_8
end
function v_u_7.init() -- name: init end
function v_u_7.start() -- name: start
	-- upvalues: (ref) v_u_8, (copy) v_u_7, (copy) v_u_5
	if v_u_8 == nil then
		local v14 = v_u_7.kind()
		v_u_8 = v14
		v_u_5.fire("DeviceReport", v14)
	end
end
return v_u_7