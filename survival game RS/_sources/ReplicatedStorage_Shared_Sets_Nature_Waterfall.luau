local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Construct.Kit)
local v_u_3 = require(v1.Shared.Config.Map.Looks)
local v4 = {}
local v_u_5 = {
	["decor"] = true,
	["shadow"] = false
}
local function v_u_8(p6, p7) -- name: sequence
	return NumberSequence.new({ NumberSequenceKeypoint.new(0, p6), NumberSequenceKeypoint.new(1, p7) })
end
function v4.build(p9, p10, p11) -- name: build
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_8
	local v12 = v_u_2.model("Waterfall", p9)
	local v13 = v_u_3.waterfall
	local v14 = p11.lipY - 4
	local v15 = p11.width
	local v16 = (p10.Rotation * Vector3.new(1, 0, 0)).Unit
	local v17 = {
		v14 + 0.3,
		v14 - 6,
		v14 - 16,
		v14 - 28,
		-0.4
	}
	for v18 = 1, 2 do
		local v19 = (v18 - 1) * 0.9
		for v20 = 1, #v17 - 1 do
			local v21 = v17[v20]
			local v22 = v17[v20 + 1]
			local v23 = p11.lipY - 4
			local v24 = (p11.lipY - 4 - v21) / v23
			local v25 = math.clamp(v24, 0, 1)
			local v26 = p11.lipZ + (p11.curtainZ - p11.lipZ) * math.sqrt(v25) - v19
			local v27 = p10 * Vector3.new(0, v21, v26)
			local v28 = p11.lipY - 4
			local v29 = (p11.lipY - 4 - v22) / v28
			local v30 = math.clamp(v29, 0, 1)
			local v31 = p11.lipZ + (p11.curtainZ - p11.lipZ) * math.sqrt(v30) - v19
			local v32 = p10 * Vector3.new(0, v22, v31)
			local v33 = (v32 - v27).Magnitude
			local v34 = v15 * ((v20 - 1) * 0.12 / 3 + 1) - (v18 - 1) * 2
			local v35 = v_u_2.part
			local v36 = CFrame.fromMatrix((v27 + v32) / 2, v16, (v27 - v32).Unit:Cross(v16))
			local v37 = v33 + 0.6
			v35(v12, "Sheet", v36, Vector3.new(v34, 0.5, v37), v18 == 1 and "water" or "foam", {
				["decor"] = true,
				["shadow"] = false,
				["transparency"] = nil,
				["transparency"] = v18 == 1 and 0.38 or 0.62
			})
		end
	end
	local v38 = v_u_2.part
	local v39 = p10 * CFrame.new(0, v14 - 1.6, p11.lipZ - 1.5)
	local v40 = v15 + 2
	local v41 = v38(v12, "LipRock", v39, Vector3.new(v40, 3, 3), "stoneDark")
	for _, v42 in { -1, 1 } do
		local v43 = v_u_2.part
		local v44 = p10 * CFrame.new(v42 * (v15 / 2 + 2.5), v14 + 0.4, p11.lipZ - 0.5)
		local v45 = CFrame.Angles
		local v46 = v42 * 12
		v43(v12, "LipRock", v44 * v45(0, math.rad(v46), 0), Vector3.new(5, 4, 5), "stone")
		local v47 = v_u_2.part
		local v48 = p10 * CFrame.new(v42 * (v15 / 2 + 3.5), 0.6, p11.curtainZ - 1)
		local v49 = CFrame.Angles
		local v50 = v42 * 25
		local v51 = math.rad(v50)
		local v52 = v42 * 8
		v47(v12, "FootRock", v48 * v49(0, v51, (math.rad(v52))), Vector3.new(4.5, 3.4, 4), "stoneMid")
	end
	local v53 = v_u_2.cylinder(v12, "Foam", p10 * CFrame.new(0, 0.1, p11.curtainZ + 1), 0.2, v15 + 4, "foam", v_u_5)
	v_u_2.cylinder(v12, "Foam", p10 * CFrame.new(0, 0.05, p11.curtainZ + 2), 0.1, v15 + 12, "foam", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 0.6
	})
	local v54 = v_u_2.part(v12, "MistAnchor", p10 * CFrame.new(0, 0.6, p11.curtainZ + 0.5), Vector3.new(v15, 0.2, 3), "foam", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 1
	})
	local v55 = (p10.Rotation * Vector3.new(0, 0, 1)).Unit
	for v56 = 1, v13.beams do
		local v57 = -v15 / 2 + (v56 - 0.5) * v15 / v13.beams
		local v58 = v_u_2.attach
		local v59 = CFrame.fromMatrix
		local v60 = v14 + 0.6
		local v61 = p11.lipZ + 0.3
		local v62 = v58(v41, "Top", v59(p10 * Vector3.new(v57, v60, v61), v55, v16))
		local v63 = v_u_2.attach
		local v64 = CFrame.fromMatrix
		local v65 = v57 * 1.12
		local v66 = p11.curtainZ + 0.4
		local v67 = v63(v53, "Foot", v64(p10 * Vector3.new(v65, 0.2, v66), Vector3.new(-0, -1, -0), v16))
		local v68 = Instance.new("Beam")
		v68.Attachment0 = v62
		v68.Attachment1 = v67
		local v69 = p11.curtainZ - p11.lipZ
		v68.CurveSize0 = math.abs(v69) * 0.9
		v68.CurveSize1 = v14 * 0.55
		v68.FaceCamera = false
		v68.Segments = 14
		v68.Width0 = v15 / v13.beams * 1.25
		v68.Width1 = v15 / v13.beams * 1.6
		v68.Texture = v13.beamTexture
		v68.TextureMode = Enum.TextureMode.Wrap
		v68.TextureLength = v13.beamLength
		v68.TextureSpeed = v13.beamSpeed + v56 % 3 * 0.15
		v68.LightEmission = 0.3
		v68.LightInfluence = 0.7
		v68.Color = ColorSequence.new(v_u_2.color(v13.beamColor))
		v68.Transparency = v_u_8(0.15, 0.55)
		v68.Parent = v41
	end
	local v70 = Instance.new("ParticleEmitter")
	v70.Name = "Mist"
	v70.Texture = v13.mistTexture
	v70.Color = ColorSequence.new(v_u_2.color(v13.mistColor))
	v70.Rate = v13.mistRate
	v70.Lifetime = NumberRange.new(2.5, 4)
	v70.Speed = NumberRange.new(2, 5)
	v70.SpreadAngle = Vector2.new(70, 30)
	v70.Size = v_u_8(5, 15)
	v70.Transparency = v_u_8(0.55, 1)
	v70.Drag = 1.2
	v70.Acceleration = Vector3.new(0, 1.2, 0)
	v70.LightEmission = 0.1
	v70.EmissionDirection = Enum.NormalId.Top
	v70.Parent = v54
	local v71 = v70:Clone()
	v71.Name = "Spray"
	v71.Rate = 5
	v71.Size = v_u_8(2, 6)
	v71.Lifetime = NumberRange.new(1, 1.8)
	v71.Speed = NumberRange.new(1, 3)
	v71.Parent = v41
	return v12
end
return v4