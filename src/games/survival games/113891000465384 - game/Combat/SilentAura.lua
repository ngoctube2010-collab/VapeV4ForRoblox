local SilentAura

local function Hook(res)
	local entity = entitylib.EntityPosition({
		Part = 'RootPart',
		Range = 25,
		Players = true,
		Origin = res[1]
	})

	if entity then
		local cmag, closest = 9999, entity.RootPart.Position
		for _, part in entity.Character:GetChildren() do
			if part:IsA('BasePart') then
				local pos = part:GetClosestPointOnSurface(res[1])
				local mag = (pos - res[1]).Magnitude
				if mag < cmag then
					closest, cmag = pos, mag
				end
			end
		end

		targetinfo.Targets[entity] = os.clock() + 1
		res[2] = CFrame.lookAt(res[1], closest).LookVector * res[2].Magnitude
		return true
	end

	return false
end

SilentAura = vape.Categories.Combat:CreateModule({
	Name = 'SilentAura',
	Function = function(callback)
		if callback then
			if sg and sg.SetAimHook then
				sg.SetAimHook('SilentAura', 5, Hook)
			end
		else
			if sg and sg.SetAimHook then
				sg.SetAimHook('SilentAura', 5, nil)
			end
		end
	end,
	Tooltip = 'silly'
})