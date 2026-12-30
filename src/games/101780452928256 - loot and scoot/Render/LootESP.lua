local LootESP
local MinTier
local AlwaysMutated
local ShowGuns
local ShowTapes
local ShowDistance
local MaxDistance
local MaxLabels

local trackedLoot = {}
local labelPool = {}

local function getInstPos(inst)
	if not inst or not inst.Parent then return nil end
	if inst:IsA('BasePart') then
		return inst.Position
	elseif inst:IsA('Model') then
		local primary = inst.PrimaryPart or inst:FindFirstChildWhichIsA('BasePart')
		if primary then
			return primary.Position
		end
		local ok, cf = pcall(inst.GetPivot, inst)
		if ok then
			return cf.Position
		end
	end
	return nil
end

local function addTracked(inst, kind)
	if not inst or not inst:IsDescendantOf(workspace) then return end
	trackedLoot[inst] = kind
end

local function removeTracked(inst)
	trackedLoot[inst] = nil
end

local function getPoolLabel(idx)
	local lbl = labelPool[idx]
	if not lbl then
		lbl = Drawing.new('Text')
		lbl.Size = 14
		lbl.Center = true
		lbl.Outline = true
		lbl.Visible = false
		labelPool[idx] = lbl
	end
	return lbl
end

local function hidePoolFrom(startIdx)
	for i = startIdx, #labelPool do
		labelPool[i].Visible = false
	end
end

local lootTags = {'LootItem', 'LootTool', 'GunDrop', 'ShopDrop', 'LoreTape'}

LootESP = vape.Categories.Render:CreateModule({
	Name = 'LootESP',
	Function = function(callback)
		if callback then
			for _, tag in lootTags do
				for _, inst in collectionService:GetTagged(tag) do
					addTracked(inst, tag)
				end
				LootESP:Clean(collectionService:GetInstanceAddedSignal(tag):Connect(function(inst)
					addTracked(inst, tag)
				end))
				LootESP:Clean(collectionService:GetInstanceRemovedSignal(tag):Connect(function(inst)
					removeTracked(inst)
				end))
			end

			LootESP:Clean(runService.RenderStepped:Connect(function()
				if not gameCamera then
					gameCamera = workspace.CurrentCamera
					if not gameCamera then return end
				end

				local camPos = gameCamera.CFrame.Position
				local minRank = ls.minTierMap[MinTier.Value] or 1
				local maxDist = MaxDistance.Value
				local candidates = {}

				for inst, kind in trackedLoot do
					if not inst or not inst.Parent then
						trackedLoot[inst] = nil
						continue
					end
					if (kind == 'GunDrop' or kind == 'ShopDrop') and not ShowGuns.Enabled then continue end
					if kind == 'LoreTape' and not ShowTapes.Enabled then continue end

					local pos = getInstPos(inst)
					if not pos then continue end
					local dist = (pos - camPos).Magnitude
					if dist > maxDist then continue end

					local meta = ls.getLootMeta(inst, kind)
					if kind ~= 'GunDrop' and kind ~= 'ShopDrop' and kind ~= 'LoreTape' then
						if meta.rank < minRank and not (AlwaysMutated.Enabled and meta.mutated) then
							continue
						end
					end

					local screenPos, onScreen = gameCamera:WorldToViewportPoint(pos)
					if not onScreen or screenPos.Z <= 0 then continue end

					table.insert(candidates, {
						dist = dist,
						x = screenPos.X,
						y = screenPos.Y,
						name = meta.name,
						color = meta.color
					})
				end

				table.sort(candidates, function(a, b)
					return a.dist < b.dist
				end)

				local count = math.min(#candidates, MaxLabels.Value)
				for i = 1, count do
					local c = candidates[i]
					local lbl = getPoolLabel(i)
					lbl.Position = Vector2.new(c.x, c.y)
					lbl.Color = c.color
					lbl.Text = ShowDistance.Enabled and string.format('%s [%dm]', c.name, math.floor(c.dist)) or c.name
					lbl.Visible = true
				end
				hidePoolFrom(count + 1)
			end))
		else
			table.clear(trackedLoot)
			hidePoolFrom(1)
		end
	end,
	Tooltip = 'Highlights nearby loot, guns, and lore tapes with rarity filtering'
})
MinTier = LootESP:CreateDropdown({
	Name = 'Min Tier',
	List = {'All', 'Uncommon+', 'Rare+', 'Epic+', 'Legendary+', 'Exclusive+', 'Contraband'}
})
AlwaysMutated = LootESP:CreateToggle({
	Name = 'Always Show Mutated',
	Default = true
})
ShowGuns = LootESP:CreateToggle({
	Name = 'Show Guns',
	Default = true
})
ShowTapes = LootESP:CreateToggle({
	Name = 'Show Tapes',
	Default = true
})
ShowDistance = LootESP:CreateToggle({
	Name = 'Show Distance',
	Default = true
})
MaxDistance = LootESP:CreateSlider({
	Name = 'Max Distance',
	Min = 25,
	Max = 1000,
	Default = 250,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
MaxLabels = LootESP:CreateSlider({
	Name = 'Max Labels',
	Min = 5,
	Max = 80,
	Default = 35
})
