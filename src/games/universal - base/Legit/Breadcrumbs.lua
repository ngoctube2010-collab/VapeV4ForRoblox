local Breadcrumbs
local Type
local ParticleStyle
local Texture
local FadeIn
local FadeOut
local Lifetime
local Thickness
local JumpEffect
local JumpStyle
local JumpSize
local LandedEffect
local LandedStyle
local LandedSize

local trail, point, point2
local emitter, particlePoint
local auraOrb1, auraOrb2
local folder
local activeEffects = {}
local lastPos = Vector3.zero
local lastAfterImage = 0
local lastJumpTime = 0
local lastLandedTime = 0

local particlePresets = {
	Stars = 'rbxassetid://14736249347',
	Sparkles = 'rbxassetid://258127022',
	Smoke = 'rbxassetid://252076207',
	Hearts = 'rbxassetid://258128463',
	Flames = 'rbxassetid://589412586'
}

local raycastParams = RaycastParams.new()
raycastParams.FilterType = Enum.RaycastFilterType.Exclude

local function getParticleTexture()
	if ParticleStyle and ParticleStyle.Value ~= 'Custom' then
		return particlePresets[ParticleStyle.Value] or particlePresets.Stars
	end
	return (Texture and Texture.Value ~= '') and Texture.Value or particlePresets.Stars
end

local function getGradientColor(alpha)
	local c1 = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
	local c2 = Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value)
	return c1:Lerp(c2, alpha)
end

local function triggerJumpEffect()
	if not (Breadcrumbs and Breadcrumbs.Enabled and JumpEffect and JumpEffect.Enabled) then return end
	if os.clock() - lastJumpTime < 0.25 then return end
	lastJumpTime = os.clock()

	if not entitylib.isAlive then return end
	local root = entitylib.character.RootPart
	local ray = workspace:Raycast(root.Position, Vector3.new(0, -6, 0), raycastParams)
	local groundPos = ray and ray.Position or (root.Position - Vector3.new(0, 2.8, 0))
	local sz = JumpSize and JumpSize.Value or 4
	local style = JumpStyle and JumpStyle.Value or 'Shockwave'

	if style == 'Shockwave' then
		local ring = Instance.new('Part')
		ring.Shape = Enum.PartType.Cylinder
		ring.Material = Enum.Material.Neon
		ring.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
		ring.CFrame = CFrame.new(groundPos + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, math.rad(90))
		ring.Size = Vector3.new(0.05, 0.5, 0.5)
		ring.Transparency = 0.1
		ring.Anchored = true
		ring.CanCollide = false
		ring.CanQuery = false
		ring.CanTouch = false
		ring.CastShadow = false
		ring.Parent = folder or gameCamera
		table.insert(activeEffects, {
			part = ring,
			created = os.clock(),
			duration = 0.5,
			onUpdate = function(alpha)
				local r = 0.5 + alpha * (sz * 2.5)
				ring.Size = Vector3.new(0.05, r, r)
				ring.Transparency = 0.1 + alpha * 0.9
				ring.Color = getGradientColor(alpha)
			end
		})
	elseif style == 'Burst' then
		local att = Instance.new('Attachment')
		att.Position = groundPos + Vector3.new(0, 0.2, 0)
		att.Parent = workspace.Terrain
		local burst = Instance.new('ParticleEmitter')
		burst.Texture = 'rbxassetid://14736249347'
		burst.Speed = NumberRange.new(8 * (sz / 4), 16 * (sz / 4))
		burst.SpreadAngle = Vector2.new(180, 45)
		burst.Lifetime = NumberRange.new(0.3, 0.6)
		burst.Size = NumberSequence.new(0.4 * (sz / 4), 0)
		burst.Color = ColorSequence.new(Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value), Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value))
		burst.LightEmission = 1
		burst.Parent = att
		burst:Emit(math.floor(20 * (sz / 4)))
		task.delay(1, function()
			att:Destroy()
		end)
	elseif style == 'Dust' then
		local att = Instance.new('Attachment')
		att.Position = groundPos + Vector3.new(0, 0.2, 0)
		att.Parent = workspace.Terrain
		local dust = Instance.new('ParticleEmitter')
		dust.Texture = 'rbxassetid://252076207'
		dust.Speed = NumberRange.new(2 * (sz / 4), 6 * (sz / 4))
		dust.SpreadAngle = Vector2.new(180, 30)
		dust.Lifetime = NumberRange.new(0.4, 0.7)
		dust.Size = NumberSequence.new(sz * 0.3, sz * 0.7)
		dust.Color = ColorSequence.new(Color3.fromRGB(220, 220, 220))
		dust.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.4),
			NumberSequenceKeypoint.new(1, 1)
		})
		dust.Parent = att
		dust:Emit(math.floor(12 * (sz / 4)))
		task.delay(1, function()
			att:Destroy()
		end)
	elseif style == 'Pillar' then
		local pillar = Instance.new('Part')
		pillar.Shape = Enum.PartType.Cylinder
		pillar.Material = Enum.Material.Neon
		pillar.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
		local pHeight = sz * 2
		local pRadius = sz * 0.6
		pillar.Size = Vector3.new(pHeight, pRadius, pRadius)
		pillar.CFrame = CFrame.new(groundPos + Vector3.new(0, pHeight / 2, 0)) * CFrame.Angles(0, 0, math.rad(90))
		pillar.Transparency = 0.2
		pillar.Anchored = true
		pillar.CanCollide = false
		pillar.CanQuery = false
		pillar.CanTouch = false
		pillar.CastShadow = false
		pillar.Parent = folder or gameCamera
		table.insert(activeEffects, {
			part = pillar,
			created = os.clock(),
			duration = 0.45,
			onUpdate = function(alpha)
				pillar.Transparency = 0.2 + alpha * 0.8
				pillar.Color = getGradientColor(alpha)
			end
		})
	end
end

local function triggerLandedEffect()
	if not (Breadcrumbs and Breadcrumbs.Enabled and LandedEffect and LandedEffect.Enabled) then return end
	if os.clock() - lastLandedTime < 0.25 then return end
	lastLandedTime = os.clock()

	if not entitylib.isAlive then return end
	local root = entitylib.character.RootPart
	local ray = workspace:Raycast(root.Position, Vector3.new(0, -7, 0), raycastParams)
	local groundPos = ray and ray.Position or (root.Position - Vector3.new(0, 2.8, 0))
	local sz = LandedSize and LandedSize.Value or 4
	local style = LandedStyle and LandedStyle.Value or 'Shockwave'

	if style == 'Shockwave' then
		local ring = Instance.new('Part')
		ring.Shape = Enum.PartType.Cylinder
		ring.Material = Enum.Material.Neon
		ring.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
		ring.CFrame = CFrame.new(groundPos + Vector3.new(0, 0.05, 0)) * CFrame.Angles(0, 0, math.rad(90))
		ring.Size = Vector3.new(0.05, 0.5, 0.5)
		ring.Transparency = 0.1
		ring.Anchored = true
		ring.CanCollide = false
		ring.CanQuery = false
		ring.CanTouch = false
		ring.CastShadow = false
		ring.Parent = folder or gameCamera
		table.insert(activeEffects, {
			part = ring,
			created = os.clock(),
			duration = 0.55,
			onUpdate = function(alpha)
				local r = 0.5 + alpha * (sz * 3)
				ring.Size = Vector3.new(0.05, r, r)
				ring.Transparency = 0.1 + alpha * 0.9
				ring.Color = getGradientColor(alpha)
			end
		})
	elseif style == 'Burst' then
		local att = Instance.new('Attachment')
		att.Position = groundPos + Vector3.new(0, 0.2, 0)
		att.Parent = workspace.Terrain
		local burst = Instance.new('ParticleEmitter')
		burst.Texture = 'rbxassetid://14736249347'
		burst.Speed = NumberRange.new(10 * (sz / 4), 22 * (sz / 4))
		burst.SpreadAngle = Vector2.new(180, 60)
		burst.Lifetime = NumberRange.new(0.35, 0.7)
		burst.Size = NumberSequence.new(0.45 * (sz / 4), 0)
		burst.Color = ColorSequence.new(Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value), Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value))
		burst.LightEmission = 1
		burst.Parent = att
		burst:Emit(math.floor(25 * (sz / 4)))
		task.delay(1, function()
			att:Destroy()
		end)
	elseif style == 'Dust' then
		local att = Instance.new('Attachment')
		att.Position = groundPos + Vector3.new(0, 0.2, 0)
		att.Parent = workspace.Terrain
		local dust = Instance.new('ParticleEmitter')
		dust.Texture = 'rbxassetid://252076207'
		dust.Speed = NumberRange.new(3 * (sz / 4), 8 * (sz / 4))
		dust.SpreadAngle = Vector2.new(180, 20)
		dust.Lifetime = NumberRange.new(0.5, 0.9)
		dust.Size = NumberSequence.new(sz * 0.4, sz * 1.1)
		dust.Color = ColorSequence.new(Color3.fromRGB(220, 220, 220))
		dust.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0.3),
			NumberSequenceKeypoint.new(1, 1)
		})
		dust.Parent = att
		dust:Emit(math.floor(18 * (sz / 4)))
		task.delay(1.2, function()
			att:Destroy()
		end)
	elseif style == 'Crater' then
		for ringIdx = 1, 2 do
			local ring = Instance.new('Part')
			ring.Shape = Enum.PartType.Cylinder
			ring.Material = Enum.Material.Neon
			ring.Color = ringIdx == 1 and Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value) or Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value)
			ring.CFrame = CFrame.new(groundPos + Vector3.new(0, 0.03 * ringIdx, 0)) * CFrame.Angles(0, 0, math.rad(90))
			ring.Size = Vector3.new(0.04, 0.4, 0.4)
			ring.Transparency = 0.15
			ring.Anchored = true
			ring.CanCollide = false
			ring.CanQuery = false
			ring.CanTouch = false
			ring.CastShadow = false
			ring.Parent = folder or gameCamera
			local delayOffset = (ringIdx - 1) * 0.08
			table.insert(activeEffects, {
				part = ring,
				created = os.clock() + delayOffset,
				duration = 0.5,
				onUpdate = function(alpha)
					local r = 0.4 + alpha * (sz * (2 + ringIdx * 0.7))
					ring.Size = Vector3.new(0.04, r, r)
					ring.Transparency = 0.15 + alpha * 0.85
				end
			})
		end
	elseif style == 'Pillar' then
		local pillar = Instance.new('Part')
		pillar.Shape = Enum.PartType.Cylinder
		pillar.Material = Enum.Material.Neon
		pillar.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
		local pHeight = sz * 2.5
		local pRadius = sz * 0.8
		pillar.Size = Vector3.new(pHeight, pRadius, pRadius)
		pillar.CFrame = CFrame.new(groundPos + Vector3.new(0, pHeight / 2, 0)) * CFrame.Angles(0, 0, math.rad(90))
		pillar.Transparency = 0.2
		pillar.Anchored = true
		pillar.CanCollide = false
		pillar.CanQuery = false
		pillar.CanTouch = false
		pillar.CastShadow = false
		pillar.Parent = folder or gameCamera
		table.insert(activeEffects, {
			part = pillar,
			created = os.clock(),
			duration = 0.5,
			onUpdate = function(alpha)
				pillar.Transparency = 0.2 + alpha * 0.8
				pillar.Color = getGradientColor(alpha)
			end
		})
	end
end

local function hookHumanoid(hum)
	if not hum then return end
	Breadcrumbs:Clean(hum.StateChanged:Connect(function(old, new)
		if new == Enum.HumanoidStateType.Jumping then
			triggerJumpEffect()
		elseif new == Enum.HumanoidStateType.Landed or (old == Enum.HumanoidStateType.Freefall and (new == Enum.HumanoidStateType.Running or new == Enum.HumanoidStateType.Landed)) then
			triggerLandedEffect()
		end
	end))
	Breadcrumbs:Clean(hum.Jumping:Connect(function(active)
		if active then
			triggerJumpEffect()
		end
	end))
end

local function setupCharacter(char)
	if not char then return end
	local root = char.RootPart or char.HumanoidRootPart
	if not root then return end
	if char.Character then
		raycastParams.FilterDescendantsInstances = {char.Character}
	end

	if point then point.Parent = root end
	if point2 then point2.Parent = root end
	if trail then trail.Parent = gameCamera end
	if particlePoint then particlePoint.Parent = root end
	lastPos = root.Position
end

local function updateVisibility()
	local isTrail = Type and Type.Value == 'Trail'
	local isParticles = Type and (Type.Value == 'Particles' or Type.Value == 'Aura')
	local isCustomParticle = isParticles and ParticleStyle and ParticleStyle.Value == 'Custom'

	if Texture and Texture.Object then
		Texture.Object.Visible = isTrail or isCustomParticle
	end
	if ParticleStyle and ParticleStyle.Object then
		ParticleStyle.Object.Visible = isParticles
	end
	if JumpStyle and JumpStyle.Object then
		JumpStyle.Object.Visible = JumpEffect and JumpEffect.Enabled
	end
	if JumpSize and JumpSize.Object then
		JumpSize.Object.Visible = JumpEffect and JumpEffect.Enabled
	end
	if LandedStyle and LandedStyle.Object then
		LandedStyle.Object.Visible = LandedEffect and LandedEffect.Enabled
	end
	if LandedSize and LandedSize.Object then
		LandedSize.Object.Visible = LandedEffect and LandedEffect.Enabled
	end
end

Breadcrumbs = vape.Legit:CreateModule({
	Name = 'Breadcrumbs',
	Function = function(callback)
		if callback then
			folder = Instance.new('Folder')
			folder.Name = 'BreadcrumbsEffects'
			folder.Parent = gameCamera
			Breadcrumbs:Clean(folder)

			local mode = Type and Type.Value or 'Trail'
			if mode == 'Trail' then
				point = Instance.new('Attachment')
				point.Position = Vector3.new(0, Thickness.Value - 2.7, 0)
				point2 = Instance.new('Attachment')
				point2.Position = Vector3.new(0, -Thickness.Value - 2.7, 0)
				trail = Instance.new('Trail')
				trail.Texture = (Texture.Value == '' or Texture.Value:find('roblox.com') or Texture.Value:find('rbxasset')) and (Texture.Value == '' and 'http://www.roblox.com/asset/?id=14166981368' or Texture.Value) or getcustomasset(Texture.Value)
				trail.TextureMode = Enum.TextureMode.Static
				trail.Color = ColorSequence.new(Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value), Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value))
				trail.Lifetime = Lifetime.Value
				trail.Attachment0 = point
				trail.Attachment1 = point2
				trail.FaceCamera = true

				Breadcrumbs:Clean(trail)
				Breadcrumbs:Clean(point)
				Breadcrumbs:Clean(point2)
			elseif mode == 'Particles' or mode == 'Aura' then
				particlePoint = Instance.new('Attachment')
				particlePoint.Position = mode == 'Aura' and Vector3.new(0, 0, 0) or Vector3.new(0, -2.7, 0)
				emitter = Instance.new('ParticleEmitter')
				emitter.Texture = getParticleTexture()
				emitter.Lifetime = NumberRange.new(math.max(Lifetime.Value * 0.4, 0.2), Lifetime.Value)
				emitter.Rate = mode == 'Aura' and 35 or 25
				emitter.Speed = mode == 'Aura' and NumberRange.new(1.5, 3.5) or NumberRange.new(0, 1.5)
				emitter.SpreadAngle = mode == 'Aura' and Vector2.new(180, 180) or Vector2.zero
				emitter.Drag = mode == 'Aura' and 3 or 0
				emitter.Size = NumberSequence.new({
					NumberSequenceKeypoint.new(0, Thickness.Value * 2 + 0.2),
					NumberSequenceKeypoint.new(1, 0)
				})
				emitter.Color = ColorSequence.new(Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value), Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value))
				emitter.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.8, 0.2),
					NumberSequenceKeypoint.new(1, 1)
				})
				emitter.LightEmission = 0.8
				emitter.Parent = particlePoint
				Breadcrumbs:Clean(emitter)
				Breadcrumbs:Clean(particlePoint)
			end

			Breadcrumbs:Clean(runService.RenderStepped:Connect(function()
				local now = os.clock()
				for i = #activeEffects, 1, -1 do
					local effect = activeEffects[i]
					local elapsed = now - effect.created
					if elapsed < 0 then continue end
					local alpha = math.clamp(elapsed / effect.duration, 0, 1)
					if effect.onUpdate then
						effect.onUpdate(alpha, elapsed)
					end
					if alpha >= 1 then
						if effect.part and effect.part.Parent then
							effect.part:Destroy()
						end
						table.remove(activeEffects, i)
					end
				end

				if not entitylib.isAlive then return end
				local root = entitylib.character.RootPart
				local curMode = Type and Type.Value or 'Trail'

				if curMode == 'Particles' and emitter then
					emitter.Enabled = root.Velocity.Magnitude > 0.8
				elseif curMode == 'Aura' then
					if emitter then emitter.Enabled = true end
					local t = now * 3
					local orbRadius = Thickness.Value * 2 + 1.8
					local orb1Pos = root.Position + Vector3.new(math.cos(t) * orbRadius, math.sin(t * 1.5) * 0.4, math.sin(t) * orbRadius)
					local orb2Pos = root.Position + Vector3.new(math.cos(t + math.pi) * orbRadius, -math.sin(t * 1.5) * 0.4, math.sin(t + math.pi) * orbRadius)

					if not auraOrb1 then
						auraOrb1 = Instance.new('Part')
						auraOrb1.Shape = Enum.PartType.Ball
						auraOrb1.Material = Enum.Material.Neon
						auraOrb1.Size = Vector3.new(0.35, 0.35, 0.35)
						auraOrb1.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
						auraOrb1.Anchored = true
						auraOrb1.CanCollide = false
						auraOrb1.CanQuery = false
						auraOrb1.CanTouch = false
						auraOrb1.CastShadow = false
						auraOrb1.Parent = folder or gameCamera
						Breadcrumbs:Clean(auraOrb1)
					end
					if not auraOrb2 then
						auraOrb2 = Instance.new('Part')
						auraOrb2.Shape = Enum.PartType.Ball
						auraOrb2.Material = Enum.Material.Neon
						auraOrb2.Size = Vector3.new(0.35, 0.35, 0.35)
						auraOrb2.Color = Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value)
						auraOrb2.Anchored = true
						auraOrb2.CanCollide = false
						auraOrb2.CanQuery = false
						auraOrb2.CanTouch = false
						auraOrb2.CastShadow = false
						auraOrb2.Parent = folder or gameCamera
						Breadcrumbs:Clean(auraOrb2)
					end
					if auraOrb1 then
						auraOrb1.Position = orb1Pos
						auraOrb1.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
					end
					if auraOrb2 then
						auraOrb2.Position = orb2Pos
						auraOrb2.Color = Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value)
					end
				elseif curMode == 'Dots' then
					local dist = (root.Position - lastPos).Magnitude
					if dist >= (Thickness.Value * 1.5 + 1.2) then
						lastPos = root.Position
						local dot = Instance.new('Part')
						dot.Shape = Enum.PartType.Ball
						dot.Material = Enum.Material.Neon
						local dSize = math.max(Thickness.Value, 0.15)
						dot.Size = Vector3.new(dSize, dSize, dSize)
						dot.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
						dot.CFrame = CFrame.new(root.Position - Vector3.new(0, 2.5, 0))
						dot.Anchored = true
						dot.CanCollide = false
						dot.CanQuery = false
						dot.CanTouch = false
						dot.CastShadow = false
						dot.Parent = folder or gameCamera
						local initSize = dot.Size
						table.insert(activeEffects, {
							part = dot,
							created = os.clock(),
							duration = Lifetime.Value,
							onUpdate = function(alpha)
								dot.Transparency = alpha
								dot.Size = initSize * (1 - alpha * 0.4)
								dot.Color = getGradientColor(alpha)
							end
						})
					end
				elseif curMode == 'Rings' then
					local dist = (root.Position - lastPos).Magnitude
					if dist >= 2.5 then
						lastPos = root.Position
						local ray = workspace:Raycast(root.Position, Vector3.new(0, -6, 0), raycastParams)
						local groundPos = ray and ray.Position or (root.Position - Vector3.new(0, 2.8, 0))
						local ring = Instance.new('Part')
						ring.Shape = Enum.PartType.Cylinder
						ring.Material = Enum.Material.Neon
						ring.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
						ring.CFrame = CFrame.new(groundPos + Vector3.new(0, 0.03, 0)) * CFrame.Angles(0, 0, math.rad(90))
						ring.Size = Vector3.new(0.04, 0.4, 0.4)
						ring.Transparency = 0.2
						ring.Anchored = true
						ring.CanCollide = false
						ring.CanQuery = false
						ring.CanTouch = false
						ring.CastShadow = false
						ring.Parent = folder or gameCamera
						local maxR = Thickness.Value * 3 + 1.5
						table.insert(activeEffects, {
							part = ring,
							created = os.clock(),
							duration = Lifetime.Value,
							onUpdate = function(alpha)
								local r = 0.4 + alpha * maxR
								ring.Size = Vector3.new(0.04, r, r)
								ring.Transparency = 0.2 + alpha * 0.8
								ring.Color = getGradientColor(alpha)
							end
						})
					end
				elseif curMode == 'AfterImage' then
					if root.Velocity.Magnitude > 1.5 and (now - lastAfterImage) >= 0.25 then
						lastAfterImage = now
						local char = entitylib.character.Character
						if char then
							for _, part in char:GetChildren() do
								if part:IsA('BasePart') and part.Name ~= 'HumanoidRootPart' and part.Transparency < 1 then
									local ghost = Instance.new('Part')
									ghost.Size = part.Size
									ghost.CFrame = part.CFrame
									ghost.Material = Enum.Material.Neon
									ghost.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
									ghost.Transparency = 0.35
									ghost.Anchored = true
									ghost.CanCollide = false
									ghost.CanQuery = false
									ghost.CanTouch = false
									ghost.CastShadow = false
									ghost.Parent = folder or gameCamera
									table.insert(activeEffects, {
										part = ghost,
										created = os.clock(),
										duration = Lifetime.Value * 0.6,
										onUpdate = function(alpha)
											ghost.Transparency = 0.35 + alpha * 0.65
											ghost.Color = getGradientColor(alpha)
										end
									})
								end
							end
						end
					end
				elseif curMode == 'Line' then
					local dist = (root.Position - lastPos).Magnitude
					if dist >= 1 then
						if lastPos ~= Vector3.zero and dist < 15 then
							local p1 = lastPos - Vector3.new(0, 2.6, 0)
							local p2 = root.Position - Vector3.new(0, 2.6, 0)
							local seg = Instance.new('Part')
							seg.Shape = Enum.PartType.Cylinder
							seg.Material = Enum.Material.Neon
							local th = math.max(Thickness.Value * 0.4, 0.08)
							seg.Size = Vector3.new(dist, th, th)
							seg.CFrame = CFrame.new((p1 + p2) / 2, p2) * CFrame.Angles(0, math.rad(90), 0)
							seg.Color = Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value)
							seg.Anchored = true
							seg.CanCollide = false
							seg.CanQuery = false
							seg.CanTouch = false
							seg.CastShadow = false
							seg.Parent = folder or gameCamera
							table.insert(activeEffects, {
								part = seg,
								created = os.clock(),
								duration = Lifetime.Value,
								onUpdate = function(alpha)
									seg.Transparency = alpha
									seg.Color = getGradientColor(alpha)
								end
							})
						end
						lastPos = root.Position
					end
				end
			end))

			Breadcrumbs:Clean(entitylib.Events.LocalAdded:Connect(function(ent)
				setupCharacter(ent)
				hookHumanoid(ent.Humanoid)
			end))

			if entitylib.isAlive then
				setupCharacter(entitylib.character)
				hookHumanoid(entitylib.character.Humanoid)
			end
		else
			for _, effect in activeEffects do
				if effect.part and effect.part.Parent then
					effect.part:Destroy()
				end
			end
			table.clear(activeEffects)
			trail = nil
			point = nil
			point2 = nil
			emitter = nil
			particlePoint = nil
			auraOrb1 = nil
			auraOrb2 = nil
			if folder then
				folder:Destroy()
				folder = nil
			end
		end
	end,
	Tooltip = 'Shows custom trails, particles, and movement effects behind your character'
})

Type = Breadcrumbs:CreateDropdown({
	Name = 'Type',
	List = {'Trail', 'Particles', 'Dots', 'Rings', 'AfterImage', 'Line', 'Aura'},
	Function = function()
		updateVisibility()
		if Breadcrumbs.Enabled then
			Breadcrumbs:Toggle()
			Breadcrumbs:Toggle()
		end
	end,
	Tooltip = 'Trail - Classic ribbon trail\nParticles - Emits particles behind player\nDots - Glowing spheres along your path\nRings - Expanding ground rings\nAfterImage - Transparent character clones\nLine - 3D line connecting path points\nAura - Swirling energy & orbiting orbs'
})

ParticleStyle = Breadcrumbs:CreateDropdown({
	Name = 'Particle Style',
	List = {'Stars', 'Sparkles', 'Smoke', 'Hearts', 'Flames', 'Custom'},
	Default = 'Stars',
	Darker = true,
	Visible = false,
	Function = function()
		updateVisibility()
		if emitter then
			emitter.Texture = getParticleTexture()
		end
	end
})

Texture = Breadcrumbs:CreateTextBox({
	Name = 'Texture',
	Placeholder = 'Texture Id',
	Function = function(enter)
		if enter then
			if trail then
				trail.Texture = (Texture.Value == '' or Texture.Value:find('roblox.com') or Texture.Value:find('rbxasset')) and (Texture.Value == '' and 'http://www.roblox.com/asset/?id=14166981368' or Texture.Value) or getcustomasset(Texture.Value)
			end
			if emitter and ParticleStyle and ParticleStyle.Value == 'Custom' then
				emitter.Texture = getParticleTexture()
			end
		end
	end
})

FadeIn = Breadcrumbs:CreateColorSlider({
	Name = 'Fade In',
	Function = function(hue, sat, val)
		if trail then
			trail.Color = ColorSequence.new(Color3.fromHSV(hue, sat, val), Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value))
		end
		if emitter then
			emitter.Color = ColorSequence.new(Color3.fromHSV(hue, sat, val), Color3.fromHSV(FadeOut.Hue, FadeOut.Sat, FadeOut.Value))
		end
	end
})

FadeOut = Breadcrumbs:CreateColorSlider({
	Name = 'Fade Out',
	Function = function(hue, sat, val)
		if trail then
			trail.Color = ColorSequence.new(Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value), Color3.fromHSV(hue, sat, val))
		end
		if emitter then
			emitter.Color = ColorSequence.new(Color3.fromHSV(FadeIn.Hue, FadeIn.Sat, FadeIn.Value), Color3.fromHSV(hue, sat, val))
		end
	end
})

Lifetime = Breadcrumbs:CreateSlider({
	Name = 'Lifetime',
	Min = 1,
	Max = 10,
	Default = 3,
	Decimal = 10,
	Function = function(val)
		if trail then
			trail.Lifetime = val
		end
		if emitter then
			emitter.Lifetime = NumberRange.new(math.max(val * 0.4, 0.2), val)
		end
	end,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end
})

Thickness = Breadcrumbs:CreateSlider({
	Name = 'Thickness',
	Min = 0.05,
	Max = 3,
	Default = 0.3,
	Decimal = 100,
	Function = function(val)
		if point then
			point.Position = Vector3.new(0, val - 2.7, 0)
		end
		if point2 then
			point2.Position = Vector3.new(0, -val - 2.7, 0)
		end
		if emitter then
			emitter.Size = NumberSequence.new({
				NumberSequenceKeypoint.new(0, val * 2 + 0.2),
				NumberSequenceKeypoint.new(1, 0)
			})
		end
	end,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})

JumpEffect = Breadcrumbs:CreateToggle({
	Name = 'Jump Effect',
	Default = true,
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Spawns an effect on the ground when you jump'
})

JumpStyle = Breadcrumbs:CreateDropdown({
	Name = 'Jump Style',
	List = {'Shockwave', 'Burst', 'Dust', 'Pillar'},
	Default = 'Shockwave',
	Darker = true,
	Visible = false
})

JumpSize = Breadcrumbs:CreateSlider({
	Name = 'Jump Size',
	Min = 1,
	Max = 10,
	Default = 4,
	Decimal = 10,
	Darker = true,
	Visible = false
})

LandedEffect = Breadcrumbs:CreateToggle({
	Name = 'Landed Effect',
	Default = true,
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Spawns an impact effect on the ground when you land'
})

LandedStyle = Breadcrumbs:CreateDropdown({
	Name = 'Landed Style',
	List = {'Shockwave', 'Burst', 'Dust', 'Crater', 'Pillar'},
	Default = 'Shockwave',
	Darker = true,
	Visible = false
})

LandedSize = Breadcrumbs:CreateSlider({
	Name = 'Landed Size',
	Min = 1,
	Max = 10,
	Default = 4,
	Decimal = 10,
	Darker = true,
	Visible = false
})

updateVisibility()
