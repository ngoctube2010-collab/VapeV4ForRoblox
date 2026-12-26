local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Digits)
local v_u_3 = require(script.Parent.Kit)
require(v1.Shared.Logic.MapGen.Types)
local v_u_9 = {
	["layout"] = function(p4, p5) -- name: layout
		local v6 = math.clamp(p5, 0, 1)
		local v7 = p4.height * v6
		local v8 = v6 > 0.001
		return {
			{
				["name"] = "Collar",
				["centreY"] = nil,
				["height"] = nil,
				["diameter"] = nil,
				["visible"] = nil,
				["centreY"] = p4.collar / 2,
				["height"] = p4.collar,
				["diameter"] = p4.diameter + 0.6,
				["visible"] = v8
			},
			{
				["name"] = "Glass",
				["centreY"] = nil,
				["height"] = nil,
				["diameter"] = nil,
				["visible"] = nil,
				["centreY"] = v7 / 2,
				["height"] = math.max(v7, 0.01),
				["diameter"] = p4.diameter,
				["visible"] = v8
			},
			{
				["name"] = "CapLight",
				["centreY"] = nil,
				["height"] = nil,
				["diameter"] = nil,
				["visible"] = nil,
				["centreY"] = v7 + p4.cap / 2,
				["height"] = p4.light,
				["diameter"] = p4.diameter + 0.7,
				["visible"] = v8
			},
			{
				["name"] = "Cap",
				["centreY"] = nil,
				["height"] = nil,
				["diameter"] = nil,
				["visible"] = nil,
				["centreY"] = v7 + p4.cap / 2,
				["height"] = p4.cap,
				["diameter"] = p4.diameter + 0.6,
				["visible"] = v8
			}
		}
	end
}
local v_u_10 = {
	["Collar"] = "steel",
	["Glass"] = "glass",
	["CapLight"] = "scanCyan",
	["Cap"] = "steel"
}
function v_u_9.setTube(p11, p12, p13) -- name: setTube
	-- upvalues: (copy) v_u_9
	local v14 = p11:FindFirstChild("Tube")
	local v15 = p11:GetAttribute("TubeBase")
	if v14 ~= nil and typeof(v15) == "CFrame" then
		for _, v16 in v_u_9.layout(p13, p12) do
			local v17 = v14:FindFirstChild(v16.name)
			if not (v17 and v17:IsA("BasePart")) then
				continue
			end
			local v18 = v16.height
			local v19 = v16.diameter
			local v20 = v16.diameter
			v17.Size = Vector3.new(v18, v19, v20)
			v17.CFrame = v15 * CFrame.new(0, v16.centreY, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
			local v21 = v17:GetAttribute("BaseTransparency")
			v17.Transparency = not v16.visible and 1 or (type(v21) ~= "number" and 0 or v21)
		end
		p11:SetAttribute("Extension", (math.clamp(p12, 0, 1)))
	end
end
function v_u_9.build(p22, p23, p24, p25) -- name: build
	-- upvalues: (copy) v_u_3, (copy) v_u_2, (copy) v_u_9, (copy) v_u_10
	local v26 = v_u_3.model("LaunchPlate", p22)
	local v27 = CFrame.new(p23.x, p23.y, p23.z)
	local v28 = CFrame.Angles
	local v29 = p23.yaw
	local v30 = v27 * v28(0, math.rad(v29), 0)
	local v31 = p24.diameter
	local v32 = v_u_3.cylinder(v26, "Disc", v30 * CFrame.new(0, -0.25, 0), 0.5, v31, "steelDeck")
	v_u_3.cylinder(v26, "Lamp", v30 * CFrame.new(0, -0.28, 0), 0.5, v31 + 0.4, "scanCyan", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 0.55
	})
	v_u_3.cylinder(v26, "Ring", v30 * CFrame.new(0, -0.31, 0), 0.5, v31 + 0.9, "hazardAmber", {
		["shadow"] = false
	})
	v_u_3.cylinder(v26, "Rim", v30 * CFrame.new(0, -0.36, 0), 0.5, v31 + 1.5, "ink", {
		["shadow"] = false
	})
	if p25 == nil or p25.number ~= false then
		local v33 = -p24.paving.topUnderFeet + v_u_2.THICK / 2
		local v34 = v_u_2.build
		local v35 = v30 * CFrame.new(0, v33, -(v31 / 2 + 2.6))
		local v36 = p23.index
		v34(v26, v35, tostring(v36), 2.2, "polymer")
	end
	local v37
	if p25 then
		v37 = p25.footing
	else
		v37 = nil
	end
	if v37 and v37 > 0 then
		v_u_3.cylinder(v26, "Footing", v30 * CFrame.new(0, -0.5 - v37 / 2, 0), v37, p24.tube.diameter + 0.8, "concrete", {
			["shadow"] = false
		})
	end
	local v38 = v_u_3.model("Tube", v26)
	local v39 = v30 * CFrame.new(0, -0.36, 0)
	for _, v40 in v_u_9.layout(p24.tube, 1) do
		local v41 = v_u_3.part
		local v42 = v40.name
		local v43 = v39 * CFrame.new(0, v40.centreY, 0) * CFrame.Angles(0, 0, 1.5707963267948966)
		local v44 = v40.height
		local v45 = v40.diameter
		local v46 = v40.diameter
		local v47 = v41(v38, v42, v43, Vector3.new(v44, v45, v46), v_u_10[v40.name], {
			["shape"] = "Cylinder",
			["decor"] = true,
			["shadow"] = false
		})
		v47:SetAttribute("BaseTransparency", v47.Transparency)
	end
	v26:SetAttribute("TubeBase", v39)
	v26:SetAttribute("Index", p23.index)
	v26:SetAttribute("Raised", true)
	v26.PrimaryPart = v32
	v26:AddTag("LaunchPlate")
	return v26
end
return v_u_9