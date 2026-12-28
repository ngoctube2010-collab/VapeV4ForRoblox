run(function()
	local AutoQueue
	local Delay
	local Notification
	
	local function Requeue()
		AutoQueue:Clean(task.delay(Delay.Value, function()
			sg.Again.join()
		end))
	
		if Notification.Enabled and Delay.Value > 0 then
			notif('AutoQueue', 'Playing again in '..string.format('%.1f', Delay.Value)..' seconds!', Delay.Value)
		end
	end
	
	AutoQueue = vape.Categories.Utility:CreateModule({
		Name = 'AutoQueue',
		Function = function(callback)
			if callback then
				AutoQueue:Clean(sg.MatchController.Result:Connect(Requeue))
				AutoQueue:Clean(sg.DeathScreen.Changed:Connect(function()
					if sg.DeathScreen.showing() then
						Requeue()
					end
				end))
			end
		end,
		Tooltip = 'Automatically requeue after the match ends.'
	})
	Delay = AutoQueue:CreateSlider({
		Name = 'Delay',
		Min = 0,
		Max = 2,
		Default = 1,
		Decimal = 10,
		Suffix = function(val)
			return val == 1 and 'second' or 'seconds'
		end
	})
	Notification = AutoQueue:CreateToggle({
		Name = 'Notification',
		Default = true
	})
end)
