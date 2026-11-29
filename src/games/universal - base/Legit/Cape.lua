local Cape
local Style
local Texture
local Preset
local CapeMaterial
local CollarToggle
local CapeColor
local CollarColor

local part, collarPart, motor, collarWeld, capesurface

local presets = {
	['Standard'] = {
		Color = Color3.fromRGB(52, 71, 52),
		CollarColor = Color3.fromRGB(52, 71, 52),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461'
	},
	['Black Pelt'] = {
		Color = Color3.fromRGB(35, 35, 35),
		CollarColor = Color3.fromRGB(35, 35, 35),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461'
	},
	['Grizzly Pelt'] = {
		Color = Color3.fromRGB(86, 57, 36),
		CollarColor = Color3.fromRGB(86, 57, 36),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461'
	},
	['Polar Pelt'] = {
		Color = Color3.fromRGB(240, 240, 240),
		CollarColor = Color3.fromRGB(240, 240, 240),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461'
	},
	['Royal'] = {
		Color = Color3.fromRGB(150, 20, 20),
		CollarColor = Color3.fromRGB(163, 162, 165),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://132704222826855'
	},
	['US Independence'] = {
		Color = Color3.fromRGB(30, 45, 90),
		CollarColor = Color3.fromRGB(200, 200, 200),
		MeshId = 'rbxassetid://72329218411311',
		CollarMeshId = 'rbxassetid://110704241596461'
	},
	['Dead Men'] = {
		Color = Color3.fromRGB(27, 42, 53),
		CollarColor = Color3.fromRGB(163, 162, 165),
		MeshId = 'rbxassetid://91547471581392',
		CollarMeshId = 'rbxassetid://110704241596461'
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

local function createMotor(char)
	if not part then return end
	if motor then
		motor:Destroy()
		motor = nil
	end
	if collarWeld then
		collarWeld:Destroy()
		collarWeld = nil
	end

	local torso = char.Character and (char.Character:FindFirstChild('UpperTorso') or char.Character:FindFirstChild('Torso') or char.RootPart)
	if not torso then return end

	part.Parent = gameCamera

	motor = Instance.new('Motor6D')
	motor.MaxVelocity = 0.08
	motor.Part0 = part
	motor.Part1 = torso

	if Style and Style.Value == 'Entrenched' then
		motor.C0 = CFrame.new(0, 1.45, 0) * CFrame.Angles(0, math.rad(-90), 0)
		motor.C1 = CFrame.new(0, torso.Size.Y / 2, 0.45) * CFrame.Angles(0, math.rad(90), 0)
	else
		motor.C0 = CFrame.new(0, 2, 0) * CFrame.Angles(0, math.rad(-90), 0)
		motor.C1 = CFrame.new(0, torso.Size.Y / 2, 0.45) * CFrame.Angles(0, math.rad(90), 0)
	end
	motor.Parent = part

	if collarPart and CollarToggle and CollarToggle.Enabled then
		collarPart.Parent = gameCamera
		collarPart.CFrame = torso.CFrame * CFrame.new(0, torso.Size.Y / 2, 0)
		collarWeld = Instance.new('WeldConstraint')
		collarWeld.Part0 = collarPart
		collarWeld.Part1 = torso
		collarWeld.Parent = collarPart
	end
end

Cape = vape.Legit:CreateModule({
	Name = 'Cape',
	Function = function(callback)
		if callback then
			local isEntrenched = Style and Style.Value == 'Entrenched'

			if isEntrenched then
				local pinfo = (Preset and presets[Preset.Value]) or presets['Standard']
				local capeCol = (Preset and Preset.Value == 'Custom' and CapeColor) and Color3.fromHSV(CapeColor.Hue, CapeColor.Sat, CapeColor.Value) or pinfo.Color
				local colMeshId = pinfo.MeshId
				local colMat = (CapeMaterial and Enum.Material[CapeMaterial.Value]) or Enum.Material.Fabric

				part = Instance.new('Part')
				part.Size = Vector3.new(2.456, 2.98, 0.595)
				part.CanCollide = false
				part.CanQuery = false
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
					collarPart.Size = Vector3.new(1.8, 0.6, 1.8)
					collarPart.CanCollide = false
					collarPart.CanQuery = false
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
			else
				part = Instance.new('Part')
				part.Size = Vector3.new(2, 4, 0.1)
				part.CanCollide = false
				part.CanQuery = false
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

			Cape:Clean(entitylib.Events.LocalAdded:Connect(createMotor))
			if entitylib.isAlive then
				createMotor(entitylib.character)
			end

			Cape:Clean(runService.RenderStepped:Connect(function()
				if motor and entitylib.isAlive and entitylib.character and entitylib.character.RootPart then
					local velo = math.min(entitylib.character.RootPart.Velocity.Magnitude, 90)
					motor.DesiredAngle = math.rad(6) + math.rad(velo) + (velo > 1 and math.abs(math.cos(tick() * 5)) / 3 or 0)
				end

				local isThirdPerson = (gameCamera.CFrame.Position - gameCamera.Focus.Position).Magnitude > 0.6
				if capesurface then
					capesurface.Enabled = isThirdPerson
				end
				if part then
					part.Transparency = isThirdPerson and 0 or 1
				end
				if collarPart then
					collarPart.Transparency = (isThirdPerson and CollarToggle and CollarToggle.Enabled) and 0 or 1
				end
			end))
		else
			part = nil
			collarPart = nil
			motor = nil
			collarWeld = nil
			capesurface = nil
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
