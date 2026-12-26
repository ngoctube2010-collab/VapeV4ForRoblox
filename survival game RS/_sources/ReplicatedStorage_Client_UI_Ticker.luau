local v_u_1 = game:GetService("RunService")
local v_u_2 = require(script.Parent.Create)
local v_u_3 = require(script.Parent.Motion)
return {
	["new"] = function(p4) -- name: new
		-- upvalues: (copy) v_u_2, (copy) v_u_3, (copy) v_u_1
		local v5 = table.clone(p4)
		local v_u_9 = v5.Format or function(p6)
			local v7 = p6 + 0.5
			local v8 = math.floor(v7)
			return tostring(v8)
		end
		local v_u_10 = v5.Pop ~= false
		v5.Format = nil
		v5.Pop = nil
		v5.Role = v5.Role or "Number"
		v5.TextXAlignment = v5.TextXAlignment or Enum.TextXAlignment.Center
		v5.TextYAlignment = v5.TextYAlignment or Enum.TextYAlignment.Center
		local v_u_11 = v_u_2.label(v5)
		local v_u_12 = Instance.new("UIScale")
		v_u_12.Parent = v_u_11
		local v_u_13 = 0
		local v_u_14 = 0
		local v_u_15 = nil
		local function v16() -- name: stop
			-- upvalues: (ref) v_u_15
			if v_u_15 then
				v_u_15:Disconnect()
				v_u_15 = nil
			end
		end
		local function v_u_22(p17) -- name: step
			-- upvalues: (ref) v_u_13, (ref) v_u_14, (ref) v_u_15, (copy) v_u_11, (copy) v_u_9
			local v18 = v_u_13
			local v19 = v_u_14 - v_u_13
			local v20 = p17 * 14
			v_u_13 = v18 + v19 * math.min(1, v20)
			local v21 = v_u_14 - v_u_13
			if math.abs(v21) < 0.5 then
				v_u_13 = v_u_14
				if v_u_15 then
					v_u_15:Disconnect()
					v_u_15 = nil
				end
			end
			v_u_11.Text = v_u_9(v_u_13)
		end
		local v27 = {
			["root"] = v_u_11,
			["set"] = function(p23, p24) -- name: set
				-- upvalues: (ref) v_u_14, (ref) v_u_3, (ref) v_u_13, (ref) v_u_15, (copy) v_u_11, (copy) v_u_9, (ref) v_u_1, (copy) v_u_22, (copy) v_u_10, (copy) v_u_12
				if p23 ~= v_u_14 or p24 == true then
					local v25 = p23 ~= v_u_14
					v_u_14 = p23
					if p24 == true or not v_u_3.enabled() then
						v_u_13 = p23
						if v_u_15 then
							v_u_15:Disconnect()
							v_u_15 = nil
						end
						v_u_11.Text = v_u_9(v_u_13)
					elseif not v_u_15 then
						v_u_15 = v_u_1.Heartbeat:Connect(v_u_22)
					end
					if v25 and (v_u_10 and p24 ~= true) then
						v_u_3.pop(v_u_12)
					end
				end
			end,
			["get"] = function() -- name: get
				-- upvalues: (ref) v_u_14
				return v_u_14
			end,
			["setColor"] = function(p26) -- name: setColor
				-- upvalues: (ref) v_u_3, (copy) v_u_11
				v_u_3.to(v_u_11, 0.1, {
					["TextColor3"] = p26
				})
			end,
			["destroy"] = function() -- name: destroy
				-- upvalues: (ref) v_u_15, (copy) v_u_11
				if v_u_15 then
					v_u_15:Disconnect()
					v_u_15 = nil
				end
				v_u_11:Destroy()
			end
		}
		v_u_11.Destroying:Once(v16)
		v_u_11.Text = v_u_9(v_u_13)
		return v27
	end
}