run(function()
	local HitBoxes
	local Expand
	local old
	
	HitBoxes = vape.Categories.Blatant:CreateModule({
		Name = 'HitBoxes',
		Function = function(callback)
			if callback then
				old = hookfunction(debug.getupvalue(sg.Flight.cast, 2), function(...)
					local args = table.pack(...)
					args[3] += Expand.Value
					return old(unpack(args, 1, args.n))
				end)
			else
				if old then
					restorefunction(debug.getupvalue(sg.Flight.cast, 2))
					old = nil
				end
			end
		end,
		Tooltip = 'Expand hitboxes with projectiles.'
	})
	Expand = HitBoxes:CreateSlider({
		Name = 'Expand amount',
		Min = 0,
		Max = 2,
		Default = 2,
		Decimal = 10,
		Suffix = function(val)
			return val == 1 and 'stud' or 'studs'
		end
	})
end)
