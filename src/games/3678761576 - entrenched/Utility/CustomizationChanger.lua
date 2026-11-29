local CustomizationChanger
local Nation
local Uniform
local Role
local Hat
local FaceDropdown
local FacialHairDropdown
local HeadCosmeticDropdown
local TorsoCosmeticDropdown
local CapeMod
local ArmCosmeticDropdown
local MedalCosmeticDropdown
local WeaponSkinDropdown
local GhillieToggle
local ArmorToggle
local WebbingToggle
local AutoApplyToggle

-- Track all items we've applied so we can remove them cleanly
local appliedItems = {}

local function trackItem(name, instance)
	if appliedItems[name] then
		pcall(function() appliedItems[name]:Destroy() end)
	end
	appliedItems[name] = instance
end

local function removeItem(name)
	if appliedItems[name] then
		pcall(function() appliedItems[name]:Destroy() end)
		appliedItems[name] = nil
	end
end

local function removeAllItems()
	for name, inst in pairs(appliedItems) do
		pcall(function() inst:Destroy() end)
		appliedItems[name] = nil
	end
end

-- Accessory names this module can create; used to clean leftovers from older sessions
local managedNames = {
	CustomHeadCosmetic = true,
	CustomTorsoCosmetic = true,
	CustomCape = true,
	CustomArmCosmetic = true,
	CustomMedalCosmetic = true,
	GhillieSuit = true,
}

local function sweepLeftovers(char)
	if not char then return end
	for _, child in ipairs(char:GetChildren()) do
		if managedNames[child.Name] then
			pcall(function() child:Destroy() end)
		end
	end
end

-- The game names its own cosmetic clones "<Slot>AccessoriesCosmetic<N>".
-- Clear those slots when we override them so old copies don't stack up.
local function clearGameCosmeticSlot(char, slotName, count)
	if not char then return end
	for i = 1, count do
		local old = char:FindFirstChild(slotName .. 'Cosmetic' .. i)
		if old then
			pcall(function() old:Destroy() end)
		end
	end
end

local function attachAccessory(char, acc)
	if not char or not acc then return end
	if ClientModule and ClientModule.addAccoutrement then
		pcall(function()
			ClientModule.addAccoutrement(char, acc)
		end)
	else
		local handle = acc:FindFirstChild('Handle')
		local head = char:FindFirstChild('Head')
		if handle and head then
			acc.Parent = char
			local weld = Instance.new('Weld')
			weld.Name = acc.Name
			weld.Part0 = head
			weld.Part1 = handle
			weld.C0 = CFrame.new(0, 0.5, 0)
			weld.C1 = acc.AttachmentPoint or CFrame.new()
			weld.Parent = head
		else
			local hum = char:FindFirstChildOfClass('Humanoid')
			if hum then
				pcall(function()
					hum:AddAccessory(acc)
				end)
			else
				acc.Parent = char
			end
		end
	end
end

local function applyWeaponSkin(tool)
	if not tool or WeaponSkinDropdown.Value == 'None' then return end
	if not SkinSystem then return end

	pcall(function()
		local applySkinModule = SkinSystem:FindFirstChild('Modules') and SkinSystem.Modules:FindFirstChild('ApplySkin')
		if applySkinModule then
			local ApplySkin = require(applySkinModule)
			ApplySkin(tool, WeaponSkinDropdown.Value .. '|1|0|0|0')
		end
	end)
end

local function applyCustomization()
	local char = lplr.Character
	if not char or not char:FindFirstChild('HumanoidRootPart') then return end

	-- Remove all previously applied custom items first
	removeAllItems()
	sweepLeftovers(char)

	local vis = char:FindFirstChild('Visualised')
	if vis then
		vis:Destroy()
	end

	local uniformsFolder = Customization and Customization:FindFirstChild('Theatre') and Customization.Theatre:FindFirstChild('Uniforms')
	local nationFolder = uniformsFolder and uniformsFolder:FindFirstChild(Nation.Value)
	local uniformFolder = nationFolder and (nationFolder:FindFirstChild(Uniform.Value) or nationFolder:FindFirstChild('Infantry'))

	if uniformFolder then
		local curYear = workspace:GetAttribute('Year')
		local yearName = curYear and tostring(curYear) or '1918'
		local yearFolder = uniformFolder:FindFirstChild(yearName)
			or uniformFolder:FindFirstChild('1918')
			or uniformFolder:FindFirstChild('1917')
			or uniformFolder:FindFirstChild('1916')
			or uniformFolder:FindFirstChild('1915')
			or uniformFolder:FindFirstChild('1914')

		if yearFolder then
			local roleFolder = Role.Value == 'Officer' and (yearFolder:FindFirstChild('Officer') or yearFolder:FindFirstChild('Ranker'))
				or (yearFolder:FindFirstChild('Ranker') or yearFolder:FindFirstChild('Officer'))

			if roleFolder then
				local shirtObj = roleFolder:FindFirstChild('Shirt')
				local pantsObj = roleFolder:FindFirstChild('Pants')

				local charShirt = char:FindFirstChildOfClass('Shirt') or char:FindFirstChild('Shirt')
				local charPants = char:FindFirstChildOfClass('Pants') or char:FindFirstChild('Pants')

				if not charShirt then
					charShirt = Instance.new('Shirt')
					charShirt.Name = 'Shirt'
					charShirt.Parent = char
				end
				if not charPants then
					charPants = Instance.new('Pants')
					charPants.Name = 'Pants'
					charPants.Parent = char
				end

				if shirtObj and shirtObj:IsA('Shirt') then
					charShirt.ShirtTemplate = shirtObj.ShirtTemplate
				end
				if pantsObj and pantsObj:IsA('Pants') then
					charPants.PantsTemplate = pantsObj.PantsTemplate
				end

				if Hat.Value ~= 'Default' then
					-- Remove any existing hats on the character
					for _, old in char:GetChildren() do
						if old.Name == 'Hat' or (old:IsA('Accessory') and old:GetAttribute('Hat') == true) then
							old:Destroy()
						end
					end

					local hatVal
					if Hat.Value == 'Hat 1' and roleFolder:FindFirstChild('Hat1') then
						hatVal = roleFolder.Hat1.Value
					elseif Hat.Value == 'Hat 2' and roleFolder:FindFirstChild('Hat2') then
						hatVal = roleFolder.Hat2.Value
					elseif Hat.Value == 'Hat 3' and roleFolder:FindFirstChild('Hat3') then
						hatVal = roleFolder.Hat3.Value
					elseif Hat.Value == 'Hat 4' and roleFolder:FindFirstChild('Hat4') then
						hatVal = roleFolder.Hat4.Value
					elseif Hat.Value == 'Hat 5' and roleFolder:FindFirstChild('Hat5') then
						hatVal = roleFolder.Hat5.Value
					elseif roleFolder:FindFirstChild('Hat1') then
						hatVal = roleFolder.Hat1.Value
					end

					if hatVal then
						local newHat = hatVal:Clone()
						newHat.Name = 'Hat'
						newHat:SetAttribute('Hat', true)
						attachAccessory(char, newHat)
						trackItem('Hat', newHat)
					end
				end

				if WebbingToggle.Enabled and roleFolder:FindFirstChild('Webbing') and roleFolder.Webbing.Value then
					local newWebbing = roleFolder.Webbing.Value:Clone()
					newWebbing.Name = 'Webbing'
					attachAccessory(char, newWebbing)
					trackItem('Webbing', newWebbing)
				end

				if ArmorToggle.Enabled and nationFolder:FindFirstChild('Armor') and nationFolder.Armor.Value then
					local newArmor = nationFolder.Armor.Value:Clone()
					newArmor.Name = 'Armor'
					attachAccessory(char, newArmor)
					trackItem('Armor', newArmor)
				end
			end
		end
	end

	if FaceDropdown.Value ~= 'Default' and Customization and Customization:FindFirstChild('Faces') then
		local faceObj = Customization.Faces:FindFirstChild(FaceDropdown.Value)
		local head = char:FindFirstChild('Head')
		local charFace = head and head:FindFirstChild('face')
		if charFace and faceObj and faceObj:IsA('Decal') then
			charFace.Texture = faceObj.Texture
		end
	end

	if FacialHairDropdown.Value ~= 'Default' then
		-- Remove any existing facial hair
		local oldFh = char:FindFirstChild('FacialHair')
		if oldFh then oldFh:Destroy() end

		if FacialHairDropdown.Value ~= 'None' and Customization and Customization:FindFirstChild('Accessories') and Customization.Accessories:FindFirstChild('FacialHair') then
			local fhObj = Customization.Accessories.FacialHair:FindFirstChild(FacialHairDropdown.Value)
			if fhObj then
				local newFh = fhObj:Clone()
				newFh.Name = 'FacialHair'
				attachAccessory(char, newFh)
				trackItem('FacialHair', newFh)
			end
		end
	end

	-- Cosmetics System (Head, Torso/Cape, Arm, Medal)
	local cosmeticsFolder = Customization and Customization:FindFirstChild('Accessories') and Customization.Accessories:FindFirstChild('Cosmetics')
	if cosmeticsFolder then
		-- Head Cosmetic (Gasmask, Goggles, Balaclava, etc.)
		if HeadCosmeticDropdown and HeadCosmeticDropdown.Value ~= 'None' then
			clearGameCosmeticSlot(char, 'HeadAccessories', 3)
			local item = cosmeticsFolder:FindFirstChild(HeadCosmeticDropdown.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomHeadCosmetic'
				attachAccessory(char, clone)
				trackItem('CustomHeadCosmetic', clone)
			end
		end

		-- Torso Cosmetic (Bandages, Scarfs, Fourragere, Pouches, Jerkin)
		if TorsoCosmeticDropdown and TorsoCosmeticDropdown.Value ~= 'None' then
			clearGameCosmeticSlot(char, 'TorsoAccessories', 1)
			local item = cosmeticsFolder:FindFirstChild(TorsoCosmeticDropdown.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomTorsoCosmetic'
				attachAccessory(char, clone)
				trackItem('CustomTorsoCosmetic', clone)
			end
		end

		-- Cape Mod (separate from torso cosmetic, can stack)
		if CapeMod and CapeMod.Value ~= 'None' then
			local oldGameCape = char:FindFirstChild('TorsoAccessoriesCosmetic2')
			if oldGameCape then
				pcall(function() oldGameCape:Destroy() end)
			end
			local item = cosmeticsFolder:FindFirstChild(CapeMod.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomCape'
				attachAccessory(char, clone)
				trackItem('CustomCape', clone)
			end
		end

		-- Arm Cosmetic (Gloves, Watch, Bandages)
		if ArmCosmeticDropdown and ArmCosmeticDropdown.Value ~= 'None' then
			clearGameCosmeticSlot(char, 'ArmAccessories', 2)
			local item = cosmeticsFolder:FindFirstChild(ArmCosmeticDropdown.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomArmCosmetic'
				attachAccessory(char, clone)
				trackItem('CustomArmCosmetic', clone)
			end
		end

		-- Medal / Valor Cosmetic
		if MedalCosmeticDropdown and MedalCosmeticDropdown.Value ~= 'None' then
			clearGameCosmeticSlot(char, 'MedalAccessories', 5)
			local item = cosmeticsFolder:FindFirstChild(MedalCosmeticDropdown.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomMedalCosmetic'
				attachAccessory(char, clone)
				trackItem('CustomMedalCosmetic', clone)
			end
		end
	end

	-- Sync attributes on CustomizationSelections if present.
	-- Setting them to nil when the dropdown is None prevents the game from
	-- re-adding an old cosmetic on the next visualise/respawn.
	pcall(function()
		local customSelections = lplr:FindFirstChild('CustomizationSelections')
		if not customSelections then return end

		local function setCosmetic(slotName, attribute, value)
			local slot = customSelections:FindFirstChild(slotName)
			if slot then
				if value and value ~= 'None' and value ~= 'Default' then
					slot:SetAttribute(attribute, value)
				else
					slot:SetAttribute(attribute, nil)
				end
			end
		end

		setCosmetic('HeadAccessories', 'Cosmetic1', HeadCosmeticDropdown and HeadCosmeticDropdown.Value)
		setCosmetic('TorsoAccessories', 'Cosmetic1', TorsoCosmeticDropdown and TorsoCosmeticDropdown.Value)
		setCosmetic('TorsoAccessories', 'Cosmetic2', CapeMod and CapeMod.Value)
		setCosmetic('ArmAccessories', 'Cosmetic1', ArmCosmeticDropdown and ArmCosmeticDropdown.Value)
		setCosmetic('MedalAccessories', 'Cosmetic1', MedalCosmeticDropdown and MedalCosmeticDropdown.Value)
	end)

	if GhillieToggle.Enabled then
		local ghillieAsset
		pcall(function()
			local classSystem = replicatedStorage:FindFirstChild('ClassSystem')
			local assets = classSystem and classSystem:FindFirstChild('Assets')
			local ghillies = assets and assets:FindFirstChild('Ghillie')
			if ghillies then
				ghillieAsset = ghillies:FindFirstChild('Ghillie_Green') or ghillies:GetChildren()[1]
			end
		end)

		if ghillieAsset then
			local newG = ghillieAsset:Clone()
			newG.Name = 'GhillieSuit'
			attachAccessory(char, newG)
			trackItem('GhillieSuit', newG)
		end
	end

	local curTool = getTool()
	if curTool then
		applyWeaponSkin(curTool)
	end
end

CustomizationChanger = vape.Categories.Utility:CreateModule({
	Name = 'CustomizationChanger',
	Function = function(callback)
		if callback then
			applyCustomization()

			if AutoApplyToggle.Enabled then
				CustomizationChanger:Clean(lplr.CharacterAdded:Connect(function()
					task.wait(0.7)
					applyCustomization()
				end))

				CustomizationChanger:Clean(lplr:GetPropertyChangedSignal('Team'):Connect(function()
					task.wait(0.5)
					applyCustomization()
				end))
			end

			local char = lplr.Character
			if char then
				CustomizationChanger:Clean(char.ChildAdded:Connect(function(child)
					if child:IsA('Tool') then
						task.wait(0.1)
						applyWeaponSkin(child)
					end
				end))
			end

			CustomizationChanger:Clean(lplr.CharacterAdded:Connect(function(newChar)
				CustomizationChanger:Clean(newChar.ChildAdded:Connect(function(child)
					if child:IsA('Tool') then
						task.wait(0.1)
						applyWeaponSkin(child)
					end
				end))
			end))
		else
			-- Module disabled: remove everything we applied
			removeAllItems()
			sweepLeftovers(lplr.Character)
		end
	end,
	Tooltip = 'Change your player uniform, hat, face, facial hair, cosmetics, cape, weapon skin, and armor.'
})

Nation = CustomizationChanger:CreateDropdown({
	Name = 'Nation',
	List = {
		'Germany',
		'France',
		'Britain',
		'Russia',
		'United States',
		'Ottoman Empire',
		'Italy',
		'Austria Hungary',
		'Bulgaria'
	},
	Default = 'Germany',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

Uniform = CustomizationChanger:CreateDropdown({
	Name = 'Uniform Type',
	List = {
		'Infantry',
		'Sturmtruppen',
		'Jagers',
		'Chasseurs Alpins',
		'Highlander',
		'Sikh',
		'Canadian',
		'ANZAC',
		'Serbian',
		'Harlem Hellfighter',
		'US Marines',
		'Alpini',
		'Carabinieri',
		'Kaiserschutzen',
		'Arabian',
		'Stormtroop'
	},
	Default = 'Infantry',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

Role = CustomizationChanger:CreateDropdown({
	Name = 'Role',
	List = {'Ranker', 'Officer'},
	Default = 'Ranker',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

Hat = CustomizationChanger:CreateDropdown({
	Name = 'Hat',
	List = {'Default', 'Hat 1', 'Hat 2', 'Hat 3', 'Hat 4', 'Hat 5'},
	Default = 'Hat 1',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

FaceDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Face',
	List = {
		'Default',
		'Face1',
		'Face2',
		'Face3',
		'Face4',
		'Face5',
		'Face6',
		'Face7',
		'Face8',
		'Face9',
		'Face10',
		'Face11',
		'Face12',
		'Face13',
		'Face14',
		'Face15',
		'Face16',
		'Face17',
		'Face18',
		'Face19',
		'Face20',
		'Face21'
	},
	Default = 'Default',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

FacialHairDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Facial Hair',
	List = {
		'Default',
		'None',
		'Beard',
		'Big Beard',
		'English Moustache',
		'Fancy',
		'Franz Josef',
		'Handlebar Chin Puff',
		'Handlebar Goatee',
		'Handlebar Moustache',
		'Moustache',
		'Moustache Chin Puff',
		'Mutton Chops',
		'Small Moustache',
		'St. Nicholas Beard',
		'Walrus Moustache'
	},
	Default = 'Default',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

HeadCosmeticDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Head Cosmetic',
	List = {
		'None',
		'Gasmask',
		'M2GasMask',
		'Tipo Ad Imbuto GasMask',
		'Balaclava',
		'Bandana',
		'Goggles',
		'Aviation Goggles',
		'Inuit Snow Goggles',
		"Dead Men's Goggles",
		"Dead Men's Mask",
		'HalloweenSkullMask',
		'SplatterMask',
		'Glasses',
		'Monocle',
		'Eyepatch',
		'Eye Bandage',
		'Jaw Bandage',
		'Wheat',
		'Woven Helmet'
	},
	Default = 'None',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

TorsoCosmeticDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Torso Cosmetic',
	List = {
		'None',
		'LeatherJerkin',
		'Chest Bandage',
		'Stomach Bandage',
		'Scarf Large',
		'Scarf Small',
		'Fourragere Red',
		'Fourragere Red&Green',
		'Fourragere Yellow&Green',
		'Bratwurst Bandolier',
		'GrenadePouches'
	},
	Default = 'None',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

CapeMod = CustomizationChanger:CreateDropdown({
	Name = 'Cape',
	List = {
		'None',
		'Cape',
		'Black Pelt Cape',
		'Grizzly Pelt Cape',
		'Polar Pelt Cape',
		'HalloweenTatteredCape',
		'Season1 Royal Cape',
		'USIndependenceCape',
		'OvercoatCape',
		"Dead Men's Cape"
	},
	Default = 'None',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

ArmCosmeticDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Arm Cosmetic',
	List = {
		'None',
		'Glove Left',
		'Glove Right',
		'Wrist Watch',
		'Left Arm Bandage',
		'Right Arm Bandage'
	},
	Default = 'None',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

MedalCosmeticDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Medal & Valor',
	List = {
		'None',
		'Service Medal',
		'GoldValorAccessory',
		'SilverValorAccessory',
		'Gold Aiguillette'
	},
	Default = 'None',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

WeaponSkinDropdown = CustomizationChanger:CreateDropdown({
	Name = 'Weapon Skin',
	List = {
		'None',
		'BlueRust',
		'GreenCamo',
		'Forest',
		'FrostedCamo',
		'Ironwork',
		'Lozenge',
		'TheyShallNotPass',
		'Stitch',
		'Tropics',
		'ShatteredIron',
		'Carpenter',
		'BrassPoppy',
		'DesertFront',
		'FancyTurkey'
	},
	Default = 'None',
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

GhillieToggle = CustomizationChanger:CreateToggle({
	Name = 'Ghillie Suit',
	Default = false,
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

ArmorToggle = CustomizationChanger:CreateToggle({
	Name = 'Trench Armor',
	Default = false,
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

WebbingToggle = CustomizationChanger:CreateToggle({
	Name = 'Webbing Equipment',
	Default = true,
	Function = function()
		if CustomizationChanger.Enabled then
			applyCustomization()
		end
	end
})

AutoApplyToggle = CustomizationChanger:CreateToggle({
	Name = 'Auto Apply on Respawn',
	Default = true
})

CustomizationChanger:CreateToggle({
	Name = 'Apply Now',
	Default = false,
	Function = function()
		applyCustomization()
	end
})
