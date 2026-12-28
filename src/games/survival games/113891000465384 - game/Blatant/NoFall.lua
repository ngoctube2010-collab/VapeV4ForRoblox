run(function()
	local NoFall
	
	NoFall = vape.Categories.Blatant:CreateModule({
		Name = 'NoFall',
		Function = function(callback)
			if callback then
				NoFall:Clean(runService.Heartbeat:Connect(function()
					if entitylib.isAlive then
						local velo = entitylib.character.RootPart.AssemblyLinearVelocity
						entitylib.character.RootPart.AssemblyLinearVelocity = Vector3.new(velo.X, math.max(velo.Y, -80), velo.Z)
					end
				end))
			end
		end,
		Tooltip = 'Prevents taking fall damage.'
	})
end)
