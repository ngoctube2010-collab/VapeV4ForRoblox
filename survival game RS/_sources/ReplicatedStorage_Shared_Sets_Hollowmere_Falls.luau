local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_5 = require(v1.Shared.Sets.Nature.Waterfall)
local v6 = {}
local v_u_7 = v_u_2.box
function v6.Overlook(_, p8, _) -- name: Overlook
	-- upvalues: (copy) v_u_2, (copy) v_u_3
	local v9 = v_u_2.origin(p8)
	local v10 = v_u_3.model("Overlook", nil, "Atomic")
	v_u_2.dress(v10, "Overlook", v9, 0, 0, 0)
	return v10
end
function v6.Falls(_, p11, p12) -- name: Falls
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5, (copy) v_u_7, (copy) v_u_4
	local v13 = p12.dims
	local v14 = v_u_2.origin(p11)
	local v15 = v_u_3.model("Falls", nil, "Atomic")
	v_u_5.build(v15, v14, v13)
	v_u_2.dress(v15, "FallsLedge", v14, 0, 0, 0)
	v_u_7(v_u_2.props(v15), "Puddle", v14, -3, 3.05, -20, 6, 0.1, 5, "water", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 0.45
	})
	local v16 = p12.carves[3]
	local v17 = v_u_7(v15, "Shaft", v14, v16.lx, 6, v16.lz, 1.2, 9, 1.2, "lens", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 0.82
	})
	v_u_3.pointLight(v17, v_u_4.lights.crack)
	local v18 = Instance.new("ParticleEmitter")
	v18.Name = "Drips"
	v18.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	v18.Color = ColorSequence.new(v_u_3.color("#CFE6EE"))
	v18.Rate = 4
	v18.Lifetime = NumberRange.new(0.6, 0.9)
	v18.Speed = NumberRange.new(0, 0.5)
	v18.Acceleration = Vector3.new(0, -40, 0)
	v18.Size = NumberSequence.new(0.18)
	v18.Transparency = NumberSequence.new(0.2)
	v18.EmissionDirection = Enum.NormalId.Bottom
	v18.Parent = v17
	return v15
end
return v6