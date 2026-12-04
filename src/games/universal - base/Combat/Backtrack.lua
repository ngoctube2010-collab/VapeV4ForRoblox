local Backtrack
local Targets
local Mode
local Delay
local Range
local Smart
local RaycastToggle
local Visuals
local GhostColor

local history = {}
local ghosts = {}
local hooked = false
local oldNamecall

vape.BacktrackTargets = vape.BacktrackTargets or {}

local function removeGhost(char)
	local ghost = ghosts[char]
	if ghost then
		if ghost.Box then
			ghost.Box:Destroy()
		end
		ghosts[char] = nil
	end
	history[char] = nil
	if vape.BacktrackTargets then
		vape.BacktrackTargets[char] = nil
	end
end

local function updateGhostVisual(entity, cf, size)
	local char = entity.Character
	if not Visuals.Enabled or not cf then
		if ghosts[char] and ghosts[char].Box then
			ghosts[char].Box.Parent = nil
		end
		return
	end

	local ghost = ghosts[char]
	if not ghost then
		local part = Instance.new('Part')
		part.Name = 'BacktrackGhost'
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Material = Enum.Material.Neon

		local box = Instance.new('SelectionBox')
		box.LineThickness = 0.02
		box.Adornee = part
		box.Parent = part

		ghost = {Box = part, Outline = box}
		ghosts[char] = ghost
	end

	local col = Color3.fromHSV(GhostColor.Hue, GhostColor.Sat, GhostColor.Value)
	local part = ghost.Box
	part.Size = size
	part.CFrame = cf
	part.Color = col
	part.Transparency = 1 - math.clamp(GhostColor.Opacity * 0.6, 0.05, 0.85)
	ghost.Outline.Color3 = col
	ghost.Outline.Transparency = 1 - GhostColor.Opacity
	part.Parent = gameCamera
end

local function rayIntersectsBox(origin, direction, boxCF, boxSize)
	local localOrigin = boxCF:PointToObjectSpace(origin)
	local localDir = boxCF:VectorToObjectSpace(direction)
	local half = (boxSize * 0.5) + Vector3.new(0.25, 0.25, 0.25)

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

local function getBestRecord(records, localPos, now, window)
	local best = nil
	local bestDist = math.huge

	if Smart.Enabled then
		for i = #records, 1, -1 do
			local rec = records[i]
			if now - rec.Time <= window then
				local d = (rec.CFrame.Position - localPos).Magnitude
				if d < bestDist then
					bestDist = d
					best = rec
				end
			end
		end
	else
		best = records[1]
	end

	return best
end

local function updateVisibility()
	if RaycastToggle and RaycastToggle.Object then
		RaycastToggle.Object.Visible = Mode.Value == 'Ghost'
	end
	if GhostColor and GhostColor.Object then
		GhostColor.Object.Visible = Visuals.Enabled
	end
end

Backtrack = vape.Categories.Combat:CreateModule({
	Name = 'Backtrack',
	Function = function(callback)
		if callback then
			if not hooked and hookmetamethod then
				hooked = true
				local wrap = newcclosure or function(f) return f end

				oldNamecall = hookmetamethod(game, '__namecall', wrap(function(self, ...)
					if Backtrack.Enabled and Mode.Value == 'Ghost' and RaycastToggle.Enabled and not checkcaller() and self == workspace then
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

										local ghost = ghosts[entity.Character]
										if ghost and ghost.BestCFrame and (entity.RootPart.Position - myPos).Magnitude <= Range.Value then
											if rayIntersectsBox(origin, direction, ghost.BestCFrame, ghost.Size) then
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
						end
					end
					return oldNamecall(self, ...)
				end))
			end

			Backtrack:Clean(runService.Heartbeat:Connect(function()
				if not entitylib.isAlive then
					for char in ghosts do
						removeGhost(char)
					end
					return
				end

				local now = os.clock()
				local window = Delay.Value / 1000
				local localPos = entitylib.character.RootPart.Position
				local tool = getTool()
				local interest = tool and tool:FindFirstChildWhichIsA('TouchTransmitter', true)
				local active = {}

				for _, entity in entitylib.List do
					local char = entity.Character
					if not entity.Targetable or not char or not entity.RootPart then
						if char then removeGhost(char) end
						continue
					end
					if not Targets.Players.Enabled and entity.Player then
						removeGhost(char)
						continue
					end
					if not Targets.NPCs.Enabled and entity.NPC then
						removeGhost(char)
						continue
					end

					active[char] = true
					local records = history[char]
					if not records then
						records = {}
						history[char] = records
					end

					local root = entity.RootPart
					local liveCF = root.CFrame
					local size = Vector3.new(4, 5, 2)
					if char.GetExtentsSize then
						local ok, ext = pcall(char.GetExtentsSize, char)
						if ok and ext then
							size = ext
						end
					end

					table.insert(records, {
						Time = now,
						CFrame = liveCF
					})

					while #records > 0 and (now - records[1].Time) > window do
						table.remove(records, 1)
					end

					local dist = (liveCF.Position - localPos).Magnitude
					if dist > Range.Value then
						if ghosts[char] then
							ghosts[char].BestCFrame = nil
							if ghosts[char].Box then ghosts[char].Box.Parent = nil end
						end
						vape.BacktrackTargets[char] = nil
						continue
					end

					local best = getBestRecord(records, localPos, now, window)
					if best then
						local isCloser = (best.CFrame.Position - localPos).Magnitude <= dist + 0.1
						local targetCF = (not Smart.Enabled or isCloser) and best.CFrame or nil

						if targetCF then
							updateGhostVisual(entity, targetCF, size)
							if ghosts[char] then
								ghosts[char].BestCFrame = targetCF
								ghosts[char].Size = size
							end
							vape.BacktrackTargets[char] = targetCF

							if Mode.Value == 'Position' then
								if not Targets.Walls.Enabled or not entitylib.Wallcheck(localPos, targetCF.Position) then
									root.CFrame = targetCF
								end
							elseif interest and firetouchinterest then
								local handle = interest.Parent
								local toolDist = (handle.Position - targetCF.Position).Magnitude
								if toolDist <= 6 and inputService:IsMouseButtonPressed(0) then
									if not Targets.Walls.Enabled or not entitylib.Wallcheck(localPos, targetCF.Position) then
										targetinfo.Targets[entity] = now + 1
										firetouchinterest(handle, root, 1)
										firetouchinterest(handle, root, 0)
									end
								end
							end
						elseif ghosts[char] then
							ghosts[char].BestCFrame = nil
							if ghosts[char].Box then ghosts[char].Box.Parent = nil end
							vape.BacktrackTargets[char] = nil
						else
							vape.BacktrackTargets[char] = nil
						end
					end
				end

				for char in history do
					if not active[char] then
						removeGhost(char)
					end
				end
			end))
		else
			for char in history do
				removeGhost(char)
			end
			for char in ghosts do
				removeGhost(char)
			end
			table.clear(vape.BacktrackTargets)
		end
	end,
	Tooltip = 'Allows hitting enemies at their previous recorded positions'
})
Targets = Backtrack:CreateTargets({
	Players = true,
	NPCs = true
})
Mode = Backtrack:CreateDropdown({
	Name = 'Mode',
	List = {'Ghost', 'Position'},
	Default = 'Ghost',
	Function = updateVisibility,
	Tooltip = 'Ghost - Keeps visuals normal and hits recorded ghost box\nPosition - Holds enemy RootPart at their recorded position'
})
Delay = Backtrack:CreateSlider({
	Name = 'Backtrack Time',
	Min = 50,
	Max = 600,
	Default = 200,
	Suffix = 'ms'
})
Range = Backtrack:CreateSlider({
	Name = 'Max Range',
	Min = 5,
	Max = 50,
	Default = 20,
	Decimal = 10,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
Smart = Backtrack:CreateToggle({
	Name = 'Smart',
	Default = true,
	Tooltip = 'Picks the recorded position closest to you'
})
RaycastToggle = Backtrack:CreateToggle({
	Name = 'Raycast',
	Default = true,
	Tooltip = 'Redirects weapon raycasts hitting backtracked ghosts'
})
Visuals = Backtrack:CreateToggle({
	Name = 'Visuals',
	Default = true,
	Function = updateVisibility
})
GhostColor = Backtrack:CreateColorSlider({
	Name = 'Color',
	DefaultHue = 0.6,
	DefaultSat = 0.8,
	DefaultValue = 1,
	DefaultOpacity = 0.5
})
updateVisibility()
