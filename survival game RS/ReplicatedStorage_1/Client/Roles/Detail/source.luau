local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Logic.ClassMenu)
local v_u_3 = require(v1.Shared.Config.RolesUi)
local v_u_4 = require(v1.Shared.Logic.DeckText)
local v_u_5 = require(v1.Shared.Logic.RolesLayout)
local v_u_6 = require(v1.Shared.Logic.RolesText)
local v_u_7 = require(v1.Shared.Util.Trove)
local v_u_8 = require(v1.Client.UI.Button)
local v_u_9 = require(v1.Client.UI.Create)
local v_u_10 = require(v1.Client.UI.Motion)
local v_u_11 = require(v1.Client.UI.Press)
local v_u_12 = require(v1.Client.UI.Theme)
local v_u_13 = require(v1.Client.Input.Touches)
local v_u_14 = require(script.Parent.Art)
local v_u_15 = require(script.Parent.Burst)
local v_u_16 = require(script.Parent.Card)
local v_u_17 = require(script.Parent.CoinChip)
local v_u_18 = require(script.Parent.DeckChip)
local v_u_19 = require(script.Parent.Limited)
local v_u_20 = require(script.Parent.Premium)
local v_u_21 = require(script.Parent.Rarity)
local v_u_22 = require(script.Parent.Text)
local v23 = {}
local v_u_24 = v_u_3.detail
local v_u_25 = v_u_22.specialColor
local function v_u_35(p26, p27, p_u_28) -- name: backKey
	-- upvalues: (copy) v_u_9, (copy) v_u_24, (copy) v_u_12, (copy) v_u_11, (copy) v_u_13
	local v29 = v_u_9.button({
		["Name"] = "Back",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["Selectable"] = true,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(p27.x, p27.y),
		["Size"] = UDim2.fromOffset(p27.w, p27.h),
		["ZIndex"] = p26.ZIndex + 6,
		["Parent"] = p26
	})
	local v_u_30 = v_u_9.frame({
		["Name"] = "Face",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.2,
		["Corner"] = nil,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromOffset(v_u_24.back.face, v_u_24.back.face),
		["BackgroundColor3"] = v_u_12.Color.Soot,
		["Corner"] = UDim.new(0.5, 0),
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1,
			["Color"] = v_u_12.Color.Line
		},
		["ZIndex"] = v29.ZIndex,
		["Parent"] = v29
	})
	for v31, v32 in { 45, -45 } do
		v_u_9.frame({
			["Name"] = nil,
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["Rotation"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Name"] = v31 == 1 and "Up" or "Down",
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.new(0.5, -2, 0.5, v31 == 1 and -4 or 4),
			["Size"] = UDim2.fromOffset(3, 12),
			["Rotation"] = v32,
			["BackgroundColor3"] = v_u_12.Color.Bone,
			["ZIndex"] = v29.ZIndex + 1,
			["Parent"] = v_u_30
		})
	end
	local v33 = Instance.new("UIScale")
	v33.Parent = v_u_30
	v_u_11.bind(v29, v33, v_u_11.Held.Key, function(p34)
		-- upvalues: (copy) v_u_30
		v_u_30.BackgroundTransparency = p34 and 0 or 0.2
	end)
	return v29, v_u_13.activated(v29, function()
		-- upvalues: (copy) p_u_28
		p_u_28()
	end)
end
local function v_u_61(p36, p37, p_u_38, p39, p_u_40, p41, p42, p43, p44) -- name: drawArt
	-- upvalues: (copy) v_u_9, (copy) v_u_12, (copy) v_u_3, (copy) v_u_14, (copy) v_u_20, (copy) v_u_19, (copy) v_u_22, (copy) v_u_5, (copy) v_u_21
	local v45 = v_u_9.frame({
		["Name"] = "ArtBox",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["Corner"] = 6,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(p39.x, p39.y),
		["Size"] = UDim2.fromOffset(p39.w, p39.h),
		["BackgroundColor3"] = v_u_12.Color.SootSoft,
		["ZIndex"] = p42,
		["Parent"] = p36
	})
	p37:Add(v45)
	local v46 = Instance.new("UIStroke")
	v46.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	v46.Color = Color3.fromHex(p_u_38.color)
	v46.Thickness = v_u_3.deck.frame
	v46.Parent = v45
	local v47
	if p_u_38.rarity == "LIMITED" then
		v47 = not p_u_38.premium
	else
		v47 = false
	end
	local v48 = v_u_14.new
	local v49 = {
		["image"] = p_u_38.art,
		["size"] = p39.w,
		["height"] = p39.h
	}
	local v50
	if p_u_38.premium then
		v50 = v_u_20.gold
	elseif v47 then
		v50 = v_u_19.rim
	else
		v50 = nil
	end
	v49.glow = v50
	local v51
	if v47 then
		v51 = v_u_19.middle
	else
		v51 = nil
	end
	v49.glowMiddle = v51
	local v52
	if v47 then
		v52 = v_u_3.limited.glow
	else
		v52 = nil
	end
	v49.glowShape = v52
	v49.z = p42 + 1
	function v49.fallback(p53) -- name: fallback
		-- upvalues: (ref) v_u_22, (copy) p_u_38, (copy) p_u_40, (ref) v_u_12
		local v54 = v_u_22.emblem
		local v55 = p_u_38.icon
		local v56 = p_u_40
		local v57 = v_u_12.Color.Bone
		local v58 = p_u_38.name
		v54(p53, v55, v56, v57, (string.sub(v58, 1, 1)))
	end
	local v59 = v48(v45, v49)
	p37:Add(v59.destroy)
	if p_u_38.premium then
		p37:Add(v_u_20.dress(v45, v46).destroy)
		p37:Add(v_u_20.shine(v45, 6).destroy)
	elseif v47 then
		p37:Add(v_u_19.dress(v45, v46, {
			["corner"] = 6,
			["behind"] = nil,
			["parts"] = nil,
			["glow"] = nil,
			["behind"] = p36,
			["parts"] = v_u_5.limited(p39.w, p39.h, p43, 0, p39.h, p41, p44),
			["glow"] = v59.glow
		}).destroy)
		return v45
	end
	local v60 = {
		["x"] = 6,
		["y"] = 6,
		["w"] = nil,
		["h"] = nil,
		["w"] = p41.width,
		["h"] = p41.height
	}
	if p_u_38.cards then
		v_u_21.tag(v45, v60, p41.textSize, p_u_38.rarity)
		return v45
	else
		if p_u_38.premium then
			v_u_20.tag(v45, v60, p41.textSize)
		end
		return v45
	end
end
function v23.new(p_u_62, p_u_63, p_u_64) -- name: new
	-- upvalues: (copy) v_u_24, (copy) v_u_3, (copy) v_u_9, (copy) v_u_12, (copy) v_u_5, (copy) v_u_17, (copy) v_u_7, (copy) v_u_2, (copy) v_u_19, (copy) v_u_35, (copy) v_u_61, (copy) v_u_22, (copy) v_u_16, (copy) v_u_25, (copy) v_u_4, (copy) v_u_8, (copy) v_u_18, (copy) v_u_10, (copy) v_u_15, (copy) v_u_6
	local v_u_65 = p_u_63.mode == "full"
	local v_u_66 = p_u_63.m
	local v_u_67
	if v_u_65 then
		v_u_67 = v_u_24.full
	else
		v_u_67 = v_u_24.compact
	end
	local v68 = v_u_3.picker.minPx
	local v69 = p_u_63.px
	local v70 = v68 / math.max(v69, 0.01)
	local v_u_71 = math.ceil(v70)
	local v72 = v_u_9.frame
	local v73 = {
		["Name"] = "Detail",
		["Position"] = nil,
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0,
		["ClipsDescendants"] = false,
		["Visible"] = false,
		["ZIndex"] = 6,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(0, not v_u_65 and 0 or v_u_66.titleBand)
	}
	local v74 = UDim2.fromOffset
	local v75 = p_u_63.width
	local v76
	if v_u_65 then
		v76 = p_u_63.height - v_u_66.titleBand
	else
		v76 = p_u_63.height
	end
	v73.Size = v74(v75, v76)
	v73.BackgroundColor3 = v_u_12.Color.Soot
	v73.Parent = p_u_62
	local v_u_77 = v72(v73)
	local v_u_78 = v_u_77.Position
	local v_u_79 = nil
	local v_u_80 = nil
	local v_u_81 = nil
	local v_u_82 = v_u_5.detail(p_u_63, 0)
	local v_u_83 = {}
	local v_u_84 = nil
	local v_u_85
	if v_u_65 then
		v_u_85 = nil
	else
		local v86 = v_u_5.detail(p_u_63, 0).band
		v_u_85 = v_u_17.new(v_u_77, {
			["textSize"] = v_u_66.coinSize,
			["height"] = v86.h,
			["tap"] = p_u_64.coins
		})
		v_u_85.root.AnchorPoint = Vector2.new(1, 0)
		v_u_85.root.Position = UDim2.new(1, -(v_u_3.picker.closeTarget + 8), 0, 0)
		v_u_85.root.ZIndex = v_u_77.ZIndex + 2
		v_u_85.root.Visible = false
	end
	local function v_u_143(p87) -- name: render
		-- upvalues: (ref) v_u_80, (copy) v_u_83, (ref) v_u_81, (ref) v_u_84, (ref) v_u_79, (copy) p_u_64, (ref) v_u_85, (ref) v_u_7, (ref) v_u_2, (ref) v_u_19, (ref) v_u_5, (copy) p_u_63, (ref) v_u_82, (copy) v_u_77, (ref) v_u_35, (copy) p_u_62, (ref) v_u_61, (copy) v_u_67, (copy) v_u_66, (copy) v_u_65, (ref) v_u_9, (ref) v_u_12, (ref) v_u_22, (copy) v_u_71, (ref) v_u_16, (ref) v_u_25, (ref) v_u_4, (ref) v_u_8, (ref) v_u_18, (ref) v_u_17
		local v88 = v_u_80
		if v88 then
			v88:Clean()
		end
		local v89 = v_u_83
		table.clear(v89)
		v_u_81 = nil
		v_u_84 = nil
		local v_u_90 = v_u_79
		local v91 = p_u_64.view()
		local v92 = v_u_85
		if v92 then
			local v93 = v92.root
			local v94
			if v_u_90 == nil then
				v94 = false
			else
				v94 = v91 ~= nil
			end
			v93.Visible = v94
		end
		if v_u_90 == nil or v91 == nil then
			v_u_80 = nil
		else
			local v95 = v_u_7.new()
			v_u_80 = v95
			local v96 = v_u_2.detail(v91, v_u_90, p_u_64.locked(), v_u_19.now())
			local v97 = v_u_5.detail(p_u_63, #v96.keys)
			v_u_82 = v97
			local v98 = v_u_77.ZIndex + 1
			local v99, v100 = v_u_35(p_u_62, v97.back, p_u_64.back)
			v99.ZIndex = v_u_77.ZIndex + 6
			v95:Add(v99)
			v95:Add(v100)
			v_u_84 = v99
			local v101
			if v96.rarity == "LIMITED" and not v96.premium then
				v101 = v_u_5.limitedDetail(p_u_63, v97)
			else
				v101 = nil
			end
			local v102 = v_u_61
			local v103 = v_u_77
			local v104
			if v101 then
				v104 = v101.box
			else
				v104 = v97.art
			end
			local v105 = v_u_67.emblem
			local v106 = v_u_66.tag
			local v107 = v98 + 1
			local v108
			if v101 then
				v108 = v101.room
			else
				local v109 = v_u_66.padding
				local v110 = v_u_67.gap
				v108 = math.min(v109, v110)
			end
			v_u_81 = v102(v103, v95, v96, v104, v105, v106, v107, v108, v97.art.w / v_u_66.card.width)
			local v111
			if v_u_65 then
				local v112 = v97.title
				v111 = v_u_9.frame({
					["Name"] = "NameRow",
					["Position"] = nil,
					["Size"] = nil,
					["List"] = nil,
					["ZIndex"] = nil,
					["Parent"] = nil,
					["Position"] = UDim2.fromOffset(v112.x, v112.y),
					["Size"] = UDim2.fromOffset(v112.w, v112.h),
					["List"] = {
						["Dir"] = "Horizontal",
						["Gap"] = 14,
						["VAlign"] = "Bottom"
					},
					["ZIndex"] = v98 + 1,
					["Parent"] = v_u_77
				})
			else
				local v113 = v97.band
				v111 = v_u_9.frame({
					["Name"] = "NameRow",
					["Position"] = nil,
					["Size"] = nil,
					["AutomaticSize"] = nil,
					["List"] = nil,
					["ZIndex"] = nil,
					["Parent"] = nil,
					["Position"] = UDim2.fromOffset(v97.back.x + v97.back.w + 8, 0),
					["Size"] = UDim2.fromOffset(0, v113.h),
					["AutomaticSize"] = Enum.AutomaticSize.X,
					["List"] = {
						["Dir"] = "Horizontal",
						["Gap"] = 10,
						["VAlign"] = "Center"
					},
					["ZIndex"] = v98 + 1,
					["Parent"] = v_u_77
				})
				v95:Add(v_u_9.frame({
					["Name"] = "BandRule",
					["Position"] = nil,
					["Size"] = nil,
					["BackgroundColor3"] = nil,
					["BackgroundTransparency"] = 0,
					["ZIndex"] = nil,
					["Parent"] = nil,
					["Position"] = UDim2.fromOffset(0, v113.h - 1),
					["Size"] = UDim2.new(1, 0, 0, 1),
					["BackgroundColor3"] = v_u_12.Color.Line,
					["ZIndex"] = v98,
					["Parent"] = v_u_77
				}))
			end
			v95:Add(v111)
			v_u_22.label({
				["Name"] = "RoleName",
				["Parent"] = nil,
				["Text"] = nil,
				["Size"] = nil,
				["ZIndex"] = nil,
				["Parent"] = v111,
				["Text"] = v96.name,
				["Size"] = v_u_67.nameSize,
				["ZIndex"] = v98 + 1
			}).LayoutOrder = 1
			local v114 = v_u_22.label
			local v115 = {
				["Name"] = "LevelLine",
				["Parent"] = nil,
				["Text"] = nil,
				["Size"] = nil,
				["Color"] = nil,
				["ZIndex"] = nil,
				["Parent"] = v111,
				["Text"] = v96.sub,
				["Size"] = v_u_67.levelSize
			}
			local v116
			if v96.locked then
				v116 = v_u_12.Color.BoneDim
			else
				v116 = v_u_12.Color.Ember
			end
			v115.Color = v116
			v115.ZIndex = v98 + 1
			v114(v115).LayoutOrder = 2
			if v_u_65 then
				local v117 = Instance.new("UIPadding")
				v117.PaddingBottom = UDim.new(0, 2)
				v117.Parent = v111
			end
			if v92 then
				v92.root.Visible = not v96.cards
				v92.set(v91.coins, not p87)
			end
			local v118 = v_u_22.label({
				["Name"] = "About",
				["Parent"] = nil,
				["Text"] = nil,
				["Size"] = nil,
				["Font"] = "Body",
				["Color"] = nil,
				["YAlign"] = nil,
				["Wrapped"] = true,
				["Position"] = nil,
				["Box"] = nil,
				["ZIndex"] = nil,
				["Parent"] = v_u_77,
				["Text"] = v96.about,
				["Size"] = v_u_67.aboutSize,
				["Color"] = v_u_12.Color.Bone,
				["YAlign"] = Enum.TextYAlignment.Top,
				["Position"] = UDim2.fromOffset(v97.about.x, v97.about.y),
				["Box"] = UDim2.fromOffset(v97.about.w, v97.about.h),
				["ZIndex"] = v98 + 1
			})
			v_u_22.fit(v118, v_u_67.aboutSize, v_u_71, p_u_63.px)
			v118.TextYAlignment = Enum.TextYAlignment.Top
			v95:Add(v118)
			local v119 = v96.caption
			if v119 then
				v95:Add(v_u_22.label({
					["Name"] = "Caption",
					["Parent"] = nil,
					["Text"] = nil,
					["Size"] = nil,
					["Color"] = nil,
					["Position"] = nil,
					["Box"] = nil,
					["ZIndex"] = nil,
					["Parent"] = v_u_77,
					["Text"] = v119,
					["Size"] = v_u_67.captionSize,
					["Color"] = v_u_12.Color.BoneDim,
					["Position"] = UDim2.fromOffset(v97.caption.x, v97.caption.y),
					["Box"] = UDim2.fromOffset(v97.caption.w, v97.caption.h),
					["ZIndex"] = v98 + 1
				}))
			end
			local v120 = v_u_9.frame({
				["Name"] = "Progress",
				["Position"] = nil,
				["Size"] = nil,
				["ZIndex"] = nil,
				["Parent"] = nil,
				["Position"] = UDim2.fromOffset(v97.progress.x, v97.progress.y),
				["Size"] = UDim2.fromOffset(v97.progress.w, v97.progress.h),
				["ZIndex"] = v98 + 1,
				["Parent"] = v_u_77
			})
			v95:Add(v120)
			local v121 = v_u_16.bar(v120, v98 + 1, v_u_67.bar.textSize, {
				["min"] = v_u_71,
				["px"] = p_u_63.px
			})
			v121.set(v96.bar)
			v95:Add(v121.destroy)
			local v122 = v_u_22.label
			local v123 = {
				["Name"] = "NextLine",
				["Parent"] = nil,
				["Text"] = nil,
				["Size"] = nil,
				["Color"] = nil,
				["Position"] = nil,
				["Box"] = nil,
				["ZIndex"] = nil,
				["Parent"] = v_u_77,
				["Text"] = v96.next,
				["Size"] = v_u_67.nextSize
			}
			local v124
			if v96.nextSpecial then
				v124 = v_u_25
			else
				v124 = v_u_12.Color.Bone
			end
			v123.Color = v124
			v123.Position = UDim2.fromOffset(v97.next.x, v97.next.y)
			v123.Box = UDim2.fromOffset(v97.next.w, v97.next.h)
			v123.ZIndex = v98 + 1
			local v125 = v122(v123)
			v_u_22.fit(v125, v_u_67.nextSize, v_u_71, p_u_63.px)
			v95:Add(v125)
			local v_u_126 = v96.ends
			if v_u_126 then
				v125.TextColor3 = v_u_19.blue
				v95:Add(v_u_19.countdown(v125, function(p127)
					-- upvalues: (ref) v_u_4, (copy) v_u_126
					return v_u_4.endsIn(v_u_126, p127)
				end))
			end
			for v128, v_u_129 in v96.keys do
				local v130 = v97.keys[v128]
				local v131 = v_u_129.enabled
				if v131 then
					v131 = v_u_129.primary or v_u_129.kind == "equip"
				end
				local v132 = v_u_8.new(v_u_77, v_u_129.label, function()
					-- upvalues: (ref) p_u_64, (copy) v_u_129, (copy) v_u_90
					p_u_64.act(v_u_129, v_u_90)
				end, {
					["style"] = v131 and "Primary" or "Default"
				})
				v132.frame.Name = ("Key%*"):format(v128)
				v132.frame.Position = UDim2.fromOffset(v130.x, v130.y)
				v132.frame.Size = UDim2.fromOffset(v130.w, v130.h)
				v132.frame.ZIndex = v98 + 2
				v132.button.TextSize = v_u_67.key.textSize
				v132.setEnabled(v_u_129.enabled)
				if v_u_129.coin then
					local v133 = v_u_67.key.textSize * 1.05
					local v134 = math.floor(v133)
					local v135 = v_u_18.keyRoom(v132.button, v134)
					local v136 = v_u_17.coin(v132.button, v134)
					v136.AnchorPoint = Vector2.new(0, 0.5)
					v136.Position = UDim2.new(0, v135, 0.5, 0)
					v136.ZIndex = v132.button.ZIndex + 1
				elseif v_u_129.kind == "coins" and v96.cards then
					local v137 = v_u_67.key.textSize * 1.4
					local v138 = math.floor(v137)
					local v139 = v_u_18.keyRoom(v132.button, v138)
					local v140 = v_u_18.glyph(v132.button, v138)
					v140.AnchorPoint = Vector2.new(0, 0.5)
					v140.Position = UDim2.new(0, v139, 0.5, 0)
				end
				v_u_22.fit(v132.button, v_u_67.key.textSize, v_u_71, p_u_63.px)
				v95:Add(v132.destroy)
				local v141 = v_u_83
				local v142 = {
					["label"] = v_u_129.label,
					["enabled"] = v_u_129.enabled,
					["button"] = v132
				}
				table.insert(v141, v142)
			end
		end
	end
	return {
		["frame"] = v_u_77,
		["show"] = function(p144) -- name: show
			-- upvalues: (ref) v_u_79, (copy) v_u_143, (copy) v_u_77, (ref) v_u_10, (copy) v_u_78, (ref) v_u_24, (copy) p_u_64
			local v145 = v_u_79
			v_u_79 = p144
			v_u_143()
			if not v_u_77.Visible or v145 ~= p144 then
				v_u_77.Visible = true
				if v_u_10.enabled() then
					v_u_77.Position = v_u_78 + UDim2.fromOffset(v_u_24.slideFrom, 0)
					local v146 = {
						["Position"] = v_u_78
					}
					v_u_10.to(v_u_77, v_u_24.slideS, v146, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
				else
					v_u_77.Position = v_u_78
				end
			end
			local v147 = p_u_64.shownChanged
			if v147 then
				v147(true)
			end
		end,
		["hide"] = function() -- name: hide
			-- upvalues: (ref) v_u_79, (copy) v_u_77, (copy) v_u_143, (copy) p_u_64
			v_u_79 = nil
			v_u_77.Visible = false
			v_u_143()
			local v148 = p_u_64.shownChanged
			if v148 then
				v148(false)
			end
		end,
		["shown"] = function() -- name: shown
			-- upvalues: (ref) v_u_79
			return v_u_79
		end,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_79, (copy) v_u_143
			if v_u_79 then
				v_u_143(true)
			end
		end,
		["burst"] = function(p149) -- name: burst
			-- upvalues: (ref) v_u_79, (ref) v_u_81, (ref) v_u_82, (ref) v_u_15, (copy) v_u_77, (ref) v_u_6, (ref) v_u_5, (copy) p_u_63
			local v150 = v_u_79
			local v151 = v_u_81
			if v150 ~= nil and v151 ~= nil then
				local v_u_152 = v_u_82
				v_u_15.play(v151, v_u_77, v_u_6.burst(v150, p149), function(p153, p154)
					-- upvalues: (ref) v_u_5, (ref) p_u_63, (copy) v_u_152
					return v_u_5.burst(p_u_63, v_u_152, p153, p154)
				end)
			end
		end,
		["keys"] = function() -- name: keys
			-- upvalues: (copy) v_u_83
			local v155 = {}
			for _, v156 in v_u_83 do
				local v157 = {
					["label"] = v156.label,
					["enabled"] = v156.enabled
				}
				table.insert(v155, v157)
			end
			return v155
		end,
		["backButton"] = function() -- name: backButton
			-- upvalues: (ref) v_u_84
			return v_u_84
		end,
		["firstKey"] = function() -- name: firstKey
			-- upvalues: (copy) v_u_83, (ref) v_u_84
			for _, v158 in v_u_83 do
				if not v158.enabled then
					continue
				end
				return v158.button.frame
			end
			local v159 = v_u_83[1]
			if v159 then
				return v159.button.frame
			else
				return v_u_84
			end
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_80, (ref) v_u_85, (copy) v_u_77
			local v160 = v_u_80
			v_u_80 = nil
			if v160 then
				v160:Clean()
			end
			local v161 = v_u_85
			v_u_85 = nil
			if v161 then
				v161.destroy()
			end
			v_u_77:Destroy()
		end
	}
end
return v23