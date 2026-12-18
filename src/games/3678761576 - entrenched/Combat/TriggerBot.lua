local TriggerBot
local Mode
local Targets
local ShootDelay
local Distance
local RespectFireRate
local rayCheck, delayCheck = RaycastParams.new(), os.clock()

local function getTriggerBotTarget()
	rayCheck.FilterDescendantsInstances = {lplr.Character, gameCamera}

	local ray = workspace:Raycast(gameCamera.CFrame.Position, gameCamera.CFrame.LookVector * Distance.Value, rayCheck)
	if ray and ray.Instance then
		for _, entity in entitylib.List do
			if entity.Targetable and entity.Character and (Targets.Players.Enabled and entity.Player or Targets.NPCs.Enabled and entity.NPC) then
				if ray.Instance:IsDescendantOf(entity.Character) and entitylib.isVulnerable(entity) then
					return entity, ray
				end
			end
		end
	end
end

local function getShotCooldown(tool)
	local cooldown = ShootDelay.Value
	if RespectFireRate.Enabled and tool then
		local fireDelay = tonumber(tool:GetAttribute('FireDelay'))
		local rof = tonumber(tool:GetAttribute('rateOfFire'))
		local weaponDelay = fireDelay or (rof and rof > 0 and (60 / rof)) or 0
		if weaponDelay > cooldown then
			cooldown = weaponDelay
		end
	end
	return cooldown
end

local function fireRemote(tool, ray)
	local shootRemote = ServerEvents and ServerEvents:FindFirstChild('Shoot')
	if not shootRemote then return false end

	if tool:GetAttribute('CanFire') == false then
		return false
	end

	local aimOrigin = getAimRay(lplr.Character)
	local origin = aimOrigin or gameCamera.CFrame.Position
	local count = tonumber(tool:GetAttribute('Projectiles')) or 1
	local hits = table.create(count)
	for i = 1, count do
		hits[i] = {
			Instance = ray.Instance,
			Position = ray.Position,
			Normal = ray.Normal,
			Material = ray.Instance.Material
		}
	end

	local ok = pcall(function()
		shootRemote:FireServer({
			Tool = tool,
			Character = lplr.Character,
			Player = lplr
		}, ray.Position, origin, 0, hits)
	end)
	return ok
end

local function fireTriggerBot(ray)
	local tool = getTool() or (lplr.Character and lplr.Character:FindFirstChildOfClass('Tool'))
	if not tool then return false end

	if Mode.Value == 'Remote' then
		if fireRemote(tool, ray) then
			return true, tool
		end
		return false, tool
	end

	tool:Activate()
	return true, tool
end

TriggerBot = vape.Categories.Combat:CreateModule({
	Name = 'TriggerBot',
	Function = function(callback)
		if callback then
			repeat
				local target, ray = getTriggerBotTarget()
				if target and ray and delayCheck < os.clock() then
					local fired, tool = fireTriggerBot(ray)
					if fired then
						delayCheck = os.clock() + getShotCooldown(tool)
					elseif Mode.Value == 'Activate' and mouse1click and (not isrbxactive or isrbxactive()) then
						mouse1click()
						delayCheck = os.clock() + getShotCooldown(tool)
					end
				end

				task.wait()
			until not TriggerBot.Enabled
		end
	end,
	Tooltip = 'Shoots enemies that enter your crosshair (Mobile & PC)'
})
Mode = TriggerBot:CreateDropdown({
	Name = 'Mode',
	List = {'Remote', 'Activate'},
	Default = 'Remote',
	Tooltip = 'Remote fires ServerEvents.Shoot directly (best for mobile); Activate uses Tool:Activate()'
})
Targets = TriggerBot:CreateTargets({
	Players = true,
	NPCs = true
})
ShootDelay = TriggerBot:CreateSlider({
	Name = 'Next Shot Delay',
	Min = 0,
	Max = 1,
	Decimal = 100,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end,
	Tooltip = 'Minimum delay between shots'
})
Distance = TriggerBot:CreateSlider({
	Name = 'Distance',
	Min = 0,
	Max = 1000,
	Default = 1000,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
RespectFireRate = TriggerBot:CreateToggle({
	Name = 'Respect Fire Rate',
	Default = true,
	Tooltip = 'Uses the equipped weapon FireDelay / rateOfFire as minimum cooldown'
})
