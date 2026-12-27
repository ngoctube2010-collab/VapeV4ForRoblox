local ProjectileAura
local Targets
local TargetPart
local Range
local MinRange
local AngleSlider
local BowCharge
local Bows
local Blowgun
local Snowballs
local Spears
local AutoSwitch
local SwitchBack
local KillauraCheck
local FaceTarget
local RequireAim

local _, vim = pcall(function()
	return cloneref(game:GetService('VirtualInputManager'))
end)

local HudLayout, TouchKeys, UiScale
pcall(function()
	HudLayout = require(replicatedStorage.Shared.Logic.HudLayout)
	TouchKeys = require(replicatedStorage.Client.TouchKeys)
	UiScale = require(replicatedStorage.Client.UI.Scale)
end)

local Weapons = sg.Weapons or select(2, pcall(function()
	return require(replicatedStorage.Shared.Config.Weapons)
end))
local Items = sg.Items or select(2, pcall(function()
	return require(replicatedStorage.Shared.Config.Items)
end))
local AimLogic = sg.AimLogic or select(2, pcall(function()
	return require(replicatedStorage.Shared.Logic.Aim)
end))

if type(Weapons) ~= 'table' then Weapons = nil end
if type(Items) ~= 'table' then Items = nil end
if type(AimLogic) ~= 'table' then AimLogic = nil end

local weaponRows = Weapons and Weapons.rows or {}
local modelToId = {}
local idLookup = {}

for id in weaponRows do
	idLookup[id:lower()] = id
end

if Items and type(Items.byId) == 'table' then
	for id, def in Items.byId do
		if type(id) == 'string' then
			idLookup[id:lower()] = id
			if type(def) == 'table' and type(def.model) == 'string' then
				modelToId[def.model:lower()] = id
			end
		end
	end
end

local numberKeys = {
	Enum.KeyCode.One,
	Enum.KeyCode.Two,
	Enum.KeyCode.Three,
	Enum.KeyCode.Four,
	Enum.KeyCode.Five,
	Enum.KeyCode.Six
}

local rayCheck = RaycastParams.new()
rayCheck.FilterType = Enum.RaycastFilterType.Exclude
rayCheck.RespectCanCollide = true

local arcRayCheck = RaycastParams.new()
arcRayCheck.FilterType = Enum.RaycastFilterType.Exclude
arcRayCheck.RespectCanCollide = true

local fireDelays = {}
local currentTarget
local isThrowingSpear = false
local heldMode
local heldTouchPos
local cachedAttackBtn
local cachedThrowBtn
local lastSolvedDir
local lastSolvedAt = 0
local lastPitchSent = 0
local oldZero, oldSight

local function normalizeName(name)
	return tostring(name):lower():gsub('^%s+', ''):gsub('%s+$', ''):gsub('[%s%-]+', '_')
end

local function resolveWeapon(raw)
	if type(raw) ~= 'string' or raw == '' then
		return nil, nil
	end

	local rawLower = raw:lower()
	local norm = normalizeName(raw)
	local id = idLookup[norm] or idLookup[rawLower] or modelToId[rawLower]
	if id and weaponRows[id] then
		return id, weaponRows[id]
	end

	return nil, nil
end

local function isWeaponClassEnabled(className)
	if className == 'bow' then
		return Bows.Enabled
	elseif className == 'blowgun' then
		return Blowgun.Enabled
	elseif className == 'throw' then
		return Snowballs.Enabled
	elseif className == 'spear' then
		return Spears.Enabled
	end
	return false
end

local function hasAmmoFor(className)
	if className ~= 'bow' and className ~= 'blowgun' then
		return true
	end

	local inv = sg.Inventory
	if type(inv) ~= 'table' or type(inv.ammo) ~= 'table' then
		return true
	end

	local ammoList = Items and Items.ammoFor and Items.ammoFor[className]
	if type(ammoList) ~= 'table' then
		return true
	end

	local total = 0
	for _, kind in ammoList do
		total += (inv.ammo[kind] or 0)
	end
	return total > 0
end

local function getHeldWeapon()
	local char = lplr.Character
	if not char then
		return nil, nil
	end

	for _, attr in {'Held', 'HeldItem', 'Item', 'Weapon', 'ItemId'} do
		local id, weapon = resolveWeapon(char:GetAttribute(attr))
		if id then
			return id, weapon
		end
	end

	for _, child in char:GetChildren() do
		if child:IsA('Tool') or child:IsA('Model') then
			for _, attr in {'ItemId', 'Item', 'Weapon'} do
				local id, weapon = resolveWeapon(child:GetAttribute(attr))
				if id then
					return id, weapon
				end
			end

			local id, weapon = resolveWeapon(child.Name)
			if id then
				return id, weapon
			end
		end
	end

	local inv = sg.Inventory
	if type(inv) == 'table' and type(inv.selected) == 'number' and inv.selected >= 1 and type(inv.hotbar) == 'table' then
		local entry = inv.hotbar[inv.selected]
		if type(entry) == 'table' then
			return resolveWeapon(entry.item)
		end
	end

	return nil, nil
end

local classPriority = {
	bow = 400,
	blowgun = 300,
	throw = 200,
	spear = 100
}

local function findBestProjectileSlot()
	local inv = sg.Inventory
	if type(inv) ~= 'table' or type(inv.hotbar) ~= 'table' then
		return nil, nil, nil
	end

	local now = os.clock()
	local bestSlot, bestId, bestWeapon, bestScore = nil, nil, nil, -math.huge

	for slot = 1, 6 do
		local entry = inv.hotbar[slot]
		if type(entry) == 'table' and type(entry.item) == 'string' then
			local id, weapon = resolveWeapon(entry.item)
			if id and weapon and isWeaponClassEnabled(weapon.class) and hasAmmoFor(weapon.class) then
				local def = Items and Items.byId and Items.byId[id]
				local rank = def and def.rank or 1
				local readyBonus = (fireDelays[id] or 0) <= now and 1000 or 0
				local score = readyBonus + (classPriority[weapon.class] or 0) + rank * 10
				if score > bestScore then
					bestSlot, bestId, bestWeapon, bestScore = slot, id, weapon, score
				end
			end
		end
	end

	return bestSlot, bestId, bestWeapon
end

local function getUiScale()
	if UiScale and UiScale.get then
		local ok, scale = pcall(UiScale.get)
		if ok and type(scale) == 'number' and scale > 0 then
			return scale
		end
	end
	return 1
end

local function getLayoutRect(field)
	if not (HudLayout and TouchKeys) then
		return nil, 1
	end

	local ok, layout = pcall(function()
		return HudLayout.compute(TouchKeys.screen())
	end)
	local rect = ok and type(layout) == 'table' and layout[field] or nil
	return rect, getUiScale()
end

local function getButtonScreenCenter(btn)
	local sgGui = btn:FindFirstAncestorOfClass('ScreenGui')
	local inset = (sgGui and sgGui.IgnoreGuiInset) and Vector2.zero or guiService:GetGuiInset()
	return btn.AbsolutePosition + btn.AbsoluteSize / 2 + inset
end

local function findTouchButton(kind)
	local cached = kind == 'secondary' and cachedThrowBtn or cachedAttackBtn
	if cached and cached:IsDescendantOf(lplr.PlayerGui) and cached.Visible then
		return getButtonScreenCenter(cached)
	end

	if kind == 'secondary' then
		cachedThrowBtn = nil
	else
		cachedAttackBtn = nil
	end

	local rect, scale = getLayoutRect(kind == 'secondary' and 'throw' or 'attack')
	local bestByPos

	for _, obj in lplr.PlayerGui:GetDescendants() do
		if obj:IsA('GuiButton') and obj.Visible then
			local full = obj:GetFullName():lower()
			local matched = false

			if kind == 'secondary' then
				matched = full:find('throw') ~= nil or full:find('spear') ~= nil
			else
				matched = full:find('attack') ~= nil or full:find('swing') ~= nil or full:find('hit') ~= nil or full:find('slash') ~= nil or full:find('melee') ~= nil
			end

			if not matched then
				for _, child in obj:GetChildren() do
					if child:IsA('TextLabel') then
						local txt = child.Text:lower()
						if kind == 'secondary' then
							if txt == 'throw' or txt == 'spear' then
								matched = true
								break
							end
						elseif txt == 'attack' or txt == 'swing' or txt == 'hit' then
							matched = true
							break
						end
					end
				end
			end

			if matched then
				if kind == 'secondary' then
					cachedThrowBtn = obj
				else
					cachedAttackBtn = obj
				end
				return getButtonScreenCenter(obj)
			end

			if type(rect) == 'table' and rect.x and rect.y and not bestByPos then
				local pos = obj.AbsolutePosition
				if math.abs(pos.X - rect.x * scale) <= 12 and math.abs(pos.Y - rect.y * scale) <= 12 and obj.AbsoluteSize.X >= 20 then
					bestByPos = obj
				end
			end
		end
	end

	if bestByPos then
		if kind == 'secondary' then
			cachedThrowBtn = bestByPos
		else
			cachedAttackBtn = bestByPos
		end
		return getButtonScreenCenter(bestByPos)
	end

	if type(rect) == 'table' and rect.x and rect.y and rect.w and rect.h then
		return Vector2.new((rect.x + rect.w / 2) * scale, (rect.y + rect.h / 2) * scale)
	end

	return nil
end

local function releaseInput()
	if not heldMode then
		return
	end

	local mode = heldMode
	local pos = heldTouchPos
	heldMode = nil
	heldTouchPos = nil

	if mode == 'touch_primary' and vim and pos then
		vim:SendTouchEvent(5, 2, pos.X, pos.Y)
	elseif mode == 'touch_secondary' and vim and pos then
		vim:SendTouchEvent(6, 2, pos.X, pos.Y)
	elseif mode == 'pc_mouse1' and mouse1release then
		mouse1release()
	elseif mode == 'pc_mouse2' and mouse2release then
		mouse2release()
	elseif mode == 'pc_vim1' and vim then
		local vp = gameCamera.ViewportSize
		vim:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 0, false, game, 0)
	elseif mode == 'pc_vim2' and vim then
		local vp = gameCamera.ViewportSize
		vim:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 1, false, game, 0)
	end
end

local function pressInput(kind)
	if heldMode then
		releaseInput()
	end

	if guiService.MenuIsOpen then
		return false
	end
	if vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible then
		return false
	end

	if inputService.TouchEnabled then
		if not vim then
			return false
		end
		local pos = findTouchButton(kind)
		if not pos then
			return false
		end
		local touchId = kind == 'secondary' and 6 or 5
		heldMode = kind == 'secondary' and 'touch_secondary' or 'touch_primary'
		heldTouchPos = pos
		vim:SendTouchEvent(touchId, 0, pos.X, pos.Y)
		return true
	end

	local activeCheck = isrbxactive or iswindowactive
	local isActive = not activeCheck or activeCheck()

	if kind == 'secondary' then
		if mouse2press and mouse2release and isActive then
			heldMode = 'pc_mouse2'
			mouse2press()
			return true
		elseif vim then
			local vp = gameCamera.ViewportSize
			heldMode = 'pc_vim2'
			vim:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 1, true, game, 0)
			return true
		end
	else
		if mouse1press and mouse1release and isActive then
			heldMode = 'pc_mouse1'
			mouse1press()
			return true
		elseif vim then
			local vp = gameCamera.ViewportSize
			heldMode = 'pc_vim1'
			vim:SendMouseButtonEvent(vp.X / 2, vp.Y / 2, 0, true, game, 0)
			return true
		end
	end

	return false
end

local function switchHotbarSlot(slot, targetId, equipS)
	if slot < 1 or slot > 6 then
		return false
	end

	local switched = false
	if inputService.TouchEnabled then
		local slots, scale = getLayoutRect('slots')
		local rect = type(slots) == 'table' and slots[slot] or nil
		if rect and vim then
			local targetPos
			for _, obj in lplr.PlayerGui:GetDescendants() do
				if obj:IsA('GuiButton') and obj.Visible then
					local pos = obj.AbsolutePosition
					if math.abs(pos.X - rect.x * scale) <= 16 and math.abs(pos.Y - rect.y * scale) <= 16 and obj.AbsoluteSize.X >= 20 then
						targetPos = getButtonScreenCenter(obj)
						break
					end
				end
			end
			if not targetPos then
				targetPos = Vector2.new((rect.x + rect.w / 2) * scale, (rect.y + rect.h / 2) * scale)
			end
			vim:SendTouchEvent(5, 0, targetPos.X, targetPos.Y)
			task.wait(0.02)
			vim:SendTouchEvent(5, 2, targetPos.X, targetPos.Y)
			switched = true
		end
	elseif vim and numberKeys[slot] then
		local activeCheck = isrbxactive or iswindowactive
		if not activeCheck or activeCheck() then
			vim:SendKeyEvent(true, numberKeys[slot], false, game)
			task.wait(0.02)
			vim:SendKeyEvent(false, numberKeys[slot], false, game)
			switched = true
		end
	end

	if not switched or (sg.Inventory and sg.Inventory.selected ~= slot) then
		if not switched then
			local remotes = replicatedStorage:FindFirstChild('Remotes')
			local sel = remotes and remotes:FindFirstChild('InventorySelect')
			if sel and sel:IsA('RemoteEvent') then
				sel:FireServer(slot)
				switched = true
			end
		end
	end

	if not switched then
		return false
	end

	local deadline = os.clock() + math.max(0.15, (equipS or 0.3) - 0.08)
	while ProjectileAura.Enabled and entitylib.isAlive and os.clock() < deadline do
		if guiService.MenuIsOpen or (vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible) then
			return false
		end
		task.wait(0.03)
	end

	if targetId then
		local curId = getHeldWeapon()
		if curId ~= targetId and not (sg.Inventory and sg.Inventory.selected == slot) then
			local remotes = replicatedStorage:FindFirstChild('Remotes')
			local sel = remotes and remotes:FindFirstChild('InventorySelect')
			if sel and sel:IsA('RemoteEvent') then
				sel:FireServer(slot)
				task.wait(math.max(0.12, (equipS or 0.3) - 0.1))
			end
		end
	end

	return ProjectileAura.Enabled and entitylib.isAlive
end

local function getProjectileStats(weapon, isDrawing)
	local char = lplr.Character
	local act = char and char:GetAttribute('Act')

	if weapon.class == 'bow' and weapon.bow then
		local bow = weapon.bow
		local minDraw = bow.minDraw or 0.25
		local draw = math.clamp(BowCharge.Value / 100, minDraw, 1)

		if isDrawing and act == 'draw' and char then
			local actAt = char:GetAttribute('ActAt')
			if type(actAt) == 'number' then
				local ok, now = pcall(function()
					return workspace:GetServerTimeNow()
				end)
				if ok and now >= actAt and (now - actAt) < 10 then
					draw = math.clamp((now - actAt) / bow.drawS, minDraw, 1)
				end
			end
		end

		local speed = bow.speedMin + (bow.speedMax - bow.speedMin) * draw
		return speed, bow.gravity, bow.maxFlight or 3
	elseif weapon.class == 'blowgun' and weapon.blowgun then
		return weapon.blowgun.speed, weapon.blowgun.gravity, weapon.blowgun.maxFlight or 1.5
	elseif weapon.class == 'throw' and weapon.throw then
		return weapon.throw.speed, weapon.throw.gravity, weapon.throw.maxFlight or 1.5
	elseif weapon.class == 'spear' and weapon.thrown then
		return weapon.thrown.speed, weapon.thrown.gravity, weapon.thrown.maxFlight or 2.5
	end

	return nil, nil, nil
end

local function getExcludeList(extraChar)
	local list = {gameCamera, lplr.Character}
	if extraChar then
		table.insert(list, extraChar)
	end
	for _, ent in entitylib.List do
		if ent.Character then
			table.insert(list, ent.Character)
		end
	end
	for _, leaf in collectionService:GetTagged('Leaf') do
		table.insert(list, leaf)
	end
	return list
end

local function isEntityValid(ent)
	if not ent or not ent.Character or not ent.RootPart or ent.Health <= 0 then
		return false
	end
	if ent.Character:GetAttribute('Alive') == false then
		return false
	end
	local myPod = lplr:GetAttribute('Pod')
	local entPod = ent.Character:GetAttribute('Pod')
	if type(myPod) == 'number' and type(entPod) == 'number' and myPod ~= entPod then
		return false
	end
	return true
end

local function isArcClear(origin, unitDir, speed, gravity, flightTime, targetChar)
	if not Targets.Walls.Enabled then
		return true
	end

	arcRayCheck.FilterDescendantsInstances = getExcludeList(targetChar)
	local v0 = unitDir * speed
	local prev = origin
	local steps = 6

	for i = 1, steps do
		local t = flightTime * (i / steps)
		local nextPos = origin + v0 * t + Vector3.new(0, -0.5 * gravity * t * t, 0)
		local seg = nextPos - prev
		if seg.Magnitude > 1e-4 then
			local hit = workspace:Raycast(prev, seg, arcRayCheck)
			if hit then
				return false
			end
		end
		prev = nextPos
	end

	return true
end

local function solveTarget(origin, ent, weapon, isDrawing)
	local speed, gravity, maxFlight = getProjectileStats(weapon, isDrawing)
	if not speed or not gravity then
		return nil, nil, nil
	end

	local targetPart = ent[TargetPart.Value] or ent.RootPart
	if not targetPart then
		return nil, nil, nil
	end

	local vel = sg.VelocityTracker and sg.VelocityTracker:Get(ent.RootPart, 0.15) or ent.RootPart.AssemblyLinearVelocity
	if vel.Magnitude < 0.5 then
		vel = Vector3.zero
	end

	rayCheck.FilterDescendantsInstances = getExcludeList(ent.Character)
	rayCheck.CollisionGroup = targetPart.CollisionGroup

	local calc = prediction.SolveTrajectory(
		origin,
		speed,
		gravity,
		targetPart.Position,
		vel,
		workspace.Gravity,
		ent.HipHeight,
		nil,
		rayCheck
	)

	if not calc then
		return nil, nil, nil
	end

	local launchVec = calc - origin
	if launchVec.Magnitude < 1e-4 then
		return nil, nil, nil
	end

	local unitDir = launchVec.Unit
	local v0 = unitDir * speed
	local relXZ = Vector2.new(v0.X - vel.X, v0.Z - vel.Z)
	local dispXZ = Vector2.new(targetPart.Position.X - origin.X, targetPart.Position.Z - origin.Z)
	local estT = (dispXZ.Magnitude > 0.05 and relXZ.Magnitude > 1e-3)
		and (dispXZ.Magnitude / relXZ.Magnitude)
		or ((targetPart.Position - origin).Magnitude / math.max(speed, 1))

	if maxFlight and estT > maxFlight then
		return nil, nil, nil
	end

	if not isArcClear(origin, unitDir, speed, gravity, estT, ent.Character) then
		return nil, nil, nil
	end

	return calc, unitDir, estT
end

local function findBestTarget(origin, weapon, isDrawing)
	if not entitylib.isAlive then
		return nil, nil, nil
	end

	local entities = entitylib.AllPosition({
		Range = Range.Value,
		Part = 'RootPart',
		Players = Targets.Players.Enabled,
		NPCs = Targets.NPCs.Enabled,
		Origin = origin
	})

	if #entities == 0 then
		return nil, nil, nil
	end

	local localPos = entitylib.character.RootPart.Position
	local lookFlat = gameCamera.CFrame.LookVector * Vector3.new(1, 0, 1)
	local maxHalfAngle = math.rad(AngleSlider.Value) / 2

	for _, ent in entities do
		if not isEntityValid(ent) then
			continue
		end

		local delta = ent.RootPart.Position - localPos
		if delta.Magnitude < MinRange.Value then
			continue
		end

		if AngleSlider.Value < 360 then
			local flat = delta * Vector3.new(1, 0, 1)
			if flat.Magnitude > 0.001 and lookFlat.Magnitude > 0.001 then
				if math.abs(lookFlat:Angle(flat)) > maxHalfAngle then
					continue
				end
			end
		end

		local calc, unitDir = solveTarget(origin, ent, weapon, isDrawing)
		if calc and unitDir then
			return ent, calc, unitDir
		end
	end

	return nil, nil, nil
end

local function getEyeOrigin()
	if not entitylib.isAlive then
		return gameCamera.CFrame.Position
	end
	if entitylib.character.Head then
		return entitylib.character.Head.Position + Vector3.new(0, 0.1, 0)
	end
	return entitylib.character.RootPart.Position + Vector3.new(0, 1.5, 0)
end

local function faceDirection(targetPos)
	if not (FaceTarget.Enabled and entitylib.isAlive and targetPos) then
		return
	end
	local root = entitylib.character.RootPart
	local pos = root.Position
	local flatTarget = Vector3.new(targetPos.X, pos.Y, targetPos.Z)
	if (flatTarget - pos).Magnitude > 0.05 then
		root.CFrame = CFrame.lookAt(pos, flatTarget)
	end
end

local function syncServerAimPitch(unitDir)
	if not unitDir then
		return
	end
	local pitchDeg = math.clamp(math.deg(math.asin(math.clamp(unitDir.Y, -1, 1))), -80, 80)
	local char = lplr.Character
	local curPitch = char and char:GetAttribute('AimPitch')
	if type(curPitch) ~= 'number' or math.abs(pitchDeg - curPitch) > 15 then
		if (os.clock() - lastPitchSent) >= 0.25 then
			local remotes = replicatedStorage:FindFirstChild('Remotes')
			local combatAim = remotes and remotes:FindFirstChild('CombatAim')
			if combatAim and (combatAim:IsA('RemoteEvent') or combatAim:IsA('UnreliableRemoteEvent')) then
				lastPitchSent = os.clock()
				pcall(function()
					combatAim:FireServer(pitchDeg)
				end)
			end
		end
	end
end

local function isKillauraBusy()
	if not (KillauraCheck.Enabled and vape.Modules and vape.Modules.Killaura and vape.Modules.Killaura.Enabled) then
		return false
	end

	local kaRange = 14
	local kaOpt = vape.Modules.Killaura.Options and vape.Modules.Killaura.Options['Attack range']
	if kaOpt and type(kaOpt.Value) == 'number' then
		kaRange = kaOpt.Value
	end

	local near = entitylib.EntityPosition({
		Range = kaRange,
		Part = 'RootPart',
		Players = Targets.Players.Enabled,
		NPCs = Targets.NPCs.Enabled
	})
	return near ~= nil
end

local function isRecentSolvedDir(vec)
	if not lastSolvedDir or (os.clock() - lastSolvedAt) > 0.05 then
		return false
	end
	if type(vec) ~= 'table' and typeof(vec) ~= 'Vector3' then
		return false
	end
	local x, y, z = vec.x, vec.y, vec.z
	if type(x) ~= 'number' or type(y) ~= 'number' or type(z) ~= 'number' then
		return false
	end
	local v = Vector3.new(x, y, z)
	if v.Magnitude < 1e-4 then
		return false
	end
	return v.Unit:Dot(lastSolvedDir) > 0.999
end

local function aimHook(res)
	if not (ProjectileAura.Enabled and entitylib.isAlive) then
		return false
	end
	if typeof(res[1]) ~= 'Vector3' or typeof(res[2]) ~= 'Vector3' then
		return false
	end

	local id, weapon = getHeldWeapon()
	if not (id and weapon and isWeaponClassEnabled(weapon.class) and hasAmmoFor(weapon.class)) then
		return false
	end

	if weapon.class == 'spear' then
		local char = lplr.Character
		if not isThrowingSpear and (not char or char:GetAttribute('Act') ~= 'raise') then
			return false
		end
	end

	local origin = res[1]
	local ent, calc, unitDir

	if currentTarget and isEntityValid(currentTarget) then
		calc, unitDir = solveTarget(origin, currentTarget, weapon, true)
		if calc and unitDir then
			ent = currentTarget
		end
	end

	if not ent then
		ent, calc, unitDir = findBestTarget(origin, weapon, true)
	end

	if ent and unitDir then
		targetinfo.Targets[ent] = os.clock() + 1
		local mag = res[2].Magnitude
		res[2] = unitDir * (mag > 0 and mag or 1)
		lastSolvedDir = unitDir
		lastSolvedAt = os.clock()
		return true
	end

	return false
end

ProjectileAura = vape.Categories.Blatant:CreateModule({
	Name = 'ProjectileAura',
	Function = function(callback)
		if callback then
			if sg and sg.SetAimHook then
				sg.SetAimHook('ProjectileAura', 20, aimHook)
			end

			if AimLogic and AimLogic.zero and not oldZero then
				local ok, orig = pcall(hookfunction, AimLogic.zero, function(p2, p3, ...)
					if ProjectileAura.Enabled and isRecentSolvedDir(p3) then
						return p3
					end
					return oldZero(p2, p3, ...)
				end)
				if ok then
					oldZero = orig
				end
			end

			if AimLogic and AimLogic.sight and not oldSight then
				local ok, orig = pcall(hookfunction, AimLogic.sight, function(p23, ...)
					if ProjectileAura.Enabled and isRecentSolvedDir(p23) then
						return p23
					end
					return oldSight(p23, ...)
				end)
				if ok then
					oldSight = orig
				end
			end

			repeat
				local menuOpen = guiService.MenuIsOpen or (vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible)
				local char = lplr.Character
				local blockedState = not entitylib.isAlive or menuOpen or (char and (char:GetAttribute('HandsUp') == true or char:GetAttribute('Frozen') == true))

				if blockedState then
					releaseInput()
					isThrowingSpear = false
					currentTarget = nil
					task.wait(0.05)
					continue
				end

				if RequireAim.Enabled and not inputService.TouchEnabled and not inputService:IsMouseButtonPressed(0) then
					releaseInput()
					isThrowingSpear = false
					currentTarget = nil
					task.wait()
					continue
				end

				local heldId, heldWeapon = getHeldWeapon()
				local heldReady = heldId and heldWeapon and isWeaponClassEnabled(heldWeapon.class) and hasAmmoFor(heldWeapon.class)

				local activeSlot, activeId, activeWeapon
				local switchedFromSlot

				if heldReady then
					activeId, activeWeapon = heldId, heldWeapon
				elseif AutoSwitch.Enabled and not isKillauraBusy() then
					local slot, id, weapon = findBestProjectileSlot()
					if slot and id and weapon then
						activeSlot, activeId, activeWeapon = slot, id, weapon
					end
				end

				if not activeId or not activeWeapon then
					releaseInput()
					isThrowingSpear = false
					currentTarget = nil
					task.wait(0.05)
					continue
				end

				if (fireDelays[activeId] or 0) > os.clock() then
					task.wait(0.03)
					continue
				end

				local eyeOrigin = getEyeOrigin()
				local ent, calc, unitDir = findBestTarget(eyeOrigin, activeWeapon, false)

				if not ent then
					currentTarget = nil
					task.wait(0.05)
					continue
				end

				if activeSlot and (not sg.Inventory or sg.Inventory.selected ~= activeSlot) then
					local prev = sg.Inventory and sg.Inventory.selected or 0
					if not switchHotbarSlot(activeSlot, activeId, activeWeapon.equipS) then
						task.wait(0.05)
						continue
					end
					if prev >= 1 and prev ~= activeSlot then
						switchedFromSlot = prev
					end

					eyeOrigin = getEyeOrigin()
					ent, calc, unitDir = findBestTarget(eyeOrigin, activeWeapon, false)
					if not ent then
						if SwitchBack.Enabled and switchedFromSlot then
							switchHotbarSlot(switchedFromSlot)
						end
						task.wait(0.05)
						continue
					end
				end

				currentTarget = ent
				targetinfo.Targets[ent] = os.clock() + 1

				local manualHold = RequireAim.Enabled and not inputService.TouchEnabled

				if activeWeapon.class == 'bow' and activeWeapon.bow then
					local bow = activeWeapon.bow
					local targetDraw = math.clamp(BowCharge.Value / 100, bow.minDraw or 0.25, 1)
					local holdTime = bow.drawS * targetDraw + 0.02

					if manualHold then
						faceDirection(calc)
						syncServerAimPitch(unitDir)
						task.wait()
					else
						if pressInput('primary') then
							local startAt = os.clock()
							while ProjectileAura.Enabled and entitylib.isAlive and (os.clock() - startAt) < holdTime do
								if guiService.MenuIsOpen or (vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible) then
									break
								end

								local liveId = getHeldWeapon()
								if liveId ~= activeId then
									break
								end

								local liveOrigin = getEyeOrigin()
								local liveEnt, liveCalc, liveDir = findBestTarget(liveOrigin, activeWeapon, true)
								if liveEnt then
									currentTarget = liveEnt
									calc = liveCalc
									unitDir = liveDir
									targetinfo.Targets[liveEnt] = os.clock() + 1
									faceDirection(liveCalc)
									syncServerAimPitch(liveDir)
								end

								task.wait()
							end

							if ProjectileAura.Enabled and entitylib.isAlive then
								faceDirection(calc)
								syncServerAimPitch(unitDir)
							end
							releaseInput()
							task.wait(0.03)
							fireDelays[activeId] = os.clock() + (bow.nockS or 0.35) + 0.05
						end
					end
				elseif activeWeapon.class == 'blowgun' and activeWeapon.blowgun then
					faceDirection(calc)
					syncServerAimPitch(unitDir)
					if pressInput('primary') then
						task.wait(0.02)
						releaseInput()
						fireDelays[activeId] = os.clock() + (activeWeapon.blowgun.interval or 0.4) + 0.04
					end
				elseif activeWeapon.class == 'throw' and activeWeapon.throw then
					local holdTime = math.max(0.04, (activeWeapon.throw.raiseS or 0.12) + 0.02)
					faceDirection(calc)
					syncServerAimPitch(unitDir)
					if pressInput('primary') then
						local startAt = os.clock()
						while ProjectileAura.Enabled and entitylib.isAlive and (os.clock() - startAt) < holdTime do
							local liveOrigin = getEyeOrigin()
							local liveEnt, liveCalc, liveDir = findBestTarget(liveOrigin, activeWeapon, false)
							if liveEnt then
								currentTarget = liveEnt
								calc = liveCalc
								unitDir = liveDir
								faceDirection(liveCalc)
								syncServerAimPitch(liveDir)
							end
							task.wait()
						end
						if ProjectileAura.Enabled and entitylib.isAlive then
							faceDirection(calc)
							syncServerAimPitch(unitDir)
						end
						releaseInput()
						task.wait(0.02)
						fireDelays[activeId] = os.clock() + (activeWeapon.throw.interval or 0.6) + 0.04
					end
				elseif activeWeapon.class == 'spear' and activeWeapon.thrown then
					local holdTime = (activeWeapon.thrown.raiseS or 0.35) + 0.03
					isThrowingSpear = true
					faceDirection(calc)
					syncServerAimPitch(unitDir)
					if pressInput('secondary') then
						local startAt = os.clock()
						while ProjectileAura.Enabled and entitylib.isAlive and (os.clock() - startAt) < holdTime do
							if guiService.MenuIsOpen or (vape.gui and vape.gui.ScaledGui and vape.gui.ScaledGui.ClickGui.Visible) then
								break
							end
							local liveOrigin = getEyeOrigin()
							local liveEnt, liveCalc, liveDir = findBestTarget(liveOrigin, activeWeapon, false)
							if liveEnt then
								currentTarget = liveEnt
								calc = liveCalc
								unitDir = liveDir
								faceDirection(liveCalc)
								syncServerAimPitch(liveDir)
							end
							task.wait()
						end
						if ProjectileAura.Enabled and entitylib.isAlive then
							faceDirection(calc)
							syncServerAimPitch(unitDir)
						end
						releaseInput()
						task.wait(0.03)
						fireDelays[activeId] = os.clock() + 0.5
					end
					isThrowingSpear = false
				end

				if SwitchBack.Enabled and switchedFromSlot and ProjectileAura.Enabled and entitylib.isAlive then
					task.wait(0.06)
					switchHotbarSlot(switchedFromSlot)
				end

				task.wait()
			until not ProjectileAura.Enabled
		else
			releaseInput()
			isThrowingSpear = false
			currentTarget = nil
			lastSolvedDir = nil
			lastSolvedAt = 0

			if sg and sg.SetAimHook then
				sg.SetAimHook('ProjectileAura', 20, nil)
			end

			if oldZero and AimLogic and AimLogic.zero then
				pcall(function()
					if restorefunction then
						restorefunction(AimLogic.zero)
					else
						hookfunction(AimLogic.zero, oldZero)
					end
				end)
				oldZero = nil
			end

			if oldSight and AimLogic and AimLogic.sight then
				pcall(function()
					if restorefunction then
						restorefunction(AimLogic.sight)
					else
						hookfunction(AimLogic.sight, oldSight)
					end
				end)
				oldSight = nil
			end
		end
	end,
	Tooltip = 'Automatically aims and fires projectiles at nearby enemies.'
})
Targets = ProjectileAura:CreateTargets({
	Players = true,
	NPCs = true,
	Walls = true
})
TargetPart = ProjectileAura:CreateDropdown({
	Name = 'Part',
	List = {'RootPart', 'Head'}
})
Range = ProjectileAura:CreateSlider({
	Name = 'Range',
	Min = 10,
	Max = 250,
	Default = 120,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
MinRange = ProjectileAura:CreateSlider({
	Name = 'Min range',
	Min = 0,
	Max = 30,
	Default = 0,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
AngleSlider = ProjectileAura:CreateSlider({
	Name = 'Max angle',
	Min = 1,
	Max = 360,
	Default = 360
})
BowCharge = ProjectileAura:CreateSlider({
	Name = 'Bow charge',
	Min = 25,
	Max = 100,
	Default = 100,
	Suffix = '%'
})
Bows = ProjectileAura:CreateToggle({
	Name = 'Bows',
	Default = true
})
Blowgun = ProjectileAura:CreateToggle({
	Name = 'Blowgun',
	Default = true
})
Snowballs = ProjectileAura:CreateToggle({
	Name = 'Snowballs',
	Default = true
})
Spears = ProjectileAura:CreateToggle({
	Name = 'Spears',
	Default = false
})
AutoSwitch = ProjectileAura:CreateToggle({
	Name = 'Auto switch',
	Default = true,
	Function = function(callback)
		if SwitchBack then
			SwitchBack.Object.Visible = callback
		end
		if KillauraCheck then
			KillauraCheck.Object.Visible = callback
		end
	end
})
SwitchBack = ProjectileAura:CreateToggle({
	Name = 'Switch back',
	Default = false,
	Darker = true,
	Visible = true
})
KillauraCheck = ProjectileAura:CreateToggle({
	Name = 'Pause in Killaura',
	Default = true,
	Darker = true,
	Visible = true
})
FaceTarget = ProjectileAura:CreateToggle({
	Name = 'Face target',
	Default = true
})
RequireAim = ProjectileAura:CreateToggle({
	Name = 'Require mouse down',
	Default = false
})
