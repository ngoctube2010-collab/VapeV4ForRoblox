local AutoLoot
local AutoTrigger
local InstantHold
local MinTier
local AlwaysMutated
local MinValue
local LootItems
local GunsAndDrops
local LoreTapes
local IncludeRevive
local IncludeOther
local Cooldown
local shownPrompts = {}
local savedDurations = {}
local lastTrigger = 0

local lootTagKinds = {'LootItem', 'LootTool', 'GunDrop', 'ShopDrop', 'LoreTape'}

local function findLootTarget(prompt)
	local p = prompt.Parent
	while p and p ~= workspace do
		for _, tag in lootTagKinds do
			if collectionService:HasTag(p, tag) then
				return p, tag
			end
		end
		p = p.Parent
	end

	local action = string.lower(prompt.ActionText or '')
	if action:find('take') or action:find('pick') or action:find('grab') or action:find('loot') then
		return prompt.Parent, 'LootItem'
	end

	return nil, nil
end

local function isRevivePrompt(prompt)
	local action = string.lower(prompt.ActionText or '')
	return action:find('revive') ~= nil or action:find('patch') ~= nil or action:find('heal') ~= nil
end

local function passesLootFilter(inst, kind)
	if kind == 'GunDrop' or kind == 'ShopDrop' then
		return GunsAndDrops.Enabled
	end
	if kind == 'LoreTape' then
		return LoreTapes.Enabled
	end
	if not LootItems.Enabled then
		return false
	end

	local meta = ls.getLootMeta(inst, kind)
	local minRank = ls.minTierMap[MinTier.Value] or 1

	if MinValue.Value > 0 and meta.value > 0 and meta.value < MinValue.Value then
		if not (AlwaysMutated.Enabled and meta.mutated) then
			return false
		end
	end

	if meta.rank < minRank then
		if not (AlwaysMutated.Enabled and meta.mutated) then
			return false
		end
	end

	return true
end

local function shouldTrigger(prompt)
	if not prompt or not prompt.Parent or not prompt.Enabled then
		return false
	end

	local lootInst, lootKind = findLootTarget(prompt)
	if lootInst then
		return passesLootFilter(lootInst, lootKind)
	end

	if IncludeRevive.Enabled and isRevivePrompt(prompt) then
		return true
	end

	return IncludeOther.Enabled
end

AutoLoot = vape.Categories.World:CreateModule({
	Name = 'AutoLoot',
	Function = function(callback)
		if callback then
			AutoLoot:Clean(proximityPromptService.PromptShown:Connect(function(prompt)
				shownPrompts[prompt] = true
				if InstantHold.Enabled and not savedDurations[prompt] then
					savedDurations[prompt] = prompt.HoldDuration
					prompt.HoldDuration = 0
				end
			end))

			AutoLoot:Clean(proximityPromptService.PromptHidden:Connect(function(prompt)
				shownPrompts[prompt] = nil
				if savedDurations[prompt] ~= nil then
					pcall(function()
						prompt.HoldDuration = savedDurations[prompt]
					end)
					savedDurations[prompt] = nil
				end
			end))

			repeat
				if AutoTrigger.Enabled and fireproximityprompt and os.clock() - lastTrigger >= Cooldown.Value then
					for prompt in shownPrompts do
						if shouldTrigger(prompt) then
							lastTrigger = os.clock()
							pcall(fireproximityprompt, prompt)
							break
						end
					end
				end
				task.wait(0.05)
			until not AutoLoot.Enabled
		else
			table.clear(shownPrompts)
			for prompt, dur in savedDurations do
				if prompt and prompt.Parent then
					pcall(function()
						prompt.HoldDuration = dur
					end)
				end
			end
			table.clear(savedDurations)
		end
	end,
	Tooltip = 'Automatically picks up loot with rarity, mutation, and value filters'
})
AutoTrigger = AutoLoot:CreateToggle({
	Name = 'Auto Trigger',
	Default = true
})
InstantHold = AutoLoot:CreateToggle({
	Name = 'Instant Hold',
	Default = true
})
MinTier = AutoLoot:CreateDropdown({
	Name = 'Min Tier',
	List = {'All', 'Uncommon+', 'Rare+', 'Epic+', 'Legendary+', 'Exclusive+', 'Contraband'}
})
AlwaysMutated = AutoLoot:CreateToggle({
	Name = 'Always Take Mutated',
	Default = true
})
MinValue = AutoLoot:CreateSlider({
	Name = 'Min Value',
	Min = 0,
	Max = 10000,
	Default = 0,
	Tooltip = 'Minimum item value (0 disables value filter)'
})
LootItems = AutoLoot:CreateToggle({
	Name = 'Loot Items',
	Default = true
})
GunsAndDrops = AutoLoot:CreateToggle({
	Name = 'Guns & Drops',
	Default = true
})
LoreTapes = AutoLoot:CreateToggle({
	Name = 'Lore Tapes',
	Default = true
})
IncludeRevive = AutoLoot:CreateToggle({
	Name = 'Auto Revive',
	Default = true
})
IncludeOther = AutoLoot:CreateToggle({
	Name = 'Other Prompts',
	Default = false
})
Cooldown = AutoLoot:CreateSlider({
	Name = 'Cooldown',
	Min = 0.05,
	Max = 1,
	Default = 0.15,
	Decimal = 100,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end
})
