local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Sets.Nature.ClimbTree)
local v_u_3 = require(script.Parent.Common)
local v_u_4 = require(v1.Shared.Config.Look.Dig)
local v_u_5 = require(v1.Shared.Sets.Construct.Kit)
local v_u_6 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_7 = require(v1.Shared.Meshes.MeshFactory)
local v8 = {}
local v_u_9 = v_u_3.box
local function v_u_17(p10, p11, p12) -- name: emitter
	-- upvalues: (copy) v_u_5
	local v13 = Instance.new("ParticleEmitter")
	v13.Name = p11
	if p12.texture then
		v13.Texture = p12.texture
	end
	v13.Color = ColorSequence.new(v_u_5.color(p12.color[1]), v_u_5.color(p12.color[2]))
	v13.Size = NumberSequence.new(p12.size[1], p12.size[2])
	v13.Transparency = NumberSequence.new(p12.transparency[1], p12.transparency[2])
	v13.Lifetime = NumberRange.new(p12.lifetime[1], p12.lifetime[2])
	v13.Rate = p12.rate
	v13.Speed = NumberRange.new(p12.speed[1], p12.speed[2])
	v13.SpreadAngle = Vector2.new(p12.spread, p12.spread)
	local v14 = p12.acceleration[1]
	local v15 = p12.acceleration[2]
	local v16 = p12.acceleration[3]
	v13.Acceleration = Vector3.new(v14, v15, v16)
	v13.LightEmission = p12.lightEmission or 0
	v13.Parent = p10
	return v13
end
local function v_u_36(p18, p19, p20) -- name: beacon
	-- upvalues: (copy) v_u_5
	local v21 = p19 * CFrame.new(0, -p20 / 2, 0)
	local v22 = p20 * 0.9
	local v23 = v_u_5.part
	local v24 = v21 * CFrame.new(0, 0.125, 0)
	local v25 = p20 + 0.2
	local v26 = p20 + 0.2
	v23(p18, "LampBase", v24, Vector3.new(v25, 0.25, v26), "steel", {
		["decor"] = true
	})
	local v27 = v_u_5.part
	local v28 = v21 * CFrame.new(0, v22 / 2 + 0.25, 0)
	local v29 = p20 * 0.7
	local v30 = p20 * 0.7
	local v31 = v27(p18, "Lamp", v28, Vector3.new(v29, v22, v30), "signalRed", {
		["decor"] = true
	})
	local v32 = v_u_5.part
	local v33 = v21 * CFrame.new(0, v22 + 0.25 + 0.075, 0)
	local v34 = p20 * 0.9
	local v35 = p20 * 0.9
	v32(p18, "LampCap", v33, Vector3.new(v34, 0.15, v35), "steel", {
		["decor"] = true
	})
	return v31
end
local function v_u_40(p37, p38) -- name: tintOf
	-- upvalues: (copy) v_u_6
	for _, v39 in p37.plan.cfg.zones.zones do
		if v39.id ~= p38 then
			continue
		end
		return v_u_6.tints[v39.tint or "meadow"] or v_u_6.tints.meadow
	end
	return v_u_6.tints.meadow
end
local function v_u_48(p41, p42) -- name: crownTop
	local v43 = 0
	for _, v44 in p41:GetDescendants() do
		if not v44:IsA("BasePart") then
			continue
		end
		local v45 = p42:PointToObjectSpace(v44.CFrame.Position)
		local v46 = v45.X * v45.X + v45.Z * v45.Z
		if math.sqrt(v46) >= 3 then
			continue
		end
		local v47 = v45.Y + v44.Size.Y / 2
		v43 = math.max(v43, v47)
	end
	return v43
end
function v8.CaughtCrate(p49, p50, p51) -- name: CaughtCrate
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_2, (copy) v_u_40, (copy) v_u_48, (copy) v_u_7, (copy) v_u_6
	local v52 = v_u_3.origin(p50)
	local v53 = p51.dims
	local v54 = v_u_5.model("CaughtCrate", nil, "Atomic")
	local v55 = v_u_2.build(v54, v52, {
		["id"] = "climb:crate",
		["scale"] = nil,
		["deck"] = nil,
		["stand"] = nil,
		["stands"] = nil,
		["tint"] = nil,
		["scale"] = v53.scale,
		["deck"] = v53.deck,
		["stand"] = v53.stand,
		["stands"] = v53.stands,
		["tint"] = v_u_40(p49, p50.zone)
	})
	local v56 = v_u_3.dress
	local v57 = v_u_48(v55, v52)
	local v58 = v54
	local v59 = "CaughtCrateChute"
	local v60 = 0
	for _, v61 in v_u_7.data("CaughtCrateChute").parts do
		if v61.name ~= "Canopy" then
			continue
		end
		v62 = v61.hi[2] - 0.4
	end
	local v62 = 31.87
	v56(v58, v59, v52, v60, v57 - v62 + v_u_6.obvious.chuteRest, 0, 0, {
		["cover"] = {
			["Canopy"] = true
		},
		["decor"] = {
			["Lines"] = true
		}
	})
	return v54
end
function v8.DownedDrone(p63, p64, _) -- name: DownedDrone
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_6, (copy) v_u_17, (copy) v_u_36
	local v65 = v_u_3.origin(p64)
	local v66 = v_u_5.model("DownedDrone", nil, "Atomic")
	local v67 = v_u_6.obvious.drone
	local v68 = v_u_3.dress(v66, "DownedDrone", v65, 0, 0, 0):FindFirstChild("Hull")
	if v68 and v68:IsA("BasePart") then
		v_u_17(v_u_5.attach(v68, "Smoke", CFrame.new((v65 * CFrame.new(0, 2.5, 0)).Position)), "Smoke", v_u_6.smoke)
	end
	local v69 = v67.pod[1]
	local v70 = v67.pod[2]
	local v71 = v_u_3.at(v65, v69, 0, v70, 0)
	v_u_3.dress(v66, "DronePod", v65, v69, 0, v70, 0, {
		["except"] = {
			["Hatch"] = true
		}
	})
	local v72 = v_u_36(v66, v71 * (v_u_3.socket("DronePod", "Lamp") or CFrame.new(3, 6.9, 2)), 0.8)
	local v73 = v_u_6.lights.beaconRed
	local v74 = Instance.new("PointLight")
	v74.Color = v_u_5.color(v73.color)
	v74.Range = v73.range
	v74.Brightness = v73.brightness
	v74.Shadows = false
	v74.Parent = v72
	local v75 = v_u_5.model("PodHatch", v66)
	local v76 = v_u_3.dress(v75, "DronePod", v65, v69, 0, v70, 0, {
		["only"] = nil,
		["moves"] = true,
		["name"] = "Hatch",
		["only"] = {
			["Hatch"] = true
		}
	}):FindFirstChildWhichIsA("BasePart")
	local v77 = v_u_3.socket("DronePod", "Prompt") or CFrame.new(0, 2.3, -4.25)
	local v78 = v_u_5.attach(v76, "Prompt", v71 * v77)
	local v79 = v_u_5.prompt(v78, "PRY", "HATCH", 1, 8, false)
	local v80 = v_u_3.socket("DronePod", "Hinge") or CFrame.new(0, 0.4, -3.45)
	local v81 = p63.movers
	local v82 = {
		["id"] = "drone",
		["kind"] = "hatch",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 0.9,
		["sound"] = "MapPry",
		["model"] = v75,
		["prompt"] = v79,
		["pivot"] = v71 * v80,
		["to"] = CFrame.Angles(-1.7453292519943295, 0, 0)
	}
	table.insert(v81, v82)
	return v66
end
function v8.MarkedStone(p83, p84, _) -- name: MarkedStone
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_6, (copy) v_u_9, (copy) v_u_4
	local v85 = v_u_3.origin(p84)
	local v86 = v_u_5.model("MarkedStone", nil, "Atomic")
	v_u_3.dress(v86, "MarkedStone", v85, 0, 0, 0)
	local v87 = v_u_6.obvious.enclosure
	local v88 = v_u_5.model("Mound", v86)
	local v89 = v87.box[1] / 2 + v87.standoff
	local v90 = v87.box[3] / 2 + v87.standoff
	local v91 = -2 + v87.box[2] + v87.standoff
	local v92 = v_u_9(v88, "Earth", v85, 0, v91 - 1.2, -2.5, 2 * v89, 1.2, 2 * v90, "earth")
	local v93 = v91 - 1.2
	for _, v94 in { -1, 1 } do
		v_u_9(v88, "Earth", v85, 0, 0, -2.5 + v94 * (v90 - 0.5), 2 * v89, v93, 1, "earth")
		v_u_9(v88, "Earth", v85, v94 * (v89 - 0.5), 0, -2.5, 1, v93, 2 * v90 - 2, "earth")
	end
	local v95 = v_u_6.obvious.mound.spill
	local v96 = v_u_5.wedge
	local v97 = v_u_3.at(v85, 0, v91 / 2, -2.5 - v90 - v95 / 2, 0)
	local v98 = 2 * v89
	v96(v88, "Spoil", v97, Vector3.new(v98, v91, v95), "earth")
	for _, v99 in { -1, 1 } do
		local v100 = v_u_5.wedge
		local v101 = v_u_3.at(v85, v99 * (v89 + v95 / 2), v91 / 2, -2.5 - v95 / 2, -v99 * 90)
		local v102 = 2 * v90 + v95
		v100(v88, "Spoil", v101, Vector3.new(v102, v91, v95), "earth")
	end
	for _, v103 in v_u_6.obvious.mound.clods do
		local v104 = v_u_5.part
		local v105 = v_u_3.at(v85, v103[1], v91 + v103[4] / 2 - 0.35, -2.5 + v103[2], v103[3])
		local v106 = v103[4]
		local v107 = v103[4]
		local v108 = v103[4]
		v104(v88, "Clod", v105, Vector3.new(v106, v107, v108), "earthDark", {
			["decor"] = true
		})
	end
	local v109 = v_u_3.at(v85, 2.4, v91 - 0.5 + math.cos(0.3490658503988659) * 2.25, -3.2, 0) * CFrame.Angles(0, 0, 0.3490658503988659)
	v_u_5.part(v88, "Handle", v109, Vector3.new(0.5, 4.5, 0.5), "woodLight", {
		["decor"] = true,
		["material"] = "Wood"
	})
	v_u_5.part(v88, "Blade", v109 * CFrame.new(0, -2.95, 0), Vector3.new(1.4, 1.6, 0.3), "iron", {
		["decor"] = true
	})
	local v110 = v_u_5.attach(v92, "Prompt", v_u_3.at(v85, 0, v91 + 0.4, -2.5, 0))
	local v111 = v_u_5.prompt(v110, "DIG", "MOUND", 1.2, 8)
	local v112 = v_u_5.color(v_u_6.looks.earth.color)
	local v113 = p83.movers
	local v114 = {
		["id"] = "xstone",
		["kind"] = "mound",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = "MapDig",
		["cache"] = nil,
		["tint"] = nil,
		["model"] = v88,
		["prompt"] = v111,
		["pivot"] = v_u_3.at(v85, 0, 0, -2.5, 0),
		["to"] = CFrame.new(0, -7.2, 5.5),
		["seconds"] = v_u_4.breakS,
		["cache"] = v_u_3.at(v85, 0, -2, -2.5, 0),
		["tint"] = v112
	}
	table.insert(v113, v114)
	return v86
end
function v8.BrokenSpeaker(p115, p116, _) -- name: BrokenSpeaker
	-- upvalues: (copy) v_u_3, (copy) v_u_5, (copy) v_u_9, (copy) v_u_17, (copy) v_u_6, (copy) v_u_36
	local v117 = v_u_3.origin(p116)
	local v118 = v_u_5.model("BrokenSpeaker", nil, "Atomic")
	local v119 = v_u_3.dress(v118, "BrokenSpeaker", v117, 0, 0, 0)
	local v120 = { 4, 4 }
	local v121 = v_u_3.socket("BrokenSpeaker", "Door") or CFrame.new(2, 2.3, -3.4)
	local v122 = v121.Z
	local v123 = v_u_5.model("CabinetDoor", v118)
	local v124 = v_u_9(v123, "Door", v117, 0, 0.3, v122, v120[1] - 0.05, v120[2] - 0.05, 0.5, "steel")
	v_u_9(v123, "Stripe", v117, 0, 3.55, v122 - 0.25 - 0.05, v120[1] - 0.05, 0.5, 0.1, "hazardAmber", {
		["decor"] = true
	})
	local v125 = v_u_5.attach(v124, "Prompt", v_u_3.at(v117, 0, 2.3, v122 - 0.25 - 0.6, 0))
	local v126 = v_u_5.prompt(v125, "OPEN", "CABINET", 1, 8)
	local v127 = p115.movers
	local v128 = {
		["id"] = "speaker",
		["kind"] = "door",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = 0.8,
		["sound"] = "MapCabinet",
		["model"] = v123,
		["prompt"] = v126,
		["pivot"] = v117 * v121,
		["to"] = CFrame.Angles(0, -1.8325957145940461, 0)
	}
	table.insert(v127, v128)
	local v129 = v_u_3.socket("BrokenSpeaker", "Sparks") or CFrame.new(0, 8, 1.2)
	local v130 = v119:FindFirstChild("Stump")
	if v130 and v130:IsA("BasePart") then
		local v131 = v_u_5.attach(v130, "Sparks", v117 * v129)
		v_u_17(v131, "Sparks", v_u_6.sparksFx)
		local v132 = v_u_6.lights.sparks
		local v133 = Instance.new("PointLight")
		v133.Color = v_u_5.color(v132.color)
		v133.Range = v132.range
		v133.Brightness = v132.brightness
		v133.Shadows = false
		v133.Parent = v131
	end
	local v134 = v_u_36(v118, v117 * (v_u_3.socket("BrokenSpeaker", "Lamp") or CFrame.new(2.9, 6.9, -2.1)), 1.2)
	local v135 = v_u_6.lights.beaconRed
	local v136 = Instance.new("PointLight")
	v136.Color = v_u_5.color(v135.color)
	v136.Range = v135.range
	v136.Brightness = v135.brightness
	v136.Shadows = false
	v136.Parent = v134
	return v118
end
return v8