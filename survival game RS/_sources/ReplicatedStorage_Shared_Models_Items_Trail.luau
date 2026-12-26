local v1 = script.Parent.Parent.Parent
local v_u_2 = require(v1.Config.FxTextures)
local v3 = require(v1.Config.Look.Hits)
local v_u_4 = require(script.Parent.Parent.ItemRig)
local v_u_5 = require(v1.Config.Items)
local v6 = require(v1.Config.Viewmodel)
local v_u_7 = v6.models.trail
local v_u_8 = v3.trails.swing
local v_u_9 = v6.models.sparkle
local v_u_24 = {
	["glowOf"] = function(p10) -- name: glowOf
		-- upvalues: (copy) v_u_5
		local v11 = v_u_5.def(p10)
		local v12
		if v11 then
			v12 = v11.tier
		else
			v12 = nil
		end
		return v12 == "SECRET" and "SECRET" or (v12 == "LEGENDARY" and "LEGENDARY" or nil)
	end,
	["colorFor"] = function(p13, p14) -- name: colorFor
		-- upvalues: (copy) v_u_5
		local v15 = v_u_5.def(p13)
		if v15 and v15.tier == "SECRET" then
			return p14.secret or p14.legendary
		elseif v15 and v15.tier == "LEGENDARY" then
			return p14.legendary
		elseif v15 and v15.construct then
			return p14.construct
		else
			local v16 = p14.tiers
			if v15 and (v16 and v16[v15.tier]) then
				return v16[v15.tier]
			else
				return p14.default
			end
		end
	end,
	["optionsFor"] = function(p17, p18) -- name: optionsFor
		-- upvalues: (copy) v_u_24
		local v19 = {
			["lifetime"] = p18.lifetime,
			["alpha0"] = p18.alpha0,
			["color"] = v_u_24.colorFor(p17, p18.colors)
		}
		local v20 = p18.secret
		if v20 and v_u_24.glowOf(p17) == "SECRET" then
			v19.lifetime = v20.lifetime
			v19.alpha0 = v20.alpha0
			v19.width = v20.width
		end
		return v19
	end,
	["ends"] = function(p21) -- name: ends
		-- upvalues: (copy) v_u_4, (copy) v_u_7
		local v22 = v_u_4.restSocket(p21, "Tip")
		if v22 == nil then
			return nil, nil
		else
			local v23 = v_u_4.restSocket(p21, "TrailBase")
			if v23 then
				return v23.Position, v22.Position
			else
				return (v_u_4.restSocket(p21, "Grip") or CFrame.identity).Position:Lerp(v22.Position, v_u_7.baseShare), v22.Position
			end
		end
	end
}
local function v_u_33(p25) -- name: carrier
	local v26 = -1
	local v27 = nil
	local v28 = nil
	for v29, v30 in p25.frameParts do
		local v31 = v30.Size
		local v32 = v31.X * v31.Y * v31.Z
		if v30.Transparency >= 1 or v26 >= v32 then
			continue
		end
		v28 = p25.frameRest[v29]
		v27 = v30
		v26 = v32
	end
	return v27, v28
end
local function v_u_35(p34) -- name: hotColours
	-- upvalues: (copy) v_u_8
	return ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(v_u_8.hueAt, p34), ColorSequenceKeypoint.new(1, p34:Lerp(Color3.new(), v_u_8.deep)) })
end
local function v_u_54(p36, p37, p38, p39, p40, p41, p42, p43, p44) -- name: ribbon
	-- upvalues: (copy) v_u_8, (copy) v_u_7
	local v45 = v_u_8.alphaMid
	local v46 = v_u_8.widthMid
	local v47 = Instance.new("Trail")
	v47.Name = p36
	v47.Attachment0 = p38
	v47.Attachment1 = p39
	v47.FaceCamera = true
	v47.LightEmission = p44
	v47.LightInfluence = 0
	v47.MinLength = v_u_8.minLength
	v47.Lifetime = p40
	v47.Color = p43
	local v48 = NumberSequence.new
	local v49 = {}
	local v50 = NumberSequenceKeypoint.new(0, p41)
	local v51 = NumberSequenceKeypoint.new
	local v52 = v45.at
	local v53 = v45.value
	__set_list(v49, 1, {v50, v51(v52, (math.max(p41, v53))), NumberSequenceKeypoint.new(1, 1)})
	v47.Transparency = v48(v49)
	v47.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, p42), NumberSequenceKeypoint.new(v46.at, p42 * v46.share), NumberSequenceKeypoint.new(1, p42 * v_u_7.widthEnd) })
	v47.Enabled = false
	v47.Parent = p37
	return v47
end
function v_u_24.attach(p55, p56) -- name: attach
	-- upvalues: (copy) v_u_24, (copy) v_u_33, (copy) v_u_35, (copy) v_u_54, (copy) v_u_7, (copy) v_u_2, (copy) v_u_8
	local v57, v58 = v_u_24.ends(p55)
	local v59, v60 = v_u_33(p55)
	if v57 == nil or (v58 == nil or (v59 == nil or v60 == nil)) then
		return nil
	end
	local v61 = v60:Inverse()
	local v62 = Instance.new("Attachment")
	v62.Name = "TrailBase"
	v62.CFrame = v61 * CFrame.new(v57)
	v62.Parent = v59
	local v63 = Instance.new("Attachment")
	v63.Name = "TrailTip"
	v63.CFrame = v61 * CFrame.new(v58)
	v63.Parent = v59
	local v64 = p56.width or 1
	local v65 = v_u_35
	local v66 = p56.color
	if typeof(v66) ~= "Color3" then
		v66 = Color3.fromHex(v66)
	end
	local v67 = v65(v66)
	local v_u_68 = v_u_54("SwingTrail", v59, v62, v63, p56.lifetime, p56.alpha0, v64, v67, v_u_7.lightEmission)
	local v69 = v_u_2[v_u_8.texture]
	if v69 then
		v_u_68.Texture = "rbxassetid://" .. v69.id
		v_u_68.TextureMode = Enum.TextureMode.Stretch
	end
	local v70 = v_u_8.core
	local v71 = v57:Lerp(v58, v70.from)
	local v72 = Instance.new("Attachment")
	v72.Name = "TrailCore"
	v72.CFrame = v61 * CFrame.new(v71)
	v72.Parent = v59
	local v_u_73 = v_u_54("SwingCore", v59, v72, v63, p56.lifetime * v70.life, p56.alpha0 * v70.alpha, v64, v67, v70.lightEmission)
	v_u_68:GetPropertyChangedSignal("Enabled"):Connect(function()
		-- upvalues: (copy) v_u_73, (copy) v_u_68
		v_u_73.Enabled = v_u_68.Enabled
	end)
	return v_u_68
end
function v_u_24.motes(p74, p75, p76, p77) -- name: motes
	-- upvalues: (copy) v_u_9
	local v78 = p76 or 1
	local v79
	if p77 == "SECRET" then
		v79 = v_u_9.secret
	else
		v79 = nil
	end
	if v79 then
		local v80 = v79.minScale
		v78 = math.max(v78, v80)
	end
	local v81 = Instance.new("ParticleEmitter")
	v81.Name = v79 and "SecretSparkle" or "Sparkle"
	v81.Texture = v_u_9.texture
	if v79 then
		v81.Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromHex(v79.core)), ColorSequenceKeypoint.new(0.25, Color3.fromHex(v79.color)), ColorSequenceKeypoint.new(1, Color3.fromHex(v79.color)) })
	else
		v81.Color = ColorSequence.new(Color3.fromHex(v_u_9.color))
	end
	v81.LightEmission = v_u_9.lightEmission
	local v82
	if v79 then
		v82 = v79.size
	else
		v82 = v_u_9.size
	end
	local v83
	if v79 then
		v83 = v79.lifetime
	else
		v83 = v_u_9.lifetime
	end
	local v84
	if v79 then
		v84 = v79.speed
	else
		v84 = v_u_9.speed
	end
	v81.Size = NumberSequence.new(v82 * v78, 0)
	v81.Lifetime = NumberRange.new(v83[1], v83[2])
	v81.Speed = NumberRange.new(v84[1] * v78, v84[2] * v78)
	v81.SpreadAngle = Vector2.new(v_u_9.spread, v_u_9.spread)
	v81.Rate = math.max(p75, 0)
	v81.Enabled = p75 > 0
	if v79 then
		v81.Brightness = v79.brightness
		v81.LightInfluence = 0
		local v85 = Instance.new("PointLight")
		v85.Name = "SecretGlow"
		v85.Color = Color3.fromHex(v79.color)
		v85.Range = v79.glow.range
		v85.Brightness = v79.glow.brightness
		v85.Shadows = false
		v85.Enabled = v81.Enabled
		v85.Parent = p74
	end
	v81.Parent = p74
	return v81
end
function v_u_24.setLit(p86, p87) -- name: setLit
	if p86.Enabled ~= p87 then
		p86.Enabled = p87
	end
	local v88 = p86.Parent
	local v89
	if v88 then
		v89 = v88:FindFirstChild("SecretGlow")
	else
		v89 = nil
	end
	if v89 and (v89:IsA("PointLight") and v89.Enabled ~= p87) then
		v89.Enabled = p87
	end
end
function v_u_24.sparkle(p90, p91, p92, p93) -- name: sparkle
	-- upvalues: (copy) v_u_33, (copy) v_u_24
	local v94 = v_u_33(p90)
	if v94 == nil then
		return nil
	else
		return v_u_24.motes(v94, p91, p92, p93)
	end
end
return v_u_24