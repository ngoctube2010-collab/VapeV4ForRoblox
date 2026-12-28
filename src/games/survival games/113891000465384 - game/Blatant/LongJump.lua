run(function()
	local Mode
	local Value
	local Bypass
	
	LongJump = vape.Categories.Blatant:CreateModule({
		Name = 'LongJump',
		Function = function(callback)
			if callback then
				if Bypass.Enabled then
					if not sg.Slide.start() then
						LongJump:Toggle()
						notif('LongJump', 'Unable to slide', 3, 'warning')
						return
					end
				end
	
				local enableTime = os.clock() + 0.5
				LongJump:Clean(runService.PreSimulation:Connect(function(dt)
					if entitylib.isAlive then
						local hum = entitylib.character.Humanoid
						local root = entitylib.character.RootPart
	
						if enableTime < os.clock() then
							if LongJump.Enabled then
								LongJump:Toggle()
							end
						elseif hum.FloorMaterial ~= Enum.Material.Air then
							hum:ChangeState(Enum.HumanoidStateType.Jumping)
						end
	
						local dir = hum.MoveDirection * Value.Value
						root.AssemblyLinearVelocity = dir + Vector3.new(0, root.AssemblyLinearVelocity.Y, 0)
					end
				end))
			end
		end,
		ExtraText = function()
			return 'SurvivalGames'
		end,
		Tooltip = 'Lets you jump farther.'
	})
	Value = LongJump:CreateSlider({
		Name = 'Speed',
		Min = 1,
		Max = 150,
		Default = 50,
		Suffix = function(val)
			return val == 1 and 'stud' or 'studs'
		end
	})
	Bypass = LongJump:CreateToggle({
		Name = 'Bypass',
		Default = true,
		Tooltip = 'Use sliding mechanics to bypass the anticheat.'
	})
end)
