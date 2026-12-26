local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(v1.Shared.Sets.Dressed)
local v_u_4 = require(v1.Shared.Config.Map.HoarfellEggs)
local v_u_5 = require(v1.Shared.Logic.MapGen.Height)
local v_u_6 = require(v1.Shared.Sets.Construct.Kit)
local v_u_7 = require(v1.Shared.Logic.ColdStore)
local v_u_8 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_9 = require(v1.Shared.Meshes.MeshFactory)
local v_u_10 = require(v1.Shared.Config.Map.HoarfellSets)
local v_u_11 = {
	["LAMP_TAG"] = "ColdStoreLamp",
	["PROMPT"] = "ColdStorePull"
}
local v_u_12 = v_u_4.coldstore
local v_u_13 = Vector3.new
local v_u_14 = math.rad
local v_u_15 = {
	["decor"] = true,
	["shadow"] = false
}
local v_u_16 = {
	{
		["Floor"] = true,
		["Shell"] = true,
		["Roof"] = true,
		["Lining"] = true,
		["Drift"] = true,
		["Light"] = true,
		["Ice"] = true
	},
	{
		["Frame"] = true,
		["Fittings"] = true,
		["Stores"] = true,
		["Trim"] = true
	}
}
local function v_u_18() -- name: dressing
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_10
	local v17 = {
		["tints"] = {
			["Light"] = v_u_6.color(v_u_8.looks.scanCyan.color)
		},
		["materials"] = {
			["Floor"] = "Concrete",
			["Light"] = "Neon",
			["Frame"] = "Metal",
			["Door"] = "Metal",
			["Arm"] = "Metal",
			["Rock"] = "Slate",
			["Drift"] = nil,
			["Ice"] = nil,
			["Drift"] = v_u_10.drift.material,
			["Ice"] = v_u_10.ice.material
		},
		["decor"] = {
			["Trim"] = true,
			["Light"] = true
		}
	}
	return v17
end
local function v_u_20(p19) -- name: meta
	-- upvalues: (copy) v_u_9
	return not v_u_9.has(p19) or v_u_9.data(p19).meta or {}
end
local function v_u_27(p21, p22, p23, p24) -- name: lamp
	-- upvalues: (copy) v_u_12, (copy) v_u_6, (copy) v_u_15, (copy) v_u_11
	local v25 = v_u_12.lamps
	local v26
	if p24 then
		v26 = v_u_6.ball(p21, "Lamp", p22, p23.X, "signalRed", v_u_15)
	else
		v26 = v_u_6.part(p21, "Lamp", p22, p23, "signalRed", v_u_15)
	end
	v26.Color = v_u_6.color(v25.red)
	v_u_6.pointLight(v26, {
		["color"] = v25.red,
		["range"] = v25.range,
		["brightness"] = v25.brightness
	})
	v26:SetAttribute("Lamp", "red")
	v26:SetAttribute("Egg", v_u_12.id)
	v26:AddTag(v_u_11.LAMP_TAG)
	return v26
end
function v_u_11.hall(p28, p29, _) -- name: hall
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_16, (copy) v_u_18, (copy) v_u_3, (copy) v_u_20, (copy) v_u_12, (copy) v_u_27
	local v30 = v_u_6.model("ColdStore", nil, "Atomic")
	local v31 = v_u_2.origin(p29)
	for _, v32 in v_u_16 do
		local v33 = v_u_18()
		v33.only = v32
		v_u_2.dress(v30, "ColdStore", v31, 0, 0, 0, 0, v33)
	end
	local v34 = v_u_6.model("BlastDoor", v30)
	local v35 = v_u_18()
	v35.only = {
		["Door"] = true
	}
	v35.moves = true
	v35.name = "Door"
	v_u_3.place(v34, "ColdStore", v31, v35)
	local v36 = v_u_20("ColdStore").DoorTo
	local v37
	if type(v36) == "table" then
		v37 = CFrame.new(v36[1], v36[2], v36[3])
	else
		v37 = CFrame.new(0, v_u_12.door.rise, 0)
	end
	local v38 = p28.movers
	local v39 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = v_u_12.door.mover,
		["model"] = v34,
		["pivot"] = v31,
		["to"] = v37,
		["seconds"] = v_u_12.door.riseS,
		["sound"] = v_u_12.cues.door
	}
	table.insert(v38, v39)
	for _, v40 in { "LampL", "LampR" } do
		local v41 = v_u_2.socket("ColdStore", v40)
		if not v41 then
			continue
		end
		v_u_27(v30, v31 * v41 * CFrame.new(0, 0, -0.17), Vector3.new(0.8, 1.2, 0.12))
	end
	local v42 = v_u_12.lamps.cold
	for _, v43 in { "Cold1", "Cold2" } do
		local v44 = v_u_2.socket("ColdStore", v43)
		if not v44 then
			continue
		end
		local v45 = v_u_6.part(v30, "ColdLight", v31 * v44 * CFrame.new(0, -0.1, 0), Vector3.new(0.4, 0.2, 0.4), "scanCyan", {
			["decor"] = true,
			["shadow"] = false,
			["transparency"] = 1
		})
		v_u_6.pointLight(v45, v42)
	end
	return v30
end
local function v_u_62(p46, p47, p48, p49) -- name: conduit
	-- upvalues: (copy) v_u_12, (copy) v_u_7, (copy) v_u_5, (copy) v_u_6, (copy) v_u_13, (copy) v_u_3
	local v50 = v_u_12.conduit
	local v_u_51 = p47.field
	local v54 = v_u_7.route(p48.X, p48.Z, p49.X, p49.Z, function(p52, p53)
		-- upvalues: (ref) v_u_5, (copy) v_u_51
		return v_u_5.at(v_u_51, p52, p53)
	end, {
		["segment"] = v50.segment,
		["sink"] = v50.sink
	})
	local v55 = v_u_6.model("Conduit", p46)
	for v56, v57 in v54 do
		local v58 = v_u_13(v57.ax, v57.ay, v57.az)
		local v59 = v_u_13(v57.bx, v57.by, v57.bz)
		local v60 = CFrame.lookAt((v58 + v59) / 2, v59)
		local v61 = {
			["scale"] = v57.length / v50.segment * v50.lap,
			["decor"] = {
				["Duct"] = true,
				["Stake"] = true
			},
			["materials"] = {
				["Duct"] = "Metal",
				["Stake"] = "Metal"
			},
			["name"] = ("Length%*"):format(v56)
		}
		if v56 % v50.stakeEvery ~= 0 then
			v61.only = {
				["Duct"] = true
			}
		end
		v_u_3.place(v55, "ColdStoreConduit", v60, v61)
	end
end
function v_u_11.lever(p63, p64, _) -- name: lever
	-- upvalues: (copy) v_u_6, (copy) v_u_2, (copy) v_u_18, (copy) v_u_3, (copy) v_u_20, (copy) v_u_12, (copy) v_u_14, (copy) v_u_27, (copy) v_u_11, (copy) v_u_4, (copy) v_u_62
	local v65 = v_u_6.model("ColdStoreLever", nil, "Atomic")
	local v66 = v_u_2.origin(p64)
	local v67 = v_u_18()
	v67.except = {
		["Arm"] = true
	}
	v_u_2.dress(v65, "ColdStoreLever", v66, 0, 0, 0, 0, v67)
	local v68 = v_u_6.model("LeverArm", v65)
	local v69 = v_u_18()
	v69.only = {
		["Arm"] = true
	}
	v69.moves = true
	v69.name = "Arm"
	v_u_3.place(v68, "ColdStoreLever", v66, v69)
	local v70 = v66 * (v_u_2.socket("ColdStoreLever", "Hinge") or CFrame.new(1.2, 3.3, 0))
	local v71 = v_u_20("ColdStoreLever").ArmSwing
	local v72 = p63.movers
	local v73 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = nil,
		["id"] = v_u_12.lever.mover,
		["model"] = v68,
		["pivot"] = v70
	}
	local v74 = CFrame.Angles
	if type(v71) ~= "number" then
		v71 = v_u_12.lever.swingDeg
	end
	v73.to = v74(v_u_14(v71), 0, 0)
	v73.seconds = v_u_12.lever.swingS
	v73.sound = v_u_12.cues.lever
	table.insert(v72, v73)
	local v75 = v_u_27(v65, v66 * (v_u_2.socket("ColdStoreLever", "Lamp") or CFrame.new(0.4, 4.86, -0.15)), Vector3.new(0.5, 0.5, 0.5), true)
	local v76 = v66 * (v_u_2.socket("ColdStoreLever", "Pull") or CFrame.new(0.4, 3.4, -1.7))
	v_u_6.prompt(v_u_6.attach(v75, "Pull", v76), "PULL", "LEVER", v_u_12.lever.holdS, v_u_12.lever.reach).Name = v_u_11.PROMPT
	local v77 = p63.plan.landmarks[v_u_4.coldstore.landmark or ""]
	local v78 = v_u_2.socket("ColdStoreLever", "Conduit")
	local v79 = v_u_2.socket("ColdStore", "Junction")
	if v77 and (v78 and v79) then
		v_u_62(v65, p63.plan, (v66 * v78).Position, (v_u_2.origin(v77) * v79).Position)
	end
	return v65
end
function v_u_11.lamps(p80) -- name: lamps
	-- upvalues: (copy) v_u_11
	local v81 = {}
	for _, v82 in p80:GetDescendants() do
		if not (v82:IsA("BasePart") and v82:HasTag(v_u_11.LAMP_TAG)) then
			continue
		end
		table.insert(v81, v82)
	end
	return v81
end
return v_u_11