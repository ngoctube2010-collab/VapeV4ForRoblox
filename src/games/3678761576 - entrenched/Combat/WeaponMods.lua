local WeaponMods
local NoRecoil
local NoSpread
local FastReload
local FastReloadSlider
local RapidFire
local RateOfFireSlider
local InstantCycle

local origAttributes = {}

local function saveOrig(tool, attr)
	if not origAttributes[tool] then
		origAttributes[tool] = {}
	end
	if origAttributes[tool][attr] == nil then
		origAttributes[tool][attr] = tool:GetAttribute(attr)
	end
end

local function applyModsToTool(tool)
	if not tool or not tool:IsA('Tool') then return end

	if NoRecoil.Enabled then
		saveOrig(tool, 'Recoil')
		tool:SetAttribute('Recoil', 0)
	end

	if NoSpread.Enabled then
		saveOrig(tool, 'SpreadDefault')
		tool:SetAttribute('SpreadDefault', 100000)

		local bloom = tool:FindFirstChild('Bloom')
		if bloom and bloom:IsA('NumberValue') then
			bloom.Value = 0
		end
	end

	if FastReload.Enabled then
		saveOrig(tool, 'ReloadTimeMultiplier')
		tool:SetAttribute('ReloadTimeMultiplier', FastReloadSlider.Value)
	end

	if RapidFire.Enabled then
		saveOrig(tool, 'rateOfFire')
		saveOrig(tool, 'FireDelay')
		tool:SetAttribute('rateOfFire', RateOfFireSlider.Value)
		tool:SetAttribute('FireDelay', 0.05)
	end

	if InstantCycle.Enabled then
		tool:SetAttribute('CanFire', true)
	end
end

local function restoreTool(tool)
	if not tool or not origAttributes[tool] then return end
	for attr, val in origAttributes[tool] do
		if val ~= nil then
			tool:SetAttribute(attr, val)
		end
	end
	origAttributes[tool] = nil
end

WeaponMods = vape.Categories.Combat:CreateModule({
	Name = 'WeaponMods',
	Function = function(callback)
		if callback then
			WeaponMods:Clean(runService.Heartbeat:Connect(function()
				local tool = getTool()
				if tool then
					applyModsToTool(tool)
				end
			end))

			local char = lplr.Character
			if char then
				for _, v in char:GetChildren() do
					if v:IsA('Tool') then
						applyModsToTool(v)
					end
				end
				WeaponMods:Clean(char.ChildAdded:Connect(function(child)
					if child:IsA('Tool') then
						task.wait(0.05)
						applyModsToTool(child)
					end
				end))
			end

			WeaponMods:Clean(lplr.CharacterAdded:Connect(function(newChar)
				task.wait(0.5)
				for _, v in newChar:GetChildren() do
					if v:IsA('Tool') then
						applyModsToTool(v)
					end
				end
				WeaponMods:Clean(newChar.ChildAdded:Connect(function(child)
					if child:IsA('Tool') then
						task.wait(0.05)
						applyModsToTool(child)
					end
				end))
			end))
		else
			local tool = getTool()
			if tool then
				restoreTool(tool)
			end
			table.clear(origAttributes)
		end
	end,
	Tooltip = 'Modify weapon attributes: no recoil, no spread, rapid fire, and fast reload.'
})

NoRecoil = WeaponMods:CreateToggle({
	Name = 'No Recoil',
	Default = true,
	Tooltip = 'Eliminates weapon recoil kick'
})

NoSpread = WeaponMods:CreateToggle({
	Name = 'No Spread',
	Default = true,
	Tooltip = 'Removes bullet spread and bloom for perfect accuracy'
})

FastReload = WeaponMods:CreateToggle({
	Name = 'Fast Reload',
	Default = true,
	Function = function(callback)
		if FastReloadSlider and FastReloadSlider.Object then
			FastReloadSlider.Object.Visible = callback
		end
	end
})

FastReloadSlider = WeaponMods:CreateSlider({
	Name = 'Reload Speed Mult',
	Min = 0.1,
	Max = 1,
	Default = 0.25,
	Decimal = 100,
	Darker = true,
	Visible = true,
	Suffix = function(val)
		return 'x'
	end
})

RapidFire = WeaponMods:CreateToggle({
	Name = 'Rapid Fire',
	Default = false,
	Function = function(callback)
		if RateOfFireSlider and RateOfFireSlider.Object then
			RateOfFireSlider.Object.Visible = callback
		end
	end,
	Tooltip = 'Increases rate of fire on weapons'
})

RateOfFireSlider = WeaponMods:CreateSlider({
	Name = 'Fire Rate (RPM)',
	Min = 300,
	Max = 1200,
	Default = 850,
	Darker = true,
	Visible = false,
	Suffix = function(val)
		return ' RPM'
	end
})

InstantCycle = WeaponMods:CreateToggle({
	Name = 'Instant Bolt Cycle',
	Default = true,
	Tooltip = 'Allows immediate firing without waiting for bolt cycling delays'
})
