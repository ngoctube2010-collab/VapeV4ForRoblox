return {
	["apply"] = function(p_u_1, p_u_2) -- name: apply
		local v3 = {}
		local v4 = 0
		local v5 = {}
		for v6 in p_u_2.materialColors do
			table.insert(v3, v6)
		end
		table.sort(v3)
		for _, v_u_7 in v3 do
			if pcall(function()
				-- upvalues: (copy) v_u_7, (copy) p_u_1, (copy) p_u_2
				p_u_1:SetMaterialColor(Enum.Material[v_u_7], Color3.fromHex(p_u_2.materialColors[v_u_7]))
			end) then
				v4 = v4 + 1
			else
				table.insert(v5, v_u_7)
			end
		end
		local v_u_8 = p_u_2.water
		if not pcall(function()
			-- upvalues: (copy) p_u_1, (copy) v_u_8
			p_u_1.WaterColor = Color3.fromHex(v_u_8.color)
			p_u_1.WaterTransparency = v_u_8.transparency
			p_u_1.WaterReflectance = v_u_8.reflectance
			p_u_1.WaterWaveSize = v_u_8.waveSize
			p_u_1.WaterWaveSpeed = v_u_8.waveSpeed
		end) then
			table.insert(v5, "Water")
		end
		return v4, v5
	end
}