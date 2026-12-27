local Killaura
local Targets
local CPS
local SwingRange
local AttackRange
local AngleSlider
local Max
local Mouse
local BoxSwingColor
local BoxAttackColor
local ParticleTexture
local ParticleColor1
local ParticleColor2
local ParticleSize
local Face

local _, vim = pcall(function()
	return cloneref(game:GetService('VirtualInputManager'))
end)

local HudLayout, TouchKeys
pcall(function()
	HudLayout = require(replicatedStorage.Shared.Logic.HudLayout)
	TouchKeys = require(replicatedStorage.Client.TouchKeys)
end)

local Particles, Boxes, AttackDelay = {}, {}, os.clock()
local currentTarget
local oldAim
local cachedAttackBtn

local function getClosestPoint(entity, origin)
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

local function getLayoutAttackCenter()
	if not (HudLayout and TouchKeys) then
		return nil
	end

	local ok, layout = pcall(function()
		return HudLayout.compute(TouchKeys.screen())
	end)
	local rect = ok and type(layout) == 'table' and layout.attack or nil
	if type(rect) == 'table' and rect.x and rect.y and rect.w and rect.h then
		return rect
	end

	return nil
end

local function findTouchAttackButton()
	if cachedAttackBtn and cachedAttackBtn:IsDescendantOf(lplr.PlayerGui) and cachedAttackBtn.Visible then
		return cachedAttackBtn
	end

	cachedAttackBtn = nil
	local rect = getLayoutAttackCenter()
	local bestByPos

	for _, obj in lplr.PlayerGui:GetDescendants() do
		if obj:IsA('GuiButton') and obj.Visible then
			local full = obj:GetFullName():lower()
			if full:find('attack') or full:find('swing') or full:find('hit') or full:find('slash') or full:find('melee') then
				cachedAttackBtn = obj
				return obj
			end

			for _, child in obj:GetChildren() do
				if child:IsA('TextLabel') then
					local txt = child.Text:lower()
					if txt == 'attack' or txt == 'swing' or txt == 'hit' then
						cachedAttackBtn = obj
						return obj
					end
				end
			end

			if rect and not bestByPos then
				local pos = obj.AbsolutePosition
				if math.abs(pos.X - rect.x) <= 8 and math.abs(pos.Y - rect.y) <= 8 and obj.AbsoluteSize.X >= 20 then
					bestByPos = obj
				end
			end
		end
	end

	if bestByPos then
		cachedAttackBtn = bestByPos
		return bestByPos
	end

	return nil
end

local function triggerSwing()
	if guiService.MenuIsOpen then
		return
	end
	if vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible then
		return
	end

	if inputService.TouchEnabled then
		local btn = findTouchAttackButton()
		if btn then
			if vim then
				local sgGui = btn:FindFirstAncestorOfClass('ScreenGui')
				local inset = (sgGui and sgGui.IgnoreGuiInset) and Vector2.zero or guiService:GetGuiInset()
				local cPos = btn.AbsolutePosition + btn.AbsoluteSize / 2 + inset
				vim:SendTouchEvent(5, 0, cPos.X, cPos.Y)
				task.wait(0.016)
				vim:SendTouchEvent(5, 2, cPos.X, cPos.Y)
				return
			elseif firesignal then
				pcall(firesignal, btn.Activated)
				return
			end
		end

		local rect = getLayoutAttackCenter()
		if rect and vim then
			local cx, cy = rect.x + rect.w / 2, rect.y + rect.h / 2
			vim:SendTouchEvent(5, 0, cx, cy)
			task.wait(0.016)
			vim:SendTouchEvent(5, 2, cx, cy)
			return
		end
	end

	local activeCheck = isrbxactive or iswindowactive
	if not inputService.TouchEnabled and mouse1click and (not activeCheck or activeCheck()) then
		mouse1click()
	elseif vim then
		local vp = gameCamera.ViewportSize
		local x, y = vp.X / 2, vp.Y / 2
		vim:SendMouseButtonEvent(x, y, 0, true, game, 0)
		task.wait(0.016)
		vim:SendMouseButtonEvent(x, y, 0, false, game, 0)
	end
end

local function hookAim(...)
	local res = table.pack(oldAim(...))
	local target = currentTarget

	if target and target.Character and target.RootPart and target.Health > 0 then
		local closest = getClosestPoint(target, res[1])
		targetinfo.Targets[target] = os.clock() + 1
		res[2] = CFrame.lookAt(res[1], closest).LookVector * res[2].Magnitude
	end

	return unpack(res, 1, res.n)
end

Killaura = vape.Categories.Blatant:CreateModule({
	Name = 'Killaura',
	Function = function(callback)
		if callback then
			if sg and sg.CameraController and sg.CameraController.aim then
				oldAim = hookfunction(sg.CameraController.aim, function(...)
					return hookAim(...)
				end)
			end

			repeat
				local attacked = {}
				local allow = entitylib.isAlive and (not Mouse.Enabled or inputService.TouchEnabled or inputService:IsMouseButtonPressed(0))

				if allow then
					local entities = entitylib.AllPosition({
						Range = SwingRange.Value,
						Wallcheck = Targets.Walls.Enabled or nil,
						Part = 'RootPart',
						Players = Targets.Players.Enabled,
						NPCs = Targets.NPCs.Enabled,
						Limit = Max.Value
					})

					if #entities > 0 then
						local localPos = entitylib.character.RootPart.Position
						local localFacing = entitylib.character.RootPart.CFrame.LookVector * Vector3.new(1, 0, 1)

						for _, entity in entities do
							local delta = entity.RootPart.Position - localPos
							local flat = delta * Vector3.new(1, 0, 1)
							if flat.Magnitude > 0.001 and localFacing.Magnitude > 0.001 then
								local angle = math.abs(localFacing:Angle(flat))
								if angle > (math.rad(AngleSlider.Value) / 2) then
									continue
								end
							end

							targetinfo.Targets[entity] = os.clock() + 1
							table.insert(attacked, {
								Entity = entity,
								Check = delta.Magnitude > AttackRange.Value and BoxSwingColor or BoxAttackColor
							})
						end
					end
				end

				currentTarget = attacked[1] and attacked[1].Entity or nil

				if attacked[1] and (attacked[1].Entity.RootPart.Position - entitylib.character.RootPart.Position).Magnitude <= AttackRange.Value then
					if AttackDelay < os.clock() then
						AttackDelay = os.clock() + (1 / CPS.GetRandomValue())
						task.spawn(triggerSwing)
					end
				end

				for index, box in Boxes do
					box.Adornee = attacked[index] and attacked[index].Entity.RootPart or nil
					if box.Adornee then
						box.Color3 = Color3.fromHSV(attacked[index].Check.Hue, attacked[index].Check.Sat, attacked[index].Check.Value)
						box.Transparency = 1 - attacked[index].Check.Opacity
					end
				end

				for index, particle in Particles do
					particle.Position = attacked[index] and attacked[index].Entity.RootPart.Position or Vector3.new(math.huge, math.huge, math.huge)
					particle.Parent = attacked[index] and gameCamera or nil
				end

				if Face.Enabled and attacked[1] and entitylib.isAlive then
					local vec = attacked[1].Entity.RootPart.Position * Vector3.new(1, 0, 1)
					entitylib.character.RootPart.CFrame = CFrame.lookAt(entitylib.character.RootPart.Position, Vector3.new(vec.X, entitylib.character.RootPart.Position.Y + 0.01, vec.Z))
				end

				task.wait()
			until not Killaura.Enabled
		else
			currentTarget = nil

			if oldAim and sg and sg.CameraController and sg.CameraController.aim then
				restorefunction(sg.CameraController.aim)
				oldAim = nil
			end

			for _, box in Boxes do
				box.Adornee = nil
			end

			for _, particle in Particles do
				particle.Parent = nil
			end
		end
	end,
	Tooltip = 'Attack players around you\nwithout aiming at them.'
})
Targets = Killaura:CreateTargets({
	Players = true
})
CPS = Killaura:CreateRangeSlider({
	Name = 'Attacks per Second',
	Min = 1,
	Max = 20,
	DefaultMin = 8,
	DefaultMax = 12
})
SwingRange = Killaura:CreateSlider({
	Name = 'Swing range',
	Min = 1,
	Max = 30,
	Default = 14,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
AttackRange = Killaura:CreateSlider({
	Name = 'Attack range',
	Min = 1,
	Max = 30,
	Default = 14,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
AngleSlider = Killaura:CreateSlider({
	Name = 'Max angle',
	Min = 1,
	Max = 360,
	Default = 360
})
Max = Killaura:CreateSlider({
	Name = 'Max targets',
	Min = 1,
	Max = 10,
	Default = 10
})
Mouse = Killaura:CreateToggle({
	Name = 'Require mouse down'
})
Killaura:CreateToggle({
	Name = 'Show target',
	Function = function(callback)
		BoxSwingColor.Object.Visible = callback
		BoxAttackColor.Object.Visible = callback

		if callback then
			for i = 1, 10 do
				local box = Instance.new('BoxHandleAdornment')
				box.Adornee = nil
				box.AlwaysOnTop = true
				box.CFrame = CFrame.new(0, -0.5, 0)
				box.Size = Vector3.new(3, 5, 3)
				box.ZIndex = 0
				box.Parent = vape.holder
				Boxes[i] = box
			end
		else
			for _, box in Boxes do
				box:Destroy()
			end
			table.clear(Boxes)
		end
	end
})
BoxSwingColor = Killaura:CreateColorSlider({
	Name = 'Target Color',
	Darker = true,
	DefaultHue = 0.6,
	DefaultOpacity = 0.5,
	Visible = false
})
BoxAttackColor = Killaura:CreateColorSlider({
	Name = 'Attack Color',
	Darker = true,
	DefaultOpacity = 0.5,
	Visible = false
})
Killaura:CreateToggle({
	Name = 'Target particles',
	Function = function(callback)
		ParticleTexture.Object.Visible = callback
		ParticleColor1.Object.Visible = callback
		ParticleColor2.Object.Visible = callback
		ParticleSize.Object.Visible = callback

		if callback then
			for i = 1, 10 do
				local part = Instance.new('Part')
				part.Size = Vector3.new(2, 4, 2)
				part.Anchored = true
				part.CanCollide = false
				part.Transparency = 1
				part.CanQuery = false
				part.Parent = Killaura.Enabled and gameCamera or nil
				local particles = Instance.new('ParticleEmitter')
				particles.Brightness = 1.5
				particles.Size = NumberSequence.new(ParticleSize.Value)
				particles.Shape = Enum.ParticleEmitterShape.Sphere
				particles.Texture = ParticleTexture.Value
				particles.Transparency = NumberSequence.new(0)
				particles.Lifetime = NumberRange.new(0.4)
				particles.Speed = NumberRange.new(16)
				particles.Rate = 128
				particles.Drag = 16
				particles.ShapePartial = 1
				particles.Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0, Color3.fromHSV(ParticleColor1.Hue, ParticleColor1.Sat, ParticleColor1.Value)),
					ColorSequenceKeypoint.new(1, Color3.fromHSV(ParticleColor2.Hue, ParticleColor2.Sat, ParticleColor2.Value))
				})
				particles.Parent = part
				Particles[i] = part
			end
		else
			for _, particle in Particles do
				particle:Destroy()
			end
			table.clear(Particles)
		end
	end
})
ParticleTexture = Killaura:CreateTextBox({
	Name = 'Texture',
	Default = 'rbxassetid://14736249347',
	Function = function()
		for _, particle in Particles do
			particle.ParticleEmitter.Texture = ParticleTexture.Value
		end
	end,
	Darker = true,
	Visible = false
})
ParticleColor1 = Killaura:CreateColorSlider({
	Name = 'Color Begin',
	Function = function(hue, sat, val)
		for _, particle in Particles do
			particle.ParticleEmitter.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromHSV(hue, sat, val)),
				ColorSequenceKeypoint.new(1, Color3.fromHSV(ParticleColor2.Hue, ParticleColor2.Sat, ParticleColor2.Value))
			})
		end
	end,
	Darker = true,
	Visible = false
})
ParticleColor2 = Killaura:CreateColorSlider({
	Name = 'Color End',
	Function = function(hue, sat, val)
		for _, particle in Particles do
			particle.ParticleEmitter.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, Color3.fromHSV(ParticleColor1.Hue, ParticleColor1.Sat, ParticleColor1.Value)),
				ColorSequenceKeypoint.new(1, Color3.fromHSV(hue, sat, val))
			})
		end
	end,
	Darker = true,
	Visible = false
})
ParticleSize = Killaura:CreateSlider({
	Name = 'Size',
	Min = 0,
	Max = 1,
	Default = 0.2,
	Decimal = 100,
	Function = function(val)
		for _, particle in Particles do
			particle.ParticleEmitter.Size = NumberSequence.new(val)
		end
	end,
	Darker = true,
	Visible = false
})
Face = Killaura:CreateToggle({
	Name = 'Face target'
})
