local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(script.Parent.Common)
local v_u_3 = require(v1.Shared.Sets.Construct.Kit)
local v_u_4 = require(v1.Shared.Config.Map.Looks)
require(v1.Shared.Logic.MapGen.Types)
local v_u_5 = {
	["ROOST"] = "Roost"
}
local v_u_6 = v_u_4.hidden
local function v_u_10(p7, p8) -- name: tintOf
	-- upvalues: (copy) v_u_4
	for _, v9 in p7.plan.cfg.zones.zones do
		if v9.id ~= p8 then
			continue
		end
		return v_u_4.tints[v9.tint or "meadow"] or v_u_4.tints.meadow
	end
	return v_u_4.tints.meadow
end
local function v_u_19(p11, p12, p13) -- name: emitter
	-- upvalues: (copy) v_u_3
	local v14 = Instance.new("ParticleEmitter")
	v14.Name = p12
	if p13.texture then
		v14.Texture = p13.texture
	end
	v14.Color = ColorSequence.new(v_u_3.color(p13.color[1]), v_u_3.color(p13.color[2]))
	v14.Size = NumberSequence.new(p13.size[1], p13.size[2])
	v14.Transparency = NumberSequence.new(p13.transparency[1], p13.transparency[2])
	v14.Lifetime = NumberRange.new(p13.lifetime[1], p13.lifetime[2])
	v14.Rate = p13.rate
	v14.Speed = NumberRange.new(p13.speed[1], p13.speed[2])
	v14.SpreadAngle = Vector2.new(p13.spread, p13.spread)
	local v15 = p13.acceleration
	local v16 = v15[1]
	local v17 = v15[2]
	local v18 = v15[3]
	v14.Acceleration = Vector3.new(v16, v17, v18)
	v14.LightEmission = p13.lightEmission or 0
	v14.Parent = p11
	return v14
end
function v_u_5.IvyLocker(p20, p21, p22) -- name: IvyLocker
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_10, (copy) v_u_4, (copy) v_u_19, (copy) v_u_6
	local v23 = v_u_2.origin(p21)
	local v24 = p22.dims
	local v25 = v_u_3.model("IvyLocker", nil, "Atomic")
	local v26 = v_u_10(p20, p21.zone)
	v_u_2.dress(v25, "IvyLocker", v23, 0, 0, 0, 0, {
		["except"] = {
			["Shutter"] = true
		},
		["cover"] = {
			["Ivy"] = true
		},
		["leaves"] = {
			["Ivy"] = true
		},
		["tints"] = {
			["Foliage"] = v_u_3.color(v26.foliage)
		},
		["materials"] = {
			["Ivy"] = v_u_4.nature.dressed.canopyMaterial
		}
	})
	local v27 = v_u_3.model("Shutter", v25)
	local v28 = v_u_2.dress(v27, "IvyLocker", v23, 0, 0, 0, 0, {
		["only"] = nil,
		["moves"] = true,
		["name"] = "Shutter",
		["only"] = {
			["Shutter"] = true
		}
	}):FindFirstChildWhichIsA("BasePart")
	local v29 = v_u_2.socket("IvyLocker", "Prompt") or CFrame.new(0, v24.shelf + 2.3, -0.9)
	local v30 = v_u_3.prompt(v_u_3.attach(v28, "Prompt", v23 * v29), "UNSEAL", "LOCKER", v24.hold, 8)
	local v31 = v_u_2.socket("IvyLocker", "Glint") or CFrame.new(0, v24.shelf + 2.5, -0.6)
	v_u_19(v_u_3.attach(v28, "Glint", v23 * v31), "Glint", v_u_4.glintFx)
	local v32 = p20.movers
	local v33 = {
		["id"] = "locker",
		["kind"] = "shutter",
		["model"] = nil,
		["prompt"] = nil,
		["pivot"] = nil,
		["to"] = nil,
		["seconds"] = nil,
		["sound"] = "MapUnseal",
		["model"] = v27,
		["prompt"] = v30,
		["pivot"] = v23 * CFrame.new(0, v24.shelf, 0),
		["to"] = CFrame.new(0, v24.rise, 0),
		["seconds"] = v24.seconds
	}
	table.insert(v32, v33)
	local v34 = v_u_2.socket("IvyLocker", "Lamp") or CFrame.new(3.15, v24.shelf + 5.3, -0.4)
	local v35 = v_u_3.part
	local v36 = v23 * v34
	local v37 = v_u_6.lockerLamp
	local v38 = v37[1]
	local v39 = v37[2]
	local v40 = v37[3]
	local v41 = v35(v25, "Lamp", v36, Vector3.new(v38, v39, v40), "clearGreen", {
		["decor"] = true
	})
	v_u_3.pointLight(v41, v_u_4.lights.lockerGreen)
	return v25
end
function v_u_5.LastCamp(p42, p43, p44) -- name: LastCamp
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_10, (copy) v_u_4, (copy) v_u_5
	local v45 = v_u_2.origin(p43)
	local v46 = v_u_3.model("LastCamp", nil, "Atomic")
	local v47 = v_u_10(p42, p43.zone)
	local v48 = v_u_4.nature.dressed.canopyMaterial
	v_u_2.dress(v46, "LastCamp", v45, 0, 0, 0, 0, {
		["decor"] = {
			["Lumps"] = true,
			["Stems"] = true,
			["Camp"] = true
		},
		["leaves"] = {
			["Brambles"] = true
		},
		["tints"] = {
			["Foliage"] = v_u_3.color(v47.foliage),
			["Trunk"] = v_u_3.color(v47.trunk)
		},
		["materials"] = {
			["Brambles"] = v48,
			["Lumps"] = v48
		}
	})
	local v49 = p44.dims.roost
	local v50 = v_u_2.socket("LastCamp", "Roost") or CFrame.new(0, 24, 0)
	local v51 = v_u_3.part(v_u_2.props(v46), "Roost", v45 * v50, Vector3.new(1, 1, 1), "ink", {
		["decor"] = true,
		["transparency"] = 1,
		["shadow"] = false
	})
	v51:SetAttribute("Birds", v49.birds)
	v51:SetAttribute("Ring", v49.ring)
	v51:AddTag(v_u_5.ROOST)
	return v46
end
function v_u_5.DrownedCart(_, p52, _) -- name: DrownedCart
	-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_6, (copy) v_u_4
	local v53 = v_u_2.origin(p52)
	local v54 = v_u_3.model("DrownedCart", nil, "Atomic")
	v_u_2.dress(v54, "DrownedCart", v53, 0, 0, 0, 0, {
		["decor"] = {
			["Broken"] = true
		}
	})
	local v55 = v_u_2.socket("DrownedCart", "Lamp") or CFrame.new(-4.25, -5.6, -1.2)
	local v56 = v_u_3.part
	local v57 = v53 * v55
	local v58 = v_u_6.cartLamp
	local v59 = v58[1]
	local v60 = v58[2]
	local v61 = v58[3]
	local v62 = v56(v54, "Lamp", v57, Vector3.new(v59, v60, v61), "lantern", {
		["decor"] = true
	})
	v_u_3.pointLight(v62, v_u_4.lights.cartLamp)
	return v54
end
return v_u_5