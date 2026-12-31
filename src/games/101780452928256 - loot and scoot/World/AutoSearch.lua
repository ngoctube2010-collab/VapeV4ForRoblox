local AutoSearch
local InstantHold
local UsePromptRange
local Range
local IncludeSafes
local Cooldown

local trackedPrompts = {}
local savedDurations = {}
local lastAttempt = {}
local lastTrigger = 0

local blockedTags = {'LootItem', 'LootTool', 'GunDrop', 'ShopDrop', 'LoreTape', 'ContainerTruck'}
local searchKeywords = {'search', 'pod', 'bin', 'drawer', 'locker', 'chest', 'crate', 'trunk', 'cabinet', 'stash'}
local safeKeywords = {'safe', 'open', 'crack', 'hack', 'vault'}
local ignoreKeywords = {'revive', 'patch', 'heal', 'take', 'pick', 'grab', 'buy', 'shop', 'sell', 'bank', 'drop', 'board', 'drive'}

local function getPromptPos(prompt)
	local p = prompt.Parent
	if not p then return nil end
	if p:IsA('Attachment') then
		return p.WorldPosition
	elseif p:IsA('BasePart') then
		return p.Position
	elseif p:IsA('Model') then
		local part = p.PrimaryPart or p:FindFirstChildWhichIsA('BasePart')
		if part then
			return part.Position
		end
		local ok, cf = pcall(p.GetPivot, p)
		if ok then
			return cf.Position
		end
	end
	return nil
end

local function isSearchPrompt(prompt)
	if not prompt or not prompt:IsA('ProximityPrompt') then
		return false, nil, false
	end

	local p = prompt.Parent
	local searchableAncestor = nil
	while p and p ~= workspace do
		for _, tag in blockedTags do
			if collectionService:HasTag(p, tag) then
				return false, nil, false
			end
		end
		if p:GetAttribute('Searchable') ~= nil or collectionService:HasTag(p, 'SearchPop') then
			searchableAncestor = p
			break
		end
		p = p.Parent
	end

	local text = string.lower((prompt.ActionText or '') .. ' ' .. (prompt.ObjectText or '') .. ' ' .. prompt.Name)
	for _, bad in ignoreKeywords do
		if text:find(bad) then
			return false, nil, false
		end
	end

	if searchableAncestor then
		return true, searchableAncestor, false
	end

	for _, kw in searchKeywords do
		if text:find(kw) then
			return true, prompt.Parent, false
		end
	end

	for _, kw in safeKeywords do
		if text:find(kw) then
			return true, prompt.Parent, true
		end
	end

	return false, nil, false
end

local function trackPrompt(prompt)
	local ok, target, isSafe = isSearchPrompt(prompt)
	if ok then
		trackedPrompts[prompt] = {
			target = target,
			isSafe = isSafe
		}
		if InstantHold.Enabled and savedDurations[prompt] == nil then
			savedDurations[prompt] = prompt.HoldDuration
			prompt.HoldDuration = 0
		end
	end
end

local function untrackPrompt(prompt)
	trackedPrompts[prompt] = nil
	lastAttempt[prompt] = nil
	if savedDurations[prompt] ~= nil then
		if prompt and prompt.Parent then
			pcall(function()
				prompt.HoldDuration = savedDurations[prompt]
			end)
		end
		savedDurations[prompt] = nil
	end
end

local function isAlreadySearched(prompt, target)
	if not prompt.Enabled then return true end
	if prompt:GetAttribute('Searched') == true then return true end
	if target then
		if target:GetAttribute('Searched') == true or target:GetAttribute('Opened') == true then
			return true
		end
	end
	return false
end

AutoSearch = vape.Categories.World:CreateModule({
	Name = 'AutoSearch',
	Function = function(callback)
		if callback then
			AutoSearch:Clean(workspace.DescendantAdded:Connect(function(inst)
				if inst:IsA('ProximityPrompt') then
					trackPrompt(inst)
				end
			end))

			AutoSearch:Clean(workspace.DescendantRemoving:Connect(function(inst)
				if trackedPrompts[inst] then
					untrackPrompt(inst)
				end
			end))

			AutoSearch:Clean(proximityPromptService.PromptShown:Connect(function(prompt)
				if not trackedPrompts[prompt] then
					trackPrompt(prompt)
				end
			end))

			task.spawn(function()
				for _, inst in workspace:GetDescendants() do
					if not AutoSearch.Enabled then break end
					if inst:IsA('ProximityPrompt') then
						trackPrompt(inst)
					end
				end
			end)

			repeat
				local now = os.clock()
				if fireproximityprompt and now - lastTrigger >= Cooldown.Value then
					local root = lplr.Character and lplr.Character:FindFirstChild('HumanoidRootPart')
					local origin = root and root.Position or (gameCamera and gameCamera.CFrame.Position)
					if origin then
						local bestPrompt, bestDist = nil, math.huge
						for prompt, info in trackedPrompts do
							if not prompt or not prompt.Parent then
								untrackPrompt(prompt)
								continue
							end
							if info.isSafe and not IncludeSafes.Enabled then continue end
							if isAlreadySearched(prompt, info.target) then continue end
							if lastAttempt[prompt] and now - lastAttempt[prompt] < 1 then continue end

							local pos = getPromptPos(prompt)
							if not pos then continue end
							local dist = (pos - origin).Magnitude
							local maxDist = UsePromptRange.Enabled and (prompt.MaxActivationDistance + 2) or Range.Value
							if dist <= maxDist and dist < bestDist then
								bestPrompt = prompt
								bestDist = dist
							end
						end

						if bestPrompt then
							lastTrigger = now
							lastAttempt[bestPrompt] = now
							pcall(fireproximityprompt, bestPrompt)
						end
					end
				end
				task.wait(0.05)
			until not AutoSearch.Enabled
		else
			table.clear(trackedPrompts)
			table.clear(lastAttempt)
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
	Tooltip = 'Automatically searches nearby Searchable pods, props, and containers'
})
InstantHold = AutoSearch:CreateToggle({
	Name = 'Instant Hold',
	Default = true
})
UsePromptRange = AutoSearch:CreateToggle({
	Name = 'Use Prompt Range',
	Default = true
})
Range = AutoSearch:CreateSlider({
	Name = 'Search Range',
	Min = 5,
	Max = 35,
	Default = 15,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
IncludeSafes = AutoSearch:CreateToggle({
	Name = 'Include Safes / Doors',
	Default = true
})
Cooldown = AutoSearch:CreateSlider({
	Name = 'Cooldown',
	Min = 0.05,
	Max = 1,
	Default = 0.15,
	Decimal = 100,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end
})
