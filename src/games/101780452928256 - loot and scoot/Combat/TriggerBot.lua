local TriggerBot
local Mode
local ShootDelay
local Distance
local RespectFireRate
local HeadshotOnly
local rayCheck = RaycastParams.new()
rayCheck.FilterType = Enum.RaycastFilterType.Exclude
local delayCheck = os.clock()

local function getTriggerBotTarget()
	if not gameCamera then
		gameCamera = workspace.CurrentCamera
		if not gameCamera then return nil end
	end

	local filter = {lplr.Character, gameCamera}
	rayCheck.FilterDescendantsInstances = filter

	local origin = gameCamera.CFrame.Position
	local dir = gameCamera.CFrame.LookVector * Distance.Value

	for _ = 1, 6 do
		local ray = workspace:Raycast(origin, dir, rayCheck)
		if not ray or not ray.Instance then
			return nil
		end

		if ls.passesThrough(ray.Instance) then
			table.insert(filter, ray.Instance)
			rayCheck.FilterDescendantsInstances = filter
			continue
		end

		if HeadshotOnly.Enabled and ray.Instance.Name ~= 'Head' then
			return nil
		end

		for _, entity in entitylib.List do
			if entity.Targetable and entity.NPC and entity.Character and ray.Instance:IsDescendantOf(entity.Character) and entitylib.isVulnerable(entity) then
				return entity, ray
			end
		end

		return nil
	end

	return nil
end

local function getShotCooldown(tool)
	local cooldown = ShootDelay.Value
	if RespectFireRate.Enabled and tool then
		local stats = ls.getGunStats(tool)
		local interval = stats and tonumber(stats.FireInterval)
		if interval and interval > cooldown then
			cooldown = interval
		end
	end
	return cooldown
end

local function fireWeapon()
	local tool = ls.getGunTool()
	if not tool then return false end

	if Mode.Value == 'Activate' then
		tool:Activate()
		return true, tool
	end

	if inputService.TouchEnabled then
		if ls.tapButton('Fire') then
			return true, tool
		end
	end

	tool:Activate()
	return true, tool
end

TriggerBot = vape.Categories.Combat:CreateModule({
	Name = 'TriggerBot',
	Function = function(callback)
		if callback then
			repeat
				local target = getTriggerBotTarget()
				if target and delayCheck < os.clock() then
					local fired, tool = fireWeapon()
					if fired then
						targetinfo.Targets[target] = os.clock() + 1
						delayCheck = os.clock() + getShotCooldown(tool)
					end
				end
				task.wait()
			until not TriggerBot.Enabled
		end
	end,
	Tooltip = 'Automatically fires when a Mutant or Boss enters your crosshair (Mobile & PC)'
})
Mode = TriggerBot:CreateDropdown({
	Name = 'Mode',
	List = {'Auto', 'Activate'}
})
RespectFireRate = TriggerBot:CreateToggle({
	Name = 'Respect Fire Rate',
	Default = true,
	Tooltip = 'Matches your gun FireInterval from PistolShared'
})
HeadshotOnly = TriggerBot:CreateToggle({
	Name = 'Headshot Only',
	Default = false
})
ShootDelay = TriggerBot:CreateSlider({
	Name = 'Next Shot Delay',
	Min = 0,
	Max = 1,
	Default = 0.05,
	Decimal = 100,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end
})
Distance = TriggerBot:CreateSlider({
	Name = 'Distance',
	Min = 10,
	Max = 1000,
	Default = 300,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
