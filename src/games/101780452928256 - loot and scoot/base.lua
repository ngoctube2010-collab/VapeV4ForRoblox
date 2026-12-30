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
local guiService = cloneref(game:GetService('GuiService'))
local proximityPromptService = cloneref(game:GetService('ProximityPromptService'))
local virtualInputManager = cloneref(game:GetService('VirtualInputManager'))

local gameCamera = workspace.CurrentCamera
local lplr = playersService.LocalPlayer

local vape = shared.vape
local entitylib = vape.Libraries.entity
local targetinfo = vape.Libraries.targetinfo

local ls = {}
shared.vapeLootScoot = ls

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

function ls.tapButton(name)
	local pgui = lplr:FindFirstChild('PlayerGui')
	local cluster = pgui and pgui:FindFirstChild('TouchCluster')
	local btn = cluster and cluster:FindFirstChild(name)
	if not (btn and btn:IsA('GuiObject') and btn.Visible) then
		return false
	end

	local pos = btn.AbsolutePosition + btn.AbsoluteSize / 2 + guiService:GetGuiInset()
	if inputService.TouchEnabled then
		virtualInputManager:SendTouchEvent(0, 0, pos.X, pos.Y)
		virtualInputManager:SendTouchEvent(0, 2, pos.X, pos.Y)
	else
		virtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, true, pgui, 0)
		virtualInputManager:SendMouseButtonEvent(pos.X, pos.Y, 0, false, pgui, 0)
	end
	return true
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
