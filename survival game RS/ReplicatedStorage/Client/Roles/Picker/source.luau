local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("GuiService")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = require(v3.Shared.Logic.ClassMenu)
local v_u_6 = require(v3.Shared.Config.RolesUi)
local v_u_7 = require(v3.Shared.Config.Halftone)
local v_u_8 = require(v3.Shared.Logic.RolesLayout)
local v_u_9 = require(v3.Shared.Logic.RolesText)
local v_u_10 = require(v3.Shared.Config.Ui)
local v_u_11 = require(v3.Shared.Util.Trove)
local v_u_12 = require(v3.Client.UI.Create)
local v_u_13 = require(v3.Client.UI.MenuMotion)
local v_u_14 = require(v3.Client.UI.Panel)
local v_u_15 = require(v3.Client.UI.Scale)
require(v3.Client.UI.Screen)
local v_u_16 = require(v3.Client.UI.Theme)
local v_u_17 = require(v3.Client.Input.Touches)
local v_u_18 = require(v3.Client.Cards.ChatHold)
local v_u_19 = require(v3.Client.Audio.Sfx)
local v_u_20 = require(script.Parent.Card)
local v_u_21 = require(script.Parent.CoinChip)
local v_u_22 = require(script.Parent.DeckChip)
local v_u_23 = require(script.Parent.Detail)
local v_u_24 = require(script.Parent.Limited)
local v_u_25 = require(script.Parent.Text)
local v_u_26 = require(v3.Shared.Logic.DeckText)
local v27 = {}
local v_u_28 = v_u_6.picker
local v_u_29 = v_u_6.text.picker
local function v_u_33() -- name: liveScreen
	-- upvalues: (copy) v_u_15, (copy) v_u_16
	local v30 = v_u_15.canvas()
	local v31 = v_u_15.insets()
	local v32 = 2 * v_u_16.Space.Edge
	return {
		["safeW"] = v30.X - v31.left - v31.right - v32,
		["safeH"] = v30.Y - v31.top - v31.bottom - v32,
		["scale"] = v_u_15.get()
	}
end
local function v_u_45(p34, p35) -- name: smallestText
	local v36 = (1 / 0)
	for _, v41 in p34:GetDescendants() do
		if not (v41:IsA("TextLabel") or v41:IsA("TextButton")) or (v41.Text == "" or not v41.Visible) then
			continue
		end
		local v38 = v41.TextSize
		local v39, v40, v41, v42
		if v41.TextScaled then
			local v43 = v41:FindFirstChildOfClass("UITextSizeConstraint")
			if v43 then
				local v44 = v43.MinTextSize
				v36 = math.min(v36, v44)
			else
				v39 = 1
				while v41 and v41 ~= p34.Parent do
					v40 = v41:FindFirstChildOfClass("UIScale")
					if v40 then
						v39 = v39 * v40.Scale
					end
					v41 = v41.Parent
				end
				v42 = v38 * v39 * p35
				v36 = math.min(v36, v42)
			end
		else
			v39 = 1
			while v41 and v41 ~= p34.Parent do
				v40 = v41:FindFirstChildOfClass("UIScale")
				if v40 then
					v39 = v39 * v40.Scale
				end
				v41 = v41.Parent
			end
			v42 = v38 * v39 * p35
			v36 = math.min(v36, v42)
		end
	end
	return v36
end
local function v_u_55(p46) -- name: rectOf
	local v47 = {}
	local v48 = p46.AbsolutePosition.X + 0.5
	local v49 = math.floor(v48)
	local v50 = p46.AbsolutePosition.Y + 0.5
	local v51 = math.floor(v50)
	local v52 = p46.AbsoluteSize.X + 0.5
	local v53 = math.floor(v52)
	local v54 = p46.AbsoluteSize.Y + 0.5
	__set_list(v47, 1, {v49, v51, v53, (math.floor(v54))})
	return v47
end
function v27.new(p_u_56, p_u_57) -- name: new
	-- upvalues: (copy) v_u_33, (copy) v_u_11, (copy) v_u_5, (copy) v_u_24, (copy) v_u_26, (copy) v_u_9, (copy) v_u_6, (copy) v_u_18, (copy) v_u_8, (copy) v_u_12, (copy) v_u_16, (copy) v_u_28, (copy) v_u_17, (copy) v_u_13, (copy) v_u_14, (copy) v_u_7, (copy) v_u_25, (copy) v_u_29, (copy) v_u_21, (copy) v_u_22, (copy) v_u_20, (copy) v_u_19, (copy) v_u_10, (copy) v_u_23, (copy) v_u_1, (copy) v_u_2, (copy) v_u_15, (copy) v_u_4, (copy) v_u_55, (copy) v_u_45
	local v_u_58 = p_u_57.screen or v_u_33
	local v_u_59 = nil
	local v_u_60 = nil
	local v_u_61 = nil
	local v_u_62 = {}
	local v_u_63 = nil
	local v_u_64 = nil
	local v_u_65 = nil
	local v_u_66 = nil
	local v_u_67 = nil
	local v_u_68 = nil
	local v_u_69 = nil
	local v_u_70 = nil
	local v_u_71 = {}
	local v_u_72 = nil
	local v_u_73 = nil
	local v_u_74 = v_u_11.new()
	local v_u_75 = nil
	local v_u_76 = nil
	local v_u_77 = nil
	local v_u_78 = {}
	local v_u_79 = false
	local function v_u_86(p80) -- name: place
		-- upvalues: (ref) v_u_60, (ref) v_u_5, (ref) v_u_24, (copy) v_u_62
		local v81 = v_u_60
		if v81 ~= nil then
			for v82, v83 in v_u_5.order(p80, v_u_24.now()) do
				local v84 = v_u_62[v83]
				local v85 = v81.cards[v82]
				if not (v84 and v85) then
					continue
				end
				v84.button.Position = UDim2.fromOffset(v85.x, v85.y)
			end
		end
	end
	local function v_u_102() -- name: refreshCards
		-- upvalues: (copy) p_u_57, (ref) v_u_59, (ref) v_u_79, (ref) v_u_5, (ref) v_u_24, (copy) v_u_78, (ref) v_u_77, (ref) v_u_26, (copy) v_u_62, (copy) v_u_86, (ref) v_u_64, (ref) v_u_65, (ref) v_u_67, (ref) v_u_9
		local v87 = p_u_57.view()
		if v87 == nil then
			return
		end
		local v88, v89, v90, v91, v92, v93
		if v_u_59 == nil or v_u_79 then
			v88 = v_u_26.isCards(v87)
			for v100, v101 in v_u_62 do
				v101.set(v_u_5.tile(v87, v100, v_u_24.now()))
			end
			v_u_86(v87)
			v89 = v_u_64
			if v89 then
				v89.root.Visible = not v88
				v89.set(v87.coins)
			end
			v90 = v_u_65
			if v90 then
				v90.root.Visible = v_u_26.crateOffered(v87)
				v90.set(v87)
			end
			v91 = v_u_67
			if v91 then
				v92 = v_u_24.now()
				if v88 then
					v93 = v_u_26.owns(v87, v92)
				else
					v93 = v_u_9.owns(v87, v92)
				end
				v91.Text = v93
			end
			return
		end
		local v96 = 0
		local v97
		for _, v98 in v_u_5.order(v87, v_u_24.now()) do
			if not v_u_78[v98] then
				v97 = false
				::l10::
				if not v97 then
					v_u_79 = true
					local v_u_99 = v_u_59
					task.defer(function()
						-- upvalues: (ref) v_u_79, (ref) v_u_59, (copy) v_u_99, (ref) v_u_77
						v_u_79 = false
						if v_u_59 == v_u_99 and v_u_99 ~= nil then
							v_u_77()
						end
					end)
				end
				v88 = v_u_26.isCards(v87)
				for v100, v101 in v_u_62 do
					v101.set(v_u_5.tile(v87, v100, v_u_24.now()))
				end
				v_u_86(v87)
				v89 = v_u_64
				if v89 then
					v89.root.Visible = not v88
					v89.set(v87.coins)
				end
				v90 = v_u_65
				if v90 then
					v90.root.Visible = v_u_26.crateOffered(v87)
					v90.set(v87)
				end
				v91 = v_u_67
				if v91 then
					v92 = v_u_24.now()
					if v88 then
						v93 = v_u_26.owns(v87, v92)
					else
						v93 = v_u_9.owns(v87, v92)
					end
					v91.Text = v93
				end
				return
			end
			v96 = v96 + 1
		end
		for _ in v_u_78 do
			v96 = v96 - 1
		end
		if v96 == 0 then
			v97 = true
		else
			v97 = false
		end
		goto l10
	end
	local function v_u_111(p103) -- name: detailShown
		-- upvalues: (ref) v_u_60, (ref) v_u_66, (ref) v_u_68, (ref) v_u_6, (ref) v_u_69, (ref) v_u_70
		local v104 = v_u_60
		local v105 = v_u_66
		local v106 = v_u_68
		if v104 ~= nil then
			if v104.mode == "full" and v105 then
				local v107 = not p103 and 0 or v_u_6.detail.back.target
				v105.Position = UDim2.fromOffset(v104.m.padding + v107, 6)
				local v108 = v105.Parent
				if v108 then
					v108 = v105.Parent:FindFirstChild("SubRow")
				end
				if v108 and v108:IsA("GuiObject") then
					v108.Position = UDim2.fromOffset(v104.m.padding + v107, v108.Position.Y.Offset)
				end
			end
			if v106 then
				v106.Visible = v104.mode == "full" and true or not p103
			end
			local v109 = v_u_69
			local v110
			if v_u_70 then
				v110 = v_u_70:FindFirstChild("Cards")
			else
				v110 = nil
			end
			if v110 and v110:IsA("GuiObject") then
				v110.Visible = not p103
			end
			if v109 then
				v109.Visible = not p103
			end
		end
	end
	local function v_u_168() -- name: build
		-- upvalues: (ref) v_u_11, (ref) v_u_18, (copy) v_u_71, (copy) v_u_74, (copy) p_u_57, (ref) v_u_5, (ref) v_u_24, (ref) v_u_8, (copy) v_u_58, (ref) v_u_60, (ref) v_u_12, (ref) v_u_16, (ref) v_u_28, (copy) p_u_56, (ref) v_u_73, (ref) v_u_17, (ref) v_u_76, (ref) v_u_13, (ref) v_u_72, (ref) v_u_14, (ref) v_u_7, (ref) v_u_70, (ref) v_u_68, (ref) v_u_66, (ref) v_u_25, (ref) v_u_29, (ref) v_u_67, (ref) v_u_21, (ref) v_u_64, (ref) v_u_22, (ref) v_u_65, (ref) v_u_69, (copy) v_u_62, (copy) v_u_78, (ref) v_u_20, (ref) v_u_19, (ref) v_u_10, (ref) v_u_9, (ref) v_u_59, (copy) v_u_102, (ref) v_u_23, (copy) v_u_111, (ref) v_u_63, (ref) v_u_1, (ref) v_u_2, (ref) v_u_15, (ref) v_u_77, (ref) v_u_4
		local v_u_112 = v_u_11.new()
		v_u_18.hide(v_u_71)
		v_u_74:Add(function()
			-- upvalues: (ref) v_u_18, (ref) v_u_71
			v_u_18.release(v_u_71)
		end)
		local v113 = p_u_57.view()
		local v114 = v_u_5.order(v113, v_u_24.now())
		local v115 = v_u_8.picker(v_u_58(), #v114)
		v_u_60 = v115
		local v116 = v115.m
		local v117 = v_u_12.button({
			["Name"] = "RoleBackdrop",
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = nil,
			["Selectable"] = false,
			["ZIndex"] = 0,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = v_u_16.Color.Soot,
			["BackgroundTransparency"] = v_u_28.backdropAlpha,
			["Parent"] = p_u_56.root
		})
		v_u_112:Add(v117)
		v_u_73 = v117
		v_u_112:Add(v_u_17.activated(v117, function()
			-- upvalues: (ref) v_u_76
			v_u_76.close()
		end))
		local v118 = v_u_13.stage(p_u_56.safe, v_u_28.z)
		local v119 = v118.frame
		v119.Name = "RolePickerLayer"
		v_u_112:Add(v119)
		v_u_72 = v118
		local v120 = v_u_14.new({
			["Name"] = "RolePicker",
			["Position"] = nil,
			["Size"] = nil,
			["Accent"] = nil,
			["Cut"] = "None",
			["Transparency"] = nil,
			["Dots"] = nil,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(v115.x, v115.y),
			["Size"] = UDim2.fromOffset(v115.width, v115.height),
			["Accent"] = v_u_16.Color.Ember,
			["Transparency"] = v_u_28.panelAlpha,
			["Dots"] = v_u_7.surfaces.pickerPanel,
			["Parent"] = v119
		})
		v120.Active = true
		v_u_112:Add(v120)
		v_u_70 = v120
		v_u_112:Add(function()
			-- upvalues: (ref) v_u_70
			v_u_70 = nil
		end)
		v_u_12.button({
			["Name"] = "Catch",
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["Text"] = "",
			["Selectable"] = false,
			["ZIndex"] = 0,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["Parent"] = v120
		})
		local v121 = Instance.new("UIScale")
		v121.Scale = v115.k
		v121.Parent = v120
		local v122 = v_u_12.frame({
			["Name"] = "Band",
			["Size"] = nil,
			["ZIndex"] = 2,
			["Parent"] = nil,
			["Size"] = UDim2.new(1, 0, 0, v116.titleBand),
			["Parent"] = v120
		})
		v_u_68 = v122
		local v123 = v_u_28.closeTarget + 8
		v_u_66 = v_u_25.label({
			["Name"] = "Title",
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Position"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v122,
			["Text"] = v_u_29.title,
			["Size"] = v116.titleSize,
			["Position"] = UDim2.fromOffset(v116.padding, 6)
		})
		local v124 = v_u_12.frame
		local v125 = {
			["Name"] = "SubRow",
			["Position"] = nil,
			["Size"] = nil,
			["List"] = nil,
			["ClipsDescendants"] = true,
			["ZIndex"] = 3,
			["Parent"] = nil
		}
		local v126 = UDim2.fromOffset
		local v127 = v116.padding
		local v128 = v116.titleSize * 1.15
		v125.Position = v126(v127, math.ceil(v128) + 6)
		local v129 = UDim2.new
		local v130 = -(v116.padding + v123 + 120)
		local v131 = v116.subSize * 1.2
		v125.Size = v129(1, v130, 0, (math.ceil(v131)))
		v125.List = {
			["Dir"] = "Horizontal",
			["Gap"] = 14,
			["VAlign"] = "Center"
		}
		v125.Parent = v122
		local v132 = v124(v125)
		v_u_67 = v_u_25.label({
			["Name"] = "Sub",
			["Parent"] = nil,
			["Size"] = nil,
			["Color"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v132,
			["Size"] = v116.subSize,
			["Color"] = v_u_16.Color.Bone
		})
		local v133 = v_u_21.new(v122, {
			["textSize"] = v116.coinSize,
			["height"] = v116.titleBand,
			["tap"] = p_u_57.coins
		})
		v133.root.AnchorPoint = Vector2.new(1, 0)
		v133.root.Position = UDim2.new(1, -v123, 0, 0)
		v_u_64 = v133
		v_u_112:Add(v133.destroy)
		local v134 = v_u_22.new
		local v135 = {}
		local v136
		if v115.mode == "full" then
			v136 = v_u_28.crateKey.full
		else
			v136 = v_u_28.crateKey.compact
		end
		v135.key = v136
		v135.primary = v_u_28.crateKey.primary
		v135.tap = p_u_57.coins
		local v137 = v134(v122, v135)
		v137.root.AnchorPoint = Vector2.new(1, 0.5)
		v137.root.Position = UDim2.new(1, -v123, 0, v116.titleBand / 2)
		v137.root.Visible = false
		v_u_65 = v137
		v_u_112:Add(v137.destroy)
		local v138 = v_u_25.close(v120, function()
			-- upvalues: (ref) v_u_76
			v_u_76.close()
		end)
		v138.button.AnchorPoint = Vector2.new(1, 0)
		v138.button.Position = UDim2.new(1, -4, 0, (v116.titleBand - v_u_28.closeTarget) / 2)
		v138.button.ZIndex = 20
		v_u_112:Add(v138.destroy)
		local v139 = v115.row
		local v140 = v_u_12.scroll({
			["Name"] = "Cards",
			["Position"] = nil,
			["Size"] = nil,
			["CanvasSize"] = nil,
			["ScrollingDirection"] = nil,
			["ScrollBarThickness"] = nil,
			["ScrollBarImageColor3"] = nil,
			["ScrollBarImageTransparency"] = nil,
			["ElasticBehavior"] = nil,
			["ScrollingEnabled"] = nil,
			["Selectable"] = false,
			["ClipsDescendants"] = true,
			["ZIndex"] = 2,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(v139.x, v139.y),
			["Size"] = UDim2.fromOffset(v139.w, v139.h),
			["CanvasSize"] = UDim2.fromOffset(0, v115.content),
			["ScrollingDirection"] = Enum.ScrollingDirection.Y,
			["ScrollBarThickness"] = not v115.scroll and 0 or v_u_28.scrollBar,
			["ScrollBarImageColor3"] = v_u_16.Color.BoneDim,
			["ScrollBarImageTransparency"] = v_u_28.scrollAlpha,
			["ElasticBehavior"] = Enum.ElasticBehavior.WhenScrollable,
			["ScrollingEnabled"] = v115.scroll,
			["Parent"] = v120
		})
		v_u_69 = v140
		local v141 = v_u_62
		table.clear(v141)
		local v142 = v_u_78
		table.clear(v142)
		for v143, v144 in v114 do
			v_u_78[v144] = true
			v_u_62[v144] = v_u_20.new(v140, v116, v144, v115.cards[v143], {
				["open"] = function(p145) -- name: open
					-- upvalues: (ref) v_u_19, (ref) v_u_10, (ref) v_u_76
					v_u_19.ui(v_u_10.sounds.click)
					v_u_76.detail(p145)
				end,
				["equip"] = p_u_57.equip
			}, v115.px)
		end
		v_u_112:Add(function()
			-- upvalues: (ref) v_u_62, (ref) v_u_78
			for _, v146 in v_u_62 do
				v146.destroy()
			end
			local v147 = v_u_62
			table.clear(v147)
			local v148 = v_u_78
			table.clear(v148)
		end)
		local v149 = p_u_57.view()
		for _, v150 in v114 do
			local v151 = v_u_24.endsAt(v150)
			if not v151 or v149 ~= nil and v_u_9.levelOf(v149, v150) ~= nil then
				continue
			end
			local v152 = v151 - v_u_24.now()
			if v152 <= 0 or v152 >= 86400 then
				continue
			end
			local v_u_153 = task.delay(v152 + 0.5, function()
				-- upvalues: (ref) v_u_59, (copy) v_u_112, (ref) v_u_102
				if v_u_59 == v_u_112 then
					v_u_102()
				end
			end)
			v_u_112:Add(function()
				-- upvalues: (copy) v_u_153
				if coroutine.status(v_u_153) == "suspended" then
					task.cancel(v_u_153)
				end
			end)
		end
		local v_u_154 = v_u_23.new(v120, v115, {
			["view"] = p_u_57.view,
			["locked"] = p_u_57.locked,
			["act"] = p_u_57.act,
			["back"] = function() -- name: back
				-- upvalues: (ref) v_u_19, (ref) v_u_10, (ref) v_u_76
				v_u_19.ui(v_u_10.sounds.click)
				v_u_76.detail(nil)
			end,
			["shownChanged"] = v_u_111,
			["coins"] = p_u_57.coins
		})
		v_u_63 = v_u_154
		v_u_112:Add(function()
			-- upvalues: (ref) v_u_63, (copy) v_u_154
			v_u_63 = nil
			v_u_154.destroy()
		end)
		v_u_102()
		local v155 = p_u_57.view()
		if v115.scroll then
			local v156
			if v155 then
				v156 = v_u_9.equipped(v155)
			else
				v156 = nil
			end
			local v157 = v156 and (table.find(v114, v156) or 1) or 1
			local v158 = v115.cards[v157]
			local v159 = v115.content - v139.h
			local v160 = math.max(0, v159)
			if v158 then
				local v161 = v158.y - v116.pop - v116.cardInset
				v140.CanvasPosition = Vector2.new(0, (math.clamp(v161, 0, v160)))
			end
		end
		v_u_1:BindAction("RolePickerClose", function(_, p162)
			-- upvalues: (ref) p_u_56, (ref) v_u_63, (ref) v_u_19, (ref) v_u_10, (ref) v_u_76
			if not p_u_56.root.Visible then
				return Enum.ContextActionResult.Pass
			end
			if p162 ~= Enum.UserInputState.Begin then
				return Enum.ContextActionResult.Pass
			end
			if v_u_63 and v_u_63.shown() then
				v_u_19.ui(v_u_10.sounds.click)
				v_u_76.detail(nil)
			else
				v_u_76.close()
			end
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.ButtonB)
		v_u_1:BindAction("RolePickerDetail", function(_, p163)
			-- upvalues: (ref) p_u_56, (ref) v_u_2, (ref) v_u_62, (ref) v_u_19, (ref) v_u_10, (ref) v_u_76
			if p163 == Enum.UserInputState.Begin and p_u_56.root.Visible then
				local v164 = v_u_2.SelectedObject
				for v165, v166 in v_u_62 do
					if not v164 or v164 ~= v166.button and not v164:IsDescendantOf(v166.button) then
						continue
					end
					v_u_19.ui(v_u_10.sounds.click)
					v_u_76.detail(v165)
					return Enum.ContextActionResult.Sink
				end
			end
			return Enum.ContextActionResult.Pass
		end, false, Enum.KeyCode.ButtonY)
		v_u_74:Add(function()
			-- upvalues: (ref) v_u_1
			v_u_1:UnbindAction("RolePickerClose")
			v_u_1:UnbindAction("RolePickerDetail")
		end)
		v_u_112:Connect(v_u_15.Changed, function()
			-- upvalues: (ref) v_u_59, (copy) v_u_112, (ref) v_u_77
			task.defer(function()
				-- upvalues: (ref) v_u_59, (ref) v_u_112, (ref) v_u_77
				if v_u_59 == v_u_112 then
					v_u_77()
				end
			end)
		end)
		if v_u_4.GamepadEnabled then
			local v167
			if v155 then
				v167 = v_u_62[v_u_9.equipped(v155)]
			else
				v167 = nil
			end
			if v167 then
				v_u_2.SelectedObject = v167.button
			end
		end
		return v_u_112
	end
	local function v_u_174(p169) -- name: shut
		-- upvalues: (ref) v_u_59, (ref) v_u_60, (ref) v_u_61, (ref) v_u_2, (copy) p_u_56, (copy) v_u_74, (ref) v_u_64, (ref) v_u_66, (ref) v_u_67, (ref) v_u_68, (ref) v_u_69, (ref) v_u_65, (ref) v_u_72, (ref) v_u_75, (ref) v_u_13, (ref) v_u_73, (copy) p_u_57
		local v_u_170 = v_u_59
		if v_u_170 ~= nil then
			v_u_59 = nil
			v_u_60 = nil
			v_u_61 = nil
			if v_u_2.SelectedObject and v_u_2.SelectedObject:IsDescendantOf(p_u_56.gui) then
				v_u_2.SelectedObject = nil
			end
			v_u_74:Clean()
			local function v171() -- name: clear
				-- upvalues: (copy) v_u_170, (ref) v_u_64, (ref) v_u_66, (ref) v_u_67, (ref) v_u_68, (ref) v_u_69, (ref) v_u_65
				v_u_170:Clean()
				v_u_64 = nil
				v_u_66 = nil
				v_u_67 = nil
				v_u_68 = nil
				v_u_69 = nil
				v_u_65 = nil
			end
			local v172 = v_u_72
			if v172 and not p169 then
				v_u_75 = v_u_13.exit(v172.frame, v_u_73, v172.scale, 1, v171)
			else
				v_u_170:Clean()
				v_u_64 = nil
				v_u_66 = nil
				v_u_67 = nil
				v_u_68 = nil
				v_u_69 = nil
				v_u_65 = nil
			end
			local v173 = p_u_57.closed
			if v173 then
				v173()
			end
		end
	end
	v_u_77 = function() -- name: again
		-- upvalues: (ref) v_u_61, (ref) v_u_63, (copy) v_u_174, (ref) v_u_59, (ref) v_u_75, (copy) v_u_168, (ref) v_u_72, (copy) p_u_57, (copy) v_u_62, (ref) v_u_76
		local v175 = v_u_61
		local v176
		if v_u_63 then
			v176 = v_u_63.shown()
		else
			v176 = nil
		end
		v_u_174(true)
		if v_u_59 == nil then
			local v177 = v_u_75
			if v177 then
				v177()
			end
			v_u_61 = v175 or "lobby"
			v_u_59 = v_u_168()
			local v178 = p_u_57.opened
			if v178 then
				v178()
			end
		end
		if v176 and v_u_62[v176] then
			v_u_76.detail(v176)
		end
	end
	v_u_76 = {
		["open"] = function(p179) -- name: open
			-- upvalues: (ref) v_u_59, (ref) v_u_75, (ref) v_u_61, (copy) v_u_168, (ref) v_u_72, (ref) v_u_13, (ref) v_u_73, (copy) p_u_57
			if v_u_59 == nil then
				local v180 = v_u_75
				if v180 then
					v180()
				end
				v_u_61 = p179 or "lobby"
				v_u_59 = v_u_168()
				local v181 = v_u_72
				if v181 then
					v_u_13.enter(v181.frame, v_u_73, v181.scale, 1)
				end
				local v182 = p_u_57.opened
				if v182 then
					v182()
				end
			end
		end,
		["close"] = function() -- name: close
			-- upvalues: (copy) v_u_174
			v_u_174()
		end,
		["isOpen"] = function() -- name: isOpen
			-- upvalues: (ref) v_u_59
			return v_u_59 ~= nil
		end,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_59, (copy) v_u_102, (ref) v_u_63
			if v_u_59 ~= nil then
				v_u_102()
				local v183 = v_u_63
				if v183 then
					v183.refresh()
				end
			end
		end,
		["detail"] = function(p184) -- name: detail
			-- upvalues: (ref) v_u_63, (ref) v_u_59, (ref) v_u_4, (ref) v_u_2, (copy) v_u_62
			local v185 = v_u_63
			if v185 ~= nil and v_u_59 ~= nil then
				if p184 then
					v185.show(p184)
					local v186 = v_u_4.GamepadEnabled and v185.firstKey()
					if v186 then
						v_u_2.SelectedObject = v186
						return
					end
				else
					local v187 = v185.shown()
					v185.hide()
					if v_u_4.GamepadEnabled and (v187 and v_u_62[v187]) then
						v_u_2.SelectedObject = v_u_62[v187].button
					end
				end
			end
		end,
		["shownDetail"] = function() -- name: shownDetail
			-- upvalues: (ref) v_u_63, (ref) v_u_59
			local v188 = v_u_63
			if v188 and v_u_59 then
				return v188.shown()
			else
				return nil
			end
		end,
		["burst"] = function(p189, p190) -- name: burst
			-- upvalues: (ref) v_u_63, (ref) v_u_59
			local v191 = v_u_63
			if v191 and (v_u_59 and v191.shown() == p189) then
				v191.burst(p190)
			end
		end,
		["layout"] = function() -- name: layout
			-- upvalues: (ref) v_u_60
			return v_u_60
		end,
		["where"] = function() -- name: where
			-- upvalues: (ref) v_u_61
			return v_u_61
		end,
		["devLayout"] = function() -- name: devLayout
			-- upvalues: (ref) v_u_60, (ref) v_u_70, (copy) v_u_62, (ref) v_u_55, (ref) v_u_63, (ref) v_u_45, (ref) v_u_15, (copy) p_u_56, (ref) v_u_69, (ref) v_u_67, (copy) p_u_57, (ref) v_u_5, (ref) v_u_24, (ref) v_u_65, (ref) v_u_64, (ref) v_u_61, (ref) v_u_18, (copy) v_u_71
			local v192 = v_u_60
			local v193 = v_u_70
			if v192 == nil or v193 == nil then
				return nil
			end
			local v194 = {}
			for v195, v196 in v_u_62 do
				local v197 = v196.shown()
				local v198 = v196.button:FindFirstChild("Render", true)
				local v199 = v196.button:FindFirstChild("Fallback", true)
				local v200 = {
					["rect"] = v_u_55(v196.button)
				}
				local v201
				if v197 then
					v201 = v197.state
				else
					v201 = v197
				end
				v200.state = v201
				local v202
				if v197 then
					v202 = v197.sub
				else
					v202 = v197
				end
				v200.sub = v202
				local v203
				if v197 then
					v203 = v197.premium
				else
					v203 = v197
				end
				v200.premium = v203
				local v204
				if v198 == nil or v199 == nil then
					v204 = false
				else
					v204 = not v199.Visible
				end
				v200.render = v204
				v200.shine = v196.button:FindFirstChild("Shine", true) ~= nil
				local v205
				if v197 then
					v205 = v197.rarity
				else
					v205 = v197
				end
				v200.rarity = v205
				v200.bar = v197 and {
					v197.bar.words,
					v197.bar.share,
					v197.bar.ready,
					v197.bar.price
				} or v197
				if v197 then
					v197 = v197.locked
				end
				v200.locked = v197
				v194[v195] = v200
			end
			local v206 = v_u_63
			local v207 = {
				["mode"] = v192.mode,
				["k"] = v192.k,
				["px"] = v192.px,
				["width"] = v192.width,
				["height"] = v192.height,
				["inView"] = v192.inView,
				["scroll"] = v192.scroll,
				["minText"] = v192.minText,
				["drawnMinText"] = v_u_45(v193, v_u_15.get()),
				["panel"] = v_u_55(v193),
				["safe"] = v_u_55(p_u_56.safe),
				["scale"] = v_u_15.get(),
				["cards"] = v194,
				["columns"] = v192.columns,
				["rows"] = v192.rows,
				["content"] = v192.content
			}
			local v208
			if v_u_69 then
				v208 = v_u_69.CanvasPosition.Y
			else
				v208 = nil
			end
			v207.canvasY = v208
			local v209
			if v_u_69 then
				v209 = v_u_55(v_u_69)
			else
				v209 = nil
			end
			v207.viewport = v209
			local v210
			if v206 then
				v210 = v206.shown()
			else
				v210 = nil
			end
			v207.detail = v210
			local v211
			if v206 and v206.shown() then
				v211 = v206.keys()
			else
				v211 = nil
			end
			v207.keys = v211
			local v212
			if v_u_67 then
				v212 = v_u_67.Text
			else
				v212 = nil
			end
			v207.sub = v212
			local v213
			if p_u_57.view() then
				local v214 = p_u_57.view()
				v213 = v_u_5.order(v214, v_u_24.now())
			else
				v213 = nil
			end
			v207.order = v213
			v207.bandChip = v_u_65 and v_u_65.root.Visible and "crate" or (v_u_64 and v_u_64.root.Visible and "coins" or nil)
			v207.where = v_u_61
			v207.chatHidden = v_u_18.held(v_u_71)
			return v207
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_76
			v_u_76.close()
		end
	}
	return v_u_76
end
return v27