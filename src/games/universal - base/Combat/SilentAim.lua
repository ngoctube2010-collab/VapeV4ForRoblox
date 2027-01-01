local mouseClicked
run(function()
	local SilentAim
	local Target
	local Mode
	local Method
	local RayMethod
	local SchedulerPriority
	local IgnoredScripts
	local Range
	local HitChance
	local HeadshotChance
	local AutoFire
	local AutoFireShootDelay
	local AutoFireMode
	local AutoFirePosition
	local Wallbang
	local FunctionHook
	local OthHook
	local CircleColor
	local CircleTransparency
	local CircleFilled
	local CircleObject
	local Projectile
	local ProjectileSpeed
	local ProjectileGravity
	local DebugToggle
	local DebugLine, DebugDot, DebugText
	local lastDebugInfo = {}
	local RaycastWhitelist = RaycastParams.new()
	RaycastWhitelist.FilterType = Enum.RaycastFilterType.Include
	local ProjectileRaycast = RaycastParams.new()
	ProjectileRaycast.RespectCanCollide = true
	local oldnamecall, oldhook, hookmethod
	local rand = Random.new()
	local clickDelay = os.clock()
	local fireOffset = CFrame.new()
	local didOth

	local function getMousePosition()
		if inputService.TouchEnabled then
			return gameCamera.ViewportSize / 2
		end

		return inputService:GetMouseLocation()
	end

	local function getTarget(origin, obj, ignoreChance)
		if not ignoreChance and rand.NextNumber(rand, 0, 100) > (AutoFire.Enabled and 100 or HitChance.Value) then
			return
		end

		local targetPart = (rand.NextNumber(rand, 0, 100) < (AutoFire.Enabled and 100 or HeadshotChance.Value)) and 'Head' or 'RootPart'
		local entity = entitylib['Entity'..Mode.Value]({
			Range = Range.Value,
			Wallcheck = Target.Walls.Enabled and (obj or true) or nil,
			Part = targetPart,
			Origin = origin,
			Players = Target.Players.Enabled,
			NPCs = Target.NPCs.Enabled
		})

		if entity then
			targetinfo.Targets[entity] = os.clock() + 1

			if Projectile.Enabled then
				ProjectileRaycast.FilterDescendantsInstances = {gameCamera, entity.Character}
				ProjectileRaycast.CollisionGroup = entity[targetPart].CollisionGroup
			end

			local hitPos = entity[targetPart].Position
			if not ignoreChance then
				lastDebugInfo = {
					Entity = entity,
					Part = targetPart,
					Pos = hitPos,
					Time = os.clock()
				}
			end
			return entity, entity[targetPart], origin, hitPos
		end

		return nil
	end

	local Hooks = {
		FindPartOnRayWithIgnoreList = {
			Hook = workspace.FindPartOnRayWithIgnoreList,
			Function = function(args)
				if typeof(args[1]) ~= 'Ray' then
					return
				end

				local entity, targetPart, origin, targetPos = getTarget(args[1].Origin, {args[2]})
				if not entity then
					return
				end

				if Wallbang.Enabled then
					return {
						targetPart,
						targetPos,
						targetPart.GetClosestPointOnSurface(targetPart, origin),
						targetPart.Material
					}
				end

				args[1] = Ray.new(origin, CFrame.lookAt(origin, targetPos).LookVector * args[1].Direction.Magnitude)
			end
		},
		Raycast = {
			Hook = workspace.Raycast,
			Function = function(args)
				if typeof(args[1]) ~= 'Vector3' or typeof(args[2]) ~= 'Vector3' or args[3] and typeof(args[3]) ~= 'RaycastParams' then
					return
				end

				if RayMethod.Value ~= 'All' and args[3] and args[3].FilterType ~= Enum.RaycastFilterType[RayMethod.Value] then
					return
				end

				local entity, targetPart, origin, targetPos = getTarget(args[1])
				if not entity then
					return
				end

				args[2] = CFrame.lookAt(origin, targetPos).LookVector * args[2].Magnitude
				if Wallbang.Enabled then
					RaycastWhitelist.FilterDescendantsInstances = {targetPart}
					args[3] = RaycastWhitelist
				end
			end
		},
		ScreenPointToRay = {
			Hook = Instance.new('Camera').ScreenPointToRay,
			Function = function(args)
				if args[3] and type(args[3]) ~= 'number' then
					return
				end

				local entity, targetPart, origin, targetPos = getTarget(gameCamera.CFrame.Position)
				if not entity then
					return
				end

				local direction = CFrame.lookAt(origin, targetPos)
				if Projectile.Enabled then
					local calc = prediction.SolveTrajectory(origin, ProjectileSpeed.Value, ProjectileGravity.Value, targetPos, targetPart.Velocity, workspace.Gravity, entity.HipHeight, nil, ProjectileRaycast)
					if not calc then
						return
					end

					direction = CFrame.lookAt(origin, calc)
				end

				return {
					Ray.new(origin + (args[3] and direction.LookVector * args[3] or Vector3.zero), direction.LookVector)
				}
			end
		},
		Ray = {
			Hook = Ray.new,
			Function = function(args)
				if typeof(args[1]) ~= 'Vector3' or typeof(args[2]) ~= 'Vector3' then
					return
				end

				local entity, targetPart, origin, targetPos = getTarget(args[1])
				if not entity then
					return
				end

				if Projectile.Enabled then
					local calc = prediction.SolveTrajectory(origin, ProjectileSpeed.Value, ProjectileGravity.Value, targetPos, targetPart.Velocity, workspace.Gravity, entity.HipHeight, nil, ProjectileRaycast)
					if not calc then
						return
					end

					args[2] = CFrame.lookAt(origin, calc).LookVector * args[2].Magnitude
				else
					args[2] = CFrame.lookAt(origin, targetPos).LookVector * args[2].Magnitude
				end
			end,
			NoNamecall = true
		}
	}

	local function namecallHook(...)
		if getnamecallmethod() ~= Method.Value then
			return oldnamecall(...)
		end

		if checkcaller() then
			return oldnamecall(...)
		end

		local caller = getcallingscript()
		if typeof(caller) == 'Instance' and caller then
			if table.find(IgnoredScripts.ListEnabled, tostring(caller)) then
				return oldnamecall(...)
			end
		end

		local self, args = ..., {select(2, ...)}
		local data = hookmethod.Function(args)
		if data then
			return unpack(data)
		end

		return oldnamecall(self, unpack(args))
	end

	for _, method in {'FindPartOnRayWithWhitelist', 'FindPartOnRay'} do
		Hooks[method] = table.clone(Hooks.FindPartOnRayWithIgnoreList)
		Hooks[method].Hook = workspace[method]
	end

	Hooks.ViewportPointToRay = table.clone(Hooks.ScreenPointToRay)
	Hooks.ViewportPointToRay.Hook = Instance.new('Camera').ViewportPointToRay

	SilentAim = vape.Categories.Combat:CreateModule({
		Name = 'SilentAim',
		Function = function(callback)
			if CircleObject then
				CircleObject.Visible = callback and Mode.Value == 'Mouse'
			end

			if callback then
				if Method.Value == 'TaskScheduler' then
					local old
					SilentAim:Clean(runService.PostSimulation:Connect(function()
						local entity, _, _, targetPos = getTarget(gameCamera.CFrame.Position)
						if entity then
							old = gameCamera.CFrame
							gameCamera.CFrame = CFrame.lookAt(gameCamera.CFrame.Position, targetPos)
						end
					end))

					local key = httpService:GenerateGUID(false)
					runService:BindToRenderStep(key, SchedulerPriority.Value, function()
						if old then
							gameCamera.CFrame = old
							old = nil
						end
					end)

					SilentAim:Clean(function()
						runService:UnbindFromRenderStep(key)
					end)
				else
					hookmethod = Hooks[Method.Value]
					didOth = OthHook.Enabled

					if FunctionHook.Enabled or hookmethod.NoNamecall then
						oldhook = (OthHook.Enabled and oth.hook or hookfunction)(hookmethod.Hook, function(...)
							if checkcaller() then
								return oldhook(...)
							end

							local caller = getcallingscript()
							if typeof(caller) == 'Instance' and caller then
								if table.find(IgnoredScripts.ListEnabled, tostring(caller)) then
									return oldnamecall(...)
								end
							end

							if hookmethod.NoNamecall then
								local args = {...}
								local data = hookmethod.Function(args)
								if data then
									return unpack(data)
								end

								return oldhook(unpack(args))
							else
								local self, args = ..., {select(2, ...)}
								local data = hookmethod.Function(args)
								if data then
									return unpack(data)
								end

								return oldhook(self, unpack(args))
							end
						end)
					end

					if not hookmethod.NoNamecall then
						oldnamecall = OthHook.Enabled and oth.hook(getrawmetatable(game).__namecall, namecallHook) or hookmetamethod(game, '__namecall', namecallHook)
					end
				end
			else
				if oldhook then
					(didOth and oth.unhook or restorefunction)(hookmethod.Hook)
					oldhook = nil
				end

				if oldnamecall then
					(didOth and oth.unhook or restorefunction)(getrawmetatable(game).__namecall)
					oldnamecall = nil
				end

				if DebugLine then DebugLine.Visible = false end
				if DebugDot then DebugDot.Visible = false end
				if DebugText then DebugText.Visible = false end
				table.clear(lastDebugInfo)
				if shared.vapeLootScoot and shared.vapeLootScoot.setFiring then
					shared.vapeLootScoot.setFiring(false)
				end
			end

			repeat
				if CircleObject then
					CircleObject.Position = getMousePosition()
				end

				if DebugToggle and DebugToggle.Enabled and DebugText then
					local info = lastDebugInfo.Time and (os.clock() - lastDebugInfo.Time) < 0.35 and lastDebugInfo or nil
					local dbgEntity, dbgPart, dbgPos
					if info and info.Entity and info.Entity.Character then
						dbgEntity = info.Entity
						dbgPart = info.Part
						dbgPos = info.Pos
					else
						local e, p, _, pos = getTarget(gameCamera.CFrame.Position, nil, true)
						if e and p then
							dbgEntity = e
							dbgPart = p.Name
							dbgPos = pos
						end
					end

					if dbgEntity and dbgPos then
						local dist = entitylib.isAlive and math.round((dbgPos - entitylib.character.RootPart.Position).Magnitude) or 0
						local name = dbgEntity.Player and dbgEntity.Player.Name or dbgEntity.Character.Name
						local col = Color3.fromRGB(100, 255, 100)

						DebugText.Text = string.format('SilentAim | %s | %s (%s) %d studs', Method.Value, name, tostring(dbgPart), dist)
						DebugText.Color = col
						DebugText.Position = Vector2.new(16, 120)
						DebugText.Visible = true

						local screenPos, onScreen = gameCamera:WorldToViewportPoint(dbgPos)
						if onScreen then
							local mPos = getMousePosition()
							DebugLine.From = mPos
							DebugLine.To = Vector2.new(screenPos.X, screenPos.Y)
							DebugLine.Color = col
							DebugLine.Visible = true

							DebugDot.Position = Vector2.new(screenPos.X, screenPos.Y)
							DebugDot.Color = col
							DebugDot.Visible = true
						else
							DebugLine.Visible = false
							DebugDot.Visible = false
						end
					else
						DebugText.Text = string.format('SilentAim | %s | Target: None', Method.Value)
						DebugText.Color = Color3.fromRGB(255, 180, 80)
						DebugText.Position = Vector2.new(16, 120)
						DebugText.Visible = true
						DebugLine.Visible = false
						DebugDot.Visible = false
					end
				end

				if AutoFire.Enabled then
					local origin = AutoFireMode.Value == 'Camera' and gameCamera.CFrame or entitylib.isAlive and entitylib.character.RootPart.CFrame or CFrame.identity
					local entity = entitylib['Entity'..Mode.Value]({
						Range = Range.Value,
						Wallcheck = Target.Walls.Enabled or nil,
						Part = 'Head',
						Origin = (origin * fireOffset).Position,
						Players = Target.Players.Enabled,
						NPCs = Target.NPCs.Enabled
					})

					local serverEvents = replicatedStorage:FindFirstChild('ServerEvents')
					local shootRemote = serverEvents and serverEvents:FindFirstChild('Shoot')
					local char = lplr.Character
					local tool = char and char:FindFirstChildOfClass('Tool')

					if shootRemote and tool and tool:GetAttribute('ToolType') then
						if entity and clickDelay < os.clock() and tool:GetAttribute('CanFire') ~= false then
							local targetPart = entity.Head or entity.RootPart
							if targetPart then
								local hold = tool:FindFirstChild('Hold')
								local aimPoint = hold and hold:FindFirstChild('AimPoint')
								local aimOrigin = (aimPoint and aimPoint:IsA('Attachment') and aimPoint.WorldPosition) or (origin * fireOffset).Position
								local normal = (aimOrigin - targetPart.Position).Unit
								local count = tonumber(tool:GetAttribute('Projectiles')) or 1
								local hits = table.create(count)
								for i = 1, count do
									hits[i] = {
										Instance = targetPart,
										Position = targetPart.Position,
										Normal = normal,
										Material = targetPart.Material
									}
								end

								pcall(function()
									shootRemote:FireServer({
										Tool = tool,
										Character = char,
										Player = lplr
									}, targetPart.Position, aimOrigin, 0, hits)
								end)

								local fireDelay = tonumber(tool:GetAttribute('FireDelay'))
								local rof = tonumber(tool:GetAttribute('rateOfFire'))
								local weaponDelay = fireDelay or (rof and rof > 0 and (60 / rof)) or 0
								clickDelay = os.clock() + math.max(AutoFireShootDelay.Value, weaponDelay)
							end
						end
					elseif shared.vapeLootScoot and shared.vapeLootScoot.fireAuto then
						local ls = shared.vapeLootScoot
						local canShoot = char and not char:GetAttribute('Knocked') and not char:GetAttribute('OnCot')
						local lsTool = canShoot and ls.getGunTool() or nil
						local ammo = lsTool and ls.getAmmo(lsTool)
						if entity and lsTool and ammo ~= 0 then
							if clickDelay < os.clock() then
								clickDelay = os.clock() + ls.fireAuto(lsTool, AutoFireShootDelay.Value)
							end
						else
							ls.setFiring(false, lsTool)
						end
					elseif entity and tool and clickDelay < os.clock() then
						tool:Activate()
						clickDelay = os.clock() + AutoFireShootDelay.Value
					end
				elseif shared.vapeLootScoot and shared.vapeLootScoot.setFiring then
					shared.vapeLootScoot.setFiring(false)
				end

				task.wait()
			until not SilentAim.Enabled
			if shared.vapeLootScoot and shared.vapeLootScoot.setFiring then
				shared.vapeLootScoot.setFiring(false)
			end
		end,
		ExtraText = function()
			return Method.Value:gsub('FindPartOnRay', '')
		end,
		Tooltip = 'Silently adjusts your aim towards the enemy'
	})
	Target = SilentAim:CreateTargets({
		Players = true
	})
	Mode = SilentAim:CreateDropdown({
		Name = 'Mode',
		List = {'Mouse', 'Position'},
		Function = function(val)
			if CircleObject then
				CircleObject.Visible = SilentAim.Enabled and val == 'Mouse'
			end
		end,
		Tooltip = 'Mouse - Checks for entities near the mouses position\nPosition - Checks for entities near the local character'
	})
	Method = SilentAim:CreateDropdown({
		Name = 'Method',
		List = {'FindPartOnRay', 'FindPartOnRayWithIgnoreList', 'FindPartOnRayWithWhitelist', 'ScreenPointToRay', 'ViewportPointToRay', 'Raycast', 'Ray', 'TaskScheduler'},
		Function = function(val)
			if SilentAim.Enabled then
				SilentAim:Toggle()
				SilentAim:Toggle()
			end

			RayMethod.Object.Visible = val == 'Raycast'
			IgnoredScripts.Object.Visible = val ~= 'TaskScheduler'
			SchedulerPriority.Object.Visible = val == 'TaskScheduler'
		end,
		Tooltip = 'FindPartOnRay* - Deprecated methods of raycasting used in old games\nRaycast - The modern raycast method\n*PointToRay - Method to generate a ray from a screen position\nRay - Used in old games'
	})
	RayMethod = SilentAim:CreateDropdown({
		Name = 'Raycast Type',
		List = {'All', 'Exclude', 'Include'},
		Darker = true,
		Visible = false
	})
	IgnoredScripts = SilentAim:CreateTextList({
		Name = 'Ignored Scripts',
		Default = {'CameraModule'}
	})
	Range = SilentAim:CreateSlider({
		Name = 'Range',
		Min = 1,
		Max = 1000,
		Default = 150,
		Function = function(val)
			if CircleObject then
				CircleObject.Radius = val
			end
		end,
		Suffix = function(val)
			return val == 1 and 'stud' or 'studs'
		end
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
		Default = 65,
		Suffix = '%'
	})
	SchedulerPriority = SilentAim:CreateSlider({
		Name = 'Scheduler Priority',
		Min = -5,
		Max = 5,
		Default = 0,
		Function = function()
			if SilentAim.Enabled then
				SilentAim:Toggle()
				SilentAim:Toggle()
			end
		end,
		Darker = true,
		Visible = false,
		Tooltip = 'Adjust the RenderStepped priority for TaskScheduler, only adjust this if you know what you are doing!'
	})
	AutoFire = SilentAim:CreateToggle({
		Name = 'AutoFire',
		Function = function(callback)
			AutoFireShootDelay.Object.Visible = callback
			AutoFireMode.Object.Visible = callback
			AutoFirePosition.Object.Visible = callback
		end
	})
	AutoFireShootDelay = SilentAim:CreateSlider({
		Name = 'Next Shot Delay',
		Min = 0,
		Max = 1,
		Decimal = 100,
		Visible = false,
		Darker = true,
		Suffix = function(val)
			return val == 1 and 'second' or 'seconds'
		end
	})
	AutoFireMode = SilentAim:CreateDropdown({
		Name = 'Origin',
		List = {'RootPart', 'Camera'},
		Visible = false,
		Darker = true,
		Tooltip = 'Determines the position to check for before shooting'
	})
	AutoFirePosition = SilentAim:CreateTextBox({
		Name = 'Offset',
		Function = function()
			local success, cf = pcall(function()
				return CFrame.new(unpack(AutoFirePosition.Value:split(',')))
			end)

			if success then
				fireOffset = cf
			end
		end,
		Default = '0, 0, 0',
		Visible = false,
		Darker = true
	})
	Wallbang = SilentAim:CreateToggle({Name = 'Wallbang'})
	FunctionHook = SilentAim:CreateToggle({
		Name = 'Function hook',
		Function = function()
			if SilentAim.Enabled then
				SilentAim:Toggle()
				SilentAim:Toggle()
			end
		end,
		Tooltip = 'Hook the function used for index calling (used on some games)'
	})
	OthHook = SilentAim:CreateToggle({
		Name = 'Oth hook',
		Function = function()
			if SilentAim.Enabled then
				SilentAim:Toggle()
				SilentAim:Toggle()
			end
		end,
		Tooltip = 'Hook the function using a less detected method (useful on some games)'
	})
	SilentAim:CreateToggle({
		Name = 'Range Circle',
		Function = function(callback)
			if callback then
				CircleObject = Drawing.new('Circle')
				CircleObject.Filled = CircleFilled.Enabled
				CircleObject.Color = Color3.fromHSV(CircleColor.Hue, CircleColor.Sat, CircleColor.Value)
				CircleObject.Position = vape.gui.AbsoluteSize / 2
				CircleObject.Radius = Range.Value
				CircleObject.NumSides = 100
				CircleObject.Transparency = 1 - CircleTransparency.Value
				CircleObject.Visible = SilentAim.Enabled and Mode.Value == 'Mouse'
			else
				pcall(function()
					CircleObject.Visible = false
					CircleObject:Remove()
				end)
			end
			CircleColor.Object.Visible = callback
			CircleTransparency.Object.Visible = callback
			CircleFilled.Object.Visible = callback
		end
	})
	CircleColor = SilentAim:CreateColorSlider({
		Name = 'Circle Color',
		Function = function(hue, sat, val)
			if CircleObject then
				CircleObject.Color = Color3.fromHSV(hue, sat, val)
			end
		end,
		Darker = true,
		Visible = false
	})
	CircleTransparency = SilentAim:CreateSlider({
		Name = 'Transparency',
		Min = 0,
		Max = 1,
		Decimal = 10,
		Default = 0.5,
		Function = function(val)
			if CircleObject then
				CircleObject.Transparency = 1 - val
			end
		end,
		Darker = true,
		Visible = false
	})
	CircleFilled = SilentAim:CreateToggle({
		Name = 'Circle Filled',
		Function = function(callback)
			if CircleObject then
				CircleObject.Filled = callback
			end
		end,
		Darker = true,
		Visible = false
	})
	Projectile = SilentAim:CreateToggle({
		Name = 'Projectile',
		Function = function(callback)
			ProjectileSpeed.Object.Visible = callback
			ProjectileGravity.Object.Visible = callback
		end
	})
	ProjectileSpeed = SilentAim:CreateSlider({
		Name = 'Speed',
		Min = 1,
		Max = 1000,
		Default = 1000,
		Darker = true,
		Visible = false,
		Suffix = function(val)
			return val == 1 and 'stud' or 'studs'
		end
	})
	ProjectileGravity = SilentAim:CreateSlider({
		Name = 'Gravity',
		Min = 0,
		Max = 192.6,
		Default = 192.6,
		Darker = true,
		Visible = false
	})
	DebugToggle = SilentAim:CreateToggle({
		Name = 'Debug',
		Function = function(callback)
			if callback then
				if Drawing then
					if not DebugLine then
						DebugLine = Drawing.new('Line')
						DebugLine.Thickness = 1.5
						DebugLine.Transparency = 0.85
					end
					if not DebugDot then
						DebugDot = Drawing.new('Circle')
						DebugDot.Radius = 4
						DebugDot.Filled = true
						DebugDot.NumSides = 24
						DebugDot.Transparency = 0.9
					end
					if not DebugText then
						DebugText = Drawing.new('Text')
						DebugText.Size = 16
						DebugText.Outline = true
						DebugText.Center = false
					end
				end
			else
				pcall(function()
					if DebugLine then DebugLine.Visible = false; DebugLine:Remove(); DebugLine = nil end
					if DebugDot then DebugDot.Visible = false; DebugDot:Remove(); DebugDot = nil end
					if DebugText then DebugText.Visible = false; DebugText:Remove(); DebugText = nil end
				end)
			end
		end,
		Tooltip = 'Shows live target, distance, hook method, and tracer line'
	})
end)