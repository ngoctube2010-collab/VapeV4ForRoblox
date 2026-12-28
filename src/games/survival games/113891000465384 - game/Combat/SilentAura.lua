run(function()
	local SilentAura
	local Targets
	local AutoSwing
	local pressed = false
	local old
	
	local function Hook(...)
		local name = debug.info(3, 'n')
		if name == 'meet' or name == 'try' then
			local res = table.pack(old(...))
			local entity = entitylib.EntityPosition({
				Part = 'RootPart',
				Range = ...,
				Players = Targets.Players.Enabled,
				NPCs = Targets.NPCs.Enabled,
				Origin = res[1]
			})
	
			if entity then
				local cmag, closest = 9999, entity.RootPart.Position
				for _, part in entity.Character:GetChildren() do
					if part:IsA('BasePart') then
						local pos = part:GetClosestPointOnSurface(res[1])
						local mag = (pos - res[1]).Magnitude
	
						if name == 'meet' and part.Name == 'Head' and debug.getstack(3, 1).reach > cmag then
							closest, cmag = pos, mag
							break
						end
	
						if mag < cmag then
							closest, cmag = pos, mag
						end
					end
				end
	
				targetinfo.Targets[entity] = os.clock() + 1
				res[2] = CFrame.lookAt(res[1], closest).LookVector * res[2].Magnitude
			end
	
			return unpack(res, 1, res.n)
		end
	
		return old(...)
	end
	
	local function DownHook(...)
		return olddown(...)
	end
	
	SilentAura = vape.Categories.Combat:CreateModule({
		Name = 'SilentAura',
		Function = function(callback)
			if callback then
				old = hookfunction(sg.CameraController.aim, function(...)
					return Hook(...)
				end)
	
				if AutoSwing.Enabled then
					repeat
						local state = sg.Hand.state
						if state.class == 'sword' or state.class == 'spear' or state.class == 'dagger' then
							local origin = sg.CameraController.eye().Position
							local profiled = sg.Strike.profile(state.item) or {reach = 14}
							local entity = entitylib.EntityPosition({
								Part = 'RootPart',
								Range = profiled.reach + 4,
								Players = Targets.Players.Enabled,
								NPCs = Targets.NPCs.Enabled,
								Origin = origin
							})
	
							if entity then
								local found = false
								for _, part in entity.Character:GetChildren() do
									if part:IsA('BasePart') then
										local pos = part:GetClosestPointOnSurface(origin)
										local mag = (pos - origin).Magnitude
	
										if mag < profiled.reach then
											found = true
											break
										end
									end
								end
	
								if not found then
									entity = nil
								end
							end
	
							if entity then
								sg.CombatController.press(true)
								pressed = true
							elseif pressed then
								pressed = false
								sg.CombatController.press(false)
							end
						end
	
						task.wait(0.05)
					until not SilentAura.Enabled
				end
			else
				if old then
					restorefunction(sg.CameraController.aim)
					old = nil
				end
	
				if olddown then
					restorefunction(sg.Input.down)
					olddown = nil
				end
	
				if pressed then
					pressed = false
					sg.CombatController.press(false)
				end
			end
		end,
		Tooltip = 'Silently adjust your aim towards nearby enemies.'
	})
	Targets = SilentAura:CreateTargets({
		Players = true,
		NPCs = true
	})
	AutoSwing = SilentAura:CreateToggle({
		Name = 'Auto swing',
		Default = true
	})
end)
