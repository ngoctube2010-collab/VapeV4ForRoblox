run(function()
	local NoSpread
	local old
	
	NoSpread = vape.Categories.Blatant:CreateModule({
		Name = 'NoSpread',
		Function = function(callback)
			if callback then
				old = hookfunction(sg.Projectile.spread, function(...)
					local args = table.pack(...)
					args[4] = 0
					return old(unpack(args, 1, args.n))
				end)
			else
				if old then
					restorefunction(sg.Projectile.spread)
					old = nil
				end
			end
		end,
		Tooltip = 'lol'
	})
	
end)
