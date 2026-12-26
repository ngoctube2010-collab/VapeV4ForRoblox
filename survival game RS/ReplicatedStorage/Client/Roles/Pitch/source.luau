local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.RolesUi)
local v_u_3 = require(v1.Shared.Logic.MatchClass)
require(v1.Shared.Types.Roles)
local v_u_4 = require(v1.Shared.Logic.RolesText)
local v_u_5 = require(v1.Shared.Util.Sandbox)
local v_u_6 = require(v1.Shared.Util.Trove)
local v_u_7 = require(v1.Client.UI.Button)
local v_u_8 = require(v1.Client.UI.Create)
local v_u_9 = require(v1.Client.UI.Motion)
local v_u_10 = require(v1.Client.UI.Theme)
local v_u_11 = require(v1.Client.Input.Touches)
local v_u_12 = require(script.Parent.Art)
local v_u_13 = require(script.Parent.Premium)
local v_u_14 = require(script.Parent.Text)
local v_u_15 = require(v1.Shared.Logic.DeckText)
local v16 = {}
local v_u_17 = v_u_2.pitch
local v_u_18 = v_u_17.keys
local v_u_19 = v_u_17.chip
local v_u_20 = Color3.fromHex(v_u_2.colors.coin)
local function v_u_22(p21) -- name: drawn
	while p21 do
		if p21:IsA("LayerCollector") then
			return p21.Enabled
		end
		if p21:IsA("GuiObject") then
			if not p21.Visible then
				return false
			end
			if p21:IsA("CanvasGroup") and p21.GroupTransparency >= 0.5 then
				return false
			end
		end
		p21 = p21.Parent
	end
	return false
end
function v16.new(p23, p_u_24) -- name: new
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_17, (copy) v_u_10, (copy) v_u_14, (copy) v_u_19, (copy) v_u_12, (copy) v_u_13, (copy) v_u_7, (copy) v_u_18, (copy) v_u_15, (copy) v_u_4, (copy) v_u_5, (copy) v_u_2, (copy) v_u_3, (copy) v_u_20, (copy) v_u_9, (copy) v_u_11, (copy) v_u_22
	local v_u_25 = v_u_6.new()
	local v_u_26 = p_u_24.z or p23.ZIndex + 1
	local v_u_27 = v_u_8.button({
		["Name"] = "Pitch",
		["Size"] = nil,
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = nil,
		["Text"] = "",
		["Corner"] = 6,
		["Stroke"] = nil,
		["ClipsDescendants"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromOffset(v_u_17.width, v_u_17.height),
		["BackgroundColor3"] = v_u_10.Color.Soot,
		["BackgroundTransparency"] = v_u_17.alpha,
		["Stroke"] = {
			["Color"] = nil,
			["Thickness"] = 1,
			["Mode"] = nil,
			["Color"] = v_u_10.Color.Line,
			["Mode"] = Enum.ApplyStrokeMode.Border
		},
		["ZIndex"] = v_u_26,
		["Parent"] = p23
	})
	v_u_25:Add(v_u_27)
	local v_u_28 = v_u_27:FindFirstChildOfClass("UIStroke")
	local v_u_29 = v_u_8.frame({
		["Name"] = "ArtBox",
		["ZIndex"] = nil,
		["Parent"] = nil,
		["ZIndex"] = v_u_26 + 1,
		["Parent"] = v_u_27
	})
	local v_u_30 = v_u_14.label({
		["Name"] = "Title",
		["Parent"] = nil,
		["Size"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_27,
		["Size"] = v_u_17.titleSize,
		["Box"] = UDim2.fromOffset(0, v_u_17.titleHeight),
		["ZIndex"] = v_u_26 + 4
	})
	v_u_14.fit(v_u_30, v_u_17.titleSize, v_u_17.titleMin)
	local v_u_31 = v_u_14.label({
		["Name"] = "Line",
		["Parent"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_27,
		["Size"] = v_u_17.lineSize,
		["Color"] = v_u_10.Color.BoneDim,
		["Box"] = UDim2.fromOffset(0, v_u_17.lineHeight),
		["ZIndex"] = v_u_26 + 4
	})
	v_u_14.fit(v_u_31, v_u_17.lineSize, v_u_17.lineMin)
	v_u_31.TextTruncate = Enum.TextTruncate.AtEnd
	local v32 = v_u_8.frame
	local v33 = {
		["Name"] = "Yours",
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.4,
		["Corner"] = nil,
		["Stroke"] = nil,
		["Visible"] = false,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["BackgroundColor3"] = v_u_10.Color.Soot
	}
	local v34 = v_u_19.height / 2
	v33.Corner = math.floor(v34)
	v33.Stroke = {
		["Color"] = nil,
		["Thickness"] = 1,
		["Mode"] = nil,
		["Color"] = v_u_10.Color.Line,
		["Mode"] = Enum.ApplyStrokeMode.Border
	}
	v33.ZIndex = v_u_26 + 4
	v33.Parent = v_u_27
	local v_u_35 = v32(v33)
	local v_u_36 = Instance.new("UIScale")
	v_u_36.Parent = v_u_35
	local v_u_37 = v_u_14.label({
		["Name"] = "Label",
		["Parent"] = nil,
		["Text"] = nil,
		["Size"] = nil,
		["Color"] = nil,
		["XAlign"] = nil,
		["Box"] = nil,
		["ZIndex"] = nil,
		["Parent"] = v_u_35,
		["Text"] = v_u_17.text.yours,
		["Size"] = v_u_19.textSize,
		["Color"] = v_u_10.Color.BoneDim,
		["XAlign"] = Enum.TextXAlignment.Center,
		["Box"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v_u_26 + 5
	})
	local v_u_38 = v_u_8.frame({
		["Name"] = "Keys",
		["Size"] = nil,
		["ZIndex"] = nil,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["ZIndex"] = v_u_26 + 4,
		["Parent"] = v_u_27
	})
	local v_u_39 = p_u_24.facts
	local v_u_40 = nil
	local v_u_41 = nil
	local v_u_42 = nil
	local v_u_43 = nil
	local v_u_44 = nil
	local v_u_45 = ""
	local v_u_46 = 0
	local v_u_47 = nil
	local v_u_48 = nil
	local v_u_49 = true
	local function v_u_62(p_u_50) -- name: drawArt
		-- upvalues: (ref) v_u_41, (ref) v_u_12, (copy) v_u_29, (ref) v_u_17, (ref) v_u_13, (copy) v_u_26, (ref) v_u_14, (ref) v_u_10, (ref) v_u_42, (copy) v_u_27, (copy) v_u_28, (ref) v_u_43
		if v_u_41 == nil then
			local v51 = v_u_12.new
			local v52 = v_u_29
			local v53 = {
				["image"] = p_u_50.art,
				["size"] = v_u_17.art
			}
			local v54
			if p_u_50.premium then
				v54 = v_u_13.gold
			else
				v54 = nil
			end
			v53.glow = v54
			v53.z = v_u_26 + 1
			function v53.fallback(p55) -- name: fallback
				-- upvalues: (ref) v_u_14, (copy) p_u_50, (ref) v_u_17, (ref) v_u_10
				local v56 = v_u_14.emblem
				local v57 = p_u_50.icon
				local v58 = v_u_17.art * 0.7
				local v59 = math.floor(v58)
				local v60 = v_u_10.Color.Bone
				local v61 = p_u_50.name
				v56(p55, v57, v59, v60, (string.sub(v61, 1, 1))).root.ZIndex = p55.ZIndex
			end
			v_u_41 = v51(v52, v53)
			if p_u_50.premium then
				v_u_42 = v_u_13.dress(v_u_27, v_u_28)
				v_u_43 = v_u_13.shine(v_u_27, 6)
			end
		end
	end
	local v_u_63 = nil
	local function v_u_67() -- name: pressKey
		-- upvalues: (ref) v_u_40, (copy) p_u_24, (ref) v_u_46, (ref) v_u_17, (ref) v_u_47, (copy) v_u_25, (ref) v_u_63
		local v64 = v_u_40
		local v65
		if v64 then
			v65 = v64.key
		else
			v65 = nil
		end
		if v64 == nil or (v65 == nil or (not v65.enabled or v64.waiting)) then
			return false
		end
		local v66 = p_u_24.touched
		if v66 then
			v66()
		end
		if v65.kind ~= "coins" then
			v_u_46 = os.clock() + v_u_17.pendingS
			v_u_47 = v64.state
			v_u_25:Add(task.delay(v_u_17.pendingS + 0.05, function()
				-- upvalues: (ref) v_u_63
				v_u_63()
			end))
		end
		p_u_24.act(v65, v64.id)
		v_u_63()
		return true
	end
	local function v_u_84(p68, p69, p70) -- name: drawKey
		-- upvalues: (ref) v_u_45, (ref) v_u_44, (copy) v_u_38, (ref) v_u_8, (copy) v_u_26, (ref) v_u_17, (ref) v_u_7, (copy) v_u_67, (ref) v_u_14, (ref) v_u_18, (ref) v_u_10
		local v71 = not (p68 and p69) and "" or ("%*|%*|%*|%*|%*|%*|%*"):format(p68.kind, p68.label, p68.caption or "", p68.enabled, p70, p69.x, p69.w)
		if v71 == v_u_45 then
			return
		else
			v_u_45 = v71
			local v72 = v_u_44
			v_u_44 = nil
			if v72 then
				v72.destroy()
			end
			for _, v73 in v_u_38:GetChildren() do
				v73:Destroy()
			end
			if p68 ~= nil and p69 ~= nil then
				local v74 = v_u_8.frame({
					["Name"] = "Key",
					["ZIndex"] = nil,
					["Parent"] = nil,
					["ZIndex"] = v_u_26 + 5,
					["Parent"] = v_u_38
				})
				v74.Position = UDim2.fromOffset(p69.x, p69.y)
				v74.Size = UDim2.fromOffset(p69.w, p69.h)
				local v75
				if p70 then
					v75 = v_u_17.text.wait
				else
					v75 = p68.label
				end
				local v76 = v_u_7.new(v74, v75, function()
					-- upvalues: (ref) v_u_67
					v_u_67()
				end, {
					["style"] = p68.enabled and not p70 and "Primary" or "Default"
				})
				v76.frame.Size = UDim2.fromScale(1, 1)
				v76.frame.ZIndex = v_u_26 + 5
				local v77 = v76.setEnabled
				local v78 = p68.enabled
				if v78 then
					v78 = not p70
				end
				v77(v78)
				v_u_14.fit(v76.button, v_u_18.textSize, v_u_18.textMin)
				local v79 = p68.caption
				if v79 and not p70 then
					local v80 = Instance.new("UIPadding")
					v80.PaddingTop = UDim.new(0, v_u_18.captionSize + 4)
					v80.PaddingLeft = UDim.new(0, v_u_18.padX)
					v80.PaddingRight = UDim.new(0, v_u_18.padX)
					v80.Parent = v76.button
					local v81 = v_u_14.label
					local v82 = {
						["Name"] = "Caption",
						["Parent"] = nil,
						["Text"] = nil,
						["Size"] = nil,
						["Color"] = nil,
						["XAlign"] = nil,
						["Position"] = nil,
						["Box"] = nil,
						["ZIndex"] = nil,
						["Parent"] = v76.frame,
						["Text"] = v79,
						["Size"] = v_u_18.captionSize
					}
					local v83
					if p68.enabled then
						v83 = v_u_10.Color.Soot
					else
						v83 = v_u_10.Color.BoneDim
					end
					v82.Color = v83
					v82.XAlign = Enum.TextXAlignment.Center
					v82.Position = UDim2.fromOffset(0, 3)
					v82.Box = UDim2.new(1, 0, 0, v_u_18.captionSize + 2)
					v82.ZIndex = v_u_26 + 7
					v81(v82)
				end
				v_u_44 = v76
			end
		end
	end
	v_u_63 = function() -- name: refresh
		-- upvalues: (ref) v_u_49, (copy) p_u_24, (copy) v_u_27, (ref) v_u_40, (ref) v_u_15, (copy) v_u_39, (ref) v_u_4, (ref) v_u_5, (ref) v_u_2, (ref) v_u_46, (ref) v_u_47, (copy) v_u_62, (ref) v_u_3, (ref) v_u_17, (copy) v_u_29, (copy) v_u_30, (copy) v_u_31, (ref) v_u_20, (ref) v_u_10, (copy) v_u_84, (copy) v_u_35, (ref) v_u_48, (copy) v_u_37, (copy) v_u_36, (ref) v_u_9, (copy) v_u_25
		if v_u_49 then
			local v85 = p_u_24.view()
			v_u_27.Visible = v85 ~= nil
			if v85 == nil then
				v_u_40 = nil
			else
				local v86
				if v_u_15.isCards(v85) then
					v86 = v_u_15.pitch(v85, v_u_39, p_u_24.locked())
				else
					v86 = v_u_4.pitch(v85, v_u_39, p_u_24.locked())
				end
				local v87 = v86.key
				if v87 and (v87.kind == "crate" and v_u_5.live()) then
					local v88 = table.clone(v87)
					v88.label = v_u_2.deck.text.pitch.crateFree
					v86 = table.clone(v86)
					v86.key = v88
				end
				local v89 = v_u_46 > 0 and (os.clock() < v_u_46 and v86.state == v_u_47) and not v85.busy
				if v89 then
					v89 = v86.key ~= nil
				end
				if not v89 then
					v_u_46 = 0
				end
				v_u_62(v86)
				local v90 = v86.key
				local v91 = v_u_3.pitchBoxes
				local v92 = v_u_17.width
				local v93
				if v90 then
					v93 = {}
					local v94
					if v89 then
						v94 = v_u_17.text.wait
					else
						v94 = v90.label
					end
					v93.label = v94
					v93.caption = v90.caption
				else
					v93 = nil
				end
				local v95
				if v86.yours then
					v95 = v_u_17.text.yours
				else
					v95 = nil
				end
				local v96 = v91(v92, v93, v95)
				local v97 = v_u_29
				local v98 = v96.art
				v97.Position = UDim2.fromOffset(v98.x, v98.y)
				v97.Size = UDim2.fromOffset(v98.w, v98.h)
				local v99 = v_u_30
				local v100 = v96.title
				v99.Position = UDim2.fromOffset(v100.x, v100.y)
				v99.Size = UDim2.fromOffset(v100.w, v100.h)
				v_u_30.Text = v86.title
				local v101 = v_u_3.pitchLine(v86.lines, v96.line.w)
				local v102 = v86.lines[v101] or ""
				local v103 = v_u_31
				local v104 = v96.line
				v103.Position = UDim2.fromOffset(v104.x, v104.y)
				v103.Size = UDim2.fromOffset(v104.w, v104.h)
				v_u_31.Text = v102
				local v105 = v_u_31
				local v106
				if v86.line == "win" then
					v106 = v_u_20
				else
					v106 = v_u_10.Color.BoneDim
				end
				v105.TextColor3 = v106
				v_u_84(v90, v96.key, v89)
				local v107 = v96.chip
				v_u_35.Visible = v107 ~= nil
				if v107 then
					local v108 = v_u_35
					v108.Position = UDim2.fromOffset(v107.x, v107.y)
					v108.Size = UDim2.fromOffset(v107.w, v107.h)
				end
				if v86.yours and v_u_48 == false then
					v_u_37.TextColor3 = v_u_20
					v_u_36.Scale = 1.25
					v_u_9.to(v_u_36, v_u_10.Motion.Medium, {
						["Scale"] = 1
					})
					v_u_25:Add(task.delay(v_u_17.boughtS, function()
						-- upvalues: (ref) v_u_49, (ref) v_u_37, (ref) v_u_10
						if v_u_49 then
							v_u_37.TextColor3 = v_u_10.Color.BoneDim
						end
					end))
				elseif not v86.yours then
					v_u_37.TextColor3 = v_u_10.Color.BoneDim
				end
				v_u_48 = v86.yours
				local v109 = table.clone(v86)
				v109.shownLine = v102
				v109.waiting = v89
				v_u_40 = v109
			end
		else
			return
		end
	end
	v_u_25:Add(v_u_11.activated(v_u_27, function()
		-- upvalues: (copy) p_u_24, (ref) v_u_40
		local v110 = p_u_24.touched
		if v110 then
			v110()
		end
		local v111 = v_u_40
		if v111 then
			p_u_24.open(v111.id)
		end
	end))
	v_u_63()
	return {
		["root"] = v_u_27,
		["refresh"] = v_u_63,
		["words"] = function() -- name: words
			-- upvalues: (ref) v_u_40
			return v_u_40
		end,
		["ready"] = function() -- name: ready
			-- upvalues: (ref) v_u_40
			local v112 = v_u_40
			local v113
			if v112 then
				v113 = v112.key
			else
				v113 = nil
			end
			local v114
			if v113 == nil then
				v114 = false
			else
				v114 = v113.enabled
			end
			return v114
		end,
		["showing"] = function() -- name: showing
			-- upvalues: (ref) v_u_49, (ref) v_u_40, (ref) v_u_22, (copy) v_u_27
			local v115 = v_u_49
			if v115 then
				if v_u_40 == nil then
					v115 = false
				else
					v115 = v_u_22(v_u_27)
				end
			end
			return v115
		end,
		["press"] = v_u_67,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_49, (ref) v_u_44, (copy) v_u_38, (ref) v_u_41, (ref) v_u_43, (ref) v_u_42, (copy) v_u_25
			v_u_49 = false
			local v116 = v_u_44
			v_u_44 = nil
			if v116 then
				v116.destroy()
			end
			for _, v117 in v_u_38:GetChildren() do
				v117:Destroy()
			end
			local v118 = v_u_41
			v_u_41 = nil
			if v118 then
				v118.destroy()
			end
			local v119 = v_u_43
			v_u_43 = nil
			if v119 then
				v119.destroy()
			end
			local v120 = v_u_42
			v_u_42 = nil
			if v120 then
				v120.destroy()
			end
			v_u_25:Clean()
		end
	}
end
return v16