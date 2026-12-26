local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_5 = require(v1.Shared.Sets.Construct.Ward)
local v6 = {}
local v_u_7 = v_u_2.box
local function v_u_18(p8, p9, p10, p11) -- name: tower
	-- upvalues: (copy) v_u_2
	local v12 = p11.dims.tower
	v_u_2.dress(p9, "OutpostTower", p10, v12.at[1], 0, v12.at[2])
	local v13 = p8.plan.switches[p11.switch.index]
	local v14 = v_u_2.switch
	local v15 = CFrame.new(v13.x, v13.y, v13.z)
	local v16 = CFrame.Angles
	local v17 = v13.yaw
	v14(p8, p9, v15 * v16(0, math.rad(v17), 0), v13.index)
end
local function v_u_35(p19, p20, p21, p22) -- name: vault
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_7, (copy) v_u_4, (copy) v_u_5
	local v23 = p22.dims.vault
	local v24 = v23.at[1]
	local v25 = v23.at[2]
	v_u_2.dress(p20, "OutpostVault", p21, v24, 0, v25)
	local v26 = v25 - 7 + 1
	local v27 = v25 - 7
	local v28 = v_u_3.model("VaultDoor", p20)
	v_u_7(v28, "Leaf", p21, v24, v23.floor, v26, 5.8, 6.9, 1.2, "steel")
	v_u_7(v28, "Stripe", p21, v24, v23.floor + 0.1, v26 - 0.65, 5.6, 0.5, 0.1, "hazardAmber", {
		["decor"] = true
	})
	v_u_7(v28, "Stripe", p21, v24, 6.3, v26 - 0.65, 5.6, 0.5, 0.1, "hazardAmber", {
		["decor"] = true
	})
	v_u_7(v28, "Wheel", p21, v24, 3.2, v26 - 0.7, 1.6, 1.6, 0.2, "ink", {
		["decor"] = true
	})
	v28:SetAttribute("Open", false)
	v28:AddTag("VaultDoor")
	local v29 = v_u_2.props(p20)
	local v30 = {}
	for v31 = 1, 3 do
		local v32 = v24 + (v31 - 2) * 2.4
		v_u_7(v29, "LampHousing", p21, v32, 8.1, v27 - 0.3, 1.4, 1.2, 0.6, "steel", {
			["shadow"] = false
		})
		local v33 = v_u_7(p20, "Lamp", p21, v32, 8.25, v27 - 0.65, 0.9, 0.9, 0.2, "lampOff", {
			["decor"] = true
		})
		v33:SetAttribute("Index", v31)
		v_u_3.pointLight(v33, v_u_4.lights.vaultLamp).Enabled = false
		v30[v31] = v33
	end
	v_u_3.part(v29, "Sign", p21 * CFrame.new(v24, 9.6, v27 - 0.1), Vector3.new(3.6, 1.6, 0.1), "polymer", {
		["decor"] = true,
		["color"] = "#CFCBBF"
	})
	v_u_5.build(v29, p21 * CFrame.new(v24, 9.6, v27 - 0.16), 1.3, "inkSoft", 0.06)
	local v34 = v_u_7(p20, "Emergency", p21, v24, 8.4, v25 + 3, 0.6, 0.3, 0.6, "signalRed", {
		["decor"] = true
	})
	v_u_3.pointLight(v34, {
		["color"] = "#FF5040",
		["range"] = 14,
		["brightness"] = 0.9
	})
	p19.vault = {
		["door"] = v28,
		["lamps"] = v30,
		["slide"] = p21.RightVector * 6.4
	}
end
local function v_u_58(p36, p37, p38, p39) -- name: drain
	-- upvalues: (copy) v_u_3, (copy) v_u_7, (copy) v_u_2
	local v40 = p39.dims.drain
	local v41 = v40.at[1]
	local v42 = v40.at[2]
	local v43 = v40.hole
	local v44 = v43 / 2
	local v45 = v_u_3.model("DrainGrate", p37)
	v_u_7(v45, "Grate", p38, v41, 0.25, v42, v43, 0.25, v43, "iron")
	for v46 = -1, 1 do
		v_u_7(v45, "Slot", p38, v41 + v46 * 1.3, 0.5, v42, 0.5, 0.04, v43 - 0.8, "inkSoft", {
			["decor"] = true
		})
	end
	local v47 = v_u_2.at(p38, v41, 0.4, v42 - v44, 0)
	local v48 = v_u_3.attach(v45:FindFirstChild("Grate"), "Prompt", v_u_2.at(p38, v41, 1.4, v42, 0))
	local v49 = v_u_3.prompt(v48, "OPEN", "GRATE", 0.6, 8)
	local v50 = p36.movers
	local v51 = {
		["id"] = "drain",
		["kind"] = "grate",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 0.8,
		["sound"] = "MapGrateOpen",
		["model"] = v45,
		["prompt"] = v49,
		["pivot"] = v47,
		["to"] = CFrame.Angles(-1.8325957145940461, 0, 0)
	}
	table.insert(v50, v51)
	local v52 = v40.floor
	local v53 = p39.carves[2]
	local v54 = v53.ly + v53.sy / 2
	local v55 = v53.lx - v53.sx / 2
	local v56 = v53.sx
	v_u_7(v_u_2.props(p37), "Trickle", p38, v53.lx + 1, v52, v42, v56 - 2, 0.06, 1.2, "water", {
		["decor"] = true,
		["shadow"] = false
	})
	local v57 = v_u_7(p37, "SewerLamp", p38, v55 + 0.65, v54 - 1.6, v42, 0.2, 0.5, 0.8, "signalRed", {
		["decor"] = true
	})
	v_u_3.pointLight(v57, {
		["color"] = "#FF5040",
		["range"] = 16,
		["brightness"] = 0.8
	})
end
function v6.Outpost(p59, p60, p61) -- name: Outpost
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_18, (copy) v_u_35, (copy) v_u_58, (copy) v_u_7
	local v62 = p61.dims
	local v63 = v_u_2.origin(p60)
	local v64 = v_u_3.model("Outpost", nil, "Atomic")
	local v65 = v62.hx
	local v66 = v62.hz
	v_u_2.dress(v64, "OutpostGrounds", v63, 0, 0, 0)
	v_u_18(p59, v64, v63, p61)
	v_u_35(p59, v64, v63, p61)
	v_u_2.dress(v64, "OutpostBarracks", v63, 26, 0, -14)
	v_u_58(p59, v64, v63, p61)
	local v67 = v_u_2.props(v64)
	for _, v68 in {
		{ -12, -v66 + 1.5, 20 },
		{ 23, -v66 + 2, -10 },
		{ -v65 + 2, 8.5, 40 },
		{ -26, v66 - 1.5, 5 }
	} do
		v_u_3.part(v67, "Rubble", v_u_2.at(v63, v68[1], 0.8, v68[2], v68[3]) * CFrame.Angles(0.20943951023931956, 0, -0.15707963267948966), Vector3.new(3.4, 2.2, 2.6), "concreteWorn")
	end
	v_u_7(v67, "Crate", v63, -36, 0.5, -20, 3, 3, 3, "rustDark")
	v_u_7(v67, "Crate", v63, -33, 0.5, -21, 2.4, 2.4, 2.4, "rust")
	local v69 = v_u_2.at(v63, 4, 0.5, 22, 70)
	v_u_3.part(v67, "Hauler", v69 * CFrame.new(0, 2.2, 0), Vector3.new(5.4, 3.6, 10), "rustDark")
	v_u_3.part(v67, "HaulerCab", v69 * CFrame.new(0, 4.6, -3.2), Vector3.new(5, 2.4, 3.4), "rust")
	v_u_3.part(v67, "HaulerGlass", v69 * CFrame.new(0, 4.8, -4.95), Vector3.new(4.2, 1.4, 0.1), "glassDark", {
		["decor"] = true
	})
	for _, v70 in {
		{ -2.8, -3 },
		{ 2.8, -3 },
		{ -2.8, 3 },
		{ 2.8, 3 }
	} do
		v_u_3.cylinder(v67, "Wheel", v69 * CFrame.new(v70[1], 0.9, v70[2]) * CFrame.Angles(0, 0, 1.5707963267948966), 0.8, 2.2, "inkSoft")
	end
	return v64
end
return v6