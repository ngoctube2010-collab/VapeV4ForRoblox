local SpotTime
local SelfIndicator
local EnemyTimers
local TextColor

local selfText
local spottedStartTimes = {}
local enemyLabels = {}

local function hasSpottedGui(char)
	if not char then return false end
	return char:FindFirstChild('spottedGui', true) ~= nil
end

local function removeEnemyLabel(plr)
	local label = enemyLabels[plr]
	if label then
		enemyLabels[plr] = nil
		pcall(function()
			label.Visible = false
			label:Remove()
		end)
	end
	spottedStartTimes[plr] = nil
end

local function cleanupSpotTime()
	if selfText then
		pcall(function()
			selfText.Visible = false
			selfText:Remove()
		end)
		selfText = nil
	end

	for plr in enemyLabels do
		removeEnemyLabel(plr)
	end
	table.clear(spottedStartTimes)
end

SpotTime = vape.Categories.Render:CreateModule({
	Name = 'SpotTime',
	Function = function(callback)
		if callback then
			SpotTime:Clean(cleanupSpotTime)
			SpotTime:Clean(playersService.PlayerRemoving:Connect(removeEnemyLabel))

			selfText = Drawing.new('Text')
			selfText.Size = 18
			selfText.Center = true
			selfText.Outline = true
			selfText.Font = 2
			selfText.Visible = false

			SpotTime:Clean(runService.RenderStepped:Connect(function()
				local now = os.clock()
				local col = Color3.fromHSV(TextColor.Hue, TextColor.Sat, TextColor.Value)

				if SelfIndicator.Enabled and lplr.Character and hasSpottedGui(lplr.Character) then
					if not spottedStartTimes[lplr] then
						spottedStartTimes[lplr] = now
					end
					local elapsed = now - spottedStartTimes[lplr]
					local vp = gameCamera.ViewportSize
					selfText.Position = Vector2.new(vp.X / 2, vp.Y * 0.16)
					selfText.Color = col
					selfText.Text = string.format('SPOTTED (%.1fs)', elapsed)
					selfText.Visible = true
				else
					spottedStartTimes[lplr] = nil
					if selfText then
						selfText.Visible = false
					end
				end

				for _, plr in playersService:GetPlayers() do
					if plr == lplr then continue end

					local char = plr.Character
					local isSpotted = EnemyTimers.Enabled and isEnemy(plr) and isAlive(plr, char) and hasSpottedGui(char)

					if isSpotted then
						if not spottedStartTimes[plr] then
							spottedStartTimes[plr] = now
						end

						local head = char:FindFirstChild('Head') or char:FindFirstChild('HumanoidRootPart')
						if head then
							local pos, onScreen = gameCamera:WorldToViewportPoint(head.Position + Vector3.new(0, 3, 0))
							local label = enemyLabels[plr]
							if not label then
								label = Drawing.new('Text')
								label.Size = 14
								label.Center = true
								label.Outline = true
								label.Font = 2
								enemyLabels[plr] = label
							end

							if onScreen and pos.Z > 0 then
								label.Position = Vector2.new(pos.X, pos.Y)
								label.Color = col
								label.Text = string.format('Spotted %.1fs', now - spottedStartTimes[plr])
								label.Visible = true
							else
								label.Visible = false
							end
						elseif enemyLabels[plr] then
							enemyLabels[plr].Visible = false
						end
					else
						removeEnemyLabel(plr)
					end
				end
			end))
		end
	end,
	Tooltip = 'Shows how long you and spotted enemies have been spotted'
})
SelfIndicator = SpotTime:CreateToggle({
	Name = 'Self Indicator',
	Default = true
})
EnemyTimers = SpotTime:CreateToggle({
	Name = 'Enemy Timers',
	Default = true
})
TextColor = SpotTime:CreateColorSlider({
	Name = 'Color',
	DefaultHue = 0.05,
	DefaultSat = 1,
	DefaultValue = 1
})
