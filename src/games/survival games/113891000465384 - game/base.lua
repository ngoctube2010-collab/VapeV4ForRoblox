local run = function(func)
	func()
end
local cloneref = cloneref or function(obj)
	return obj
end

local vapeEvents = setmetatable({}, {
	__index = function(self, index)
		self[index] = Instance.new('BindableEvent')
		return self[index]
	end
})

local playersService = cloneref(game:GetService('Players'))
local inputService = cloneref(game:GetService('UserInputService'))
local replicatedStorage = cloneref(game:GetService('ReplicatedStorage'))
local replicatedFirst = cloneref(game:GetService('ReplicatedFirst'))
local collectionService = cloneref(game:GetService('CollectionService'))
local textChatService = cloneref(game:GetService('TextChatService'))
local runService = cloneref(game:GetService('RunService'))
local guiService = cloneref(game:GetService('GuiService'))
local coreGui = cloneref(game:GetService('CoreGui'))
local contextActionService = cloneref(game:GetService('ContextActionService'))

local gameCamera = workspace.CurrentCamera
local lplr = playersService.LocalPlayer
local vape = shared.vape
local entitylib = vape.Libraries.entity
local whitelist = vape.Libraries.whitelist
local prediction = vape.Libraries.prediction
local targetinfo = vape.Libraries.targetinfo
local sessioninfo = vape.Libraries.sessioninfo
local getfontbounds = vape.Libraries.getfontbounds

local sg = {}
local VelocityTracker = {Entries = setmetatable({}, {__mode = 'k'})}
local clickQueue = {}
local clickThread = nil

local function canClickButton(target)
	if (not target.Visible) and (not guiService.MenuIsOpen) then
		return false
	end

	local pos = target.AbsolutePosition + target.AbsoluteSize / 2
	if gethui and gethui():IsA('BasePlayerGui') then
		for _, obj in gethui():GetGuiObjectsAtPosition(pos.X, pos.Y) do
			if obj:IsA('GuiButton') then
				return obj == target
			end
		end
	end

	for _, obj in coreGui:GetGuiObjectsAtPosition(pos.X, pos.Y) do
		if obj:IsA('GuiButton') then
			return obj == target
		end
	end

	for _, obj in lplr.PlayerGui:GetGuiObjectsAtPosition(pos.X, pos.Y) do
		if obj:IsA('GuiButton') then
			return obj == target
		end
	end

	return false
end

local function clickButton(obj)
	if not (obj and obj:IsA('TextButton')) then
		return
	end

	if not table.find(clickQueue, obj) then
		table.insert(clickQueue, obj)

		if not clickThread then
			task.spawn(function()
				clickThread = coroutine.running()

				repeat
					local i, button = next(clickQueue)
					if i then
						table.remove(clickQueue, i)

						if canClickButton(button) then
							local cPos = (button.AbsolutePosition + button.AbsoluteSize / 2) + guiService:GetGuiInset()

							if inputService.TouchEnabled then
								vim:SendTouchEvent(0, 0, cPos.X, cPos.Y)
								vim:SendTouchEvent(0, 2, cPos.X, cPos.Y)
							else
								vim:SendMouseButtonEvent(cPos.X, cPos.Y, 0, true, gui, 0)
								vim:SendMouseButtonEvent(cPos.X, cPos.Y, 0, false, gui, 0)
							end

							task.wait(0.016)
						end
					else
						clickThread = nil
						break
					end
				until false
			end)
		end
	end
end

local function getCaller()
	for i = 1, 7 do
		if debug.validlevel(i) and not isexecutorclosure(debug.info(i, 'f')) then
			return debug.info(i, 'ns')
		end
	end
end

local function hideStack()
	if setstackhidden then
		local ffunctions = {debug.info(1, 'f'), debug.info(2, 'f'), debug.info(3, 'f'), debug.info(4, 'f'), debug.info(5, 'f')}
		for _, func in ffunctions do
			if isexecutorclosure(func) then
				setstackhidden(func, true)
			end
		end

		table.clear(ffunctions)
	end
end

local function isFriend(plr, recolor)
	if vape.Categories.Friends.Options['Use friends'].Enabled then
		local friend = table.find(vape.Categories.Friends.ListEnabled, plr.Name) and true
		if recolor then
			friend = friend and vape.Categories.Friends.Options['Recolor visuals'].Enabled
		end
		return friend
	end
	return nil
end

local function isTarget(plr)
	return table.find(vape.Categories.Targets.ListEnabled, plr.Name) and true
end

local function notif(...)
	return vape:CreateNotification(...)
end

local function removeTags(str)
	str = str:gsub('<br%s*/>', '\n')
	return (str:gsub('<[^<>]->', ''))
end

local function safeget(...)
	local args = {...}
	local obj = table.remove(args, 1)

	for index, dir in args do
		obj = rawget(obj, dir)

		if not obj then
			return nil
		end
	end

	return obj
end

local function getTableSize(tab)
	local ind = 0
	for _ in tab do ind += 1 end
	return ind
end

local TargetStrafeVector
local function calculateMoveVector(vec)
	local c, s
	local _, _, _, R00, R01, R02, _, _, R12, _, _, R22 = gameCamera.CFrame:GetComponents()
	if R12 < 1 and R12 > -1 then
		c = R22
		s = R02
	else
		c = R00
		s = -R01 * math.sign(R12)
	end
	vec = Vector3.new((c * vec.X + s * vec.Z), 0, (c * vec.Z - s * vec.X)) / math.sqrt(c * c + s * s)
	return vec.Unit == vec.Unit and vec.Unit or Vector3.zero
end

local SpeedMethods
local SpeedMethodList = {'Velocity'}
SpeedMethods = {
	Velocity = function(options, moveDirection)
		local root = entitylib.character.RootPart
		root.AssemblyLinearVelocity = (moveDirection * options.Value.Value) + Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
	end,
	Impulse = function(options, moveDirection)
		local root = entitylib.character.RootPart
		local diff = ((moveDirection * options.Value.Value) - root.AssemblyLinearVelocity) * Vector3.new(1, 0, 1)
		if diff.Magnitude > (moveDirection == Vector3.zero and 10 or 2) then
			root:ApplyImpulse(diff * root.AssemblyMass)
		end
	end,
	CFrame = function(options, moveDirection, dt)
		local root = entitylib.character.RootPart
		local dest = (moveDirection * math.max(options.Value.Value - entitylib.character.Humanoid.WalkSpeed, 0) * dt)
		if options.WallCheck.Enabled then
			options.rayCheck.FilterDescendantsInstances = {lplr.Character, gameCamera}
			options.rayCheck.CollisionGroup = root.CollisionGroup
			local ray = workspace:Raycast(root.Position, dest, options.rayCheck)
			if ray then
				dest = ((ray.Position + ray.Normal) - root.Position)
			end
		end
		root.CFrame += dest
	end,
	TP = function(options, moveDirection)
		if options.TPTiming < os.clock() then
			options.TPTiming = os.clock() + options.TPFrequency.Value
			SpeedMethods.CFrame(options, moveDirection, 1)
		end
	end,
	WalkSpeed = function(options)
		if not options.WalkSpeed then options.WalkSpeed = entitylib.character.Humanoid.WalkSpeed end
		entitylib.character.Humanoid.WalkSpeed = options.Value.Value
	end,
	Pulse = function(options, moveDirection)
		local root = entitylib.character.RootPart
		local dt = math.max(options.Value.Value - entitylib.character.Humanoid.WalkSpeed, 0)
		dt = dt * (1 - math.min((os.clock() % (options.PulseLength.Value + options.PulseDelay.Value)) / options.PulseLength.Value, 1))
		root.AssemblyLinearVelocity = (moveDirection * (entitylib.character.Humanoid.WalkSpeed + dt)) + Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
	end
}

for name in SpeedMethods do
	if not table.find(SpeedMethodList, name) then
		table.insert(SpeedMethodList, name)
	end
end

local frictionTable, oldfrict = {}, {}
local function updateVelocity()
	if getTableSize(frictionTable) > 0 then
		if entitylib.isAlive then
			for _, part in entitylib.character.Character:GetChildren() do
				if part:IsA('BasePart') and part.Name ~= 'HumanoidRootPart' and not oldfrict[part] then
					oldfrict[part] = part.CustomPhysicalProperties or 'none'
					part.CustomPhysicalProperties = PhysicalProperties.new(0.0001, 0.2, 0.5, 1, 1)
				end
			end
		end
	else
		for part, data in oldfrict do
			part.CustomPhysicalProperties = data ~= 'none' and data or nil
		end

		table.clear(oldfrict)
	end
end

local function argCheck(expected, ...)
	if select('#', ...) > #expected then
		return false
	end

	for index, value in {...} do
		if not table.find(expected[index], typeof(value)) then
			return false
		end
	end

	return true
end

run(function()
	local function waitForChildOfType(obj, name, timeout, prop, namecheck)
		local expireTime = os.clock() + timeout

		repeat
			local result = prop and obj[name] or obj:FindFirstChildWhichIsA(name)
			if result and namecheck then
				if result.Name ~= namecheck then
					result = nil
				end
			end

			if result then
				return cloneref(result)
			end

			task.wait()
		until expireTime < os.clock()
	end

	entitylib.getUpdateConnections = function(entity)
		local hum = entity.Humanoid
		return {
			hum:GetPropertyChangedSignal('Health'),
			hum:GetPropertyChangedSignal('MaxHealth'),
			entity.Character:GetAttributeChangedSignal('Armor'),
			{
				Connect = function()
					entity.Friend = entity.Player and isFriend(entity.Player) or nil
					entity.Target = entity.Player and isTarget(entity.Player) or nil
					return {
						Disconnect = function() end
					}
				end
			}
		}
	end

	entitylib.targetCheck = function(entity)
		if entity.NPC then return true end
		if isFriend(entity.Player) then return false end
		if not select(2, whitelist:get(entity.Player)) then return false end
		return true
	end

	entitylib.isVulnerable = function(entity)
		return entity.Health > 0 and not entity.Character.FindFirstChildWhichIsA(entity.Character, 'ForceField')
	end

	entitylib.addEntity = function(char, plr, teamfunc, spawntime)
		if not char then
			return
		end

		entitylib.EntityThreads[char] = task.spawn(function()
			local hum = waitForChildOfType(char, 'Humanoid', 10)
			local humrootpart = hum and waitForChildOfType(hum, 'RootPart', workspace.StreamingEnabled and math.huge or 10, true, 'HumanoidRootPart')
			local head = cloneref(char:WaitForChild('Head', 10) or humrootpart or workspace)

			if hum and humrootpart then
				local entity = {
					Connections = {},
					Character = char,
					Health = hum.Health + (char:GetAttribute('Armor') or 0),
					Head = head,
					Humanoid = hum,
					HumanoidRootPart = humrootpart,
					HipHeight = hum.HipHeight + (humrootpart.Size.Y / 2) + (hum.RigType == Enum.HumanoidRigType.R6 and 2 or 0),
					MaxHealth = hum.MaxHealth,
					NPC = plr == nil,
					Player = plr,
					RootPart = humrootpart,
					SpawnTime = spawntime or 0,
					TeamCheck = teamfunc
				}

				if plr == lplr then
					entitylib.character = entity
					entitylib.isAlive = true
					entitylib.Events.LocalAdded:Fire(entity)
				else
					entity.Targetable = entitylib.targetCheck(entity)

					for _, connection in entitylib.getUpdateConnections(entity) do
						table.insert(entity.Connections, connection:Connect(function()
							entity.Health = hum.Health + (char:GetAttribute('Armor') or 0)
							entity.MaxHealth = hum.MaxHealth
							entitylib.Events.EntityUpdated:Fire(entity)
						end))
					end

					table.insert(entitylib.List, entity)
					entitylib.Events.EntityAdded:Fire(entity)
				end
			end

			entitylib.EntityThreads[char] = nil
		end)
	end

	local oldstart = entitylib.start
	local function customEntity(entity)
		local plr = playersService:GetPlayerByUserId(entity:GetAttribute('UserId'))
		if plr == nil then
			entitylib.addEntity(entity, plr)
		end
	end

	entitylib.start = function()
		oldstart()
		if entitylib.Running then
			for _, entity in collectionService:GetTagged('Contestant') do
				customEntity(entity)
			end

			table.insert(entitylib.Connections, collectionService:GetInstanceAddedSignal('Contestant'):Connect(customEntity))
			table.insert(entitylib.Connections, collectionService:GetInstanceRemovedSignal('Contestant'):Connect(function(entity)
				local plr = playersService:GetPlayerByUserId(entity:GetAttribute('UserId'))
				if plr == nil then
					entitylib.removeEntity(entity)
				end
			end))
		end
	end
end)
entitylib.start()

run(function()
	if not replicatedFirst:GetAttribute('BootDone') then
		repeat
			task.wait()
		until replicatedFirst:GetAttribute('BootDone') or vape.Loaded == nil

		if vape.Loaded == nil then
			return
		end
	end

	local _, vim = pcall(function()
		return cloneref(game:GetService('VirtualInputManager'))
	end)

	local HudLayout, TouchKeys, UiScale
	pcall(function()
		HudLayout = require(replicatedStorage.Shared.Logic.HudLayout)
		TouchKeys = require(replicatedStorage.Client.TouchKeys)
		UiScale = require(replicatedStorage.Client.UI.Scale)
	end)

	sg = setmetatable({
		Hand = require(lplr.PlayerScripts.Client.Combat.Hand),
		Sprint = require(lplr.PlayerScripts.Client.Combat.Sprint),
		Slide = require(lplr.PlayerScripts.Client.Combat.Slide),
		Feedback = require(lplr.PlayerScripts.Client.Combat.Feedback),
		Flight = require(lplr.PlayerScripts.Client.Combat.Flight),
		Input = require(lplr.PlayerScripts.Client.Combat.Input),
		Playback = require(lplr.PlayerScripts.Client.Chest.Playback),
		Again = require(lplr.PlayerScripts.Client.Match.Again),
		DeathScreen = require(lplr.PlayerScripts.Client.Match.DeathScreen),
		Reveal = require(replicatedStorage.Shared.Logic.Reveal),
		Projectile = require(replicatedStorage.Shared.Logic.Projectile),
		Strike = require(replicatedStorage.Shared.Logic.Strike),
		CameraController = require(lplr.PlayerScripts.Client.Controllers.CameraController),
		VelocityTracker = VelocityTracker,
		Weapons = select(2, pcall(function()
			return require(replicatedStorage.Shared.Config.Weapons)
		end)),
		Items = select(2, pcall(function()
			return require(replicatedStorage.Shared.Config.Items)
		end)),
		AimLogic = select(2, pcall(function()
			return require(replicatedStorage.Shared.Logic.Aim)
		end))
	}, {
		__index = function(self, index)
			local controller = lplr.PlayerScripts.Client.Controllers:FindFirstChild(index)
			if controller then
				rawset(self, index, require(controller))
				return rawget(self, index)
			end
		end
	})

	if type(sg.Weapons) ~= 'table' then sg.Weapons = nil end
	if type(sg.Items) ~= 'table' then sg.Items = nil end
	if type(sg.AimLogic) ~= 'table' then sg.AimLogic = nil end

	local touchCache = {}
	local activeTouch = {}
	local sendTouchWorks = nil
	local workingTouchId = 1

	local function getUiScale()
		if UiScale and UiScale.get then
			local ok, scale = pcall(UiScale.get)
			if ok and type(scale) == 'number' and scale > 0 then
				return scale
			end
		end
		return 1
	end

	local function getLayoutRect(field, slotIndex)
		if not (HudLayout and TouchKeys) then
			return nil, 1
		end

		local ok, layout = pcall(function()
			return HudLayout.compute(TouchKeys.screen())
		end)
		if (not ok or type(layout) ~= 'table' or layout.attack == nil) and inputService.TouchEnabled then
			local ok2, layout2 = pcall(function()
				return HudLayout.compute(TouchKeys.screen({touch = true}))
			end)
			if ok2 and type(layout2) == 'table' then
				ok, layout = true, layout2
			end
		end

		if not (ok and type(layout) == 'table') then
			return nil, 1
		end

		local value = layout[field]
		if slotIndex ~= nil then
			value = type(value) == 'table' and value[slotIndex] or nil
		end

		return value, getUiScale()
	end

	local function isEffectivelyVisible(obj)
		if not (obj and obj:IsA('GuiObject') and obj:IsDescendantOf(lplr.PlayerGui)) then
			return false
		end
		if not obj.Visible or obj.AbsoluteSize.X < 16 or obj.AbsoluteSize.Y < 16 then
			return false
		end

		local cur = obj.Parent
		while cur and cur ~= lplr.PlayerGui do
			if cur:IsA('ScreenGui') then
				if not cur.Enabled then
					return false
				end
				break
			elseif cur:IsA('GuiObject') and not cur.Visible then
				return false
			end
			cur = cur.Parent
		end

		return true
	end

	local function getScreenCenter(guiObj)
		local sgGui = guiObj:FindFirstAncestorOfClass('ScreenGui')
		local inset = (sgGui and sgGui.IgnoreGuiInset) and Vector2.zero or guiService:GetGuiInset()
		return guiObj.AbsolutePosition + guiObj.AbsoluteSize / 2 + inset
	end

	local function isLayoutMatch(obj, rx, ry, rw, rh, cx, cy)
		local size = obj.AbsoluteSize
		local center = obj.AbsolutePosition + size / 2
		local pad = 16
		local inside = center.X >= (rx - pad) and center.X <= (rx + rw + pad)
			and center.Y >= (ry - pad) and center.Y <= (ry + rh + pad)
		if not inside then
			return false, math.huge
		end

		local dist = (Vector2.new(cx, cy) - center).Magnitude
		if dist > math.max(rw, rh) * 0.75 then
			return false, math.huge
		end

		local penalty = obj:IsA('GuiButton') and 0 or 500
		return true, dist + penalty + math.abs(size.X - rw) * 0.15
	end

	local function matchesButtonFallback(obj, kind)
		if not obj:IsA('GuiButton') then
			return false
		end

		local name = obj.Name:lower()
		local full = obj:GetFullName():lower()

		if kind == 'throw' then
			if name:find('throw') or name:find('spear') or full:find('throw') then
				return true
			end
			for _, child in obj:GetChildren() do
				if child:IsA('TextLabel') then
					local txt = child.Text:lower()
					if txt == 'throw' or txt == 'spear' then
						return true
					end
				end
			end
		elseif kind == 'attack' then
			if name == 'attack' or name == 'primary' or full:find('attack') or full:find('swing') or full:find('melee') or full:find('slash') then
				return true
			end
			for _, child in obj:GetChildren() do
				if child:IsA('TextLabel') then
					local txt = child.Text:lower()
					if txt == 'attack' or txt == 'swing' or txt == 'hit' then
						return true
					end
				end
			end
		end

		return false
	end

	local function findHudControl(kind, slotIndex)
		local cacheKey = slotIndex and (kind .. '_' .. tostring(slotIndex)) or kind
		local cached = touchCache[cacheKey]
		if cached and isEffectivelyVisible(cached) then
			return cached, getScreenCenter(cached)
		end
		touchCache[cacheKey] = nil

		local layoutField = kind == 'throw' and 'throw' or (kind == 'slot' and 'slots' or 'attack')
		local rect, scale = getLayoutRect(layoutField, slotIndex)
		local bestCtrl, bestScore = nil, math.huge

		if type(rect) == 'table' and rect.x and rect.y and rect.w and rect.h then
			local rx, ry, rw, rh = rect.x * scale, rect.y * scale, rect.w * scale, rect.h * scale
			local cx, cy = rx + rw / 2, ry + rh / 2

			for _, obj in lplr.PlayerGui:GetDescendants() do
				if isEffectivelyVisible(obj) and (obj:IsA('GuiButton') or obj.Active) then
					local ok, score = isLayoutMatch(obj, rx, ry, rw, rh, cx, cy)
					if ok and score < bestScore then
						bestCtrl, bestScore = obj, score
					end
				end
			end

			if bestCtrl then
				touchCache[cacheKey] = bestCtrl
				return bestCtrl, getScreenCenter(bestCtrl)
			end
		end

		if kind == 'attack' or kind == 'throw' then
			for _, obj in lplr.PlayerGui:GetDescendants() do
				if isEffectivelyVisible(obj) and matchesButtonFallback(obj, kind) then
					touchCache[cacheKey] = obj
					return obj, getScreenCenter(obj)
				end
			end
		end

		if type(rect) == 'table' and rect.x and rect.y and rect.w and rect.h then
			return nil, Vector2.new((rect.x + rect.w / 2) * scale, (rect.y + rect.h / 2) * scale)
		end

		return nil, nil
	end

	local function fireSignalList(signal, ...)
		if not getconnections then
			return false
		end
		local ok, conns = pcall(getconnections, signal)
		if not ok or type(conns) ~= 'table' then
			return false
		end
		local fired = false
		for _, conn in conns do
			if conn.Enabled ~= false and conn.Function then
				fired = true
				task.spawn(pcall, conn.Function, ...)
			end
		end
		return fired
	end

	local function triggerGuiControl(ctrl, pos, isDown, fakeInput)
		if not ctrl then
			return false
		end

		if isDown then
			local ok = fireSignalList(ctrl.InputBegan, fakeInput)
			if ctrl:IsA('GuiButton') and firesignal then
				pcall(firesignal, ctrl.MouseButton1Down)
				ok = true
			end
			return ok
		else
			fakeInput.UserInputState = Enum.UserInputState.End
			local ok = fireSignalList(ctrl.InputEnded, fakeInput)
			if ctrl:IsA('GuiButton') and firesignal then
				pcall(firesignal, ctrl.MouseButton1Up)
				pcall(firesignal, ctrl.Activated)
				ok = true
			end
			return ok
		end
	end

	local touchInsetAdjust = Vector2.zero

	local function probeSendTouch(touchId, pos, ctrl)
		local sawUis, sawCtrl = false, false
		local c1 = inputService.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch then
				sawUis = true
			end
		end)
		local c2 = ctrl and ctrl.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.Touch then
				sawCtrl = true
			end
		end)
		local ok = pcall(function()
			vim:SendTouchEvent(touchId, 0, pos.X, pos.Y)
		end)
		task.wait(0.025)
		c1:Disconnect()
		if c2 then
			c2:Disconnect()
		end
		if not ok then
			return false, false
		end
		return sawUis, sawCtrl
	end

	local Touch = {}

	Touch.GetLayoutRect = getLayoutRect
	Touch.FindControl = findHudControl

	Touch.Release = function(holdKey)
		local state = activeTouch[holdKey]
		if not state then
			return
		end
		activeTouch[holdKey] = nil

		if state.mode == 'vim' and vim then
			pcall(function()
				vim:SendTouchEvent(state.touchId, 2, state.pos.X, state.pos.Y)
			end)
		elseif state.mode == 'signal' then
			triggerGuiControl(state.ctrl, state.pos, false, state.fakeInput)
		end
	end

	Touch.Press = function(holdKey, kind, slotIndex)
		Touch.Release(holdKey)

		local ctrl, pos = findHudControl(kind, slotIndex)
		if not pos then
			return false
		end

		if vim and sendTouchWorks ~= false then
			if sendTouchWorks == nil then
				local candidates = {workingTouchId, 0}
				for _, tid in candidates do
					local tryPos = pos + touchInsetAdjust
					local sawUis, sawCtrl = probeSendTouch(tid, tryPos, ctrl)
					if sawUis and (not ctrl or sawCtrl) then
						workingTouchId = tid
						sendTouchWorks = true
						activeTouch[holdKey] = {mode = 'vim', touchId = tid, pos = tryPos}
						return true
					end
					pcall(function()
						vim:SendTouchEvent(tid, 2, tryPos.X, tryPos.Y)
					end)

					if sawUis and ctrl and not sawCtrl then
						local inset = guiService:GetGuiInset()
						if inset.Magnitude > 0 then
							for _, offset in {-inset, inset} do
								local adjPos = pos + offset
								local u2, k2 = probeSendTouch(tid, adjPos, ctrl)
								if u2 and k2 then
									touchInsetAdjust = offset
									workingTouchId = tid
									sendTouchWorks = true
									activeTouch[holdKey] = {mode = 'vim', touchId = tid, pos = adjPos}
									return true
								end
								pcall(function()
									vim:SendTouchEvent(tid, 2, adjPos.X, adjPos.Y)
								end)
							end
						end
					end
				end
				sendTouchWorks = false
			else
				local tryPos = pos + touchInsetAdjust
				local ok = pcall(function()
					vim:SendTouchEvent(workingTouchId, 0, tryPos.X, tryPos.Y)
				end)
				if ok then
					activeTouch[holdKey] = {mode = 'vim', touchId = workingTouchId, pos = tryPos}
					return true
				end
			end
		end

		if ctrl then
			local fakeInput = {
				UserInputType = Enum.UserInputType.Touch,
				UserInputState = Enum.UserInputState.Begin,
				KeyCode = Enum.KeyCode.Unknown,
				Position = Vector3.new(pos.X, pos.Y, 0),
				Delta = Vector3.zero
			}
			if triggerGuiControl(ctrl, pos, true, fakeInput) then
				activeTouch[holdKey] = {mode = 'signal', ctrl = ctrl, pos = pos, fakeInput = fakeInput}
				return true
			end
		end

		return false
	end

	Touch.Tap = function(holdKey, kind, slotIndex, holdS)
		if not Touch.Press(holdKey, kind, slotIndex) then
			return false
		end
		task.wait(holdS or 0.035)
		Touch.Release(holdKey)
		return true
	end

	sg.Touch = Touch

	local aimHooks = {}
	local oldAimHook

	local function syncAimHook()
		if not (sg and sg.CameraController and sg.CameraController.aim) then
			return
		end

		if next(aimHooks) ~= nil then
			if not oldAimHook then
				oldAimHook = hookfunction(sg.CameraController.aim, function(...)
					local res = table.pack(oldAimHook(...))
					local ordered = {}
					for _, entry in aimHooks do
						table.insert(ordered, entry)
					end
					table.sort(ordered, function(a, b)
						return a.priority > b.priority
					end)
					for _, entry in ordered do
						if entry.fn(res, ...) then
							break
						end
					end
					return unpack(res, 1, res.n)
				end)
			end
		elseif oldAimHook then
			if restorefunction then
				restorefunction(sg.CameraController.aim)
			else
				hookfunction(sg.CameraController.aim, oldAimHook)
			end
			oldAimHook = nil
		end
	end

	sg.SetAimHook = function(key, priority, fn)
		if fn then
			aimHooks[key] = {
				priority = priority or 0,
				fn = fn
			}
		else
			aimHooks[key] = nil
		end
		syncAimHook()
	end

	local function bindInventorySnapshot(remotes)
		local snap = remotes and remotes:FindFirstChild('InventorySnapshot')
		if snap and snap:IsA('RemoteEvent') then
			vape:Clean(snap.OnClientEvent:Connect(function(state)
				if type(state) == 'table' then
					sg.Inventory = state
				end
			end))
		end
	end

	local remotesFolder = replicatedStorage:FindFirstChild('Remotes')
	if remotesFolder then
		bindInventorySnapshot(remotesFolder)
	else
		local conn
		conn = replicatedStorage.ChildAdded:Connect(function(child)
			if child.Name == 'Remotes' then
				conn:Disconnect()
				bindInventorySnapshot(child)
			end
		end)
		vape:Clean(conn)
	end

	if not sg.Inventory and getgc then
		pcall(function()
			for _, obj in getgc(true) do
				if type(obj) == 'table'
					and type(rawget(obj, 'hotbar')) == 'table'
					and type(rawget(obj, 'ammo')) == 'table'
					and type(rawget(obj, 'selected')) == 'number'
				then
					sg.Inventory = obj
					break
				end
			end
		end)
	end

	local kills = sessioninfo:AddItem('Kills')
	local deaths = sessioninfo:AddItem('Deaths')
	local games = sessioninfo:AddItem('Games')
	local wins = sessioninfo:AddItem('Wins')
	local robux = sessioninfo:AddItem('Robux Donated')

	vape:Clean(task.delay(1, function()
		games:Increment()
	end))

	vape:Clean(replicatedStorage.Remotes.MatchKill.OnClientEvent:Connect(function(data)
		kills:Increment()
	end))

	vape:Clean(replicatedStorage.Remotes.MatchResult.OnClientEvent:Connect(function(data)
		if data.won then
			wins:Increment()
			vapeEvents.MatchEnded:Fire(true)
		else
			deaths:Increment()
		end
	end))

	vape:Clean(replicatedStorage.Remotes.RevengeStrike.OnClientEvent:Connect(function(data)
		robux:Increment(9)

		if data.killer == lplr.UserId then
			vapeEvents.Lightning:Fire(playersService:GetPlayerByUserId(data.by))
		end
	end))

	vape:Clean(entitylib.Events.LocalAdded:Connect(updateVelocity))

	vape:Clean(task.spawn(function()
		repeat
			for _, entity in entitylib.List do
				if not VelocityTracker.Entries[entity.RootPart] then
					VelocityTracker.Entries[entity.RootPart] = {}
				end

				local entry = VelocityTracker.Entries[entity.RootPart]
				repeat
					local _, obj = next(entry)
					if obj and (os.clock() - obj[2]) > 0.5 then
						table.remove(entry, 1)
					else
						break
					end
				until false

				table.insert(entry, {entity.RootPart.AssemblyLinearVelocity, os.clock()})
			end

			task.wait()
		until false
	end))

	vape:Clean(function()
		for holdKey in table.clone(activeTouch) do
			Touch.Release(holdKey)
		end
		table.clear(touchCache)
		table.clear(aimHooks)
		syncAimHook()
		table.clear(clickQueue)

		if clickThread then
			task.cancel(clickThread)
			clickThread = nil
		end
	end)
end)

run(function()
	function VelocityTracker:Get(root, diff)
		local entry = self.Entries[root]

		if entry and diff then
			local final, count = Vector3.zero, 0
			local ctime = os.clock()

			for _, velo in entry do
				if (ctime - velo[2]) <= diff then
					final += velo[1]
					count += 1
				end
			end

			if count > 0 then
				final /= count
				return Vector3.new(final.X, root.AssemblyLinearVelocity.Y, final.Z)
			end
		end

		return root.AssemblyLinearVelocity
	end
end)

for _, v in {'AutoClicker', 'Reach', 'TriggerBot', 'HitBoxes', 'Killaura', 'AutoRejoin', 'Disabler', 'MurderMystery', 'Parkour', 'Wallhop', 'ServerHop', 'Rejoin'} do
	vape:Remove(v)
end