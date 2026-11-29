local BulletTracers
local Mode
local Material
local Color
local Lifetime
local Thickness
local Fade
local ModifyGameBullets
local drawingobjs = {}
local origBulletBeamColor
local origBulletLightColor

local function getMuzzlePosition(tool)
	if not tool then
		return gameCamera.CFrame.Position + (gameCamera.CFrame.LookVector * 2) - Vector3.new(0, 0.5, 0)
	end

	local hold = tool:FindFirstChild('Hold')
	if hold then
		local effects = hold:FindFirstChild('Effects')
		if effects and effects:IsA('BasePart') then
			return effects.Position
		end
		local muzzle = hold:FindFirstChild('Muzzle')
		if muzzle and muzzle:IsA('BasePart') then
			return muzzle.Position
		end
		if hold:IsA('BasePart') then
			return hold.Position
		end
	end

	local handle = tool:FindFirstChild('Handle')
	if handle and handle:IsA('BasePart') then
		return handle.Position
	end

	local char = lplr.Character
	if char and char:FindFirstChild('Head') then
		return char.Head.Position
	end

	return gameCamera.CFrame.Position
end

local function spawnTracer(origin, target)
	if not origin or not target then return end

	local tracerColor = Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)

	if Mode.Value == 'Drawing' and Drawing then
		local obj = Drawing.new('Line')
		obj.Thickness = math.clamp(Thickness.Value * 15, 1, 10)
		obj.Color = tracerColor
		obj.Transparency = Color.Opacity
		drawingobjs[obj] = {origin, target, os.clock()}
		task.delay(Lifetime.Value, function()
			drawingobjs[obj] = nil
			pcall(function()
				obj.Visible = false
				obj:Remove()
			end)
		end)
	else
		local delta = (target - origin)
		local dist = delta.Magnitude
		if dist <= 0.5 then return end
		if dist > 2000 then dist = 2000 end

		local part = Instance.new('Part')
		part.Size = Vector3.new(Thickness.Value, Thickness.Value, dist)
		part.CFrame = CFrame.lookAt(origin + (delta.Unit * (dist / 2)), target)
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Anchored = true
		part.Material = Enum.Material[Material.Value] or Enum.Material.Neon
		part.Color = tracerColor
		part.Transparency = 1 - Color.Opacity
		part.Parent = vape.holder or workspace

		if Fade.Enabled then
			local tween = tweenService:Create(part, TweenInfo.new(Lifetime.Value, Enum.EasingStyle.Linear), {
				Transparency = 1
			})
			tween.Completed:Connect(function()
				tween:Destroy()
			end)
			tween:Play()
		end

		debrisService:AddItem(part, Lifetime.Value)
	end
end

local function updateTemplateBullet()
	if not ModifyGameBullets.Enabled then return end
	if not Bullet then return end

	local tracerColor = Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)
	local beam = Bullet:FindFirstChild('Beam')
	if beam and beam:IsA('Beam') then
		if not origBulletBeamColor then
			origBulletBeamColor = beam.Color
		end
		beam.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, tracerColor),
			ColorSequenceKeypoint.new(1, tracerColor)
		})
		beam.Width0 = Thickness.Value
		beam.Width1 = Thickness.Value
	end

	local light = Bullet:FindFirstChild('Light')
	if light and light:IsA('PointLight') then
		if not origBulletLightColor then
			origBulletLightColor = light.Color
		end
		light.Color = tracerColor
	end
end

BulletTracers = vape.Categories.Render:CreateModule({
	Name = 'BulletTracers',
	Function = function(callback)
		if callback then
			updateTemplateBullet()

			local shootEvent = ServerEvents and ServerEvents:FindFirstChild('Shoot')
			if shootEvent then
				local oldFire
				oldFire = hookfunction(shootEvent.FireServer, function(self, ...)
					local args = {...}
					local p546 = args[1]
					local targetPos = args[2]

					task.spawn(function()
						local origin
						if p546 and typeof(p546) == 'table' and p546.Tool then
							origin = getMuzzlePosition(p546.Tool)
						else
							origin = getMuzzlePosition(getTool())
						end

						if typeof(targetPos) == 'Vector3' then
							spawnTracer(origin, targetPos)
						end
					end)

					return oldFire(self, ...)
				end)

				BulletTracers:Clean(function()
					if oldFire then
						hookfunction(shootEvent.FireServer, oldFire)
					end
				end)
			end

			local lastAmmo = {}
			local function watchTool(tool)
				if not tool or not tool:IsA('Tool') then return end
				local ammo = tool:FindFirstChild('AmmoLoaded')
				if ammo and ammo:IsA('IntValue') then
					lastAmmo[tool] = ammo.Value
					local conn = ammo:GetPropertyChangedSignal('Value'):Connect(function()
						local oldVal = lastAmmo[tool] or ammo.Value
						if ammo.Value < oldVal then
							task.spawn(function()
								local origin = getMuzzlePosition(tool)
								local mouseRay = gameCamera:ViewportPointToRay(gameCamera.ViewportSize.X / 2, gameCamera.ViewportSize.Y / 2)
								local rayParams = RaycastParams.new()
								rayParams.FilterType = Enum.RaycastFilterType.Exclude
								rayParams.FilterDescendantsInstances = {lplr.Character, gameCamera}
								local res = workspace:Raycast(mouseRay.Origin, mouseRay.Direction * 1000, rayParams)
								local target = res and res.Position or (mouseRay.Origin + mouseRay.Direction * 1000)
								spawnTracer(origin, target)
							end)
						end
						lastAmmo[tool] = ammo.Value
					end)
					BulletTracers:Clean(conn)
				end
			end

			local char = lplr.Character
			if char then
				for _, v in char:GetChildren() do
					watchTool(v)
				end
				BulletTracers:Clean(char.ChildAdded:Connect(watchTool))
			end

			BulletTracers:Clean(lplr.CharacterAdded:Connect(function(newChar)
				task.wait(0.5)
				for _, v in newChar:GetChildren() do
					watchTool(v)
				end
				BulletTracers:Clean(newChar.ChildAdded:Connect(watchTool))
			end))

			BulletTracers:Clean(workspace.DescendantAdded:Connect(function(v)
				if not ModifyGameBullets.Enabled then return end
				if v.Name == 'Bullet' then
					local tracerColor = Color3.fromHSV(Color.Hue, Color.Sat, Color.Value)
					local beam = v:FindFirstChild('Beam')
					if beam and beam:IsA('Beam') then
						beam.Color = ColorSequence.new({
							ColorSequenceKeypoint.new(0, tracerColor),
							ColorSequenceKeypoint.new(1, tracerColor)
						})
						beam.Width0 = Thickness.Value
						beam.Width1 = Thickness.Value
					end
					local light = v:FindFirstChild('Light')
					if light and light:IsA('PointLight') then
						light.Color = tracerColor
					end
				end
			end))

			BulletTracers:Clean(runService.RenderStepped:Connect(function()
				for obj, data in drawingobjs do
					local from, vis1 = gameCamera:WorldToViewportPoint(data[1])
					local to, vis2 = gameCamera:WorldToViewportPoint(data[2])
					if vis1 or vis2 then
						obj.Visible = true
						obj.From = Vector2.new(from.X, from.Y)
						obj.To = Vector2.new(to.X, to.Y)
						if Fade.Enabled then
							local progress = math.clamp((os.clock() - data[3]) / Lifetime.Value, 0, 1)
							obj.Transparency = Color.Opacity * (1 - progress)
						end
					else
						obj.Visible = false
					end
				end
			end))
		else
			for obj in drawingobjs do
				pcall(function()
					obj.Visible = false
					obj:Remove()
				end)
			end
			table.clear(drawingobjs)

			if Bullet then
				local beam = Bullet:FindFirstChild('Beam')
				if beam and beam:IsA('Beam') and origBulletBeamColor then
					beam.Color = origBulletBeamColor
				end
				local light = Bullet:FindFirstChild('Light')
				if light and light:IsA('PointLight') and origBulletLightColor then
					light.Color = origBulletLightColor
				end
			end
		end
	end,
	Tooltip = 'Draws visible bullet traces and customizes game bullet beams.'
})

Mode = BulletTracers:CreateDropdown({
	Name = 'Mode',
	List = {'3D Beam', 'Drawing'},
	Default = '3D Beam'
})

Material = BulletTracers:CreateDropdown({
	Name = 'Material',
	List = {'Neon', 'ForceField', 'Glass', 'SmoothPlastic'},
	Default = 'Neon'
})

Color = BulletTracers:CreateColorSlider({
	Name = 'Tracer Color',
	DefaultHue = 0.08,
	DefaultSat = 0.9,
	DefaultValue = 1,
	DefaultOpacity = 0.8,
	Function = function()
		if BulletTracers.Enabled then
			updateTemplateBullet()
		end
	end
})

Lifetime = BulletTracers:CreateSlider({
	Name = 'Lifetime',
	Min = 0.05,
	Max = 2,
	Default = 0.35,
	Decimal = 10,
	Suffix = function(val)
		return val == 1 and 'sec' or 'secs'
	end
})

Thickness = BulletTracers:CreateSlider({
	Name = 'Thickness',
	Min = 0.02,
	Max = 0.5,
	Default = 0.1,
	Decimal = 100,
	Function = function()
		if BulletTracers.Enabled then
			updateTemplateBullet()
		end
	end
})

Fade = BulletTracers:CreateToggle({
	Name = 'Fade',
	Default = true
})

ModifyGameBullets = BulletTracers:CreateToggle({
	Name = 'Modify In-game Bullets',
	Default = true,
	Function = function(callback)
		if callback and BulletTracers.Enabled then
			updateTemplateBullet()
		end
	end,
	Tooltip = 'Also modifies the game bullet beams & lights'
})
