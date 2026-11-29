local collectionService = game:GetService('CollectionService')
local replicatedStorage = game:GetService('ReplicatedStorage')

local Cape
local Style
local Texture
local Preset
local CapeMaterial
local CollarToggle
local CapeColor
local CollarColor

local part, collarPart, capeModel, capesurface
local currentPitch = 0
local currentRoll = 0
local currentYaw = 0

local presets = {
	['Standard'] = {
		Color = Color3.fromRGB(52, 71, 52),
		CollarColor = Color3.fromRGB(52, 71, 52),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461',
		AssetName = 'Cape'
	},
	['Black Pelt'] = {
		Color = Color3.fromRGB(35, 35, 35),
		CollarColor = Color3.fromRGB(35, 35, 35),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461',
		AssetName = 'Black Pelt Cape'
	},
	['Grizzly Pelt'] = {
		Color = Color3.fromRGB(86, 57, 36),
		CollarColor = Color3.fromRGB(86, 57, 36),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461',
		AssetName = 'Grizzly Pelt Cape'
	},
	['Polar Pelt'] = {
		Color = Color3.fromRGB(240, 240, 240),
		CollarColor = Color3.fromRGB(240, 240, 240),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461',
		AssetName = 'Polar Pelt Cape'
	},
	['Royal'] = {
		Color = Color3.fromRGB(150, 20, 20),
		CollarColor = Color3.fromRGB(163, 162, 165),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://132704222826855',
		AssetName = 'Season1 Royal Cape'
	},
	['US Independence'] = {
		Color = Color3.fromRGB(30, 45, 90),
		CollarColor = Color3.fromRGB(200, 200, 200),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461',
		AssetName = 'USIndependenceCape'
	},
	['Dead Men'] = {
		Color = Color3.fromRGB(27, 42, 53),
		CollarColor = Color3.fromRGB(163, 162, 165),
		MeshId = 'rbxassetid://91547471581392',
		CollarMeshId = 'rbxassetid://110704241596461',
		AssetName = "Dead Men's Cape"
	}
}

local function restart()
	if Cape and Cape.Enabled then
		Cape:Toggle()
		Cape:Toggle()
	end
end

local function updateVisibility()
	if not (Style and Style.Object) then return end
	local isEnt = Style.Value == 'Entrenched'
	local isCustom = Preset and Preset.Value == 'Custom'

	if Texture and Texture.Object then
		Texture.Object.Visible = not isEnt
	end
	if Preset and Preset.Object then
		Preset.Object.Visible = isEnt
	end
	if CapeMaterial and CapeMaterial.Object then
		CapeMaterial.Object.Visible = isEnt
	end
	if CollarToggle and CollarToggle.Object then
		CollarToggle.Object.Visible = isEnt
	end
	if CapeColor and CapeColor.Object then
		CapeColor.Object.Visible = isEnt and isCustom
	end
	if CollarColor and CollarColor.Object then
		CollarColor.Object.Visible = isEnt and isCustom and (CollarToggle and CollarToggle.Enabled)
	end
end

local function getNativeEntrenchedAsset(assetName)
	local cosmetics = replicatedStorage:FindFirstChild('Customization')
		and replicatedStorage.Customization:FindFirstChild('Accessories')
		and replicatedStorage.Customization.Accessories:FindFirstChild('Cosmetics')
	if cosmetics then
		return cosmetics:FindFirstChild(assetName)
	end
	return nil
end

Cape = vape.Legit:CreateModule({
	Name = 'Cape',
	Function = function(callback)
		if callback then
			local isEntrenched = Style and Style.Value == 'Entrenched'
			currentPitch = 0
			currentRoll = 0
			currentYaw = 0

			if isEntrenched then
				local pinfo = (Preset and presets[Preset.Value]) or presets['Standard']
				local assetName = pinfo.AssetName or 'Cape'
				local nativeAsset = getNativeEntrenchedAsset(assetName)

				if nativeAsset then
					capeModel = nativeAsset:Clone()
					part = capeModel:FindFirstChild('Cape') or capeModel:FindFirstChild('Handle')
					collarPart = capeModel:FindFirstChild('CapeCollar', true)

					for _, desc in capeModel:GetDescendants() do
						if desc:IsA('BasePart') then
							desc.CanCollide = false
							desc.CanQuery = false
							desc.CanTouch = false
							desc.Massless = true
							desc.CastShadow = true
							if desc.Name == 'Handle' then
								desc.Transparency = 1
							end
						end
					end

					if Preset and Preset.Value == 'Custom' and CapeColor and part then
						part.Color = Color3.fromHSV(CapeColor.Hue, CapeColor.Sat, CapeColor.Value)
					end
					if Preset and Preset.Value == 'Custom' and CollarColor and collarPart then
						collarPart.Color = Color3.fromHSV(CollarColor.Hue, CollarColor.Sat, CollarColor.Value)
					end

					capeModel.Parent = gameCamera
					Cape:Clean(capeModel)

					if part then
						pcall(function()
							collectionService:AddTag(part, 'SmartBone')
						end)
					end
				else
					local capeCol = (Preset and Preset.Value == 'Custom' and CapeColor) and Color3.fromHSV(CapeColor.Hue, CapeColor.Sat, CapeColor.Value) or pinfo.Color
					local colMeshId = pinfo.MeshId
					local colMat = (CapeMaterial and Enum.Material[CapeMaterial.Value]) or Enum.Material.Fabric

					part = Instance.new('Part')
					part.Size = Vector3.new(2.456, 2.98, 0.595)
					part.CanCollide = false
					part.CanQuery = false
					part.CanTouch = false
					part.Massless = true
					part.Transparency = 0
					part.Material = colMat
					part.Color = capeCol
					part.CastShadow = true
					part.Parent = gameCamera

					local mesh = Instance.new('SpecialMesh')
					mesh.MeshType = Enum.MeshType.FileMesh
					mesh.MeshId = colMeshId
					mesh.Scale = Vector3.one
					mesh.Parent = part

					Cape:Clean(part)

					if CollarToggle and CollarToggle.Enabled then
						local collarCol = (Preset and Preset.Value == 'Custom' and CollarColor) and Color3.fromHSV(CollarColor.Hue, CollarColor.Sat, CollarColor.Value) or pinfo.CollarColor
						collarPart = Instance.new('Part')
						collarPart.Size = Vector3.new(2.531, 0.417, 1.528)
						collarPart.CanCollide = false
						collarPart.CanQuery = false
						collarPart.CanTouch = false
						collarPart.Massless = true
						collarPart.Transparency = 0
						collarPart.Material = colMat
						collarPart.Color = collarCol
						collarPart.CastShadow = true
						collarPart.Parent = gameCamera

						local cmesh = Instance.new('SpecialMesh')
						cmesh.MeshType = Enum.MeshType.FileMesh
						cmesh.MeshId = pinfo.CollarMeshId
						cmesh.Scale = Vector3.one
						cmesh.Parent = collarPart

						Cape:Clean(collarPart)
					end
				end
			else
				part = Instance.new('Part')
				part.Size = Vector3.new(2, 4, 0.1)
				part.CanCollide = false
				part.CanQuery = false
				part.CanTouch = false
				part.Massless = true
				part.Transparency = 0
				part.Material = Enum.Material.SmoothPlastic
				part.Color = Color3.new()
				part.CastShadow = false
				part.Parent = gameCamera

				capesurface = Instance.new('SurfaceGui')
				capesurface.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
				capesurface.Adornee = part
				capesurface.Parent = part

				local texVal = Texture and Texture.Value or ''
				if texVal:find('.webm') then
					local decal = Instance.new('VideoFrame')
					decal.Video = getcustomasset(texVal)
					decal.Size = UDim2.fromScale(1, 1)
					decal.BackgroundTransparency = 1
					decal.Looped = true
					decal.Parent = capesurface
					decal:Play()
				else
					local decal = Instance.new('ImageLabel')
					decal.Image = texVal ~= '' and (texVal:find('rbxasset') and texVal or getcustomasset(texVal)) or 'rbxassetid://14637958134'
					decal.Size = UDim2.fromScale(1, 1)
					decal.BackgroundTransparency = 1
					decal.Parent = capesurface
				end

				Cape:Clean(part)
			end

			Cape:Clean(runService.RenderStepped:Connect(function(dt)
				if not (entitylib.isAlive and entitylib.character and entitylib.character.RootPart) then return end

				local root = entitylib.character.RootPart
				local torso = entitylib.character.Character:FindFirstChild('UpperTorso') or entitylib.character.Character:FindFirstChild('Torso') or root
				if not torso then return end

				local camDist = (gameCamera.CFrame.Position - gameCamera.Focus.Position).Magnitude
				local isThirdPerson = camDist > 0.6

				if capesurface then
					capesurface.Enabled = isThirdPerson
				end
				if part then
					part.Transparency = isThirdPerson and 0 or 1
				end
				if collarPart then
					collarPart.Transparency = (isThirdPerson and (not CollarToggle or CollarToggle.Enabled)) and 0 or 1
				end
				if capeModel then
					for _, desc in capeModel:GetDescendants() do
						if desc:IsA('BasePart') and desc.Name ~= 'Handle' then
							desc.Transparency = isThirdPerson and 0 or 1
						end
					end
				end

				if not isThirdPerson then return end

				local vel = root.AssemblyLinearVelocity or root.Velocity or Vector3.zero
				local horizontalVel = Vector3.new(vel.X, 0, vel.Z)
				local speed = horizontalVel.Magnitude
				local verticalSpeed = vel.Y

				local relVel = torso.CFrame:VectorToObjectSpace(vel)
				local strafeSpeed = relVel.X

				local t = tick()
				local idleWave = math.sin(t * 3) * 2.5
				local runPitch = math.clamp(speed * 2.3, 0, 72)
				local flutter = (speed > 1) and (math.sin(t * 13) * math.clamp(speed * 0.16, 0, 6) + math.cos(t * 19) * math.clamp(speed * 0.08, 0, 3)) or 0
				local fallPitch = math.clamp(-verticalSpeed * 1.3, -15, 35)

				local targetPitch = 7 + runPitch + idleWave + flutter + fallPitch
				local targetRoll = math.clamp(-strafeSpeed * 1.4, -18, 18) + (speed > 1 and math.cos(t * 7) * 2 or 0)
				local targetYaw = math.clamp(-strafeSpeed * 0.7, -10, 10)

				local factor = math.clamp(dt * 12, 0.01, 1)
				currentPitch = currentPitch + (targetPitch - currentPitch) * factor
				currentRoll = currentRoll + (targetRoll - currentRoll) * factor
				currentYaw = currentYaw + (targetYaw - currentYaw) * factor

				if isEntrenched then
					local capeTopOffset = CFrame.new(0, torso.Size.Y / 2 - 0.15, 0.42)
					local capeRot = CFrame.Angles(math.rad(-currentPitch), math.rad(currentYaw), math.rad(currentRoll))
					local partCenter = CFrame.new(0, -1.45, 0)
					local meshOrientation = CFrame.Angles(0, math.rad(180), 0)

					if part then
						part.CFrame = torso.CFrame * capeTopOffset * capeRot * partCenter * meshOrientation
					end

					if collarPart and (not CollarToggle or CollarToggle.Enabled) then
						collarPart.CFrame = torso.CFrame * CFrame.new(0, torso.Size.Y / 2 + 0.05, 0.05) * meshOrientation
					end

					if part then
						for _, b in part:GetDescendants() do
							if b:IsA('Bone') then
								local bName = b.Name
								local waveDelay = 0
								if bName:find('008') or bName:find('003') or bName:find('013') then
									waveDelay = 0.25
								elseif bName:find('009') or bName:find('004') or bName:find('014') then
									waveDelay = 0.5
								elseif bName:find('010') or bName:find('005') or bName:find('015') then
									waveDelay = 0.75
								elseif bName:find('011') or bName:find('006') or bName:find('016') then
									waveDelay = 1.0
								elseif bName:find('012') or bName:find('007') or bName:find('017') then
									waveDelay = 1.25
								end
								local boneAngle = math.sin(t * 8 - waveDelay * 3) * math.clamp(speed * 0.12 + 1.2, 1, 6)
								local boneSide = math.cos(t * 6 - waveDelay * 2) * math.clamp(speed * 0.06, 0, 3)
								b.Transform = CFrame.Angles(math.rad(boneAngle), math.rad(boneSide), 0)
							end
						end
					end
				else
					local capeTopOffset = CFrame.new(0, torso.Size.Y / 2 - 0.2, 0.45)
					local capeRot = CFrame.Angles(math.rad(-currentPitch), math.rad(currentYaw), math.rad(currentRoll))
					local partCenter = CFrame.new(0, -part.Size.Y / 2, 0)
					part.CFrame = torso.CFrame * capeTopOffset * capeRot * partCenter
				end
			end))
		else
			part = nil
			collarPart = nil
			capeModel = nil
			capesurface = nil
			currentPitch = 0
			currentRoll = 0
			currentYaw = 0
		end
	end,
	Tooltip = 'Add\'s a cape to your character'
})

Style = Cape:CreateDropdown({
	Name = 'Style',
	List = {'Classic', 'Entrenched'},
	Function = function()
		updateVisibility()
		restart()
	end
})

Texture = Cape:CreateTextBox({
	Name = 'Texture',
	Function = restart
})

Preset = Cape:CreateDropdown({
	Name = 'Preset',
	List = {'Standard', 'Black Pelt', 'Grizzly Pelt', 'Polar Pelt', 'Royal', 'US Independence', 'Dead Men', 'Custom'},
	Function = function()
		updateVisibility()
		restart()
	end
})

CapeMaterial = Cape:CreateDropdown({
	Name = 'Cape Material',
	List = {'Fabric', 'SmoothPlastic', 'ForceField', 'Neon', 'DiamondPlate', 'Metal', 'Glass'},
	Function = restart
})

CollarToggle = Cape:CreateToggle({
	Name = 'Collar',
	Default = true,
	Function = function()
		updateVisibility()
		restart()
	end
})

CapeColor = Cape:CreateColorSlider({
	Name = 'Cape Color',
	Function = function(hue, sat, val)
		if part and Style and Style.Value == 'Entrenched' and Preset and Preset.Value == 'Custom' then
			part.Color = Color3.fromHSV(hue, sat, val)
		end
	end
})

CollarColor = Cape:CreateColorSlider({
	Name = 'Collar Color',
	Function = function(hue, sat, val)
		if collarPart and Style and Style.Value == 'Entrenched' and Preset and Preset.Value == 'Custom' then
			collarPart.Color = Color3.fromHSV(hue, sat, val)
		end
	end
})

updateVisibility()
