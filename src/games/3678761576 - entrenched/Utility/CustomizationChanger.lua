local CustomizationChanger
local Nation
local Uniform
local Role
local Hat
local FaceDropdown
local FacialHairDropdown
local HeadAccessory
local TorsoAccessory
local CapeAccessory
local ArmAccessory
local MedalAccessory
local WeaponSkinDropdown
local GhillieToggle
local ArmorToggle
local WebbingToggle
local AutoApplyToggle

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

				for _, old in char:GetChildren() do
					if old.Name == 'Hat' or (old:IsA('Accessory') and old:GetAttribute('Hat') == true) then
						old:Destroy()
					end
				end

				if Hat.Value ~= 'Default' then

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
					end
				end

				local oldWebbing = char:FindFirstChild('Webbing')
				if oldWebbing then oldWebbing:Destroy() end
				if WebbingToggle.Enabled and roleFolder:FindFirstChild('Webbing') and roleFolder.Webbing.Value then
					local newWebbing = roleFolder.Webbing.Value:Clone()
					newWebbing.Name = 'Webbing'
					attachAccessory(char, newWebbing)
				end

				local oldArmor = char:FindFirstChild('Armor')
				if oldArmor then oldArmor:Destroy() end
				if ArmorToggle.Enabled and nationFolder:FindFirstChild('Armor') and nationFolder.Armor.Value then
					local newArmor = nationFolder.Armor.Value:Clone()
					newArmor.Name = 'Armor'
					attachAccessory(char, newArmor)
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

	if FacialHairDropdown.Value ~= 'Default' and Customization and Customization:FindFirstChild('Accessories') and Customization.Accessories:FindFirstChild('FacialHair') then
		local oldFh = char:FindFirstChild('FacialHair')
		if oldFh then oldFh:Destroy() end
		if FacialHairDropdown.Value ~= 'None' then
			local fhObj = Customization.Accessories.FacialHair:FindFirstChild(FacialHairDropdown.Value)
			if fhObj then
				local newFh = fhObj:Clone()
				newFh.Name = 'FacialHair'
				attachAccessory(char, newFh)
			end
		end
	end

	-- Accessories System (Head, Torso, Cape, Arm, Medal)
	local cosmeticsFolder = Customization and Customization:FindFirstChild('Accessories') and Customization.Accessories:FindFirstChild('Cosmetics')
	if cosmeticsFolder then
		-- Head Accessory
		local oldHeadAcc = char:FindFirstChild('CustomHeadAccessory')
		if oldHeadAcc then oldHeadAcc:Destroy() end
		if HeadAccessory and HeadAccessory.Value ~= 'None' then
			local item = cosmeticsFolder:FindFirstChild(HeadAccessory.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomHeadAccessory'
				attachAccessory(char, clone)
			end
		end

		-- Torso Accessory
		local oldTorsoAcc = char:FindFirstChild('CustomTorsoAccessory')
		if oldTorsoAcc then oldTorsoAcc:Destroy() end
		if TorsoAccessory and TorsoAccessory.Value ~= 'None' then
			local item = cosmeticsFolder:FindFirstChild(TorsoAccessory.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomTorsoAccessory'
				attachAccessory(char, clone)
			end
		end

		-- Cape Accessory
		local oldCapeAcc = char:FindFirstChild('CustomCapeAccessory')
		if oldCapeAcc then oldCapeAcc:Destroy() end
		if CapeAccessory and CapeAccessory.Value ~= 'None' then
			local item = cosmeticsFolder:FindFirstChild(CapeAccessory.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomCapeAccessory'
				attachAccessory(char, clone)
			end
		end

		-- Arm Accessory
		local oldArmAcc = char:FindFirstChild('CustomArmAccessory')
		if oldArmAcc then oldArmAcc:Destroy() end
		if ArmAccessory and ArmAccessory.Value ~= 'None' then
			local item = cosmeticsFolder:FindFirstChild(ArmAccessory.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomArmAccessory'
				attachAccessory(char, clone)
			end
		end

		-- Medal Accessory
		local oldMedalAcc = char:FindFirstChild('CustomMedalAccessory')
		if oldMedalAcc then oldMedalAcc:Destroy() end
		if MedalAccessory and MedalAccessory.Value ~= 'None' then
			local item = cosmeticsFolder:FindFirstChild(MedalAccessory.Value)
			if item and item:IsA('Accessory') then
				local clone = item:Clone()
				clone.Name = 'CustomMedalAccessory'
				attachAccessory(char, clone)
			end
		end
	end

	-- Sync attributes on CustomizationSelections if present
	pcall(function()
		local customSelections = lplr:FindFirstChild('CustomizationSelections')
		if customSelections then
			local headAcc = customSelections:FindFirstChild('HeadAccessories')
			if headAcc and HeadAccessory and HeadAccessory.Value ~= 'None' then
				headAcc:SetAttribute('Cosmetic1', HeadAccessory.Value)
			end
			local torsoAcc = customSelections:FindFirstChild('TorsoAccessories')
			if torsoAcc then
				if TorsoAccessory and TorsoAccessory.Value ~= 'None' then
					torsoAcc:SetAttribute('Cosmetic1', TorsoAccessory.Value)
				end
				if CapeAccessory and CapeAccessory.Value ~= 'None' then
					torsoAcc:SetAttribute('Cosmetic2', CapeAccessory.Value)
				end
			end
			local armAcc = customSelections:FindFirstChild('ArmAccessories')
			if armAcc and ArmAccessory and ArmAccessory.Value ~= 'None' then
				armAcc:SetAttribute('Cosmetic1', ArmAccessory.Value)
			end
			local medalAcc = customSelections:FindFirstChild('MedalAccessories')
			if medalAcc and MedalAccessory and MedalAccessory.Value ~= 'None' then
				medalAcc:SetAttribute('Cosmetic1', MedalAccessory.Value)
			end
		end
	end)

	local oldGhillie = char:FindFirstChild('GhillieSuit')
	if oldGhillie then oldGhillie:Destroy() end
	if GhillieToggle.Enabled then
		if oldGhillie then oldGhillie:Destroy() end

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
		end
	end,
	Tooltip = 'Change your player uniform, hat, face, facial hair, accessories, weapon skin, and armor.'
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

HeadAccessory = CustomizationChanger:CreateDropdown({
	Name = 'Head Accessory',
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

TorsoAccessory = CustomizationChanger:CreateDropdown({
	Name = 'Torso Accessory',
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

CapeAccessory = CustomizationChanger:CreateDropdown({
	Name = 'Cape Accessory',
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

ArmAccessory = CustomizationChanger:CreateDropdown({
	Name = 'Arm Accessory',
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

MedalAccessory = CustomizationChanger:CreateDropdown({
	Name = 'Medal Accessory',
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
