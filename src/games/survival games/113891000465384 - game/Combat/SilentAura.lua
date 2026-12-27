local vim = cloneref(Instance.new('VirtualInputManager'))

local SilentAura
local Range
local CPS
local old

local function getTarget(origin, range)
	return entitylib.EntityPosition({
		Part = 'RootPart',
		Range = range,
		Players = true,
		Origin = origin
	})
end

local function triggerAttack()
	if vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible then
		return
	end

	local tool = entitylib.isAlive and entitylib.character.Character:FindFirstChildWhichIsA('Tool')
	if tool then
		tool:Activate()
	end

	local activeCheck = isrbxactive or iswindowactive
	if not inputService.TouchEnabled and mouse1click and (not activeCheck or activeCheck()) then
		mouse1click()
	else
		local vp = gameCamera.ViewportSize
		local x, y = vp.X / 2, vp.Y / 2
		vim:SendMouseButtonEvent(x, y, 0, true, nil, 0)
		task.wait(0.016)
		vim:SendMouseButtonEvent(x, y, 0, false, nil, 0)
	end
end

local function Hook(...)
	local res = table.pack(old(...))
	local entity = getTarget(res[1], Range.Value)

	if entity then
		local cmag, closest = 9999, entity.RootPart.Position
		for _, part in entity.Character:GetChildren() do
			if part:IsA('BasePart') then
				local pos = part:GetClosestPointOnSurface(res[1])
				local mag = (pos - res[1]).Magnitude
				if mag < cmag then
					closest, cmag = pos, mag
				end
			end
		end

		targetinfo.Targets[entity] = os.clock() + 1
		res[2] = CFrame.lookAt(res[1], closest).LookVector * res[2].Magnitude
	end

	return unpack(res, 1, res.n)
end

SilentAura = vape.Categories.Combat:CreateModule({
	Name = 'SilentAura',
	Function = function(callback)
		if callback then
			old = hookfunction(sg.CameraController.aim, function(...)
				return Hook(...)
			end)

			task.spawn(function()
				repeat
					if entitylib.isAlive then
						local entity = getTarget(nil, Range.Value)
						if entity then
							targetinfo.Targets[entity] = os.clock() + 1
							triggerAttack()
						end
					end

					task.wait(1 / CPS.GetRandomValue())
				until not SilentAura.Enabled
			end)
		else
			if old then
				restorefunction(sg.CameraController.aim)
				old = nil
			end
		end
	end,
	Tooltip = 'Automatically attacks and aims at nearby players.'
})
Range = SilentAura:CreateSlider({
	Name = 'Range',
	Min = 1,
	Max = 30,
	Default = 25,
	Suffix = 'studs'
})
CPS = SilentAura:CreateRangeSlider({
	Name = 'CPS',
	Min = 1,
	Max = 20,
	DefaultMin = 8,
	DefaultMax = 12
})
