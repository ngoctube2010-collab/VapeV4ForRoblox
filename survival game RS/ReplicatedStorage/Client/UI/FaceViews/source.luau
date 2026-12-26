local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.BotLooks)
local v3 = {}
local v_u_4 = v2.face
local v_u_5 = {}
function v3.key(p6) -- name: key
	return ("sgface://%*"):format(p6)
end
function v3.register(p7, p8) -- name: register
	-- upvalues: (copy) v_u_5
	v_u_5[p7] = p8
end
function v3.has(p9) -- name: has
	-- upvalues: (copy) v_u_5
	local v10 = v_u_5[p9]
	local v11
	if v10 == nil then
		v11 = false
	else
		v11 = v10.Parent ~= nil
	end
	return v11
end
local function v_u_32(p12, p13) -- name: frame
	-- upvalues: (copy) v_u_4
	local v14 = p13.CFrame
	local v15 = v14.Position
	local v16 = v_u_4.aim
	local v17 = v15 + Vector3.new(0, v16, 0)
	local v18 = v14.LookVector
	local v19 = v18.X
	local v20 = v18.Z
	local v21 = Vector3.new(v19, 0, v20)
	local v22 = v21.Magnitude < 0.001 and Vector3.new(0, 0, -1) or v21
	local v23 = CFrame.Angles
	local v24 = v_u_4.yaw
	local v25 = v23(0, math.rad(v24), 0) * v22.Unit
	local v26 = v_u_4.pitch
	local v27 = math.rad(v26)
	local v28 = math.sin(v27)
	local v29 = v_u_4.pitch
	local v30 = math.rad(v29)
	local v31 = v17 + (v25 * math.cos(v30) + Vector3.new(0, v28, 0)) * v_u_4.distance
	p12.FieldOfView = v_u_4.fov
	p12.CFrame = CFrame.lookAt(v31, v17)
end
local function v_u_45(p33, p34, p35) -- name: build
	-- upvalues: (copy) v_u_4, (copy) v_u_32
	local v36 = p35:Clone()
	if v36 == nil then
		return nil
	end
	local v37 = v36:FindFirstChild("Head")
	if v37 == nil or not v37:IsA("BasePart") then
		v36:Destroy()
		return nil
	end
	local v38 = Instance.new("ViewportFrame")
	v38.Name = "FaceView"
	v38.Size = UDim2.fromScale(1, 1)
	v38.BackgroundTransparency = 1
	v38.BorderSizePixel = 0
	v38.Ambient = Color3.fromHex(v_u_4.ambient)
	v38.LightColor = Color3.fromHex(v_u_4.light)
	v38:SetAttribute("Key", p34)
	local v39 = Instance.new("Camera")
	v39.Parent = v38
	v38.CurrentCamera = v39
	v_u_32(v39, v37)
	local v40 = v_u_4.lightFrom
	local v41 = v39.CFrame
	local v42 = v40[1]
	local v43 = v40[2]
	local v44 = v40[3]
	v38.LightDirection = v41:VectorToWorldSpace(Vector3.new(v42, v43, v44).Unit)
	v36.Parent = v38
	v38.Parent = p33
	return v38
end
function v3.paint(p46, p47) -- name: paint
	-- upvalues: (copy) v_u_5, (copy) v_u_45
	local v48 = p46:FindFirstChild("FaceView")
	local v49
	if p47 then
		v49 = v_u_5[p47]
	else
		v49 = nil
	end
	if p47 == nil or (v49 == nil or v49.Parent == nil) then
		if v48 then
			v48:Destroy()
		end
		p46.Image = (not p47 or string.sub(p47, 1, 9) == "sgface://") and "" or p47
		return
	else
		p46.Image = ""
		if not v48 or v48:GetAttribute("Key") ~= p47 then
			if v48 then
				v48:Destroy()
			end
			v_u_45(p46, p47, v49)
		end
	end
end
return v3