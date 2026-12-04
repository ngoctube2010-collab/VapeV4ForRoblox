local MagicBullet
local TargetPart
local FOV
local MaxDistance
local Wallcheck

local hooked = false
local oldNamecall

local function getTarget()
	local myChar = lplr.Character
	local myRoot = myChar and myChar:FindFirstChild('HumanoidRootPart')
	if not myRoot then return nil end

	local camPos = gameCamera.CFrame.Position
	local screenCenter = gameCamera.ViewportSize / 2
	local bestPart = nil
	local bestScore = math.huge

	for _, plr in playersService:GetPlayers() do
		if not isEnemy(plr) then continue end
		local char = plr.Character
		if not isAlive(plr, char) then continue end

		local partName = TargetPart.Value
		if partName == 'Random' then
			partName = math.random(1, 2) == 1 and 'Head' or 'HumanoidRootPart'
		end
		local part = char:FindFirstChild(partName) or char:FindFirstChild('HumanoidRootPart') or char:FindFirstChild('Head')
		if not part then continue end

		local dist = (part.Position - myRoot.Position).Magnitude
		if dist > MaxDistance.Value then continue end

		if Wallcheck.Enabled then
			local params = RaycastParams.new()
			params.FilterDescendantsInstances = {myChar, char}
			params.FilterType = Enum.RaycastFilterType.Exclude
			params.IgnoreWater = true
			if workspace:Raycast(camPos, part.Position - camPos, params) then
				continue
			end
		end

		local screenPos, onScreen = gameCamera:WorldToViewportPoint(part.Position)
		if FOV.Value < 360 then
			if not onScreen then continue end
			local fovDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
			if fovDist > FOV.Value * 3 then continue end
			if fovDist < bestScore then
				bestScore = fovDist
				bestPart = part
			end
		else
			if dist < bestScore then
				bestScore = dist
				bestPart = part
			end
		end
	end

	return bestPart
end

MagicBullet = vape.Categories.Combat:CreateModule({
	Name = 'MagicBullet',
	Function = function(callback)
		if callback and not hooked then
			if not hookmetamethod then
				vape:CreateNotification('MagicBullet', 'Executor does not support hookmetamethod', 5, 'alert')
				MagicBullet:Toggle()
				return
			end

			hooked = true
			local shootRemote = ServerEvents and ServerEvents:FindFirstChild('Shoot')
			local wrap = newcclosure or function(f) return f end

			oldNamecall = hookmetamethod(game, '__namecall', wrap(function(self, ...)
				if MagicBullet.Enabled and not checkcaller() and shootRemote and self == shootRemote then
					local method = getnamecallmethod()
					if method == 'FireServer' or method == 'fireServer' then
						local args = {...}
						local targetPart = getTarget()
						if targetPart then
							local toolObj = args[1]
							local count = 1
							if typeof(toolObj) == 'table' and toolObj.Tool and typeof(toolObj.Tool) == 'Instance' then
								count = tonumber(toolObj.Tool:GetAttribute('Projectiles')) or 1
							end

							local hits = {}
							local normal = (gameCamera.CFrame.Position - targetPart.Position).Unit
							for i = 1, count do
								hits[i] = {
									Instance = targetPart,
									Position = targetPart.Position,
									Normal = normal,
									Material = targetPart.Material
								}
							end

							args[4] = 0
							args[5] = hits
							return oldNamecall(self, table.unpack(args))
						end
					end
				end
				return oldNamecall(self, ...)
			end))
		end
	end,
	Tooltip = 'Redirects bullets directly to enemy hitboxes'
})
TargetPart = MagicBullet:CreateDropdown({
	Name = 'Target Part',
	List = {'Head', 'HumanoidRootPart', 'Random'},
	Default = 'Head'
})
FOV = MagicBullet:CreateSlider({
	Name = 'FOV',
	Min = 10,
	Max = 360,
	Default = 360,
	Decimal = 1
})
MaxDistance = MagicBullet:CreateSlider({
	Name = 'Max Distance',
	Min = 50,
	Max = 1000,
	Default = 500,
	Decimal = 1
})
Wallcheck = MagicBullet:CreateToggle({
	Name = 'Wallcheck',
	Default = false
})
