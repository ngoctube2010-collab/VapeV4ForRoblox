local DodgeAimLine
local DodgeRadius
local MaxRange
local Wallcheck
local AvoidObstacles
local OnlyMoving

local rayCheck = RaycastParams.new()
rayCheck.FilterType = Enum.RaycastFilterType.Exclude
rayCheck.RespectCanCollide = true
rayCheck.IgnoreWater = true

local sightParams = RaycastParams.new()
sightParams.FilterType = Enum.RaycastFilterType.Exclude
sightParams.RespectCanCollide = true
sightParams.IgnoreWater = true

local module, old
local lastSide = Vector3.new(1, 0, 0)
local bodyPartNames = {'Head', 'HumanoidRootPart', 'UpperTorso', 'Torso', 'LowerTorso'}

local function isBodyExposed(origin, threatChar, localChar)
	sightParams.FilterDescendantsInstances = {threatChar, localChar, gameCamera}
	for _, name in bodyPartNames do
		local part = localChar:FindFirstChild(name)
		if part and part:IsA('BasePart') then
			local delta = part.Position - origin
			if delta.Magnitude < 0.001 or not workspace:Raycast(origin, delta, sightParams) then
				return true
			end
		end
	end
	return false
end

local function isPathClear(root, localPos, dirVec, threatChar)
	rayCheck.FilterDescendantsInstances = {lplr.Character, gameCamera, threatChar}
	rayCheck.CollisionGroup = root.CollisionGroup

	local wallHit = workspace:Blockcast(
		root.CFrame,
		Vector3.new(1, entitylib.character.HipHeight + (root.Size.Y / 2), 1),
		dirVec * 4,
		rayCheck
	)
	if wallHit then
		return false
	end

	local groundHit = workspace:Raycast(localPos + dirVec * 4, Vector3.new(0, -70, 0), rayCheck)
	return groundHit ~= nil
end

DodgeAimLine = vape.Categories.Blatant:CreateModule({
	Name = 'DodgeAimLine',
	Function = function(callback)
		if callback then
			if not module then
				local suc = pcall(function()
					module = require(lplr.PlayerScripts.PlayerModule).controls
				end)
				if not suc then
					module = {}
				end
			end

			old = module.moveFunction
			module.moveFunction = function(self, vec, face)
				if not old then return end
				if entitylib.isAlive and (not OnlyMoving.Enabled or vec.Magnitude > 0.05) then
					local root = entitylib.character.RootPart
					local localPos = root.Position
					local maxDist = MaxRange.Value
					local radius = DodgeRadius.Value

					local bestDist = math.huge
					local bestDir, bestPerp, bestChar

					for _, plr in playersService:GetPlayers() do
						if not isEnemy(plr) then continue end

						local char = plr.Character
						if not isAlive(plr, char) then continue end

						local origin, dir = getAimRay(char)
						if not origin or not dir or dir.Magnitude < 0.001 then continue end

						local unitDir = dir.Unit
						local toSelf = localPos - origin
						local proj = toSelf:Dot(unitDir)
						if proj <= 0 or proj > maxDist then continue end

						local closestPoint = origin + unitDir * proj
						local perpVec = localPos - closestPoint
						local perpDist = perpVec.Magnitude
						if perpDist > radius or perpDist >= bestDist then continue end

						if Wallcheck.Enabled and not isBodyExposed(origin, char, lplr.Character) then
							continue
						end

						bestDist = perpDist
						bestDir = unitDir
						bestPerp = perpVec
						bestChar = char
					end

					if bestDir then
						local sideA = Vector3.new(-bestDir.Z, 0, bestDir.X)
						if sideA.Magnitude < 0.01 then
							sideA = root.CFrame.RightVector * Vector3.new(1, 0, 1)
						end
						sideA = sideA.Magnitude > 0.001 and sideA.Unit or Vector3.new(1, 0, 0)
						local sideB = -sideA

						local perpFlat = Vector3.new(bestPerp.X, 0, bestPerp.Z)
						local dodgeSide
						if perpFlat.Magnitude > 0.25 then
							dodgeSide = perpFlat:Dot(sideA) >= 0 and sideA or sideB
						else
							dodgeSide = lastSide:Dot(sideA) >= 0 and sideA or sideB
						end

						if AvoidObstacles.Enabled and not isPathClear(root, localPos, dodgeSide, bestChar) then
							if isPathClear(root, localPos, -dodgeSide, bestChar) then
								dodgeSide = -dodgeSide
							else
								dodgeSide = nil
							end
						end

						if dodgeSide then
							lastSide = dodgeSide
							return old(self, dodgeSide, false)
						end
					end
				end

				return old(self, vec, face)
			end
		else
			if module and old then
				module.moveFunction = old
			end
		end
	end,
	Tooltip = 'Automatically strafes out of enemy aim lines'
})
DodgeRadius = DodgeAimLine:CreateSlider({
	Name = 'Dodge Radius',
	Min = 1,
	Max = 20,
	Default = 6,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
MaxRange = DodgeAimLine:CreateSlider({
	Name = 'Max Range',
	Min = 50,
	Max = 1500,
	Default = 500,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
Wallcheck = DodgeAimLine:CreateToggle({
	Name = 'Wallcheck',
	Default = true
})
AvoidObstacles = DodgeAimLine:CreateToggle({
	Name = 'Avoid Obstacles',
	Default = true
})
OnlyMoving = DodgeAimLine:CreateToggle({
	Name = 'Only While Moving',
	Default = false
})
