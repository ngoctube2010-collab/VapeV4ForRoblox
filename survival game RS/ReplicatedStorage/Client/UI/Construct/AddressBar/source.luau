local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("RunService")
local v_u_3 = game:GetService("TextService")
local v4 = require(v1.Shared.Util.Signal)
local v_u_5 = require(script.Parent.Parent.Create)
local v_u_6 = require(script.Parent.Layout)
local v_u_7 = require(script.Parent.Parent.Motion)
local v_u_8 = require(script.Parent.Queue)
local v_u_9 = require(script.Parent.Parent.Scale)
local v_u_10 = require(script.Parent.Parent.Screen)
local v_u_11 = require(script.Parent.Shutter)
local v12 = require(script.Parent.Spec)
local v_u_13 = require(script.Parent.Text)
local v_u_14 = require(script.Parent.Parent.Theme)
local v_u_15 = require(script.Parent.Parent.Ward)
local v_u_16 = {
	["Reach"] = v4.new(),
	["HoldChanged"] = v4.new()
}
local v_u_17 = v12.address
local v_u_18 = v12.motion
local v_u_19 = v_u_8.new(v_u_17.maxQueued)
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = "typing"
local v_u_23 = 0
local v_u_24 = 0
local v_u_25 = false
local v_u_26 = nil
local v_u_27 = -1
local v_u_28 = true
local v_u_29 = 0
local v_u_30 = nil
local v_u_31 = {}
local v_u_32 = 0
local v_u_33 = 0
local v_u_34 = v_u_17.width
local v_u_35 = nil
local v_u_36 = nil
local function v_u_43() -- name: applyPadding
	-- upvalues: (ref) v_u_36, (copy) v_u_9, (copy) v_u_14, (ref) v_u_35
	local v37 = v_u_36
	if v37 ~= nil then
		local v38 = v_u_9.insets()
		local v39 = v_u_14.Space.Edge
		v37.PaddingLeft = UDim.new(0, v38.left + v39)
		v37.PaddingRight = UDim.new(0, v38.right + v39)
		local v40 = UDim.new
		local v41 = 0
		local v42
		if v_u_35 == nil then
			v42 = v38.top + v39
		else
			v42 = v_u_35
		end
		v37.PaddingTop = v40(v41, v42)
		v37.PaddingBottom = UDim.new(0, v38.bottom + v39)
	end
end
local function v_u_52() -- name: report
	-- upvalues: (ref) v_u_20, (copy) v_u_9, (ref) v_u_29, (ref) v_u_35, (copy) v_u_14, (ref) v_u_32, (ref) v_u_33, (copy) v_u_16
	local v44 = v_u_20
	local v45, v46
	if v44 and (v44.holder.Visible and v44.holder.Parent) then
		local v47 = v_u_9.get()
		local v48 = math.max(v47, 0.01)
		local v49 = v_u_35
		local v50 = v44.holder.AbsoluteSize.Y / v48 + v_u_29 * v_u_9.canvas().Y + (v49 == nil and 0 or v49 - (v_u_9.insets().top + v_u_14.Space.Edge))
		v45 = math.ceil(v50)
		local v51 = v44.holder.AbsoluteSize.X / v48
		v46 = math.ceil(v51)
	else
		v45 = 0
		v46 = 0
	end
	if v45 ~= v_u_32 or v46 ~= v_u_33 then
		v_u_32 = v45
		v_u_33 = v46
		v_u_16.Reach:Fire(v45)
	end
end
local function v_u_66() -- name: build
	-- upvalues: (copy) v_u_10, (copy) v_u_5, (ref) v_u_29, (copy) v_u_17, (ref) v_u_36, (copy) v_u_43, (copy) v_u_9, (copy) v_u_52, (copy) v_u_14, (copy) v_u_15
	local v53 = v_u_10.layer("Overlay")
	local v54 = v_u_5.frame({
		["Name"] = "AddressLayer",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Active"] = false,
		["Parent"] = nil,
		["Position"] = UDim2.fromScale(0, v_u_29),
		["Size"] = UDim2.fromScale(1, 1 - v_u_29),
		["ZIndex"] = v_u_17.layerZIndex,
		["Parent"] = v53.root
	})
	local v55 = Instance.new("UIPadding")
	v_u_36 = v55
	v_u_43()
	v55.Parent = v54
	local v_u_56 = v_u_9.InsetsChanged:Connect(function()
		-- upvalues: (ref) v_u_43, (ref) v_u_52
		v_u_43()
		v_u_52()
	end)
	v55.Destroying:Once(function()
		-- upvalues: (copy) v_u_56
		v_u_56:Disconnect()
	end)
	local v57 = v_u_5.canvas({
		["Name"] = "AddressBar",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["ZIndex"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.new(1, 0, 0, v_u_17.height),
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		["ZIndex"] = v_u_17.zIndex,
		["Parent"] = v54
	})
	local v58 = Instance.new("UISizeConstraint")
	v58.MaxSize = Vector2.new(v_u_17.width, (1 / 0))
	v58.MinSize = Vector2.new(0, v_u_17.height)
	v58.Parent = v57
	local v59 = v_u_5.label
	local v60 = {
		["Name"] = "Body",
		["Size"] = nil,
		["AutomaticSize"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Role"] = "ConstructData",
		["TextColor3"] = nil,
		["TextSize"] = nil,
		["TextWrapped"] = true,
		["TextXAlignment"] = nil,
		["TextYAlignment"] = nil,
		["MaxVisibleGraphemes"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Padding"] = nil,
		["Size"] = UDim2.new(1, 0, 0, v_u_17.height),
		["AutomaticSize"] = Enum.AutomaticSize.Y,
		["BackgroundColor3"] = v_u_14.Color.ConstructInk,
		["BackgroundTransparency"] = v_u_14.Alpha.Construct,
		["TextColor3"] = v_u_14.Color.ConstructWhite,
		["TextSize"] = v_u_17.textSize,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["TextYAlignment"] = Enum.TextYAlignment.Center,
		["ZIndex"] = v_u_17.zIndex,
		["Parent"] = v57,
		["Padding"] = {
			["Left"] = v_u_17.padLeft,
			["Right"] = v_u_17.padRight,
			["Top"] = v_u_17.padY,
			["Bottom"] = v_u_17.padY
		}
	}
	local v61 = v59(v60)
	local v62 = v_u_15.frame(v61, v_u_17.wardSize, v_u_14.Color.ConstructWhite)
	v62.AnchorPoint = Vector2.new(0, 0.5)
	v62.Position = UDim2.new(0, v_u_17.wardLeft - v_u_17.padLeft, 0.5, 0)
	v62.ZIndex = v_u_17.zIndex + 1
	for _, v63 in v62:GetChildren() do
		if not v63:IsA("GuiObject") then
			continue
		end
		v63.ZIndex = v_u_17.zIndex + 1
	end
	local v64 = v_u_5.frame({
		["Name"] = "Dot",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.new(1, v_u_17.padRight - v_u_17.dotRight, 0.5, 0),
		["Size"] = UDim2.fromOffset(v_u_17.dotSize, v_u_17.dotSize),
		["BackgroundColor3"] = v_u_14.Color.SignalRed,
		["ZIndex"] = v_u_17.zIndex + 1,
		["Parent"] = v61
	})
	v_u_5.new("UICorner", {
		["CornerRadius"] = UDim.new(1, 0),
		["Parent"] = v64
	})
	local v65 = v_u_5.label({
		["Name"] = "AddressMeasure",
		["Size"] = nil,
		["Role"] = "ConstructData",
		["TextSize"] = nil,
		["TextWrapped"] = false,
		["Visible"] = false,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(0, 0),
		["TextSize"] = v_u_17.textSize,
		["Parent"] = v53.gui
	})
	v57:GetPropertyChangedSignal("AbsoluteSize"):Connect(v_u_52)
	v57:GetPropertyChangedSignal("Visible"):Connect(v_u_52)
	return {
		["band"] = v54,
		["holder"] = v57,
		["body"] = v61,
		["dot"] = v64,
		["ward"] = v62,
		["size"] = v58,
		["measure"] = v65
	}
end
local function v_u_75(p67, p_u_68, p_u_69) -- name: lineWidth
	-- upvalues: (copy) v_u_3, (copy) v_u_13, (copy) v_u_17
	local v70 = p67.measure
	v70.FontFace = p67.body.FontFace
	v70.TextSize = p_u_69
	v70.Text = p_u_68
	local v71 = v70.TextBounds.X
	if v71 > 0 then
		return v71
	else
		local function v72()
			-- upvalues: (ref) v_u_3, (copy) p_u_68, (copy) p_u_69
			return v_u_3:GetTextSize(p_u_68, p_u_69, Enum.Font.RobotoMono, Vector2.new(100000, 100000))
		end
		local v73, v74 = pcall(v72)
		if v73 and v74.X > 0 then
			return v74.X
		else
			return v_u_13.length(p_u_68) * p_u_69 * v_u_17.charEstimate
		end
	end
end
local function v_u_92(p76) -- name: fit
	-- upvalues: (copy) v_u_17, (ref) v_u_34, (ref) v_u_30, (copy) v_u_9
	local v77 = p76.holder
	v77.AnchorPoint = Vector2.new(0.5, 0)
	v77.Position = UDim2.fromScale(0.5, 0)
	v77.Size = UDim2.new(1, 0, 0, v_u_17.height)
	p76.size.MaxSize = Vector2.new(v_u_34, (1 / 0))
	local v78 = v_u_30
	if v78 == nil or (v78.Parent == nil or not (v78.Visible and p76.dot.Visible)) then
		return
	else
		local v79 = v_u_9.get()
		local v80 = math.max(v79, 0.01)
		local v81 = p76.band:FindFirstChildOfClass("UIPadding")
		local v82 = not v81 and 0 or v81.PaddingLeft.Offset
		local v83 = not v81 and 0 or v81.PaddingRight.Offset
		local v84 = p76.band.AbsolutePosition.X / v80 + v82
		local v85 = p76.band.AbsoluteSize.X / v80 - v82 - v83
		local v86 = v_u_34
		local v87 = v84 + (v85 - math.min(v86, v85)) / 2
		local v88 = (v78.AbsolutePosition.X + v78.AbsoluteSize.X) / v80 + 12
		if v88 <= v87 then
			return
		else
			local v89 = v_u_34
			local v90 = v84 + v85 - v88
			local v91 = math.min(v89, v90)
			if v91 >= 360 then
				v77.AnchorPoint = Vector2.new(0, 0)
				v77.Position = UDim2.fromOffset(v88 - v84, 0)
				v77.Size = UDim2.fromOffset(v91, v_u_17.height)
			end
		end
	end
end
local function v_u_95() -- name: ensureView
	-- upvalues: (ref) v_u_20, (copy) v_u_66, (copy) v_u_92
	local v93 = v_u_20
	if v93 and v93.holder.Parent then
		return v93
	end
	local v_u_94 = v_u_66()
	v_u_20 = v_u_94
	v_u_94.band:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
		-- upvalues: (ref) v_u_92, (copy) v_u_94
		v_u_92(v_u_94)
	end)
	v_u_92(v_u_94)
	return v_u_94
end
local function v_u_110(p96, p97) -- name: applyMode
	-- upvalues: (copy) v_u_9, (copy) v_u_17, (ref) v_u_34, (copy) v_u_6, (copy) v_u_75, (copy) v_u_92
	local v98 = p97.number
	local v99 = v_u_9.get()
	local v100 = math.max(v99, 0.01)
	local v101 = p96.band:FindFirstChildOfClass("UIPadding")
	local v102 = not v101 and 0 or v101.PaddingLeft.Offset + v101.PaddingRight.Offset
	local v103
	if p96.band.AbsoluteSize.X > 0 then
		v103 = p96.band.AbsoluteSize.X / v100 - v102
	else
		v103 = v_u_17.width
	end
	local v104
	if v98 then
		v104 = v_u_17.countTextSize
	else
		v104 = v_u_17.textSize
	end
	v_u_34 = v_u_6.addressWidth(v_u_75(p96, p97.text, v104), v103)
	p96.body.Text = p97.text
	p96.body.MaxVisibleGraphemes = 0
	local v105 = p96.body
	local v106
	if v98 then
		v106 = v_u_17.countTextSize
	else
		v106 = v_u_17.textSize
	end
	v105.TextSize = v106
	local v107 = p96.body
	local v108
	if v98 then
		v108 = Enum.TextXAlignment.Center
	else
		v108 = Enum.TextXAlignment.Left
	end
	v107.TextXAlignment = v108
	local v109
	if v98 then
		v109 = v_u_17.countHeight
	else
		v109 = v_u_17.height
	end
	p96.size.MinSize = Vector2.new(0, v109)
	p96.body.Size = UDim2.new(1, 0, 0, v109)
	p96.dot.Visible = not v98
	v_u_92(p96)
end
local v_u_111 = nil
local function v_u_122() -- name: step
	-- upvalues: (ref) v_u_20, (ref) v_u_21, (ref) v_u_26, (ref) v_u_25, (copy) v_u_6, (ref) v_u_24, (ref) v_u_22, (copy) v_u_18, (copy) v_u_11, (ref) v_u_111, (copy) v_u_7, (copy) v_u_13, (ref) v_u_28, (ref) v_u_23, (ref) v_u_27
	local v112 = v_u_20
	local v113 = v_u_21
	if v112 == nil or v113 == nil then
		if v_u_26 then
			v_u_26:Disconnect()
			v_u_26 = nil
		end
	else
		local v114 = os.clock()
		if v_u_25 then
			local v115 = v_u_6.shutter(v114 - v_u_24)
			if v_u_22 == "leaving" then
				local v116 = (v114 - v_u_24) / v_u_18.shutterWipeS
				local v117 = math.clamp(v116, 0, 1)
				v_u_11.set(v112.holder, 1 - v117, 1)
				if v117 >= 1 then
					v_u_25 = false
					v_u_21 = nil
					local v118 = v_u_20
					if v118 then
						v118.holder.Visible = false
					end
					v_u_111()
				end
				return
			end
			v_u_11.set(v112.holder, v115.wipe, v115.opacity)
			if v115.done then
				v_u_25 = false
				v_u_11.clear(v112.holder)
			end
		end
		local v119 = not v_u_7.enabled() or v_u_13.cursorOn(v114 * v_u_18.blinkHz * 2, 1)
		if v119 ~= v_u_28 then
			v_u_28 = v119
			v112.dot.BackgroundTransparency = v119 and 0 or 0.7
		end
		if v_u_22 == "typing" then
			local v120
			if v_u_7.enabled() and not v113.number then
				v120 = v_u_13.revealed(v113.text, v114 - v_u_23, v_u_18.typeCps)
			else
				v120 = v_u_13.length(v113.text)
			end
			if v120 ~= v_u_27 then
				v_u_27 = v120
				v112.body.MaxVisibleGraphemes = v120
			end
			if v_u_13.length(v113.text) <= v120 then
				v_u_22 = "holding"
				v_u_23 = v114
				v112.body.MaxVisibleGraphemes = -1
				return
			end
		elseif v_u_22 == "holding" and v114 - v_u_23 >= v113.holdS then
			v_u_22 = "leaving"
			v_u_25 = true
			v_u_24 = v114
			if not v_u_7.enabled() then
				v_u_25 = false
				v_u_21 = nil
				local v121 = v_u_20
				if v121 then
					v121.holder.Visible = false
				end
				v_u_111()
			end
		end
	end
end
local function v_u_125(p123) -- name: begin
	-- upvalues: (copy) v_u_95, (ref) v_u_21, (ref) v_u_22, (ref) v_u_23, (ref) v_u_27, (ref) v_u_28, (copy) v_u_110, (copy) v_u_7, (ref) v_u_25, (ref) v_u_24, (copy) v_u_11, (ref) v_u_26, (copy) v_u_2, (copy) v_u_122
	local v124 = v_u_95()
	v_u_21 = p123
	v_u_22 = "typing"
	v_u_23 = os.clock()
	v_u_27 = -1
	v_u_28 = true
	v124.dot.BackgroundTransparency = 0
	v_u_110(v124, p123)
	v124.holder.Visible = true
	if v_u_7.enabled() then
		v_u_25 = true
		v_u_24 = v_u_23
		v_u_11.set(v124.holder, 0, 1)
	else
		v_u_25 = false
		v_u_11.clear(v124.holder)
	end
	if v_u_26 == nil then
		v_u_26 = v_u_2.Heartbeat:Connect(v_u_122)
	end
	v_u_122()
end
v_u_111 = function()
	-- upvalues: (copy) v_u_8, (copy) v_u_19, (copy) v_u_125, (ref) v_u_26
	local v126 = v_u_8.pop(v_u_19)
	if v126 then
		v_u_125(v126)
	elseif v_u_26 then
		v_u_26:Disconnect()
		v_u_26 = nil
	end
end
function v_u_16.show(p127, p128) -- name: show
	-- upvalues: (copy) v_u_17, (copy) v_u_8, (copy) v_u_19, (ref) v_u_21, (ref) v_u_111
	local v129
	if p128 == nil then
		v129 = false
	else
		v129 = p128.number == true
	end
	local v130
	if p128 and p128.holdS then
		v130 = p128.holdS
	elseif v129 then
		v130 = v_u_17.countHoldS
	else
		v130 = v_u_17.holdS
	end
	local v131 = string.gsub(string.upper(p127), "^%s*(.-)%s*$", "%1")
	if v131 ~= "" then
		local v132 = v_u_8.push(v_u_19, {
			["text"] = v131,
			["holdS"] = v130,
			["number"] = v129
		}, v_u_21)
		if v132 == "interrupt" or v132 == "queued" and v_u_21 == nil then
			v_u_111()
		end
	end
end
function v_u_16.hide() -- name: hide
	-- upvalues: (copy) v_u_8, (copy) v_u_19, (ref) v_u_21, (ref) v_u_25, (ref) v_u_26, (ref) v_u_20
	v_u_8.clear(v_u_19)
	v_u_21 = nil
	v_u_25 = false
	if v_u_26 then
		v_u_26:Disconnect()
		v_u_26 = nil
	end
	local v133 = v_u_20
	if v133 then
		v133.holder.Visible = false
	end
end
function v_u_16.setInset(p134) -- name: setInset
	-- upvalues: (ref) v_u_29, (ref) v_u_20, (copy) v_u_52
	local v135 = math.clamp(p134, 0, 0.4)
	if v135 ~= v_u_29 then
		v_u_29 = v135
		local v136 = v_u_20
		if v136 and v136.band.Parent then
			v136.band.Position = UDim2.fromScale(0, v135)
			v136.band.Size = UDim2.fromScale(1, 1 - v135)
		end
		v_u_52()
	end
end
function v_u_16.setTop(p137) -- name: setTop
	-- upvalues: (ref) v_u_35, (copy) v_u_43, (ref) v_u_20, (copy) v_u_92, (copy) v_u_52
	local v138
	if p137 == nil then
		v138 = nil
	else
		v138 = math.max(p137, 0)
	end
	if v138 ~= v_u_35 then
		v_u_35 = v138
		v_u_43()
		local v139 = v_u_20
		if v139 and v139.holder.Parent then
			v_u_92(v139)
		end
		v_u_52()
	end
end
local v_u_140 = {}
function v_u_16.hold(p_u_141, p142) -- name: hold
	-- upvalues: (copy) v_u_140, (copy) v_u_17, (copy) v_u_16
	local v143 = next(v_u_140) ~= nil
	local v144 = v_u_140[p_u_141]
	if v144 then
		v_u_140[p_u_141] = nil
		if v144 ~= coroutine.running() then
			local v145 = task.cancel
			pcall(v145, v144)
		end
	end
	if p142 then
		v_u_140[p_u_141] = task.delay(v_u_17.holdMaxS, function()
			-- upvalues: (ref) v_u_16, (copy) p_u_141
			v_u_16.hold(p_u_141, false)
		end)
	end
	local v146 = next(v_u_140) ~= nil
	if v146 ~= v143 then
		v_u_16.HoldChanged:Fire(v146)
	end
end
function v_u_16.held() -- name: held
	-- upvalues: (copy) v_u_140
	return next(v_u_140) ~= nil
end
function v_u_16.bottom() -- name: bottom
	-- upvalues: (ref) v_u_32
	return v_u_32
end
function v_u_16.width() -- name: width
	-- upvalues: (ref) v_u_33
	return v_u_33
end
function v_u_16.current() -- name: current
	-- upvalues: (ref) v_u_21
	if v_u_21 then
		return v_u_21.text
	else
		return nil
	end
end
function v_u_16.keepClear(p147) -- name: keepClear
	-- upvalues: (copy) v_u_31, (ref) v_u_30, (ref) v_u_20, (copy) v_u_92
	for _, v148 in v_u_31 do
		v148:Disconnect()
	end
	local v149 = v_u_31
	table.clear(v149)
	v_u_30 = p147
	local function v151() -- name: refit
		-- upvalues: (ref) v_u_20, (ref) v_u_92
		local v150 = v_u_20
		if v150 and v150.holder.Parent then
			v_u_92(v150)
		end
	end
	if p147 then
		local v152 = v_u_31
		local v153 = p147:GetPropertyChangedSignal("AbsoluteSize")
		table.insert(v152, v153:Connect(v151))
		local v154 = v_u_31
		local v155 = p147:GetPropertyChangedSignal("AbsolutePosition")
		table.insert(v154, v155:Connect(v151))
	end
	local v156 = v_u_20
	if v156 and v156.holder.Parent then
		v_u_92(v156)
	end
end
return v_u_16