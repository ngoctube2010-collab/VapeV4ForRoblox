local v_u_1 = game:GetService("Players")
local v_u_2 = require(script.Parent.Create)
local v_u_3 = require(script.Parent.Scale)
local v_u_4 = require(script.Parent.Theme)
local v_u_5 = {}
local v_u_6 = {}
local v_u_7 = {}
local v_u_8 = nil
local v_u_9 = false
function v_u_5.cover(p10) -- name: cover
	p10.IgnoreGuiInset = true
	p10.ScreenInsets = Enum.ScreenInsets.None
	p10.ClipToDeviceSafeArea = false
end
local function v_u_20(p11) -- name: mount
	-- upvalues: (ref) v_u_8, (copy) v_u_1, (copy) v_u_7, (ref) v_u_9
	if v_u_8 then
		p11.Parent = v_u_8
		return
	else
		local v_u_12 = v_u_1.LocalPlayer
		if v_u_12 == nil then
			return
		else
			local v13 = v_u_12:FindFirstChildOfClass("PlayerGui")
			if v13 then
				v_u_8 = v13
				for _, v14 in v_u_7 do
					v14.Parent = v13
				end
				local v15 = v_u_7
				table.clear(v15)
				p11.Parent = v13
			else
				local v16 = v_u_7
				table.insert(v16, p11)
				if not v_u_9 then
					v_u_9 = true
					task.spawn(function()
						-- upvalues: (copy) v_u_12, (ref) v_u_8, (ref) v_u_7
						local v17 = v_u_12:WaitForChild("PlayerGui")
						v_u_8 = v17
						for _, v18 in v_u_7 do
							v18.Parent = v17
						end
						local v19 = v_u_7
						table.clear(v19)
					end)
				end
			end
		end
	end
end
function v_u_5.playerGui() -- name: playerGui
	-- upvalues: (ref) v_u_8
	return v_u_8
end
function v_u_5.layer(p21) -- name: layer
	-- upvalues: (copy) v_u_6, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_20
	local v22 = v_u_6[p21]
	if v22 then
		return v22
	end
	local v23 = Instance.new("ScreenGui")
	v23.Name = p21
	v23.DisplayOrder = v_u_4.Layer[p21]
	v23.ResetOnSpawn = false
	v23.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	v_u_5.cover(v23)
	local v24 = v_u_2.frame({
		["Name"] = "Root",
		["Size"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v23
	})
	v_u_3.attach(v24)
	local v25 = v_u_2.frame({
		["Name"] = "Safe",
		["Size"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v24
	})
	v_u_3.padding().Parent = v25
	local v26 = {
		["name"] = p21,
		["gui"] = v23,
		["root"] = v24,
		["safe"] = v25
	}
	v_u_6[p21] = v26
	v_u_20(v23)
	return v26
end
return v_u_5