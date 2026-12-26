local v_u_1 = require(script.Parent.Create)
local v_u_2 = require(script.Parent.Motion)
local v_u_3 = require(script.Parent.Panel)
local v_u_4 = require(script.Parent.Shape)
local v_u_5 = require(script.Parent.Theme)
local v_u_31 = {
	["build"] = function(p6) -- name: build
		-- upvalues: (copy) v_u_5, (copy) v_u_4, (copy) v_u_1, (copy) v_u_3
		local v7 = p6.Color or v_u_5.Color.Ember
		local v8 = p6.Width or 360
		local v9 = p6.Height or 56
		local v10 = v_u_4.inset(v9)
		local v11 = p6.Role or "Display"
		local v12 = v9 * 0.78
		local v13 = math.floor(v12)
		local v_u_14 = v_u_1.canvas({
			["Name"] = "Banner",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["LayoutOrder"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromOffset(v8, v9),
			["LayoutOrder"] = p6.LayoutOrder or 0,
			["Parent"] = p6.Parent
		})
		local v15 = Instance.new("UIScale")
		v15.Parent = v_u_14
		local v16 = {}
		local v17 = v_u_3.new({
			["Name"] = "Block",
			["Size"] = nil,
			["Color"] = nil,
			["Transparency"] = 0,
			["Cut"] = "Left",
			["Size"] = UDim2.new(0, v10 * 2 + 8, 1, 0),
			["Color"] = v7
		})
		local v18 = v_u_1.label
		local v19 = {
			["Name"] = "Text",
			["Position"] = nil,
			["Size"] = nil,
			["Text"] = nil,
			["Role"] = nil,
			["TextSize"] = nil,
			["TextColor3"] = nil,
			["TextXAlignment"] = nil,
			["TextYAlignment"] = nil,
			["ZIndex"] = 2,
			["Position"] = UDim2.fromOffset(v10 * 2 + 16, 0),
			["Size"] = UDim2.new(1, -(v10 * 3 + 24), p6.Sub and 0.62 or 1, 0),
			["Text"] = string.upper(p6.Text),
			["Role"] = v11
		}
		if p6.Sub then
			local v20 = v13 * 0.8
			v13 = math.floor(v20)
		end
		v19.TextSize = v13
		v19.TextColor3 = p6.TextColor or v_u_5.Color.Bone
		local v21
		if p6.Center then
			v21 = Enum.TextXAlignment.Center
		else
			v21 = Enum.TextXAlignment.Left
		end
		v19.TextXAlignment = v21
		v19.TextYAlignment = Enum.TextYAlignment.Center
		local v22 = v18(v19)
		local v23
		if p6.Sub then
			local v24 = v_u_1.label
			local v25 = {
				["Name"] = "Sub",
				["Position"] = nil,
				["Size"] = nil,
				["Text"] = nil,
				["Role"] = "Label",
				["TextColor3"] = nil,
				["TextXAlignment"] = nil,
				["TextYAlignment"] = nil,
				["ZIndex"] = 2,
				["Position"] = UDim2.new(0, v10 * 2 + 16, 0.58, 0),
				["Size"] = UDim2.new(1, -(v10 * 3 + 24), 0.34, 0),
				["Text"] = string.upper(p6.Sub),
				["TextColor3"] = v7
			}
			local v26
			if p6.Center then
				v26 = Enum.TextXAlignment.Center
			else
				v26 = Enum.TextXAlignment.Left
			end
			v25.TextXAlignment = v26
			v25.TextYAlignment = Enum.TextYAlignment.Top
			v23 = v24(v25)
		else
			v23 = false
		end
		__set_list(v16, 1, {v17, v22, v23})
		v_u_3.new({
			["Name"] = "Body",
			["Size"] = nil,
			["Color"] = nil,
			["Transparency"] = nil,
			["Accent"] = nil,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["Color"] = p6.Fill or v_u_5.Color.Soot,
			["Transparency"] = v_u_5.Alpha.Panel * 0.5,
			["Accent"] = v7,
			["Parent"] = v_u_14
		}, v16)
		return {
			["root"] = v_u_14,
			["scale"] = v15,
			["destroy"] = function() -- name: destroy
				-- upvalues: (copy) v_u_14
				v_u_14:Destroy()
			end
		}
	end,
	["play"] = function(p_u_27) -- name: play
		-- upvalues: (copy) v_u_31, (copy) v_u_2, (copy) v_u_5
		local v_u_28 = v_u_31.build(p_u_27)
		v_u_2.slamIn(v_u_28.scale, v_u_28.root)
		local v29 = p_u_27.Hold or v_u_5.Motion.AnnounceHold
		task.delay(v29, function()
			-- upvalues: (copy) v_u_28, (copy) p_u_27, (ref) v_u_2, (ref) v_u_5
			if v_u_28.root.Parent ~= nil then
				local v_u_30 = p_u_27.Release
				v_u_2.to(v_u_28.root, v_u_5.Motion.Slow, {
					["Position"] = UDim2.new(0.5, 0, 0.5, -24)
				}, Enum.EasingStyle.Quad)
				v_u_2.fadeOut(v_u_28.root, v_u_5.Motion.Slow, function()
					-- upvalues: (ref) v_u_28, (copy) v_u_30
					v_u_28.destroy()
					if v_u_30 then
						v_u_30:Destroy()
					end
				end)
			end
		end)
		return v_u_28
	end
}
return v_u_31