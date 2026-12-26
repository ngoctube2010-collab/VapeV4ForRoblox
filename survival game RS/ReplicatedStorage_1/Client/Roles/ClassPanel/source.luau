local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.RolesUi)
require(v1.Shared.Types.Roles)
local v_u_3 = require(v1.Shared.Logic.RolesText)
local v_u_4 = require(v1.Shared.Util.Trove)
local v_u_5 = require(v1.Client.UI.Button)
local v_u_6 = require(v1.Client.UI.Create)
local v_u_7 = require(v1.Client.UI.Motion)
local v_u_8 = require(v1.Client.Audio.Sfx)
local v_u_9 = require(v1.Client.UI.Theme)
local v_u_10 = require(v1.Client.Input.Touches)
local v_u_11 = require(script.Parent.Art)
local v_u_12 = require(script.Parent.Rarity)
local v_u_13 = require(script.Parent.Text)
local v_u_14 = require(v1.Shared.Logic.DeckText)
local v15 = {}
local v_u_16 = v_u_2.panel
local v_u_17 = Color3.fromHex(v_u_2.colors.special)
local v_u_18 = Color3.fromHex(v_u_2.colors.coin)
local v_u_19 = Color3.fromHex(v_u_2.premium.gold)
local function v_u_21(p20) -- name: drawn
	while p20 do
		if p20:IsA("LayerCollector") then
			return p20.Enabled
		end
		if p20:IsA("GuiObject") then
			if not p20.Visible then
				return false
			end
			if p20:IsA("CanvasGroup") and p20.GroupTransparency >= 0.5 then
				return false
			end
		end
		p20 = p20.Parent
	end
	return false
end
function v15.new(p22, p_u_23) -- name: new
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_16, (copy) v_u_9, (copy) v_u_13, (copy) v_u_18, (copy) v_u_11, (copy) v_u_19, (copy) v_u_5, (copy) v_u_17, (copy) v_u_14, (copy) v_u_3, (copy) v_u_12, (copy) v_u_2, (copy) v_u_8, (copy) v_u_7, (copy) v_u_10, (copy) v_u_21
	local v_u_24 = v_u_4.new()
	local v_u_25 = p_u_23.z or p22.ZIndex + 1
	local v_u_26 = p_u_23.width
	local v_u_27 = v_u_6.button({
		["Name"] = "ClassPanel",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Text"] = "",
		["Corner"] = 6,
		["Stroke"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v_u_26, v_u_16.height),
		["BackgroundColor3"] = v_u_9.Color.Soot,
		["BackgroundTransparency"] = v_u_16.alpha,
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1,
			["Mode"] = nil,
			["Color"] = v_u_9.Color.Line,
			["Mode"] = Enum.ApplyStrokeMode.Border
		},
		["ZIndex"] = v_u_25,
		["Parent"] = p22
	})
	v_u_24:Add(v_u_27)
	local v_u_28 = v_u_27:FindFirstChildOfClass("UIStroke")
	local v_u_29 = v_u_6.frame({
		["Name"] = "ArtBox",
		["AnchorPoint"] = nil,
		["Position"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(0.5, 0.5),
		["Position"] = UDim2.fromOffset(v_u_16.pad + v_u_16.art / 2, v_u_16.height / 2),
		["Size"] = UDim2.fromOffset(v_u_16.art, v_u_16.art),
		["ZIndex"] = v_u_25 + 1,
		["Parent"] = v_u_27
	})
	local v_u_30 = Instance.new("UIScale")
	v_u_30.Parent = v_u_29
	local v_u_31 = v_u_13.label({
		["Name"] = "Title",
		["Parent"] = nil,
		["Size"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_27,
		["Size"] = v_u_16.titleSize,
		["Box"] = UDim2.fromOffset(0, v_u_16.titleHeight),
		["ZIndex"] = v_u_25 + 1
	})
	v_u_13.fit(v_u_31, v_u_16.titleSize, 15)
	local v_u_32 = v_u_16.pad + v_u_16.titleHeight + v_u_16.rowGap
	local v_u_33 = v_u_6.frame({
		["Name"] = "Bar",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Corner"] = 4,
		["ClipsDescendants"] = true,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(0, v_u_16.bar),
		["BackgroundColor3"] = v_u_9.Color.ConstructInk,
		["BackgroundTransparency"] = v_u_16.track,
		["ZIndex"] = v_u_25 + 1,
		["Parent"] = v_u_27
	})
	local v_u_34 = v_u_6.frame({
		["Name"] = "Fill",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.15,
		["Corner"] = 4,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(0, 1),
		["BackgroundColor3"] = v_u_18,
		["ZIndex"] = v_u_25 + 2,
		["Parent"] = v_u_33
	})
	local v_u_35 = v_u_13.label({
		["Name"] = "Numbers",
		["Parent"] = nil,
		["Size"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_27,
		["Size"] = v_u_16.barSize,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromOffset(0, v_u_16.bar),
		["ZIndex"] = v_u_25 + 3
	})
	v_u_13.fit(v_u_35, v_u_16.barSize, v_u_16.barMin)
	v_u_35.TextStrokeTransparency = 0
	v_u_35.TextStrokeColor3 = v_u_9.Color.ConstructInk
	local v_u_36 = v_u_13.label({
		["Name"] = "Perk",
		["Parent"] = nil,
		["Size"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_27,
		["Size"] = v_u_16.perkSize,
		["Box"] = UDim2.fromOffset(0, v_u_16.perkHeight),
		["ZIndex"] = v_u_25 + 1
	})
	v_u_36.RichText = true
	v_u_36.TextTruncate = Enum.TextTruncate.AtEnd
	local v_u_37 = v_u_13.label({
		["Name"] = "Flash",
		["Parent"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["Visible"] = false,
		["ZIndex"] = nil,
		["Parent"] = v_u_27,
		["Size"] = v_u_16.burst.levelSize,
		["Color"] = v_u_18,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromOffset(0, v_u_16.height),
		["ZIndex"] = v_u_25 + 6
	})
	v_u_37.TextStrokeTransparency = 0.3
	v_u_37.TextStrokeColor3 = v_u_9.Color.ConstructInk
	local v_u_38 = v_u_6.frame({
		["Name"] = "KeyHolder",
		["AnchorPoint"] = nil,
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["AnchorPoint"] = Vector2.new(1, 0.5),
		["Size"] = UDim2.fromOffset(v_u_16.key.width, v_u_16.key.height),
		["ZIndex"] = v_u_25 + 1,
		["Parent"] = v_u_27
	})
	local v_u_39 = nil
	local v_u_40 = nil
	local v_u_41 = nil
	local v_u_42 = nil
	local v_u_43 = nil
	local v_u_44 = nil
	local v_u_45 = false
	local v_u_46 = true
	local function v_u_59(p_u_47) -- name: drawArt
		-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_11, (copy) v_u_29, (ref) v_u_16, (ref) v_u_19, (copy) v_u_25, (ref) v_u_13, (ref) v_u_9
		if v_u_40 ~= p_u_47.id or v_u_41 == nil then
			local v48 = v_u_41
			if v48 then
				v48.destroy()
			end
			v_u_40 = p_u_47.id
			local v49 = v_u_11.new
			local v50 = v_u_29
			local v51 = {
				["image"] = p_u_47.art,
				["size"] = v_u_16.art
			}
			local v52
			if p_u_47.premium then
				v52 = v_u_19
			else
				v52 = nil
			end
			v51.glow = v52
			v51.z = v_u_25 + 1
			function v51.fallback(p53) -- name: fallback
				-- upvalues: (ref) v_u_13, (copy) p_u_47, (ref) v_u_16, (ref) v_u_9
				local v54 = v_u_13.emblem
				local v55 = p_u_47.icon
				local v56 = v_u_16.emblem
				local v57 = v_u_9.Color.Bone
				local v58 = p_u_47.name
				v54(p53, v55, v56, v57, (string.sub(v58, 1, 1))).root.ZIndex = p53.ZIndex
			end
			v_u_41 = v49(v50, v51)
		end
	end
	local function v_u_69(p60) -- name: drawKey
		-- upvalues: (ref) v_u_44, (copy) v_u_38, (ref) v_u_42, (ref) v_u_43, (ref) v_u_5, (ref) v_u_39, (copy) p_u_23, (copy) v_u_25, (ref) v_u_16
		local v61 = p60.key
		v_u_44 = v61
		if v61 == nil then
			v_u_38.Visible = false
		else
			v_u_38.Visible = true
			local v62 = v61.enabled and "Primary" or "Default"
			if v_u_42 == nil or v_u_43 ~= v62 then
				local v63 = v_u_42
				if v63 then
					v63.destroy()
				end
				v_u_43 = v62
				local v67 = v_u_5.new(v_u_38, v61.label, function()
					-- upvalues: (ref) v_u_44, (ref) v_u_39, (ref) p_u_23
					local v64 = v_u_44
					local v65 = v_u_39
					if v64 and (v64.enabled and v65) then
						local v66 = p_u_23.touched
						if v66 then
							v66()
						end
						p_u_23.act(v64, v65.id)
					end
				end, {
					["style"] = v61.enabled and "Primary" or "Default"
				})
				v67.frame.Size = UDim2.fromScale(1, 1)
				v67.frame.ZIndex = v_u_25 + 2
				v67.button.TextSize = v_u_16.key.textSize
				v_u_42 = v67
			end
			local v68 = v_u_42
			v68.setLabel(v61.label)
			v68.setEnabled(v61.enabled)
		end
	end
	local v_u_70 = 0
	local function v_u_76(p71) -- name: drawPerk
		-- upvalues: (ref) v_u_70, (copy) v_u_36, (ref) v_u_17, (ref) v_u_9, (ref) v_u_46
		local v72 = p71.perk
		v_u_70 = v_u_70 + 1
		if v72 == nil then
			v_u_36.Visible = false
			return
		else
			v_u_36.Visible = true
			local v_u_73 = ("<font color=\"%*\">%*</font>"):format("#" .. v_u_17:ToHex(), v72.label)
			local v74
			if v72.line == "" or v72.line == v72.name then
				v74 = nil
			else
				v74 = v72.line
			end
			if v74 == nil then
				v_u_36.Text = v_u_73
			else
				v_u_36.TextTruncate = Enum.TextTruncate.None
				v_u_36.Text = ("%*  <font color=\"%*\">%*</font>"):format(v_u_73, "#" .. v_u_9.Color.BoneDim:ToHex(), v74)
				local v_u_75 = v_u_70
				task.defer(function()
					-- upvalues: (ref) v_u_46, (copy) v_u_75, (ref) v_u_70, (ref) v_u_36, (copy) v_u_73
					if v_u_46 and v_u_75 == v_u_70 then
						if not v_u_36.TextFits then
							v_u_36.Text = v_u_73
						end
						v_u_36.TextTruncate = Enum.TextTruncate.AtEnd
					end
				end)
			end
		end
	end
	local function v_u_82() -- name: layout
		-- upvalues: (ref) v_u_39, (ref) v_u_16, (ref) v_u_26, (copy) v_u_31, (copy) v_u_33, (copy) v_u_32, (copy) v_u_35, (copy) v_u_36, (copy) v_u_37, (copy) v_u_38
		local v77 = v_u_39
		local v78
		if v77 == nil then
			v78 = false
		else
			v78 = v77.key ~= nil
		end
		local v79 = v_u_16.pad + v_u_16.art + v_u_16.gap
		local v80 = v_u_26 - v_u_16.pad - (not v78 and 0 or v_u_16.key.width + v_u_16.gap) - v79
		local v81 = math.max(40, v80)
		v_u_31.Position = UDim2.fromOffset(v79, v_u_16.pad)
		v_u_31.Size = UDim2.fromOffset(v81, v_u_16.titleHeight)
		v_u_33.Position = UDim2.fromOffset(v79, v_u_32)
		v_u_33.Size = UDim2.fromOffset(v81, v_u_16.bar)
		v_u_35.Position = UDim2.fromOffset(v79, v_u_32)
		v_u_35.Size = UDim2.fromOffset(v81, v_u_16.bar)
		v_u_36.Position = UDim2.fromOffset(v79, v_u_32 + v_u_16.bar + v_u_16.rowGap)
		v_u_36.Size = UDim2.fromOffset(v81, v_u_16.perkHeight)
		v_u_37.Position = UDim2.fromOffset(v79, v_u_16.pad + v_u_16.titleHeight)
		v_u_37.Size = UDim2.fromOffset(v81, v_u_16.height - 2 * v_u_16.pad - v_u_16.titleHeight)
		v_u_38.Position = UDim2.new(1, -v_u_16.pad, 0.5, 0)
	end
	local function v_u_93() -- name: refresh
		-- upvalues: (ref) v_u_46, (copy) p_u_23, (copy) v_u_27, (ref) v_u_39, (ref) v_u_14, (ref) v_u_3, (copy) v_u_59, (copy) v_u_82, (ref) v_u_45, (copy) v_u_31, (ref) v_u_9, (copy) v_u_33, (copy) v_u_34, (ref) v_u_12, (ref) v_u_2, (ref) v_u_18, (copy) v_u_35, (copy) v_u_28, (copy) v_u_76, (copy) v_u_69, (copy) v_u_36
		if v_u_46 then
			local v83 = p_u_23.view()
			v_u_27.Visible = v83 ~= nil
			if v83 == nil then
				v_u_39 = nil
				return
			else
				local v84 = v_u_14.isCards(v83)
				local v85
				if v84 then
					v85 = v_u_14.panel(v83, nil, p_u_23.locked())
				else
					v85 = v_u_3.panel(v83, nil, p_u_23.locked())
				end
				v_u_39 = v85
				v_u_59(v85)
				v_u_82()
				if not v_u_45 then
					v_u_31.Text = v85.title
					v_u_31.TextColor3 = v_u_9.Color.Bone
				end
				local v86 = v85.state ~= "robux"
				v_u_33.Visible = v86
				v_u_34.Size = UDim2.fromScale(v85.share, 1)
				local v87 = v_u_34
				local v88
				if v84 then
					if v85.ready then
						v88 = v_u_9.Color.Ember
					else
						v88 = v_u_12.color(v_u_14.rarity(v85.id)):Lerp(v_u_9.Color.ConstructInk, v_u_2.deck.bar.dim)
					end
				else
					v88 = v_u_18
				end
				v87.BackgroundColor3 = v88
				v_u_35.Text = v85.progress
				local v89 = v_u_35
				local v90
				if v86 then
					v90 = v_u_9.Color.Bone
				else
					v90 = v_u_18
				end
				v89.TextColor3 = v90
				local v91 = v_u_28
				local v92
				if v85.ready then
					v92 = v_u_18
				else
					v92 = v_u_9.Color.Line
				end
				v91.Color = v92
				v_u_28.Thickness = v85.ready and 2 or 1
				v_u_76(v85)
				v_u_69(v85)
				if v_u_45 then
					v_u_33.Visible = false
					v_u_35.Visible = false
					v_u_36.Visible = false
				else
					v_u_35.Visible = true
				end
			end
		else
			return
		end
	end
	local function v104(p94) -- name: burst
		-- upvalues: (ref) v_u_39, (ref) v_u_46, (ref) v_u_3, (ref) v_u_8, (ref) v_u_2, (ref) v_u_45, (copy) v_u_37, (copy) v_u_31, (ref) v_u_17, (copy) v_u_33, (copy) v_u_35, (copy) v_u_36, (ref) v_u_16, (ref) v_u_7, (copy) v_u_30, (ref) v_u_6, (copy) v_u_29, (ref) v_u_18, (copy) v_u_25, (copy) v_u_27, (copy) v_u_24, (copy) v_u_93
		local v95 = v_u_39
		if v_u_46 and v95 ~= nil then
			local v96 = v_u_3.burst(v95.id, p94)
			local v97 = v_u_8.ui
			local v98
			if v96.unlock == nil then
				v98 = v_u_2.sounds.level
			else
				v98 = v_u_2.sounds.unlock
			end
			v97(v98)
			v_u_45 = true
			v_u_37.Text = v96.level
			v_u_37.Visible = true
			v_u_31.Text = v96.unlock or ""
			v_u_31.TextColor3 = v_u_17
			v_u_33.Visible = false
			v_u_35.Visible = false
			v_u_36.Visible = false
			local v_u_99 = v_u_16.burst
			if v_u_7.enabled() then
				v_u_7.to(v_u_30, v_u_99.swellS / 2, {
					["Scale"] = v_u_99.swell
				})
				task.delay(v_u_99.swellS / 2, function()
					-- upvalues: (ref) v_u_46, (ref) v_u_7, (ref) v_u_30, (copy) v_u_99
					if v_u_46 then
						v_u_7.to(v_u_30, v_u_99.swellS / 2, {
							["Scale"] = 1
						})
					end
				end)
				local v100 = v_u_6.frame
				local v101 = {
					["Name"] = "Ring",
					["AnchorPoint"] = nil,
					["Position"] = nil,
					["Size"] = nil,
					["Corner"] = nil,
					["Stroke"] = nil,
					["ZIndex"] = nil,
					["Parent"] = nil,
					["AnchorPoint"] = Vector2.new(0.5, 0.5),
					["Position"] = v_u_29.Position,
					["Size"] = UDim2.fromOffset(v_u_16.art * 0.6, v_u_16.art * 0.6),
					["Corner"] = UDim.new(0.5, 0),
					["Stroke"] = {
						["Color"] = v_u_18,
						["Thickness"] = v_u_99.thickness
					},
					["ZIndex"] = v_u_25 + 5,
					["Parent"] = v_u_27
				}
				local v_u_102 = v100(v101)
				v_u_24:Add(v_u_102)
				local v103 = v_u_102:FindFirstChildOfClass("UIStroke")
				v_u_7.to(v_u_102, v_u_99.ringS, {
					["Size"] = UDim2.fromOffset(v_u_99.ring, v_u_99.ring)
				})
				v_u_7.to(v103, v_u_99.ringS, {
					["Transparency"] = 1
				})
				task.delay(v_u_99.ringS + 0.05, function()
					-- upvalues: (copy) v_u_102
					v_u_102:Destroy()
				end)
				v_u_37.TextTransparency = 0
			end
			task.delay(v_u_99.holdS, function()
				-- upvalues: (ref) v_u_46, (ref) v_u_45, (ref) v_u_37, (ref) v_u_93
				if v_u_46 then
					v_u_45 = false
					v_u_37.Visible = false
					v_u_93()
				end
			end)
		end
	end
	v_u_24:Add(v_u_10.activated(v_u_27, function()
		-- upvalues: (copy) p_u_23, (ref) v_u_39
		local v105 = p_u_23.touched
		if v105 then
			v105()
		end
		local v106 = v_u_39
		if v106 then
			p_u_23.open(v106.id)
		end
	end))
	v_u_93()
	return {
		["root"] = v_u_27,
		["refresh"] = v_u_93,
		["setWidth"] = function(p107) -- name: setWidth
			-- upvalues: (ref) v_u_26, (copy) v_u_27, (ref) v_u_16, (copy) v_u_82, (ref) v_u_39, (copy) v_u_76
			if p107 ~= v_u_26 then
				v_u_26 = p107
				v_u_27.Size = UDim2.fromOffset(p107, v_u_16.height)
				v_u_82()
				local v108 = v_u_39
				if v108 then
					v_u_76(v108)
				end
			end
		end,
		["burst"] = v104,
		["words"] = function() -- name: words
			-- upvalues: (ref) v_u_39
			return v_u_39
		end,
		["showing"] = function() -- name: showing
			-- upvalues: (ref) v_u_46, (ref) v_u_39, (ref) v_u_21, (copy) v_u_27
			local v109 = v_u_46
			if v109 then
				if v_u_39 == nil then
					v109 = false
				else
					v109 = v_u_21(v_u_27)
				end
			end
			return v109
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_46, (ref) v_u_41, (ref) v_u_42, (copy) v_u_24
			v_u_46 = false
			local v110 = v_u_41
			v_u_41 = nil
			if v110 then
				v110.destroy()
			end
			local v111 = v_u_42
			v_u_42 = nil
			if v111 then
				v111.destroy()
			end
			v_u_24:Clean()
		end
	}
end
return v15