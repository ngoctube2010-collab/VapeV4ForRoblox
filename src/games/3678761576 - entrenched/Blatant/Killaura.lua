local KillAura
local Targets
local AttackRange
local AngleSlider
local MaxTargets
local Mouse
local Face
local BoxAttackColor
local Particles, Boxes = {}, {}
local AttackDelay = {}

local HitRemote
local MeleeRemote

task.spawn(function()
	HitRemote = ClientEvents and (ClientEvents:WaitForChild('Hit', 5) or ClientEvents:FindFirstChild('Hit'))
	MeleeRemote = ServerEvents and (ServerEvents:WaitForChild('Melee', 5) or ServerEvents:FindFirstChild('Melee'))
end)

KillAura = vape.Categories.Blatant:CreateModule({
	Name = 'KillAura',
	Function = function(callback)
		if callback then
			repeat
				local attacked = {}
				local tool = getTool()
				if not tool then
					task.wait(0.1)
					continue
				end

				local plrs = entitylib.AllPosition({
					Range = AttackRange.Value,
					Wallcheck = Targets.Walls.Enabled or nil,
					Part = 'RootPart',
					Players = Targets.Players.Enabled,
					NPCs = Targets.NPCs.Enabled,
					Limit = MaxTargets.Value
				})

				if #plrs > 0 then
					local selfpos = entitylib.character.RootPart.Position
					local localfacing = entitylib.character.RootPart.CFrame.LookVector * Vector3.new(1, 0, 1)

					if tool.Parent ~= lplr.Character and entitylib.character.Humanoid then
						entitylib.character.Humanoid:EquipTool(tool)
					end

					for _, v in plrs do
						if not isEnemy(v.Player) then continue end

						local delta = (v.RootPart.Position - selfpos)
						local dot = localfacing.Unit:Dot((delta * Vector3.new(1, 0, 1)).Unit)
						local angle = math.acos(math.clamp(dot, -1, 1))
						if angle > (math.rad(AngleSlider.Value) / 2) then continue end

						table.insert(attacked, {
							Entity = v,
							Check = BoxAttackColor
						})
						targetinfo.Targets[v] = os.clock() + 1

						if (os.clock() - (AttackDelay[v.Character] or 0)) < 0.25 then
							continue
						end

						if Mouse.Enabled and not inputService:IsMouseButtonPressed(0) then
							continue
						end

						if HitRemote then
							pcall(function()
								HitRemote:FireServer(tool, v.Character)
							end)
						end
						if MeleeRemote then
							pcall(function()
								MeleeRemote:FireServer({Tool = tool, Character = lplr.Character}, v.RootPart, v.Character:FindFirstChildOfClass('Humanoid'))
							end)
						end

						AttackDelay[v.Character] = os.clock()
					end
				end

				for i, v in Boxes do
					v.Adornee = attacked[i] and attacked[i].Entity.RootPart or nil
					if v.Adornee then
						v.Color3 = Color3.fromHSV(attacked[i].Check.Hue, attacked[i].Check.Sat, attacked[i].Check.Value)
						v.Transparency = 1 - attacked[i].Check.Opacity
					end
				end

				for i, v in Particles do
					v.Position = attacked[i] and attacked[i].Entity.RootPart.Position or Vector3.new(9e9, 9e9, 9e9)
					v.Parent = attacked[i] and gameCamera or nil
				end

				if Face.Enabled and attacked[1] then
					local vec = attacked[1].Entity.RootPart.Position * Vector3.new(1, 0, 1)
					entitylib.character.RootPart.CFrame = CFrame.lookAt(
						entitylib.character.RootPart.Position,
						Vector3.new(vec.X, entitylib.character.RootPart.Position.Y + 0.01, vec.Z)
					)
				end

				task.wait(0.03)
			until not KillAura.Enabled
		else
			for _, v in Boxes do
				v.Adornee = nil
			end
			for _, v in Particles do
				v.Parent = nil
			end
			table.clear(AttackDelay)
		end
	end,
	Tooltip = 'Automatically attacks enemies around you with melee / bayonet.'
})

Targets = KillAura:CreateTargets({Players = true, NPCs = true})

AttackRange = KillAura:CreateSlider({
	Name = 'Attack range',
	Min = 1,
	Max = 20,
	Default = 16,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})

AngleSlider = KillAura:CreateSlider({
	Name = 'Max angle',
	Min = 1,
	Max = 360,
	Default = 180
})

MaxTargets = KillAura:CreateSlider({
	Name = 'Max targets',
	Min = 1,
	Max = 10,
	Default = 5
})

Mouse = KillAura:CreateToggle({
	Name = 'Require mouse down',
	Default = false
})

Face = KillAura:CreateToggle({
	Name = 'Face target',
	Default = false
})

KillAura:CreateToggle({
	Name = 'Show target',
	Function = function(callback)
		if BoxAttackColor and BoxAttackColor.Object then
			BoxAttackColor.Object.Visible = callback
		end
		if callback then
			for i = 1, 10 do
				local box = Instance.new('BoxHandleAdornment')
				box.Adornee = nil
				box.AlwaysOnTop = true
				box.Size = Vector3.new(3, 5, 3)
				box.CFrame = CFrame.new(0, -0.5, 0)
				box.ZIndex = 0
				box.Parent = vape.holder or workspace
				Boxes[i] = box
			end
		else
			for _, v in Boxes do
				v:Destroy()
			end
			table.clear(Boxes)
		end
	end
})

BoxAttackColor = KillAura:CreateColorSlider({
	Name = 'Target Color',
	Darker = true,
	DefaultHue = 0.6,
	DefaultOpacity = 0.5,
	Visible = false
})
