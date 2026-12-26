local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Cards)
local v_u_3 = require(v1.Shared.Config.Halftone)
local v_u_4 = require(v1.Shared.Config.RolesUi)
local v_u_5 = require(v1.Shared.Logic.AfterLayout)
local v_u_6 = require(v1.Shared.Logic.AfterText)
local v_u_7 = require(v1.Shared.Logic.ChestUi)
local v_u_8 = require(v1.Shared.Util.Sandbox)
local v_u_9 = require(v1.Shared.Util.Signal)
local v_u_10 = require(v1.Shared.Util.Trove)
local v_u_11 = require(script.Parent.ChatHold)
local v_u_12 = require(script.Parent.ChestView)
local v_u_13 = require(v1.Client.UI.Create)
local v_u_14 = require(v1.Client.UI.Halftone)
local v_u_15 = require(v1.Client.UI.Motion)
local v_u_16 = require(v1.Client.Controllers.OpeningController)
local v_u_17 = require(v1.Client.Audio.Sfx)
local v_u_18 = require(v1.Client.Roles.Text)
local v_u_19 = require(v1.Client.UI.Theme)
local v_u_20 = require(v1.Client.Input.Touches)
local v21 = {}
local v_u_22 = v_u_2.ui.chest
local v_u_23 = v_u_22.tile
local v_u_24 = v_u_23.motion
local v_u_25 = nil
function v21.devState() -- name: devState
	-- upvalues: (ref) v_u_25, (copy) v_u_8
	local v26 = v_u_25
	if v_u_8.studio() and v26 then
		return v26()
	else
		return nil
	end
end
local v_u_27 = {
	["pending"] = true,
	["opened"] = true,
	["kept"] = true,
	["late"] = true
}
function v21.new(p28, p29) -- name: new
	-- upvalues: (copy) v_u_10, (copy) v_u_9, (copy) v_u_23, (copy) v_u_4, (copy) v_u_13, (copy) v_u_19, (copy) v_u_14, (copy) v_u_3, (copy) v_u_5, (copy) v_u_12, (copy) v_u_18, (copy) v_u_11, (copy) v_u_7, (copy) v_u_24, (copy) v_u_15, (copy) v_u_17, (copy) v_u_22, (copy) v_u_6, (copy) v_u_27, (copy) v_u_20, (copy) v_u_2, (copy) v_u_16, (ref) v_u_25
	local v_u_30 = p29.form
	local v_u_31 = v_u_10.new()
	local v_u_32 = p29.z or p28.ZIndex + 1
	local v_u_33 = v_u_9.new()
	local v34 = p29.short == true
	local v35 = v34 and 1 or 2
	local v36 = 0
	local v37 = 0
	local v_u_38, v39, v_u_40
	if v_u_30 == "big" then
		v_u_38 = p29.width or 204
		v39 = p29.icon
		if not v39 then
			local v41
			if v34 then
				v41 = v_u_23.big.iconShort
			else
				v41 = v_u_23.big.iconTall
			end
			local v42 = v_u_38 - 30
			v39 = math.min(v41, v42)
		end
		v36 = p29.name or (v34 and 26 or 30)
		v37 = p29.hint or (v34 and 20 or 22)
		v_u_40 = v39 + v_u_23.big.gap[v35] + v36 + v37
	elseif v_u_30 == "row" then
		v_u_38 = p29.width or v_u_4.panel.endWidth.min
		v_u_40 = v_u_4.panel.height
		v39 = v_u_23.row.icon
	else
		v_u_38 = p29.width or 236
		v_u_40 = v_u_23.key.height
		v39 = v_u_23.key.icon
	end
	local v_u_43 = v_u_13.frame({
		["Name"] = "ChestTile",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v_u_38, v_u_40),
		["ZIndex"] = v_u_32,
		["Parent"] = p28
	})
	v_u_31:Add(v_u_43)
	local v_u_44
	if v_u_30 == "big" then
		v_u_44 = nil
	else
		local v45 = v_u_13.frame
		local v46 = {
			["Name"] = "Plate",
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = nil,
			["Corner"] = nil,
			["Stroke"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["Size"] = UDim2.fromScale(1, 1),
			["BackgroundColor3"] = v_u_19.Color.Soot
		}
		local v47
		if v_u_30 == "row" then
			v47 = v_u_4.panel.alpha
		else
			v47 = v_u_19.Alpha.Panel
		end
		v46.BackgroundTransparency = v47
		v46.Corner = v_u_19.Size.Corner
		v46.Stroke = {
			["Color"] = nil,
			["Thickness"] = 1,
			["Transparency"] = 0.5,
			["Color"] = v_u_19.Color.BoneDim
		}
		v46.ZIndex = v_u_32
		v46.Parent = v_u_43
		v_u_44 = v45(v46)
	end
	local v_u_48
	if v_u_44 then
		v_u_48 = v_u_14.mount(v_u_44, {
			["preset"] = "Card",
			["corner"] = nil,
			["transparency"] = nil,
			["budget"] = nil,
			["corner"] = v_u_19.Size.Corner,
			["transparency"] = v_u_3.surfaces.chestTile.alpha,
			["budget"] = v_u_3.surfaces.chestTile.budget
		})
	else
		v_u_48 = nil
	end
	local v49, v50, v51
	if v_u_30 == "big" then
		v49 = Vector2.new((v_u_38 - v39) / 2, 0)
		v50 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v39 + v_u_23.big.gap[v35],
			["w"] = v_u_38,
			["h"] = v36
		}
		v51 = {
			["x"] = 0,
			["y"] = nil,
			["w"] = nil,
			["h"] = nil,
			["y"] = v50.y + v36,
			["w"] = v_u_38,
			["h"] = v37
		}
	elseif v_u_30 == "row" then
		local v52 = v_u_5.endTile(v_u_38, v_u_40, v39)
		v49 = Vector2.new(v52.icon.x, v52.icon.y)
		v50 = v52.name
		v51 = v52.hint
	else
		local v53 = (v_u_40 - v39) / 2
		v49 = Vector2.new(v53, v53)
		v51 = {
			["x"] = nil,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["x"] = v53 + v39 + 6,
			["w"] = v_u_38 - (v53 + v39 + 6) - 10,
			["h"] = v_u_40
		}
		v50 = {
			["x"] = 0,
			["y"] = 0,
			["w"] = 0,
			["h"] = 0
		}
	end
	local v_u_54 = v_u_13.frame({
		["Name"] = "IconGroup",
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Position"] = UDim2.fromOffset(v49.X, v49.Y),
		["Size"] = UDim2.fromOffset(v39, v39),
		["ZIndex"] = v_u_32 + 1,
		["Parent"] = v_u_43
	})
	local v_u_55 = v_u_13.frame({
		["Name"] = "Holder",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromScale(0.5, 0.5),
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v_u_32 + 1,
		["Parent"] = v_u_54
	})
	local v_u_56 = Instance.new("UIScale")
	v_u_56.Parent = v_u_55
	local v_u_57 = "worn"
	local v_u_58 = v_u_12.new(v_u_55, {
		["size"] = nil,
		["tier"] = nil,
		["z"] = nil,
		["still"] = true,
		["size"] = v39,
		["tier"] = v_u_57,
		["z"] = v_u_32 + 2
	})
	v_u_58.root.Size = UDim2.fromScale(1, 1)
	v_u_31:Add(function()
		-- upvalues: (copy) v_u_58
		v_u_58.destroy()
	end)
	local v59 = v_u_18.label
	local v60 = {
		["Name"] = "Name",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["XAlign"] = nil,
		["Parent"] = v_u_43,
		["Size"] = v_u_30 ~= "big" and 20 or v_u_23.big.nameSize[v35],
		["Box"] = UDim2.fromOffset(v50.w, v50.h),
		["ZIndex"] = v_u_32 + 2
	}
	local v61
	if v_u_30 == "big" then
		v61 = Enum.TextXAlignment.Center
	else
		v61 = Enum.TextXAlignment.Left
	end
	v60.XAlign = v61
	local v_u_62 = v59(v60)
	v_u_62.Position = UDim2.fromOffset(v50.x, v50.y)
	v_u_62.Visible = v_u_30 ~= "key"
	local v63
	if v_u_30 == "big" then
		v63 = v_u_23.big.hintSize[v35]
	else
		v63 = v_u_30 ~= "key" and 16 or v_u_23.key.textSize
	end
	local v64 = v_u_18.label
	local v65 = {
		["Name"] = "Hint",
		["Parent"] = nil,
		["Text"] = "",
		["Size"] = nil,
		["Font"] = nil,
		["Color"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["XAlign"] = nil,
		["Parent"] = v_u_43,
		["Size"] = v63,
		["Font"] = v_u_30 == "key" and "Heading" or "Body",
		["Color"] = v_u_19.Color.Bone,
		["Box"] = UDim2.fromOffset(v51.w, v51.h),
		["ZIndex"] = v_u_32 + 2
	}
	local v66
	if v_u_30 == "big" then
		v66 = Enum.TextXAlignment.Center
	else
		v66 = Enum.TextXAlignment.Left
	end
	v65.XAlign = v66
	local v_u_67 = v64(v65)
	v_u_67.Position = UDim2.fromOffset(v51.x, v51.y)
	v_u_18.fit(v_u_67, v63, 12)
	local v_u_68 = Instance.new("UIScale")
	v_u_68.Parent = v_u_67
	if v_u_30 ~= "big" then
		v_u_18.fit(v_u_62, 20, 14)
	end
	local v69 = v_u_18.label
	local v70 = {
		["Name"] = "Tick",
		["Parent"] = nil,
		["Text"] = "\226\156\147",
		["Size"] = nil,
		["Color"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_54
	}
	local v71 = v39 * 0.4
	v70.Size = math.floor(v71)
	v70.Color = v_u_19.Color.Bone
	v70.Box = UDim2.fromOffset(v39, v39)
	v70.ZIndex = v_u_32 + 6
	local v_u_72 = v69(v70)
	v_u_72.Visible = false
	local v_u_73 = v_u_13.button({
		["Name"] = "Target",
		["Text"] = "",
		["Size"] = nil,
		["BackgroundTransparency"] = 1,
		["AutoButtonColor"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v_u_32 + 7,
		["Parent"] = v_u_43
	})
	local v_u_74 = "sealing"
	local v_u_75 = 0
	local v_u_76 = true
	local v_u_77 = false
	local v_u_78 = false
	local v_u_79 = false
	local v_u_80 = {}
	local v_u_81 = {}
	local v_u_82 = 0
	local v_u_83 = false
	local v_u_84 = 0
	local function v_u_86() -- name: shown
		-- upvalues: (copy) v_u_43
		local v85 = v_u_43
		while v85 do
			if v85:IsA("LayerCollector") then
				return v85.Enabled ~= false
			end
			if v85:IsA("GuiObject") and not v85.Visible then
				return false
			end
			v85 = v85.Parent
		end
		return false
	end
	local function v_u_93() -- name: chatCheck
		-- upvalues: (ref) v_u_76, (ref) v_u_74, (copy) v_u_86, (ref) v_u_81, (ref) v_u_11, (copy) v_u_80, (copy) v_u_73, (ref) v_u_7
		if v_u_76 and (v_u_74 == "ready" and v_u_86()) then
			local v87 = v_u_73.AbsolutePosition
			local v88 = v_u_73.AbsoluteSize
			local v89 = {
				["x"] = v87.X,
				["y"] = v87.Y,
				["w"] = v88.X,
				["h"] = v88.Y
			}
			local v90 = not v_u_11.held(v_u_80) and {} or table.clone(v_u_81)
			local v91 = false
			for _, v92 in v_u_11.classes do
				if table.find(v90, v92) or not v_u_7.chatCovers(v_u_11.rect(v92), v89) then
					continue
				end
				table.insert(v90, v92)
				v91 = true
			end
			if v91 then
				v_u_81 = v90
				v_u_11.hide(v_u_80, v90)
			end
		else
			v_u_81 = {}
			v_u_11.release(v_u_80)
		end
	end
	local function v_u_100(p94) -- name: rise
		-- upvalues: (ref) v_u_17, (ref) v_u_22, (ref) v_u_7, (ref) v_u_13, (copy) v_u_32, (copy) v_u_54, (copy) v_u_31, (ref) v_u_15, (copy) v_u_56
		v_u_17.ui(v_u_22.sounds.rise)
		local v95 = v_u_7.look(p94)
		local v96 = v_u_13.frame
		local v97 = {
			["Name"] = "Ring",
			["AnchorPoint"] = nil,
			["Position"] = nil,
			["Size"] = nil,
			["Corner"] = nil,
			["Stroke"] = nil,
			["ZIndex"] = nil,
			["Parent"] = nil,
			["AnchorPoint"] = Vector2.new(0.5, 0.5),
			["Position"] = UDim2.fromScale(0.5, 0.5),
			["Size"] = UDim2.fromScale(0.6, 0.6),
			["Corner"] = UDim.new(0.5, 0),
			["Stroke"] = {
				["Color"] = nil,
				["Thickness"] = 3,
				["Color"] = Color3.fromHex(v95.color)
			},
			["ZIndex"] = v_u_32 + 5,
			["Parent"] = v_u_54
		}
		local v_u_98 = v96(v97)
		v_u_31:Add(v_u_98)
		v_u_15.to(v_u_98, v_u_22.rise.glowS, {
			["Size"] = UDim2.fromScale(v_u_22.rise.ring, v_u_22.rise.ring)
		})
		local v99 = v_u_98:FindFirstChildOfClass("UIStroke")
		if v99 then
			v_u_15.to(v99, v_u_22.rise.glowS, {
				["Transparency"] = 1
			})
		end
		v_u_31:Add(task.delay(v_u_22.rise.glowS, function()
			-- upvalues: (copy) v_u_98
			v_u_98:Destroy()
		end))
		v_u_56.Scale = 0.6
		v_u_15.to(v_u_56, v_u_22.rise.riseS, {
			["Scale"] = 1
		}, Enum.EasingStyle.Back)
	end
	local function v_u_104() -- name: words
		-- upvalues: (ref) v_u_7, (ref) v_u_57, (copy) v_u_62, (copy) v_u_48, (copy) v_u_67, (ref) v_u_6, (ref) v_u_74, (copy) v_u_30, (ref) v_u_19
		local v101 = v_u_7.look(v_u_57)
		v_u_62.Text = v101.name
		v_u_62.TextColor3 = Color3.fromHex(v101.color)
		if v_u_48 then
			v_u_48.setColor(Color3.fromHex(v101.color))
		end
		v_u_67.Text = v_u_6.tile(v_u_74, v_u_30)
		local v102 = v_u_67
		local v103
		if v_u_74 == "ready" then
			v103 = v_u_19.Color.Bone
		else
			v103 = v_u_19.Color.BoneDim
		end
		v102.TextColor3 = v103
	end
	local function v118(p105, p106) -- name: set
		-- upvalues: (ref) v_u_76, (ref) v_u_74, (ref) v_u_57, (ref) v_u_7, (copy) v_u_58, (ref) v_u_78, (ref) v_u_15, (copy) v_u_100, (ref) v_u_75, (ref) v_u_27, (ref) v_u_24, (copy) v_u_72, (ref) v_u_79, (ref) v_u_82, (copy) v_u_31, (copy) v_u_55, (ref) v_u_77, (ref) v_u_17, (ref) v_u_22, (ref) v_u_44, (ref) v_u_19, (copy) v_u_104, (copy) v_u_93
		if v_u_76 then
			local v107 = v_u_74
			v_u_74 = p105
			if p106 ~= v_u_57 then
				local v108 = v_u_7.rank(p106) > v_u_7.rank(v_u_57)
				v_u_57 = p106
				v_u_58.set(p106)
				if v108 and (v_u_78 and v_u_15.enabled()) then
					v_u_100(p106)
				end
			end
			v_u_75 = not v_u_27[p105] and 0 or v_u_24.fade
			v_u_58.setFade(v_u_75)
			v_u_58.setOpen(p105 == "opened")
			v_u_72.Visible = p105 == "opened"
			v_u_72.TextTransparency = v_u_75
			local v109 = v_u_58.glow
			if v109 then
				local v110
				if p105 == "pending" then
					v110 = false
				else
					v110 = not v_u_27[p105]
				end
				v109.Visible = v110
			end
			local v111 = p105 == "ready"
			if v111 then
				v111 = v_u_15.enabled()
			end
			if v111 ~= v_u_79 then
				v_u_79 = v111
				v_u_58.setIdle(v111)
				if v111 then
					v_u_82 = v_u_82 + 1
					local v_u_112 = v_u_82
					v_u_31:Add(task.spawn(function()
						-- upvalues: (ref) v_u_76, (ref) v_u_82, (copy) v_u_112, (ref) v_u_24, (ref) v_u_15, (ref) v_u_55
						while v_u_76 and v_u_82 == v_u_112 do
							task.wait(v_u_24.wiggleEveryS)
							if not v_u_76 or (v_u_82 ~= v_u_112 or not v_u_15.enabled()) then
								continue
							end
							local v113 = v_u_24.wiggleS / 4
							for _, v114 in {
								v_u_24.wiggleDeg,
								-v_u_24.wiggleDeg,
								v_u_24.wiggleDeg,
								0
							} do
								if not v_u_76 or v_u_82 ~= v_u_112 then
									break
								end
								v_u_15.to(v_u_55, v113, {
									["Rotation"] = v114
								}, Enum.EasingStyle.Sine)
								task.wait(v113)
							end
						end
					end))
				else
					v_u_82 = v_u_82 + 1
					v_u_55.Rotation = 0
				end
			end
			if p105 == "ready" and (v107 ~= "ready" and not v_u_77) then
				v_u_77 = true
				v_u_17.ui(v_u_22.sounds.bump)
			end
			local v115 = v_u_44
			local v116 = v115 and v115:FindFirstChildOfClass("UIStroke")
			if v116 then
				local v117
				if p105 == "ready" then
					v117 = Color3.fromHex(v_u_7.look(v_u_57).color)
				else
					v117 = v_u_19.Color.BoneDim
				end
				v116.Color = v117
			end
			v_u_104()
			v_u_93()
		end
	end
	local function v120() -- name: press
		-- upvalues: (ref) v_u_76, (ref) v_u_74, (copy) v_u_33
		if not v_u_76 then
			return false
		end
		local v119 = v_u_74 == "ready" and true or v_u_74 == "sealing"
		v_u_33:Fire()
		return v119
	end
	v_u_31:Add(v_u_20.activated(v_u_73, function()
		-- upvalues: (ref) v_u_76, (ref) v_u_74, (copy) v_u_33
		if v_u_76 then
			if v_u_74 ~= "ready" then
				local _ = v_u_74 == "sealing"
			end
			v_u_33:Fire()
		end
	end))
	v_u_31:Connect(v_u_43:GetPropertyChangedSignal("AbsolutePosition"), v_u_93)
	v_u_31:Connect(v_u_43:GetPropertyChangedSignal("AbsoluteSize"), v_u_93)
	v_u_31:Add(task.spawn(function()
		-- upvalues: (ref) v_u_76, (ref) v_u_23, (copy) v_u_93
		while v_u_76 do
			task.wait(v_u_23.chatPollS)
			v_u_93()
		end
	end))
	local function v121() -- name: drop
		-- upvalues: (ref) v_u_78, (ref) v_u_76, (ref) v_u_15, (ref) v_u_17, (ref) v_u_22, (copy) v_u_55, (ref) v_u_24, (copy) v_u_56
		if v_u_78 or not v_u_76 then
			return
		else
			v_u_78 = true
			if v_u_15.enabled() then
				v_u_17.ui(v_u_22.sounds.land or "ChestLand")
				v_u_55.Position = UDim2.new(0.5, 0, 0.5, -v_u_24.dropFrom)
				v_u_56.Scale = v_u_24.bounce
				v_u_15.to(v_u_55, v_u_24.dropS, {
					["Position"] = UDim2.fromScale(0.5, 0.5)
				}, Enum.EasingStyle.Back)
				v_u_15.to(v_u_56, v_u_24.dropS, {
					["Scale"] = 1
				}, Enum.EasingStyle.Back)
			end
		end
	end
	local v_u_122 = v_u_2.firstMatchTest.pulse
	local function v125(p123) -- name: setPulse
		-- upvalues: (ref) v_u_83, (ref) v_u_76, (ref) v_u_84, (copy) v_u_68, (copy) v_u_31, (ref) v_u_74, (ref) v_u_15, (copy) v_u_122
		if p123 == v_u_83 or not v_u_76 then
			return
		else
			v_u_83 = p123
			v_u_84 = v_u_84 + 1
			local v_u_124 = v_u_84
			v_u_68.Scale = 1
			if p123 then
				v_u_31:Add(task.spawn(function()
					-- upvalues: (ref) v_u_76, (ref) v_u_84, (copy) v_u_124, (ref) v_u_74, (ref) v_u_15, (ref) v_u_68, (ref) v_u_122
					while v_u_76 and v_u_84 == v_u_124 do
						if v_u_74 == "ready" and v_u_15.enabled() then
							v_u_15.to(v_u_68, v_u_122.swellS, {
								["Scale"] = v_u_122.scale
							}, Enum.EasingStyle.Sine)
							task.wait(v_u_122.swellS)
							if not v_u_76 or v_u_84 ~= v_u_124 then
								break
							end
							v_u_15.to(v_u_68, v_u_122.swellS, {
								["Scale"] = 1
							}, Enum.EasingStyle.Sine)
						end
						task.wait(v_u_122.periodS)
					end
				end))
			end
		end
	end
	local function v127(p126) -- name: openIt
		-- upvalues: (ref) v_u_16, (copy) v_u_58
		return v_u_16.open(p126, {
			["from"] = v_u_58.root
		})
	end
	v_u_104()
	v_u_25 = function()
		-- upvalues: (copy) v_u_30, (ref) v_u_74, (ref) v_u_57, (copy) v_u_67, (copy) v_u_62, (ref) v_u_75, (ref) v_u_79, (ref) v_u_78, (ref) v_u_83, (ref) v_u_11, (copy) v_u_80, (ref) v_u_81, (ref) v_u_38, (ref) v_u_40
		return {
			["form"] = v_u_30,
			["reward"] = v_u_74,
			["tier"] = v_u_57,
			["hint"] = v_u_67.Text,
			["name"] = v_u_62.Text,
			["faded"] = v_u_75,
			["idle"] = v_u_79,
			["dropped"] = v_u_78,
			["pulsing"] = v_u_83,
			["chat"] = not v_u_11.held(v_u_80) and {} or table.clone(v_u_81),
			["size"] = { v_u_38, v_u_40 }
		}
	end
	return {
		["root"] = v_u_43,
		["set"] = v118,
		["Pressed"] = v_u_33,
		["press"] = v120,
		["open"] = v127,
		["drop"] = v121,
		["setPulse"] = v125,
		["size"] = function() -- name: size
			-- upvalues: (ref) v_u_38, (ref) v_u_40
			return Vector2.new(v_u_38, v_u_40)
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_76, (ref) v_u_82, (ref) v_u_81, (ref) v_u_11, (copy) v_u_80, (copy) v_u_33, (copy) v_u_31
			if v_u_76 then
				v_u_76 = false
				v_u_82 = v_u_82 + 1
				v_u_81 = {}
				v_u_11.release(v_u_80)
				v_u_33:DisconnectAll()
				v_u_31:Clean()
			end
		end
	}
end
return v21