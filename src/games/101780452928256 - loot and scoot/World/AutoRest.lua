local AutoRest
local Mode
local InstantHold
local ReturnAfterRevive
local Cooldown

local lastAction = 0
local savedReturnCF = nil
local wasDowned = false

local function triggerPrompt(prompt)
	if not prompt or not prompt.Parent or not prompt.Enabled or not fireproximityprompt then
		return false
	end

	local origHold = prompt.HoldDuration
	if InstantHold.Enabled and origHold > 0 then
		pcall(function()
			prompt.HoldDuration = 0
		end)
	end

	local ok = pcall(fireproximityprompt, prompt)

	if InstantHold.Enabled and origHold > 0 and prompt.Parent then
		task.delay(0.1, function()
			if prompt and prompt.Parent then
				pcall(function()
					prompt.HoldDuration = origHold
				end)
			end
		end)
	end

	return ok
end

AutoRest = vape.Categories.World:CreateModule({
	Name = 'AutoRest',
	Function = function(callback)
		if callback then
			savedReturnCF = nil
			wasDowned = false

			repeat
				local char = lplr.Character
				local hum = char and char:FindFirstChildOfClass('Humanoid')
				local hrp = char and char:FindFirstChild('HumanoidRootPart')

				if char and hum and hrp and hum.Health > 0 and not char:GetAttribute('AllowDeath') then
					local knocked = char:GetAttribute('Knocked') == true
					local onCot = char:GetAttribute('OnCot') == true

					if knocked then
						wasDowned = true
						if Mode.Value == 'Reset' then
							if os.clock() - lastAction >= Cooldown.Value then
								lastAction = os.clock()
								pcall(function()
									hum.Health = 0
									hum:ChangeState(Enum.HumanoidStateType.Dead)
								end)
								if hum.Health > 0 then
									pcall(char.BreakJoints, char)
								end
							end
						elseif not onCot and os.clock() - lastAction >= Cooldown.Value then
							local truck = ls.getTruck()
							local prompt, cotCF = ls.getTruckCotTarget(truck)
							if cotCF then
								if ReturnAfterRevive.Enabled and not savedReturnCF then
									savedReturnCF = hrp.CFrame
								end

								lastAction = os.clock()
								if (hrp.Position - cotCF.Position).Magnitude > 6 then
									hrp.AssemblyLinearVelocity = Vector3.zero
									hrp.CFrame = cotCF + Vector3.new(0, 2.5, 0)
									task.wait(0.08)
								end

								if not prompt then
									prompt = ls.getTruckCotTarget(truck)
								end
								if prompt then
									triggerPrompt(prompt)
								end
							end
						end
					elseif wasDowned and not onCot then
						wasDowned = false
						if ReturnAfterRevive.Enabled and savedReturnCF then
							local ret = savedReturnCF
							savedReturnCF = nil
							task.wait(0.25)
							if AutoRest.Enabled and lplr.Character == char and hrp.Parent and hum.Health > 0 and not char:GetAttribute('Knocked') then
								hrp.AssemblyLinearVelocity = Vector3.zero
								hrp.CFrame = ret
							end
						end
					end
				else
					wasDowned = false
					savedReturnCF = nil
				end

				task.wait(0.1)
			until not AutoRest.Enabled
		else
			savedReturnCF = nil
			wasDowned = false
		end
	end,
	Tooltip = 'Automatically rests on the Truck Cot or resets your character when downed'
})
Mode = AutoRest:CreateDropdown({
	Name = 'Mode',
	List = {'Truck Cot', 'Reset'},
	Function = function(val)
		if InstantHold and InstantHold.Object then
			InstantHold.Object.Visible = val == 'Truck Cot'
		end
		if ReturnAfterRevive and ReturnAfterRevive.Object then
			ReturnAfterRevive.Object.Visible = val == 'Truck Cot'
		end
	end
})
InstantHold = AutoRest:CreateToggle({
	Name = 'Instant Hold',
	Default = true
})
ReturnAfterRevive = AutoRest:CreateToggle({
	Name = 'Return After Revive',
	Default = false
})
Cooldown = AutoRest:CreateSlider({
	Name = 'Cooldown',
	Min = 0.2,
	Max = 5,
	Default = 0.6,
	Decimal = 10,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end
})