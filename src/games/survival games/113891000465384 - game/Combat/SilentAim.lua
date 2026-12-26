local SilentAim
local Target
local Mode
local TargetPart
local FOV
local MaxDistance
local HitChance
local HeadshotChance
local Projectile
local CircleColor
local CircleTransparency
local CircleFilled
local CircleObject
local old
local rand = Random.new()
local rayCheck = RaycastParams.new()
rayCheck.FilterType = Enum.RaycastFilterType.Exclude

local function getMousePosition()
	if inputService.TouchEnabled then
		return gameCamera.ViewportSize / 2
	end
	return inputService:GetMouseLocation()
end

local function normalizeWeaponName(name)
	return tostring(name):lower():gsub('%s+', '_')
end

local function getHeldWeapon()
	local char = lplr.Character
	if not char or not sg.Weapons or not sg.Weapons.rows then
		return nil
	end

	local rows = sg.Weapons.rows
	for _, attr in {'Held', 'HeldItem', 'Item', 'Weapon', 'ItemId'} do
		local val = char:GetAttribute(attr)
		if type(val) == 'string' and val ~= '' then
			local key = normalizeWeaponName(val)
			if rows[key] then
				return rows[key], char
			end
		end
	end

	for _, child in char:GetChildren() do
		if child:IsA('Tool') or child:IsA('Model') then
			for _, attr in {'ItemId', 'Item', 'Weapon'} do
				local val = child:GetAttribute(attr)
				if type(val) == 'string' and val ~= '' then
					local key = normalizeWeaponName(val)
					if rows[key] then
						return rows[key], char
					end
				end
			end
			local key = normalizeWeaponName(child.Name)
			if rows[key] then
				return rows[key], char
			end
		end
	end

	return nil
end

local function getProjectileStats()
	local weapon, char = getHeldWeapon()
	if not weapon or not char then
		return nil
	end

	local act = char:GetAttribute('Act')
	if weapon.class == 'bow' and weapon.bow then
		local bow = weapon.bow
		local speed = bow.speedMax
		if act == 'draw' then
			local actAt = char:GetAttribute('ActAt')
			if type(actAt) == 'number' then
				local ok, now = pcall(function()
					return workspace:GetServerTimeNow()
				end)
				if ok and now >= actAt and (now - actAt) < 10 then
					local draw = math.clamp((now - actAt) / bow.drawS, 0, 1)
					speed = bow.speedMin + (bow.speedMax - bow.speedMin) * draw
				end
			end
		end
		return speed, bow.gravity
	elseif weapon.class == 'blowgun' and weapon.blowgun then
		return weapon.blowgun.speed, weapon.blowgun.gravity
	elseif weapon.class == 'spear' and weapon.thrown and act == 'raise' then
		return weapon.thrown.speed, weapon.thrown.gravity
	elseif weapon.class == 'throw' and weapon.throw then
		return weapon.throw.speed, weapon.throw.gravity
	end

	return nil
end

local function getTargetPartName()
	if TargetPart.Value == 'Head' then
		return 'Head'
	end
	return rand.NextNumber(rand, 0, 100) < HeadshotChance.Value and 'Head' or 'RootPart'
end

local function getClosestSurfacePoint(entity, origin)
	local cmag, closest = math.huge, entity.RootPart.Position
	for _, part in entity.Character:GetChildren() do
		if part:IsA('BasePart') then
			local pos = part:GetClosestPointOnSurface(origin)
			local mag = (pos - origin).Magnitude
			if mag < cmag then
				closest, cmag = pos, mag
			end
		end
	end
	return closest
end

local function aimHook(...)
	local res = table.pack(old(...))
	local origin = res[1]
	local dir = res[2]
	if typeof(origin) ~= 'Vector3' or typeof(dir) ~= 'Vector3' then
		return unpack(res, 1, res.n)
	end

	if rand.NextNumber(rand, 0, 100) > HitChance.Value then
		return unpack(res, 1, res.n)
	end

	local partName = getTargetPartName()
	local entity = entitylib['Entity'..Mode.Value]({
		Range = Mode.Value == 'Mouse' and FOV.Value or MaxDistance.Value,
		Wallcheck = Target.Walls.Enabled or nil,
		Part = partName,
		Origin = origin,
		Players = Target.Players.Enabled,
		NPCs = Target.NPCs.Enabled
	})

	if entity and (entity[partName].Position - origin).Magnitude <= MaxDistance.Value then
		local hitPos = TargetPart.Value == 'Closest' and getClosestSurfacePoint(entity, origin) or entity[partName].Position

		if Projectile.Enabled then
			local speed, gravity = getProjectileStats()
			if speed and gravity then
				rayCheck.FilterDescendantsInstances = {entity.Character, lplr.Character, gameCamera}
				rayCheck.CollisionGroup = entity[partName].CollisionGroup
				local vel = sg.VelocityTracker and sg.VelocityTracker:Get(entity.RootPart, 0.15) or entity.RootPart.AssemblyLinearVelocity
				local calc = prediction.SolveTrajectory(origin, speed, gravity, hitPos, vel, workspace.Gravity, entity.HipHeight, nil, rayCheck)
				if calc then
					hitPos = calc
				end
			end
		end

		targetinfo.Targets[entity] = os.clock() + 1
		local mag = dir.Magnitude
		res[2] = CFrame.lookAt(origin, hitPos).LookVector * (mag > 0 and mag or 1)
	end

	return unpack(res, 1, res.n)
end

SilentAim = vape.Categories.Combat:CreateModule({
	Name = 'SilentAim',
	Function = function(callback)
		if CircleObject then
			CircleObject.Visible = callback and Mode.Value == 'Mouse'
		end
		if callback then
			old = hookfunction(sg.CameraController.aim, function(...)
				return aimHook(...)
			end)
			SilentAim:Clean(runService.RenderStepped:Connect(function()
				if CircleObject then
					CircleObject.Position = getMousePosition()
				end
			end))
		else
			if old then
				restorefunction(sg.CameraController.aim)
				old = nil
			end
		end
	end,
	Tooltip = 'Silently aims melee and ranged weapons at targets'
})
Target = SilentAim:CreateTargets({
	Players = true,
	NPCs = true
})
Mode = SilentAim:CreateDropdown({
	Name = 'Mode',
	List = {'Mouse', 'Position'},
	Function = function(val)
		if FOV then
			FOV.Object.Visible = val == 'Mouse'
		end
		if CircleObject then
			CircleObject.Visible = SilentAim.Enabled and val == 'Mouse'
		end
	end
})
TargetPart = SilentAim:CreateDropdown({
	Name = 'Part',
	List = {'RootPart', 'Head', 'Closest'}
})
FOV = SilentAim:CreateSlider({
	Name = 'FOV',
	Min = 1,
	Max = 1000,
	Default = 200,
	Function = function(val)
		if CircleObject then
			CircleObject.Radius = val
		end
	end
})
MaxDistance = SilentAim:CreateSlider({
	Name = 'Max Distance',
	Min = 10,
	Max = 500,
	Default = 250,
	Suffix = ' studs'
})
HitChance = SilentAim:CreateSlider({
	Name = 'Hit Chance',
	Min = 0,
	Max = 100,
	Default = 100,
	Suffix = '%'
})
HeadshotChance = SilentAim:CreateSlider({
	Name = 'Headshot Chance',
	Min = 0,
	Max = 100,
	Default = 25,
	Suffix = '%'
})
Projectile = SilentAim:CreateToggle({
	Name = 'Projectile Prediction',
	Default = true
})
SilentAim:CreateToggle({
	Name = 'FOV Circle',
	Function = function(callback)
		if callback then
			CircleObject = Drawing.new('Circle')
			CircleObject.Filled = CircleFilled.Enabled
			CircleObject.Color = Color3.fromHSV(CircleColor.Hue, CircleColor.Sat, CircleColor.Value)
			CircleObject.Position = getMousePosition()
			CircleObject.Radius = FOV.Value
			CircleObject.NumSides = 100
			CircleObject.Transparency = 1 - CircleTransparency.Value
			CircleObject.Visible = SilentAim.Enabled and Mode.Value == 'Mouse'
		elseif CircleObject then
			CircleObject.Visible = false
			CircleObject:Destroy()
			CircleObject = nil
		end
	end
})
CircleColor = SilentAim:CreateColorSlider({
	Name = 'Circle Color',
	Function = function(hue, sat, val)
		if CircleObject then
			CircleObject.Color = Color3.fromHSV(hue, sat, val)
		end
	end,
	Darker = true
})
CircleTransparency = SilentAim:CreateSlider({
	Name = 'Circle Transparency',
	Min = 0,
	Max = 1,
	Decimal = 10,
	Default = 0.5,
	Function = function(val)
		if CircleObject then
			CircleObject.Transparency = 1 - val
		end
	end,
	Darker = true
})
CircleFilled = SilentAim:CreateToggle({
	Name = 'Circle Filled',
	Function = function(callback)
		if CircleObject then
			CircleObject.Filled = callback
		end
	end,
	Darker = true
})
