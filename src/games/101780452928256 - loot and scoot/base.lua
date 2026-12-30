local run = function(func)
	func()
end
local cloneref = cloneref or function(obj)
	return obj
end

local playersService = cloneref(game:GetService('Players'))
local replicatedStorage = cloneref(game:GetService('ReplicatedStorage'))
local runService = cloneref(game:GetService('RunService'))
local inputService = cloneref(game:GetService('UserInputService'))
local collectionService = cloneref(game:GetService('CollectionService'))
local proximityPromptService = cloneref(game:GetService('ProximityPromptService'))

local gameCamera = workspace.CurrentCamera
local lplr = playersService.LocalPlayer

local vape = shared.vape
local entitylib = vape.Libraries.entity
local targetinfo = vape.Libraries.targetinfo

local ls = {}
shared.vapeLootScoot = ls

ls.tierOrder = {
	Common = 1,
	Uncommon = 2,
	Rare = 3,
	Epic = 4,
	Legendary = 5,
	Exclusive = 6,
	Contraband = 7
}

ls.minTierMap = {
	['All'] = 1,
	['Uncommon+'] = 2,
	['Rare+'] = 3,
	['Epic+'] = 4,
	['Legendary+'] = 5,
	['Exclusive+'] = 6,
	['Contraband'] = 7
}

ls.tierColors = {
	Common = Color3.fromRGB(220, 220, 220),
	Uncommon = Color3.fromRGB(115, 220, 115),
	Rare = Color3.fromRGB(90, 165, 255),
	Epic = Color3.fromRGB(185, 100, 255),
	Legendary = Color3.fromRGB(255, 185, 60),
	Exclusive = Color3.fromRGB(255, 95, 160),
	Contraband = Color3.fromRGB(255, 65, 65),
	Gun = Color3.fromRGB(255, 225, 110),
	Tape = Color3.fromRGB(120, 240, 255)
}

local Pistol1911 = replicatedStorage:WaitForChild('Pistol1911', 10) or replicatedStorage:FindFirstChild('Pistol1911')

task.spawn(function()
	if Pistol1911 then
		local sharedMod = Pistol1911:WaitForChild('PistolShared', 5)
		if sharedMod then
			local ok, mod = pcall(require, sharedMod)
			if ok and type(mod) == 'table' then
				ls.PistolShared = mod
			end
		end
	end

	local catalogMod = replicatedStorage:WaitForChild('LootCatalog', 5)
	if catalogMod then
		local ok, mod = pcall(require, catalogMod)
		if ok and type(mod) == 'table' then
			ls.LootCatalog = mod
		end
	end
end)

local enemyTags = {
	'Mutant',
	'Boss',
	'ChefBoss',
	'LifeguardBoss',
	'Mama',
	'Sipper'
}

local ignoredNpcTags = {
	'HireNPC',
	'Decoy',
	'SubAvoid'
}

function ls.isEnemyModel(model)
	if not model or not model:IsA('Model') then
		return false
	end

	for _, tag in ignoredNpcTags do
		if collectionService:HasTag(model, tag) then
			return false
		end
	end

	for _, tag in enemyTags do
		if collectionService:HasTag(model, tag) then
			return true
		end
	end

	if model:GetAttribute('Mutant') ~= nil or model:GetAttribute('Boss') ~= nil then
		return true
	end

	return false
end

function ls.getGunTool()
	local char = lplr.Character
	if not char then return nil end

	for _, child in char:GetChildren() do
		if child:IsA('Tool') then
			local gunId = child:GetAttribute('GunId')
			if gunId ~= nil then
				return child
			end
			if ls.PistolShared and ls.PistolShared.Guns and ls.PistolShared.Guns[child.Name] then
				return child
			end
		end
	end

	return char:FindFirstChildOfClass('Tool')
end

function ls.getGunStats(tool)
	if not tool or not ls.PistolShared then return nil end

	if type(ls.PistolShared.statsOf) == 'function' then
		local ok, stats = pcall(ls.PistolShared.statsOf, tool)
		if ok and type(stats) == 'table' then
			return stats
		end
	end

	local gunId = tool:GetAttribute('GunId') or tool.Name
	return ls.PistolShared.Guns and ls.PistolShared.Guns[gunId] or nil
end

function ls.passesThrough(part)
	if not part then return true end
	if ls.PistolShared and type(ls.PistolShared.passesThrough) == 'function' then
		local ok, res = pcall(ls.PistolShared.passesThrough, part)
		if ok then
			return res
		end
	end

	if part:IsA('BasePart') and part.Transparency >= 0.9 then
		return true
	end

	local parent = part.Parent
	while parent and parent ~= workspace do
		if collectionService:HasTag(parent, 'LootItem') or collectionService:HasTag(parent, 'LootTool') or parent.Name == 'LootAuraFx' or parent.Name == 'HeldTricksCopies' then
			return true
		end
		parent = parent.Parent
	end

	return false
end

function ls.getLootMeta(inst, kind)
	if kind == 'GunDrop' or kind == 'ShopDrop' then
		local name = inst:GetAttribute('GunId') or inst:GetAttribute('DisplayName') or inst.Name
		return {
			name = tostring(name),
			tier = 'Legendary',
			rank = 5,
			color = ls.tierColors.Gun,
			mutated = false,
			value = 0,
			kind = kind
		}
	elseif kind == 'LoreTape' then
		local name = inst:GetAttribute('DisplayName') or inst.Name
		return {
			name = tostring(name),
			tier = 'Legendary',
			rank = 5,
			color = ls.tierColors.Tape,
			mutated = false,
			value = 0,
			kind = kind
		}
	end

	local catalog = ls.LootCatalog
	local code = inst:GetAttribute('Code')
	local itemType = inst:GetAttribute('Type') or inst:GetAttribute('ItemType') or inst:GetAttribute('ItemName') or inst.Name
	local itemEntry
	if catalog and catalog.ITEMS then
		if code and catalog.ITEMS[code] then
			itemEntry = catalog.ITEMS[code]
		elseif itemType and catalog.code then
			local resolved = catalog.code(itemType)
			if resolved then
				code = resolved
				itemEntry = catalog.ITEMS[resolved]
			end
		end
	end

	local tier = inst:GetAttribute('Tier') or inst:GetAttribute('Rarity') or (itemEntry and itemEntry[2]) or 'Common'
	local rank = ls.tierOrder[tier] or 1
	local displayName = inst:GetAttribute('DisplayName') or inst:GetAttribute('ItemName') or (itemEntry and itemEntry[3]) or inst.Name

	local mutRaw = inst:GetAttribute('Mutation') or inst:GetAttribute('MutationId')
	local mutName = inst:GetAttribute('MutationName')
	if (type(mutName) ~= 'string' or mutName == '') and mutRaw ~= nil and catalog and catalog.mutationName then
		mutName = catalog.mutationName(mutRaw)
	end
	local mutated = (type(mutName) == 'string' and mutName ~= '' and mutName ~= 'None') or (type(mutRaw) == 'number' and mutRaw > 0)
	if mutated and type(mutName) == 'string' then
		displayName = mutName .. ' ' .. tostring(displayName)
	end

	local value = tonumber(inst:GetAttribute('Value'))
	if not value and catalog and catalog.value then
		local size = tonumber(inst:GetAttribute('Size')) or 1
		local ok, val = pcall(catalog.value, code or tier, tonumber(mutRaw) or 0, size)
		if ok and type(val) == 'number' then
			value = val
		end
	end

	return {
		name = tostring(displayName),
		tier = tier,
		rank = rank,
		color = ls.tierColors[tier] or ls.tierColors.Common,
		mutated = mutated,
		value = value or 0,
		kind = kind or 'LootItem'
	}
end

function ls.getReloadRemote()
	return Pistol1911 and Pistol1911:FindFirstChild('ReloadRequest')
end

run(function()
	entitylib.targetCheck = function(entity)
		if entity.Player then
			return false
		end
		if entity.NPC then
			return ls.isEnemyModel(entity.Character)
		end
		return false
	end

	for _, entity in entitylib.List do
		entity.Targetable = entitylib.targetCheck(entity)
	end
end)

vape:Remove('Killaura')
