local AimLines
local EnemiesOnly
local IncludeSelf
local LineColor
local LineWidth
local MaxRange

local lines = {}
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.RespectCanCollide = true
rayParams.IgnoreWater = true

local ignoredToolTypes = {
	Binoculars = true
}

local function getAimRay(char)
	local tool = char:FindFirstChildWhichIsA('Tool')
	if tool then
		local toolType = tool:GetAttribute('ToolType')
		if typeof(toolType) == 'string' and ignoredToolTypes[toolType] then
			return nil, nil
		end

		local hold = tool:FindFirstChild('Hold')
		local aimPoint = hold and hold:FindFirstChild('AimPoint')
		if aimPoint and aimPoint:IsA('Attachment') then
			local cf = aimPoint.WorldCFrame
			local dir = cf.LookVector
			local origin = cf.Position
			local effects = hold:FindFirstChild('Effects')
			if effects and effects:IsA('Attachment') then
				local proj = (effects.WorldPosition - origin):Dot(dir)
				origin = origin + dir * math.max(proj, 0)
			end
			return origin, dir
		end
	end

	return nil, nil
end

local function createLine()
	local startAtt = Instance.new('Attachment')
	startAtt.Name = 'VapeAimLineStart'
	local endAtt = Instance.new('Attachment')
	endAtt.Name = 'VapeAimLineEnd'

	local beam = Instance.new('Beam')
	beam.Name = 'VapeAimLineBeam'
	beam.Attachment0 = startAtt
	beam.Attachment1 = endAtt
	beam.Color = ColorSequence.new(Color3.fromHSV(LineColor.Hue, LineColor.Sat, LineColor.Value))
	beam.Transparency = NumberSequence.new(0)
	beam.Width0 = LineWidth.Value
	beam.Width1 = LineWidth.Value
	beam.LightEmission = 1
	beam.LightInfluence = 0
	beam.Segments = 1
	beam.FaceCamera = true
	beam.Enabled = false

	for _, obj in {startAtt, endAtt, beam} do
		collectionService:AddTag(obj, 'VapeAimLine')
		obj.Parent = workspace.Terrain
	end

	return {
		Beam = beam,
		StartAttachment = startAtt,
		EndAttachment = endAtt
	}
end

local function destroyLine(plr)
	local entry = lines[plr]
	if entry then
		lines[plr] = nil
		pcall(function()
			entry.Beam:Destroy()
			entry.StartAttachment:Destroy()
			entry.EndAttachment:Destroy()
		end)
	end
end

local function clearAllLines()
	for plr in lines do
		destroyLine(plr)
	end
	for _, obj in collectionService:GetTagged('VapeAimLine') do
		pcall(function()
			obj:Destroy()
		end)
	end
end

AimLines = vape.Categories.Render:CreateModule({
	Name = 'AimLines',
	Function = function(callback)
		if callback then
			AimLines:Clean(clearAllLines)
			AimLines:Clean(playersService.PlayerRemoving:Connect(destroyLine))

			AimLines:Clean(runService.RenderStepped:Connect(function()
				local col = Color3.fromHSV(LineColor.Hue, LineColor.Sat, LineColor.Value)
				local width = LineWidth.Value
				local dist = MaxRange.Value

				for _, plr in playersService:GetPlayers() do
					if plr == lplr and not IncludeSelf.Enabled then
						destroyLine(plr)
						continue
					end
					if EnemiesOnly.Enabled and not isEnemy(plr) then
						destroyLine(plr)
						continue
					end

					local char = plr.Character
					local origin, dir
					if char then
						origin, dir = getAimRay(char)
					end
					if origin and dir then
						local entry = lines[plr]
						if not entry then
							entry = createLine()
							lines[plr] = entry
						end

						rayParams.FilterDescendantsInstances = {char}
						local result = workspace:Raycast(origin, dir * dist, rayParams)
						local endPos = result and result.Position or (origin + dir * dist)

						entry.StartAttachment.WorldPosition = origin
						entry.EndAttachment.WorldPosition = endPos
						entry.Beam.Color = ColorSequence.new(col)
						entry.Beam.Width0 = width
						entry.Beam.Width1 = width
						entry.Beam.Enabled = true
					elseif lines[plr] then
						lines[plr].Beam.Enabled = false
					end
				end
			end))
		end
	end,
	Tooltip = 'Draws aim beams from players weapons'
})
EnemiesOnly = AimLines:CreateToggle({
	Name = 'Enemies Only',
	Default = false
})
IncludeSelf = AimLines:CreateToggle({
	Name = 'Include Self',
	Default = false
})
LineColor = AimLines:CreateColorSlider({
	Name = 'Color',
	DefaultHue = 0,
	DefaultSat = 1,
	DefaultValue = 1
})
LineWidth = AimLines:CreateSlider({
	Name = 'Width',
	Min = 0.05,
	Max = 1,
	Default = 0.15,
	Decimal = 100
})
MaxRange = AimLines:CreateSlider({
	Name = 'Range',
	Min = 50,
	Max = 1500,
	Default = 500
})
