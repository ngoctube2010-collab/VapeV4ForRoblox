local v_u_1 = game:GetService("CollectionService")
local v_u_2 = require(script.Parent.LightBudget)
return {
	["new"] = function(p3) -- name: new
		-- upvalues: (copy) v_u_1
		local v_u_4 = {
			["tag"] = p3,
			["known"] = {},
			["watching"] = {},
			["connections"] = {}
		}
		local v5 = v_u_4.connections
		local v6 = workspace.DescendantAdded
		table.insert(v5, v6:Connect(function(p_u_7)
			-- upvalues: (copy) v_u_4
			local v_u_8 = v_u_4
			if not p_u_7:IsA("Light") then
				p_u_7 = nil
			end
			if p_u_7 ~= nil then
				if v_u_8.known[p_u_7] or (p_u_7.Shadows or p_u_7:HasTag(v_u_8.tag)) then
					v_u_8.known[p_u_7] = true
					if not v_u_8.watching[p_u_7] then
						v_u_8.watching[p_u_7] = p_u_7.Destroying:Connect(function()
							-- upvalues: (copy) v_u_8, (copy) p_u_7
							local v9 = v_u_8
							local v10 = p_u_7
							v9.known[v10] = nil
							local v11 = v9.watching[v10]
							if v11 then
								v11:Disconnect()
								v9.watching[v10] = nil
							end
						end)
					end
				end
			end
		end))
		local v12 = v_u_4.connections
		local v13 = v_u_1:GetInstanceAddedSignal(p3)
		table.insert(v12, v13:Connect(function(p_u_14)
			-- upvalues: (copy) v_u_4
			if not p_u_14:IsA("Light") then
				p_u_14 = nil
			end
			if p_u_14 then
				local v_u_15 = v_u_4
				v_u_15.known[p_u_14] = true
				if not v_u_15.watching[p_u_14] then
					v_u_15.watching[p_u_14] = p_u_14.Destroying:Connect(function()
						-- upvalues: (copy) v_u_15, (copy) p_u_14
						local v16 = v_u_15
						local v17 = p_u_14
						v16.known[v17] = nil
						local v18 = v16.watching[v17]
						if v18 then
							v18:Disconnect()
							v16.watching[v17] = nil
						end
					end)
				end
			end
		end))
		local v19 = v_u_4.connections
		local v20 = v_u_1:GetInstanceRemovedSignal(p3)
		table.insert(v19, v20:Connect(function(p21)
			-- upvalues: (copy) v_u_4
			local v22 = v_u_4
			v22.known[p21] = nil
			local v23 = v22.watching[p21]
			if v23 then
				v23:Disconnect()
				v22.watching[p21] = nil
			end
		end))
		for _, v_u_25 in v_u_1:GetTagged(p3) do
			if not v_u_25:IsA("Light") then
				local v_u_25 = nil
			end
			if not v_u_25 then
				continue
			end
			v_u_4.known[v_u_25] = true
			if v_u_4.watching[v_u_25] then
				continue
			end
			v_u_4.watching[v_u_25] = v_u_25.Destroying:Connect(function()
				-- upvalues: (copy) v_u_4, (copy) v_u_25
				local v26 = v_u_4
				local v27 = v_u_25
				v26.known[v27] = nil
				local v28 = v26.watching[v27]
				if v28 then
					v28:Disconnect()
					v26.watching[v27] = nil
				end
			end)
		end
		for _, v_u_30 in workspace:GetDescendants() do
			if not v_u_30:IsA("Light") then
				local v_u_30 = nil
			end
			if v_u_30 == nil then
				continue
			end
			if not (v_u_4.known[v_u_30] or (v_u_30.Shadows or v_u_30:HasTag(v_u_4.tag))) then
				continue
			end
			v_u_4.known[v_u_30] = true
			if v_u_4.watching[v_u_30] then
				continue
			end
			v_u_4.watching[v_u_30] = v_u_30.Destroying:Connect(function()
				-- upvalues: (copy) v_u_4, (copy) v_u_30
				local v31 = v_u_4
				local v32 = v_u_30
				v31.known[v32] = nil
				local v33 = v31.watching[v32]
				if v33 then
					v33:Disconnect()
					v31.watching[v32] = nil
				end
			end)
		end
		return v_u_4
	end,
	["refresh"] = function(p34, p35, p36, p37, p38) -- name: refresh
		-- upvalues: (copy) v_u_2
		local v39 = not p35 and Vector3.new(0, 0, 0) or p35.CFrame.Position
		local v40 = {}
		local v41 = {}
		for v43 in p34.known do
			if not v43:IsA("Light") then
				local v43 = nil
			end
			if v43 == nil then
				continue
			end
			if v43:IsDescendantOf(workspace) then
				local v44 = v43.Parent
				local v45
				if v44 == nil then
					v45 = nil
				elseif v44:IsA("BasePart") then
					v45 = v44.Position
				elseif v44:IsA("Attachment") then
					v45 = v44.WorldPosition
				else
					v45 = nil
				end
				if v43.Enabled and v45 ~= nil then
					table.insert(v40, v43)
					local v46 = {
						["id"] = v43,
						["distance"] = (v45 - v39).Magnitude,
						["on"] = v43.Shadows
					}
					local v47
					if p35 == nil then
						v47 = false
					else
						v47 = v43:IsDescendantOf(p35)
					end
					v46.priority = v47
					table.insert(v41, v46)
				else
					if not v43.Shadows then
						continue
					end
					v43.Shadows = false
				end
			else
				if not v43.Shadows then
					continue
				end
				v43.Shadows = false
			end
		end
		local v48 = v_u_2.choose(v41, p36, p37, p38)
		local v49 = 0
		for _, v50 in v40 do
			local v51 = v48[v50] == true
			if v50.Shadows ~= v51 then
				v50.Shadows = v51
			end
			if not v51 then
				continue
			end
			v49 = v49 + 1
		end
		return v49
	end,
	["count"] = function(p52) -- name: count
		local v53 = 0
		for v54 in p52.known do
			if not v54:IsDescendantOf(workspace) then
				continue
			end
			v53 = v53 + 1
		end
		return v53
	end,
	["shadowed"] = function(p55) -- name: shadowed
		local v56 = 0
		for v58 in p55.known do
			if not v58:IsA("Light") then
				local v58 = nil
			end
			if not (v58 and (v58.Enabled and (v58.Shadows and v58:IsDescendantOf(workspace)))) then
				continue
			end
			v56 = v56 + 1
		end
		return v56
	end,
	["destroy"] = function(p59) -- name: destroy
		for _, v60 in p59.connections do
			v60:Disconnect()
		end
		local v61 = p59.connections
		table.clear(v61)
		for _, v62 in p59.watching do
			v62:Disconnect()
		end
		local v63 = p59.watching
		table.clear(v63)
		local v64 = p59.known
		table.clear(v64)
	end
}