local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Logic.ClanUi)
local v_u_3 = {}
local v_u_4 = Color3.new(1, 1, 1)
function v_u_3.ink(p5) -- name: ink
	-- upvalues: (copy) v_u_2
	return v_u_2.ink(p5)
end
function v_u_3.sequence(p6) -- name: sequence
	-- upvalues: (copy) v_u_2
	local v7, v8 = v_u_2.gradient(p6)
	if v7 == nil then
		return nil, 0
	end
	local v9 = {}
	for _, v10 in v7 do
		local v11 = ColorSequenceKeypoint.new
		local v12 = v10.at
		local v13 = Color3.fromHex
		local v14 = v10.hex
		table.insert(v9, v11(v12, v13(v14)))
	end
	return ColorSequence.new(v9), v8
end
function v_u_3.rich(p15, p16, p17) -- name: rich
	-- upvalues: (copy) v_u_2
	return v_u_2.rich(p15, p16, p17)
end
function v_u_3.paint(p18, p19) -- name: paint
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v20 = p18:FindFirstChild("ClanGradient")
	local v21, v22 = v_u_3.sequence(p19)
	if v21 then
		p18.TextColor3 = v_u_4
		if not (v20 and v20:IsA("UIGradient")) then
			v20 = nil
		end
		if v20 == nil then
			v20 = Instance.new("UIGradient")
			v20.Name = "ClanGradient"
			v20.Parent = p18
		end
		v20.Color = v21
		v20.Rotation = v22
	else
		p18.TextColor3 = Color3.fromHex(v_u_3.ink(p19))
		if v20 then
			v20:Destroy()
		end
	end
end
return v_u_3