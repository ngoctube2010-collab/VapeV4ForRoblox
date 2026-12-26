local v_u_20 = {
	["of"] = function(p1, p2) -- name: of
		local v3 = table.clone(p1.materialColors)
		local v4 = p1.water
		local v5 = {
			["color"] = v4.color,
			["transparency"] = v4.transparency,
			["reflectance"] = v4.reflectance,
			["waveSize"] = v4.waveSize,
			["waveSpeed"] = v4.waveSpeed
		}
		if p2 then
			local v6 = p2.materialColors
			if v6 then
				for v7, v8 in v6 do
					v3[v7] = v8
				end
			end
			local v9 = p2.water
			if v9 then
				if v9.color ~= nil then
					v5.color = v9.color
				end
				if v9.transparency ~= nil then
					v5.transparency = v9.transparency
				end
				if v9.reflectance ~= nil then
					v5.reflectance = v9.reflectance
				end
				if v9.waveSize ~= nil then
					v5.waveSize = v9.waveSize
				end
				if v9.waveSpeed ~= nil then
					v5.waveSpeed = v9.waveSpeed
				end
			end
		end
		return {
			["materialColors"] = v3,
			["water"] = v5
		}
	end,
	["overlayFrom"] = function(p10, p11, p12) -- name: overlayFrom
		if p12 == nil then
			return nil
		else
			local v13 = p10.find(p12)
			if v13 == nil then
				return nil
			else
				local v14 = v13.config
				if v14 then
					v14 = v13.config.looks
				end
				local v15
				if type(v14) == "table" then
					v15 = v14.terrainColors
				else
					v15 = nil
				end
				if type(v15) == "table" then
					return v15
				else
					return p11[p12]
				end
			end
		end
	end,
	["overlay"] = function(p16) -- name: overlay
		-- upvalues: (copy) v_u_20
		if p16 == nil then
			return nil
		end
		local v17 = game:GetService("ReplicatedStorage")
		local v18 = require(v17.Shared.Config.Map.Registry)
		local v19 = require(v17.Shared.Config.Look.TerrainColors)
		return v_u_20.overlayFrom(v18, v19.maps, p16)
	end
}
return v_u_20