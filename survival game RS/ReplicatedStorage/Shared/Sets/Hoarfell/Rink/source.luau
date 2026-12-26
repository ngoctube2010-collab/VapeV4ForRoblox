local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Common)
local v_u_3 = require(v1.Shared.Sets.Dressed)
local v_u_4 = require(v1.Shared.Config.Map.HoarfellEggs)
local v_u_5 = require(v1.Shared.Sets.Construct.Kit)
local v_u_6 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_7 = require(v1.Shared.Meshes.MeshFactory)
local v_u_8 = require(v1.Shared.Config.Map.HoarfellSets)
local v_u_9 = {
	["TAG_SCULPTURE"] = "RinkSculpture",
	["TAG_VAULT"] = "RinkVaultDoor",
	["PROMPT"] = "RinkReset"
}
local v_u_10 = {
	["decor"] = true,
	["shadow"] = false
}
local function v_u_12() -- name: dressing
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_8
	local v11 = {
		["tints"] = {
			["Light"] = v_u_5.color(v_u_6.looks.scanCyan.color)
		},
		["materials"] = {
			["Deck"] = "Ice",
			["Floor"] = "Concrete",
			["Light"] = "Neon",
			["Posts"] = "Metal",
			["Console"] = "Metal",
			["Fittings"] = "Metal",
			["Door"] = "Metal",
			["IceLock"] = nil,
			["Drift"] = nil,
			["IceLock"] = v_u_8.ice.material,
			["Drift"] = v_u_8.drift.material
		},
		["decor"] = {
			["Trim"] = true,
			["Light"] = true,
			["Holes"] = true,
			["Drift"] = true
		}
	}
	return v11
end
function v_u_9.spot(p13, p14) -- name: spot
	-- upvalues: (copy) v_u_4, (copy) v_u_2
	local v15 = v_u_4.rink
	return v_u_2.at(p13, p14[1], v15.ice.top, p14[2], v15.yaw)
end
function v_u_9.rink(_, p16, _) -- name: rink
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_12, (copy) v_u_3, (copy) v_u_9, (copy) v_u_10
	local v17 = v_u_4.rink
	local v18 = v_u_5.model("Rink", nil, "Atomic")
	local v19 = v_u_2.origin(p16)
	local v20 = v_u_2.dress(v18, "RinkBoards", v19, 0, 0, 0, 0, (v_u_12()))
	local v21 = v_u_2.props(v18)
	for _, v22 in v17.pieces do
		local v23 = v_u_3.place(v21, v22.model, v_u_9.spot(v19, v22.home), {
			["name"] = v22.name,
			["materials"] = {
				["Base"] = "Ice",
				["Body"] = "Ice"
			}
		})
		local v24 = ("no Meshes/Data for %*"):format(v22.model)
		assert(v23, v24)
		v23:RemoveTag(v_u_3.TAG)
		v23:SetAttribute("Piece", v22.name)
		v23:SetAttribute("Seated", false)
		v23:AddTag(v_u_9.TAG_SCULPTURE)
	end
	local v25 = v20:FindFirstChild("Console")
	local v26 = v_u_2.socket("RinkBoards", "Reset")
	if v25 and (v25:IsA("BasePart") and v26) then
		local v27 = v_u_5.attach(v25, v_u_9.PROMPT, v19 * v26)
		v_u_5.prompt(v27, "RESET", "", v17.reset.holdS, v17.reset.reach, false)
	end
	local v28 = v_u_2.socket("RinkBoards", "ResetLamp")
	if v28 then
		v_u_5.part(v21, "ResetLamp", v19 * v28, Vector3.new(0.5, 0.3, 0.5), "clearGreen", v_u_10).CanQuery = false
	end
	return v18
end
function v_u_9.vault(p29, p30, _) -- name: vault
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_12, (copy) v_u_9, (copy) v_u_3, (copy) v_u_7, (copy) v_u_10, (copy) v_u_6
	local v31 = v_u_4.rink
	local v32 = v_u_5.model("RinkVault", nil, "Atomic")
	local v33 = v_u_2.origin(p30)
	local v34 = v_u_12()
	v34.except = {
		["Door"] = true,
		["IceLock"] = true
	}
	v_u_2.dress(v32, "RinkVault", v33, 0, 0, 0, 0, v34)
	local v35 = v_u_5.model("VaultDoor", v32)
	v35:AddTag(v_u_9.TAG_VAULT)
	local v36 = v_u_12()
	v36.only = {
		["Door"] = true,
		["IceLock"] = true
	}
	v36.moves = true
	v36.name = "Door"
	local v37 = v_u_3.place(v35, "RinkVault", v33, v36)
	assert(v37, "no Meshes/Data for RinkVault")
	local v38 = (v_u_7.data("RinkVault").meta or {}).DoorTo
	local v39 = type(v38) == "table"
	assert(v39, "Sets/Hoarfell/Rink: RinkVault has no meta.DoorTo")
	local v40 = p29.movers
	local v41 = {
		["id"] = nil,
		["kind"] = "seal",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 2.4,
		["sound"] = "RinkVaultOpen",
		["id"] = v31.mover,
		["model"] = v35,
		["pivot"] = v33,
		["to"] = CFrame.new(v38[1], v38[2], v38[3])
	}
	table.insert(v40, v41)
	local v42 = v_u_2.props(v32)
	for _, v43 in { "LampL", "LampR" } do
		local v44 = v_u_2.socket("RinkVault", v43)
		if not v44 then
			continue
		end
		local v45 = v_u_5.part(v42, v43, v33 * v44, Vector3.new(0.7, 0.5, 0.3), "signalRed", v_u_10)
		v45.CanQuery = false
		v_u_5.pointLight(v45, v_u_6.lights.vaultLamp)
	end
	return v32
end
return v_u_9