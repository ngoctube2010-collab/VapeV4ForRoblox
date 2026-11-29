local Atmosphere
local Toggles = {}
local newobjects, oldobjects = {}, {}
local oldWind
local WindToggle, WindSpeed, WindDirection
local terrain = workspace:FindFirstChildOfClass('Terrain') or workspace.Terrain
local apidump = {
	Sky = {
		SkyboxUp = 'Text',
		SkyboxDn = 'Text',
		SkyboxLf = 'Text',
		SkyboxRt = 'Text',
		SkyboxFt = 'Text',
		SkyboxBk = 'Text',
		SunTextureId = 'Text',
		SunAngularSize = 'Number',
		MoonTextureId = 'Text',
		MoonAngularSize = 'Number',
		StarCount = 'Number'
	},
	Atmosphere = {
		Color = 'Color',
		Decay = 'Color',
		Density = 'Number',
		Offset = 'Number',
		Glare = 'Number',
		Haze = 'Number'
	},
	Clouds = {
		Cover = 'Slider',
		Density = 'Slider',
		Color = 'Color'
	},
	BloomEffect = {
		Intensity = 'Number',
		Size = 'Number',
		Threshold = 'Number'
	},
	DepthOfFieldEffect = {
		FarIntensity = 'Number',
		FocusDistance = 'Number',
		InFocusRadius = 'Number',
		NearIntensity = 'Number'
	},
	SunRaysEffect = {
		Intensity = 'Number',
		Spread = 'Number'
	},
	ColorCorrectionEffect = {
		TintColor = 'Color',
		Saturation = 'Number',
		Contrast = 'Number',
		Brightness = 'Number'
	}
}

local function removeObject(v)
	if not table.find(newobjects, v) then
		local toggle = Toggles[v.ClassName]
		if toggle and toggle.Toggle.Enabled then
			if v.Parent then
				table.insert(oldobjects, v)
				v.Parent = game
			end
		end
	end
end

local function applyWind()
	if not (Atmosphere and Atmosphere.Enabled) then return end
	local cloudsToggle = Toggles['Clouds'] and Toggles['Clouds'].Toggle
	if cloudsToggle and cloudsToggle.Enabled and WindToggle and WindToggle.Enabled then
		if not oldWind then
			oldWind = workspace.GlobalWind
		end
		local rad = math.rad(WindDirection and WindDirection.Value or 45)
		local spd = WindSpeed and WindSpeed.Value or 30
		workspace.GlobalWind = Vector3.new(math.cos(rad) * spd, 0, math.sin(rad) * spd)
	elseif oldWind then
		workspace.GlobalWind = oldWind
		oldWind = nil
	end
end

Atmosphere = vape.Legit:CreateModule({
	Name = 'Atmosphere',
	Function = function(callback)
		if callback then
			for _, v in lightingService:GetChildren() do
				removeObject(v)
			end
			if terrain then
				for _, v in terrain:GetChildren() do
					if v:IsA('Clouds') then
						removeObject(v)
					end
				end
			end

			Atmosphere:Clean(lightingService.ChildAdded:Connect(function(v)
				task.defer(removeObject, v)
			end))
			if terrain then
				Atmosphere:Clean(terrain.ChildAdded:Connect(function(v)
					if v:IsA('Clouds') then
						task.defer(removeObject, v)
					end
				end))
			end

			for i, v in Toggles do
				if v.Toggle.Enabled then
					local obj = Instance.new(i)
					for i2, v2 in v.Objects do
						if v2.Type == 'ColorSlider' then
							obj[i2] = Color3.fromHSV(v2.Hue, v2.Sat, v2.Value)
						else
							obj[i2] = (apidump[i][i2] ~= 'Number' and apidump[i][i2] ~= 'Slider') and v2.Value or tonumber(v2.Value) or 0
						end
					end
					obj.Parent = i == 'Clouds' and terrain or lightingService
					table.insert(newobjects, obj)
				end
			end

			applyWind()
		else
			for _, v in newobjects do
				v:Destroy()
			end

			for _, v in oldobjects do
				v.Parent = v:IsA('Clouds') and terrain or lightingService
			end

			table.clear(newobjects)
			table.clear(oldobjects)

			if oldWind then
				workspace.GlobalWind = oldWind
				oldWind = nil
			end
		end
	end,
	Tooltip = 'Custom lighting objects'
})

for i, v in apidump do
	Toggles[i] = {Objects = {}}
	Toggles[i].Toggle = Atmosphere:CreateToggle({
		Name = i,
		Function = function(callback)
			if Atmosphere.Enabled then
				Atmosphere:Toggle()
				Atmosphere:Toggle()
			end

			for _, toggle in Toggles[i].Objects do
				toggle.Object.Visible = callback
			end

			if i == 'Clouds' then
				if WindToggle and WindToggle.Object then
					WindToggle.Object.Visible = callback
				end
				if WindSpeed and WindSpeed.Object then
					WindSpeed.Object.Visible = callback and (WindToggle and WindToggle.Enabled)
				end
				if WindDirection and WindDirection.Object then
					WindDirection.Object.Visible = callback and (WindToggle and WindToggle.Enabled)
				end
			end
		end
	})

	for i2, v2 in v do
		if v2 == 'Slider' then
			local defVal = 0.5
			if i == 'Clouds' and i2 == 'Density' then
				defVal = 0.7
			end
			Toggles[i].Objects[i2] = Atmosphere:CreateSlider({
				Name = i2,
				Min = 0,
				Max = 1,
				Default = defVal,
				Decimal = 100,
				Function = function(val)
					if Atmosphere.Enabled then
						for _, obj in newobjects do
							if obj:IsA(i) then
								pcall(function()
									obj[i2] = val
								end)
							end
						end
					end
				end,
				Darker = true,
				Visible = false
			})
		elseif v2 == 'Text' or v2 == 'Number' then
			local defVal = '0'
			if i == 'Clouds' then
				if i2 == 'Cover' then defVal = '0.5' end
				if i2 == 'Density' then defVal = '0.7' end
			end
			Toggles[i].Objects[i2] = Atmosphere:CreateTextBox({
				Name = i2,
				Function = function(enter)
					if Atmosphere.Enabled and enter then
						Atmosphere:Toggle()
						Atmosphere:Toggle()
					end
				end,
				Darker = true,
				Default = v2 == 'Number' and defVal or nil,
				Visible = false
			})
		elseif v2 == 'Color' then
			Toggles[i].Objects[i2] = Atmosphere:CreateColorSlider({
				Name = i2,
				Function = function()
					if Atmosphere.Enabled then
						Atmosphere:Toggle()
						Atmosphere:Toggle()
					end
				end,
				Darker = true,
				Visible = false
			})
		end
	end

	if i == 'Clouds' then
		WindToggle = Atmosphere:CreateToggle({
			Name = 'Move Clouds',
			Default = true,
			Darker = true,
			Visible = false,
			Function = function(callback)
				if WindSpeed and WindSpeed.Object then
					WindSpeed.Object.Visible = callback and Toggles['Clouds'].Toggle.Enabled
				end
				if WindDirection and WindDirection.Object then
					WindDirection.Object.Visible = callback and Toggles['Clouds'].Toggle.Enabled
				end
				applyWind()
			end
		})

		WindSpeed = Atmosphere:CreateSlider({
			Name = 'Cloud Speed',
			Min = 0,
			Max = 100,
			Default = 30,
			Darker = true,
			Visible = false,
			Function = applyWind
		})

		WindDirection = Atmosphere:CreateSlider({
			Name = 'Cloud Direction',
			Min = 0,
			Max = 360,
			Default = 45,
			Darker = true,
			Visible = false,
			Function = applyWind
		})
	end
end
