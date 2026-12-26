local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("GuiService")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = require(v3.Shared.Config.Cards)
local v_u_6 = require(v3.Shared.Logic.ChestOdds)
local v_u_7 = require(v3.Shared.Logic.ClassMenu)
local v8 = require(v3.Shared.Config.RolesUi)
local v_u_9 = require(v3.Shared.Logic.DeckLayout)
local v_u_10 = require(v3.Shared.Logic.DeckText)
require(v3.Shared.Logic.RolesLayout)
require(v3.Shared.Logic.RolesText)
local v_u_11 = require(v3.Shared.Util.Sandbox)
local v_u_12 = require(v3.Shared.Util.Trove)
local v_u_13 = require(v3.Client.UI.Button)
local v_u_14 = require(v3.Client.UI.Create)
local v_u_15 = require(v3.Client.UI.MenuMotion)
local v_u_16 = require(v3.Client.UI.Motion)
local v_u_17 = require(v3.Client.UI.Panel)
local v_u_18 = require(v3.Client.UI.Scale)
require(v3.Client.UI.Screen)
local v_u_19 = require(v3.Client.UI.Theme)
local v_u_20 = require(v3.Client.Input.Touches)
local v_u_21 = require(v3.Client.Cards.ChatHold)
local v_u_22 = require(v3.Client.Cards.ChestView)
local v_u_23 = require(v3.Client.Cards.OddsSheet)
local v_u_24 = require(script.Parent.Limited)
local v_u_25 = require(script.Parent.Premium)
local v_u_26 = require(script.Parent.Text)
local v27 = {}
local v_u_28 = v8.shop
local v_u_29 = v8.picker
local v_u_30 = v8.deck.text.crate
local function v_u_34() -- name: liveScreen
	-- upvalues: (copy) v_u_18, (copy) v_u_19
	local v31 = v_u_18.canvas()
	local v32 = v_u_18.insets()
	local v33 = 2 * v_u_19.Space.Edge
	return {
		["safeW"] = v31.X - v32.left - v32.right - v33,
		["safeH"] = v31.Y - v32.top - v32.bottom - v33,
		["scale"] = v_u_18.get()
	}
end
local function v_u_44(p35) -- name: rectOf
	local v36 = {}
	local v37 = p35.AbsolutePosition.X + 0.5
	local v38 = math.floor(v37)
	local v39 = p35.AbsolutePosition.Y + 0.5
	local v40 = math.floor(v39)
	local v41 = p35.AbsoluteSize.X + 0.5
	local v42 = math.floor(v41)
	local v43 = p35.AbsoluteSize.Y + 0.5
	__set_list(v36, 1, {v38, v40, v42, (math.floor(v43))})
	return v36
end
function v27.new(p_u_45, p_u_46) -- name: new
	-- upvalues: (copy) v_u_34, (copy) v_u_12, (copy) v_u_7, (copy) v_u_10, (copy) v_u_11, (copy) v_u_30, (copy) v_u_21, (copy) v_u_9, (copy) v_u_14, (copy) v_u_19, (copy) v_u_28, (copy) v_u_15, (copy) v_u_20, (copy) v_u_17, (copy) v_u_25, (copy) v_u_29, (copy) v_u_5, (copy) v_u_26, (copy) v_u_23, (copy) v_u_6, (copy) v_u_22, (copy) v_u_16, (copy) v_u_24, (copy) v_u_13, (copy) v_u_1, (copy) v_u_18, (copy) v_u_4, (copy) v_u_2, (copy) v_u_44
	local v_u_47 = p_u_46.screen or v_u_34
	local v_u_48 = nil
	local v_u_49 = nil
	local v_u_50 = nil
	local v_u_51 = nil
	local v_u_52 = nil
	local v_u_53 = nil
	local v_u_54 = nil
	local v_u_55 = {}
	local v_u_56 = nil
	local v_u_57 = nil
	local v_u_58 = false
	local v_u_59 = nil
	local v_u_60 = nil
	local v_u_61 = v_u_12.new()
	local v_u_62 = nil
	local v_u_63 = nil
	local v_u_64 = nil
	local v_u_65 = nil
	local function v_u_77() -- name: paint
		-- upvalues: (copy) p_u_46, (ref) v_u_7, (ref) v_u_10, (ref) v_u_11, (ref) v_u_56, (ref) v_u_51, (ref) v_u_52, (ref) v_u_49, (ref) v_u_58, (ref) v_u_48, (ref) v_u_64, (ref) v_u_65, (ref) v_u_57, (ref) v_u_53, (ref) v_u_30
		local v66 = p_u_46.view()
		local v67 = v_u_7.crateWords(v_u_10.crate(v66), v_u_11.live())
		v_u_56 = v67
		local v68 = v_u_51
		if v68 then
			v68.Text = v67.headline
		end
		local v69 = v_u_52
		if v69 then
			v69.Text = v67.note
		end
		local v70 = v_u_10.limitedBar(v66)
		local v71 = v_u_49
		if v71 and (v70 ~= nil ~= (v71.bar ~= nil) and not v_u_58) then
			v_u_58 = true
			task.defer(function()
				-- upvalues: (ref) v_u_58, (ref) v_u_48, (ref) v_u_64, (ref) v_u_65
				v_u_58 = false
				if v_u_48 ~= nil then
					v_u_64(true)
					v_u_65(true)
				end
			end)
		end
		local v72 = v_u_57
		if v72 and v70 then
			v72.set(v70.words, v70.share)
		end
		local v73 = v_u_53
		if v73 then
			local v74 = v67.forSale and v_u_10.crateOffered(v66) and (v66 ~= nil and not (v66.busy or v66.locked))
			if v74 then
				v74 = not p_u_46.locked()
			end
			local v75 = v73.setLabel
			local v76
			if v67.forSale then
				v76 = v67.price
			else
				v76 = v_u_30.notForSale
			end
			v75(v76)
			v73.setEnabled(v74)
		end
	end
	local v_u_78 = {}
	local function v_u_132() -- name: build
		-- upvalues: (ref) v_u_12, (ref) v_u_21, (copy) v_u_78, (copy) v_u_61, (ref) v_u_7, (ref) v_u_10, (copy) p_u_46, (ref) v_u_11, (ref) v_u_9, (copy) v_u_47, (ref) v_u_49, (ref) v_u_14, (ref) v_u_19, (ref) v_u_28, (copy) p_u_45, (ref) v_u_60, (ref) v_u_15, (ref) v_u_59, (ref) v_u_20, (ref) v_u_63, (ref) v_u_17, (ref) v_u_25, (ref) v_u_50, (ref) v_u_29, (ref) v_u_5, (ref) v_u_26, (ref) v_u_30, (ref) v_u_23, (ref) v_u_6, (ref) v_u_22, (ref) v_u_16, (ref) v_u_51, (ref) v_u_24, (ref) v_u_57, (ref) v_u_54, (ref) v_u_13, (ref) v_u_56, (ref) v_u_53, (ref) v_u_52, (copy) v_u_55, (copy) v_u_77, (ref) v_u_1, (ref) v_u_18, (ref) v_u_48, (ref) v_u_64, (ref) v_u_65, (ref) v_u_4, (ref) v_u_2
		local v_u_79 = v_u_12.new()
		v_u_21.hide(v_u_78)
		v_u_61:Add(function()
			-- upvalues: (ref) v_u_21, (ref) v_u_78
			v_u_21.release(v_u_78)
		end)
		local v80 = v_u_7.crateWords(v_u_10.crate(p_u_46.view()), v_u_11.live())
		local v81 = v_u_9.crate(v_u_47(), v_u_10.limitedBar(p_u_46.view()) ~= nil)
		v_u_49 = v81
		local v82 = v81.m
		local v83 = v_u_14.button({
			["Name"] = "CardCrateBackdrop",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = nil,
			["Text"] = "",
			["Selectable"] = false,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(4, 4),
			["BackgroundColor3"] = v_u_19.Color.Soot,
			["BackgroundTransparency"] = v_u_28.backdropAlpha,
			["ZIndex"] = v_u_28.z,
			["Parent"] = p_u_45.safe
		})
		v_u_79:Add(v83)
		v_u_60 = v83
		local v84 = v_u_15.stage(p_u_45.safe, v_u_28.z + 1)
		v_u_79:Add(v84.frame)
		v_u_59 = v84
		v_u_79:Add(v_u_20.activated(v83, function()
			-- upvalues: (ref) v_u_63
			v_u_63.close()
		end))
		local v85 = v_u_17.new({
			["Name"] = "CardCrate",
			["Position"] = nil,
			["Size"] = nil,
			["Accent"] = nil,
			["Cut"] = "None",
			["Transparency"] = nil,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(v81.x, v81.y),
			["Size"] = UDim2.fromOffset(v81.width, v81.height),
			["Accent"] = v_u_25.gold,
			["Transparency"] = v_u_28.panelAlpha,
			["Parent"] = v84.frame
		})
		v85.Active = true
		v_u_79:Add(v85)
		v_u_50 = v85
		v_u_79:Add(function()
			-- upvalues: (ref) v_u_50
			v_u_50 = nil
		end)
		v_u_14.button({
			["Name"] = "Catch",
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["Text"] = "",
			["Selectable"] = false,
			["ZIndex"] = 0,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["Parent"] = v85
		})
		local v86 = Instance.new("UIScale")
		v86.Scale = v81.k
		v86.Parent = v85
		local v87 = v_u_29.minPx
		local v88 = v81.px
		local v89 = v87 / math.max(v88, 0.01)
		local v90 = math.ceil(v89)
		local v91 = v_u_29.closeTarget + 8
		local v92 = v_u_5.ui.chest.odds.key.w
		local v93 = v_u_26.label
		local v94 = {
			["Name"] = "Title",
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Position"] = nil,
			["Box"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v85,
			["Text"] = v_u_30.title,
			["Size"] = v82.titleSize
		}
		local v95 = UDim2.fromOffset
		local v96 = v82.padding
		local v97 = v82.titleBand
		local v98 = v82.titleSize * 1.2
		v94.Position = v95(v96, (v97 - math.ceil(v98)) / 2)
		local v99 = UDim2.fromOffset
		local v100 = v81.width - v82.padding - v91 - v92 - 8
		local v101 = v82.titleSize * 1.2
		v94.Box = v99(v100, (math.ceil(v101)))
		local v102 = v93(v94)
		v_u_26.fit(v102, v82.titleSize, v90, v81.px)
		local v103 = v_u_26.close(v85, function()
			-- upvalues: (ref) v_u_63
			v_u_63.close()
		end)
		v103.button.AnchorPoint = Vector2.new(1, 0)
		v103.button.Position = UDim2.new(1, -4, 0, (v82.titleBand - v_u_29.closeTarget) / 2)
		v103.button.ZIndex = 20
		v_u_79:Add(v103.destroy)
		local v110 = {
			["z"] = 20,
			["run"] = nil,
			["run"] = function() -- name: run
				-- upvalues: (ref) p_u_46, (ref) v_u_23, (ref) v_u_6
				local v104 = p_u_46.view()
				local v105 = v_u_23.open
				local v106 = "crate"
				local v107 = v_u_6.context
				local v108
				if v104 then
					v108 = v104.cards
				else
					v108 = nil
				end
				local v109
				if v104 then
					v109 = v104.owned
				else
					v109 = nil
				end
				v105(v106, v107(v108, v109))
			end
		}
		local v111 = v_u_23.key(v85, v110)
		v111.button.AnchorPoint = Vector2.new(1, 0.5)
		v111.button.Position = UDim2.new(1, -v91, 0, v82.titleBand / 2)
		v_u_79:Add(v111.destroy)
		v_u_61:Add(function()
			-- upvalues: (ref) v_u_23
			v_u_23.close()
		end)
		local v112 = v_u_14.frame({
			["Name"] = "Art",
			["ZIndex"] = 3,
			["Parent"] = nil,
			["Parent"] = v85
		})
		local v113 = v81.art
		v112.Position = UDim2.fromOffset(v113.x, v113.y)
		v112.Size = UDim2.fromOffset(v113.w, v113.h)
		local v114 = v_u_22.new(v112, {
			["size"] = nil,
			["tier"] = "construct",
			["source"] = "crate",
			["z"] = 3,
			["still"] = true,
			["size"] = v81.art.w
		})
		v114.root.Size = UDim2.fromScale(1, 1)
		v114.setIdle(true, not v_u_16.enabled())
		v_u_79:Add(v114.destroy)
		local v115 = v_u_26.label({
			["Name"] = "Headline",
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["XAlign"] = nil,
			["Position"] = nil,
			["Box"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v85,
			["Text"] = v80.headline,
			["Size"] = v82.headline,
			["XAlign"] = Enum.TextXAlignment.Center,
			["Position"] = UDim2.fromOffset(v81.headline.x, v81.headline.y),
			["Box"] = UDim2.fromOffset(v81.headline.w, v81.headline.h)
		})
		v_u_51 = v115
		local v116 = v81.bar
		if v116 then
			local v117 = v_u_14.frame({
				["Name"] = "Limited",
				["ZIndex"] = 3,
				["Parent"] = nil,
				["Parent"] = v85
			})
			v117.Position = UDim2.fromOffset(v116.x, v116.y)
			v117.Size = UDim2.fromOffset(v116.w, v116.h)
			local v_u_118 = v_u_24.bar(v117, 3)
			v_u_57 = v_u_118
			v_u_79:Add(function()
				-- upvalues: (copy) v_u_118, (ref) v_u_57
				v_u_118.destroy()
				v_u_57 = nil
			end)
		end
		local v119 = v_u_14.frame({
			["Name"] = "Key",
			["ZIndex"] = 4,
			["Parent"] = nil,
			["Parent"] = v85
		})
		local v120 = v81.key
		v119.Position = UDim2.fromOffset(v120.x, v120.y)
		v119.Size = UDim2.fromOffset(v120.w, v120.h)
		v_u_54 = v119
		local v123 = v_u_13.new(v119, v80.price, function()
			-- upvalues: (ref) p_u_46, (ref) v_u_56
			local v121 = p_u_46.view()
			local v122 = v_u_56
			if v122 and (v122.forSale and (v121 and not v121.busy)) then
				p_u_46.buy()
			end
		end, {
			["style"] = "Primary"
		})
		v123.frame.Size = UDim2.fromScale(1, 1)
		v123.frame.ZIndex = 5
		v123.button.TextSize = v82.key.textSize
		v_u_53 = v123
		v_u_79:Add(v123.destroy)
		local v124 = v_u_26.label({
			["Name"] = "Note",
			["Parent"] = nil,
			["Size"] = nil,
			["Font"] = "Body",
			["Color"] = nil,
			["XAlign"] = nil,
			["Position"] = nil,
			["Box"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v85,
			["Size"] = v82.noteSize,
			["Color"] = v_u_19.Color.BoneDim,
			["XAlign"] = Enum.TextXAlignment.Center,
			["Position"] = UDim2.fromOffset(v81.note.x, v81.note.y),
			["Box"] = UDim2.fromOffset(v81.note.w, v81.note.h)
		})
		v_u_26.fit(v124, v82.noteSize, v90, v81.px)
		v_u_52 = v124
		local v125 = v_u_55
		table.clear(v125)
		local v126 = v_u_55
		table.insert(v126, v102)
		local v127 = v_u_55
		table.insert(v127, v115)
		local v128 = v_u_55
		table.insert(v128, v124)
		v_u_79:Add(function()
			-- upvalues: (ref) v_u_55, (ref) v_u_51, (ref) v_u_52, (ref) v_u_53, (ref) v_u_54
			local v129 = v_u_55
			table.clear(v129)
			v_u_51 = nil
			v_u_52 = nil
			v_u_53 = nil
			v_u_54 = nil
		end)
		v_u_77()
		v_u_1:BindAction("CardCrateClose", function(_, p130, p131)
			-- upvalues: (ref) p_u_45, (ref) v_u_23, (ref) v_u_63
			if p130 == Enum.UserInputState.Begin and p_u_45.root.Visible then
				if v_u_23.showing() or p131 ~= nil and v_u_23.took(p131) then
					v_u_23.close()
					return Enum.ContextActionResult.Sink
				else
					v_u_63.close()
					return Enum.ContextActionResult.Sink
				end
			else
				return Enum.ContextActionResult.Pass
			end
		end, false, Enum.KeyCode.ButtonB)
		v_u_61:Add(function()
			-- upvalues: (ref) v_u_1
			v_u_1:UnbindAction("CardCrateClose")
		end)
		v_u_79:Connect(v_u_18.Changed, function()
			-- upvalues: (ref) v_u_48, (copy) v_u_79, (ref) v_u_64, (ref) v_u_65
			task.defer(function()
				-- upvalues: (ref) v_u_48, (ref) v_u_79, (ref) v_u_64, (ref) v_u_65
				if v_u_48 == v_u_79 then
					v_u_64(true)
					v_u_65(true)
				end
			end)
		end)
		if v_u_4.GamepadEnabled then
			v_u_2.SelectedObject = v123.button
		end
		return v_u_79
	end
	v_u_65 = function(p133) -- name: show
		-- upvalues: (ref) v_u_48, (ref) v_u_62, (copy) v_u_132, (ref) v_u_59, (ref) v_u_15, (ref) v_u_60, (copy) p_u_46
		if v_u_48 == nil then
			local v134 = v_u_62
			if v134 then
				v134()
			end
			v_u_48 = v_u_132()
			local v135 = v_u_59
			if v135 and not p133 then
				v_u_15.enter(v135.frame, v_u_60, v135.scale, 1)
			end
			local v136 = p_u_46.opened
			if v136 then
				v136()
			end
		end
	end
	v_u_64 = function(p137) -- name: shut
		-- upvalues: (ref) v_u_48, (ref) v_u_49, (ref) v_u_2, (copy) p_u_45, (copy) v_u_61, (ref) v_u_59, (ref) v_u_62, (ref) v_u_15, (ref) v_u_60, (copy) p_u_46
		local v_u_138 = v_u_48
		if v_u_138 ~= nil then
			v_u_48 = nil
			v_u_49 = nil
			if v_u_2.SelectedObject and v_u_2.SelectedObject:IsDescendantOf(p_u_45.gui) then
				v_u_2.SelectedObject = nil
			end
			v_u_61:Clean()
			local v139 = v_u_59
			if v139 and not p137 then
				v_u_62 = v_u_15.exit(v139.frame, v_u_60, v139.scale, 1, function()
					-- upvalues: (copy) v_u_138
					v_u_138:Clean()
				end)
			else
				v_u_138:Clean()
			end
			local v140 = p_u_46.closed
			if v140 then
				v140()
			end
		end
	end
	v_u_63 = {
		["open"] = function() -- name: open
			-- upvalues: (ref) v_u_65
			v_u_65()
		end,
		["close"] = function() -- name: close
			-- upvalues: (ref) v_u_64
			v_u_64()
		end,
		["isOpen"] = function() -- name: isOpen
			-- upvalues: (ref) v_u_48
			return v_u_48 ~= nil
		end,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_48, (copy) v_u_77
			if v_u_48 ~= nil then
				v_u_77()
			end
		end,
		["layout"] = function() -- name: layout
			-- upvalues: (ref) v_u_49
			return v_u_49
		end,
		["devLayout"] = function() -- name: devLayout
			-- upvalues: (ref) v_u_49, (ref) v_u_50, (copy) v_u_55, (ref) v_u_18, (ref) v_u_53, (ref) v_u_44, (copy) p_u_45, (ref) v_u_51, (ref) v_u_57, (ref) v_u_52, (ref) v_u_54, (ref) v_u_21, (copy) v_u_78
			local v141 = v_u_49
			local v142 = v_u_50
			if v141 == nil or v142 == nil then
				return nil
			end
			local v143 = {}
			local v144 = (1 / 0)
			for _, v145 in v_u_55 do
				v143[v145.Name] = v145.Text
				local v146 = v145.TextSize * v141.k * v_u_18.get()
				v144 = math.min(v144, v146)
			end
			local v147 = v_u_53
			local v148 = {
				["mode"] = v141.mode,
				["k"] = v141.k,
				["px"] = v141.px,
				["width"] = v141.width,
				["height"] = v141.height,
				["minText"] = v141.minText,
				["drawnMin"] = v144,
				["panel"] = v_u_44(v142),
				["safe"] = v_u_44(p_u_45.safe),
				["scale"] = v_u_18.get()
			}
			local v149
			if v_u_51 then
				v149 = v_u_51.Text
			else
				v149 = nil
			end
			v148.headline = v149
			v148.limited = v_u_57 and {
				["words"] = v_u_57.root:FindFirstChild("Words").Text,
				["rect"] = v_u_44(v_u_57.root)
			} or nil
			local v150
			if v_u_52 then
				v150 = v_u_52.Text
			else
				v150 = nil
			end
			v148.note = v150
			v148.key = v147 and {
				["label"] = v147.button.Text,
				["enabled"] = v147.button.Active
			} or nil
			local v151
			if v_u_54 then
				v151 = v_u_44(v_u_54)
			else
				v151 = nil
			end
			v148.keyRect = v151
			v148.rows = v143
			v148.chatHidden = v_u_21.held(v_u_78)
			return v148
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_63
			v_u_63.close()
		end
	}
	return v_u_63
end
return v27