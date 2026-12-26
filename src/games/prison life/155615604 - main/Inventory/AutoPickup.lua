local AutoPickup
local Range
local items = {}
local PickupList = {}

local function AddPickup(pickup)
	local isGiver = pickup.Parent == workspace.Prison_ITEMS.giver

	if pickup:IsA('Model') and pickup.Name ~= 'Model' and pickup.Name ~= 'TouchGiver' and (pickup:GetAttribute('ToolName') or isGiver) then
		table.insert(items, {
			pickup,
			pickup:FindFirstChildWhichIsA('BasePart', true),
			isGiver and pickup.Name or pickup:GetAttribute('ToolName'),
			isGiver
		})
	end
end

local function hasTool(name, backpack)
	local tool = lplr.Character:FindFirstChildWhichIsA('Tool')
	return backpack:FindFirstChild(name) or tool and tool.Name == name and tool
end

AutoPickup = vape.Categories.Inventory:CreateModule({
	Name = 'AutoPickup',
	Function = function(callback)
		if callback then
			for _, pickup in workspace:GetChildren() do
				task.spawn(AddPickup, pickup)
			end

			for _, pickup in workspace.Prison_ITEMS.giver:GetChildren() do
				task.spawn(AddPickup, pickup)
			end

			AutoPickup:Clean(workspace.ChildAdded:Connect(AddPickup))
			AutoPickup:Clean(workspace.ChildRemoved:Connect(function(pickup)
				for index, data in items do
					if data[1] == pickup then
						table.remove(items, index)
						break
					end
				end
			end))

			repeat
				if entitylib.isAlive then
					local localpos = entitylib.character.RootPart.Position
					local backpack = lplr:FindFirstChildWhichIsA('Backpack')

					if backpack then
						for _, pickup in items do
							local part = pickup[2] or pickup[1].PrimaryPart
							if part and (part.Position - localpos).Magnitude < Range.Value then
								if hasTool(pickup[3], backpack) then
									continue
								end

								if pickup[4] and (not table.find(PickupList[lplr.Team == teams.Guards and 'Guard' or (lplr.Team == teams.Criminals and 'Criminal' or 'Prisoner')].ListEnabled, pickup[3])) then
									continue
								end

								if pickup[4] then
									task.spawn(function()
										replicatedStorage.Remotes.InteractWithItem:InvokeServer(part)
									end)
								else
									replicatedStorage.Remotes.GiverPressed:FireServer(pickup[1])
								end
							end
						end
					end
				end

				task.wait(0.05)
			until not AutoPickup.Enabled
		else
			table.clear(items)
		end
	end,
	Tooltip = 'Automatically grab item pickups while near item givers.'
})

for _, team in {'Prisoner', 'Guard', 'Criminal'} do
	PickupList[team] = AutoPickup:CreateTextList({
		Name = team,
		Default = {team == 'Criminal' and 'AK-47' or 'MP5', 'Remington 870'},
		Placeholder = 'item'
	})
end

Range = AutoPickup:CreateSlider({
	Name = 'Range',
	Min = 1,
	Max = 12,
	Default = 12,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})