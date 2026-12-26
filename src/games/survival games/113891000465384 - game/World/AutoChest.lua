local AutoChest
local Mode
local Range
local Delay

local Reveal = nil
do
	local sharedFolder = replicatedStorage:FindFirstChild('Shared')
	local logicFolder = sharedFolder and sharedFolder:FindFirstChild('Logic')
	local revealModule = logicFolder and logicFolder:FindFirstChild('Reveal')
	if revealModule then
		local ok, mod = pcall(require, revealModule)
		if ok then
			Reveal = mod
		end
	end
end

local function getChestId(obj)
	if not obj or not obj:IsA('Model') then
		return nil
	end

	local id = obj:GetAttribute('ChestId') or obj:GetAttribute('Id') or obj:GetAttribute('id')
	if type(id) == 'string' and id ~= '' then
		return id
	end

	local primary = obj.PrimaryPart
	if primary then
		local pid = primary:GetAttribute('ChestId') or primary:GetAttribute('Id') or primary:GetAttribute('id')
		if type(pid) == 'string' and pid ~= '' then
			return pid
		end
	end

	if obj:HasTag('Chest') or obj:GetAttribute('State') ~= nil or obj:GetAttribute('Kind') ~= nil or obj:FindFirstChild('Hinge') or (primary and primary:FindFirstChild('PromptAt')) then
		if obj.Name ~= 'Chest' and obj.Name ~= '' then
			return obj.Name
		end
	end

	return nil
end

local function getChestPosition(obj)
	if obj.PrimaryPart then
		return obj.PrimaryPart.Position
	end
	return obj:GetPivot().Position
end

local function takeWithWait(chestTake, chestId, index, item, cards)
	local ok, reason = chestTake:InvokeServer(chestId, index, item)
	if not ok and reason == 'NotYet' then
		local waitTime = 0.2
		if Reveal and type(cards) == 'table' then
			local minOk, minSec = pcall(Reveal.serverMinSeconds, cards)
			if minOk and type(minSec) == 'number' and minSec > 0 then
				waitTime = minSec + 0.05
			end
		end

		local deadline = os.clock() + math.max(waitTime + 1.5, 8)
		local waited = false
		repeat
			if not waited and waitTime > 0.2 then
				waited = true
				local target = os.clock() + waitTime
				while AutoChest.Enabled and entitylib.isAlive and os.clock() < target do
					task.wait(0.05)
				end
			else
				task.wait(0.1)
			end

			if not AutoChest.Enabled or not entitylib.isAlive then
				return false, 'Cancelled'
			end

			ok, reason = chestTake:InvokeServer(chestId, index, item)
		until ok or reason ~= 'NotYet' or os.clock() >= deadline
	end

	return ok, reason
end

local function lootChest(remotes, chestId)
	local chestOpen = remotes:FindFirstChild('ChestOpen')
	local chestTake = remotes:FindFirstChild('ChestTake')
	local chestClose = remotes:FindFirstChild('ChestClose')
	if not (chestOpen and chestTake) then
		return 'MissingRemotes'
	end

	local ok, reason, data = chestOpen:InvokeServer(chestId)
	if not ok then
		return reason or 'Failed'
	end

	local cards = type(data) == 'table' and data.cards or nil
	local takeOk, takeReason = takeWithWait(chestTake, chestId, 0, nil, cards)

	if Mode.Value == 'All' and type(cards) == 'table' and takeReason ~= 'Empty' and takeReason ~= 'TooFar' and takeReason ~= 'NotFound' and takeReason ~= 'Cancelled' then
		for index, card in cards do
			if not AutoChest.Enabled or not entitylib.isAlive then
				break
			end
			if type(card) == 'table' and not card.taken and type(card.item) == 'string' then
				local cardOk, cardReason = takeWithWait(chestTake, chestId, index, card.item, cards)
				if not cardOk and (cardReason == 'Empty' or cardReason == 'TooFar' or cardReason == 'NotFound' or cardReason == 'Full') then
					if cardReason == 'Empty' or cardReason == 'TooFar' or cardReason == 'NotFound' then
						break
					end
				end
			end
		end
	end

	if chestClose then
		pcall(function()
			chestClose:FireServer(chestId)
		end)
	end

	return takeOk and 'Success' or (takeReason or 'Done')
end

AutoChest = vape.Categories.World:CreateModule({
	Name = 'AutoChest',
	Function = function(callback)
		if callback then
			local chests = {}
			local cooldowns = {}

			local function addChest(obj)
				local id = getChestId(obj)
				if id then
					chests[obj] = id
				end
			end

			for _, obj in workspace:GetDescendants() do
				addChest(obj)
			end

			AutoChest:Clean(workspace.DescendantAdded:Connect(addChest))
			AutoChest:Clean(workspace.DescendantRemoving:Connect(function(obj)
				chests[obj] = nil
			end))
			AutoChest:Clean(function()
				table.clear(chests)
				table.clear(cooldowns)
			end)

			repeat
				local remotes = replicatedStorage:FindFirstChild('Remotes')
				if entitylib.isAlive and remotes then
					local origin = (entitylib.character.Head or entitylib.character.RootPart).Position
					local now = os.clock()
					local bestChest, bestId, bestDist = nil, nil, Range.Value

					for obj, id in chests do
						if obj.Parent and obj:GetAttribute('Locked') ~= true and obj:GetAttribute('State') ~= 'empty' then
							if (cooldowns[id] or 0) <= now then
								local dist = (origin - getChestPosition(obj)).Magnitude
								if dist <= bestDist then
									bestDist = dist
									bestChest = obj
									bestId = id
								end
							end
						end
					end

					if bestChest and bestId then
						local status = lootChest(remotes, bestId)
						if status == 'Success' or status == 'None' then
							cooldowns[bestId] = os.clock() + 3
						elseif status == 'Empty' or status == 'Locked' or status == 'Claimed' or status == 'NotReady' then
							cooldowns[bestId] = os.clock() + 1.5
						elseif status == 'NotFound' then
							cooldowns[bestId] = os.clock() + 10
						else
							cooldowns[bestId] = os.clock() + 0.5
						end
					end
				end

				task.wait(math.max(0.05, Delay.Value))
			until not AutoChest.Enabled
		end
	end,
	Tooltip = 'Automatically opens and loots nearby chests.'
})
Mode = AutoChest:CreateDropdown({
	Name = 'Mode',
	List = {'Upgrades', 'All'}
})
Range = AutoChest:CreateSlider({
	Name = 'Range',
	Min = 1,
	Max = 15,
	Default = 10,
	Suffix = 'studs'
})
Delay = AutoChest:CreateSlider({
	Name = 'Delay',
	Min = 0,
	Max = 1,
	Decimal = 10,
	Default = 0.3,
	Suffix = 's'
})
