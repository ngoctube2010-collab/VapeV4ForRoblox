local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Ui)
local v_u_3 = require(script.Parent.Create)
local v_u_4 = require(script.Parent.Motion)
local v_u_5 = require(script.Parent.Panel)
local v_u_6 = require(script.Parent.Theme)
local v_u_7 = require(script.Parent.ToastQueue)
local v_u_8 = {}
local v_u_9 = v_u_2.hud.toasts
local v_u_10 = v_u_6.Space.Lg
local v_u_11 = v_u_7.toasts(v_u_9.max)
local v_u_12 = {}
local v_u_13 = nil
local v_u_14 = nil
local v_u_15 = v_u_9.top
local v_u_16 = nil
local v_u_17 = v_u_9.width
local v_u_18 = nil
local v_u_19 = {
	["top"] = nil,
	["left"] = nil,
	["most"] = nil,
	["room"] = nil,
	["top"] = v_u_9.top,
	["most"] = v_u_9.width
}
local v_u_20 = nil
local function v_u_22() -- name: columnAt
	-- upvalues: (ref) v_u_16, (ref) v_u_15
	local v21 = v_u_16
	if v21 then
		return Vector2.new(0, 0), UDim2.fromOffset(v21, v_u_15)
	else
		return Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, v_u_15)
	end
end
local function v_u_24(p23) -- name: slotAt
	-- upvalues: (ref) v_u_16
	if v_u_16 then
		return Vector2.new(0, 0), UDim2.fromOffset(0, p23)
	else
		return Vector2.new(0.5, 0), UDim2.new(0.5, 0, 0, p23)
	end
end
function v_u_8.toneColor(p25) -- name: toneColor
	-- upvalues: (copy) v_u_6
	if p25 == "Friendly" then
		return v_u_6.Color.Ally
	elseif p25 == "Hostile" then
		return v_u_6.Color.Hostile
	elseif p25 == "Hazard" then
		return v_u_6.Color.HazardAmber
	else
		return v_u_6.Color.Bone
	end
end
local function v_u_31() -- name: holder
	-- upvalues: (ref) v_u_13, (copy) v_u_22, (copy) v_u_3, (copy) v_u_9
	local v26 = v_u_13
	if v26 and v26.Parent then
		return v26
	end
	local v27 = require(script.Parent.Screen).layer("Prompts")
	local v28, v29 = v_u_22()
	local v30 = v_u_3.frame({
		["Name"] = "Toasts",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = v28,
		["Position"] = v29,
		["Size"] = UDim2.fromOffset(v_u_9.width, (v_u_9.height + v_u_9.gap) * v_u_9.max),
		["Parent"] = v27.safe
	})
	v_u_13 = v30
	return v30
end
local function v_u_37(p32, p33) -- name: lineWidth
	-- upvalues: (ref) v_u_14, (copy) v_u_3, (copy) v_u_6
	local v34 = v_u_14
	if v34 == nil or v34.Parent == nil then
		local v35 = require(script.Parent.Screen)
		v34 = v_u_3.label({
			["Name"] = "ToastMeasure",
			["Size"] = nil,
			["TextWrapped"] = false,
			["Visible"] = false,
			["Parent"] = nil,
			["Size"] = UDim2.fromOffset(0, 0),
			["Parent"] = v35.layer("Prompts").gui
		})
		v_u_14 = v34
	end
	local v36 = v_u_6.Text[p33]
	v34.FontFace = v36.font
	v34.TextSize = v36.size
	v34.Text = p32
	return v34.TextBounds.X
end
local function v_u_50(p38, p39) -- name: widthFor
	-- upvalues: (copy) v_u_37, (copy) v_u_9, (ref) v_u_17, (copy) v_u_10
	local v40 = v_u_37(p38, "Label")
	local v41 = p39 == "" and 0 or v_u_37(p39, "Small")
	local v42 = math.max(v40, v41)
	local v43 = v_u_9.width
	local v44 = v_u_17
	local v45 = math.min(v43, v44)
	if v42 <= 0 then
		return v45
	end
	local v46 = v42 + v_u_10 * 2 + v_u_9.fitSlack
	local v47 = math.ceil(v46)
	local v48 = v_u_9.minWidth
	local v49 = math.min(v48, v45)
	return math.clamp(v47, v49, v45)
end
local function v_u_58() -- name: layout
	-- upvalues: (copy) v_u_11, (copy) v_u_12, (copy) v_u_7, (ref) v_u_18, (copy) v_u_24, (copy) v_u_9, (copy) v_u_4, (copy) v_u_6
	local v51 = #v_u_11.list
	for v52, v53 in v_u_11.list do
		local v54 = v_u_12[v53.id]
		if not v54 then
			continue
		end
		local v55 = v_u_7.slot(v52, v51, v_u_18)
		v54.holder.Visible = v55 ~= nil
		if not v55 then
			continue
		end
		local v56, v57 = v_u_24((v55 - 1) * (v_u_9.height + v_u_9.gap))
		v54.holder.AnchorPoint = v56
		v_u_4.to(v54.holder, v_u_6.Motion.Medium, {
			["Position"] = v57
		})
	end
end
local function v_u_66(p59, p60) -- name: fill
	-- upvalues: (copy) v_u_8, (copy) v_u_50, (copy) v_u_9
	p59.title.Text = string.upper(p60.text)
	local v61 = p60.sub
	p59.sub.Text = not v61 and "" or string.upper(v61)
	local v62 = p59.sub
	local v63
	if v61 == nil then
		v63 = false
	else
		v63 = v61 ~= ""
	end
	v62.Visible = v63
	local v64 = p59.title
	local v65
	if p59.sub.Visible then
		v65 = UDim2.new(1, 0, 0, 22)
	else
		v65 = UDim2.fromScale(1, 1)
	end
	v64.Size = v65
	p59.bar.BackgroundColor3 = v_u_8.toneColor(p60.tone)
	p59.key = p60.key
	p59.holder.Size = UDim2.fromOffset(v_u_50(p59.title.Text, p59.sub.Text), v_u_9.height)
end
local function v_u_78(p67, p68) -- name: build
	-- upvalues: (copy) v_u_31, (copy) v_u_24, (copy) v_u_9, (copy) v_u_3, (copy) v_u_5, (copy) v_u_6, (copy) v_u_8, (copy) v_u_10, (copy) v_u_66, (copy) v_u_4, (copy) v_u_2
	local v69 = v_u_31()
	local v70, v71 = v_u_24((p68 - 1) * (v_u_9.height + v_u_9.gap))
	local v72 = v_u_3.frame({
		["Name"] = "Toast",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = v70,
		["Size"] = UDim2.fromOffset(v_u_9.width, v_u_9.height),
		["Position"] = v71,
		["Parent"] = v69
	})
	local v73 = v_u_3.canvas({
		["Name"] = "Group",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v72
	})
	local v74 = Instance.new("UIScale")
	v74.Parent = v73
	v_u_5.new({
		["Name"] = "Panel",
		["Size"] = nil,
		["Cut"] = "None",
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v73
	})
	local v75 = v_u_3.frame({
		["Name"] = "Tone",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["Size"] = UDim2.new(0, v_u_6.Size.Bar + 2, 1, 0),
		["BackgroundColor3"] = v_u_8.toneColor(p67.tone),
		["Parent"] = v73
	})
	local v76 = v_u_3.frame({
		["Name"] = "Text",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 2,
		["Padding"] = nil,
		["List"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_10, 0),
		["Size"] = UDim2.new(1, -v_u_10 * 2, 1, 0),
		["Padding"] = {
			["Y"] = 6
		},
		["List"] = {
			["Dir"] = "Vertical",
			["VAlign"] = "Center",
			["Gap"] = 2
		},
		["Parent"] = v73
	})
	local v77 = {
		["holder"] = nil,
		["group"] = nil,
		["title"] = nil,
		["sub"] = nil,
		["bar"] = nil,
		["scale"] = nil,
		["key"] = nil,
		["timer"] = nil,
		["holder"] = v72,
		["group"] = v73,
		["title"] = v_u_3.label({
			["Name"] = "Title",
			["Role"] = "Label",
			["Size"] = nil,
			["TextXAlignment"] = nil,
			["TextTruncate"] = nil,
			["LayoutOrder"] = 1,
			["ZIndex"] = 2,
			["Parent"] = nil,
			["Size"] = UDim2.new(1, 0, 0, 22),
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextTruncate"] = Enum.TextTruncate.AtEnd,
			["Parent"] = v76
		}),
		["sub"] = v_u_3.label({
			["Name"] = "Sub",
			["Role"] = "Small",
			["Size"] = nil,
			["TextXAlignment"] = nil,
			["TextTruncate"] = nil,
			["LayoutOrder"] = 2,
			["ZIndex"] = 2,
			["Parent"] = nil,
			["Size"] = UDim2.new(1, 0, 0, 16),
			["TextXAlignment"] = Enum.TextXAlignment.Left,
			["TextTruncate"] = Enum.TextTruncate.AtEnd,
			["Parent"] = v76
		}),
		["bar"] = v75,
		["scale"] = v74,
		["key"] = p67.key
	}
	v_u_66(v77, p67)
	v_u_4.slideIn(v73, UDim2.fromScale(0, 0), Vector2.new(0, -v_u_2.motion.slide.distance), v73)
	return v77
end
local function v_u_83(p79) -- name: dismiss
	-- upvalues: (copy) v_u_12, (copy) v_u_4, (copy) v_u_6, (copy) v_u_2
	local v_u_80 = v_u_12[p79]
	if v_u_80 ~= nil then
		v_u_12[p79] = nil
		local v81 = v_u_80.timer
		v_u_80.timer = nil
		if v81 and v81 ~= coroutine.running() then
			local v82 = task.cancel
			pcall(v82, v81)
		end
		v_u_4.to(v_u_80.group, v_u_6.Motion.Slide, {
			["Position"] = UDim2.fromOffset(0, -v_u_2.motion.slide.distance)
		})
		v_u_4.fadeOut(v_u_80.group, v_u_6.Motion.Slide, function()
			-- upvalues: (copy) v_u_80
			v_u_80.holder:Destroy()
		end)
	end
end
local function v_u_90(p84, p85) -- name: schedule
	-- upvalues: (copy) v_u_12, (copy) v_u_7, (copy) v_u_11, (copy) v_u_83, (copy) v_u_58
	local v_u_86 = v_u_12[p84]
	if v_u_86 ~= nil then
		local v87 = v_u_86.timer
		if v87 and coroutine.status(v87) == "suspended" then
			local v88 = task.cancel
			pcall(v88, v87)
		end
		v_u_86.timer = task.delay(p85, function()
			-- upvalues: (copy) v_u_86, (ref) v_u_7, (ref) v_u_11, (ref) v_u_83, (ref) v_u_58
			v_u_86.timer = nil
			for _, v89 in v_u_7.expire(v_u_11, os.clock()) do
				v_u_83(v89)
			end
			v_u_58()
		end)
	end
end
local v_u_91 = false
local v_u_92 = {}
local v_u_93 = setmetatable({}, {
	["__mode"] = "k"
})
function v_u_8.show(p94) -- name: show
	-- upvalues: (ref) v_u_91, (ref) v_u_92, (copy) v_u_9, (copy) v_u_7, (copy) v_u_11, (copy) v_u_83, (copy) v_u_12, (copy) v_u_66, (copy) v_u_4, (copy) v_u_2, (copy) v_u_78, (ref) v_u_18, (copy) v_u_90, (copy) v_u_58, (copy) v_u_93
	if type(p94) == "table" then
		local v95 = p94.text
		if type(v95) == "string" then
			if v_u_91 then
				for v96, v97 in v_u_92 do
					if p94.key == nil or v97.key ~= p94.key then
						continue
					end
					table.remove(v_u_92, v96)
				end
				local v98 = v_u_92
				table.insert(v98, p94)
			else
				local v99 = p94.seconds or v_u_9.holdS
				local v100 = v_u_7.add(v_u_11, p94.key, os.clock(), v99)
				for _, v101 in v100.evicted do
					v_u_83(v101)
				end
				local v102 = v100.replaced
				local v103
				if v102 then
					v103 = v_u_12[v102]
				else
					v103 = nil
				end
				if v103 and v102 then
					v_u_12[v102] = nil
					v_u_12[v100.id] = v103
					v_u_66(v103, p94)
					v_u_4.pop(v103.scale, v_u_2.motion.pop.swell)
				else
					local v104 = #v_u_11.list
					v_u_12[v100.id] = v_u_78(p94, v_u_7.slot(v104, v104, v_u_18) or v104)
				end
				local v105 = v_u_12[v100.id]
				if v105 then
					v105.spec = p94
				end
				v_u_90(v100.id, v99)
				v_u_58()
				local v_u_106 = p94.onShown
				if v_u_106 and not v_u_93[p94] then
					v_u_93[p94] = true
					local v107, v108 = pcall(function()
						-- upvalues: (copy) v_u_106
						v_u_106()
						return nil
					end)
					if not v107 then
						warn((("[Toast] a toast\'s onShown failed: %*"):format(v108)))
					end
				end
			end
		end
	end
end
function v_u_8.hold(p109, p110) -- name: hold
	-- upvalues: (copy) v_u_11, (copy) v_u_12, (copy) v_u_7, (copy) v_u_83, (ref) v_u_92, (copy) v_u_58, (ref) v_u_91, (copy) v_u_8
	if p109 and p110 then
		local v111 = {}
		for _, v112 in table.clone(v_u_11.list) do
			local v113 = v_u_12[v112.id]
			if v113 and v113.spec then
				local v114 = v113.spec
				table.insert(v111, v114)
			end
			v_u_7.remove(v_u_11, v112.id)
			v_u_83(v112.id)
		end
		if #v111 > 0 then
			for _, v115 in v_u_92 do
				table.insert(v111, v115)
			end
			v_u_92 = v111
			v_u_58()
		end
	end
	if v_u_91 ~= p109 then
		v_u_91 = p109
		if not p109 then
			local v116 = v_u_92
			v_u_92 = {}
			for _, v117 in v116 do
				v_u_8.show(v117)
			end
		end
	end
end
function v_u_8.clear(p118) -- name: clear
	-- upvalues: (ref) v_u_92, (copy) v_u_11, (copy) v_u_7, (copy) v_u_83, (copy) v_u_58
	for v119 = #v_u_92, 1, -1 do
		if v_u_92[v119].key ~= p118 then
			continue
		end
		table.remove(v_u_92, v119)
	end
	for _, v120 in table.clone(v_u_11.list) do
		if v120.key ~= p118 then
			continue
		end
		v_u_7.remove(v_u_11, v120.id)
		v_u_83(v120.id)
	end
	v_u_58()
end
function v_u_8.clearAll() -- name: clearAll
	-- upvalues: (ref) v_u_92, (copy) v_u_11, (copy) v_u_7, (copy) v_u_83
	v_u_92 = {}
	for _, v121 in table.clone(v_u_11.list) do
		v_u_7.remove(v_u_11, v121.id)
		v_u_83(v121.id)
	end
end
local function v_u_134(p122) -- name: overPlace
	-- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_19, (copy) v_u_9
	local v123 = require(script.Parent.Scale)
	local v124 = v123.canvas()
	local v125 = v123.insets()
	local v126 = v123.topbar()
	local v127 = v_u_6.Space.Edge
	local v128 = v125.left + v127
	local v129 = v125.top + v127
	local v130 = v_u_7.over
	local v131 = {
		["panelTop"] = p122,
		["own"] = v_u_19.top,
		["height"] = v_u_9.height,
		["gap"] = v_u_9.gap,
		["max"] = v_u_9.max,
		["ceiling"] = v_u_9.top - v129,
		["barBottom"] = v126.height - v129,
		["centre"] = (v124.X - v125.left - v125.right - 2 * v127) / 2
	}
	local v132
	if v126.height > 0 then
		v132 = v126.left - v128
	else
		v132 = nil
	end
	v131.bandLeft = v132
	local v133
	if v126.height > 0 then
		v133 = v126.right - v128
	else
		v133 = nil
	end
	v131.bandRight = v133
	v131.width = v_u_9.width
	return v130(v131)
end
local function v_u_150(p135) -- name: refit
	-- upvalues: (copy) v_u_19, (ref) v_u_20, (copy) v_u_134, (ref) v_u_15, (ref) v_u_16, (ref) v_u_17, (ref) v_u_18, (ref) v_u_13, (copy) v_u_22, (copy) v_u_4, (copy) v_u_6, (copy) v_u_12, (copy) v_u_50, (copy) v_u_9, (copy) v_u_58
	local v136 = v_u_19.top
	local v137 = v_u_19.left
	local v138 = v_u_19.most
	local v139 = v_u_19.room
	local v140 = v_u_20
	local v141
	if v140 then
		local v142
		v136, v142, v141 = v_u_134(v140)
		local v143 = v_u_19.room or v142
		v139 = math.min(v143, v142)
		if v141 then
			v137 = nil
		else
			v141 = v138
		end
	else
		v141 = v138
	end
	local v144 = v136 ~= v_u_15
	local v145 = v137 ~= v_u_16 and true or v141 ~= v_u_17
	if v144 or (v145 or v139 ~= v_u_18) then
		v_u_15 = v136
		v_u_16 = v137
		v_u_17 = v141
		v_u_18 = v139
		local v146 = v_u_13
		if v146 and (v146.Parent and (v144 or v145)) then
			local v147, v148 = v_u_22()
			if p135 and not v145 then
				v_u_4.to(v146, v_u_6.Motion.Medium, {
					["Position"] = v148
				})
			else
				v_u_4.cancel(v146)
				v146.AnchorPoint = v147
				v146.Position = v148
			end
		end
		if v145 then
			for _, v149 in v_u_12 do
				v149.holder.Size = UDim2.fromOffset(v_u_50(v149.title.Text, v149.sub.Text), v_u_9.height)
			end
		end
		v_u_58()
	end
end
function v_u_8.setTop(p151) -- name: setTop
	-- upvalues: (copy) v_u_19, (copy) v_u_9, (copy) v_u_150
	v_u_19.top = p151 or v_u_9.top
	v_u_150(true)
end
function v_u_8.setColumn(p152, p153) -- name: setColumn
	-- upvalues: (copy) v_u_19, (copy) v_u_9, (copy) v_u_150
	local v154 = v_u_19
	local v155
	if p152 then
		v155 = math.max(p152, 0)
	else
		v155 = nil
	end
	v154.left = v155
	local v156 = v_u_19
	local v157
	if p152 and p153 then
		v157 = math.max(p153, 0)
	else
		v157 = v_u_9.width
	end
	v156.most = v157
	v_u_150()
end
function v_u_8.setRoom(p158) -- name: setRoom
	-- upvalues: (copy) v_u_19, (copy) v_u_150
	local v159 = v_u_19
	local v160
	if p158 then
		local v161 = math.floor(p158)
		v160 = math.max(1, v161)
	else
		v160 = nil
	end
	v159.room = v160
	v_u_150()
end
function v_u_8.setOver(p162) -- name: setOver
	-- upvalues: (ref) v_u_20, (copy) v_u_150
	v_u_20 = p162
	v_u_150()
end
function v_u_8.devColumn() -- name: devColumn
	-- upvalues: (ref) v_u_15, (ref) v_u_16, (ref) v_u_17, (ref) v_u_18, (ref) v_u_20
	return {
		["top"] = v_u_15,
		["left"] = v_u_16,
		["most"] = v_u_17,
		["room"] = v_u_18,
		["over"] = v_u_20
	}
end
function v_u_8.count() -- name: count
	-- upvalues: (copy) v_u_11
	return #v_u_11.list
end
return v_u_8