local AutoReload
local Threshold
local lastReload = 0

local ammoAttrs = {'Ammo', 'Mag', 'Clip', 'MagAmmo', 'Bullets'}

local function getCurrentAmmo(tool)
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

local function triggerReload()
	local remote = ls.getReloadRemote()
	if remote then
		pcall(function()
			remote:FireServer()
		end)
	end
	ls.tapButton('Reload')
end

AutoReload = vape.Categories.Combat:CreateModule({
	Name = 'AutoReload',
	Function = function(callback)
		if callback then
			repeat
				local tool = ls.getGunTool()
				if tool then
					local ammo = getCurrentAmmo(tool)
					if ammo and ammo <= Threshold.Value and os.clock() - lastReload > 1.2 then
						lastReload = os.clock()
						triggerReload()
					end
				end
				task.wait(0.15)
			until not AutoReload.Enabled
		end
	end,
	Tooltip = 'Automatically reloads your gun when magazine is empty or low'
})
Threshold = AutoReload:CreateSlider({
	Name = 'Ammo Threshold',
	Min = 0,
	Max = 10,
	Default = 0
})
