run(function()
	local ChestESP
	local FillColor
	local OutlineColor
	local FillTransparency
	local OutlineTransparency
	local Walls
	local Reference = {}
	local Folder = Instance.new('Folder')
	Folder.Parent = vape.holder
	local Frame
	
	local function Added(obj)
		if vape.ThreadFix then
			setthreadidentity(8)
		end
	
		if obj:GetAttribute('ChestState') == 'empty' then
			return
		end
	
		local box = Instance.new('BoxHandleAdornment')
		box.AlwaysOnTop = Walls.Enabled
		box.Adornee = obj
		box.Size = Vector3.new(4.2, 3, 3)
		box.ZIndex = 0
		box.Transparency = FillTransparency.Value
		box.Color3 = Color3.fromHSV(FillColor.Hue, FillColor.Sat, FillColor.Value)
		box.Parent = Folder
	
		ChestESP:Clean(obj:GetAttributeChangedSignal('ChestState'):Connect(function()
			if obj:GetAttribute('ChestState') == 'empty' then
				box:Destroy()
				Reference[obj] = nil
			end
		end))
	
		Reference[obj] = box
	end
	
	local function Removed(obj)
		if Reference[obj] then
			if vape.ThreadFix then
				setthreadidentity(8)
			end
	
			Reference[obj]:Destroy()
			Reference[obj] = nil
		end
	end
	
	ChestESP = vape.Categories.Render:CreateModule({
		Name = 'ChestESP',
		Function = function(callback)
			if callback then
				ChestESP:Clean(collectionService:GetInstanceAddedSignal('Chest'):Connect(Added))
				ChestESP:Clean(collectionService:GetInstanceRemovedSignal('Chest'):Connect(Removed))
	
				for _, obj in collectionService:GetTagged('Chest') do
					task.spawn(Added, obj)
				end
			else
				Folder:ClearAllChildren()
				table.clear(Reference)
			end
		end,
		Tooltip = 'Render traps through walls'
	})
	FillColor = ChestESP:CreateColorSlider({
		Name = 'Color',
		Function = function(hue, sat, val)
			for _, entry in Reference do
				local color = Color3.fromHSV(hue, sat, val)
				entry.Color3 = color
			end
		end
	})
	FillTransparency = ChestESP:CreateSlider({
		Name = 'Transparency',
		Min = 0,
		Max = 1,
		Default = 0.5,
		Function = function(val)
			for _, entry in Reference do
				entry.Transparency = val
			end
		end,
		Decimal = 10
	})
	Walls = ChestESP:CreateToggle({
		Name = 'Render Walls',
		Function = function(callback)
			for _, entry in Reference do
				entry.AlwaysOnTop = callback
			end
		end,
		Default = true
	})
end)
