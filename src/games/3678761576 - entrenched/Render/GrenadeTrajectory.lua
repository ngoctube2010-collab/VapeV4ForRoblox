local GrenadeTrajectory
local Color
local LineCount
local TrajectoryPoints = {}
local LandingMarker

local cloneref = cloneref or function(obj) return obj end
local runService = cloneref(game:GetService('RunService'))
local playersService = cloneref(game:GetService('Players'))
local gameCamera = workspace.CurrentCamera
local lplr = playersService.LocalPlayer
local vape = shared.vape

local function getEquippedGrenade()
	local char = lplr.Character
	if not char then return nil end
	for _, tool in pairs(char:GetChildren()) do
		if tool:IsA('Tool') then
			if tool:GetAttribute('CanThrow') or tool:GetAttribute('CanLaunchGrenade') or tool.Name:lower():find('grenade') or tool.Name:lower():find('bomb') then
				return tool
			end
		end
	end
	return nil
end

local function cleanTrajectory()
	for _, p in ipairs(TrajectoryPoints) do
		p:Destroy()
	end
	table.clear(TrajectoryPoints)
	if LandingMarker then
		LandingMarker:Destroy()
		LandingMarker = nil
	end
end

local function createPointPart()
	local part = Instance.new('Part')
	part.Size = Vector3.new(0.12, 0.12, 1)
	part.Anchored = true
	part.CanCollide = false
	part.CanQuery = false
	part.CanTouch = false
	part.Material = Enum.Material.Neon
	part.Color = Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)
	part.Transparency = 1 - Color.Opacity
	part.Parent = workspace
	return part
end

local function updateTrajectory()
	local tool = getEquippedGrenade()
	if not tool then
		cleanTrajectory()
		return
	end

	local char = lplr.Character
	if not char then return end
	local head = char:FindFirstChild('Head')
	if not head then return end

	local origin = head.Position
	local lookDir = gameCamera.CFrame.LookVector
	local velocity = tool:GetAttribute('LauncherVelocity') or 80
	local gravity = Vector3.new(0, -(tool:GetAttribute('LauncherGravity') or workspace.Gravity), 0)

	local currentPos = origin
	local currentVel = lookDir * velocity
	local dt = 0.04
	local maxSteps = math.clamp(LineCount.Value, 20, 100)

	local rayParams = RaycastParams.new()
	rayParams.FilterDescendantsInstances = {char}
	rayParams.FilterType = Enum.RaycastFilterType.Exclude

	local points = {currentPos}
	local hitPos = nil

	for i = 1, maxSteps do
		local nextPos = currentPos + (currentVel * dt) + (0.5 * gravity * dt * dt)
		local ray = workspace:Raycast(currentPos, nextPos - currentPos, rayParams)
		if ray then
			table.insert(points, ray.Position)
			hitPos = ray.Position
			break
		end
		table.insert(points, nextPos)
		currentVel = currentVel + (gravity * dt)
		currentPos = nextPos
	end

	-- Render segments
	local segCount = #points - 1
	while #TrajectoryPoints > segCount do
		local last = table.remove(TrajectoryPoints)
		last:Destroy()
	end
	while #TrajectoryPoints < segCount do
		table.insert(TrajectoryPoints, createPointPart())
	end

	for i = 1, segCount do
		local pA = points[i]
		local pB = points[i + 1]
		local part = TrajectoryPoints[i]
		local dist = (pB - pA).Magnitude
		part.Size = Vector3.new(0.12, 0.12, dist)
		part.CFrame = CFrame.lookAt((pA + pB) / 2, pB)
		part.Color = Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)
		part.Transparency = 1 - Color.Opacity
	end

	-- Landing circle marker
	if hitPos then
		if not LandingMarker then
			LandingMarker = Instance.new('Part')
			LandingMarker.Shape = Enum.PartType.Cylinder
			LandingMarker.Size = Vector3.new(0.1, 4, 4)
			LandingMarker.Anchored = true
			LandingMarker.CanCollide = false
			LandingMarker.CanQuery = false
			LandingMarker.CanTouch = false
			LandingMarker.Material = Enum.Material.Neon
			LandingMarker.Parent = workspace
		end
		LandingMarker.Color = Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)
		LandingMarker.Transparency = 1 - (Color.Opacity * 0.8)
		LandingMarker.CFrame = CFrame.new(hitPos) * CFrame.Angles(0, 0, math.rad(90))
	elseif LandingMarker then
		LandingMarker:Destroy()
		LandingMarker = nil
	end
end

local category = (vape.Categories and vape.Categories.Render) or vape.Render

GrenadeTrajectory = category:CreateModule({
	Name = 'GrenadeTrajectory',
	Function = function(callback)
		if callback then
			GrenadeTrajectory:Clean(runService.RenderStepped:Connect(function()
				updateTrajectory()
			end))
		else
			cleanTrajectory()
		end
	end,
	Tooltip = 'Shows predicted flight path and impact point for thrown grenades'
})

Color = GrenadeTrajectory:CreateColorSlider({
	Name = 'Trajectory Color',
	DefaultHue = 0.33,
	DefaultSat = 0.9,
	DefaultValue = 1,
	DefaultOpacity = 0.7
})

LineCount = GrenadeTrajectory:CreateSlider({
	Name = 'Precision Steps',
	Min = 20,
	Max = 80,
	Default = 50
})
