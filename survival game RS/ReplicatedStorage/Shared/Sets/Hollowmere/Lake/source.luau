local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
require(v1.Shared.Logic.MapGen.Types)
local v4 = {}
local v_u_5 = v_u_2.box
local function v_u_31(p6, p7, p8, p9, p10, p11) -- name: rowboat
	-- upvalues: (copy) v_u_3
	local v12 = v_u_3.model("Rowboat", p6)
	local v13 = v_u_3.part
	local v14 = p7 * CFrame.new(0, 0.2, 0)
	local v15 = p9 - 0.8
	v13(v12, "Keel", v14, Vector3.new(v15, 0.4, p8), "woodDark")
	for _, v16 in { -1, 1 } do
		local v17 = v_u_3.part
		local v18 = p7 * CFrame.new(v16 * (p9 / 2 - 0.3), p10 / 2, 0)
		local v19 = CFrame.Angles
		local v20 = -v16 * 8
		v17(v12, "Side", v18 * v19(0, 0, (math.rad(v20))), Vector3.new(0.35, p10, p8), "wood")
	end
	local v21 = v_u_3.wedge
	local v22 = p7 * CFrame.new(0, p10 / 2, -p8 / 2 - 1.1) * CFrame.Angles(0, 0, 0)
	local v23 = p9 - 0.6
	v21(v12, "Bow", v22, Vector3.new(v23, p10, 2.2), "wood")
	local v24 = v_u_3.part
	local v25 = p7 * CFrame.new(0, p10 / 2, p8 / 2)
	local v26 = p9 - 0.4
	v24(v12, "Stern", v25, Vector3.new(v26, p10, 0.4), "woodDark")
	for _, v27 in { -p8 / 4, p8 / 4 * 0.3 } do
		local v28 = v_u_3.part
		local v29 = p7 * CFrame.new(0, p11, v27)
		local v30 = p9 - 0.6
		v28(v12, "Seat", v29, Vector3.new(v30, 0.3, 1), "woodLight", {
			["shadow"] = false
		})
	end
	return v12
end
function v4.Boathouse(_, p32, _) -- name: Boathouse
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_31
	local v33 = v_u_2.origin(p32)
	local v34 = v_u_3.model("Boathouse", nil, "Atomic")
	v_u_2.dress(v34, "Boathouse", v33, 0, 0, 0)
	v_u_31(v_u_2.props(v34), v_u_2.at(v33, 0, -0.5 - p32.y + 4, 11, 0), 6.5, 3.2, 1.4, 1.2)
	return v34
end
function v4.IslandShrine(_, p35, p36) -- name: IslandShrine
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5
	local v37 = p36.dims
	local v38 = v_u_2.origin(p35)
	local v39 = v_u_3.model("IslandShrine", nil, "Atomic")
	v_u_2.dress(v39, "IslandShrine", v38, 0, 0, 0)
	local v40 = v_u_5(v39, "Damp", v38, -3, v37.floor + 6, 0, 0.3, 0.3, 0.3, "lantern", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 1
	})
	v_u_3.pointLight(v40, {
		["color"] = "#9FD6D2",
		["range"] = 16,
		["brightness"] = 0.7
	})
	return v39
end
function v4.SunkenBoat(_, p41, _) -- name: SunkenBoat
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_5
	local v42 = v_u_2.origin(p41)
	local v43 = v_u_3.model("SunkenBoat", nil, "Atomic")
	v_u_2.dress(v43, "SunkenBoat", v42, 0, 0, 0)
	local v44 = v_u_5(v43, "Vent", v42, 0, 0.4, 0, 1, 0.2, 1, "mud", {
		["decor"] = true,
		["shadow"] = false,
		["transparency"] = 1
	})
	local v45 = Instance.new("ParticleEmitter")
	v45.Name = "Bubbles"
	v45.Texture = "rbxasset://textures/particles/sparkles_main.dds"
	v45.Color = ColorSequence.new(v_u_3.color("#E8F6FA"))
	v45.Rate = 3
	v45.Lifetime = NumberRange.new(2, 2.4)
	v45.Speed = NumberRange.new(5, 6)
	v45.SpreadAngle = Vector2.new(12, 12)
	v45.Size = NumberSequence.new(0.35)
	v45.Transparency = NumberSequence.new(0.25)
	v45.EmissionDirection = Enum.NormalId.Top
	v45.Parent = v44
	return v43
end
return v4