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
local tweenService = cloneref(game:GetService('TweenService'))
local httpService = cloneref(game:GetService('HttpService'))
local textChatService = cloneref(game:GetService('TextChatService'))
local collectionService = cloneref(game:GetService('CollectionService'))
local contextActionService = cloneref(game:GetService('ContextActionService'))
local guiService = cloneref(game:GetService('GuiService'))
local coreGui = cloneref(game:GetService('CoreGui'))
local starterGui = cloneref(game:GetService('StarterGui'))
local debrisService = cloneref(game:GetService('Debris'))

local gameCamera = workspace.CurrentCamera
local lplr = playersService.LocalPlayer

local vape = shared.vape
local entitylib = vape.Libraries.entity
local targetinfo = vape.Libraries.targetinfo
local sessioninfo = vape.Libraries.sessioninfo
local uipallet = vape.Libraries.uipallet
local tween = vape.Libraries.tween
local color = vape.Libraries.color
local whitelist = vape.Libraries.whitelist
local prediction = vape.Libraries.prediction
local getfontbounds = vape.Libraries.getfontbounds
local getvapeasset = vape.Libraries.getvapeasset

local ClientEvents = replicatedStorage:WaitForChild('ClientEvents', 10) or replicatedStorage:FindFirstChild('ClientEvents')
local ServerEvents = replicatedStorage:WaitForChild('ServerEvents', 10) or replicatedStorage:FindFirstChild('ServerEvents')
local Customization = replicatedStorage:WaitForChild('Customization', 10) or replicatedStorage:FindFirstChild('Customization')
local SkinSystem = replicatedStorage:WaitForChild('SkinSystem', 10) or replicatedStorage:FindFirstChild('SkinSystem')
local Bullet = replicatedStorage:WaitForChild('Bullet', 10) or replicatedStorage:FindFirstChild('Bullet')

local ClientModule
task.spawn(function()
	local success, mod = pcall(function()
		return require(replicatedStorage:WaitForChild('ClientModule', 5))
	end)
	if success then
		ClientModule = mod
	end
end)

local function getTool()
	local char = lplr.Character
	if not char then return nil end
	for _, tool in char:GetChildren() do
		if tool:IsA('Tool') and tool:GetAttribute('ToolType') then
			return tool
		end
	end
	return nil
end

local function isEnemy(plr)
	if not plr or plr == lplr then return false end
	if lplr.Team and plr.Team then
		return plr.Team ~= lplr.Team
	end
	return true
end

local function isAlive(plr, char)
	char = char or (plr and plr.Character)
	if not char then return false end
	local hum = char:FindFirstChildOfClass('Humanoid')
	return hum and hum.Health > 0
end

local ignoredAimToolTypes = {
	Binoculars = true
}

local function getAimRay(char)
	local tool = char and char:FindFirstChildWhichIsA('Tool')
	if tool then
		local toolType = tool:GetAttribute('ToolType')
		if typeof(toolType) == 'string' and ignoredAimToolTypes[toolType] then
			return nil, nil
		end

		local hold = tool:FindFirstChild('Hold')
		local aimPoint = hold and hold:FindFirstChild('AimPoint')
		if aimPoint and aimPoint:IsA('Attachment') then
			local cf = aimPoint.WorldCFrame
			local dir = cf.LookVector
			local origin = cf.Position
			local effects = hold:FindFirstChild('Effects')
			if effects and effects:IsA('Attachment') then
				local proj = (effects.WorldPosition - origin):Dot(dir)
				origin = origin + dir * math.max(proj, 0)
			end
			return origin, dir
		end
	end

	return nil, nil
end

local function collection(tags, module, customadd, customremove)
	tags = typeof(tags) ~= 'table' and {tags} or tags
	local objs, connections = {}, {}

	for _, tag in tags do
		table.insert(connections, collectionService:GetInstanceAddedSignal(tag):Connect(function(v)
			if customadd then
				customadd(objs, v, tag)
				return
			end
			table.insert(objs, v)
		end))
		table.insert(connections, collectionService:GetInstanceRemovedSignal(tag):Connect(function(v)
			if customremove then
				customremove(objs, v, tag)
				return
			end
			v = table.find(objs, v)
			if v then
				table.remove(objs, v)
			end
		end))

		for _, v in collectionService:GetTagged(tag) do
			if customadd then
				customadd(objs, v, tag)
				continue
			end
			table.insert(objs, v)
		end
	end

	local cleanFunc = function(self)
		for _, v in connections do
			v:Disconnect()
		end
		table.clear(connections)
		table.clear(objs)
		table.clear(self)
	end
	if module then
		module:Clean(cleanFunc)
	end
	return objs, cleanFunc
end

for _, v in {'AutoClicker', 'TriggerBot', 'HitBoxes', 'Killaura'} do
	vape:Remove(v)
end
