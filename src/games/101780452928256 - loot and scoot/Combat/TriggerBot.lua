local TriggerBot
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

TriggerBot = vape.Categories.Combat:CreateModule({
	Name = 'TriggerBot',
	Function = function(callback)
		if callback then
			repeat
				local char = lplr.Character
				local hum = char and char:FindFirstChildOfClass('Humanoid')
				local canShoot = char and hum and hum.Health > 0 and not char:GetAttribute('Knocked') and not char:GetAttribute('OnCot')
				local tool = canShoot and ls.getGunTool() or nil
				local ammo = tool and ls.getAmmo(tool)
				local target = (tool and ammo ~= 0) and getTriggerBotTarget() or nil

				if target then
					targetinfo.Targets[target] = os.clock() + 1
					local stats = ls.getGunStats(tool)
					local interval = stats and tonumber(stats.FireInterval) or 0.1
					local cooldown = getShotCooldown(tool)
					local wantHold = stats and stats.Automatic == true and ShootDelay.Value <= interval

					if wantHold and ls.setFiring(true, tool) then
						delayCheck = os.clock() + cooldown
					elseif delayCheck < os.clock() then
						ls.fireOnce(tool)
						delayCheck = os.clock() + cooldown
					end
				else
					ls.setFiring(false, tool)
				end
				task.wait()
			until not TriggerBot.Enabled
			ls.setFiring(false)
		else
			ls.setFiring(false)
		end
	end,
	Tooltip = 'Automatically fires semi & automatic guns when an enemy enters your crosshair'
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
