local AntiAim
local Method
local YawBase
local Targets
local TargetRange
local YawMode
local YawOffset
local JitterAngle
local Speed
local PitchMode
local CustomPitch
local RollMode
local CustomRoll
local PosDesync
local DesyncRange
local UpdateDelay
local PauseOnAttack
local AttackPause
local Visualizer
local VisColor

local rand = Random.new()
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.RespectCanCollide = true
rayParams.IgnoreWater = true

local savedAutoRotate
local activeMethod
local alignOrient
local bodyGyro
local rootAttach
local attachRoot

local desyncKey = httpService:GenerateGUID(true)
local desyncBound = false
local desyncApplied = false
local desyncRealPos = Vector3.zero
local desyncRealRot = CFrame.identity
local desyncAppliedPos = Vector3.zero

local attackPauseUntil = 0
local toolConnections = {}

local lastTick = 0
local jitterSign = 1
local switchStep = 1
local randYaw = 0
local randPitch = 0
local randRoll = 0
local randPos = Vector3.zero
local freeYawOffset = math.pi
local spinAngle = 0
local rollSpinAngle = 0
local lastStepTime = os.clock()

local visAnchor
local visTorso
local visHead
local visArrow

local prevJointBase = {}
local prevJointApplied = {}

local function isCFrameApprox(a, b)
	return (a.Position - b.Position).Magnitude < 1e-4
		and a.LookVector:Dot(b.LookVector) > 0.9999
		and a.UpVector:Dot(b.UpVector) > 0.9999
end

local function clearJointCache()
	for joint, baseCF in prevJointBase do
		if joint and joint.Parent then
			local appliedCF = prevJointApplied[joint]
			if appliedCF and isCFrameApprox(joint.Transform, appliedCF) then
				joint.Transform = baseCF
			end
		end
	end
	table.clear(prevJointBase)
	table.clear(prevJointApplied)
end

local function getRootJoint(char)
	local lower = char:FindFirstChild('LowerTorso')
	if lower then
		local rootJoint = lower:FindFirstChild('Root')
		if rootJoint and rootJoint:IsA('Motor6D') then
			return rootJoint
		end
	end
	local rootPart = char:FindFirstChild('HumanoidRootPart')
	if rootPart then
		local rootJoint = rootPart:FindFirstChild('RootJoint')
		if rootJoint and rootJoint:IsA('Motor6D') then
			return rootJoint
		end
	end
	return nil
end

local function getPitchJoints(char)
	local joints = {}
	local waist = char:FindFirstChild('UpperTorso') and char.UpperTorso:FindFirstChild('Waist')
	if waist and waist:IsA('Motor6D') then
		table.insert(joints, {Joint = waist, Weight = 0.55})
	end
	local neck = (char:FindFirstChild('Head') and char.Head:FindFirstChild('Neck'))
		or (char:FindFirstChild('Torso') and char.Torso:FindFirstChild('Neck'))
	if neck and neck:IsA('Motor6D') then
		table.insert(joints, {Joint = neck, Weight = waist and 0.45 or 1})
	end
	return joints
end

local function applyJointWorldDelta(joint, worldRotDelta)
	if not joint or not joint.Part0 or not joint.Part1 then return end
	local m0Rot = (joint.Part0.CFrame * joint.C0).Rotation
	local localDelta = m0Rot:Inverse() * worldRotDelta * m0Rot
	local baseCF = prevJointBase[joint]
	if not (baseCF and prevJointApplied[joint] and isCFrameApprox(joint.Transform, prevJointApplied[joint])) then
		baseCF = joint.Transform
	end
	local newCF = localDelta * baseCF
	prevJointBase[joint] = baseCF
	prevJointApplied[joint] = newCF
	joint.Transform = newCF
end

local function restoreAutoRotate()
	if savedAutoRotate ~= nil and entitylib.isAlive then
		entitylib.character.Humanoid.AutoRotate = savedAutoRotate
	end
	savedAutoRotate = nil
end

local function destroyConstraints()
	if alignOrient then
		alignOrient:Destroy()
		alignOrient = nil
	end
	if bodyGyro then
		bodyGyro:Destroy()
		bodyGyro = nil
	end
	if rootAttach then
		rootAttach:Destroy()
		rootAttach = nil
	end
	attachRoot = nil
end

local function destroyVisualizer()
	if visAnchor then
		visAnchor:Destroy()
		visAnchor = nil
	end
	visTorso = nil
	visHead = nil
	visArrow = nil
end

local function updateVisualizerColor()
	if not visAnchor or not VisColor then return end
	local col = Color3.fromHSV(VisColor.Hue, VisColor.Sat, VisColor.Value)
	local trans = 1 - VisColor.Opacity
	if visTorso then
		visTorso.Color3 = col
		visTorso.Transparency = trans
	end
	if visHead then
		visHead.Color3 = col
		visHead.Transparency = trans
	end
	if visArrow then
		visArrow.Color3 = col
		visArrow.Transparency = math.clamp(trans * 0.5, 0, 0.9)
	end
end

local function ensureVisualizer()
	if visAnchor and visAnchor.Parent then
		return visAnchor
	end
	destroyVisualizer()
	visAnchor = Instance.new('Part')
	visAnchor.Name = 'AntiAimVisualizer'
	visAnchor.Anchored = true
	visAnchor.CanCollide = false
	visAnchor.CanQuery = false
	visAnchor.CanTouch = false
	visAnchor.CastShadow = false
	visAnchor.Size = Vector3.one
	visAnchor.Transparency = 1
	visAnchor.Parent = gameCamera

	visTorso = Instance.new('BoxHandleAdornment')
	visTorso.Adornee = visAnchor
	visTorso.AlwaysOnTop = true
	visTorso.ZIndex = 9
	visTorso.Size = Vector3.new(2, 2, 1)
	visTorso.Parent = visAnchor

	visHead = Instance.new('SphereHandleAdornment')
	visHead.Adornee = visAnchor
	visHead.AlwaysOnTop = true
	visHead.ZIndex = 9
	visHead.Radius = 0.6
	visHead.CFrame = CFrame.new(0, 1.5, 0)
	visHead.Parent = visAnchor

	visArrow = Instance.new('BoxHandleAdornment')
	visArrow.Adornee = visAnchor
	visArrow.AlwaysOnTop = true
	visArrow.ZIndex = 10
	visArrow.Size = Vector3.new(0.22, 0.22, 2.2)
	visArrow.CFrame = CFrame.new(0, 0, -1.6)
	visArrow.Parent = visAnchor

	updateVisualizerColor()
	return visAnchor
end

local function clearToolConnections()
	for _, conn in toolConnections do
		conn:Disconnect()
	end
	table.clear(toolConnections)
end

local function hookTool(obj)
	if obj and obj:IsA('Tool') then
		table.insert(toolConnections, obj.Activated:Connect(function()
			if PauseOnAttack and PauseOnAttack.Enabled then
				attackPauseUntil = os.clock() + AttackPause.Value
			end
		end))
	end
end

local function hookCharacterTools(char)
	clearToolConnections()
	if not char then return end
	for _, child in char:GetChildren() do
		hookTool(child)
	end
	table.insert(toolConnections, char.ChildAdded:Connect(hookTool))
end

local function restoreDesync()
	if desyncApplied and entitylib.isAlive then
		local root = entitylib.character.RootPart
		if (root.Position - desyncAppliedPos).Magnitude < 0.75 then
			root.CFrame = CFrame.new(desyncRealPos) * desyncRealRot
		else
			root.CFrame = CFrame.new(root.Position) * desyncRealRot
		end
	end
	desyncApplied = false
end

local function unbindDesync()
	if desyncBound then
		runService:UnbindFromRenderStep(desyncKey)
		desyncBound = false
	end
	restoreDesync()
end

local function isAttackPaused()
	return PauseOnAttack and PauseOnAttack.Enabled and os.clock() < attackPauseUntil
end

local function isUnsafeState(hum)
	if hum.Health <= 0 or hum.Sit then
		return true
	end
	local state = hum:GetState()
	return state == Enum.HumanoidStateType.Dead
		or state == Enum.HumanoidStateType.Seated
		or state == Enum.HumanoidStateType.Climbing
end

local function getCameraYaw()
	local lv = gameCamera.CFrame.LookVector
	local flat = Vector3.new(lv.X, 0, lv.Z)
	if flat.Magnitude > 0.001 then
		return math.atan2(-flat.X, -flat.Z)
	end
	return 0
end

local function getBaseYaw(root, hum)
	local baseMode = YawBase.Value
	if baseMode == 'Target' then
		local ent = entitylib.EntityPosition({
			Range = TargetRange.Value,
			Wallcheck = Targets.Walls.Enabled or nil,
			Part = 'RootPart',
			Players = Targets.Players.Enabled,
			NPCs = Targets.NPCs.Enabled
		})
		if ent and ent.RootPart then
			local delta = ent.RootPart.Position - root.Position
			local flat = Vector3.new(delta.X, 0, delta.Z)
			if flat.Magnitude > 0.001 then
				return math.atan2(-flat.X, -flat.Z)
			end
		end
		return getCameraYaw()
	elseif baseMode == 'Movement' then
		local mv = hum.MoveDirection
		local flat = Vector3.new(mv.X, 0, mv.Z)
		if flat.Magnitude > 0.05 then
			return math.atan2(-flat.X, -flat.Z)
		end
		return getCameraYaw()
	elseif baseMode == 'World' then
		return 0
	end
	return getCameraYaw()
end

local function updateFreestanding(baseYaw)
	if not entitylib.isAlive then return end
	local head = entitylib.character.Head or entitylib.character.RootPart
	local chars = {lplr.Character, gameCamera}
	for _, ent in entitylib.List do
		if ent.Character then
			table.insert(chars, ent.Character)
		end
	end
	rayParams.FilterDescendantsInstances = chars
	rayParams.CollisionGroup = entitylib.character.RootPart.CollisionGroup

	local bestOffset = math.pi
	local bestDist = math.huge
	for _, offset in {0, math.pi * 0.5, math.pi, -math.pi * 0.5} do
		local dir = (CFrame.Angles(0, baseYaw + offset, 0)).LookVector
		local hit = workspace:Raycast(head.Position, dir * 5, rayParams)
		if hit and hit.Distance < bestDist then
			bestDist = hit.Distance
			bestOffset = offset
		end
	end
	freeYawOffset = bestOffset
end

local function stepDynamicState(now, dt, baseYaw)
	spinAngle = (spinAngle + dt * Speed.Value * 12) % (2 * math.pi)
	rollSpinAngle = (rollSpinAngle + dt * Speed.Value * 12) % (2 * math.pi)

	if (now - lastTick) >= UpdateDelay.Value then
		lastTick = now
		jitterSign = -jitterSign
		switchStep = (switchStep % 3) + 1
		local jDeg = JitterAngle.Value
		randYaw = math.rad(rand:NextNumber(-jDeg, jDeg))
		randPitch = math.rad(rand:NextNumber(-89, 89))
		randRoll = math.rad(rand:NextNumber(-180, 180))
		local rx = rand:NextNumber(-1, 1)
		local ry = rand:NextNumber(-0.35, 0.35)
		local rz = rand:NextNumber(-1, 1)
		local vec = Vector3.new(rx, ry, rz)
		randPos = vec.Magnitude > 0.001 and vec.Unit * DesyncRange.Value or Vector3.zero

		if YawMode.Value == 'Freestanding' then
			updateFreestanding(baseYaw)
		end
	end
end

local function computeYaw(baseYaw, now)
	local mode = YawMode.Value
	local offset = math.rad(YawOffset.Value)
	if mode == 'Backwards' then
		return baseYaw + math.pi + offset
	elseif mode == 'Sideways' then
		return baseYaw + (math.pi * 0.5) + offset
	elseif mode == 'Jitter' then
		return baseYaw + math.pi + offset + (jitterSign * math.rad(JitterAngle.Value))
	elseif mode == 'Switch' then
		local stepOffset = (switchStep - 2) * math.rad(JitterAngle.Value)
		return baseYaw + math.pi + offset + stepOffset
	elseif mode == 'Sway' then
		local speedVal = math.max(math.abs(Speed.Value), 1) * 0.25
		return baseYaw + math.pi + offset + math.sin(now * speedVal) * math.rad(JitterAngle.Value)
	elseif mode == 'Spin' then
		return baseYaw + offset + spinAngle
	elseif mode == 'Random' then
		return baseYaw + math.pi + offset + randYaw
	elseif mode == 'Freestanding' then
		return baseYaw + freeYawOffset + offset
	end
	return baseYaw + offset
end

local function computePitch(now)
	local mode = PitchMode.Value
	if mode == 'Down' then
		return math.rad(-89)
	elseif mode == 'Up' then
		return math.rad(89)
	elseif mode == 'Zero' then
		return 0
	elseif mode == 'UpsideDown' then
		return math.pi
	elseif mode == 'Jitter' then
		return jitterSign > 0 and math.rad(-89) or math.rad(89)
	elseif mode == 'Sine' then
		local speedVal = math.max(math.abs(Speed.Value), 1) * 0.25
		return math.sin(now * speedVal) * math.rad(89)
	elseif mode == 'Random' then
		return randPitch
	elseif mode == 'Custom' then
		return math.rad(CustomPitch.Value)
	end
	return 0
end

local function computeRoll()
	if Method.Value ~= 'Desync' and Method.Value ~= 'Motor6D' then
		return 0
	end
	local mode = RollMode.Value
	if mode == 'Left' then
		return math.rad(90)
	elseif mode == 'Right' then
		return math.rad(-90)
	elseif mode == 'UpsideDown' then
		return math.pi
	elseif mode == 'Jitter' then
		return jitterSign * math.rad(90)
	elseif mode == 'Spin' then
		return rollSpinAngle
	elseif mode == 'Random' then
		return randRoll
	elseif mode == 'Custom' then
		return math.rad(CustomRoll.Value)
	end
	return 0
end

local function computePosOffset(now)
	if Method.Value ~= 'Desync' then
		return Vector3.zero
	end
	local mode = PosDesync.Value
	local r = DesyncRange.Value
	if mode == 'Jitter' then
		return Vector3.new(jitterSign * r, 0, -jitterSign * r * 0.5)
	elseif mode == 'Circle' then
		local ang = now * 18
		return Vector3.new(math.cos(ang) * r, 0, math.sin(ang) * r)
	elseif mode == 'Random' then
		return randPos
	elseif mode == 'Sink' then
		return Vector3.new(0, -r, 0)
	end
	return Vector3.zero
end

local function updateVisualizerPose(cf)
	if Visualizer.Enabled and AntiAim.Enabled and entitylib.isAlive then
		local anchor = ensureVisualizer()
		anchor.CFrame = cf
	elseif visAnchor then
		visAnchor:Destroy()
		visAnchor = nil
		visTorso = nil
		visHead = nil
		visArrow = nil
	end
end

local function applyJointPitchOnly(char, root, targetPitch)
	if PitchMode.Value == 'None' then
		clearJointCache()
		return
	end
	local rightAxis = root.CFrame.RightVector
	local pitchJoints = getPitchJoints(char)
	if #pitchJoints > 0 then
		for _, entry in pitchJoints do
			local delta = CFrame.fromAxisAngle(rightAxis, targetPitch * entry.Weight)
			applyJointWorldDelta(entry.Joint, delta)
		end
	else
		local rootJoint = getRootJoint(char)
		if rootJoint then
			applyJointWorldDelta(rootJoint, CFrame.fromAxisAngle(rightAxis, targetPitch))
		end
	end
end

local function updateVisibility()
	local isDesync = Method and Method.Value == 'Desync'
	local isMotor = Method and Method.Value == 'Motor6D'
	local isTarget = YawBase and YawBase.Value == 'Target'
	local yMode = YawMode and YawMode.Value
	local pMode = PitchMode and PitchMode.Value
	local rMode = RollMode and RollMode.Value
	local posMode = PosDesync and PosDesync.Value

	if Targets and Targets.Object then Targets.Object.Visible = isTarget end
	if TargetRange and TargetRange.Object then TargetRange.Object.Visible = isTarget end
	if JitterAngle and JitterAngle.Object then
		JitterAngle.Object.Visible = yMode == 'Jitter' or yMode == 'Switch' or yMode == 'Sway' or yMode == 'Random'
	end
	if Speed and Speed.Object then
		Speed.Object.Visible = yMode == 'Spin' or yMode == 'Sway' or pMode == 'Sine' or (rMode == 'Spin' and (isDesync or isMotor))
	end
	if CustomPitch and CustomPitch.Object then
		CustomPitch.Object.Visible = pMode == 'Custom'
	end
	if RollMode and RollMode.Object then
		RollMode.Object.Visible = isDesync or isMotor
	end
	if CustomRoll and CustomRoll.Object then
		CustomRoll.Object.Visible = (isDesync or isMotor) and rMode == 'Custom'
	end
	if PosDesync and PosDesync.Object then
		PosDesync.Object.Visible = isDesync
	end
	if DesyncRange and DesyncRange.Object then
		DesyncRange.Object.Visible = isDesync and posMode ~= 'None'
	end
	if UpdateDelay and UpdateDelay.Object then
		UpdateDelay.Object.Visible = yMode == 'Jitter'
			or yMode == 'Switch'
			or yMode == 'Random'
			or yMode == 'Freestanding'
			or pMode == 'Jitter'
			or pMode == 'Random'
			or ((isDesync or isMotor) and (rMode == 'Jitter' or rMode == 'Random'))
			or (isDesync and (posMode == 'Jitter' or posMode == 'Random'))
	end
	if AttackPause and AttackPause.Object and PauseOnAttack then
		AttackPause.Object.Visible = PauseOnAttack.Enabled
	end
	if VisColor and VisColor.Object and Visualizer then
		VisColor.Object.Visible = Visualizer.Enabled
	end
end

local function fullCleanup()
	if activeMethod == 'RotVelocity' and entitylib.isAlive then
		local orig = entitylib.character.RootPart.AssemblyAngularVelocity
		entitylib.character.RootPart.AssemblyAngularVelocity = Vector3.new(orig.X, 0, orig.Z)
	end
	activeMethod = nil
	unbindDesync()
	destroyConstraints()
	clearJointCache()
	clearToolConnections()
	restoreAutoRotate()
	destroyVisualizer()
	attackPauseUntil = 0
end

AntiAim = vape.Categories.Blatant:CreateModule({
	Name = 'AntiAim',
	Function = function(callback)
		if callback then
			activeMethod = Method.Value
			lastStepTime = os.clock()
			lastTick = 0
			spinAngle = 0
			rollSpinAngle = 0

			if entitylib.isAlive then
				hookCharacterTools(entitylib.character.Character)
			end

			AntiAim:Clean(entitylib.Events.LocalAdded:Connect(function(char)
				savedAutoRotate = nil
				desyncApplied = false
				destroyConstraints()
				clearJointCache()
				hookCharacterTools(char.Character)
			end))

			AntiAim:Clean(entitylib.Events.LocalRemoved:Connect(function()
				savedAutoRotate = nil
				desyncApplied = false
				destroyConstraints()
				clearJointCache()
				clearToolConnections()
			end))

			if Method.Value == 'Desync' then
				desyncBound = true
				runService:BindToRenderStep(desyncKey, 0, function()
					if desyncApplied and entitylib.isAlive then
						local root = entitylib.character.RootPart
						if (root.Position - desyncAppliedPos).Magnitude < 0.75 then
							root.CFrame = CFrame.new(desyncRealPos) * desyncRealRot
						else
							root.CFrame = CFrame.new(root.Position) * desyncRealRot
						end
					end
					desyncApplied = false
				end)

				AntiAim:Clean(runService.Heartbeat:Connect(function()
					task.defer(function()
						if not AntiAim.Enabled or Method.Value ~= 'Desync' or not entitylib.isAlive then
							return
						end
						local hum = entitylib.character.Humanoid
						local root = entitylib.character.RootPart
						if isUnsafeState(hum) or isAttackPaused() then
							desyncApplied = false
							updateVisualizerPose(root.CFrame)
							return
						end

						local now = os.clock()
						local dt = math.min(now - lastStepTime, 0.1)
						lastStepTime = now

						local baseYaw = getBaseYaw(root, hum)
						stepDynamicState(now, dt, baseYaw)

						local targetYaw = computeYaw(baseYaw, now)
						local targetPitch = computePitch(now)
						local targetRoll = computeRoll()
						local posOffset = computePosOffset(now)

						desyncRealPos = root.Position
						desyncRealRot = root.CFrame.Rotation

						local targetCF = CFrame.new(desyncRealPos + posOffset) * CFrame.fromOrientation(targetPitch, targetYaw, targetRoll)
						root.CFrame = targetCF
						desyncAppliedPos = root.Position
						desyncApplied = true
						updateVisualizerPose(targetCF)
					end)
				end))
			else
				AntiAim:Clean(runService.PreSimulation:Connect(function(dt)
					if not entitylib.isAlive then
						destroyVisualizer()
						return
					end

					local char = entitylib.character.Character
					local hum = entitylib.character.Humanoid
					local root = entitylib.character.RootPart
					local mode = Method.Value

					if isUnsafeState(hum) or isAttackPaused() then
						if mode ~= 'Motor6D' then
							restoreAutoRotate()
						end
						if alignOrient then
							alignOrient.Enabled = false
						end
						if bodyGyro then
							bodyGyro.MaxTorque = Vector3.zero
						end
						clearJointCache()
						updateVisualizerPose(root.CFrame)
						return
					end

					local now = os.clock()
					lastStepTime = now
					local baseYaw = getBaseYaw(root, hum)
					stepDynamicState(now, math.min(dt, 0.1), baseYaw)

					local targetYaw = computeYaw(baseYaw, now)
					local targetPitch = computePitch(now)
					local targetRoll = computeRoll()

					if mode == 'Motor6D' then
						local rootJoint = getRootJoint(char)
						if rootJoint then
							local desiredRot = CFrame.fromOrientation(targetPitch, targetYaw, targetRoll)
							local relWorldRot = desiredRot * root.CFrame.Rotation:Inverse()
							applyJointWorldDelta(rootJoint, relWorldRot)
						end
						updateVisualizerPose(CFrame.new(root.Position) * CFrame.fromOrientation(targetPitch, targetYaw, targetRoll))
						return
					end

					if savedAutoRotate == nil then
						savedAutoRotate = hum.AutoRotate
					end
					hum.AutoRotate = false

					if mode == 'CFrame' then
						root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, targetYaw, 0)
					elseif mode == 'AlignOrientation' then
						if attachRoot ~= root then
							destroyConstraints()
							attachRoot = root
							rootAttach = Instance.new('Attachment')
							rootAttach.Name = 'AntiAimAttachment'
							rootAttach.Parent = root
							alignOrient = Instance.new('AlignOrientation')
							alignOrient.Name = 'AntiAimAlign'
							alignOrient.Mode = Enum.OrientationAlignmentMode.OneAttachment
							alignOrient.Attachment0 = rootAttach
							alignOrient.MaxTorque = math.huge
							alignOrient.MaxAngularVelocity = math.huge
							alignOrient.Responsiveness = 200
							alignOrient.ReactionTorqueEnabled = false
							alignOrient.Parent = root
						end
						alignOrient.Enabled = true
						alignOrient.CFrame = CFrame.Angles(0, targetYaw, 0)
					elseif mode == 'BodyGyro' then
						if attachRoot ~= root then
							destroyConstraints()
							attachRoot = root
							bodyGyro = Instance.new('BodyGyro')
							bodyGyro.Name = 'AntiAimGyro'
							bodyGyro.P = 100000
							bodyGyro.D = 500
							bodyGyro.Parent = root
						end
						bodyGyro.MaxTorque = Vector3.new(0, math.huge, 0)
						bodyGyro.CFrame = CFrame.Angles(0, targetYaw, 0)
					elseif mode == 'RotVelocity' then
						local orig = root.AssemblyAngularVelocity
						if YawMode.Value == 'Spin' then
							root.AssemblyAngularVelocity = Vector3.new(orig.X, Speed.Value * 0.6, orig.Z)
						else
							local _, curYaw = root.CFrame:ToOrientation()
							local diff = ((targetYaw - curYaw + math.pi) % (2 * math.pi)) - math.pi
							local angVel = math.abs(diff) > 0.02 and math.clamp(diff * 25, -60, 60) or 0
							root.AssemblyAngularVelocity = Vector3.new(orig.X, angVel, orig.Z)
						end
					end

					applyJointPitchOnly(char, root, targetPitch)
					if mode == 'RotVelocity' and YawMode.Value == 'Spin' then
						updateVisualizerPose(root.CFrame * CFrame.Angles(targetPitch, 0, 0))
					else
						updateVisualizerPose(CFrame.new(root.Position) * CFrame.fromOrientation(targetPitch, targetYaw, 0))
					end
				end))
			end

			AntiAim:Clean(fullCleanup)
		else
			fullCleanup()
		end
	end,
	ExtraText = function()
		return Method.Value..' '..YawMode.Value
	end,
	Tooltip = 'Makes you harder to hit by manipulating your character orientation and server pose.'
})

Method = AntiAim:CreateDropdown({
	Name = 'Method',
	List = {'Desync', 'CFrame', 'AlignOrientation', 'BodyGyro', 'RotVelocity', 'Motor6D'},
	Function = function()
		updateVisibility()
		if AntiAim.Enabled then
			AntiAim:Toggle()
			AntiAim:Toggle()
		end
	end,
	Tooltip = 'Desync - Server-side orientation/pitch/roll/offset (keeps mobile camera & controls normal)\nCFrame - Directly sets RootPart CFrame\nAlignOrientation - Physics constraint rotation\nBodyGyro - Legacy physics gyro rotation\nRotVelocity - Physical angular velocity steering\nMotor6D - Rotates character rig joints without moving RootPart'
})

YawBase = AntiAim:CreateDropdown({
	Name = 'Yaw Base',
	List = {'Camera', 'Target', 'Movement', 'World'},
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Camera - Relative to camera direction\nTarget - Relative to nearest valid target\nMovement - Relative to movement direction\nWorld - Fixed world axis'
})

Targets = AntiAim:CreateTargets({
	Players = true,
	Darker = true,
	Visible = false
})

TargetRange = AntiAim:CreateSlider({
	Name = 'Target Range',
	Min = 10,
	Max = 500,
	Default = 100,
	Darker = true,
	Visible = false,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})

YawMode = AntiAim:CreateDropdown({
	Name = 'Yaw Mode',
	List = {'Backwards', 'Sideways', 'Jitter', 'Switch', 'Sway', 'Spin', 'Random', 'Freestanding', 'Static'},
	Function = function()
		updateVisibility()
		if AntiAim.Enabled then
			vape:UpdateTextGUI()
		end
	end,
	Tooltip = 'Backwards - Faces away from base\nSideways - Faces 90 deg sideways\nJitter - Rapidly alternates +- jitter angle\nSwitch - 3-way angle cycling\nSway - Smooth sine oscillation\nSpin - Continuous rotation\nRandom - Randomizes yaw\nFreestanding - Tucks toward nearby cover walls\nStatic - Fixed angle using Yaw Offset'
})

YawOffset = AntiAim:CreateSlider({
	Name = 'Yaw Offset',
	Min = -180,
	Max = 180,
	Default = 0,
	Suffix = 'deg'
})

JitterAngle = AntiAim:CreateSlider({
	Name = 'Jitter Angle',
	Min = 1,
	Max = 180,
	Default = 60,
	Darker = true,
	Visible = false,
	Suffix = 'deg'
})

Speed = AntiAim:CreateSlider({
	Name = 'Speed',
	Min = -100,
	Max = 100,
	Default = 30,
	Darker = true,
	Visible = false
})

PitchMode = AntiAim:CreateDropdown({
	Name = 'Pitch Mode',
	List = {'None', 'Down', 'Up', 'Zero', 'UpsideDown', 'Jitter', 'Sine', 'Random', 'Custom'},
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Pitch angle (replicates to server in Desync; tilts character joints in other modes)'
})

CustomPitch = AntiAim:CreateSlider({
	Name = 'Custom Pitch',
	Min = -180,
	Max = 180,
	Default = -89,
	Darker = true,
	Visible = false,
	Suffix = 'deg'
})

RollMode = AntiAim:CreateDropdown({
	Name = 'Roll Mode',
	List = {'None', 'Left', 'Right', 'UpsideDown', 'Jitter', 'Spin', 'Random', 'Custom'},
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Roll angle (available in Desync and Motor6D methods)'
})

CustomRoll = AntiAim:CreateSlider({
	Name = 'Custom Roll',
	Min = -180,
	Max = 180,
	Default = 90,
	Darker = true,
	Visible = false,
	Suffix = 'deg'
})

PosDesync = AntiAim:CreateDropdown({
	Name = 'Position Desync',
	List = {'None', 'Jitter', 'Circle', 'Random', 'Sink'},
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Server-side position offset applied during Desync without moving your local view'
})

DesyncRange = AntiAim:CreateSlider({
	Name = 'Desync Range',
	Min = 0.1,
	Max = 5,
	Default = 1.5,
	Decimal = 10,
	Darker = true,
	Visible = false,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})

UpdateDelay = AntiAim:CreateSlider({
	Name = 'Update Delay',
	Min = 0,
	Max = 0.5,
	Default = 0.05,
	Decimal = 100,
	Visible = false,
	Suffix = 's'
})

PauseOnAttack = AntiAim:CreateToggle({
	Name = 'Pause on Attack',
	Function = function()
		updateVisibility()
	end,
	Tooltip = 'Briefly pauses AntiAim when activating an equipped tool so attacks stay aligned'
})

AttackPause = AntiAim:CreateSlider({
	Name = 'Attack Pause',
	Min = 0.05,
	Max = 0.5,
	Default = 0.15,
	Decimal = 100,
	Darker = true,
	Visible = false,
	Suffix = 's'
})

Visualizer = AntiAim:CreateToggle({
	Name = 'Visualizer',
	Function = function(callback)
		updateVisibility()
		if not callback then
			destroyVisualizer()
		end
	end,
	Tooltip = 'Shows a local indicator of your server AntiAim orientation and position'
})

VisColor = AntiAim:CreateColorSlider({
	Name = 'Visualizer Color',
	DefaultHue = 0.55,
	DefaultSat = 0.85,
	DefaultValue = 1,
	DefaultOpacity = 0.55,
	Darker = true,
	Visible = false,
	Function = function()
		updateVisualizerColor()
	end
})

updateVisibility()
