local v_u_1 = game:GetService("UserInputService")
local v_u_2 = require(script.Parent.Motion)
local v_u_3 = require(script.Parent.Parent.Input.Touches)
return {
	["Held"] = table.freeze({
		["Button"] = 0.96,
		["Card"] = 0.97,
		["Bar"] = 0.94,
		["Key"] = 0.9
	}),
	["bind"] = function(p_u_4, p_u_5, p_u_6, p_u_7) -- name: bind
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1
		local v_u_8 = nil
		local v_u_9 = 1
		local v_u_10 = {}
		local function v_u_14() -- name: spring
			-- upvalues: (copy) p_u_5, (ref) v_u_9, (ref) v_u_2
			if p_u_5 == nil or v_u_9 == 1 then
				return
			else
				local v11 = (1 - v_u_9) * 0.3 + 1
				v_u_9 = 1
				local v12
				if v_u_2.enabled() then
					v12 = v_u_2.to(p_u_5, 0.07, {
						["Scale"] = v11
					}, Enum.EasingStyle.Quad)
				else
					v12 = nil
				end
				if v12 == nil then
					v_u_2.set(p_u_5, {
						["Scale"] = 1
					})
				else
					v12.Completed:Once(function(p13)
						-- upvalues: (ref) v_u_2, (ref) p_u_5
						if p13 == Enum.PlaybackState.Completed then
							v_u_2.to(p_u_5, 0.1, {
								["Scale"] = 1
							}, Enum.EasingStyle.Sine)
						end
					end)
				end
			end
		end
		local function v17() -- name: forget
			-- upvalues: (ref) v_u_8, (copy) v_u_10
			v_u_8 = nil
			for _, v15 in v_u_10 do
				v15:Disconnect()
			end
			local v16 = v_u_10
			table.clear(v16)
		end
		local function v_u_20() -- name: up
			-- upvalues: (ref) v_u_8, (copy) v_u_10, (copy) v_u_14, (copy) p_u_7
			if v_u_8 ~= nil then
				v_u_8 = nil
				for _, v18 in v_u_10 do
					v18:Disconnect()
				end
				local v19 = v_u_10
				table.clear(v19)
				v_u_14()
				if p_u_7 then
					p_u_7(false)
				end
			end
		end
		local function v_u_25(p21) -- name: lifted
			-- upvalues: (ref) v_u_8, (copy) v_u_10, (copy) v_u_14, (copy) p_u_7
			local v22 = v_u_8
			if v22 and (p21 == v22 or p21.UserInputType == v22.UserInputType and p21.KeyCode == v22.KeyCode) then
				if v_u_8 == nil then
					return
				end
				v_u_8 = nil
				for _, v23 in v_u_10 do
					v23:Disconnect()
				end
				local v24 = v_u_10
				table.clear(v24)
				v_u_14()
				if p_u_7 then
					p_u_7(false)
				end
			end
		end
		local v_u_38 = p_u_4.InputBegan:Connect(function(p26)
			-- upvalues: (ref) v_u_8, (copy) p_u_4, (ref) v_u_3, (copy) v_u_10, (ref) v_u_1, (copy) v_u_25, (copy) v_u_20, (ref) v_u_9, (copy) p_u_6, (copy) p_u_5, (ref) v_u_2, (copy) p_u_7
			if v_u_8 == nil then
				local v27 = p26.UserInputType
				if ((v27 == Enum.UserInputType.MouseButton1 or v27 == Enum.UserInputType.Touch) and true or p26.KeyCode == Enum.KeyCode.ButtonA) and (p_u_4.Active ~= false and v_u_3.fresh(p26)) then
					v_u_8 = p26
					local v28 = v_u_10
					local v29 = v_u_1.InputEnded
					local v30 = v_u_25
					table.insert(v28, v29:Connect(v30))
					local v31 = p_u_4:FindFirstAncestorWhichIsA("ScrollingFrame")
					if v31 then
						local v32 = v_u_10
						local v33 = v31:GetPropertyChangedSignal("CanvasPosition")
						local v34 = v_u_20
						table.insert(v32, v33:Connect(v34))
					end
					local v35 = p_u_6
					local v36
					if type(v35) == "function" then
						v36 = p_u_6()
					else
						v36 = p_u_6
					end
					v_u_9 = v36
					if p_u_5 and v_u_9 ~= 1 then
						local v37 = {
							["Scale"] = v_u_9
						}
						v_u_2.to(p_u_5, 0.06, v37, Enum.EasingStyle.Quad)
					end
					if p_u_7 then
						p_u_7(true)
					end
					return
				end
			end
		end)
		local v_u_39 = p_u_4.InputEnded:Connect(v_u_25)
		local v_u_40 = p_u_4.MouseLeave:Connect(v_u_20)
		local v_u_41 = p_u_4.SelectionLost:Connect(v_u_20)
		local v_u_42 = p_u_4.Destroying:Connect(v17)
		return function()
			-- upvalues: (ref) v_u_8, (copy) v_u_10, (copy) v_u_14, (copy) p_u_7, (copy) v_u_38, (copy) v_u_39, (copy) v_u_40, (copy) v_u_41, (copy) v_u_42
			if v_u_8 ~= nil then
				v_u_8 = nil
				for _, v43 in v_u_10 do
					v43:Disconnect()
				end
				local v44 = v_u_10
				table.clear(v44)
				v_u_14()
				if p_u_7 then
					p_u_7(false)
				end
			end
			for _, v45 in {
				v_u_38,
				v_u_39,
				v_u_40,
				v_u_41,
				v_u_42
			} do
				v45:Disconnect()
			end
		end
	end
}