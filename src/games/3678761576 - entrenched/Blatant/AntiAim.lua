local AntiAim
local Mode
local Method
local XMode
local YMode
local ZMode
local Speed
local Range
local JitterSpeed
local FakeAngle
local FakeDelay

local runService = game:GetService('RunService')
local playersService = game:GetService('Players')
local lplr = playersService.LocalPlayer
local entitylib = vape and vape.Libraries and vape.Libraries.Entity or _G.entitylib

local setLookRemote = ReplicatedStorage and ReplicatedStorage:FindFirstChild('SetLookAngles')

local function getRoot()
	if entitylib and entitylib.character and entitylib.character.RootPart then
		return entitylib.character.RootPart
	end
	local char = lplr and lplr.Character
	if char then
		return char:FindFirstChild('HumanoidRootPart') or char:FindFirstChild('Torso')
	end
	return nil
end

local function getHumanoid()
	if entitylib and entitylib.character and entitylib.character.Humanoid then
		return entitylib.character.Humanoid
	end
	local char = lplr and lplr.Character
	if char then
		return char:FindFirstChildOfClass('Humanoid')
	end
	return nil
end

local function setRootCFrame(cf)
	local root = getRoot()
	if not root then return end
	local hum = getHumanoid()
	if hum then
		hum.AutoRotate = false
	end
	root.CFrame = cf
end

local function setAngularVelocity(vx, vy, vz)
	local root = getRoot()
	if not root then return end
	local orig = root.AssemblyAngularVelocity
	root.AssemblyAngularVelocity = Vector3.new(
		XMode.Enabled and vx or orig.X,
		YMode.Enabled and vy or orig.Y,
		ZMode.Enabled and vz or orig.Z
	)
end

local lastJitter = 0
local fakeAngleActive = false

AntiAim = vape.Categories.Blatant:CreateModule({
	Name = 'AntiAim',
	Function = function(callback)
		if callback then
			AntiAim:Clean(runService.PreSimulation:Connect(function()
				if not entitylib or not entitylib.isAlive then return end

				local root = getRoot()
				if not root then return end

				local now = os.clock()

				if Mode.Value == 'Spin' then
					if Method.Value == 'CFrame' then
						local hum = getHumanoid()
						if hum and hum.Sit then return end
						local val = math.rad((now * (20 * Speed.Value)) % 360)
						local x, y, z = root.CFrame:ToOrientation()
						root.CFrame = CFrame.new(root.Position) *
							CFrame.Angles(XMode.Enabled and val or x,
											YMode.Enabled and val or y,
											ZMode.Enabled and val or z)
					elseif Method.Value == 'RotVelocity' then
						if getHumanoid() and getHumanoid().Sit then return end
						setAngularVelocity(Speed.Value, Speed.Value, Speed.Value)
					end

				elseif Mode.Value == 'Jitter' then
					if now - lastJitter >= (1 / math.max(JitterSpeed.Value, 1)) then
						lastJitter = now
						local angX = math.rad(math.random(-Range.Value, Range.Value))
						local angY = math.rad(math.random(-Range.Value, Range.Value))
						local angZ = math.rad(math.random(-Range.Value, Range.Value))
						root.CFrame = CFrame.new(root.Position) *
							CFrame.Angles(XMode.Enabled and angX or 0,
										YMode.Enabled and angY or 0,
										ZMode.Enabled and angZ or 0)
					end

				elseif Mode.Value == 'LookAngles' then
					if setLookRemote and setLookRemote:IsA('RemoteEvent') then
						local pitch = math.rad(math.random(-80, 80))
						local yaw = math.rad(math.random(-180, 180))
						local roll = math.rad(math.random(-180, 180))
						pcall(function()
							setLookRemote:FireServer(pitch, yaw, roll)
						end)
					end

				elseif Mode.Value == 'FakeAngle' then
					if now - (fakeAngleActive and 0 or 0) >= (1 / math.max(FakeDelay.Value, 1)) then
						fakeAngleActive = not fakeAngleActive
						local angY = fakeAngleActive and math.rad(FakeAngle.Value) or 0
						root.CFrame = CFrame.new(root.Position) * CFrame.Angles(0, angY, 0)
					end
				end
			end))
		else
			local root = getRoot()
			if root then
				local hum = getHumanoid()
				if hum then
					hum.AutoRotate = true
				end
			end
			fakeAngleActive = false
		end
	end,
	Tooltip = 'Disrupts your character aim angles to confuse enemy aim assist.'
})

Mode = AntiAim:CreateDropdown({
	Name = 'Mode',
	List = {'Spin', 'Jitter', 'LookAngles', 'FakeAngle'},
	Tooltip = 'Spin - Rotates your character continuously\nJitter - Randomly snaps angles\nLookAngles - Manipulates server look angles\nFakeAngle - Alternates between real and fake yaw'
})

Method = AntiAim:CreateDropdown({
	Name = 'Spin Method',
	List = {'CFrame', 'RotVelocity'},
	Tooltip = 'CFrame - Directly sets character orientation\nRotVelocity - Sets physics angular velocity'
})

XMode = AntiAim:CreateToggle({
	Name = 'Spin X',
	Default = false
})

YMode = AntiAim:CreateToggle({
	Name = 'Spin Y',
	Default = true
})

ZMode = AntiAim:CreateToggle({
	Name = 'Spin Z',
	Default = false
})

Speed = AntiAim:CreateSlider({
	Name = 'Spin Speed',
	Min = 1,
	Max = 100,
	Default = 40
})

Range = AntiAim:CreateSlider({
	Name = 'Jitter Range',
	Min = 1,
	Max = 180,
	Default = 90,
	Suffix = function(val)
		return val == 1 and '°' or '°'
	end
})

JitterSpeed = AntiAim:CreateSlider({
	Name = 'Jitter Rate',
	Min = 1,
	Max = 60,
	Default = 20,
	Suffix = function(val)
		return val == 1 and 'hz' or 'hz'
	end
})

FakeAngle = AntiAim:CreateSlider({
	Name = 'Fake Yaw',
	Min = 1,
	Max = 360,
	Default = 90,
	Suffix = function(val)
		return val == 1 and '°' or '°'
	end
})

FakeDelay = AntiAim:CreateSlider({
	Name = 'Fake Delay',
	Min = 1,
	Max = 60,
	Default = 20,
	Suffix = function(val)
		return val == 1 and 'hz' or 'hz'
	end
})

-- Visibility toggles based on mode
local function updateVisibility()
	local isSpin = Mode.Value == 'Spin'
	local isJitter = Mode.Value == 'Jitter'
	local isFake = Mode.Value == 'FakeAngle'

	Method.Object.Visible = isSpin
	XMode.Object.Visible = isSpin or isJitter
	YMode.Object.Visible = isSpin or isJitter
	ZMode.Object.Visible = isSpin or isJitter
	Speed.Object.Visible = isSpin
	Range.Object.Visible = isJitter
	JitterSpeed.Object.Visible = isJitter
	FakeAngle.Object.Visible = isFake
	FakeDelay.Object.Visible = isFake
end

Mode.Function = function(_)
	updateVisibility()
end
