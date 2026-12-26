local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("UserInputService")
local v_u_3 = require(v1.Shared.Config.Cards)
local v_u_4 = require(v1.Shared.Config.Halftone)
local v_u_5 = require(v1.Shared.Logic.ChestOdds)
local v_u_6 = require(v1.Shared.Logic.ChestStage)
local v_u_7 = require(v1.Shared.Util.Trove)
local v_u_8 = require(v1.Client.UI.Construct.AddressBar)
local v_u_9 = require(v1.Client.UI.Create)
local v_u_10 = require(v1.Client.UI.Halftone)
local v_u_11 = require(v1.Client.UI.Scale)
local v_u_12 = require(v1.Client.UI.Screen)
local v_u_13 = require(v1.Client.Roles.Limited)
local v_u_14 = require(v1.Client.Roles.Text)
local v_u_15 = require(v1.Client.UI.Theme)
local v_u_16 = {}
local v17 = v_u_3.ui.chest.odds
local v_u_18 = v17.key
local v_u_19 = v17.sheet
local v_u_20 = nil
local v_u_21 = nil
local v_u_22 = nil
local v_u_23 = nil
function v_u_16.key(p24, p_u_25) -- name: key
	-- upvalues: (copy) v_u_18, (copy) v_u_9, (copy) v_u_15, (copy) v_u_14, (copy) v_u_3
	local v26 = v_u_18.h
	local v27 = v_u_18.target
	local v28 = math.max(v26, v27)
	local v_u_29 = v_u_9.button({
		["Name"] = "OddsKey",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v_u_18.w, v28),
		["ZIndex"] = p_u_25.z,
		["Parent"] = p24
	})
	local v30 = v_u_9.frame
	local v31 = {
		["Name"] = "Pill",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_18.w, v_u_18.h),
		["BackgroundColor3"] = v_u_15.Color.Soot,
		["BackgroundTransparency"] = v_u_18.alpha,
		["Corner"] = UDim.new(0.5, 0),
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = nil,
			["Transparency"] = 0.5,
			["Color"] = v_u_15.Color.BoneDim,
			["Thickness"] = v_u_18.stroke
		},
		["ZIndex"] = p_u_25.z,
		["Parent"] = v_u_29
	}
	local v32 = v30(v31)
	v_u_14.label({
		["Name"] = "Label",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Font"] = "Body",
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["YAlign"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v32,
		["Text"] = v_u_3.ui.chest.words.oddsKey,
		["Size"] = v_u_18.text,
		["Color"] = v_u_15.Color.BoneDim,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromOffset(v_u_18.w, v_u_18.h),
		["YAlign"] = Enum.TextYAlignment.Center,
		["ZIndex"] = p_u_25.z
	})
	local v_u_33 = v_u_29.Activated:Connect(function()
		-- upvalues: (copy) p_u_25
		p_u_25.run()
	end)
	return {
		["button"] = v_u_29,
		["pill"] = v32,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_33, (copy) v_u_29
			v_u_33:Disconnect()
			v_u_29:Destroy()
		end
	}
end
function v_u_16.showing() -- name: showing
	-- upvalues: (ref) v_u_20
	return v_u_20 ~= nil
end
function v_u_16.took(p34) -- name: took
	-- upvalues: (ref) v_u_23
	local v35
	if v_u_23 == nil then
		v35 = false
	else
		v35 = v_u_23 == p34
	end
	return v35
end
function v_u_16.close() -- name: close
	-- upvalues: (ref) v_u_20, (ref) v_u_21, (ref) v_u_22
	local v36 = v_u_20
	if v36 then
		v_u_20 = nil
		v_u_21 = nil
		v_u_22 = nil
		v36:Clean()
	end
end
function v_u_16.open(p_u_37, p38) -- name: open
	-- upvalues: (copy) v_u_16, (copy) v_u_13, (copy) v_u_5, (copy) v_u_7, (ref) v_u_20, (ref) v_u_21, (copy) v_u_12, (copy) v_u_9, (copy) v_u_15, (copy) v_u_11, (copy) v_u_6, (copy) v_u_8, (ref) v_u_22, (copy) v_u_10, (copy) v_u_4, (copy) v_u_19, (copy) v_u_14, (copy) v_u_2, (ref) v_u_23
	v_u_16.close()
	local v_u_39 = table.clone(p38)
	v_u_39.now = v_u_13.now()
	local v40 = v_u_5.sheet(p_u_37, v_u_39)
	local v41 = v_u_7.new()
	v_u_20 = v41
	v_u_21 = v40
	local v42 = v_u_12.layer("Overlay")
	local v43 = v_u_9.frame({
		["Name"] = "OddsSheetRoot",
		["Size"] = nil,
		["ZIndex"] = 93,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v42.root
	})
	v41:Add(v43)
	local v44 = v_u_9.button({
		["Name"] = "OddsBackdrop",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.35,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["ZIndex"] = 93,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_15.Color.Soot,
		["Parent"] = v43
	})
	v44.Modal = true
	v41:Connect(v44.Activated, function()
		-- upvalues: (ref) v_u_16
		v_u_16.close()
	end)
	local v45 = v_u_9.frame({
		["Name"] = "Safe",
		["Size"] = nil,
		["ZIndex"] = 94,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = v43
	})
	v_u_11.padding().Parent = v45
	local v46 = v_u_11.canvas()
	local v47 = v_u_11.insets()
	local v48 = v_u_15.Space.Edge
	local v49 = v46.X - v47.left - v47.right - v48 * 2
	local v50 = v46.Y - v47.top - v47.bottom - v48 * 2
	local v_u_51 = v_u_6.sheet(v49, v50, #v40.rows, #v40.notes, v_u_8.bottom(), v_u_11.get())
	v_u_22 = v_u_51
	local v52 = v_u_9.button({
		["Name"] = "OddsSheet",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.02,
		["Text"] = "",
		["AutoButtonColor"] = false,
		["Selectable"] = false,
		["Corner"] = 10,
		["Stroke"] = nil,
		["ZIndex"] = 94,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_51.x, v_u_51.y),
		["Size"] = UDim2.fromOffset(v_u_51.baseW, v_u_51.baseH),
		["BackgroundColor3"] = v_u_15.Color.SootSoft,
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1.5,
			["Transparency"] = 0.4,
			["Color"] = v_u_15.Color.BoneDim
		},
		["Parent"] = v45
	})
	local v53 = Instance.new("UIScale")
	v53.Scale = v_u_51.scale
	v53.Parent = v52
	v_u_10.mount(v52, {
		["preset"] = "Panel",
		["corner"] = 10,
		["budget"] = nil,
		["pitch"] = nil,
		["budget"] = v_u_4.surfaces.oddsSheet.budget,
		["pitch"] = v_u_4.surfaces.oddsSheet.pitch
	})
	local v54 = v_u_51.baseW
	local v55 = v_u_19.pad
	local v56 = v_u_14.label({
		["Name"] = "Title",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = 94,
		["Parent"] = v52,
		["Text"] = v40.title,
		["Size"] = v_u_19.title,
		["Position"] = UDim2.fromOffset(v55, v55),
		["Box"] = UDim2.fromOffset(v54 - v55 * 2 - 48, v_u_51.head - 8)
	})
	v_u_14.fit(v56, v_u_19.title, v_u_19.text)
	local v57 = v_u_14.close(v52, function()
		-- upvalues: (ref) v_u_16
		v_u_16.close()
	end)
	v57.button.AnchorPoint = Vector2.new(1, 0)
	v57.button.Position = UDim2.new(1, -2, 0, -6)
	v57.button.ZIndex = 94
	for _, v58 in v57.button:GetDescendants() do
		if not v58:IsA("GuiObject") then
			continue
		end
		v58.ZIndex = 94
	end
	v41:Add(v57.destroy)
	local v59 = v54 - v55 - 100
	local v60 = v59 - 10 - 100
	local v61 = v55 + 112
	local v_u_62 = v55 + v_u_51.head
	local v_u_63 = v52
	local function v76(p64, p65, p66, p67, p68, p69, p70, p71) -- name: cell
		-- upvalues: (ref) v_u_14, (ref) v_u_63, (ref) v_u_62, (copy) v_u_51
		local v72 = v_u_14.label
		local v73 = {
			["Name"] = nil,
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Font"] = nil,
			["Color"] = nil,
			["XAlign"] = nil,
			["Position"] = nil,
			["Box"] = nil,
			["YAlign"] = nil,
			["ZIndex"] = 94,
			["Name"] = p64,
			["Parent"] = v_u_63,
			["Text"] = p65,
			["Size"] = p68,
			["Font"] = p71,
			["Color"] = p69,
			["XAlign"] = p70,
			["Position"] = UDim2.fromOffset(p66, v_u_62)
		}
		local v74 = UDim2.fromOffset
		local v75
		if p64 == "Head" then
			v75 = v_u_51.heads
		else
			v75 = v_u_51.row
		end
		v73.Box = v74(p67, v75)
		v73.YAlign = Enum.TextYAlignment.Center
		return v72(v73)
	end
	v76("Head", v40.heads[1], v55, v61 - v55, v_u_19.text, v_u_15.Color.BoneDim, Enum.TextXAlignment.Left, "Body")
	v76("Head", v40.heads[2], v60, 100, v_u_19.text, v_u_15.Color.BoneDim, Enum.TextXAlignment.Right, "Body")
	v76("Head", v40.heads[3], v59, 100, v_u_19.text, v_u_15.Color.BoneDim, Enum.TextXAlignment.Right, "Body")
	v_u_62 = v_u_62 + v_u_51.heads
	local v77 = v_u_62
	local v78
	if v_u_51.scroll then
		local v79 = v_u_19.scroll
		local v_u_80 = v_u_9.scroll({
			["Name"] = "Body",
			["Position"] = nil,
			["Size"] = nil,
			["CanvasSize"] = nil,
			["ScrollingDirection"] = nil,
			["ScrollBarThickness"] = nil,
			["ScrollBarImageColor3"] = nil,
			["ScrollBarImageTransparency"] = nil,
			["VerticalScrollBarInset"] = nil,
			["ElasticBehavior"] = nil,
			["BackgroundTransparency"] = 1,
			["BorderSizePixel"] = 0,
			["Selectable"] = false,
			["ClipsDescendants"] = true,
			["ZIndex"] = 94,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(0, v77),
			["Size"] = UDim2.fromOffset(v54, v_u_51.view),
			["CanvasSize"] = UDim2.fromOffset(0, v_u_51.body),
			["ScrollingDirection"] = Enum.ScrollingDirection.Y,
			["ScrollBarThickness"] = v79.bar,
			["ScrollBarImageColor3"] = v_u_15.Color.BoneDim,
			["ScrollBarImageTransparency"] = v79.alpha,
			["VerticalScrollBarInset"] = Enum.ScrollBarInset.None,
			["ElasticBehavior"] = Enum.ElasticBehavior.WhenScrollable,
			["Parent"] = v52
		})
		v_u_63 = v_u_80
		local v_u_81 = v_u_9.frame({
			["Name"] = "MoreCue",
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = 95,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(0, v77 + v_u_51.view - v79.cue),
			["Size"] = UDim2.fromOffset(v54 - v79.bar, v79.cue),
			["BackgroundColor3"] = v_u_15.Color.SootSoft,
			["Parent"] = v52
		})
		local v82 = Instance.new("UIGradient")
		v82.Rotation = 90
		v82.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0.05) })
		v82.Parent = v_u_81
		local function v84() -- name: follow
			-- upvalues: (copy) v_u_80, (copy) v_u_81
			local v83 = v_u_80.AbsoluteCanvasSize.Y - v_u_80.AbsoluteWindowSize.Y
			v_u_81.Visible = v83 <= 0 and true or v_u_80.CanvasPosition.Y < v83 - 1
		end
		v41:Connect(v_u_80:GetPropertyChangedSignal("CanvasPosition"), v84)
		v41:Connect(v_u_80:GetPropertyChangedSignal("AbsoluteWindowSize"), v84)
		local v85 = v_u_80.AbsoluteCanvasSize.Y - v_u_80.AbsoluteWindowSize.Y
		v_u_81.Visible = v85 <= 0 and true or v_u_80.CanvasPosition.Y < v85 - 1
		v78 = v_u_63
	else
		v_u_63 = v_u_9.frame({
			["Name"] = "Body",
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["ZIndex"] = 94,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(0, v77),
			["Size"] = UDim2.fromOffset(v54, v_u_51.view),
			["Parent"] = v52
		})
		v78 = v_u_63
	end
	v_u_62 = 0
	local v86 = v_u_62
	for v87, v88 in v40.rows do
		local v89 = Color3.fromHex(v88.color)
		local v90 = v88.max
		local v91 = ("Name%*"):format(v87)
		local v92 = v88.name
		local v93 = v61 - v55 - 6
		local v94 = v_u_19.name
		if v90 then
			v89 = v_u_15.Color.BoneDim
		end
		local v95 = v76(v91, v92, v55, v93, v94, v89, Enum.TextXAlignment.Left)
		v_u_14.fit(v95, v_u_19.name, v_u_19.minPx)
		if v88.rarity == "LIMITED" then
			v41:Add(v_u_13.paint(v95, {
				["rotation"] = 0
			}).destroy)
		end
		local v96 = v76(("Rarity%*"):format(v87), v88.classes, v61, v60 - v61 - 6, v_u_19.text, v_u_15.Color.BoneDim, Enum.TextXAlignment.Left, "Body")
		v_u_14.fit(v96, v_u_19.text, v_u_19.minPx)
		local v97 = ("Chance%*"):format(v87)
		local v98 = v88.chance
		local v99 = 100
		local v100 = v_u_19.text
		local v101
		if v90 then
			v101 = v_u_15.Color.BoneDim
		else
			v101 = v_u_15.Color.Bone
		end
		v76(v97, v98, v60, v99, v100, v101, Enum.TextXAlignment.Right, "Body")
		v76(("Avg%*"):format(v87), v88.avg, v59, 100, v_u_19.text, v_u_15.Color.Bone, Enum.TextXAlignment.Right, "Body")
		v_u_62 = v86 + v_u_51.row
		v86 = v_u_62
	end
	for v102, v_u_103 in v40.notes do
		local v104 = v_u_14.label({
			["Name"] = nil,
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Font"] = "Body",
			["Color"] = nil,
			["Position"] = nil,
			["Box"] = nil,
			["YAlign"] = nil,
			["ZIndex"] = 94,
			["Name"] = ("Note%*"):format(v102),
			["Parent"] = v78,
			["Text"] = v_u_103,
			["Size"] = v_u_19.text,
			["Color"] = v_u_15.Color.BoneDim,
			["Position"] = UDim2.fromOffset(v55, v86),
			["Box"] = UDim2.fromOffset(v54 - v55 * 2, v_u_51.note),
			["YAlign"] = Enum.TextYAlignment.Center
		})
		v_u_14.fit(v104, v_u_19.text, v_u_19.text)
		if v40.limited == v102 then
			v41:Add(v_u_13.paint(v104, {
				["rotation"] = 0
			}).destroy)
			v41:Add(v_u_13.countdown(v104, function(p105)
				-- upvalues: (copy) v_u_39, (ref) v_u_5, (copy) p_u_37, (copy) v_u_103
				local v106 = table.clone(v_u_39)
				v106.now = p105
				return v_u_5.limitedNote(p_u_37, v106) or v_u_103
			end))
		end
		v_u_62 = v86 + v_u_51.note
		v86 = v_u_62
	end
	v41:Connect(v_u_2.InputBegan, function(p107)
		-- upvalues: (ref) v_u_23, (ref) v_u_16
		local v108 = p107.KeyCode
		if v108 == Enum.KeyCode.ButtonB or v108 == Enum.KeyCode.Backspace then
			v_u_23 = p107
			v_u_16.close()
		end
	end)
end
function v_u_16.state() -- name: state
	-- upvalues: (ref) v_u_21, (ref) v_u_22
	local v109 = v_u_21
	if v109 == nil then
		return nil
	end
	local v110 = {}
	for _, v111 in v109.rows do
		local v112 = ("%* %* %* %*"):format(v111.name, v111.classes, v111.chance, v111.avg)
		table.insert(v110, v112)
	end
	local v113 = v_u_22
	return {
		["title"] = v109.title,
		["heads"] = table.clone(v109.heads),
		["rows"] = v110,
		["notes"] = table.clone(v109.notes),
		["fit"] = v113 and {
			["tight"] = v113.tight,
			["scroll"] = v113.scroll,
			["scale"] = v113.scale,
			["x"] = v113.x,
			["y"] = v113.y,
			["w"] = v113.w,
			["h"] = v113.h
		} or nil
	}
end
return v_u_16