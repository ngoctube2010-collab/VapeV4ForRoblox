local v_u_1 = game:GetService("GuiService")
local v2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("UserInputService")
local v4 = require(v2.Shared.Config.Ui)
local v_u_5 = require(script.Parent.Create)
local v_u_6 = require(script.Parent.Theme)
local v_u_7 = require(script.Parent.TooltipPlace)
local v8 = {}
local v_u_9 = v4.tooltip
local v_u_10 = nil
local v_u_11 = nil
local v_u_12 = nil
local v_u_13 = setmetatable({}, {
	["__mode"] = "k"
})
local function v_u_28(p14) -- name: place
	-- upvalues: (ref) v_u_10, (copy) v_u_9, (copy) v_u_7
	local v15 = v_u_10
	if v15 ~= nil then
		local v16 = require(script.Parent.Scale)
		local v17 = v16.get
		local v18 = math.max(0.01, v17())
		local v19 = v15.Parent
		local v20 = Vector2.zero
		local v21 = v16.canvas()
		if v19 and v19:IsA("GuiObject") then
			v20 = v19.AbsolutePosition
			if v19.AbsoluteSize.X > 0 and v19.AbsoluteSize.Y > 0 then
				v21 = v19.AbsoluteSize / v18
			end
		end
		local v22 = (p14.AbsolutePosition - v20) / v18
		local v23 = p14.AbsoluteSize / v18
		local v24 = v15.AbsoluteSize / v18
		local v25
		if v24.X > 0 then
			v25 = {
				["w"] = v24.X,
				["h"] = v24.Y
			}
		else
			v25 = {
				["w"] = nil,
				["h"] = 0,
				["w"] = v_u_9.maxWidth
			}
		end
		local v26, v27 = v_u_7.place({
			["x"] = v22.X,
			["y"] = v22.Y,
			["w"] = v23.X,
			["h"] = v23.Y
		}, v25, {
			["w"] = v21.X,
			["h"] = v21.Y
		}, v_u_9.gap, v_u_9.edge)
		v15.AnchorPoint = Vector2.zero
		v15.Position = UDim2.fromOffset(v26, v27)
	end
end
local function v_u_37() -- name: ensure
	-- upvalues: (ref) v_u_10, (ref) v_u_11, (copy) v_u_5, (copy) v_u_6, (copy) v_u_9, (ref) v_u_12, (copy) v_u_28
	local v29 = v_u_10
	local v30 = v_u_11
	if v29 and (v30 and v29.Parent) then
		return v29, v30
	end
	local v31 = require(script.Parent.Screen).layer("Prompts")
	local v32 = v_u_5.label({
		["Name"] = "Text",
		["Role"] = "Small",
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["RichText"] = true,
		["LineHeight"] = 1.1,
		["AutomaticSize"] = nil,
		["Size"] = nil,
		["TextWrapped"] = true,
		["ZIndex"] = 21,
		["TextColor3"] = v_u_6.Color.Bone,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["AutomaticSize"] = Enum.AutomaticSize.XY,
		["Size"] = UDim2.fromOffset(0, 0)
	}, { v_u_5.new("UISizeConstraint", {
			["MaxSize"] = Vector2.new(v_u_9.maxWidth, 400)
		}) })
	local v33 = v_u_5.frame
	local v34 = {
		["Name"] = "Tooltip",
		["AutomaticSize"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.05,
		["Corner"] = nil,
		["Stroke"] = nil,
		["Padding"] = nil,
		["Visible"] = false,
		["ZIndex"] = 20,
		["Parent"] = nil,
		["AutomaticSize"] = Enum.AutomaticSize.XY,
		["Size"] = UDim2.fromOffset(0, 0),
		["BackgroundColor3"] = v_u_6.Color.Soot,
		["Corner"] = v_u_6.Size.Corner,
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1,
			["Mode"] = nil,
			["Color"] = v_u_6.Color.Line,
			["Mode"] = Enum.ApplyStrokeMode.Border
		},
		["Padding"] = {
			["X"] = 8,
			["Y"] = 5
		},
		["Parent"] = v31.root
	}
	local v_u_35 = v33(v34, { v32 })
	v_u_10 = v_u_35
	v_u_11 = v32
	v_u_35:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: (ref) v_u_12, (copy) v_u_35, (ref) v_u_28
		local v36 = v_u_12
		if v36 and v_u_35.Visible then
			v_u_28(v36)
		end
	end)
	return v_u_35, v32
end
local v_u_38 = {}
local function v_u_40(p39) -- name: onScreen
	if not p39:IsDescendantOf(game) then
		return false
	end
	while p39 do
		if p39:IsA("GuiObject") and not p39.Visible then
			return false
		end
		if p39:IsA("LayerCollector") then
			return p39.Enabled
		end
		p39 = p39.Parent
	end
	return true
end
local function v_u_68(p_u_41) -- name: watch
	-- upvalues: (copy) v_u_38, (ref) v_u_12, (copy) v_u_40, (ref) v_u_10, (copy) v_u_28, (copy) v_u_3
	for _, v42 in v_u_38 do
		v42:Disconnect()
	end
	local v43 = v_u_38
	table.clear(v43)
	local function v46() -- name: check
		-- upvalues: (ref) v_u_12, (copy) p_u_41, (ref) v_u_40, (ref) v_u_38, (ref) v_u_10
		if v_u_12 == p_u_41 and not v_u_40(p_u_41) then
			for _, v44 in v_u_38 do
				v44:Disconnect()
			end
			local v45 = v_u_38
			table.clear(v45)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
	end
	local v47 = v_u_38
	local v48 = p_u_41.AncestryChanged
	table.insert(v47, v48:Connect(v46))
	local v49 = v_u_38
	local v50 = p_u_41:GetPropertyChangedSignal("AbsolutePosition")
	local function v51()
		-- upvalues: (ref) v_u_12, (copy) p_u_41, (ref) v_u_28
		if v_u_12 == p_u_41 then
			v_u_28(p_u_41)
		end
	end
	table.insert(v49, v50:Connect(v51))
	while p_u_41 do
		if p_u_41:IsA("GuiObject") then
			local v52 = v_u_38
			local v53 = p_u_41:GetPropertyChangedSignal("Visible")
			table.insert(v52, v53:Connect(v46))
		elseif p_u_41:IsA("LayerCollector") then
			local v54 = v_u_38
			local v55 = p_u_41:GetPropertyChangedSignal("Enabled")
			table.insert(v54, v55:Connect(v46))
			break
		end
		p_u_41 = p_u_41.Parent
	end
	local v56 = v_u_38
	local v57 = v_u_3:GetPropertyChangedSignal("MouseBehavior")
	local function v60()
		-- upvalues: (ref) v_u_3, (ref) v_u_38, (ref) v_u_10, (ref) v_u_12
		if v_u_3.MouseBehavior ~= Enum.MouseBehavior.Default then
			for _, v58 in v_u_38 do
				v58:Disconnect()
			end
			local v59 = v_u_38
			table.clear(v59)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
	end
	table.insert(v56, v57:Connect(v60))
	local v61 = v_u_38
	local v62 = v_u_3.InputBegan
	local function v67(p63)
		-- upvalues: (ref) v_u_38, (ref) v_u_10, (ref) v_u_12
		local v64 = p63.UserInputType
		if v64 == Enum.UserInputType.MouseButton1 or v64 == Enum.UserInputType.MouseButton2 then
			for _, v65 in v_u_38 do
				v65:Disconnect()
			end
			local v66 = v_u_38
			table.clear(v66)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
	end
	table.insert(v61, v62:Connect(v67))
end
local function v_u_73(p69) -- name: styled
	-- upvalues: (copy) v_u_6, (copy) v_u_9
	local v70, v71 = string.match(p69, "^([^\n]*)\n(.*)$")
	if v70 == nil or v71 == nil then
		return string.gsub(string.gsub(string.gsub(p69, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")
	end
	local v72 = v_u_6.Color.BoneDim:ToHex()
	return ("%*\n<font color=\"#%*\" size=\"%*\">%*</font>"):format(string.gsub(string.gsub(string.gsub(v70, "&", "&amp;"), "<", "&lt;"), ">", "&gt;"), v72, v_u_9.restText, (string.gsub(string.gsub(string.gsub(v71, "&", "&amp;"), "<", "&lt;"), ">", "&gt;")))
end
local function v_u_82(p74, p75) -- name: show
	-- upvalues: (copy) v_u_40, (ref) v_u_12, (copy) v_u_38, (ref) v_u_10, (copy) v_u_37, (copy) v_u_73, (copy) v_u_28, (copy) v_u_68
	if v_u_40(p74) then
		local v76, v77 = pcall(p75)
		if v76 and (type(v77) == "string" and v77 ~= "") then
			local v78, v79 = v_u_37()
			v79.Text = v_u_73(v77)
			v_u_12 = p74
			v_u_28(p74)
			v78.Visible = true
			v_u_68(p74)
		end
	else
		if v_u_12 == p74 then
			for _, v80 in v_u_38 do
				v80:Disconnect()
			end
			local v81 = v_u_38
			table.clear(v81)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
		return
	end
end
function v8.attach(p_u_83, p_u_84) -- name: attach
	-- upvalues: (copy) v_u_82, (ref) v_u_12, (copy) v_u_13, (copy) v_u_38, (ref) v_u_10, (copy) v_u_3, (copy) v_u_9, (copy) v_u_1
	local v_u_85 = {}
	local v_u_86 = nil
	local v_u_87 = nil
	local v_u_88 = Vector2.zero
	local v_u_89 = {}
	local v90 = p_u_83.MouseEnter
	local function v95()
		-- upvalues: (ref) v_u_3, (ref) v_u_9, (ref) v_u_86, (ref) v_u_82, (copy) p_u_83, (copy) p_u_84, (ref) v_u_12, (ref) v_u_13
		if not v_u_3.TouchEnabled or v_u_3.MouseEnabled then
			local v91 = v_u_9.delayS
			local v92 = v_u_86
			v_u_86 = nil
			if v92 then
				local v93 = task.cancel
				pcall(v93, v92)
			end
			local v_u_94 = false
			v_u_86 = task.delay(v91, function()
				-- upvalues: (ref) v_u_86, (ref) v_u_82, (ref) p_u_83, (ref) p_u_84, (copy) v_u_94, (ref) v_u_12, (ref) v_u_13
				v_u_86 = nil
				v_u_82(p_u_83, p_u_84)
				if v_u_94 and v_u_12 == p_u_83 then
					v_u_13[p_u_83] = true
				end
			end)
		end
	end
	table.insert(v_u_85, v90:Connect(v95))
	local v96 = p_u_83.MouseLeave
	local function v101()
		-- upvalues: (ref) v_u_86, (copy) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10
		local v97 = v_u_86
		v_u_86 = nil
		if v97 then
			local v98 = task.cancel
			pcall(v98, v97)
		end
		if v_u_12 == p_u_83 then
			for _, v99 in v_u_38 do
				v99:Disconnect()
			end
			local v100 = v_u_38
			table.clear(v100)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
	end
	table.insert(v_u_85, v96:Connect(v101))
	local v102 = p_u_83.SelectionGained
	local function v103()
		-- upvalues: (ref) v_u_82, (copy) p_u_83, (copy) p_u_84
		v_u_82(p_u_83, p_u_84)
	end
	table.insert(v_u_85, v102:Connect(v103))
	local v104 = p_u_83.SelectionLost
	local function v107()
		-- upvalues: (copy) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10
		if v_u_12 == p_u_83 then
			for _, v105 in v_u_38 do
				v105:Disconnect()
			end
			local v106 = v_u_38
			table.clear(v106)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
	end
	table.insert(v_u_85, v104:Connect(v107))
	local v108 = p_u_83.InputBegan
	local function v136(p109)
		-- upvalues: (ref) v_u_13, (copy) p_u_83, (ref) v_u_87, (copy) v_u_89, (ref) v_u_88, (ref) v_u_3, (ref) v_u_9, (ref) v_u_86, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10, (ref) v_u_82, (copy) p_u_84
		if p109.UserInputType ~= Enum.UserInputType.MouseMovement then
			v_u_13[p_u_83] = nil
		end
		if p109.UserInputType == Enum.UserInputType.Touch then
			v_u_87 = nil
			for _, v110 in v_u_89 do
				v110:Disconnect()
			end
			local v111 = v_u_89
			table.clear(v111)
			v_u_87 = p109
			v_u_88 = Vector2.new(p109.Position.X, p109.Position.Y)
			local v112 = v_u_89
			local v113 = v_u_3.InputChanged
			local function v121(p114)
				-- upvalues: (ref) v_u_87, (ref) v_u_88, (ref) v_u_9, (ref) v_u_89, (ref) v_u_86, (ref) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10
				if p114 == v_u_87 and (Vector2.new(p114.Position.X, p114.Position.Y) - v_u_88).Magnitude > v_u_9.touchSlopPx then
					v_u_87 = nil
					for _, v115 in v_u_89 do
						v115:Disconnect()
					end
					local v116 = v_u_89
					table.clear(v116)
					local v117 = v_u_86
					v_u_86 = nil
					if v117 then
						local v118 = task.cancel
						pcall(v118, v117)
					end
					if v_u_12 == p_u_83 then
						for _, v119 in v_u_38 do
							v119:Disconnect()
						end
						local v120 = v_u_38
						table.clear(v120)
						if v_u_10 then
							v_u_10.Visible = false
						end
						v_u_12 = nil
					end
				end
			end
			table.insert(v112, v113:Connect(v121))
			local v122 = v_u_89
			local v123 = v_u_3.InputEnded
			local function v131(p124)
				-- upvalues: (ref) v_u_87, (ref) v_u_89, (ref) v_u_86, (ref) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10
				if p124 == v_u_87 then
					v_u_87 = nil
					for _, v125 in v_u_89 do
						v125:Disconnect()
					end
					local v126 = v_u_89
					table.clear(v126)
					local v127 = v_u_86
					v_u_86 = nil
					if v127 then
						local v128 = task.cancel
						pcall(v128, v127)
					end
					if v_u_12 == p_u_83 then
						for _, v129 in v_u_38 do
							v129:Disconnect()
						end
						local v130 = v_u_38
						table.clear(v130)
						if v_u_10 then
							v_u_10.Visible = false
						end
						v_u_12 = nil
					end
				end
			end
			table.insert(v122, v123:Connect(v131))
			local v132 = v_u_9.longPressS
			local v133 = v_u_86
			v_u_86 = nil
			if v133 then
				local v134 = task.cancel
				pcall(v134, v133)
			end
			local v_u_135 = true
			v_u_86 = task.delay(v132, function()
				-- upvalues: (ref) v_u_86, (ref) v_u_82, (ref) p_u_83, (ref) p_u_84, (copy) v_u_135, (ref) v_u_12, (ref) v_u_13
				v_u_86 = nil
				v_u_82(p_u_83, p_u_84)
				if v_u_135 and v_u_12 == p_u_83 then
					v_u_13[p_u_83] = true
				end
			end)
		end
	end
	table.insert(v_u_85, v108:Connect(v136))
	local v137 = p_u_83.InputEnded
	local function v145(p138)
		-- upvalues: (ref) v_u_87, (copy) v_u_89, (ref) v_u_86, (copy) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10
		if p138.UserInputType == Enum.UserInputType.Touch then
			v_u_87 = nil
			for _, v139 in v_u_89 do
				v139:Disconnect()
			end
			local v140 = v_u_89
			table.clear(v140)
			local v141 = v_u_86
			v_u_86 = nil
			if v141 then
				local v142 = task.cancel
				pcall(v142, v141)
			end
			if v_u_12 == p_u_83 then
				for _, v143 in v_u_38 do
					v143:Disconnect()
				end
				local v144 = v_u_38
				table.clear(v144)
				if v_u_10 then
					v_u_10.Visible = false
				end
				v_u_12 = nil
			end
		end
	end
	table.insert(v_u_85, v137:Connect(v145))
	local v146 = v_u_1:GetPropertyChangedSignal("SelectedObject")
	local function v149()
		-- upvalues: (ref) v_u_1, (copy) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10
		if v_u_1.SelectedObject ~= p_u_83 and v_u_12 == p_u_83 then
			for _, v147 in v_u_38 do
				v147:Disconnect()
			end
			local v148 = v_u_38
			table.clear(v148)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
	end
	table.insert(v_u_85, v146:Connect(v149))
	local function v158() -- name: detach
		-- upvalues: (ref) v_u_87, (copy) v_u_89, (ref) v_u_86, (copy) p_u_83, (ref) v_u_12, (ref) v_u_38, (ref) v_u_10, (ref) v_u_13, (copy) v_u_85
		v_u_87 = nil
		for _, v150 in v_u_89 do
			v150:Disconnect()
		end
		local v151 = v_u_89
		table.clear(v151)
		local v152 = v_u_86
		v_u_86 = nil
		if v152 then
			local v153 = task.cancel
			pcall(v153, v152)
		end
		if v_u_12 == p_u_83 then
			for _, v154 in v_u_38 do
				v154:Disconnect()
			end
			local v155 = v_u_38
			table.clear(v155)
			if v_u_10 then
				v_u_10.Visible = false
			end
			v_u_12 = nil
		end
		v_u_13[p_u_83] = nil
		for _, v156 in v_u_85 do
			v156:Disconnect()
		end
		local v157 = v_u_85
		table.clear(v157)
	end
	local v159 = p_u_83.Destroying
	table.insert(v_u_85, v159:Connect(v158))
	return v158
end
function v8.peeked(p160) -- name: peeked
	-- upvalues: (copy) v_u_13
	return v_u_13[p160] == true
end
return v8