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
	["LAMP_TAG"] = "BunkerLamp",
	["KEYPAD"] = "Keypad"
}
local v_u_10 = {
	["decor"] = true,
	["shadow"] = false
}
local _ = Vector3.new
local v_u_11 = {
	{
		["Deck"] = true,
		["Shell"] = true,
		["Roof"] = true,
		["Portal"] = true,
		["Fittings"] = true,
		["Trim"] = true,
		["Light"] = true,
		["Drift"] = true,
		["Beams"] = true
	},
	{
		["Rock"] = true
	}
}
local function v_u_13() -- name: dressing
	-- upvalues: (copy) v_u_5, (copy) v_u_6, (copy) v_u_8
	local v12 = {
		["tints"] = {
			["Light"] = v_u_5.color(v_u_6.looks.scanCyan.color)
		},
		["materials"] = {
			["Deck"] = "DiamondPlate",
			["Shell"] = "Concrete",
			["Roof"] = "Concrete",
			["Portal"] = "Metal",
			["Fittings"] = "Metal",
			["LeafL"] = "Metal",
			["LeafR"] = "Metal",
			["Light"] = "Neon",
			["Rock"] = "Slate",
			["Drift"] = nil,
			["Drift"] = v_u_8.drift.material
		},
		["decor"] = {
			["Trim"] = true,
			["Light"] = true,
			["Beams"] = true,
			["Drift"] = true
		}
	}
	return v12
end
local function v_u_20(p14, p15, p16, p17) -- name: lamp
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_10, (copy) v_u_9
	local v18 = v_u_4.bunker.lamps
	local v19 = v_u_5.part(p14, p15, p16, p17, "signalRed", v_u_10)
	v19.Color = v_u_5.color(v18.idle)
	v19.CanQuery = false
	v_u_5.pointLight(v19, {
		["color"] = v18.idle,
		["range"] = v18.range,
		["brightness"] = v18.brightness
	})
	v19:SetAttribute("Egg", v_u_4.bunker.id)
	v19:AddTag(v_u_9.LAMP_TAG)
	return v19
end
function v_u_9.bunker(p21, p22, _) -- name: bunker
	-- upvalues: (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_11, (copy) v_u_13, (copy) v_u_7, (copy) v_u_3, (copy) v_u_20, (copy) v_u_9
	local v23 = v_u_4.bunker
	local v24 = v_u_5.model("Bunker", nil, "Atomic")
	local v25 = v_u_2.origin(p22)
	for _, v26 in v_u_11 do
		local v27 = v_u_13()
		v27.only = v26
		v_u_2.dress(v24, "KeypadBunker", v25, 0, 0, 0, 0, v27)
	end
	local v28 = v_u_7.data("KeypadBunker").meta or {}
	for v29, v30 in { "L", "R" } do
		local v31 = ("Leaf%*"):format(v30)
		local v32 = v_u_5.model(v31, v24)
		local v33 = v_u_13()
		v33.only = {
			[v31] = true
		}
		v33.moves = true
		v33.name = v31
		local v34 = v_u_3.place(v32, "KeypadBunker", v25, v33)
		assert(v34, "no Meshes/Data for KeypadBunker")
		local v35 = v28[("%*To"):format(v31)]
		local v36 = type(v35) == "table"
		local v37 = ("Sets/Hoarfell/Bunker: KeypadBunker has no meta.%*To"):format(v31)
		assert(v36, v37)
		local v38 = p21.movers
		local v39 = {
			["id"] = nil,
			["kind"] = "seal",
			["model"] = nil,
			["prompt"] = nil,
			["pivot"] = nil,
			["to"] = nil,
			["seconds"] = nil,
			["sound"] = nil,
			["id"] = v23.door.leaves[v29],
			["model"] = v32,
			["pivot"] = v25,
			["to"] = CFrame.new(v35[1], v35[2], v35[3]),
			["seconds"] = v23.door.seconds,
			["sound"] = v29 ~= 1 and "" or v23.cues.door
		}
		table.insert(v38, v39)
	end
	local v40 = v_u_2.props(v24)
	local v41 = v_u_2.socket("KeypadBunker", "Lamp")
	if v41 then
		v_u_20(v40, "DoorLamp", v25 * v41 * CFrame.new(0, 0, 0.02), Vector3.new(1.5, 0.44, 0.1))
	end
	local v42 = v_u_2.socket("KeypadBunker", "KeyLamp")
	if v42 then
		v_u_20(v40, "KeyLamp", v25 * v42, Vector3.new(0.24, 0.24, 0.08))
	end
	local v43 = v_u_2.socket("KeypadBunker", "Keypad")
	if v43 then
		local v44 = v_u_5.part(v40, v_u_9.KEYPAD, v25 * v43 * CFrame.new(0, 0, 0.06), Vector3.new(1.5, 2.3, 0.1), "steel", {
			["decor"] = true,
			["shadow"] = false,
			["transparency"] = 1
		})
		v44:SetAttribute("Egg", v23.id)
		local v45 = v_u_5.attach(v44, v23.prompt.name, v25 * v43)
		v_u_5.prompt(v45, v23.prompt.action, v23.prompt.object, v23.prompt.holdS, v23.prompt.reach, true):SetAttribute("Pad", v23.pad)
	end
	local v46 = v_u_2.socket("KeypadBunker", "RoomLamp")
	if v46 then
		local v47 = v23.lamps.room
		local v48 = v_u_5.part(v40, "RoomLamp", v25 * v46, Vector3.new(0.3, 0.3, 0.3), "steel", {
			["decor"] = true,
			["shadow"] = false,
			["transparency"] = 1
		})
		v_u_5.pointLight(v48, {
			["color"] = v47.color,
			["range"] = v47.range,
			["brightness"] = v47.brightness
		})
	end
	return v24
end
return v_u_9