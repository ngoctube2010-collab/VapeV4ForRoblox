local MagicBullet
local TargetPart
local FOV
local ShowFOV
local MaxDistance
local Wallcheck
local ForceHit

local hooked = false
local oldNamecall
local fovCircle

local function updateFOVCircle()
	if not fovCircle then return end
	if MagicBullet.Enabled and ShowFOV.Enabled and FOV.Value < 360 then
		fovCircle.Visible = true
		fovCircle.Radius = FOV.Value * 3
		fovCircle.Position = gameCamera.ViewportSize / 2
	else
		fovCircle.Visible = false
	end
end

local function getTarget()
	local myChar = lplr.Character
	local myRoot = myChar and myChar:FindFirstChild('HumanoidRootPart')
	if not myRoot then return nil, math.huge end

	local camPos = gameCamera.CFrame.Position
	local screenCenter = gameCamera.ViewportSize / 2
	local bestPart = nil
	local bestScore = math.huge
	local bestDist = math.huge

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

		if FOV.Value < 360 then
			local screenPos, onScreen = gameCamera:WorldToViewportPoint(part.Position)
			if not onScreen then continue end
			local fovDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
			if fovDist > FOV.Value * 3 then continue end
			if fovDist < bestScore then
				bestScore = fovDist
				bestPart = part
				bestDist = dist
			end
		else
			if dist < bestScore then
				bestScore = dist
				bestPart = part
				bestDist = dist
			end
		end
	end

	return bestPart, bestDist
end

MagicBullet = vape.Categories.Combat:CreateModule({
	Name = 'MagicBullet',
	Function = function(callback)
		if callback then
			if not hooked then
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
							local argc = select('#', ...)
							local args = {...}
							local targetPart, dist = getTarget()
							if targetPart then
								args[2] = targetPart.Position

								if argc >= 5 and (ForceHit.Enabled or dist <= 100) then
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
								end

								return oldNamecall(self, table.unpack(args, 1, argc))
							end
						end
					end
					return oldNamecall(self, ...)
				end))
			end

			if Drawing and not fovCircle then
				fovCircle = Drawing.new('Circle')
				fovCircle.Thickness = 1
				fovCircle.NumSides = 64
				fovCircle.Filled = false
				fovCircle.Color = Color3.fromRGB(255, 255, 255)
				fovCircle.Transparency = 0.7
			end

			MagicBullet:Clean(runService.RenderStepped:Connect(updateFOVCircle))
		else
			if fovCircle then
				fovCircle.Visible = false
			end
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
ShowFOV = MagicBullet:CreateToggle({
	Name = 'Show FOV',
	Default = false
})
MaxDistance = MagicBullet:CreateSlider({
	Name = 'Max Distance',
	Min = 50,
	Max = 1000,
	Default = 500,
	Decimal = 1
})
ForceHit = MagicBullet:CreateToggle({
	Name = 'Force Hit',
	Default = true
})
Wallcheck = MagicBullet:CreateToggle({
	Name = 'Wallcheck',
	Default = false
})
