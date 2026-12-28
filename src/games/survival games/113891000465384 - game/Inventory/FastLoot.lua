run(function()
	local FastLoot
	local old
	
	FastLoot = vape.Categories.Inventory:CreateModule({
		Name = 'FastLoot',
		Function = function(callback)
			if callback then
				old = hookfunction(sg.Playback.new, function(...)
					local callback = select(4, ...)
					local chest = debug.getstack(2, 1)
					local take = debug.getupvalue(2, 13)
					local holder = debug.getupvalue(2, 14)
					local check1, check2 = debug.getupvalue(callback, 1), debug.getupvalue(callback, 2)
	
					task.delay(math.max(0, (chest.startsAt + sg.Reveal.serverMinSeconds(chest.cards)) - workspace:GetServerTimeNow()), function()
						callback()
	
						if check1 == check2 then
							take(check2, 0)
							holder.close()
						end
					end)
	
					return old(...)
				end)
			else
				if old then
					restorefunction(sg.Playback.new)
					old = nil
				end
			end
		end,
		Tooltip = 'Allow you to fast loot chests.'
	})
end)
