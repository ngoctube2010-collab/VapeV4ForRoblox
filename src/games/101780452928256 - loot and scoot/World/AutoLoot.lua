local AutoLoot
local AutoTrigger
local InstantHold
local IncludeRevive
local IncludeOther
local Cooldown
local shownPrompts = {}
local savedDurations = {}
local lastTrigger = 0

local function isLootPrompt(prompt)
	local p = prompt.Parent
	while p and p ~= workspace do
		if collectionService:HasTag(p, 'LootItem')
			or collectionService:HasTag(p, 'LootTool')
			or collectionService:HasTag(p, 'GunDrop')
			or collectionService:HasTag(p, 'ShopDrop')
			or collectionService:HasTag(p, 'LoreTape')
			or p:GetAttribute('Searchable') ~= nil then
			return true
		end
		p = p.Parent
	end

	local action = string.lower(prompt.ActionText or '')
	if action:find('loot') or action:find('search') or action:find('take') or action:find('pick') or action:find('grab') or action:find('open') then
		return true
	end

	return false
end

local function isRevivePrompt(prompt)
	local action = string.lower(prompt.ActionText or '')
	return action:find('revive') ~= nil or action:find('patch') ~= nil or action:find('heal') ~= nil
end

local function shouldTrigger(prompt)
	if not prompt or not prompt.Parent or not prompt.Enabled then
		return false
	end
	if isLootPrompt(prompt) then
		return true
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
	Tooltip = 'Automatically loots, searches containers, and speeds up prompts (Mobile & PC)'
})
AutoTrigger = AutoLoot:CreateToggle({
	Name = 'Auto Trigger',
	Default = true
})
InstantHold = AutoLoot:CreateToggle({
	Name = 'Instant Hold',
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
