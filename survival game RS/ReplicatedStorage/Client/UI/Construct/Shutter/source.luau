local v_u_1 = game:GetService("RunService")
local v_u_2 = require(script.Parent.Layout)
local v_u_3 = require(script.Parent.Parent.Motion)
local v_u_4 = require(script.Parent.Spec)
local v_u_27 = {
	["set"] = function(p5, p6, p7) -- name: set
		-- upvalues: (copy) v_u_2
		local v8 = p5:FindFirstChild("Shutter")
		if not (v8 and v8:IsA("UIGradient")) then
			v8 = Instance.new("UIGradient")
			v8.Name = "Shutter"
			v8.Rotation = 90
			v8.Parent = p5
		end
		v8.Enabled = true
		local v9 = {}
		for _, v10 in v_u_2.wipeStops(p6) do
			local v11 = NumberSequenceKeypoint.new
			local v12 = v10.t
			local v13 = v10.v
			table.insert(v9, v11(v12, v13))
		end
		v8.Transparency = NumberSequence.new(v9)
		p5.GroupTransparency = 1 - p7
	end,
	["clear"] = function(p14) -- name: clear
		local v15 = p14:FindFirstChild("Shutter")
		if v15 and v15:IsA("UIGradient") then
			v15.Enabled = false
		end
		p14.GroupTransparency = 0
	end,
	["play"] = function(p_u_16, p_u_17, p_u_18) -- name: play
		-- upvalues: (copy) v_u_3, (copy) v_u_27, (copy) v_u_2, (copy) v_u_4, (copy) v_u_1
		if not v_u_3.enabled() then
			if p_u_17 == "in" then
				v_u_27.clear(p_u_16)
				p_u_16.Visible = true
			else
				v_u_27.set(p_u_16, 0, 1)
			end
			if p_u_18 then
				p_u_18()
			end
			return function() end
		end
		p_u_16.Visible = true
		local v_u_19 = os.clock()
		local v_u_20 = nil
		local function v21() -- name: stop
			-- upvalues: (ref) v_u_20
			if v_u_20 then
				v_u_20:Disconnect()
				v_u_20 = nil
			end
		end
		local function v26() -- name: frame
			-- upvalues: (copy) v_u_19, (copy) p_u_17, (ref) v_u_2, (ref) v_u_27, (copy) p_u_16, (ref) v_u_20, (copy) p_u_18, (ref) v_u_4
			local v22 = os.clock() - v_u_19
			if p_u_17 == "in" then
				local v23 = v_u_2.shutter(v22)
				v_u_27.set(p_u_16, v23.wipe, v23.opacity)
				if v23.done then
					if v_u_20 then
						v_u_20:Disconnect()
						v_u_20 = nil
					end
					v_u_27.clear(p_u_16)
					if p_u_18 then
						p_u_18()
						return
					end
				end
			else
				local v24 = v22 / v_u_4.motion.shutterWipeS
				local v25 = math.clamp(v24, 0, 1)
				v_u_27.set(p_u_16, 1 - v25, 1)
				if v25 >= 1 then
					if v_u_20 then
						v_u_20:Disconnect()
						v_u_20 = nil
					end
					if p_u_18 then
						p_u_18()
					end
				end
			end
		end
		v_u_27.set(p_u_16, p_u_17 == "in" and 0 or 1, 1)
		v_u_20 = v_u_1.Heartbeat:Connect(v26)
		p_u_16.Destroying:Once(v21)
		return v21
	end
}
return v_u_27