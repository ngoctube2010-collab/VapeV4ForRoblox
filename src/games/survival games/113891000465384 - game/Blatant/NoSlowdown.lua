run(function()
	local NoSlowdown
	
	local function LocalAdded(entity)
		NoSlowdown:Clean(entity.Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
			entity.Humanoid.WalkSpeed = math.max(lplr.Character:GetAttribute('Sprinting') and 16 * 1.4 or 16, entity.Humanoid.WalkSpeed)
		end))
	
		entity.Humanoid.WalkSpeed = math.max(lplr.Character:GetAttribute('Sprinting') and 16 * 1.4 or 16, entity.Humanoid.WalkSpeed)
	end
	
	NoSlowdown = vape.Categories.Blatant:CreateModule({
		Name = 'NoSlowdown',
		Function = function(callback)
			if callback then
				NoSlowdown:Clean(entitylib.Events.LocalAdded:Connect(LocalAdded))
				if entitylib.isAlive then
					task.spawn(LocalAdded, entitylib.character)
				end
			end
		end,
		Tooltip = 'Prevent slowdown from using items.'
	})
end)
