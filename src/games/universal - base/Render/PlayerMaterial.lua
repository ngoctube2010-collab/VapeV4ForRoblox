local PlayerMaterial
local Mode
local CharacterToggle
local AccessoriesToggle
local ToolsToggle
local CharacterMaterial
local SeparateToolMat
local ToolMaterial
local ColorOverride
local CharColor
local SeparateToolColor
local ToolColor
local TransparencyOverride
local Transparency

local originalProps = {}
local connections = {}

local materials = {
	'ForceField',
	'Neon',
	'Glass',
	'SmoothPlastic',
	'Plastic',
	'Metal',
	'DiamondPlate',
	'CorrodedMetal',
	'Foil',
	'Wood',
	'WoodPlanks',
	'Slate',
	'Concrete',
	'Brick',
	'Granite',
	'Marble',
	'Pebble',
	'Cobblestone',
	'Sand',
	'Grass',
	'Ice',
	'Fabric'
}
for _, v in Enum.Material:GetEnumItems() do
	if not table.find(materials, v.Name) then
		table.insert(materials, v.Name)
	end
end

local function modifyPart(part, isTool)
	if not part:IsA('BasePart') then return end

	if not originalProps[part] then
		originalProps[part] = {
			Material = part.Material,
			Color = part.Color,
			Transparency = part.Transparency
		}
	end

	local matName = isTool and (SeparateToolMat.Enabled and ToolMaterial.Value or CharacterMaterial.Value) or CharacterMaterial.Value
	if Enum.Material[matName] then
		part.Material = Enum.Material[matName]
	end

	if ColorOverride.Enabled then
		local col = isTool and (SeparateToolColor.Enabled and ToolColor or CharColor) or CharColor
		part.Color = Color3.fromHSV(col.Hue, col.Sat, col.Value)
	end

	if TransparencyOverride.Enabled then
		part.Transparency = Transparency.Value
	end
end

local function restorePart(part)
	local orig = originalProps[part]
	if orig then
		if part and part.Parent then
			pcall(function()
				part.Material = orig.Material
				part.Color = orig.Color
				part.Transparency = orig.Transparency
			end)
		end
		originalProps[part] = nil
	end
end

local function scanDescendant(desc)
	if not desc:IsA('BasePart') then return end
	local isTool = desc:FindFirstAncestorWhichIsA('Tool') ~= nil
	local isAccessory = desc:FindFirstAncestorWhichIsA('Accessory') ~= nil

	if isTool then
		if ToolsToggle.Enabled then
			modifyPart(desc, true)
		end
	elseif isAccessory then
		if CharacterToggle.Enabled and AccessoriesToggle.Enabled then
			modifyPart(desc, false)
		end
	else
		if CharacterToggle.Enabled then
			modifyPart(desc, false)
		end
	end
end

local function addEntity(entity)
	if not entity or not entity.Character then return end
	local char = entity.Character
	local conns = {}
	connections[entity] = conns

	for _, desc in char:GetDescendants() do
		scanDescendant(desc)
	end

	table.insert(conns, char.DescendantAdded:Connect(scanDescendant))
	table.insert(conns, char.DescendantRemoving:Connect(function(desc)
		if originalProps[desc] then
			restorePart(desc)
		end
	end))
end

local function removeEntity(entity)
	if connections[entity] then
		for _, conn in connections[entity] do
			conn:Disconnect()
		end
		connections[entity] = nil
	end
	if entity and entity.Character then
		for _, desc in entity.Character:GetDescendants() do
			if originalProps[desc] then
				restorePart(desc)
			end
		end
	end
end

local function refresh()
	if not (PlayerMaterial and PlayerMaterial.Enabled) then return end

	for part, _ in pairs(originalProps) do
		if part and part.Parent then
			local isTool = part:FindFirstAncestorWhichIsA('Tool') ~= nil
			local isAccessory = part:FindFirstAncestorWhichIsA('Accessory') ~= nil

			if isTool and not ToolsToggle.Enabled then
				restorePart(part)
			elseif isAccessory and (not CharacterToggle.Enabled or not AccessoriesToggle.Enabled) then
				restorePart(part)
			elseif not isTool and not isAccessory and not CharacterToggle.Enabled then
				restorePart(part)
			else
				modifyPart(part, isTool)
			end
		else
			originalProps[part] = nil
		end
	end

	local function rescan(ent)
		if ent and ent.Character then
			for _, desc in ent.Character:GetDescendants() do
				if desc:IsA('BasePart') and not originalProps[desc] then
					scanDescendant(desc)
				end
			end
		end
	end

	if Mode.Value ~= 'Others' and entitylib.isAlive then
		rescan(entitylib.character)
	end
	if Mode.Value ~= 'Local' then
		for _, ent in entitylib.List do
			rescan(ent)
		end
	end
end

PlayerMaterial = vape.Categories.Render:CreateModule({
	Name = 'PlayerMaterial',
	Function = function(callback)
		if callback then
			if Mode.Value ~= 'Others' then
				PlayerMaterial:Clean(entitylib.Events.LocalAdded:Connect(addEntity))
				PlayerMaterial:Clean(entitylib.Events.LocalRemoved:Connect(removeEntity))
				if entitylib.isAlive then
					task.spawn(addEntity, entitylib.character)
				end
			end

			if Mode.Value ~= 'Local' then
				PlayerMaterial:Clean(entitylib.Events.EntityAdded:Connect(addEntity))
				PlayerMaterial:Clean(entitylib.Events.EntityRemoved:Connect(removeEntity))
				for _, ent in entitylib.List do
					task.spawn(addEntity, ent)
				end
			end
		else
			for entity, conns in connections do
				for _, conn in conns do
					conn:Disconnect()
				end
			end
			table.clear(connections)

			for part, orig in pairs(originalProps) do
				if part and part.Parent then
					pcall(function()
						part.Material = orig.Material
						part.Color = orig.Color
						part.Transparency = orig.Transparency
					end)
				end
			end
			table.clear(originalProps)
		end
	end,
	Tooltip = 'Changes the material of your character and tools'
})

Mode = PlayerMaterial:CreateDropdown({
	Name = 'Mode',
	List = {'Local', 'Others', 'All'},
	Function = function()
		if PlayerMaterial.Enabled then
			PlayerMaterial:Toggle()
			PlayerMaterial:Toggle()
		end
	end
})

CharacterToggle = PlayerMaterial:CreateToggle({
	Name = 'Character',
	Default = true,
	Function = refresh
})

AccessoriesToggle = PlayerMaterial:CreateToggle({
	Name = 'Accessories',
	Default = true,
	Function = refresh
})

CharacterMaterial = PlayerMaterial:CreateDropdown({
	Name = 'Character Material',
	List = materials,
	Function = refresh
})

ToolsToggle = PlayerMaterial:CreateToggle({
	Name = 'Tools',
	Default = true,
	Function = refresh
})

SeparateToolMat = PlayerMaterial:CreateToggle({
	Name = 'Separate Tool Material',
	Default = false,
	Function = function(callback)
		ToolMaterial.Object.Visible = callback
		refresh()
	end
})

ToolMaterial = PlayerMaterial:CreateDropdown({
	Name = 'Tool Material',
	List = materials,
	Function = refresh
})
ToolMaterial.Object.Visible = false

ColorOverride = PlayerMaterial:CreateToggle({
	Name = 'Color Override',
	Default = false,
	Function = function(callback)
		CharColor.Object.Visible = callback
		SeparateToolColor.Object.Visible = callback
		ToolColor.Object.Visible = callback and SeparateToolColor.Enabled
		refresh()
	end
})

CharColor = PlayerMaterial:CreateColorSlider({
	Name = 'Character Color',
	Function = refresh
})
CharColor.Object.Visible = false

SeparateToolColor = PlayerMaterial:CreateToggle({
	Name = 'Separate Tool Color',
	Default = false,
	Function = function(callback)
		ToolColor.Object.Visible = callback and ColorOverride.Enabled
		refresh()
	end
})
SeparateToolColor.Object.Visible = false

ToolColor = PlayerMaterial:CreateColorSlider({
	Name = 'Tool Color',
	Function = refresh
})
ToolColor.Object.Visible = false

TransparencyOverride = PlayerMaterial:CreateToggle({
	Name = 'Transparency Override',
	Default = false,
	Function = function(callback)
		Transparency.Object.Visible = callback
		refresh()
	end
})

Transparency = PlayerMaterial:CreateSlider({
	Name = 'Transparency',
	Min = 0,
	Max = 1,
	Default = 0,
	Decimal = 100,
	Function = refresh
})
Transparency.Object.Visible = false
