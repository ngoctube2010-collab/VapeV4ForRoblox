local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Dressed)
local v_u_3 = require(script.Parent.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
local v5 = {}
local v_u_6 = {
	["decor"] = true
}
function v5.camera(p7, p8) -- name: camera
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v9 = v_u_3.model("SurveillanceCamera", p7)
	local v10 = v_u_3.part(v9, "Mount", p8 * CFrame.new(0, 0, -0.4), Vector3.new(1.2, 1.6, 0.8), "steel", v_u_6)
	v_u_3.part(v9, "Arm", p8 * CFrame.new(0, 0.2, -1.9), Vector3.new(0.45, 0.45, 2.4), "steel", v_u_6)
	local v11 = p8 * CFrame.new(0, 0.2, -3.1)
	v_u_3.attach(v10, "Pivot", v11)
	local v12 = v_u_3.model("Head", v9)
	local v13 = v11 * CFrame.Angles(-0.4188790204786391, 0, 0)
	local v14 = v_u_3.part(v12, "Body", v13 * CFrame.new(0, 0.5, -0.4), Vector3.new(1.3, 1.1, 2.4), "polymer", v_u_6)
	v_u_3.cylinder(v12, "Lens", v13 * CFrame.new(0, 0.5, -1.65) * CFrame.Angles(1.5707963267948966, 0, 0), 0.3, 0.8, "ink", v_u_6)
	v_u_3.part(v12, "Tally", v13 * CFrame.new(0.42, 1, -1.35), Vector3.new(0.22, 0.22, 0.22), "signalRed", v_u_6)
	v12.PrimaryPart = v14
	v9.PrimaryPart = v10
	v9:AddTag("SurveillanceCamera")
	return v9
end
function v5.speaker(p15, p16) -- name: speaker
	-- upvalues: (copy) v_u_3, (copy) v_u_6
	local v17 = v_u_3.model("Speaker", p15)
	local v18 = v_u_3.part(v17, "Bracket", p16 * CFrame.new(0, 0, -0.35), Vector3.new(1.4, 1.4, 0.7), "steel", v_u_6)
	local v19 = v_u_3.model("Horns", v17)
	for v20, v21 in { -28, 0, 28 } do
		local v22 = p16 * CFrame.new(0, 0.1, -1.6) * CFrame.Angles(-0.20943951023931956, math.rad(v21), 0)
		v_u_3.part(v19, ("Horn%*"):format(v20), v22 * CFrame.new(0, 0, -0.6), Vector3.new(0.9, 0.9, 1.6), "steel", v_u_6)
		v_u_3.part(v19, ("Bell%*"):format(v20), v22 * CFrame.new(0, 0, -1.45), Vector3.new(1.3, 1.3, 0.2), "concreteDark", v_u_6)
	end
	v_u_3.part(v17, "Led", p16 * CFrame.new(0.5, -0.55, -0.75), Vector3.new(0.2, 0.2, 0.1), "signalRed", v_u_6)
	v_u_3.attach(v18, "Mouth", p16 * CFrame.new(0, 0, -3))
	v17.PrimaryPart = v18
	v17:AddTag("Speaker")
	return v17
end
local function v_u_31(p23, p24, p25, p26) -- name: v2Floodlight
	-- upvalues: (copy) v_u_3, (copy) v_u_6, (copy) v_u_4
	local v27 = v_u_3.model("Floodlight", p23)
	v_u_3.part(v27, "Arm", p24 * CFrame.new(0, 0, -1), Vector3.new(0.6, 0.6, 2), "steel", v_u_6)
	local v28 = p24 * CFrame.new(0, 0, -2.4) * CFrame.Angles(-0.6632251157578453, 0, 0)
	local v29 = v_u_3.part(v27, "Housing", v28, Vector3.new(3, 2, 1.4), "steel", {
		["decor"] = true,
		["shadow"] = false
	})
	local v30 = v_u_3.part(v27, "Lens", v28 * CFrame.new(0, 0, -0.72), Vector3.new(2.6, 1.6, 0.1), "lens", {
		["decor"] = true,
		["shadow"] = false
	})
	v_u_3.spotLight(v30, v_u_4.lights[p26 or "floodlight"], Enum.NormalId.Front).Enabled = p25
	v27.PrimaryPart = v29
	v27:SetAttribute("Lit", p25)
	v27:AddTag("Floodlight")
	return v27
end
function v5.floodlight(p32, p33, p34, p35) -- name: floodlight
	-- upvalues: (copy) v_u_2, (copy) v_u_31, (copy) v_u_3, (copy) v_u_4
	local v36 = v_u_2.place(p32, "Floodlight", p33, {
		["name"] = "Floodlight",
		["decor"] = nil,
		["decor"] = {
			["Mount"] = true,
			["Housing"] = true
		}
	})
	local v37 = v_u_2.socket("Floodlight", "Lens")
	if v36 == nil or v37 == nil then
		return v_u_31(p32, p33, p34, p35)
	end
	v36.ModelStreamingMode = Enum.ModelStreamingMode.Default
	local v38 = v_u_3.part(v36, "Lens", p33 * v37, Vector3.new(2.6, 1.6, 0.1), "lens", {
		["decor"] = true,
		["shadow"] = false
	})
	v38:SetAttribute("SetDressKeep", true)
	v_u_3.spotLight(v38, v_u_4.lights[p35 or "floodlight"], Enum.NormalId.Front).Enabled = p34
	local v39 = v36:FindFirstChild("Housing")
	if v39 then
		if not v39:IsA("BasePart") then
			v39 = v38
		end
	else
		v39 = v38
	end
	v36.PrimaryPart = v39
	v36:SetAttribute("Lit", p34)
	v36:AddTag("Floodlight")
	return v36
end
return v5