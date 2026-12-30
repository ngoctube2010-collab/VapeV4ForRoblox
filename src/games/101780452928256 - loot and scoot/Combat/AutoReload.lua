local AutoReload
local Threshold
local lastReload = 0

local function triggerReload()
	local remote = ls.getReloadRemote()
	if remote then
		pcall(function()
			remote:FireServer()
		end)
	end
end

AutoReload = vape.Categories.Combat:CreateModule({
	Name = 'AutoReload',
	Function = function(callback)
		if callback then
			repeat
				local tool = ls.getGunTool()
				if tool then
					local ammo = ls.getAmmo(tool)
					if ammo and ammo <= Threshold.Value and os.clock() - lastReload > 1.2 then
						lastReload = os.clock()
						triggerReload()
					end
				end
				task.wait(0.15)
			until not AutoReload.Enabled
		end
	end,
	Tooltip = 'Automatically fires ReloadRequest when magazine is empty or low'
})
Threshold = AutoReload:CreateSlider({
	Name = 'Ammo Threshold',
	Min = 0,
	Max = 10,
	Default = 0
})
