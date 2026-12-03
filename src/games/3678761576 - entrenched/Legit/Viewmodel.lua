local Spring = {}
Spring.__index = Spring

function Spring.new(Properties)
	local TypeRefined = Properties or {}

	return setmetatable({
		Target = Vector3.new(),
		Position = Vector3.new(),
		Velocity = Vector3.new(),

		Mass = TypeRefined.Mass or 5,
		Force = TypeRefined.Force or 50,
		Damping = TypeRefined.Damping or 4,
		Speed = TypeRefined.Speed or 4
	}, Spring)
end

function Spring:Update(DeltaTime)
	local IterationsThisFrame = math.max(math.round(DeltaTime / ((1 / 60) / 8)), 1)
	local ScaledDeltaTime = (DeltaTime * self.Speed) / IterationsThisFrame

	for _ = 1, IterationsThisFrame do
		local IterationForce = self.Target - self.Position
		local Acceleration = (IterationForce * self.Force) / self.Mass

		Acceleration -= self.Velocity * self.Damping

		self.Velocity += Acceleration * ScaledDeltaTime
		self.Position += self.Velocity * ScaledDeltaTime
	end

	return self.Position
end

local Viewmodel
local Depth
local Horizontal
local Vertical
local Sway
local ForceField
local ColorSl

local vtool
local handle
local old
local moveSpring = Spring.new()
local aimSpring = Spring.new({Speed = 15})

local function setToolTransparency(tool, transparency)
	if not tool then return end
	for _, inst in tool:GetDescendants() do
		if inst:IsA('BasePart') or inst:IsA('Texture') or inst:IsA('Decal') then
			inst.LocalTransparencyModifier = transparency
		end
	end
end

local function clearViewmodel()
	setToolTransparency(old, 0)
	old = nil

	if vtool then
		vtool:Destroy()
		vtool = nil
		handle = nil
	end
end

local function applyMaterial(tool)
	if not tool then return end
	local enabled = ForceField and ForceField.Enabled
	local col = ColorSl and Color3.fromHSV(ColorSl.Hue, ColorSl.Sat, ColorSl.Value)

	for _, part in tool:GetDescendants() do
		if part:IsA('BasePart') then
			part.CanCollide = false
			part.Massless = true
			if enabled then
				part.Material = Enum.Material.ForceField
				if col then
					part.Color = col
				end
			end
		end
	end
end

local function ToolAdded(tool)
	if tool and tool:IsA('Tool') then
		clearViewmodel()

		old = tool
		vtool = tool:Clone()
		handle = vtool:FindFirstChild('Handle') or vtool:FindFirstChildWhichIsA('BasePart')
		vtool.Parent = gameCamera

		applyMaterial(vtool)
		setToolTransparency(old, 1)
	end
end

local function EntityAdded(entity)
	if vtool then
		vtool:Destroy()
		vtool = nil
		handle = nil
	end
	old = nil

	if not entity or not entity.Character then return end

	Viewmodel:Clean(entity.Character.ChildAdded:Connect(ToolAdded))
	Viewmodel:Clean(entity.Character.ChildRemoved:Connect(function(tool)
		if tool == old then
			clearViewmodel()
		end
	end))

	ToolAdded(entity.Character:FindFirstChildWhichIsA('Tool'))
end

Viewmodel = vape.Legit:CreateModule({
	Name = 'Viewmodel',
	Function = function(callback)
		if callback then
			Viewmodel:Clean(entitylib.Events.LocalAdded:Connect(EntityAdded))
			if entitylib.isAlive then
				task.spawn(EntityAdded, entitylib.character)
			end

			Viewmodel:Clean(runService.RenderStepped:Connect(function(dt)
				if handle and handle.Parent then
					local root = entitylib.isAlive and entitylib.character and entitylib.character.RootPart
					moveSpring.Target = root and root.AssemblyLinearVelocity * 0.005 or Vector3.zero

					if Sway.Enabled then
						if moveSpring.Target.Magnitude > 0.1 then
							moveSpring.Target += (gameCamera.CFrame * CFrame.new(math.sin(tick() * 10) * 0.06, 0, 0)).Position - gameCamera.CFrame.Position
						else
							moveSpring.Target += (gameCamera.CFrame * CFrame.new(0, math.sin(tick()) * 0.04, 0)).Position - gameCamera.CFrame.Position
						end
					end

					local cf = (gameCamera.CFrame * CFrame.new(Horizontal.Value, Vertical.Value, -Depth.Value)) + moveSpring:Update(dt)
					aimSpring.Target = gameCamera.CFrame.LookVector
					handle.CFrame = CFrame.lookAlong(cf.Position, aimSpring:Update(dt))
					handle.AssemblyLinearVelocity = Vector3.zero
				end
			end))
		else
			clearViewmodel()
		end
	end,
	Tooltip = 'Custom viewmodel for weapons'
})
Depth = Viewmodel:CreateSlider({
	Name = 'Depth',
	Min = 0,
	Max = 3,
	Default = 2,
	Decimal = 10
})
Horizontal = Viewmodel:CreateSlider({
	Name = 'Horizontal',
	Min = -2,
	Max = 2,
	Default = 1,
	Decimal = 10
})
Vertical = Viewmodel:CreateSlider({
	Name = 'Vertical',
	Min = -2,
	Max = 2,
	Default = -1,
	Decimal = 10
})
Sway = Viewmodel:CreateToggle({
	Name = 'Sway Effect',
	Default = true
})
ForceField = Viewmodel:CreateToggle({
	Name = 'ForceField Effect',
	Function = function(callback)
		if ColorSl and ColorSl.Object then
			ColorSl.Object.Visible = callback
		end
		if Viewmodel.Enabled then
			Viewmodel:Toggle()
			Viewmodel:Toggle()
		end
	end
})
ColorSl = Viewmodel:CreateColorSlider({
	Name = 'Color',
	Function = function(hue, sat, val)
		if vtool and ForceField and ForceField.Enabled then
			local col = Color3.fromHSV(hue, sat, val)
			for _, part in vtool:GetDescendants() do
				if part:IsA('BasePart') then
					part.Color = col
				end
			end
		end
	end,
	Visible = false
})
