local TruckESP
local ShowTruck
local ShowBoss
local labelPool = {}
local bossTags = {'Boss', 'ChefBoss', 'LifeguardBoss', 'Mama'}

local function getPos(inst)
	if not inst or not inst.Parent then return nil end
	if inst:IsA('BasePart') then
		return inst.Position
	elseif inst:IsA('Model') then
		local part = inst:FindFirstChild('HumanoidRootPart') or inst.PrimaryPart or inst:FindFirstChildWhichIsA('BasePart')
		if part then
			return part.Position
		end
		local ok, cf = pcall(inst.GetPivot, inst)
		if ok then
			return cf.Position
		end
	end
	return nil
end

local function getLabel(idx)
	local lbl = labelPool[idx]
	if not lbl then
		lbl = Drawing.new('Text')
		lbl.Size = 16
		lbl.Center = true
		lbl.Outline = true
		lbl.Visible = false
		labelPool[idx] = lbl
	end
	return lbl
end

local function hideFrom(idx)
	for i = idx, #labelPool do
		labelPool[i].Visible = false
	end
end

TruckESP = vape.Categories.Render:CreateModule({
	Name = 'TruckESP',
	Function = function(callback)
		if callback then
			TruckESP:Clean(runService.RenderStepped:Connect(function()
				if not gameCamera then
					gameCamera = workspace.CurrentCamera
					if not gameCamera then return end
				end

				local camPos = gameCamera.CFrame.Position
				local idx = 0

				if ShowTruck.Enabled then
					for _, truck in collectionService:GetTagged('ContainerTruck') do
						local pos = getPos(truck)
						if pos then
							local sp, onScreen = gameCamera:WorldToViewportPoint(pos + Vector3.new(0, 6, 0))
							if onScreen and sp.Z > 0 then
								idx += 1
								local lbl = getLabel(idx)
								lbl.Position = Vector2.new(sp.X, sp.Y)
								lbl.Color = Color3.fromRGB(100, 255, 140)
								lbl.Text = string.format('[TRUCK] %dm', math.floor((pos - camPos).Magnitude))
								lbl.Visible = true
							end
						end
					end
				end

				if ShowBoss.Enabled then
					local seen = {}
					for _, tag in bossTags do
						for _, boss in collectionService:GetTagged(tag) do
							if seen[boss] or collectionService:HasTag(boss, 'Decoy') then continue end
							seen[boss] = true
							local hum = boss:FindFirstChildOfClass('Humanoid')
							if hum and hum.Health <= 0 then continue end
							local pos = getPos(boss)
							if pos then
								local sp, onScreen = gameCamera:WorldToViewportPoint(pos + Vector3.new(0, 5, 0))
								if onScreen and sp.Z > 0 then
									idx += 1
									local lbl = getLabel(idx)
									lbl.Position = Vector2.new(sp.X, sp.Y)
									lbl.Color = Color3.fromRGB(255, 85, 85)
									local hpText = hum and string.format(' (%d HP)', math.ceil(hum.Health)) or ''
									lbl.Text = string.format('[BOSS] %dm%s', math.floor((pos - camPos).Magnitude), hpText)
									lbl.Visible = true
								end
							end
						end
					end
				end

				hideFrom(idx + 1)
			end))
		else
			hideFrom(1)
		end
	end,
	Tooltip = 'Shows the extraction ContainerTruck and active Bosses'
})
ShowTruck = TruckESP:CreateToggle({
	Name = 'Show Truck',
	Default = true
})
ShowBoss = TruckESP:CreateToggle({
	Name = 'Show Boss',
	Default = true
})
