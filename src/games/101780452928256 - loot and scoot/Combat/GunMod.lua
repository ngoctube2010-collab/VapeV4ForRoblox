local GunMod
local NoRecoil
local NoSpread
local ForceAuto
local RapidFire
local FireIntervalMult
local FastReload
local ReloadMult
local InstantDraw
local NoSlowdown
local NoFalloff
local NoOverheat

local origGunStats = {}
local origHeatStats = {}
local origRootAttrs = {}
local origStatsOf = nil

local reloadFields = {
	'ReloadTime',
	'ReloadTimeEmpty',
	'ReloadStart',
	'ReloadShell',
	'ReloadEnd',
	'ReloadTimeThumb',
	'ReloadTimeEmptyThumb'
}

local recoilRootAttrs = {
	KickScale = 0,
	KickUp = 0,
	KickBack = 0,
	KickFlip = 0,
	SlideKick = 0,
	SteadyRecoil = 1
}

local trackedFields = {
	'FireInterval',
	'Automatic',
	'Action',
	'Spread',
	'DrawTime',
	'MoveSpeed',
	'Control',
	'FalloffStart',
	'FalloffEnd',
	'FalloffMin',
	'ReloadTime',
	'ReloadTimeEmpty',
	'ReloadStart',
	'ReloadShell',
	'ReloadEnd',
	'ReloadTimeThumb',
	'ReloadTimeEmptyThumb'
}

local function cacheGunDefaults(guns)
	for id, stats in guns do
		if type(stats) ~= 'table' then continue end
		if not origGunStats[id] then
			local saved = {}
			for _, field in trackedFields do
				saved[field] = stats[field]
			end
			origGunStats[id] = saved
		end
		if type(stats.Heat) == 'table' and not origHeatStats[id] then
			origHeatStats[id] = {
				spinUp = stats.Heat.spinUp,
				cool = stats.Heat.cool,
				grace = stats.Heat.grace,
				lock = stats.Heat.lock
			}
		end
	end
end

local function applyStatsMod(stats, baseStats, baseHeat)
	if type(stats) ~= 'table' then return end
	baseStats = baseStats or stats

	if NoRecoil.Enabled then
		stats.Control = 100
	elseif baseStats.Control ~= nil then
		stats.Control = baseStats.Control
	end

	if NoSpread.Enabled then
		stats.Spread = 0
	else
		stats.Spread = baseStats.Spread
	end

	if ForceAuto.Enabled then
		stats.Automatic = true
		stats.Action = 'AUTO'
	else
		stats.Automatic = baseStats.Automatic
		stats.Action = baseStats.Action
	end

	if RapidFire.Enabled and type(baseStats.FireInterval) == 'number' then
		stats.FireInterval = math.max(0.025, baseStats.FireInterval * FireIntervalMult.Value)
	elseif baseStats.FireInterval ~= nil then
		stats.FireInterval = baseStats.FireInterval
	end

	if FastReload.Enabled then
		for _, field in reloadFields do
			if type(baseStats[field]) == 'number' then
				stats[field] = math.max(0.05, baseStats[field] * ReloadMult.Value)
			end
		end
	else
		for _, field in reloadFields do
			stats[field] = baseStats[field]
		end
	end

	if InstantDraw.Enabled and baseStats.DrawTime ~= nil then
		stats.DrawTime = 0.01
	else
		stats.DrawTime = baseStats.DrawTime
	end

	if NoSlowdown.Enabled and baseStats.MoveSpeed ~= nil then
		stats.MoveSpeed = 1
	else
		stats.MoveSpeed = baseStats.MoveSpeed
	end

	if NoFalloff.Enabled then
		if baseStats.FalloffStart ~= nil then stats.FalloffStart = 1000 end
		if baseStats.FalloffEnd ~= nil then stats.FalloffEnd = 1000 end
		if baseStats.FalloffMin ~= nil then stats.FalloffMin = 1 end
	else
		stats.FalloffStart = baseStats.FalloffStart
		stats.FalloffEnd = baseStats.FalloffEnd
		stats.FalloffMin = baseStats.FalloffMin
	end

	if type(stats.Heat) == 'table' then
		if NoOverheat.Enabled then
			stats.Heat.spinUp = 0
			stats.Heat.cool = 0.01
			stats.Heat.grace = 0
			stats.Heat.lock = 0
		elseif baseHeat then
			stats.Heat.spinUp = baseHeat.spinUp
			stats.Heat.cool = baseHeat.cool
			stats.Heat.grace = baseHeat.grace
			stats.Heat.lock = baseHeat.lock
		end
	end
end

local function applyRootAttrs(tool)
	if not ls.isGunTool(tool) then return end
	local root = tool:FindFirstChild('Root')
	if not root then return end

	if not origRootAttrs[root] then
		local saved = {}
		for attr in recoilRootAttrs do
			saved[attr] = root:GetAttribute(attr)
		end
		origRootAttrs[root] = saved
	end

	local saved = origRootAttrs[root]
	for attr, modVal in recoilRootAttrs do
		if NoRecoil.Enabled then
			root:SetAttribute(attr, modVal)
		else
			root:SetAttribute(attr, saved[attr])
		end
	end
end

local function restoreAllRootAttrs()
	for root, saved in origRootAttrs do
		if root and root.Parent then
			for attr, val in saved do
				pcall(function()
					root:SetAttribute(attr, val)
				end)
			end
		end
	end
	table.clear(origRootAttrs)
end

local function applyAllGuns()
	local sharedMod = ls.PistolShared
	if sharedMod and type(sharedMod.Guns) == 'table' then
		cacheGunDefaults(sharedMod.Guns)
		for id, stats in sharedMod.Guns do
			if type(stats) == 'table' then
				applyStatsMod(stats, origGunStats[id], origHeatStats[id])
			end
		end

		if type(sharedMod.statsOf) == 'function' and not origStatsOf then
			origStatsOf = sharedMod.statsOf
			sharedMod.statsOf = function(tool)
				local res = origStatsOf(tool)
				if GunMod.Enabled and type(res) == 'table' then
					local gunId = tool and (tool:GetAttribute('GunId') or tool.Name) or sharedMod.Starter
					if res ~= sharedMod.Guns[gunId] then
						local clone = table.clone(res)
						if type(res.Heat) == 'table' then
							clone.Heat = table.clone(res.Heat)
						end
						applyStatsMod(clone, origGunStats[gunId] or res, origHeatStats[gunId])
						clone.MagSize = res.MagSize
						clone.Reserve = res.Reserve
						return clone
					end
				end
				return res
			end
		end
	end

	local bp = lplr:FindFirstChildOfClass('Backpack')
	if bp then
		for _, child in bp:GetChildren() do
			applyRootAttrs(child)
		end
	end
	local char = lplr.Character
	if char then
		for _, child in char:GetChildren() do
			applyRootAttrs(child)
		end
	end
end

local function restoreAllGuns()
	local sharedMod = ls.PistolShared
	if sharedMod then
		if origStatsOf then
			sharedMod.statsOf = origStatsOf
			origStatsOf = nil
		end
		if type(sharedMod.Guns) == 'table' then
			for id, saved in origGunStats do
				local stats = sharedMod.Guns[id]
				if type(stats) == 'table' then
					for field, val in saved do
						stats[field] = val
					end
					local heatSaved = origHeatStats[id]
					if type(stats.Heat) == 'table' and heatSaved then
						stats.Heat.spinUp = heatSaved.spinUp
						stats.Heat.cool = heatSaved.cool
						stats.Heat.grace = heatSaved.grace
						stats.Heat.lock = heatSaved.lock
					end
				end
			end
		end
	end

	restoreAllRootAttrs()
end

local function hookContainer(container)
	if not container then return end
	for _, child in container:GetChildren() do
		applyRootAttrs(child)
	end
	GunMod:Clean(container.ChildAdded:Connect(function(child)
		task.wait(0.05)
		if GunMod.Enabled then
			applyRootAttrs(child)
		end
	end))
end

GunMod = vape.Categories.Combat:CreateModule({
	Name = 'GunMod',
	Function = function(callback)
		if callback then
			if not ls.PistolShared then
				task.spawn(function()
					for _ = 1, 25 do
						if not GunMod.Enabled then return end
						if ls.PistolShared then
							applyAllGuns()
							return
						end
						task.wait(0.25)
					end
				end)
			end
			applyAllGuns()
			hookContainer(lplr:FindFirstChildOfClass('Backpack'))
			hookContainer(lplr.Character)

			GunMod:Clean(lplr.CharacterAdded:Connect(function(newChar)
				task.wait(0.3)
				if GunMod.Enabled then
					applyAllGuns()
					hookContainer(newChar)
					hookContainer(lplr:FindFirstChildOfClass('Backpack'))
				end
			end))

			GunMod:Clean(runService.RenderStepped:Connect(function()
				if NoRecoil.Enabled and gameCamera and gameCamera:GetAttribute('ShotShake') ~= nil then
					gameCamera:SetAttribute('ShotShake', CFrame.identity)
				end
			end))
		else
			restoreAllGuns()
		end
	end,
	Tooltip = 'Modifies gun stats: no recoil, no spread, full auto, rapid fire, fast reload, and more'
})
NoRecoil = GunMod:CreateToggle({
	Name = 'No Recoil',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})
NoSpread = GunMod:CreateToggle({
	Name = 'No Spread',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})
ForceAuto = GunMod:CreateToggle({
	Name = 'Force Automatic',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})
RapidFire = GunMod:CreateToggle({
	Name = 'Rapid Fire',
	Default = false,
	Function = function(callback)
		if FireIntervalMult and FireIntervalMult.Object then
			FireIntervalMult.Object.Visible = callback
		end
		if GunMod.Enabled then applyAllGuns() end
	end
})
FireIntervalMult = GunMod:CreateSlider({
	Name = 'Fire Delay Mult',
	Min = 0.1,
	Max = 1,
	Default = 0.5,
	Decimal = 100,
	Darker = true,
	Visible = false,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end,
	Suffix = function()
		return 'x'
	end
})
FastReload = GunMod:CreateToggle({
	Name = 'Fast Reload',
	Default = true,
	Function = function(callback)
		if ReloadMult and ReloadMult.Object then
			ReloadMult.Object.Visible = callback
		end
		if GunMod.Enabled then applyAllGuns() end
	end
})
ReloadMult = GunMod:CreateSlider({
	Name = 'Reload Time Mult',
	Min = 0.1,
	Max = 1,
	Default = 0.4,
	Decimal = 100,
	Darker = true,
	Visible = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end,
	Suffix = function()
		return 'x'
	end
})
InstantDraw = GunMod:CreateToggle({
	Name = 'Instant Draw',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})
NoSlowdown = GunMod:CreateToggle({
	Name = 'No Move Slowdown',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})
NoFalloff = GunMod:CreateToggle({
	Name = 'No Damage Falloff',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})
NoOverheat = GunMod:CreateToggle({
	Name = 'No Overheat / SpinUp',
	Default = true,
	Function = function()
		if GunMod.Enabled then applyAllGuns() end
	end
})