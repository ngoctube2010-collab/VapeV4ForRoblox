local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Hud)
local v_u_3 = require(script.Parent.Create)
local v_u_4 = require(script.Parent.FaceViews)
local v_u_5 = require(script.Parent.Motion)
local v_u_6 = require(script.Parent.Theme)
local v_u_7 = {}
local v_u_8 = v2.compass
local v_u_9 = v_u_8.marked
local v_u_10 = setmetatable({}, {
	["__mode"] = "k"
})
local v_u_11 = v_u_8.pointer
local v_u_12 = v_u_8.mark
local v_u_13 = v2.portrait
local v_u_14 = {
	["idle"] = Color3.fromHex(v_u_8.tones.idle),
	["live"] = Color3.fromHex(v_u_8.tones.live),
	["alert"] = Color3.fromHex(v_u_8.tones.alert)
}
local v_u_15 = Color3.fromHex(v_u_13.back)
local v_u_16 = Color3.fromHex(v_u_13.ink)
local v_u_17 = Color3.fromHex(v_u_13.bot)
local v_u_18 = Color3.fromHex(v_u_13.plain)
local v_u_19 = Color3.fromHex(v_u_13.redaction)
local function v_u_30(p20, p21, p22) -- name: layer
	-- upvalues: (copy) v_u_13, (copy) v_u_3, (copy) v_u_16, (copy) v_u_17, (copy) v_u_19
	local v23 = p22 / v_u_13.size
	local v24 = v_u_3.canvas({
		["Name"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["GroupTransparency"] = 1,
		["Visible"] = false,
		["Corner"] = nil,
		["Parent"] = nil,
		["Name"] = p21,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_16,
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = p20
	})
	local v25 = v_u_3.image({
		["Name"] = "Headshot",
		["Size"] = nil,
		["ScaleType"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["ScaleType"] = Enum.ScaleType.Crop,
		["Parent"] = v24
	})
	local v26 = v_u_13.head * v23
	local v27 = v_u_3.frame({
		["Name"] = "Head",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["Corner"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, v_u_13.headAt),
		["Size"] = UDim2.fromOffset(v26, v26),
		["BackgroundColor3"] = v_u_17,
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = v24
	})
	local v28 = v_u_13.shoulders[1] * v23
	local v29 = v_u_13.shoulders[2] * v23
	return {
		["group"] = v24,
		["image"] = v25,
		["head"] = v27,
		["shoulders"] = v_u_3.frame({
			["Name"] = "Shoulders",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["Corner"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0),
			["Position"] = UDim2.new(0.5, 0, v_u_13.headAt, v26 / 2 + v_u_13.shouldersGap * v23),
			["Size"] = UDim2.fromOffset(v28, v29),
			["BackgroundColor3"] = v_u_17,
			["Corner"] = UDim.new(0, v29 / 2),
			["Parent"] = v24
		}),
		["bar"] = v_u_3.frame({
			["Name"] = "Redaction",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["ZIndex"] = 2,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, v_u_13.barAt),
			["Size"] = UDim2.fromOffset(v_u_13.bar[1] * v23, v_u_13.bar[2] * v23),
			["BackgroundColor3"] = v_u_19,
			["Parent"] = v24
		})
	}
end
local function v_u_40(p31, p32, p33) -- name: paint
	-- upvalues: (copy) v_u_16, (copy) v_u_15, (copy) v_u_4, (copy) v_u_17, (copy) v_u_18
	local v34 = p32 ~= "player"
	local v35 = p31.group
	local v36
	if v34 then
		v36 = v_u_16
	else
		v36 = v_u_15
	end
	v35.BackgroundColor3 = v36
	p31.image.Visible = not v34
	local v37 = v_u_4.paint
	local v38 = p31.image
	if v34 then
		p33 = nil
	end
	v37(v38, p33)
	local v39
	if p32 == "bot" then
		v39 = v_u_17
	else
		v39 = v_u_18
	end
	p31.head.Visible = v34
	p31.shoulders.Visible = v34
	p31.head.BackgroundColor3 = v39
	p31.shoulders.BackgroundColor3 = v39
	p31.bar.Visible = p32 == "bot"
end
function v_u_7.portrait(p41, p42) -- name: portrait
	-- upvalues: (copy) v_u_3, (copy) v_u_14, (copy) v_u_13, (copy) v_u_30, (copy) v_u_5, (copy) v_u_40, (copy) v_u_6
	local v_u_43 = v_u_3.frame({
		["Name"] = "Portrait",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Corner"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(p42, p42),
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = p41
	})
	local v44 = v_u_14.live
	local v45 = v_u_13.stroke * p42 / v_u_13.size
	local v_u_46 = Instance.new("UIStroke")
	v_u_46.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_u_46.LineJoinMode = Enum.LineJoinMode.Round
	v_u_46.Color = v44
	v_u_46.Thickness = v45
	v_u_46.Transparency = 0
	v_u_46.Parent = v_u_43
	local v_u_47 = Instance.new("UIScale")
	v_u_47.Parent = v_u_43
	local v_u_48 = v_u_30(v_u_43, "A", p42)
	local v_u_49 = v_u_30(v_u_43, "B", p42)
	local v_u_50 = nil
	local v_u_51 = nil
	local v_u_52 = 0
	return {
		["frame"] = v_u_43,
		["set"] = function(p53, p54, p55) -- name: set
			-- upvalues: (ref) v_u_50, (ref) v_u_51, (ref) v_u_52, (ref) v_u_5, (ref) v_u_48, (ref) v_u_13, (ref) v_u_49, (copy) v_u_43, (ref) v_u_40, (copy) v_u_47
			if p53 ~= "player" then
				p54 = nil
			end
			if p53 == v_u_50 and p54 == v_u_51 then
				return
			else
				v_u_50 = p53
				v_u_51 = p54
				v_u_52 = v_u_52 + 1
				local v_u_56 = v_u_52
				if p53 == nil then
					v_u_5.to(v_u_48.group, v_u_13.fadeS, {
						["GroupTransparency"] = 1
					}, Enum.EasingStyle.Quad)
					v_u_5.set(v_u_49.group, {
						["GroupTransparency"] = 1
					})
					task.delay(v_u_13.fadeS, function()
						-- upvalues: (ref) v_u_52, (copy) v_u_56, (ref) v_u_43
						if v_u_52 == v_u_56 then
							v_u_43.Visible = false
						end
					end)
				else
					v_u_40(v_u_49, p53, p54)
					v_u_49.group.Visible = true
					v_u_49.group.ZIndex = 2
					v_u_48.group.ZIndex = 1
					v_u_5.set(v_u_49.group, {
						["GroupTransparency"] = 1
					})
					v_u_5.to(v_u_49.group, v_u_13.fadeS, {
						["GroupTransparency"] = 0
					}, Enum.EasingStyle.Quad)
					v_u_5.to(v_u_48.group, v_u_13.fadeS, {
						["GroupTransparency"] = 1
					}, Enum.EasingStyle.Quad)
					local v57 = v_u_48
					v_u_48 = v_u_49
					v_u_49 = v57
					local v_u_58 = v_u_49.group
					task.delay(v_u_13.fadeS, function()
						-- upvalues: (ref) v_u_52, (copy) v_u_56, (copy) v_u_58
						if v_u_52 == v_u_56 then
							v_u_58.Visible = false
						end
					end)
					local v59 = not v_u_43.Visible
					v_u_43.Visible = true
					if (v59 or not p55) and v_u_5.enabled() then
						v_u_5.pop(v_u_47, v_u_13.pop)
					end
				end
			end
		end,
		["setColor"] = function(p60) -- name: setColor
			-- upvalues: (ref) v_u_5, (copy) v_u_46, (ref) v_u_6
			v_u_5.to(v_u_46, v_u_6.Motion.Medium, {
				["Color"] = p60
			})
		end,
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_50, (ref) v_u_51
			return v_u_50, v_u_51
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_52, (copy) v_u_43
			v_u_52 = v_u_52 + 1
			v_u_43:Destroy()
		end
	}
end
function v_u_7.new(p61) -- name: new
	-- upvalues: (copy) v_u_8, (copy) v_u_3, (copy) v_u_14, (copy) v_u_11, (copy) v_u_12, (copy) v_u_7, (copy) v_u_6, (copy) v_u_9, (copy) v_u_5, (copy) v_u_10
	local v62 = v_u_8.size
	local v63 = v62 / 2
	local v_u_64 = v_u_3.frame({
		["Name"] = "Compass",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.fromOffset(v62, v62),
		["Parent"] = p61
	})
	local v65 = v_u_3.frame({
		["Name"] = "Face",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromScale(0.5, 0),
		["Size"] = UDim2.fromOffset(v62, v62),
		["BackgroundColor3"] = Color3.fromHex(v_u_8.faceColor),
		["BackgroundTransparency"] = v_u_8.faceAlpha,
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = v_u_64
	})
	local v_u_66 = Instance.new("UIScale")
	v_u_66.Parent = v65
	local v67 = v_u_14.live
	local v68 = v_u_8.rim
	local v_u_69 = Instance.new("UIStroke")
	v_u_69.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_u_69.LineJoinMode = Enum.LineJoinMode.Round
	v_u_69.Color = v67
	v_u_69.Thickness = v68
	v_u_69.Transparency = 0.1
	v_u_69.Parent = v65
	local v_u_70 = v_u_3.frame({
		["Name"] = "Ahead",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromOffset(v63, 1),
		["Size"] = UDim2.fromOffset(v_u_8.tickWidth, v_u_8.tickLength),
		["BackgroundColor3"] = v_u_14.live,
		["BackgroundTransparency"] = v_u_8.tickAlpha,
		["Parent"] = v65
	})
	local v_u_71 = v_u_3.frame({
		["Name"] = "Pointer",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v62, v62),
		["Parent"] = v65
	})
	local v_u_72 = v_u_3.frame({
		["Name"] = "Stem",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0),
		["Position"] = UDim2.fromOffset(v63, v63 - v_u_11.stemTo),
		["Size"] = UDim2.fromOffset(v_u_11.stemWidth, v_u_11.stemTo - v_u_11.stemFrom),
		["BackgroundColor3"] = v_u_14.live,
		["Parent"] = v_u_71
	})
	local v73 = v_u_11.diamond / 1.4142135623730951
	local v_u_74 = v_u_3.frame({
		["Name"] = "Diamond",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Rotation"] = 45,
		["BackgroundColor3"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v63, v63 - v_u_11.diamondAt),
		["Size"] = UDim2.fromOffset(v73, v73),
		["BackgroundColor3"] = v_u_14.live,
		["Parent"] = v_u_71
	})
	local v_u_75 = v_u_3.frame({
		["Name"] = "Mark",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 2,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v62, v62),
		["Parent"] = v65
	})
	local v76 = v_u_3.frame({
		["Name"] = "Crate",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v63, v63 - v_u_12.at),
		["Size"] = UDim2.fromOffset(v_u_12.size, v_u_12.size),
		["BackgroundColor3"] = Color3.fromHex(v_u_12.color),
		["Parent"] = v_u_75
	})
	local v77 = Color3.fromHex(v_u_12.edgeColor)
	local v78 = v_u_12.edge
	local v79 = Instance.new("UIStroke")
	v79.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v79.LineJoinMode = Enum.LineJoinMode.Round
	v79.Color = v77
	v79.Thickness = v78
	v79.Transparency = 0.2
	v79.Parent = v76
	local v_u_80 = nil
	local v_u_81 = v_u_7.portrait(v65, v_u_8.face)
	local v_u_82 = v_u_3.frame({
		["Name"] = "Pulse",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Corner"] = nil,
		["Visible"] = false,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v62, v62),
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = v65
	})
	local v83 = v_u_6.Color.ConstructWhite
	local v_u_84 = Instance.new("UIStroke")
	v_u_84.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_u_84.LineJoinMode = Enum.LineJoinMode.Round
	v_u_84.Color = v83
	v_u_84.Thickness = 2
	v_u_84.Transparency = 1
	v_u_84.Parent = v_u_82
	local v_u_85 = Instance.new("UIScale")
	v_u_85.Parent = v_u_82
	local v86 = Color3.fromHex(v_u_9.color)
	local v_u_87 = v_u_3.frame({
		["Name"] = "Marked",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Corner"] = nil,
		["Visible"] = false,
		["ZIndex"] = 4,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v62 + v_u_9.pad * 2, v62 + v_u_9.pad * 2),
		["Corner"] = UDim.new(0.5, 0),
		["Parent"] = v65
	})
	local v88 = v_u_9.ring
	local v89 = Instance.new("UIStroke")
	v89.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v89.LineJoinMode = Enum.LineJoinMode.Round
	v89.Color = v86
	v89.Thickness = v88
	v89.Transparency = 0
	v89.Parent = v_u_87
	local v_u_90 = Instance.new("UIScale")
	v_u_90.Parent = v_u_87
	local v_u_91 = v_u_3.label({
		["Name"] = "MarkedWord",
		["Role"] = "Label",
		["FontFace"] = nil,
		["Text"] = nil,
		["TextSize"] = nil,
		["TextColor3"] = nil,
		["TextXAlignment"] = nil,
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["Visible"] = false,
		["ZIndex"] = 4,
		["Parent"] = nil,
		["FontFace"] = v_u_6.Font.Heading,
		["Text"] = v_u_9.word,
		["TextSize"] = v_u_9.size,
		["TextColor3"] = v86,
		["TextXAlignment"] = Enum.TextXAlignment.Left,
		["AnchorPoint"] = Vector2.new(0, 0.5),
		["Position"] = UDim2.new(1, v_u_9.pad + v_u_9.gap + 2, 0.5, 0),
		["Size"] = UDim2.fromOffset(v_u_9.size * 5, v_u_9.size + 4),
		["Parent"] = v65
	})
	v_u_3.new("UIStroke", {
		["Color"] = nil,
		["Thickness"] = 1.5,
		["Transparency"] = 0.2,
		["Parent"] = nil,
		["Color"] = v_u_6.Color.Soot,
		["Parent"] = v_u_91
	})
	local v_u_92 = false
	local v_u_93 = 0
	local v_u_94 = 1
	local v_u_95 = "live"
	local v_u_96 = 0
	local function v99(p97) -- name: setTone
		-- upvalues: (ref) v_u_95, (ref) v_u_14, (ref) v_u_5, (copy) v_u_69, (ref) v_u_6, (copy) v_u_72, (copy) v_u_74, (copy) v_u_70, (copy) v_u_81
		if p97 ~= v_u_95 then
			v_u_95 = p97
			local v98 = v_u_14[p97]
			v_u_5.to(v_u_69, v_u_6.Motion.Medium, {
				["Color"] = v98
			})
			v_u_5.to(v_u_72, v_u_6.Motion.Medium, {
				["BackgroundColor3"] = v98
			})
			v_u_5.to(v_u_74, v_u_6.Motion.Medium, {
				["BackgroundColor3"] = v98
			})
			v_u_5.to(v_u_70, v_u_6.Motion.Medium, {
				["BackgroundColor3"] = v98
			})
			v_u_81.setColor(v98)
		end
	end
	local function v101() -- name: pulse
		-- upvalues: (ref) v_u_5, (ref) v_u_96, (copy) v_u_82, (copy) v_u_85, (copy) v_u_84, (ref) v_u_8
		if v_u_5.enabled() then
			v_u_96 = v_u_96 + 1
			local v_u_100 = v_u_96
			v_u_82.Visible = true
			v_u_5.set(v_u_85, {
				["Scale"] = 1
			})
			v_u_5.set(v_u_84, {
				["Transparency"] = 0.15
			})
			v_u_5.to(v_u_85, v_u_8.pulseS, {
				["Scale"] = v_u_8.pulseGrow
			}, Enum.EasingStyle.Quad)
			v_u_5.to(v_u_84, v_u_8.pulseS, {
				["Transparency"] = 1
			}, Enum.EasingStyle.Quad)
			task.delay(v_u_8.pulseS, function()
				-- upvalues: (ref) v_u_96, (copy) v_u_100, (ref) v_u_82
				if v_u_96 == v_u_100 then
					v_u_82.Visible = false
				end
			end)
		end
	end
	local function v103(p102) -- name: setMarked
		-- upvalues: (ref) v_u_92, (copy) v_u_87, (copy) v_u_91, (ref) v_u_5, (copy) v_u_90, (ref) v_u_9, (ref) v_u_6
		if p102 ~= v_u_92 then
			v_u_92 = p102
			v_u_87.Visible = p102
			v_u_91.Visible = p102
			if p102 and v_u_5.enabled() then
				v_u_5.set(v_u_90, {
					["Scale"] = v_u_9.pop
				})
				v_u_5.to(v_u_90, v_u_6.Motion.Medium, {
					["Scale"] = 1
				}, Enum.EasingStyle.Back)
			end
		end
	end
	local v110 = {
		["frame"] = v_u_64,
		["set"] = function(p104) -- name: set
			-- upvalues: (ref) v_u_93, (copy) v_u_71
			if p104 == nil then
				if v_u_93 ~= nil then
					v_u_93 = nil
					v_u_71.Visible = false
					return
				end
			else
				if v_u_93 == nil then
					v_u_71.Visible = true
					v_u_93 = p104
					v_u_71.Rotation = p104
					return
				end
				local v105 = p104 - v_u_93
				if math.abs(v105) > 0.05 then
					v_u_93 = p104
					v_u_71.Rotation = p104
				end
			end
		end,
		["setMark"] = function(p106) -- name: setMark
			-- upvalues: (ref) v_u_80, (copy) v_u_75
			if p106 == nil then
				if v_u_80 ~= nil then
					v_u_80 = nil
					v_u_75.Visible = false
				end
				return
			end
			if v_u_80 == nil then
				v_u_80 = p106
				v_u_75.Rotation = p106
				v_u_75.Visible = true
				return
			else
				local v107 = p106 - v_u_80
				if math.abs(v107) > 0.05 then
					v_u_80 = p106
					v_u_75.Rotation = p106
					v_u_75.Visible = true
				else
					v_u_75.Visible = true
				end
			end
		end,
		["mark"] = function() -- name: mark
			-- upvalues: (ref) v_u_80
			return v_u_80
		end,
		["setFace"] = v_u_81.set,
		["face"] = v_u_81.shown,
		["setTone"] = v99,
		["pulse"] = v101,
		["setScale"] = function(p108) -- name: setScale
			-- upvalues: (ref) v_u_94, (copy) v_u_66
			local v109 = p108 - v_u_94
			if math.abs(v109) > 0.001 then
				v_u_94 = p108
				v_u_66.Scale = p108
			end
		end,
		["setMarked"] = v103,
		["marked"] = function() -- name: marked
			-- upvalues: (ref) v_u_92
			return v_u_92
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_96, (ref) v_u_10, (copy) v_u_64, (copy) v_u_81
			v_u_96 = v_u_96 + 1
			v_u_10[v_u_64] = nil
			v_u_81.destroy()
			v_u_64:Destroy()
		end
	}
	v_u_10[v_u_64] = v110
	return v110
end
function v_u_7.within(p111) -- name: within
	-- upvalues: (copy) v_u_10
	local v112 = {}
	for v113, v114 in v_u_10 do
		if v113.Parent == nil or not v113:IsDescendantOf(p111) then
			continue
		end
		table.insert(v112, v114)
	end
	return v112
end
return v_u_7