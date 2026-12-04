local AutoDig
local Mode
local Range
local Delay
local AutoEquip
local OnlyTerrain

local lastDig = 0

local function findSpade(char)
	if char then
		for _, tool in char:GetChildren() do
			if tool:IsA('Tool') then
				local name = tool.Name:lower()
				if name:find('spade') or name:find('shovel') or tool:GetAttribute('ToolType') == 'Spade' then
					return tool, true
				end
			end
		end
	end

	local backpack = lplr:FindFirstChildOfClass('Backpack')
	if backpack then
		for _, tool in backpack:GetChildren() do
			if tool:IsA('Tool') then
				local name = tool.Name:lower()
				if name:find('spade') or name:find('shovel') or tool:GetAttribute('ToolType') == 'Spade' then
					return tool, false
				end
			end
		end
	end

	return nil, false
end

local function getDigPosition(char, root)
	local params = RaycastParams.new()
	params.FilterDescendantsInstances = {char}
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true

	local result
	if Mode.Value == 'Trench' then
		local origin = root.Position + Vector3.new(0, 1, 0)
		result = workspace:Raycast(origin, Vector3.new(0, -12, 0), params)
		if not result then
			local frontOrigin = root.Position + root.CFrame.LookVector * 3 + Vector3.new(0, 2, 0)
			result = workspace:Raycast(frontOrigin, Vector3.new(0, -12, 0), params)
		end
	else
		local origin = gameCamera.CFrame.Position
		local direction = gameCamera.CFrame.LookVector * Range.Value
		result = workspace:Raycast(origin, direction, params)
	end

	if not result then return nil end
	if OnlyTerrain.Enabled and not result.Instance:IsA('Terrain') then
		return nil
	end
	return result.Position
end

AutoDig = vape.Categories.Utility:CreateModule({
	Name = 'AutoDig',
	Function = function(callback)
		if callback then
			AutoDig:Clean(runService.Heartbeat:Connect(function()
				local now = os.clock()
				if now - lastDig < Delay.Value then return end

				local char = lplr.Character
				if not char then return end
				local hum = char:FindFirstChildOfClass('Humanoid')
				local root = char:FindFirstChild('HumanoidRootPart')
				if not hum or hum.Health <= 0 or not root then return end

				local spade, equipped = findSpade(char)
				if not spade then return end

				if not equipped then
					if AutoEquip.Enabled then
						hum:EquipTool(spade)
					end
					return
				end

				local digRemote = ServerEvents and ServerEvents:FindFirstChild('Dig')
				if not digRemote then return end

				local hitPos = getDigPosition(char, root)
				if not hitPos then return end

				lastDig = now
				task.spawn(function()
					pcall(function()
						digRemote:InvokeServer({
							Tool = spade,
							Character = char,
							Player = lplr
						}, hitPos)
					end)
				end)
			end))
		end
	end,
	Tooltip = 'Automatically digs terrain with your Spade'
})
Mode = AutoDig:CreateDropdown({
	Name = 'Mode',
	List = {'Cursor', 'Trench'},
	Default = 'Cursor',
	Function = function(val)
		if Range and Range.Object then
			Range.Object.Visible = val == 'Cursor'
		end
	end
})
Range = AutoDig:CreateSlider({
	Name = 'Range',
	Min = 4,
	Max = 25,
	Default = 12,
	Decimal = 1
})
Delay = AutoDig:CreateSlider({
	Name = 'Delay',
	Min = 0.05,
	Max = 1,
	Default = 0.25,
	Decimal = 100
})
AutoEquip = AutoDig:CreateToggle({
	Name = 'Auto Equip',
	Default = false
})
OnlyTerrain = AutoDig:CreateToggle({
	Name = 'Only Terrain',
	Default = true
})
