local PlayerAura
local Style
local Color
local SecondaryColor
local ParticleStyle
local CustomTexture
local Size
local Speed
local Pulse
local Rainbow

local auraFolder
local auraParts = {}
local auraEmitter, auraAtt
local rainbowHue = 0

local particlePresets = {
	Stars = 'rbxassetid://14736249347',
	Flames = 'rbxassetid://589412586',
	Sparkles = 'rbxassetid://258127022',
	Smoke = 'rbxassetid://252076207',
	Hearts = 'rbxassetid://258128463'
}

local function getTexture()
	if ParticleStyle and ParticleStyle.Value ~= 'Custom' then
		return particlePresets[ParticleStyle.Value] or particlePresets.Stars
	end
	return (CustomTexture and CustomTexture.Value ~= '') and CustomTexture.Value or particlePresets.Stars
end

local function getColor1()
	if Rainbow and Rainbow.Enabled then
		return Color3.fromHSV(rainbowHue, Color.Sat, Color.Value)
	end
	return Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)
end

local function getColor2()
	if Rainbow and Rainbow.Enabled then
		return Color3.fromHSV((rainbowHue + 0.3) % 1, SecondaryColor.Sat, SecondaryColor.Value)
	end
	return Color3.fromHSV(SecondaryColor.Hue, SecondaryColor.Sat, SecondaryColor.Value)
end

local function updateVisibility()
	local isParticleMode = Style and (Style.Value == 'Particles' or Style.Value == 'Vortex')
	local isCustom = isParticleMode and ParticleStyle and ParticleStyle.Value == 'Custom'

	if ParticleStyle and ParticleStyle.Object then
		ParticleStyle.Object.Visible = isParticleMode
	end
	if CustomTexture and CustomTexture.Object then
		CustomTexture.Object.Visible = isCustom
	end
	if Pulse and Pulse.Object then
		Pulse.Object.Visible = Style and Style.Value == 'Shield'
	end
end

local function createAuraPart(name, shape)
	local p = Instance.new('Part')
	p.Name = name
	p.Shape = shape or Enum.PartType.Ball
	p.Material = Enum.Material.Neon
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CastShadow = false
	p.Anchored = true
	p.Parent = auraFolder or gameCamera
	table.insert(auraParts, p)
	return p
end

local function cleanAura()
	for _, p in auraParts do
		if p and p.Parent then
			p:Destroy()
		end
	end
	table.clear(auraParts)

	if auraEmitter and auraEmitter.Parent then
		auraEmitter:Destroy()
		auraEmitter = nil
	end
	if auraAtt and auraAtt.Parent then
		auraAtt:Destroy()
		auraAtt = nil
	end
	if auraFolder and auraFolder.Parent then
		auraFolder:Destroy()
		auraFolder = nil
	end
end

local function setupAura()
	cleanAura()
	if not (PlayerAura and PlayerAura.Enabled) then return end

	auraFolder = Instance.new('Folder')
	auraFolder.Name = 'PlayerAuraFolder'
	auraFolder.Parent = gameCamera
	PlayerAura:Clean(auraFolder)

	local curStyle = Style and Style.Value or 'Rings'
	local sz = Size and Size.Value or 2

	if curStyle == 'Rings' then
		local ring1 = createAuraPart('AuraRing1', Enum.PartType.Cylinder)
		ring1.Size = Vector3.new(0.08, sz * 2.2, sz * 2.2)
		local ring2 = createAuraPart('AuraRing2', Enum.PartType.Cylinder)
		ring2.Size = Vector3.new(0.08, sz * 1.8, sz * 1.8)
		local ring3 = createAuraPart('AuraRing3', Enum.PartType.Cylinder)
		ring3.Size = Vector3.new(0.06, sz * 2.6, sz * 2.6)
	elseif curStyle == 'Shield' then
		local shield = createAuraPart('AuraShield', Enum.PartType.Ball)
		shield.Size = Vector3.new(sz * 3, sz * 3.6, sz * 3)
		shield.Transparency = 1 - (Color and Color.Opacity or 0.6)
	elseif curStyle == 'Halo' then
		local halo = createAuraPart('AuraHalo', Enum.PartType.Cylinder)
		halo.Size = Vector3.new(0.06, sz * 1.2, sz * 1.2)
	elseif curStyle == 'Particles' or curStyle == 'Vortex' then
		if entitylib.isAlive and entitylib.character.RootPart then
			auraAtt = Instance.new('Attachment')
			auraAtt.Position = curStyle == 'Vortex' and Vector3.new(0, -2.5, 0) or Vector3.zero
			auraAtt.Parent = entitylib.character.RootPart
			PlayerAura:Clean(auraAtt)

			auraEmitter = Instance.new('ParticleEmitter')
			auraEmitter.Texture = getTexture()
			auraEmitter.Color = ColorSequence.new(getColor1(), getColor2())
			auraEmitter.LightEmission = 0.95
			auraEmitter.LightInfluence = 0
			auraEmitter.Parent = auraAtt
			PlayerAura:Clean(auraEmitter)

			if curStyle == 'Particles' then
				auraEmitter.Rate = 40
				auraEmitter.Lifetime = NumberRange.new(0.6, 1.2)
				auraEmitter.Speed = NumberRange.new(1.5 * sz * 0.5, 3.5 * sz * 0.5)
				auraEmitter.SpreadAngle = Vector2.new(180, 180)
				auraEmitter.Drag = 2.5
				auraEmitter.Size = NumberSequence.new({
					NumberSequenceKeypoint.new(0, sz * 0.5),
					NumberSequenceKeypoint.new(0.7, sz * 0.3),
					NumberSequenceKeypoint.new(1, 0)
				})
				auraEmitter.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0.1),
					NumberSequenceKeypoint.new(0.8, 0.3),
					NumberSequenceKeypoint.new(1, 1)
				})
			elseif curStyle == 'Vortex' then
				auraEmitter.Rate = 50
				auraEmitter.Lifetime = NumberRange.new(1, 1.8)
				auraEmitter.Speed = NumberRange.new(3 * sz * 0.5, 6 * sz * 0.5)
				auraEmitter.VelocitySpread = 20
				auraEmitter.Drag = 1
				auraEmitter.Size = NumberSequence.new({
					NumberSequenceKeypoint.new(0, sz * 0.2),
					NumberSequenceKeypoint.new(0.5, sz * 0.6),
					NumberSequenceKeypoint.new(1, 0)
				})
				auraEmitter.Transparency = NumberSequence.new({
					NumberSequenceKeypoint.new(0, 0),
					NumberSequenceKeypoint.new(0.7, 0.2),
					NumberSequenceKeypoint.new(1, 1)
				})
			end
		end
	end
end

PlayerAura = vape.Categories.Render:CreateModule({
	Name = 'PlayerAura',
	Function = function(callback)
		if callback then
			setupAura()

			PlayerAura:Clean(entitylib.Events.LocalAdded:Connect(function()
				task.defer(setupAura)
			end))

			PlayerAura:Clean(runService.RenderStepped:Connect(function(dt)
				rainbowHue = (rainbowHue + dt * 0.2) % 1
				if not entitylib.isAlive then return end

				local root = entitylib.character.RootPart
				if not root then return end

				local curStyle = Style and Style.Value or 'Rings'
				local spd = Speed and Speed.Value or 1
				local sz = Size and Size.Value or 2
				local t = os.clock() * spd * 2
				local col1 = getColor1()
				local col2 = getColor2()

				if curStyle == 'Rings' then
					local ring1 = auraParts[1]
					local ring2 = auraParts[2]
					local ring3 = auraParts[3]

					if ring1 and ring1.Parent then
						ring1.Color = col1
						ring1.Transparency = 0.25
						ring1.Size = Vector3.new(0.08, sz * 2.2 + math.sin(t) * 0.15, sz * 2.2 + math.sin(t) * 0.15)
						ring1.CFrame = root.CFrame * CFrame.Angles(math.sin(t) * 0.2, t, math.rad(50))
					end
					if ring2 and ring2.Parent then
						ring2.Color = col2
						ring2.Transparency = 0.3
						ring2.Size = Vector3.new(0.08, sz * 1.8 + math.cos(t) * 0.12, sz * 1.8 + math.cos(t) * 0.12)
						ring2.CFrame = root.CFrame * CFrame.Angles(math.cos(t * 1.2) * 0.2, -t * 1.1, math.rad(-45))
					end
					if ring3 and ring3.Parent then
						ring3.Color = col1:Lerp(col2, 0.5)
						ring3.Transparency = 0.4
						ring3.Size = Vector3.new(0.06, sz * 2.6 + math.sin(t * 0.8) * 0.1, sz * 2.6 + math.sin(t * 0.8) * 0.1)
						ring3.CFrame = root.CFrame * CFrame.Angles(t * 0.8, math.sin(t * 0.5) * 0.3, math.rad(80))
					end
				elseif curStyle == 'Shield' then
					local shield = auraParts[1]
					if shield and shield.Parent then
						shield.Color = col1
						local pulseOffset = (Pulse and Pulse.Enabled) and (math.sin(t * 2) * 0.1) or 0
						local pulseScale = 1 + pulseOffset
						shield.Size = Vector3.new(sz * 3 * pulseScale, sz * 3.6 * pulseScale, sz * 3 * pulseScale)
						shield.Transparency = math.clamp((1 - (Color and Color.Opacity or 0.6)) + (pulseOffset * 0.5), 0.1, 0.95)
						shield.CFrame = root.CFrame
					end
				elseif curStyle == 'Halo' then
					local halo = auraParts[1]
					local head = entitylib.character.Head or root
					if halo and halo.Parent and head then
						halo.Color = col1
						halo.Transparency = 0.2
						halo.Size = Vector3.new(0.06, sz * 1.2, sz * 1.2)
						halo.CFrame = head.CFrame * CFrame.new(0, 1.3 + math.sin(t) * 0.08, 0) * CFrame.Angles(math.rad(15), t * 1.5, 0)
					end
				elseif (curStyle == 'Particles' or curStyle == 'Vortex') and auraEmitter then
					auraEmitter.Color = ColorSequence.new(col1, col2)
					if curStyle == 'Vortex' and auraAtt then
						local rotSpeed = t * 2
						auraAtt.Orientation = Vector3.new(0, math.deg(rotSpeed), 0)
					end
				end
			end))
		else
			cleanAura()
		end
	end,
	Tooltip = 'Surrounds your character with a customizable animated visual aura'
})

Style = PlayerAura:CreateDropdown({
	Name = 'Style',
	List = {'Rings', 'Particles', 'Shield', 'Halo', 'Vortex'},
	Function = function()
		updateVisibility()
		if PlayerAura.Enabled then
			setupAura()
		end
	end,
	Tooltip = 'Rings - 3D orbiting energy rings\nParticles - Rising energy particles\nShield - Pulsating spherical forcefield\nHalo - Glowing halo spinning above head\nVortex - Spiraling particle helix'
})

ParticleStyle = PlayerAura:CreateDropdown({
	Name = 'Particle Style',
	List = {'Stars', 'Flames', 'Sparkles', 'Smoke', 'Hearts', 'Custom'},
	Default = 'Stars',
	Darker = true,
	Visible = false,
	Function = function()
		updateVisibility()
		if auraEmitter then
			auraEmitter.Texture = getTexture()
		end
	end
})

CustomTexture = PlayerAura:CreateTextBox({
	Name = 'Texture',
	Placeholder = 'Texture Id',
	Darker = true,
	Visible = false,
	Function = function(enter)
		if enter and auraEmitter and ParticleStyle and ParticleStyle.Value == 'Custom' then
			auraEmitter.Texture = getTexture()
		end
	end
})

Color = PlayerAura:CreateColorSlider({
	Name = 'Aura Color',
	DefaultOpacity = 0.6,
	Function = function()
		if auraEmitter then
			auraEmitter.Color = ColorSequence.new(getColor1(), getColor2())
		end
	end
})

SecondaryColor = PlayerAura:CreateColorSlider({
	Name = 'Accent Color',
	Function = function()
		if auraEmitter then
			auraEmitter.Color = ColorSequence.new(getColor1(), getColor2())
		end
	end
})

Size = PlayerAura:CreateSlider({
	Name = 'Size',
	Min = 0.5,
	Max = 5,
	Default = 2,
	Decimal = 10,
	Function = function()
		if PlayerAura.Enabled then
			setupAura()
		end
	end
})

Speed = PlayerAura:CreateSlider({
	Name = 'Speed',
	Min = 0.2,
	Max = 5,
	Default = 1,
	Decimal = 10
})

Pulse = PlayerAura:CreateToggle({
	Name = 'Pulse',
	Default = true,
	Darker = true,
	Visible = false
})

Rainbow = PlayerAura:CreateToggle({
	Name = 'Rainbow',
	Default = false,
	Tooltip = 'Smoothly cycles aura colors'
})

updateVisibility()
