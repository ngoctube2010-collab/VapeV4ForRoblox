local Backtrack
local Targets
local Mode
local OffsetMode
local Distance
local Delay
local HoverRadius
local MaxRange
local TouchAttack
local Visuals
local CloneColor

local clones = {}
local history = {}
local realCFrames = {}
local lastSetCFrames = {}
local hooked = false
local oldNamecall

vape.BacktrackTargets = vape.BacktrackTargets or {}

local cloneFolder = Instance.new('Folder')
cloneFolder.Name = 'VapeBacktrackClones'

local function restoreRealRoot(char)
	local lastSet = lastSetCFrames[char]
	local realCF = realCFrames[char]
	if lastSet and realCF and char and char.Parent then
		local root = char:FindFirstChild('HumanoidRootPart')
		if root and (root.CFrame.Position - lastSet.Position).Magnitude < 0.35 then
			root.CFrame = realCF
		end
	end
	lastSetCFrames[char] = nil
end

local function cleanupEntity(char)
	restoreRealRoot(char)

	local data = clones[char]
	if data then
		if data.Model then
			data.Model:Destroy()
		end
		clones[char] = nil
	end

	history[char] = nil
	realCFrames[char] = nil
	lastSetCFrames[char] = nil
	if vape.BacktrackTargets then
		vape.BacktrackTargets[char] = nil
	end
end

local function cleanupAll()
	for char in clones do
		cleanupEntity(char)
	end
	for char in realCFrames do
		cleanupEntity(char)
	end
	table.clear(clones)
	table.clear(history)
	table.clear(realCFrames)
	table.clear(lastSetCFrames)
	if vape.BacktrackTargets then
		table.clear(vape.BacktrackTargets)
	end
	cloneFolder.Parent = nil
end

local function createCharacterClone(entity)
	local char = entity.Character
	if not char or not char.Parent then return nil end

	local oldArchivable = char.Archivable
	char.Archivable = true
	local ok, clone = pcall(char.Clone, char)
	char.Archivable = oldArchivable
	if not ok or not clone then return nil end

	clone.Name = 'BacktrackClone_' .. (entity.Player and entity.Player.Name or char.Name)
	clone:SetAttribute('VapeIgnoreEntity', true)

	local parts = {}
	for _, desc in clone:GetDescendants() do
		if desc:IsA('Script') or desc:IsA('LocalScript') or desc:IsA('ModuleScript') or desc:IsA('Sound') or desc:IsA('TouchTransmitter') or desc:IsA('BillboardGui') or desc:IsA('ForceField') then
			desc:Destroy()
		elseif desc:IsA('Humanoid') then
			desc.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
			desc.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
			pcall(function()
				desc.EvaluateStateMachine = false
			end)
		elseif desc:IsA('BasePart') then
			desc.Anchored = true
			desc.CanCollide = false
			desc.CanQuery = false
			desc.CanTouch = false
			desc.CastShadow = false
			local livePart = desc.Parent == clone and char:FindFirstChild(desc.Name) or nil
			if not livePart and desc.Parent and desc.Parent ~= clone then
				local parentMatch = char:FindFirstChild(desc.Parent.Name)
				livePart = parentMatch and parentMatch:FindFirstChild(desc.Name)
			end
			table.insert(parts, {
				ClonePart = desc,
				LivePart = livePart,
				OrigTrans = desc.Transparency
			})
		end
	end

	local highlight = Instance.new('Highlight')
	highlight.Name = 'BacktrackHighlight'
	highlight.Adornee = clone
	highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	highlight.Parent = clone

	clone.Parent = cloneFolder

	return {
		Model = clone,
		Parts = parts,
		Highlight = highlight,
		TargetCF = nil,
		RealCF = nil,
		Size = Vector3.new(4, 5, 2),
		Hovered = false
	}
end

local function updateCloneAppearance(data, entity, targetCF, liveCF)
	local model = data.Model
	if not model or not model.Parent then return end

	local col = Color3.fromHSV(CloneColor.Hue, CloneColor.Sat, CloneColor.Value)
	local opacity = CloneColor.Opacity

	for _, entry in data.Parts do
		local cPart = entry.ClonePart
		local lPart = entry.LivePart
		if cPart and cPart.Parent then
			if lPart and lPart.Parent then
				local rel = liveCF:ToObjectSpace(lPart.CFrame)
				cPart.CFrame = targetCF * rel
			end
			if entry.OrigTrans < 0.98 then
				cPart.Transparency = Visuals.Enabled and math.clamp(math.max(entry.OrigTrans, 1 - opacity), 0.15, 0.95) or 1
			else
				cPart.Transparency = 1
			end
		end
	end

	if data.Highlight then
		data.Highlight.Enabled = Visuals.Enabled
		data.Highlight.FillColor = col
		data.Highlight.OutlineColor = data.Hovered and Color3.new(1, 1, 1) or col
		data.Highlight.FillTransparency = math.clamp(1 - opacity * 0.65, 0.25, 0.95)
		data.Highlight.OutlineTransparency = data.Hovered and 0 or math.clamp(1 - opacity, 0, 0.9)
	end
end

local function rayIntersectsBox(origin, direction, boxCF, boxSize, pad)
	local localOrigin = boxCF:PointToObjectSpace(origin)
	local localDir = boxCF:VectorToObjectSpace(direction)
	local half = (boxSize * 0.5) + Vector3.new(pad, pad, pad)

	local tmin, tmax = 0, 1
	for _, axis in {'X', 'Y', 'Z'} do
		local o = localOrigin[axis]
		local d = localDir[axis]
		local h = half[axis]

		if math.abs(d) < 1e-6 then
			if o < -h or o > h then
				return false
			end
		else
			local t1 = (-h - o) / d
			local t2 = (h - o) / d
			if t1 > t2 then
				t1, t2 = t2, t1
			end
			tmin = math.max(tmin, t1)
			tmax = math.min(tmax, t2)
			if tmin > tmax then
				return false
			end
		end
	end

	return true
end

local function isMouseHoveringClone(targetCF, size)
	local mousePos = inputService.TouchEnabled and (gameCamera.ViewportSize / 2) or inputService:GetMouseLocation()
	local ray = gameCamera:ViewportPointToRay(mousePos.X, mousePos.Y)
	local pad = HoverRadius.Value * 0.08
	if rayIntersectsBox(ray.Origin, ray.Direction * 1000, targetCF, size, pad) then
		return true
	end

	local screenPos, onScreen = gameCamera:WorldToViewportPoint(targetCF.Position)
	if onScreen then
		local dist2D = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
		if dist2D <= HoverRadius.Value then
			return true
		end
	end

	return false
end

local function updateVisibility()
	if Distance and Distance.Object then
		Distance.Object.Visible = OffsetMode.Value == 'LookVector'
	end
	if Delay and Delay.Object then
		Delay.Object.Visible = OffsetMode.Value == 'History'
	end
	if CloneColor and CloneColor.Object then
		CloneColor.Object.Visible = Visuals.Enabled
	end
end

Backtrack = vape.Categories.Combat:CreateModule({
	Name = 'Backtrack',
	Function = function(callback)
		if callback then
			cloneFolder.Parent = gameCamera

			if not hooked and hookmetamethod then
				hooked = true
				local wrap = newcclosure or function(f) return f end

				oldNamecall = hookmetamethod(game, '__namecall', wrap(function(self, ...)
					if Backtrack.Enabled and Mode.Value == 'Raycast' and not checkcaller() and self == workspace then
						local method = getnamecallmethod()
						if method == 'Raycast' or method == 'raycast' then
							local origin, direction, params = ...
							if typeof(origin) == 'Vector3' and typeof(direction) == 'Vector3' and direction.Magnitude > 0 then
								local myPos = entitylib.isAlive and entitylib.character.RootPart.Position
								if myPos then
									for _, entity in entitylib.List do
										if not entity.Targetable or not entity.Character or not entity.RootPart then continue end
										if not Targets.Players.Enabled and entity.Player then continue end
										if not Targets.NPCs.Enabled and entity.NPC then continue end

										local data = clones[entity.Character]
										if data and data.TargetCF and (entity.RootPart.Position - myPos).Magnitude <= MaxRange.Value then
											if data.Hovered or rayIntersectsBox(origin, direction, data.TargetCF, data.Size, 0.75) then
												local targetPart = entity.Head or entity.RootPart
												if Targets.Walls.Enabled and entitylib.Wallcheck(origin, targetPart.Position, typeof(params) == 'RaycastParams' and params.FilterDescendantsInstances or nil) then
													continue
												end
												local newDir = (targetPart.Position - origin).Unit * direction.Magnitude
												return oldNamecall(self, origin, newDir, params)
											end
										end
									end
								end
							end
						elseif method == 'FindPartOnRayWithIgnoreList' or method == 'FindPartOnRay' or method == 'FindPartOnRayWithWhitelist' then
							local args = {...}
							local ray = args[1]
							if typeof(ray) == 'Ray' then
								local myPos = entitylib.isAlive and entitylib.character.RootPart.Position
								if myPos then
									for _, entity in entitylib.List do
										if not entity.Targetable or not entity.Character or not entity.RootPart then continue end
										if not Targets.Players.Enabled and entity.Player then continue end
										if not Targets.NPCs.Enabled and entity.NPC then continue end

										local data = clones[entity.Character]
										if data and data.TargetCF and (entity.RootPart.Position - myPos).Magnitude <= MaxRange.Value then
											if data.Hovered or rayIntersectsBox(ray.Origin, ray.Direction, data.TargetCF, data.Size, 0.75) then
												local targetPart = entity.Head or entity.RootPart
												if Targets.Walls.Enabled and entitylib.Wallcheck(ray.Origin, targetPart.Position, args[2]) then
													continue
												end
												args[1] = Ray.new(ray.Origin, (targetPart.Position - ray.Origin).Unit * ray.Direction.Magnitude)
												return oldNamecall(self, table.unpack(args))
											end
										end
									end
								end
							end
						end
					end
					return oldNamecall(self, ...)
				end))
			end

			Backtrack:Clean(runService.RenderStepped:Connect(function()
				if not entitylib.isAlive then
					cleanupAll()
					return
				end
				if cloneFolder.Parent ~= gameCamera then
					cloneFolder.Parent = gameCamera
				end

				local now = os.clock()
				local window = Delay.Value / 1000
				local localPos = entitylib.character.RootPart.Position
				local tool = TouchAttack.Enabled and getTool()
				local interest = tool and tool:FindFirstChildWhichIsA('TouchTransmitter', true)
				local active = {}

				for _, entity in entitylib.List do
					local char = entity.Character
					if not entity.Targetable or not char or not entity.RootPart then
						if char then cleanupEntity(char) end
						continue
					end
					if not Targets.Players.Enabled and entity.Player then
						cleanupEntity(char)
						continue
					end
					if not Targets.NPCs.Enabled and entity.NPC then
						cleanupEntity(char)
						continue
					end

					local root = entity.RootPart
					local distFromSelf = (root.Position - localPos).Magnitude
					if distFromSelf > MaxRange.Value then
						cleanupEntity(char)
						continue
					end

					active[char] = true

					local prevSet = lastSetCFrames[char]
					local curCF = root.CFrame
					if not prevSet or (curCF.Position - prevSet.Position).Magnitude > 0.35 then
						realCFrames[char] = curCF
					end
					local liveCF = realCFrames[char] or curCF

					local data = clones[char]
					if not data or not data.Model or not data.Model.Parent then
						data = createCharacterClone(entity)
						clones[char] = data
					end
					if not data then continue end

					local size = Vector3.new(4, 5, 2)
					if char.GetExtentsSize then
						local ok, ext = pcall(char.GetExtentsSize, char)
						if ok and ext then
							size = ext
						end
					end
					data.Size = size
					data.RealCF = liveCF

					local targetCF
					if OffsetMode.Value == 'LookVector' then
						targetCF = liveCF * CFrame.new(0, 0, Distance.Value)
					else
						local recs = history[char]
						if not recs then
							recs = {}
							history[char] = recs
						end
						table.insert(recs, {Time = now, CFrame = liveCF})
						while #recs > 0 and (now - recs[1].Time) > window do
							table.remove(recs, 1)
						end
						targetCF = recs[1] and recs[1].CFrame or liveCF
					end

					data.TargetCF = targetCF
					local hovered = isMouseHoveringClone(targetCF, size)
					data.Hovered = hovered

					updateCloneAppearance(data, entity, targetCF, curCF)

					vape.BacktrackTargets[char] = {
						CFrame = targetCF,
						RealCFrame = liveCF,
						Size = size,
						Clone = data.Model,
						Hovered = hovered
					}

					if Mode.Value == 'Teleport' then
						if hovered then
							if not Targets.Walls.Enabled or not entitylib.Wallcheck(localPos, targetCF.Position) then
								root.CFrame = targetCF
								lastSetCFrames[char] = targetCF
							end
						else
							restoreRealRoot(char)
						end
					else
						restoreRealRoot(char)
					end

					if TouchAttack.Enabled and interest and firetouchinterest then
						local handle = interest.Parent
						if (hovered or (handle.Position - targetCF.Position).Magnitude <= 8) and inputService:IsMouseButtonPressed(0) then
							if not Targets.Walls.Enabled or not entitylib.Wallcheck(localPos, root.Position) then
								targetinfo.Targets[entity] = now + 1
								firetouchinterest(handle, root, 1)
								firetouchinterest(handle, root, 0)
							end
						end
					end
				end

				for char in clones do
					if not active[char] then
						cleanupEntity(char)
					end
				end
			end))
		else
			cleanupAll()
		end
	end,
	Tooltip = 'Clones player characters to create a backtrack hitbox you can hover or hook'
})
Targets = Backtrack:CreateTargets({
	Players = true,
	NPCs = true
})
Mode = Backtrack:CreateDropdown({
	Name = 'Mode',
	List = {'Teleport', 'Raycast'},
	Default = 'Teleport',
	Function = updateVisibility,
	Tooltip = 'Teleport - Teleports the target character to the fake clone when hovered\nRaycast - Hooks raycasts hitting/hovering the fake clone without teleporting'
})
OffsetMode = Backtrack:CreateDropdown({
	Name = 'Position',
	List = {'LookVector', 'History'},
	Default = 'LookVector',
	Function = updateVisibility,
	Tooltip = 'LookVector - Places the fake clone behind the root LookVector\nHistory - Trails the fake clone along recorded past positions'
})
Distance = Backtrack:CreateSlider({
	Name = 'Distance',
	Min = 1,
	Max = 25,
	Default = 10,
	Decimal = 10,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
Delay = Backtrack:CreateSlider({
	Name = 'Backtrack Time',
	Min = 50,
	Max = 600,
	Default = 200,
	Suffix = 'ms'
})
HoverRadius = Backtrack:CreateSlider({
	Name = 'Hover Radius',
	Min = 10,
	Max = 150,
	Default = 45,
	Suffix = 'px'
})
MaxRange = Backtrack:CreateSlider({
	Name = 'Max Range',
	Min = 10,
	Max = 500,
	Default = 150,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
TouchAttack = Backtrack:CreateToggle({
	Name = 'Melee Hit',
	Default = true,
	Tooltip = 'Fires tool TouchInterest hits when clicking on a fake clone'
})
Visuals = Backtrack:CreateToggle({
	Name = 'Visuals',
	Default = true,
	Function = updateVisibility
})
CloneColor = Backtrack:CreateColorSlider({
	Name = 'Clone Color',
	DefaultHue = 0.58,
	DefaultSat = 0.8,
	DefaultValue = 1,
	DefaultOpacity = 0.55
})
updateVisibility()
