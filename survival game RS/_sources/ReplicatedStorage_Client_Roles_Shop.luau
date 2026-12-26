local v_u_1 = game:GetService("ContextActionService")
local v_u_2 = game:GetService("GuiService")
local v3 = game:GetService("ReplicatedStorage")
local v_u_4 = game:GetService("UserInputService")
local v_u_5 = require(v3.Shared.Config.RolesUi)
local v_u_6 = require(v3.Shared.Logic.RolesLayout)
local v_u_7 = require(v3.Shared.Logic.RolesText)
local v_u_8 = require(v3.Shared.Util.Trove)
local v_u_9 = require(v3.Client.UI.Create)
local v_u_10 = require(v3.Client.UI.MenuMotion)
local v_u_11 = require(v3.Client.UI.Panel)
local v_u_12 = require(v3.Client.UI.Press)
local v_u_13 = require(v3.Client.UI.Scale)
require(v3.Client.UI.Screen)
local v_u_14 = require(v3.Client.UI.Theme)
local v_u_15 = require(v3.Client.Input.Touches)
local v_u_16 = require(script.Parent.Art)
local v_u_17 = require(script.Parent.CoinChip)
local v_u_18 = require(script.Parent.Premium)
local v_u_19 = require(script.Parent.Text)
local v20 = {}
local v_u_21 = v_u_5.shop
local v_u_22 = v_u_5.picker
local v_u_23 = Color3.fromHex(v_u_5.colors.bonus)
local function v_u_27() -- name: liveScreen
	-- upvalues: (copy) v_u_13, (copy) v_u_14
	local v24 = v_u_13.canvas()
	local v25 = v_u_13.insets()
	local v26 = 2 * v_u_14.Space.Edge
	return {
		["safeW"] = v24.X - v25.left - v25.right - v26,
		["safeH"] = v24.Y - v25.top - v25.bottom - v26,
		["scale"] = v_u_13.get()
	}
end
local function v_u_37(p28) -- name: rectOf
	local v29 = {}
	local v30 = p28.AbsolutePosition.X + 0.5
	local v31 = math.floor(v30)
	local v32 = p28.AbsolutePosition.Y + 0.5
	local v33 = math.floor(v32)
	local v34 = p28.AbsoluteSize.X + 0.5
	local v35 = math.floor(v34)
	local v36 = p28.AbsoluteSize.Y + 0.5
	__set_list(v29, 1, {v31, v33, v35, (math.floor(v36))})
	return v29
end
function v20.new(p_u_38, p_u_39) -- name: new
	-- upvalues: (copy) v_u_27, (copy) v_u_8, (copy) v_u_7, (copy) v_u_18, (copy) v_u_14, (copy) v_u_6, (copy) v_u_9, (copy) v_u_21, (copy) v_u_10, (copy) v_u_15, (copy) v_u_11, (copy) v_u_22, (copy) v_u_19, (copy) v_u_5, (copy) v_u_17, (copy) v_u_16, (copy) v_u_23, (copy) v_u_12, (copy) v_u_1, (copy) v_u_13, (copy) v_u_4, (copy) v_u_2, (copy) v_u_37
	local v_u_40 = p_u_39.screen or v_u_27
	local v_u_41 = nil
	local v_u_42 = nil
	local v_u_43 = nil
	local v_u_44 = nil
	local v_u_45 = nil
	local v_u_46 = {}
	local v_u_47 = nil
	local v_u_48 = nil
	local v_u_49 = v_u_8.new()
	local v_u_50 = nil
	local v_u_51 = nil
	local v_u_52 = nil
	local v_u_53 = nil
	local function v_u_65() -- name: paint
		-- upvalues: (copy) p_u_39, (ref) v_u_7, (ref) v_u_44, (ref) v_u_45, (copy) v_u_46, (ref) v_u_18, (ref) v_u_14
		local v54 = p_u_39.view()
		local v55 = v_u_7.shop(v54)
		local v56 = v_u_44
		if v56 then
			v56.Text = v55.sub
		end
		local v57 = v_u_45
		if v57 and v54 then
			v57.set(v54.coins)
		end
		for v58, v59 in v_u_46 do
			local v60 = v55.tiles[v58]
			if not v60 then
				continue
			end
			v59.coins.Text = v60.coins
			v59.bonus.Text = v60.bonus or ""
			v59.bonus.Visible = v60.bonus ~= nil
			v59.price.Text = v60.price
			local v61 = v59.chip
			local v62
			if v60.forSale then
				v62 = v_u_18.gold
			else
				v62 = v_u_14.Color.Line
			end
			v61.BackgroundColor3 = v62
			local v63 = v59.price
			local v64
			if v60.forSale then
				v64 = v_u_14.Color.Soot
			else
				v64 = v_u_14.Color.BoneDim
			end
			v63.TextColor3 = v64
		end
	end
	local function v_u_103() -- name: build
		-- upvalues: (ref) v_u_8, (ref) v_u_6, (copy) v_u_40, (ref) v_u_42, (ref) v_u_9, (ref) v_u_14, (ref) v_u_21, (copy) p_u_38, (ref) v_u_48, (ref) v_u_10, (ref) v_u_47, (ref) v_u_15, (ref) v_u_51, (ref) v_u_11, (ref) v_u_18, (ref) v_u_43, (ref) v_u_22, (ref) v_u_19, (ref) v_u_5, (ref) v_u_44, (ref) v_u_17, (ref) v_u_45, (copy) v_u_46, (ref) v_u_7, (copy) p_u_39, (ref) v_u_16, (ref) v_u_23, (ref) v_u_12, (copy) v_u_65, (ref) v_u_1, (copy) v_u_49, (ref) v_u_13, (ref) v_u_41, (ref) v_u_52, (ref) v_u_53, (ref) v_u_4, (ref) v_u_2
		local v_u_66 = v_u_8.new()
		local v67 = v_u_6.shop(v_u_40())
		v_u_42 = v67
		local v68 = v67.m
		local v69 = v_u_9.button({
			["Name"] = "CoinShopBackdrop",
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
			["BackgroundColor3"] = v_u_14.Color.Soot,
			["BackgroundTransparency"] = v_u_21.backdropAlpha,
			["ZIndex"] = v_u_21.z,
			["Parent"] = p_u_38.safe
		})
		v_u_66:Add(v69)
		v_u_48 = v69
		local v70 = v_u_10.stage(p_u_38.safe, v_u_21.z + 1)
		v_u_66:Add(v70.frame)
		v_u_47 = v70
		v_u_66:Add(v_u_15.activated(v69, function()
			-- upvalues: (ref) v_u_51
			v_u_51.close()
		end))
		local v71 = v_u_11.new({
			["Name"] = "CoinShop",
			["Position"] = nil,
			["Size"] = nil,
			["Accent"] = nil,
			["Cut"] = "None",
			["Transparency"] = nil,
			["Parent"] = nil,
			["Position"] = UDim2.fromOffset(v67.x, v67.y),
			["Size"] = UDim2.fromOffset(v67.width, v67.height),
			["Accent"] = v_u_18.gold,
			["Transparency"] = v_u_21.panelAlpha,
			["Parent"] = v70.frame
		})
		v71.Active = true
		v_u_66:Add(v71)
		v_u_43 = v71
		v_u_66:Add(function()
			-- upvalues: (ref) v_u_43
			v_u_43 = nil
		end)
		v_u_9.button({
			["Name"] = "Catch",
			["Size"] = nil,
			["BackgroundTransparency"] = 1,
			["Text"] = "",
			["Selectable"] = false,
			["ZIndex"] = 0,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["Parent"] = v71
		})
		local v72 = Instance.new("UIScale")
		v72.Scale = v67.k
		v72.Parent = v71
		local v73 = v_u_22.closeTarget + 8
		v_u_19.label({
			["Name"] = "Title",
			["Parent"] = nil,
			["Text"] = nil,
			["Size"] = nil,
			["Position"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v71,
			["Text"] = v_u_5.text.shop.title,
			["Size"] = v68.titleSize,
			["Position"] = UDim2.fromOffset(v68.padding, 4)
		})
		local v74 = v_u_19.label
		local v75 = {
			["Name"] = "Sub",
			["Parent"] = nil,
			["Size"] = nil,
			["Color"] = nil,
			["Position"] = nil,
			["ZIndex"] = 3,
			["Parent"] = v71,
			["Size"] = v68.subSize,
			["Color"] = v_u_14.Color.BoneDim
		}
		local v76 = UDim2.fromOffset
		local v77 = v68.padding
		local v78 = v68.titleSize * 1.15
		v75.Position = v76(v77, math.ceil(v78) + 4)
		v_u_44 = v74(v75)
		local v79 = v_u_17.new(v71, {
			["textSize"] = v68.coinSize,
			["height"] = v68.titleBand
		})
		v79.root.AnchorPoint = Vector2.new(1, 0)
		v79.root.Position = UDim2.new(1, -v73, 0, 0)
		v_u_45 = v79
		v_u_66:Add(v79.destroy)
		local v80 = v_u_19.close(v71, function()
			-- upvalues: (ref) v_u_51
			v_u_51.close()
		end)
		v80.button.AnchorPoint = Vector2.new(1, 0)
		v80.button.Position = UDim2.new(1, -4, 0, (v68.titleBand - v_u_22.closeTarget) / 2)
		v80.button.ZIndex = 20
		v_u_66:Add(v80.destroy)
		local v81 = v_u_46
		table.clear(v81)
		local v82 = v_u_7.shop(p_u_39.view())
		for v83, v_u_84 in v67.tiles do
			local v85 = v82.tiles[v83]
			local v_u_86 = v85.id
			local v87 = v_u_9.button
			local v88 = {
				["Name"] = nil,
				["AnchorPoint"] = nil,
				["Position"] = nil,
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 0,
				["Text"] = "",
				["Corner"] = 6,
				["Stroke"] = nil,
				["Selectable"] = true,
				["ZIndex"] = 2,
				["Parent"] = nil,
				["Name"] = v_u_86,
				["AnchorPoint"] = Vector2.new(0.5, 0.5),
				["Position"] = UDim2.fromOffset(v_u_84.tile.x + v_u_84.tile.w / 2, v_u_84.tile.y + v_u_84.tile.h / 2),
				["Size"] = UDim2.fromOffset(v_u_84.tile.w, v_u_84.tile.h),
				["BackgroundColor3"] = v_u_14.Color.SootSoft,
				["Stroke"] = {
					["Color"] = nil,
					["Thickness"] = 1,
					["Color"] = v_u_14.Color.Line
				},
				["Parent"] = v71
			}
			local v_u_89 = v87(v88)
			local v91 = v_u_16.new(v_u_89, {
				["image"] = nil,
				["size"] = nil,
				["z"] = 3,
				["fallback"] = nil,
				["image"] = v85.icon,
				["size"] = v_u_84.icon.w,
				["fallback"] = function(p90) -- name: fallback
					-- upvalues: (ref) v_u_16, (copy) v_u_84
					v_u_16.pile(p90, v_u_84.icon.w)
				end
			})
			v91.root.Position = UDim2.fromOffset(v_u_84.icon.x, v_u_84.icon.y)
			local v92 = v_u_19.label({
				["Name"] = "Coins",
				["Parent"] = nil,
				["Size"] = nil,
				["Color"] = nil,
				["XAlign"] = nil,
				["Position"] = nil,
				["Box"] = nil,
				["ZIndex"] = 5,
				["Parent"] = v_u_89,
				["Size"] = v68.coinsSize,
				["Color"] = v_u_18.gold,
				["XAlign"] = Enum.TextXAlignment.Center,
				["Position"] = UDim2.fromOffset(v_u_84.coins.x, v_u_84.coins.y),
				["Box"] = UDim2.fromOffset(v_u_84.coins.w, v_u_84.coins.h)
			})
			local v93 = v_u_19.label({
				["Name"] = "Bonus",
				["Parent"] = nil,
				["Size"] = nil,
				["Color"] = nil,
				["XAlign"] = nil,
				["Position"] = nil,
				["Box"] = nil,
				["ZIndex"] = 5,
				["Parent"] = v_u_89,
				["Size"] = v68.bonusSize,
				["Color"] = v_u_23,
				["XAlign"] = Enum.TextXAlignment.Center,
				["Position"] = UDim2.fromOffset(v_u_84.bonus.x, v_u_84.bonus.y),
				["Box"] = UDim2.fromOffset(v_u_84.bonus.w, v_u_84.bonus.h)
			})
			local v94 = v_u_9.frame({
				["Name"] = "Price",
				["Position"] = nil,
				["Size"] = nil,
				["BackgroundColor3"] = nil,
				["BackgroundTransparency"] = 0,
				["Corner"] = 4,
				["ZIndex"] = 5,
				["Parent"] = nil,
				["Position"] = UDim2.fromOffset(v_u_84.chip.x, v_u_84.chip.y),
				["Size"] = UDim2.fromOffset(v_u_84.chip.w, v_u_84.chip.h),
				["BackgroundColor3"] = v_u_18.gold,
				["Parent"] = v_u_89
			})
			local v95 = v_u_19.label({
				["Name"] = "PriceText",
				["Parent"] = nil,
				["Size"] = nil,
				["Color"] = nil,
				["XAlign"] = nil,
				["Box"] = nil,
				["ZIndex"] = 6,
				["Parent"] = v94,
				["Size"] = v68.chip.textSize,
				["Color"] = v_u_14.Color.Soot,
				["XAlign"] = Enum.TextXAlignment.Center,
				["Box"] = UDim2.fromScale(1, 1)
			})
			local v96 = Instance.new("UIScale")
			v96.Parent = v_u_89
			v_u_12.bind(v_u_89, v96, v_u_12.Held.Card, function(p97)
				-- upvalues: (copy) v_u_89, (ref) v_u_14
				local v98 = v_u_89
				local v99
				if p97 then
					v99 = v_u_14.Color.Line
				else
					v99 = v_u_14.Color.SootSoft
				end
				v98.BackgroundColor3 = v99
			end)
			v_u_66:Add(v_u_15.activated(v_u_89, function()
				-- upvalues: (ref) p_u_39, (copy) v_u_86
				p_u_39.buy(v_u_86)
			end))
			v_u_66:Add(v91.destroy)
			local v100 = v_u_46
			table.insert(v100, {
				["id"] = v_u_86,
				["button"] = v_u_89,
				["coins"] = v92,
				["bonus"] = v93,
				["chip"] = v94,
				["price"] = v95,
				["art"] = v91
			})
		end
		v_u_66:Add(function()
			-- upvalues: (ref) v_u_46, (ref) v_u_44, (ref) v_u_45
			local v101 = v_u_46
			table.clear(v101)
			v_u_44 = nil
			v_u_45 = nil
		end)
		v_u_65()
		v_u_1:BindAction("CoinShopClose", function(_, p102)
			-- upvalues: (ref) p_u_38, (ref) v_u_51
			if p102 ~= Enum.UserInputState.Begin or not p_u_38.root.Visible then
				return Enum.ContextActionResult.Pass
			end
			v_u_51.close()
			return Enum.ContextActionResult.Sink
		end, false, Enum.KeyCode.ButtonB)
		v_u_49:Add(function()
			-- upvalues: (ref) v_u_1
			v_u_1:UnbindAction("CoinShopClose")
		end)
		v_u_66:Connect(v_u_13.Changed, function()
			-- upvalues: (ref) v_u_41, (copy) v_u_66, (ref) v_u_52, (ref) v_u_53
			task.defer(function()
				-- upvalues: (ref) v_u_41, (ref) v_u_66, (ref) v_u_52, (ref) v_u_53
				if v_u_41 == v_u_66 then
					v_u_52(true)
					v_u_53(true)
				end
			end)
		end)
		if v_u_4.GamepadEnabled and v_u_46[1] then
			v_u_2.SelectedObject = v_u_46[1].button
		end
		return v_u_66
	end
	v_u_53 = function(p104) -- name: show
		-- upvalues: (ref) v_u_41, (ref) v_u_50, (copy) v_u_103, (ref) v_u_47, (ref) v_u_10, (ref) v_u_48, (copy) p_u_39
		if v_u_41 == nil then
			local v105 = v_u_50
			if v105 then
				v105()
			end
			v_u_41 = v_u_103()
			local v106 = v_u_47
			if v106 and not p104 then
				v_u_10.enter(v106.frame, v_u_48, v106.scale, 1)
			end
			local v107 = p_u_39.opened
			if v107 then
				v107()
			end
		end
	end
	v_u_52 = function(p108) -- name: shut
		-- upvalues: (ref) v_u_41, (ref) v_u_42, (ref) v_u_2, (copy) p_u_38, (copy) v_u_49, (ref) v_u_47, (ref) v_u_50, (ref) v_u_10, (ref) v_u_48, (copy) p_u_39
		local v_u_109 = v_u_41
		if v_u_109 ~= nil then
			v_u_41 = nil
			v_u_42 = nil
			if v_u_2.SelectedObject and v_u_2.SelectedObject:IsDescendantOf(p_u_38.gui) then
				v_u_2.SelectedObject = nil
			end
			v_u_49:Clean()
			local v110 = v_u_47
			if v110 and not p108 then
				v_u_50 = v_u_10.exit(v110.frame, v_u_48, v110.scale, 1, function()
					-- upvalues: (copy) v_u_109
					v_u_109:Clean()
				end)
			else
				v_u_109:Clean()
			end
			local v111 = p_u_39.closed
			if v111 then
				v111()
			end
		end
	end
	v_u_51 = {
		["open"] = function() -- name: open
			-- upvalues: (ref) v_u_53
			v_u_53()
		end,
		["close"] = function() -- name: close
			-- upvalues: (ref) v_u_52
			v_u_52()
		end,
		["isOpen"] = function() -- name: isOpen
			-- upvalues: (ref) v_u_41
			return v_u_41 ~= nil
		end,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_41, (copy) v_u_65
			if v_u_41 ~= nil then
				v_u_65()
			end
		end,
		["layout"] = function() -- name: layout
			-- upvalues: (ref) v_u_42
			return v_u_42
		end,
		["devLayout"] = function() -- name: devLayout
			-- upvalues: (ref) v_u_42, (ref) v_u_43, (copy) v_u_46, (ref) v_u_37, (copy) p_u_38, (ref) v_u_13, (ref) v_u_44
			local v112 = v_u_42
			local v113 = v_u_43
			if v112 == nil or v113 == nil then
				return nil
			end
			local v114 = {}
			for _, v115 in v_u_46 do
				local v116 = {
					["id"] = v115.id,
					["rect"] = v_u_37(v115.button),
					["coins"] = v115.coins.Text
				}
				local v117
				if v115.bonus.Visible then
					v117 = v115.bonus.Text
				else
					v117 = nil
				end
				v116.bonus = v117
				v116.price = v115.price.Text
				v116.render = v115.art.loaded()
				table.insert(v114, v116)
			end
			local v118 = {
				["mode"] = v112.mode,
				["k"] = v112.k,
				["px"] = v112.px,
				["width"] = v112.width,
				["height"] = v112.height,
				["minText"] = v112.minText,
				["panel"] = v_u_37(v113),
				["safe"] = v_u_37(p_u_38.safe),
				["scale"] = v_u_13.get()
			}
			local v119
			if v_u_44 then
				v119 = v_u_44.Text
			else
				v119 = nil
			end
			v118.sub = v119
			v118.tiles = v114
			return v118
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_51
			v_u_51.close()
		end
	}
	return v_u_51
end
return v20