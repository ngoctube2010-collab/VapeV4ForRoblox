local v_u_1 = require(script.Parent.Parent.ItemRig)
local v_u_2 = require(script.Parent.Parent.Parent.Config.Look.Ammo)
local v_u_3 = v_u_2.flame
local v_u_4 = v_u_3.licks
local v_u_5 = v_u_3.flicker
local v_u_6 = { "shell", "core", "tongue" }
local v_u_7 = {}
local v_u_8 = 0
function v_u_7.burns(p9) -- name: burns
	-- upvalues: (copy) v_u_2
	return v_u_2.burns[p9] == true
end
local function v_u_18(p10, p11, p12) -- name: shellPart
	local v13 = Instance.new("Part")
	v13.Name = p10
	local v14 = p11.size[1] * p12
	local v15 = p11.size[2] * p12
	local v16 = p11.size[3] * p12
	v13.Size = Vector3.new(v14, v15, v16)
	v13.Color = Color3.fromHex(p11.color)
	v13.Material = Enum.Material.Neon
	v13.Transparency = 1
	v13.Anchored = true
	v13.CanCollide = false
	v13.CanQuery = false
	v13.CanTouch = false
	v13.CastShadow = false
	v13.Massless = true
	v13.TopSurface = Enum.SurfaceType.Smooth
	v13.BottomSurface = Enum.SurfaceType.Smooth
	local v17 = Instance.new("SpecialMesh")
	v17.MeshType = Enum.MeshType.Sphere
	v17.Parent = v13
	return v13, v17
end
local function v_u_28(p19) -- name: colours
	local v20 = {}
	for v21, v22 in p19 do
		local v23 = ColorSequenceKeypoint.new
		local v24 = v21 - 1
		local v25 = #p19 - 1
		local v26 = v24 / math.max(1, v25)
		local v27 = Color3.fromHex
		table.insert(v20, v23(v26, v27(v22)))
	end
	return ColorSequence.new(v20)
end
function v_u_7.make(p29, p30) -- name: make
	-- upvalues: (copy) v_u_18, (copy) v_u_3, (copy) v_u_4, (copy) v_u_28, (ref) v_u_8
	local v31, v32 = v_u_18("FlameShell", v_u_3.shell, p29)
	local v33, v34 = v_u_18("FlameCore", v_u_3.core, p29)
	local v35, v36 = v_u_18("FlameTongue", v_u_3.tongue, p29)
	local v37 = CFrame.new(0, 0, v_u_3.at * p29)
	local v38 = Instance.new("ParticleEmitter")
	v38.Name = "FlameLicks"
	v38.Texture = v_u_4.texture
	v38.Color = v_u_28(v_u_4.colors)
	v38.LightEmission = v_u_4.lightEmission
	v38.LightInfluence = 0
	v38.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, v_u_4.size * p29), NumberSequenceKeypoint.new(0.35, v_u_4.size * p29 * 1.2), NumberSequenceKeypoint.new(1, 0) })
	v38.Transparency = NumberSequence.new(v_u_4.alpha, 1)
	v38.Lifetime = NumberRange.new(v_u_4.lifetime[1], v_u_4.lifetime[2])
	v38.Speed = NumberRange.new(v_u_4.speed[1] * p29, v_u_4.speed[2] * p29)
	v38.SpreadAngle = Vector2.new(30, 30)
	local v39 = v_u_4.rise * p29
	v38.Acceleration = Vector3.new(0, v39, 0)
	v38.EmissionDirection = Enum.NormalId.Top
	v38.Shape = Enum.ParticleEmitterShape.Box
	v38.Rate = v_u_4.rate
	v38.LockedToPart = p30 == true
	v38.Enabled = false
	v38.Parent = v31
	local v40 = Instance.new("PointLight")
	v40.Name = "FlameLight"
	v40.Color = Color3.fromHex(v_u_3.light.color)
	v40.Range = v_u_3.light.range * math.max(p29, 0.5)
	v40.Brightness = v_u_3.light.brightness
	v40.Shadows = false
	v40.Enabled = false
	v40.Parent = v31
	v_u_8 = v_u_8 + 1
	return {
		["shell"] = nil,
		["core"] = nil,
		["tongue"] = nil,
		["shellMesh"] = nil,
		["coreMesh"] = nil,
		["tongueMesh"] = nil,
		["licks"] = nil,
		["light"] = nil,
		["rest"] = nil,
		["k"] = nil,
		["on"] = false,
		["licking"] = false,
		["lit"] = false,
		["phase"] = nil,
		["shell"] = v31,
		["core"] = v33,
		["tongue"] = v35,
		["shellMesh"] = v32,
		["coreMesh"] = v34,
		["tongueMesh"] = v36,
		["licks"] = v38,
		["light"] = v40,
		["rest"] = {
			["shell"] = v37,
			["core"] = v37,
			["tongue"] = v37 * CFrame.new(0, v_u_3.lift * p29, 0)
		},
		["k"] = p29,
		["phase"] = v_u_8 * 0.618 % 1 * 10
	}
end
function v_u_7.dress(p41, p42) -- name: dress
	-- upvalues: (copy) v_u_7, (copy) v_u_6, (copy) v_u_1
	local v43 = v_u_7.make(p42, true)
	for _, v44 in v_u_6 do
		local v45 = v43[v44]
		local v46 = v43.rest[v44]
		v45.CFrame = v46
		v_u_1.addPart(p41, v45, v46)
		v45.CastShadow = false
	end
	return v43
end
function v_u_7.set(p47, p48, p49, p50) -- name: set
	-- upvalues: (copy) v_u_3
	local v51
	if p48 then
		v51 = p49 ~= false
	else
		v51 = p48
	end
	local v52
	if p48 then
		v52 = p50 == true
	else
		v52 = p48
	end
	if p47.on ~= p48 then
		p47.on = p48
		p47.shell.Transparency = not p48 and 1 or v_u_3.shell.alpha
		p47.core.Transparency = not p48 and 1 or v_u_3.core.alpha
		p47.tongue.Transparency = not p48 and 1 or v_u_3.tongue.alpha
	end
	if p47.licking ~= v51 then
		p47.licking = v51
		p47.licks.Enabled = v51
	end
	if p47.lit ~= v52 then
		p47.lit = v52
		p47.light.Enabled = v52
	end
end
function v_u_7.clear(p53) -- name: clear
	p53.licks:Clear()
end
function v_u_7.upright(p54) -- name: upright
	-- upvalues: (copy) v_u_3
	if p54.on then
		local v55 = p54.tongue
		local v56 = CFrame.new
		local v57 = p54.shell.CFrame.Position
		local v58 = v_u_3.lift * p54.k
		v55.CFrame = v56(v57 + Vector3.new(0, v58, 0))
	end
end
function v_u_7.step(p59, p60) -- name: step
	-- upvalues: (copy) v_u_5, (copy) v_u_3
	if p59.on then
		local v61 = p60 * v_u_5.hz * 3.141592653589793 * 2 + p59.phase
		local v62 = math.sin(v61) * 0.6
		local v63 = v61 * 2.37 + 1.3
		local v64 = (v62 + math.sin(v63) * 0.4) * v_u_5.amount
		local v65 = 1 + v64
		local v66 = p59.shellMesh
		local v67 = 1 - v64 * 0.4
		local v68 = 1 - v64 * 0.4
		v66.Scale = Vector3.new(v67, v68, v65)
		local v69 = p59.coreMesh
		local v70 = 1 + v64 * 0.3
		local v71 = 1 + v64 * 0.3
		local v72 = 1 - v64 * 0.5
		v69.Scale = Vector3.new(v70, v71, v72)
		local v73 = p59.tongueMesh
		local v74 = 1 - v64
		local v75 = 1 + v64 * 2
		local v76 = 1 - v64
		v73.Scale = Vector3.new(v74, v75, v76)
		if p59.lit then
			p59.light.Brightness = v_u_3.light.brightness * (1 + v64)
		end
	end
end
return table.freeze(v_u_7)