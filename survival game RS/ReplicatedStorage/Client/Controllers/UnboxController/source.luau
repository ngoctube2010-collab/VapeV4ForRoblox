local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("TextChatService")
local v_u_3 = require(v1.Shared.Net.Remotes)
local v_u_4 = require(v1.Shared.Util.Sandbox)
local v_u_5 = require(v1.Shared.Logic.Unbox)
local v_u_6 = {
	["Name"] = "UnboxController",
	["Priority"] = 18
}
local v_u_7 = { "RBXGeneral", "RBXSystem" }
local v_u_8 = {}
local function v_u_12() -- name: channel
	-- upvalues: (copy) v_u_2, (copy) v_u_7
	local v9 = v_u_2:FindFirstChild("TextChannels")
	if v9 == nil then
		return nil
	end
	for _, v10 in v_u_7 do
		local v11 = v9:FindFirstChild(v10)
		if not (v11 and v11:IsA("TextChannel")) then
			continue
		end
		return v11
	end
	return nil
end
local function v_u_19(p13) -- name: onNews
	-- upvalues: (copy) v_u_5, (copy) v_u_12, (copy) v_u_8
	local v14 = v_u_5.readNews(p13)
	local v_u_15
	if v14 then
		v_u_15 = v_u_5.line(v14)
	else
		v_u_15 = nil
	end
	if v_u_15 ~= nil then
		local v_u_16 = v_u_12()
		local v17 = {
			["line"] = nil,
			["channel"] = nil,
			["line"] = v_u_15
		}
		if v_u_16 and pcall(function()
			-- upvalues: (copy) v_u_16, (copy) v_u_15
			v_u_16:DisplaySystemMessage(v_u_15)
		end) then
			v17.channel = v_u_16.Name
		end
		local v18 = v_u_8
		table.insert(v18, v17)
		while #v_u_8 > 20 do
			table.remove(v_u_8, 1)
		end
	end
end
function v_u_6.init() -- name: init end
function v_u_6.start() -- name: start
	-- upvalues: (copy) v_u_3, (copy) v_u_19
	v_u_3.onClient("UnboxNews", v_u_19)
end
function v_u_6.devNews(p20, p21) -- name: devNews
	-- upvalues: (copy) v_u_4, (copy) v_u_19, (copy) v_u_6
	if not v_u_4.studio() then
		return nil
	end
	v_u_19({
		["name"] = type(p20) ~= "string" and "THE SNOWMAN FAN" or p20,
		["role"] = type(p21) ~= "string" and "snowman" or p21
	})
	return v_u_6.devState()
end
function v_u_6.devState() -- name: devState
	-- upvalues: (copy) v_u_4, (copy) v_u_8
	return v_u_4.studio() and {
		["written"] = table.clone(v_u_8)
	} or nil
end
return v_u_6