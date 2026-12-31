local AutoTruckTP
local Destination
local SlotsLeft
local WaitUntilEmptied
local AutoDeposit
local TPBack
local SafeDistance
local Cooldown

local lastTP = 0
local waitingEmpty = false
local savedReturnCF = nil

AutoTruckTP = vape.Categories.World:CreateModule({
	Name = 'AutoTruckTP',
	Function = function(callback)
		if callback then
			waitingEmpty = false
			savedReturnCF = nil

			repeat
				local char = lplr.Character
				local hum = char and char:FindFirstChildOfClass('Humanoid')
				local hrp = char and char:FindFirstChild('HumanoidRootPart')

				if char and hum and hrp and hum.Health > 0 and not hum.SeatPart and not char:GetAttribute('Knocked') and not char:GetAttribute('OnCot') then
					local carried = ls.getCarriedLootCount()
					local maxSlots = ls.getMaxSlots()
					local triggerCount = math.max(1, maxSlots - SlotsLeft.Value)

					if carried < triggerCount then
						if waitingEmpty and carried == 0 and TPBack.Enabled and savedReturnCF then
							local ret = savedReturnCF
							savedReturnCF = nil
							waitingEmpty = false
							task.wait(0.2)
							if AutoTruckTP.Enabled and lplr.Character == char and hrp.Parent and hum.Health > 0 then
								hrp.AssemblyLinearVelocity = Vector3.zero
								hrp.CFrame = ret
							end
						elseif not WaitUntilEmptied.Enabled or carried == 0 then
							waitingEmpty = false
							savedReturnCF = nil
						end
					elseif not (WaitUntilEmptied.Enabled and waitingEmpty) and os.clock() - lastTP >= Cooldown.Value then
						local truck = ls.getTruck()
						local prompt, destCF = ls.getTruckDropTarget(truck, Destination.Value)
						if destCF then
							local dist = (hrp.Position - destCF.Position).Magnitude
							if dist > SafeDistance.Value then
								if TPBack.Enabled and not savedReturnCF then
									savedReturnCF = hrp.CFrame
								end
								lastTP = os.clock()
								waitingEmpty = true
								hrp.AssemblyLinearVelocity = Vector3.zero
								hrp.CFrame = destCF

								if AutoDeposit.Enabled and prompt and prompt.Enabled and fireproximityprompt then
									task.wait(0.1)
									pcall(fireproximityprompt, prompt)
								end
							else
								waitingEmpty = true
							end
						end
					end
				end

				task.wait(0.2)
			until not AutoTruckTP.Enabled
		else
			waitingEmpty = false
			savedReturnCF = nil
		end
	end,
	Tooltip = 'Automatically teleports to the Truck / Home when your loot inventory is full'
})
Destination = AutoTruckTP:CreateDropdown({
	Name = 'Destination',
	List = {'Truck Floor', 'Truck Pen', 'Truck Ramp'}
})
SlotsLeft = AutoTruckTP:CreateSlider({
	Name = 'Trigger Slots Left',
	Min = 0,
	Max = 4,
	Default = 0,
	Tooltip = '0 = teleport only when completely full'
})
WaitUntilEmptied = AutoTruckTP:CreateToggle({
	Name = 'Wait Until Emptied',
	Default = true
})
AutoDeposit = AutoTruckTP:CreateToggle({
	Name = 'Auto Deposit Prompt',
	Default = false,
	Tooltip = 'Fires any deposit/pen/bank ProximityPrompt found at the destination'
})
TPBack = AutoTruckTP:CreateToggle({
	Name = 'Return When Emptied',
	Default = false
})
SafeDistance = AutoTruckTP:CreateSlider({
	Name = 'Truck Safe Radius',
	Min = 8,
	Max = 50,
	Default = 20,
	Suffix = function(val)
		return val == 1 and 'stud' or 'studs'
	end
})
Cooldown = AutoTruckTP:CreateSlider({
	Name = 'Cooldown',
	Min = 1,
	Max = 15,
	Default = 3,
	Suffix = function(val)
		return val == 1 and 'second' or 'seconds'
	end
})