local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Hud)
local v_u_3 = require(script.Parent.Create)
local v_u_4 = require(script.Parent.Flair)
local v_u_5 = require(script.Parent.Motion)
local v_u_6 = require(script.Parent.Ring)
local v_u_7 = require(script.Parent.Theme)
local v_u_8 = require(v1.Shared.Config.UiFx)
local v9 = {}
local v_u_10 = v_u_2.crosshair
local v_u_11 = v_u_2.marker
local v_u_12 = Color3.fromHex(v_u_11.outlineColor)
local v_u_13 = Color3.fromHex(v_u_10.outlineColor)
local v_u_14 = Color3.fromHex(v_u_10.blockedColor)
local v_u_15 = v_u_10.drawGap
local v_u_16 = v_u_10.fullPop
local v_u_17 = {
	{ 0, -1 },
	{ 0, 1 },
	{ -1, 0 },
	{ 1, 0 }
}
local function v_u_32(p18, p19) -- name: buildMark
	-- upvalues: (copy) v_u_11, (copy) v_u_3, (copy) v_u_12
	local v20 = (v_u_11.gap + v_u_11.armLength) * 2
	local v21 = v_u_3.frame({
		["Name"] = nil,
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["Visible"] = false,
		["ZIndex"] = 4,
		["Parent"] = nil,
		["Name"] = p19,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v20, v20),
		["Parent"] = p18
	})
	local v22 = Instance.new("UIScale")
	v22.Parent = v21
	local v23 = v_u_11.gap + v_u_11.armLength / 2
	local v24 = {}
	local v25 = {}
	for _, v26 in {
		45,
		135,
		225,
		315
	} do
		local v27 = math.rad(v26)
		local v28 = v_u_3.frame({
			["Name"] = "Arm",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["Rotation"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = 4,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.new(0.5, math.sin(v27) * v23, 0.5, -math.cos(v27) * v23),
			["Size"] = UDim2.fromOffset(v_u_11.armThickness, v_u_11.armLength),
			["Rotation"] = v26,
			["Parent"] = v21
		})
		table.insert(v24, v28)
		local v29 = v_u_12
		local v30 = v_u_11.outline
		local v31 = Instance.new("UIStroke")
		v31.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v31.Color = v29
		v31.Thickness = v30
		v31.Transparency = 0.25
		v31.Parent = v28
		table.insert(v25, v31)
	end
	return {
		["holder"] = v21,
		["scale"] = v22,
		["arms"] = v24,
		["strokes"] = v25
	}
end
local function v_u_40(p33, p34, p35, p36) -- name: paintMark
	-- upvalues: (copy) v_u_11, (copy) v_u_5
	local v37 = v_u_11.armThickness * p36
	for v38, v39 in p33.arms do
		v39.Size = UDim2.fromOffset(v37, v_u_11.armLength)
		v_u_5.set(v39, {
			["BackgroundColor3"] = p34,
			["BackgroundTransparency"] = p35
		})
		v_u_5.set(p33.strokes[v38], {
			["Transparency"] = math.max(p35, 0.25)
		})
	end
end
local function v_u_45(p41, p42) -- name: fadeMark
	-- upvalues: (copy) v_u_5
	for v43, v44 in p41.arms do
		v_u_5.to(v44, p42, {
			["BackgroundTransparency"] = 1
		}, Enum.EasingStyle.Quad)
		v_u_5.to(p41.strokes[v43], p42, {
			["Transparency"] = 1
		}, Enum.EasingStyle.Quad)
	end
end
local v_u_46 = v_u_11.looks
local v_u_47 = {
	["Body"] = Color3.fromHex(v_u_11.looks.Body.color),
	["Head"] = Color3.fromHex(v_u_11.looks.Head.color),
	["Kill"] = Color3.fromHex(v_u_11.looks.Kill.color)
}
function v9.new(p48) -- name: new
	-- upvalues: (copy) v_u_10, (copy) v_u_3, (copy) v_u_13, (copy) v_u_17, (copy) v_u_7, (copy) v_u_14, (copy) v_u_6, (copy) v_u_32, (copy) v_u_4, (copy) v_u_8, (copy) v_u_11, (copy) v_u_46, (copy) v_u_47, (copy) v_u_40, (copy) v_u_5, (copy) v_u_45, (copy) v_u_2, (copy) v_u_15, (copy) v_u_16
	local v_u_49 = v_u_10.arm * 2 + v_u_10.armGap * 2
	local v_u_50 = Color3.fromHex(v_u_10.color)
	local v_u_51 = v_u_3.frame({
		["Name"] = "Crosshair",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_10.meter, v_u_10.meter),
		["Parent"] = p48
	})
	local v_u_52 = v_u_3.frame({
		["Name"] = "Sight",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_49, v_u_49),
		["Parent"] = v_u_51
	})
	local v_u_53 = Instance.new("UIScale")
	v_u_53.Parent = v_u_52
	local v_u_54 = v_u_3.frame({
		["Name"] = "Dot",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_10.dot, v_u_10.dot),
		["BackgroundColor3"] = v_u_50,
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = v_u_52
	})
	local v55 = v_u_13
	local v56 = v_u_10.outline
	local v57 = Instance.new("UIStroke")
	v57.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v57.Color = v55
	v57.Thickness = v56
	v57.Transparency = 0.25
	v57.Parent = v_u_54
	local v_u_58 = {}
	for _, v59 in v_u_17 do
		local v60 = v59[1] ~= 0
		local v61 = v_u_3.frame
		local v62 = {
			["Name"] = "Arm",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["Visible"] = false,
			["ZIndex"] = 3,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5)
		}
		local v63 = (v_u_10.armGap + v_u_10.arm / 2) / v_u_49
		v62.Position = UDim2.fromScale(0.5 + v59[1] * v63, 0.5 + v59[2] * v63)
		local v64
		if v60 then
			v64 = UDim2.fromOffset(v_u_10.arm, v_u_10.armThickness)
		else
			v64 = UDim2.fromOffset(v_u_10.armThickness, v_u_10.arm)
		end
		v62.Size = v64
		v62.BackgroundColor3 = v_u_50
		v62.Parent = v_u_52
		local v65 = v61(v62)
		local v66 = v_u_13
		local v67 = v_u_10.outline
		local v68 = Instance.new("UIStroke")
		v68.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		v68.Color = v66
		v68.Thickness = v67
		v68.Transparency = 0.25
		v68.Parent = v65
		table.insert(v_u_58, v65)
	end
	local v_u_69 = v_u_3.label({
		["Name"] = "Blocked",
		["Role"] = "Label",
		["FontFace"] = nil,
		["TextSize"] = nil,
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Visible"] = false,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["FontFace"] = v_u_7.Font.Heading,
		["TextSize"] = v_u_10.blockedTextSize,
		["TextColor3"] = v_u_7.Color.Bone,
		["TextXAlignment"] = Enum.TextXAlignment.Center,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.new(0.5, 0, 0.5, v_u_10.meter / 2 + v_u_10.blockedGap),
		["Size"] = UDim2.fromOffset(v_u_10.meter * 5, v_u_10.blockedTextSize + 4),
		["Parent"] = v_u_51
	}, { v_u_3.new("UIStroke", {
			["Color"] = nil,
			["Thickness"] = 1.5,
			["Transparency"] = 0.3,
			["Color"] = v_u_7.Color.Soot
		}) })
	local v70 = nil
	local v71 = v_u_10.armGap
	local v_u_72 = v_u_3.frame({
		["Name"] = "Meter",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Visible"] = false,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_10.meter, v_u_10.meter),
		["Parent"] = v_u_51
	})
	local v_u_73 = v_u_6.new(v_u_72, {
		["thickness"] = nil,
		["label"] = false,
		["color"] = nil,
		["thickness"] = v_u_10.meterThickness,
		["color"] = Color3.fromHex(v_u_10.meterColor)
	})
	local v_u_74 = Color3.fromHex(v_u_10.meterColor)
	local v_u_75 = Color3.fromHex(v_u_10.meterFull)
	local v_u_76 = v_u_32(v_u_51, "HitMarker")
	local v_u_77 = v_u_32(v_u_51, "HitGhost")
	local v_u_78 = v70
	local v_u_79 = v_u_74
	local v_u_80 = v71
	local v_u_81 = false
	local v_u_82 = 0
	for _, v83 in { v_u_76.holder, v_u_77.holder } do
		v83.Position = UDim2.fromScale(0.5, 0.5)
	end
	local v_u_84 = v_u_4.sprites(v_u_51, 1, 4, v_u_8.marker.texture)[1]
	v_u_84.Name = "HitRing"
	v_u_84.Position = UDim2.fromScale(0.5, 0.5)
	v_u_84.Size = UDim2.fromOffset(v_u_11.ringRadius * v_u_8.marker.size, v_u_11.ringRadius * v_u_8.marker.size)
	local v_u_85 = v_u_84:FindFirstChildOfClass("UIScale")
	local v_u_86 = 0
	local v_u_87 = (-1 / 0)
	return {
		["frame"] = v_u_51,
		["setVisible"] = function(p88) -- name: setVisible
			-- upvalues: (copy) v_u_52, (ref) v_u_78, (ref) v_u_14, (copy) v_u_50, (ref) v_u_10, (copy) v_u_54, (copy) v_u_58, (copy) v_u_69
			if v_u_52.Visible ~= p88 then
				v_u_52.Visible = p88
				local v89
				if v_u_78 then
					v89 = v_u_14
				else
					v89 = v_u_50
				end
				local v90 = not v_u_78 and 0 or v_u_10.blockedAlpha
				v_u_54.BackgroundColor3 = v89
				v_u_54.BackgroundTransparency = v90
				for _, v91 in v_u_58 do
					v91.BackgroundColor3 = v89
					v91.BackgroundTransparency = v90
				end
				local v92
				if v_u_78 == nil then
					v92 = false
				else
					v92 = v_u_52.Visible
				end
				if v_u_69.Visible ~= v92 then
					v_u_69.Visible = v92
				end
			end
		end,
		["setStyle"] = function(p93) -- name: setStyle
			-- upvalues: (copy) v_u_54, (copy) v_u_58
			local v94 = p93 == "Cross"
			v_u_54.Visible = not v94
			for _, v95 in v_u_58 do
				v95.Visible = v94
			end
		end,
		["meter"] = function(p96, p97) -- name: meter
			-- upvalues: (ref) v_u_82, (copy) v_u_72, (ref) v_u_78, (ref) v_u_14, (copy) v_u_75, (copy) v_u_74, (ref) v_u_79, (copy) v_u_73
			if p96 == nil then
				v_u_82 = v_u_82 + 1
				if v_u_72.Visible then
					v_u_72.Visible = false
				end
			else
				if not v_u_72.Visible then
					v_u_82 = v_u_82 + 1
					v_u_72.Visible = true
				end
				if not p97 then
					if v_u_78 then
						p97 = v_u_14
					elseif p96 >= 1 then
						p97 = v_u_75
					else
						p97 = v_u_74
					end
				end
				if p97 ~= v_u_79 then
					v_u_79 = p97
					v_u_73.setColor(p97)
				end
				v_u_73.set(p96)
			end
		end,
		["meterDone"] = function() -- name: meterDone
			-- upvalues: (copy) v_u_72, (ref) v_u_82, (copy) v_u_73, (ref) v_u_2
			if v_u_72.Visible then
				v_u_82 = v_u_82 + 1
				local v_u_98 = v_u_82
				v_u_73.complete()
				task.delay(v_u_2.prompt.doneS, function()
					-- upvalues: (ref) v_u_82, (copy) v_u_98, (ref) v_u_72
					if v_u_82 == v_u_98 then
						v_u_72.Visible = false
					end
				end)
			end
		end,
		["setBlocked"] = function(p99) -- name: setBlocked
			-- upvalues: (ref) v_u_78, (copy) v_u_69, (ref) v_u_14, (copy) v_u_50, (ref) v_u_10, (copy) v_u_54, (copy) v_u_58, (copy) v_u_52
			if p99 ~= v_u_78 then
				v_u_78 = p99
				v_u_69.Text = p99 or ""
				local v100
				if v_u_78 then
					v100 = v_u_14
				else
					v100 = v_u_50
				end
				local v101 = not v_u_78 and 0 or v_u_10.blockedAlpha
				v_u_54.BackgroundColor3 = v100
				v_u_54.BackgroundTransparency = v101
				for _, v102 in v_u_58 do
					v102.BackgroundColor3 = v100
					v102.BackgroundTransparency = v101
				end
				local v103
				if v_u_78 == nil then
					v103 = false
				else
					v103 = v_u_52.Visible
				end
				if v_u_69.Visible ~= v103 then
					v_u_69.Visible = v103
				end
			end
		end,
		["blocked"] = function() -- name: blocked
			-- upvalues: (ref) v_u_78
			return v_u_78
		end,
		["setSpread"] = function(p104) -- name: setSpread
			-- upvalues: (ref) v_u_81, (ref) v_u_10, (ref) v_u_80, (copy) v_u_58, (ref) v_u_17, (copy) v_u_49, (ref) v_u_15, (ref) v_u_5, (copy) v_u_53, (ref) v_u_16
			if p104 == nil then
				v_u_81 = false
				local v105 = v_u_10.armGap
				if v105 ~= v_u_80 then
					v_u_80 = v105
					for v106, v107 in v_u_58 do
						local v108 = v_u_17[v106]
						local v109 = (v105 + v_u_10.arm / 2) / v_u_49
						v107.Position = UDim2.fromScale(0.5 + v108[1] * v109, 0.5 + v108[2] * v109)
					end
				end
			else
				local v110 = math.clamp(p104, 0, 1)
				local v111 = v_u_15.from + (v_u_15.to - v_u_15.from) * v110
				if v111 ~= v_u_80 then
					v_u_80 = v111
					for v112, v113 in v_u_58 do
						local v114 = v_u_17[v112]
						local v115 = (v111 + v_u_10.arm / 2) / v_u_49
						v113.Position = UDim2.fromScale(0.5 + v114[1] * v115, 0.5 + v114[2] * v115)
					end
				end
				if v110 >= 1 then
					if not v_u_81 then
						v_u_81 = true
						if v_u_5.enabled() then
							v_u_53.Scale = v_u_16.scale
							v_u_5.to(v_u_53, v_u_16.s, {
								["Scale"] = 1
							}, Enum.EasingStyle.Back)
							return
						end
					end
				else
					v_u_81 = false
				end
				return
			end
		end,
		["gap"] = function() -- name: gap
			-- upvalues: (ref) v_u_80
			return v_u_80
		end,
		["marker"] = function(p116) -- name: marker
			-- upvalues: (ref) v_u_46, (ref) v_u_86, (ref) v_u_87, (ref) v_u_11, (ref) v_u_47, (copy) v_u_76, (ref) v_u_40, (ref) v_u_5, (copy) v_u_84, (ref) v_u_4, (copy) v_u_85, (copy) v_u_77, (ref) v_u_45
			local v_u_117 = v_u_46[p116]
			if v_u_117 ~= nil then
				v_u_86 = v_u_86 + 1
				local v_u_118 = v_u_86
				local v119 = os.clock()
				local v120 = v_u_117.punch
				if v119 - v_u_87 < v_u_11.repunchWithin then
					v120 = 1 + (v120 - 1) * v_u_11.repunchShare
				end
				v_u_87 = v119
				local v121 = v_u_47[p116]
				v_u_76.holder.Visible = true
				v_u_40(v_u_76, v121, 0, v_u_117.thickness)
				v_u_5.set(v_u_76.scale, {
					["Scale"] = v_u_117.scale * v120
				})
				v_u_5.to(v_u_76.scale, v_u_117.punchTime, {
					["Scale"] = v_u_117.scale
				}, Enum.EasingStyle.Back)
				local v122 = v_u_5.enabled()
				if v_u_117.ring > 0 and v122 then
					v_u_84.Visible = true
					v_u_84.ImageColor3 = v_u_4.hot(v121, 0.25)
					v_u_84.Rotation = math.random(-180, 180)
					v_u_5.set(v_u_84, {
						["ImageTransparency"] = 1 - v_u_117.ring
					})
					v_u_5.set(v_u_85, {
						["Scale"] = v_u_117.scale
					})
					v_u_5.to(v_u_85, v_u_11.ringTime, {
						["Scale"] = v_u_117.scale * v_u_11.ringGrow
					}, Enum.EasingStyle.Quint)
					v_u_5.to(v_u_84, v_u_11.ringTime, {
						["ImageTransparency"] = 1
					}, Enum.EasingStyle.Quad)
				end
				if v_u_117.ghost > 0 and v122 then
					v_u_77.holder.Visible = true
					v_u_40(v_u_77, v121, 1 - v_u_117.ghost, v_u_117.thickness)
					v_u_5.set(v_u_77.scale, {
						["Scale"] = v_u_117.scale
					})
					v_u_5.to(v_u_77.scale, v_u_11.ghostTime, {
						["Scale"] = v_u_117.scale * v_u_11.ghostGrow
					}, Enum.EasingStyle.Quad)
					v_u_45(v_u_77, v_u_11.ghostTime)
				end
				task.delay(v_u_117.punchTime + v_u_117.hold, function()
					-- upvalues: (ref) v_u_86, (copy) v_u_118, (ref) v_u_45, (ref) v_u_76, (copy) v_u_117
					if v_u_86 == v_u_118 then
						v_u_45(v_u_76, v_u_117.fade)
					end
				end)
				task.delay(v_u_117.punchTime + v_u_117.hold + v_u_117.fade + 0.05, function()
					-- upvalues: (ref) v_u_86, (copy) v_u_118, (ref) v_u_76, (ref) v_u_77, (ref) v_u_84
					if v_u_86 == v_u_118 then
						v_u_76.holder.Visible = false
						v_u_77.holder.Visible = false
						v_u_84.Visible = false
					end
				end)
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_86, (ref) v_u_82, (copy) v_u_73, (copy) v_u_51
			v_u_86 = v_u_86 + 1
			v_u_82 = v_u_82 + 1
			v_u_73.destroy()
			v_u_51:Destroy()
		end
	}
end
return v9