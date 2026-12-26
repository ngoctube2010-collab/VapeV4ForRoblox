local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v5 = {}
local function v_u_24(p6, p7, p8) -- name: beacon
	-- upvalues: (copy) v_u_3, (copy) v_u_4
	local v9 = p7 * CFrame.new(0, -p8 / 2, 0)
	local v10 = p8 * 0.9
	local v11 = v_u_3.part
	local v12 = v9 * CFrame.new(0, 0.125, 0)
	local v13 = p8 + 0.2
	local v14 = p8 + 0.2
	v11(p6, "LampBase", v12, Vector3.new(v13, 0.25, v14), "steel", {
		["decor"] = true
	})
	local v15 = v_u_3.part
	local v16 = v9 * CFrame.new(0, v10 / 2 + 0.25, 0)
	local v17 = p8 * 0.7
	local v18 = p8 * 0.7
	local v19 = v15(p6, "Lamp", v16, Vector3.new(v17, v10, v18), "signalRed", {
		["decor"] = true,
		["shadow"] = false
	})
	local v20 = v_u_3.part
	local v21 = v9 * CFrame.new(0, v10 + 0.25 + 0.075, 0)
	local v22 = p8 * 0.9
	local v23 = p8 * 0.9
	v20(p6, "LampCap", v21, Vector3.new(v22, 0.15, v23), "steel", {
		["decor"] = true
	})
	v_u_3.pointLight(v19, v_u_4.lights.beaconRed)
	return v19
end
function v5.Unrecorded(_, p25, _) -- name: Unrecorded
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v26 = v_u_2.origin(p25)
	local v27 = v_u_3.model("Unrecorded", nil, "Atomic")
	v_u_2.dress(v27, "VictorStatue", v26, 0, 0, 0)
	return v27
end
function v5.RelayMast(_, p28, _) -- name: RelayMast
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_24
	local v29 = v_u_2.origin(p28)
	local v30 = v_u_3.model("RelayMast", nil, "Atomic")
	v_u_2.dress(v30, "RelayMast", v29, 0, 0, 0)
	local v31 = v_u_2.props(v30)
	v_u_24(v31, v29 * (v_u_2.socket("RelayMast", "Beacon") or CFrame.new(0, 71.3, 0)), 2)
	local v32 = v_u_2.socket("RelayMast", "DoorLamp")
	if v32 then
		v_u_24(v31, v29 * v32, 0.5)
	end
	return v30
end
function v5.Tally(_, p33, _) -- name: Tally
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_4
	local v34 = v_u_2.origin(p33)
	local v35 = v_u_3.model("Tally", nil, "Atomic")
	v_u_2.dress(v35, "TallyStones", v34, 0, 0, 0)
	local v36 = v_u_2.props(v35)
	local v37 = v_u_2.socket("TallyStones", "Eye") or CFrame.new(0, 33.6, -1.8)
	local v38 = v_u_3.part(v36, "Lamp", v34 * v37, Vector3.new(1.1, 1.1, 0.2), "signalRed", {
		["decor"] = true,
		["shadow"] = false
	})
	v_u_3.pointLight(v38, v_u_4.lights.beaconRed)
	return v35
end
return v5