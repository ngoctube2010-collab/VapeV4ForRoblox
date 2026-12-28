run(function()
	local InstantHitreg
	local old
	
	InstantHitreg = vape.Categories.Combat:CreateModule({
		Name = 'InstantHitreg',
		Function = function(callback)
			if callback then
				old = hookfunction(task.delay, function(...)
					local _, func = ...
					if debug.info(func, 'n') == 'impact' then
						return task.spawn(select(2, ...))
					end
	
					return old(...)
				end)
			else
				if old then
					restorefunction(task.delay)
					old = nil
				end
			end
		end,
		Tooltip = 'Instantly register impacts from weapons.'
	})
end)
