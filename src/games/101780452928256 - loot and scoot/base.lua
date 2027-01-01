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

	local upgradesMod = replicatedStorage:WaitForChild('RunUpgrades', 5)
	if upgradesMod then
		local ok, mod = pcall(require, upgradesMod)
		if ok and type(mod) == 'table' then
			ls.RunUpgrades = mod
		end
	end

	local classesMod = replicatedStorage:WaitForChild('Classes', 5)
	if classesMod then
		local ok, mod = pcall(require, classesMod)
		if ok and type(mod) == 'table' then
			ls.Classes = mod
		end
	end
end)

local enemyTags = {
	'Mutant',
	'Boss',
	'BladeBoss',
	'ChefBoss',
	'WardenBoss',
	'LifeguardBoss',
	'Mama',
	'Sipper',
	'Lurker'
}

local ignoredNpcTags = {
	'HireNPC',
	'Decoy',
	'SubAvoid'
}

local vehicleNames = {
	CraneBike = true,
	CraneCar = true,
	CranePickup = true
}

local function isVehicleModel(model)
	if model:GetAttribute('ChaseVehicle') == true or model:GetAttribute('Role') == 'Tyre' or model:GetAttribute('Surface') ~= nil then
		return true
	end
	if vehicleNames[model.Name] then
		return true
	end
	local hum = model:FindFirstChildOfClass('Humanoid')
	if hum and (hum.DisplayName == 'Crane Bike' or hum.DisplayName == 'Crane Car' or hum.DisplayName == 'Gun Truck') then
		return true
	end
	return false
end

function ls.isEnemyModel(model)
	if not model or not model:IsA('Model') then
		return false
	end

	-- Stop arena models also carry Boss/SharkArena attributes
	if model:GetAttribute('SharkArena') == true or (model:GetAttribute('Boss') ~= nil and model:FindFirstChild('Frame') ~= nil) then
		return false
	end

	if isVehicleModel(model) then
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

	if model:GetAttribute('Mutant') ~= nil or model:GetAttribute('Boss') ~= nil or model:GetAttribute('BossName') ~= nil or model:GetAttribute('Lurker') ~= nil then
		return true
	end

	if string.find(string.lower(model.Name), 'lurker', 1, true) then
		return true
	end

	local hum = model:FindFirstChildOfClass('Humanoid')
	if hum and string.find(string.lower(hum.DisplayName), 'lurker', 1, true) then
		return true
	end

	return false
end

function ls.isGunTool(tool)
	if not tool or not tool:IsA('Tool') then
		return false
	end
	if collectionService:HasTag(tool, 'LootTool') or collectionService:HasTag(tool, 'LootItem') then
		return false
	end
	if tool:GetAttribute('GunId') ~= nil then
		return true
	end
	if ls.PistolShared and ls.PistolShared.Guns and ls.PistolShared.Guns[tool.Name] then
		return true
	end
	return tool:FindFirstChild('Root') ~= nil and tool:FindFirstChild('Handle') ~= nil
end

function ls.getGunTool()
	local char = lplr.Character
	if not char then return nil end

	for _, child in char:GetChildren() do
		if ls.isGunTool(child) then
			return child
		end
	end

	return nil
end

local ammoAttrs = {'Ammo', 'Mag', 'Clip', 'MagAmmo', 'Bullets'}

function ls.getAmmo(tool)
	if tool then
		for _, attr in ammoAttrs do
			local val = tool:GetAttribute(attr)
			if type(val) == 'number' then
				return val
			end
		end
	end

	local pgui = lplr:FindFirstChild('PlayerGui')
	local cluster = pgui and pgui:FindFirstChild('TouchCluster')
	local ammoBtn = cluster and cluster:FindFirstChild('Ammo')
	if ammoBtn then
		for _, desc in ammoBtn:GetDescendants() do
			if desc:IsA('TextLabel') and desc.Text ~= '' then
				local num = tonumber(desc.Text:match('^(%d+)'))
				if num then
					return num
				end
			end
		end
	end

	return nil
end

function ls.isLootTool(tool)
	if not tool or not tool:IsA('Tool') or ls.isGunTool(tool) then
		return false
	end
	if collectionService:HasTag(tool, 'LootTool') or collectionService:HasTag(tool, 'LootItem') then
		return true
	end
	return tool:GetAttribute('Code') ~= nil or tool:GetAttribute('Tier') ~= nil or tool:GetAttribute('Value') ~= nil
end

function ls.getMaxSlots()
	if ls.RunUpgrades and type(ls.RunUpgrades.slotsOf) == 'function' then
		local ok, slots = pcall(ls.RunUpgrades.slotsOf, lplr)
		if ok and type(slots) == 'number' and slots > 0 then
			return slots
		end
	end

	local bpLevel = math.clamp(math.floor(tonumber(lplr:GetAttribute('BackpackLevel')) or 0), 0, 3)
	local smugglerBonus = lplr:GetAttribute('Class') == 'Smuggler' and 1 or 0
	return 5 + bpLevel + smugglerBonus
end

function ls.getCarriedLootCount()
	local count = 0
	local bp = lplr:FindFirstChildOfClass('Backpack')
	if bp then
		for _, child in bp:GetChildren() do
			if ls.isLootTool(child) then
				count += 1
			end
		end
	end
	local char = lplr.Character
	if char then
		for _, child in char:GetChildren() do
			if ls.isLootTool(child) then
				count += 1
			end
		end
	end
	return count
end

function ls.getTruck()
	return collectionService:GetTagged('ContainerTruck')[1] or workspace:FindFirstChild('ContainerTruck')
end

local function getInstCFrame(inst)
	if not inst then return nil end
	if inst:IsA('Attachment') then
		return inst.WorldCFrame
	elseif inst:IsA('BasePart') then
		return inst.CFrame
	elseif inst:IsA('Model') then
		local ok, cf = pcall(inst.GetPivot, inst)
		if ok then
			return cf
		end
	end
	return nil
end

function ls.getTruckFloorCFrame(truck)
	truck = truck or ls.getTruck()
	if not truck then return nil end

	local floor = truck:FindFirstChild('Floor', true)
	if floor and floor:IsA('BasePart') then
		return CFrame.new(floor.Position + Vector3.new(0, floor.Size.Y / 2 + 3.5, 0)) * floor.CFrame.Rotation
	end

	local piv = getInstCFrame(truck)
	return piv and (piv * CFrame.new(0, 4, 0)) or nil
end

function ls.findTruckPrompt(truck, keywords)
	truck = truck or ls.getTruck()
	if not truck then return nil, nil end

	for _, desc in truck:GetDescendants() do
		if desc:IsA('ProximityPrompt') then
			local parts = {
				desc.ActionText or '',
				desc.ObjectText or '',
				desc.Name or '',
				desc.Parent and desc.Parent.Name or ''
			}
			local text = string.lower(table.concat(parts, ' '))
			for _, kw in keywords do
				if text:find(kw) then
					return desc, getInstCFrame(desc.Parent)
				end
			end
		end
	end

	return nil, nil
end

function ls.getTruckCotTarget(truck)
	truck = truck or ls.getTruck()
	if not truck then return nil, nil end

	local prompt, cf = ls.findTruckPrompt(truck, {'cot', 'bed', 'rest', 'lie', 'heal', 'revive', 'bunk', 'climb'})
	if prompt then
		return prompt, cf
	end

	for _, desc in truck:GetDescendants() do
		if desc:IsA('Model') or desc:IsA('BasePart') then
			local n = string.lower(desc.Name)
			if n:find('cot') or n:find('bed') or n:find('bunk') then
				local p = desc:FindFirstChildWhichIsA('ProximityPrompt', true)
				return p, getInstCFrame(desc)
			end
		end
	end

	return nil, ls.getTruckFloorCFrame(truck)
end

function ls.getTruckDropTarget(truck, destMode)
	truck = truck or ls.getTruck()
	if not truck then return nil, nil end

	if destMode == 'Truck Pen' then
		local prompt, cf = ls.findTruckPrompt(truck, {'pen', 'bank', 'deposit', 'drop', 'safe', 'stash', 'store'})
		if cf then
			return prompt, cf
		end
		for _, desc in truck:GetDescendants() do
			if desc:IsA('Model') or desc:IsA('BasePart') then
				local n = string.lower(desc.Name)
				if n:find('pen') or n:find('safe') or n:find('dropzone') or n:find('deposit') then
					return desc:FindFirstChildWhichIsA('ProximityPrompt', true), getInstCFrame(desc)
				end
			end
		end
	elseif destMode == 'Truck Ramp' then
		local prompt, cf = ls.findTruckPrompt(truck, {'ramp', 'back', 'door'})
		if cf then
			return prompt, cf
		end
		local floor = truck:FindFirstChild('Floor', true)
		if floor and floor:IsA('BasePart') then
			return nil, floor.CFrame * CFrame.new(0, floor.Size.Y / 2 + 3.5, floor.Size.Z / 2 - 4)
		end
	end

	return nil, ls.getTruckFloorCFrame(truck)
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

local guiService = cloneref(game:GetService('GuiService'))
local virtualInputManager
pcall(function()
	virtualInputManager = cloneref(game:GetService('VirtualInputManager'))
end)

local activeHoldInputs = {}
local activeTouchHolds = {}
local touchHoldId = 99
local actionLabels = {
	['USE'] = true,
	['THROW'] = true,
	['PATCH UP'] = true,
	['SET IT DOWN'] = true,
	['CALL'] = true
}

local function getButtonCenter(btn)
	local pos = btn.AbsolutePosition
	local size = btn.AbsoluteSize
	local inset = guiService:GetGuiInset()
	return pos.X + size.X * 0.5, pos.Y + size.Y * 0.5 + inset.Y
end

local function invokeSignal(signal, checkFn, ...)
	if getconnections then
		local ok, conns = pcall(getconnections, signal)
		if ok and type(conns) == 'table' then
			for _, conn in conns do
				if conn.Enabled ~= false then
					if conn.Function then
						pcall(conn.Function, ...)
						if not checkFn or checkFn() then
							return true
						end
					end
					if type(conn.Fire) == 'function' then
						pcall(conn.Fire, conn, ...)
						if not checkFn or checkFn() then
							return true
						end
					end
				end
			end
		end
	end

	if firesignal then
		local ok = pcall(firesignal, signal, ...)
		if ok and (not checkFn or checkFn()) then
			return true
		end
	end

	return false
end

local function getFireButtons()
	local pgui = lplr:FindFirstChild('PlayerGui')
	local cluster = pgui and pgui:FindFirstChild('TouchCluster')
	if not cluster then return {} end

	local btns = {}
	for _, name in {'Fire', 'FireL'} do
		local btn = cluster:FindFirstChild(name)
		if btn and btn:IsA('GuiObject') and btn.Visible then
			local lbl = btn:FindFirstChild('Label')
			local txt = lbl and lbl:IsA('TextLabel') and lbl.Text or ''
			if not actionLabels[txt] then
				table.insert(btns, btn)
			end
		end
	end
	return btns
end

local function releaseButtonHold(btn)
	local touchPos = activeTouchHolds[btn]
	if touchPos then
		activeTouchHolds[btn] = nil
		if virtualInputManager then
			pcall(virtualInputManager.SendTouchEvent, virtualInputManager, touchPos.id, 2, touchPos.x, touchPos.y)
		end
	end

	local fakeInput = activeHoldInputs[btn]
	if not fakeInput then
		return touchPos ~= nil
	end
	activeHoldInputs[btn] = nil
	fakeInput.UserInputState = Enum.UserInputState.End

	local function isReleased()
		return btn:GetAttribute('Pressed') ~= true
	end

	if getconnections then
		local ok, conns = pcall(getconnections, inputService.InputEnded)
		if ok and type(conns) == 'table' then
			for _, conn in conns do
				if conn.Enabled ~= false and (conn.Function or type(conn.Fire) == 'function') then
					local match = true
					if conn.Function and debug and debug.getupvalues then
						local uOk, ups = pcall(debug.getupvalues, conn.Function)
						if uOk and type(ups) == 'table' then
							match = false
							for _, val in ups do
								if val == btn then
									match = true
									break
								end
							end
						end
					end
					if match then
						if conn.Function then
							pcall(conn.Function, fakeInput)
							if isReleased() then return true end
						end
						if type(conn.Fire) == 'function' then
							pcall(conn.Fire, conn, fakeInput)
							if isReleased() then return true end
						end
					end
				end
			end
		end
	end

	if firesignal then
		pcall(firesignal, inputService.InputEnded, fakeInput)
		if isReleased() then
			return true
		end
	end

	return false
end

local function pressButtonHold(btn)
	if activeHoldInputs[btn] or activeTouchHolds[btn] then
		if btn:GetAttribute('Pressed') == true then
			return true
		end
		releaseButtonHold(btn)
	end

	local function isPressed()
		return btn:GetAttribute('Pressed') == true
	end

	for _, inputType in {Enum.UserInputType.MouseButton1, Enum.UserInputType.Touch} do
		local fakeInput = {
			UserInputType = inputType,
			UserInputState = Enum.UserInputState.Begin,
			KeyCode = Enum.KeyCode.Unknown,
			Position = Vector3.zero,
			Delta = Vector3.zero
		}
		if invokeSignal(btn.InputBegan, isPressed, fakeInput) then
			activeHoldInputs[btn] = fakeInput
			return true
		end
	end

	if virtualInputManager then
		local x, y = getButtonCenter(btn)
		local id = touchHoldId
		local ok = pcall(virtualInputManager.SendTouchEvent, virtualInputManager, id, 0, x, y)
		if ok then
			activeTouchHolds[btn] = {id = id, x = x, y = y}
			return true
		end
	end

	return false
end

function ls.setFiring(holding, tool)
	if holding then
		local usedTouch = false
		for _, btn in getFireButtons() do
			if pressButtonHold(btn) then
				usedTouch = true
			end
		end
		return usedTouch
	end

	for btn in table.clone(activeHoldInputs) do
		releaseButtonHold(btn)
	end
	for btn in table.clone(activeTouchHolds) do
		releaseButtonHold(btn)
	end
	if tool then
		pcall(tool.Deactivate, tool)
	end
	return true
end

function ls.fireOnce(tool)
	ls.setFiring(false, tool)

	local usedTouch = false
	for _, btn in getFireButtons() do
		if pressButtonHold(btn) then
			usedTouch = true
		end
	end

	if usedTouch then
		task.delay(0.03, function()
			for btn in table.clone(activeHoldInputs) do
				releaseButtonHold(btn)
			end
			for btn in table.clone(activeTouchHolds) do
				releaseButtonHold(btn)
			end
		end)
		return true
	end

	if tool then
		pcall(function()
			tool:Deactivate()
			tool:Activate()
		end)
		task.delay(0.03, function()
			pcall(tool.Deactivate, tool)
		end)
		return true
	end

	return false
end

function ls.fireAuto(tool, minDelay)
	if not tool then
		ls.setFiring(false)
		return minDelay or 0.05
	end

	local stats = ls.getGunStats(tool)
	local interval = (stats and tonumber(stats.FireInterval)) or 0.1
	local cooldown = math.max(minDelay or 0, interval)

	if stats and stats.Automatic and (minDelay or 0) <= interval then
		if ls.setFiring(true, tool) then
			return 0
		end
	end

	ls.fireOnce(tool)
	return cooldown
end

vape:Clean(function()
	ls.setFiring(false)
end)

run(function()
	local oldTargetCheck = entitylib.targetCheck
	local oldIsVulnerable = entitylib.isVulnerable
	local oldAddEntity = entitylib.addEntity

	local function getNpcRootPart(char, hum)
		local root = (hum and hum.RootPart)
			or char:FindFirstChild('HumanoidRootPart')
			or char.PrimaryPart
			or char:FindFirstChild('Torso')
			or char:FindFirstChild('UpperTorso')
			or char:FindFirstChild('Root')
			or char:FindFirstChildWhichIsA('BasePart')
		return root and cloneref(root) or nil
	end

	entitylib.targetCheck = function(entity)
		if entity.Player then
			return false
		end
		if entity.NPC then
			return ls.isEnemyModel(entity.Character)
		end
		return false
	end

	entitylib.isVulnerable = function(entity)
		if entity.Character and entity.Character:GetAttribute('Dead') then
			return false
		end
		return oldIsVulnerable(entity)
	end

	entitylib.addEntity = function(char, plr, teamfunc, spawntime)
		if plr then
			return oldAddEntity(char, plr, teamfunc, spawntime)
		end
		if not char or isVehicleModel(char) or entitylib.getEntity(char) or entitylib.EntityThreads[char] then
			return
		end

		entitylib.EntityThreads[char] = task.spawn(function()
			local expire = os.clock() + 5
			local hum = char:FindFirstChildOfClass('Humanoid')
			while not hum and char.Parent and os.clock() < expire do
				task.wait()
				hum = char:FindFirstChildOfClass('Humanoid')
			end

			local humrootpart = hum and getNpcRootPart(char, hum)
			if hum and not humrootpart then
				local rootExpire = os.clock() + 3
				while not humrootpart and char.Parent and os.clock() < rootExpire do
					task.wait()
					humrootpart = getNpcRootPart(char, hum)
				end
			end

			local head = humrootpart and cloneref(char:FindFirstChild('Head') or humrootpart)
			if hum and humrootpart and char.Parent then
				local entity = {
					Connections = {},
					Character = char,
					Health = hum.Health,
					Head = head,
					Humanoid = hum,
					HumanoidRootPart = humrootpart,
					HipHeight = hum.HipHeight + (humrootpart.Size.Y / 2) + (hum.RigType == Enum.HumanoidRigType.R6 and 2 or 0),
					MaxHealth = hum.MaxHealth,
					NPC = true,
					Player = nil,
					RootPart = humrootpart,
					SpawnTime = spawntime or 0,
					TeamCheck = teamfunc
				}

				entity.Targetable = entitylib.targetCheck(entity)

				for _, connection in entitylib.getUpdateConnections(entity) do
					table.insert(entity.Connections, connection:Connect(function()
						entity.Health = hum.Health
						entity.MaxHealth = hum.MaxHealth
						entitylib.Events.EntityUpdated:Fire(entity)
					end))
				end

				table.insert(entity.Connections, char.AttributeChanged:Connect(function()
					local newTargetable = entitylib.targetCheck(entity)
					if entity.Targetable ~= newTargetable then
						entity.Targetable = newTargetable
						entitylib.Events.EntityUpdated:Fire(entity)
					end
				end))

				table.insert(entitylib.List, entity)
				entitylib.Events.EntityAdded:Fire(entity)
			end

			entitylib.EntityThreads[char] = nil
		end)
	end

	local function refreshEntity(inst)
		if not inst or not inst:IsA('Model') then
			return
		end
		local entity = entitylib.getEntity(inst)
		if entity then
			local newTargetable = entitylib.targetCheck(entity)
			if entity.Targetable ~= newTargetable then
				entity.Targetable = newTargetable
				entitylib.Events.EntityUpdated:Fire(entity)
			end
		elseif ls.isEnemyModel(inst) and inst:FindFirstChildOfClass('Humanoid') then
			entitylib.addNPC(inst)
		end
	end

	for _, tag in enemyTags do
		vape:Clean(collectionService:GetInstanceAddedSignal(tag):Connect(refreshEntity))
		vape:Clean(collectionService:GetInstanceRemovedSignal(tag):Connect(refreshEntity))
		for _, inst in collectionService:GetTagged(tag) do
			refreshEntity(inst)
		end
	end

	for _, tag in ignoredNpcTags do
		vape:Clean(collectionService:GetInstanceAddedSignal(tag):Connect(refreshEntity))
		vape:Clean(collectionService:GetInstanceRemovedSignal(tag):Connect(refreshEntity))
	end

	for _, entity in entitylib.List do
		entity.Targetable = entitylib.targetCheck(entity)
	end

	vape:Clean(function()
		entitylib.targetCheck = oldTargetCheck
		entitylib.isVulnerable = oldIsVulnerable
		entitylib.addEntity = oldAddEntity
	end)
end)

vape:Remove('Killaura')
