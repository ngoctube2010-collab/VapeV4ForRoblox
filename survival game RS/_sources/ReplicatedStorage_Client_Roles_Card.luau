local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("UserInputService")
require(v1.Shared.Logic.ClassMenu)
local v_u_3 = require(v1.Shared.Config.RolesUi)
local v_u_4 = require(v1.Shared.Logic.DeckText)
local v_u_5 = require(v1.Shared.Config.Halftone)
local v_u_6 = require(v1.Shared.Logic.RolesLayout)
local v7 = require(v1.Shared.Config.Ui)
local v_u_8 = require(v1.Client.UI.Button)
local v_u_9 = require(v1.Client.UI.Create)
local v_u_10 = require(v1.Client.UI.Halftone)
local v_u_11 = require(v1.Client.UI.Press)
local v_u_12 = require(v1.Client.UI.Theme)
local v_u_13 = require(v1.Client.Input.Touches)
local v_u_14 = require(script.Parent.Art)
local v_u_15 = require(script.Parent.CoinChip)
local v_u_16 = require(script.Parent.Limited)
local v_u_17 = require(script.Parent.Premium)
local v_u_18 = require(script.Parent.Rarity)
local v_u_19 = require(script.Parent.Text)
local v_u_20 = {}
local v_u_21 = v_u_3.picker
local v_u_22 = v_u_3.menu.tile
local v_u_23 = v7.touchFeel.tapPx
local v_u_24 = v_u_12.Color.SootSoft
function v_u_20.padlock(p25, p26) -- name: padlock
	-- upvalues: (copy) v_u_9, (copy) v_u_12
	local v27 = (p25.AbsoluteSize.X > 0 and p25.AbsoluteSize.X or p25.Size.X.Offset) / 7
	local v28 = math.floor(v27)
	local v29 = math.max(2, v28)
	v_u_9.frame({
		["Name"] = "Shackle",
		["Position"] = nil,
		["Size"] = nil,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromScale(0.24, 0.02),
		["Size"] = UDim2.fromScale(0.52, 0.64),
		["Corner"] = UDim.new(0.5, 0),
		["Stroke"] = {
			["Color"] = p26,
			["Thickness"] = v29
		},
		["ZIndex"] = p25.ZIndex,
		["Parent"] = p25
	})
	local v30 = v_u_9.frame({
		["Name"] = "Body",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 3,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromScale(0.06, 0.42),
		["Size"] = UDim2.fromScale(0.88, 0.58),
		["BackgroundColor3"] = p26,
		["ZIndex"] = p25.ZIndex + 1,
		["Parent"] = p25
	})
	v_u_9.frame({
		["Name"] = "Keyhole",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(0.14, 0.36),
		["BackgroundColor3"] = v_u_12.Color.Soot,
		["ZIndex"] = p25.ZIndex + 2,
		["Parent"] = v30
	})
end
function v_u_20.bar(p31, p32, p33, p_u_34) -- name: bar
	-- upvalues: (copy) v_u_18, (copy) v_u_9, (copy) v_u_17, (copy) v_u_19, (copy) v_u_16, (copy) v_u_15, (copy) v_u_12
	local v35 = p33 * 1.12 + 0.5
	local v36 = math.floor(v35)
	local v_u_37 = v_u_18.bar(p31, p32)
	local v_u_38 = v_u_9.frame({
		["Name"] = "Price",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 4,
		["Visible"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_17.gold,
		["ZIndex"] = p32,
		["Parent"] = p31
	})
	local v_u_39 = v_u_9.frame({
		["Name"] = "Row",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["List"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["List"] = {
			["Dir"] = "Horizontal",
			["Gap"] = 4,
			["VAlign"] = "Center",
			["HAlign"] = "Center"
		},
		["ZIndex"] = p32 + 3,
		["Parent"] = p31
	})
	local v_u_40 = nil
	local v_u_41 = nil
	local v42 = v36 * 0.95
	local v_u_43 = math.floor(v42)
	local v_u_44 = v_u_19.label({
		["Name"] = "Words",
		["Parent"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_39,
		["Size"] = v36,
		["ZIndex"] = p32 + 3
	})
	v_u_44.LayoutOrder = 2
	if p_u_34 then
		v_u_44.AutomaticSize = Enum.AutomaticSize.None
		v_u_44.TextXAlignment = Enum.TextXAlignment.Center
		v_u_19.fit(v_u_44, v36, p_u_34.min, p_u_34.px)
	end
	return {
		["root"] = v_u_37.root,
		["words"] = v_u_44,
		["set"] = function(p45) -- name: set
			-- upvalues: (copy) v_u_37, (copy) v_u_38, (ref) v_u_41, (ref) v_u_16, (ref) v_u_17, (ref) v_u_40, (ref) v_u_15, (copy) v_u_39, (copy) v_u_43, (copy) v_u_44, (ref) v_u_12, (copy) p_u_34
			local v46 = Color3.fromHex(p45.color)
			v_u_37.root.Visible = not p45.price
			v_u_38.Visible = p45.price
			local v47 = p45.price
			if v47 then
				v47 = p45.limited == true
			end
			if v47 and v_u_41 == nil then
				v_u_41 = v_u_16.paint(v_u_38)
			elseif not v47 and v_u_41 ~= nil then
				v_u_41.destroy()
				v_u_41 = nil
				v_u_38.BackgroundColor3 = v_u_17.gold
			end
			v_u_37.set(p45.share, v46, p45.ready, p45.full, p45.limited)
			local v48 = v_u_40
			if p45.coin and v48 == nil then
				v48 = v_u_15.coin(v_u_39, v_u_43)
				v48.LayoutOrder = 1
				v_u_40 = v48
			end
			if v48 then
				v48.Visible = p45.coin
			end
			v_u_44.Text = p45.words
			local v49 = p45.price or (p45.ready or p45.full)
			local v50 = v_u_44
			local v51
			if v49 then
				v51 = v_u_12.Color.Soot
			else
				v51 = v_u_12.Color.Bone
			end
			v50.TextColor3 = v51
			v_u_44.TextStrokeColor3 = v_u_12.Color.ConstructInk
			v_u_44.TextStrokeTransparency = v49 and 1 or 0
			if p_u_34 then
				local v52 = not p45.coin and 0 or v_u_43 + 4
				v_u_44.Size = UDim2.new(1, -(v52 + 8), 1, 0)
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (copy) v_u_37, (ref) v_u_41, (copy) v_u_38, (copy) v_u_39
			v_u_37.destroy()
			local v53 = v_u_41
			v_u_41 = nil
			if v53 then
				v53.destroy()
			end
			v_u_38:Destroy()
			v_u_39:Destroy()
		end
	}
end
function v_u_20.new(p54, p_u_55, p_u_56, p_u_57, p_u_58, p59) -- name: new
	-- upvalues: (copy) v_u_6, (copy) v_u_9, (copy) v_u_24, (copy) v_u_12, (copy) v_u_3, (copy) v_u_10, (copy) v_u_5, (copy) v_u_22, (copy) v_u_20, (copy) v_u_19, (copy) v_u_18, (copy) v_u_17, (copy) v_u_16, (copy) v_u_21, (copy) v_u_14, (copy) v_u_4, (copy) v_u_23, (copy) v_u_2, (copy) v_u_11, (copy) v_u_8, (copy) v_u_13
	local v_u_60 = v_u_6.card(p_u_55)
	local v_u_61 = v_u_9.button({
		["Name"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Selectable"] = true,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["Name"] = p_u_56,
		["Position"] = UDim2.fromOffset(p_u_57.x, p_u_57.y),
		["Size"] = UDim2.fromOffset(p_u_57.w, p_u_57.h),
		["Parent"] = p54
	})
	local v_u_62 = v_u_9.frame({
		["Name"] = "Face",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 6,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_24,
		["Parent"] = v_u_61
	})
	local v63 = Instance.new("UIScale")
	v63.Parent = v_u_62
	local v_u_64 = Instance.new("UIStroke")
	v_u_64.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v_u_64.Color = v_u_12.Color.Line
	v_u_64.Thickness = v_u_3.deck.frame
	v_u_64.Parent = v_u_62
	local v_u_65 = v_u_10.mount(v_u_62, {
		["preset"] = "Card",
		["corner"] = 6,
		["transparency"] = nil,
		["budget"] = nil,
		["transparency"] = v_u_5.surfaces.pickerCard.alpha,
		["budget"] = v_u_5.surfaces.pickerCard.budget
	})
	local v_u_66 = v_u_9.frame({
		["Name"] = "ArtBox",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_60.art.x, v_u_60.art.y),
		["Size"] = UDim2.fromOffset(v_u_60.art.w, v_u_60.art.h),
		["Parent"] = v_u_62
	})
	local v67 = v_u_9.frame({
		["Name"] = "Well",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 8,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_60.well.x, v_u_60.well.y),
		["Size"] = UDim2.fromOffset(v_u_60.well.w, v_u_60.well.h),
		["Parent"] = v_u_62
	})
	local v_u_68 = v_u_9.frame({
		["Name"] = "Veil",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = 4,
		["Visible"] = false,
		["ZIndex"] = 8,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["BackgroundColor3"] = v_u_12.Color.Soot,
		["BackgroundTransparency"] = v_u_22.veil,
		["Parent"] = v67
	})
	local v_u_69 = v_u_9.frame({
		["Name"] = "Padlock",
		["Position"] = nil,
		["Size"] = nil,
		["Visible"] = false,
		["ZIndex"] = 9,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_60.lock.x - v_u_60.well.x, v_u_60.lock.y - v_u_60.well.y),
		["Size"] = UDim2.fromOffset(v_u_60.lock.w, v_u_60.lock.h),
		["Parent"] = v67
	})
	v_u_20.padlock(v_u_69, v_u_12.Color.Bone)
	local v_u_70 = Color3.new(1, 1, 1):Lerp(v_u_12.Color.Soot, v_u_22.dim)
	local v_u_71 = nil
	local v_u_72 = nil
	local v_u_73 = nil
	local v_u_74 = nil
	local v_u_75 = v_u_19.label({
		["Name"] = "RoleName",
		["Parent"] = nil,
		["Size"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = 5,
		["Parent"] = v_u_62,
		["Size"] = p_u_55.nameSize,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Position"] = UDim2.fromOffset(v_u_60.name.x, v_u_60.name.y),
		["Box"] = UDim2.fromOffset(v_u_60.name.w, v_u_60.name.h)
	})
	local v76 = v_u_19.fit
	local v77 = p_u_55.nameSize
	local v78 = p_u_55.nameSize * 0.8
	v76(v_u_75, v77, math.ceil(v78), p59)
	local v_u_79 = v_u_19.label({
		["Name"] = "Level",
		["Parent"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Position"] = nil,
		["Box"] = nil,
		["ZIndex"] = 5,
		["Parent"] = v_u_62,
		["Size"] = p_u_55.levelSize,
		["Color"] = v_u_12.Color.Ember,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Position"] = UDim2.fromOffset(v_u_60.level.x, v_u_60.level.y),
		["Box"] = UDim2.fromOffset(v_u_60.level.w, v_u_60.level.h)
	})
	local v80 = v_u_9.frame({
		["Name"] = "Bar",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = 6,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v_u_60.bar.x, v_u_60.bar.y),
		["Size"] = UDim2.fromOffset(v_u_60.bar.w, v_u_60.bar.h),
		["Parent"] = v_u_62
	})
	local v_u_81 = v_u_20.bar(v80, 6, p_u_55.bar.textSize)
	local v_u_82 = v_u_18.equipped(v_u_62, UDim2.fromOffset(v_u_60.mark.x, v_u_60.mark.y), v_u_60.mark.w)
	local v_u_83 = nil
	local v_u_84 = false
	local v_u_85 = false
	local v_u_86 = nil
	local v_u_87 = nil
	local function v_u_100() -- name: paint
		-- upvalues: (ref) v_u_83, (ref) v_u_24, (ref) v_u_17, (ref) v_u_3, (ref) v_u_74, (ref) v_u_16, (copy) v_u_62, (ref) v_u_85, (ref) v_u_21, (ref) v_u_84, (ref) v_u_72, (copy) v_u_64, (copy) v_u_82, (ref) v_u_71, (copy) v_u_70, (copy) v_u_68, (copy) v_u_65, (ref) v_u_12
		local v88 = v_u_83
		local v89
		if v88 == nil then
			v89 = false
		else
			v89 = v88.equipped
		end
		local v90
		if v88 == nil then
			v90 = false
		else
			v90 = v88.locked
		end
		local v91
		if v88 and v88.premium then
			v91 = v_u_24:Lerp(v_u_17.gold, v_u_3.premium.face)
		elseif v_u_74 == nil then
			v91 = v_u_24
		else
			v91 = v_u_24:Lerp(v_u_16.blue, v_u_3.limited.face)
		end
		local v92 = v_u_62
		if v89 or v_u_85 then
			v91 = v91:Lerp(Color3.new(1, 1, 1), v_u_21.lighten)
		elseif v_u_84 then
			v91 = v91:Lerp(Color3.new(1, 1, 1), v_u_21.lighten * 0.5)
		end
		v92.BackgroundColor3 = v91
		if v_u_72 == nil and (v_u_74 == nil and v88) then
			v_u_64.Color = Color3.fromHex(v88.color)
			v_u_64.Thickness = v_u_3.deck.frame
		end
		v_u_64.Transparency = 0
		v_u_82.Visible = v89
		local v93 = v_u_71
		if v93 then
			local v94 = v93.tint
			local v95
			if v90 then
				v95 = v_u_70
			else
				v95 = Color3.new(1, 1, 1)
			end
			v94(v95)
		end
		local v96 = v_u_68
		if v90 then
			local v97
			if v93 == nil then
				v97 = false
			else
				v97 = v93.loaded()
			end
			v90 = not v97
		end
		v96.Visible = v90
		local v98 = v_u_65.setColor
		local v99
		if v89 then
			v99 = v_u_12.Color.Ember
		elseif v88 and v88.premium then
			v99 = v_u_17.gold
		elseif v_u_74 == nil then
			if v88 then
				v99 = Color3.fromHex(v88.color)
			else
				v99 = v_u_12.Color.Ash
			end
		else
			v99 = v_u_16.blue
		end
		v98(v99)
	end
	local function v_u_118(p_u_101) -- name: dress
		-- upvalues: (ref) v_u_71, (ref) v_u_14, (copy) v_u_66, (copy) v_u_60, (ref) v_u_17, (ref) v_u_16, (ref) v_u_3, (ref) v_u_19, (copy) p_u_55, (ref) v_u_12, (copy) v_u_100, (ref) v_u_72, (copy) v_u_62, (copy) v_u_64, (ref) v_u_73, (ref) v_u_74, (copy) v_u_61, (ref) v_u_6, (copy) p_u_57, (copy) v_u_75
		if v_u_71 == nil then
			local v102
			if p_u_101.rarity == "LIMITED" then
				v102 = not p_u_101.premium
			else
				v102 = false
			end
			local v103 = v_u_14.new
			local v104 = v_u_66
			local v105 = {
				["image"] = nil,
				["size"] = nil,
				["height"] = nil,
				["glow"] = nil,
				["glowMiddle"] = nil,
				["glowShape"] = nil,
				["z"] = 3,
				["fallback"] = nil,
				["shown"] = nil,
				["image"] = p_u_101.art,
				["size"] = v_u_60.art.w,
				["height"] = v_u_60.art.h
			}
			local v106
			if p_u_101.premium then
				v106 = v_u_17.gold
			elseif v102 then
				v106 = v_u_16.rim
			else
				v106 = nil
			end
			v105.glow = v106
			local v107
			if v102 then
				v107 = v_u_16.middle
			else
				v107 = nil
			end
			v105.glowMiddle = v107
			local v108
			if v102 then
				v108 = v_u_3.limited.glow
			else
				v108 = nil
			end
			v105.glowShape = v108
			function v105.fallback(p109) -- name: fallback
				-- upvalues: (ref) v_u_19, (copy) p_u_101, (ref) p_u_55, (ref) v_u_12, (ref) v_u_60
				local v110 = v_u_19.emblem
				local v111 = p_u_101.icon
				local v112 = p_u_55.emblem
				local v113 = v_u_12.Color.Bone
				local v114 = p_u_101.name
				local v115 = v110(p109, v111, v112, v113, (string.sub(v114, 1, 1)))
				v115.root.ZIndex = p109.ZIndex
				local v116 = v_u_60.well.y + v_u_60.well.h / 2 - v_u_60.art.y
				v115.root.Position = UDim2.fromScale(0.5, v116 / v_u_60.art.h)
			end
			function v105.shown() -- name: shown
				-- upvalues: (ref) v_u_100
				v_u_100()
			end
			local v117 = v103(v104, v105)
			v_u_71 = v117
			if p_u_101.premium then
				v_u_72 = v_u_17.dress(v_u_62, v_u_64)
				v_u_73 = v_u_17.shine(v_u_62, 6)
			elseif v102 then
				v_u_74 = v_u_16.dress(v_u_62, v_u_64, {
					["corner"] = 6,
					["behind"] = nil,
					["parts"] = nil,
					["glow"] = nil,
					["words"] = nil,
					["behind"] = v_u_61,
					["parts"] = v_u_6.limited(p_u_57.w, p_u_57.h, p_u_55.gap, p_u_55.pop, v_u_60.name.y, p_u_55.tag),
					["glow"] = v117.glow,
					["words"] = { v_u_75 }
				})
			end
		else
			return
		end
	end
	local function v127(p119) -- name: set
		-- upvalues: (ref) v_u_83, (copy) v_u_118, (copy) v_u_75, (ref) v_u_12, (copy) v_u_79, (ref) v_u_16, (ref) v_u_87, (ref) v_u_86, (ref) v_u_4, (copy) v_u_69, (copy) v_u_81, (copy) v_u_100
		v_u_83 = p119
		v_u_118(p119)
		v_u_75.Text = p119.name
		local v120 = v_u_75
		local v121
		if p119.locked then
			v121 = v_u_12.Color.BoneDim
		else
			v121 = v_u_12.Color.Bone
		end
		v120.TextColor3 = v121
		local v122 = v_u_79
		local v123
		if p119.ends then
			v123 = v_u_16.blue
		elseif p119.locked then
			v123 = v_u_12.Color.BoneDim
		else
			v123 = v_u_12.Color.Ember
		end
		v122.TextColor3 = v123
		local v_u_124 = p119.ends
		if v_u_124 ~= v_u_87 then
			local v125 = v_u_86
			v_u_86 = nil
			v_u_87 = nil
			if v125 then
				v125()
			end
			if v_u_124 then
				v_u_87 = v_u_124
				v_u_86 = v_u_16.countdown(v_u_79, function(p126)
					-- upvalues: (ref) v_u_4, (copy) v_u_124
					return v_u_4.endsIn(v_u_124, p126, true)
				end)
			end
		end
		if v_u_124 == nil then
			v_u_79.Text = p119.sub
		end
		v_u_69.Visible = p119.locked
		v_u_81.set(p119.bar)
		v_u_100()
	end
	local v_u_128 = nil
	local v_u_129 = nil
	local v_u_130 = Vector2.zero
	local v_u_131 = false
	local function v132() -- name: holdEnd
		-- upvalues: (ref) v_u_128, (ref) v_u_129
		v_u_128 = nil
		v_u_129 = nil
	end
	local function v136(p133) -- name: holdStart
		-- upvalues: (ref) v_u_128, (ref) v_u_129, (ref) v_u_130, (ref) v_u_131, (copy) v_u_61, (copy) p_u_58, (copy) p_u_56
		local v134 = p133.UserInputType
		if v134 == Enum.UserInputType.Touch or v134 == Enum.UserInputType.MouseButton1 then
			v_u_128 = os.clock()
			v_u_129 = p133
			v_u_130 = Vector2.new(p133.Position.X, p133.Position.Y)
			v_u_131 = false
			local v_u_135 = v_u_128
			task.delay(0.5, function()
				-- upvalues: (ref) v_u_128, (copy) v_u_135, (ref) v_u_61, (ref) v_u_131, (ref) p_u_58, (ref) p_u_56
				if v_u_128 == v_u_135 and v_u_61.Parent ~= nil then
					v_u_131 = true
					p_u_58.open(p_u_56)
				end
			end)
		end
	end
	local function v140(p137) -- name: moved
		-- upvalues: (ref) v_u_129, (ref) v_u_128, (ref) v_u_130, (ref) v_u_23
		local v138 = v_u_129
		if v_u_128 ~= nil and v138 ~= nil then
			local v139
			if p137 == v138 then
				v139 = true
			elseif v138.UserInputType == Enum.UserInputType.MouseButton1 then
				v139 = p137.UserInputType == Enum.UserInputType.MouseMovement
			else
				v139 = false
			end
			if v139 and v_u_23 < (Vector2.new(p137.Position.X, p137.Position.Y) - v_u_130).Magnitude then
				v_u_128 = nil
				v_u_129 = nil
			end
		end
	end
	local v_u_141 = v_u_2.InputChanged:Connect(v140)
	v_u_61.InputBegan:Connect(v136)
	v_u_61.InputChanged:Connect(v140)
	v_u_61.InputEnded:Connect(v132)
	v_u_11.bind(v_u_61, v63, v_u_11.Held.Card, function(p142)
		-- upvalues: (ref) v_u_85, (copy) v_u_100
		v_u_85 = p142
		v_u_100()
	end)
	v_u_61.MouseEnter:Connect(function()
		-- upvalues: (ref) v_u_84, (copy) v_u_100, (ref) v_u_8
		v_u_84 = true
		v_u_100()
		v_u_8.hover()
	end)
	v_u_61.MouseLeave:Connect(function()
		-- upvalues: (ref) v_u_84, (ref) v_u_128, (ref) v_u_129, (copy) v_u_100
		v_u_84 = false
		v_u_128 = nil
		v_u_129 = nil
		v_u_100()
	end)
	v_u_61.SelectionGained:Connect(function()
		-- upvalues: (ref) v_u_84, (copy) v_u_100
		v_u_84 = true
		v_u_100()
	end)
	v_u_61.SelectionLost:Connect(function()
		-- upvalues: (ref) v_u_84, (copy) v_u_100
		v_u_84 = false
		v_u_100()
	end)
	local v_u_146 = v_u_13.activated(v_u_61, function(p143)
		-- upvalues: (ref) v_u_131, (ref) v_u_83, (copy) p_u_58, (copy) p_u_56
		if v_u_131 then
			v_u_131 = false
			return
		else
			local v144 = v_u_83
			local v145
			if p143 == nil then
				v145 = false
			else
				v145 = p143.KeyCode == Enum.KeyCode.ButtonA
			end
			if v145 and (v144 and v144.playable) then
				p_u_58.equip(p_u_56)
			else
				p_u_58.open(p_u_56)
			end
		end
	end)
	return {
		["id"] = p_u_56,
		["button"] = v_u_61,
		["set"] = v127,
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_83
			return v_u_83
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_86, (ref) v_u_128, (ref) v_u_129, (copy) v_u_141, (copy) v_u_146, (copy) v_u_81, (ref) v_u_73, (ref) v_u_72, (ref) v_u_71, (ref) v_u_74, (copy) v_u_61
			local v147 = v_u_86
			v_u_86 = nil
			if v147 then
				v147()
			end
			v_u_128 = nil
			v_u_129 = nil
			v_u_141:Disconnect()
			v_u_146()
			v_u_81.destroy()
			local v148 = v_u_73
			local v149 = v_u_72
			local v150 = v_u_71
			v_u_73 = nil
			v_u_72 = nil
			v_u_71 = nil
			if v148 then
				v148.destroy()
			end
			if v149 then
				v149.destroy()
			end
			if v150 then
				v150.destroy()
			end
			local v151 = v_u_74
			v_u_74 = nil
			if v151 then
				v151.destroy()
			end
			v_u_61:Destroy()
		end
	}
end
return v_u_20