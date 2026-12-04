local SilentAim
local Mode
local TargetPart
local MagicBullet
local FOV
local ShowFOV
local MaxDistance
local HitChance
local Wallcheck

local hooked = false
local oldNamecall
local fovCircle
local rand = Random.new()

local function updateFOVCircle()
	if not fovCircle then return end
	if SilentAim.Enabled and ShowFOV.Enabled and FOV.Value < 360 then
		fovCircle.Visible = true
		fovCircle.Radius = FOV.Value * 3
		fovCircle.Position = gameCamera.ViewportSize / 2
	else
		fovCircle.Visible = false
	end
end

local function getTarget()
	if rand:NextNumber(0, 100) > HitChance.Value then
		return nil, math.huge
	end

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
			partName = rand:NextInteger(1, 2) == 1 and 'Head' or 'HumanoidRootPart'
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

		if Mode.Value == 'Mouse' or FOV.Value < 360 then
			local screenPos, onScreen = gameCamera:WorldToViewportPoint(part.Position)
			if not onScreen then continue end
			local fovDist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
			if FOV.Value < 360 and fovDist > FOV.Value * 3 then continue end
			local score = Mode.Value == 'Mouse' and fovDist or dist
			if score < bestScore then
				bestScore = score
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

SilentAim = vape.Categories.Combat:CreateModule({
	Name = 'SilentAim',
	Function = function(callback)
		if callback then
			if not hooked then
				if not hookmetamethod then
					vape:CreateNotification('SilentAim', 'Executor does not support hookmetamethod', 5, 'alert')
					SilentAim:Toggle()
					return
				end

				hooked = true
				local wrap = newcclosure or function(f) return f end

				oldNamecall = hookmetamethod(game, '__namecall', wrap(function(self, ...)
					if SilentAim.Enabled and not checkcaller() then
						local method = getnamecallmethod()

						if self == workspace and (method == 'Raycast' or method == 'raycast') then
							local origin, direction, params = ...
							if typeof(origin) == 'Vector3' and typeof(direction) == 'Vector3' and typeof(params) == 'RaycastParams' and params.CollisionGroup == 'Projectiles' then
								local targetPart = getTarget()
								if targetPart then
									local newDir = (targetPart.Position - origin).Unit * direction.Magnitude
									return oldNamecall(self, origin, newDir, params)
								end
							end
						elseif (method == 'FireServer' or method == 'fireServer') and typeof(self) == 'Instance' and self.Name == 'Shoot' and self.Parent == ServerEvents then
							local argc = select('#', ...)
							local args = {...}
							local targetPart, dist = getTarget()
							if targetPart then
								args[2] = targetPart.Position

								if MagicBullet.Enabled and argc >= 5 then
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
								elseif argc >= 5 and dist <= 100 then
									local hits = args[5]
									if typeof(hits) == 'table' and #hits == 0 then
										args[2] = targetPart.Position
									end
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

			SilentAim:Clean(runService.RenderStepped:Connect(updateFOVCircle))
		else
			if fovCircle then
				fovCircle.Visible = false
			end
		end
	end,
	Tooltip = 'Redirects aim and bullets to enemy hitboxes'
})
Mode = SilentAim:CreateDropdown({
	Name = 'Mode',
	List = {'Mouse', 'Distance'},
	Default = 'Mouse'
})
TargetPart = SilentAim:CreateDropdown({
	Name = 'Target Part',
	List = {'Head', 'HumanoidRootPart', 'Random'},
	Default = 'Head'
})
MagicBullet = SilentAim:CreateToggle({
	Name = 'Magic Bullet',
	Default = true
})
FOV = SilentAim:CreateSlider({
	Name = 'FOV',
	Min = 10,
	Max = 360,
	Default = 180,
	Decimal = 1
})
ShowFOV = SilentAim:CreateToggle({
	Name = 'Show FOV',
	Default = false
})
MaxDistance = SilentAim:CreateSlider({
	Name = 'Max Distance',
	Min = 50,
	Max = 1000,
	Default = 500,
	Decimal = 1
})
HitChance = SilentAim:CreateSlider({
	Name = 'Hit Chance',
	Min = 1,
	Max = 100,
	Default = 100,
	Decimal = 1
})
Wallcheck = SilentAim:CreateToggle({
	Name = 'Wallcheck',
	Default = false
})
