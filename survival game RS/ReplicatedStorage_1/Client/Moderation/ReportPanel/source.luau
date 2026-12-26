local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Shared.Logic.ModCommand)
local v_u_4 = require(v1.Shared.Logic.ModLayout)
require(v1.Shared.Types.Moderation)
local v_u_5 = require(v1.Shared.Util.Trove)
local v_u_6 = require(v1.Client.UI.Button)
local v_u_7 = require(v1.Client.UI.Create)
local v_u_8 = require(v1.Client.Audio.Sfx)
local v_u_9 = require(v1.Client.UI.Theme)
local v_u_10 = require(v1.Client.Input.Touches)
local v_u_11 = require(script.Parent.Parts)
local v12 = {}
local v_u_13 = v_u_2.ui
local v_u_14 = v_u_13.report
local v_u_15 = v_u_2.words.report
local v_u_16 = nil
function v12.current() -- name: current
	-- upvalues: (ref) v_u_16
	return v_u_16
end
function v12.open(p17, p_u_18) -- name: open
	-- upvalues: (ref) v_u_16, (copy) v_u_5, (copy) v_u_8, (copy) v_u_11, (copy) v_u_4, (copy) v_u_13, (copy) v_u_9, (copy) v_u_15, (copy) v_u_7, (copy) v_u_14, (copy) v_u_6, (copy) v_u_10, (copy) v_u_3, (copy) v_u_2
	local v19 = v_u_16
	if v19 then
		v19.close()
	end
	local v_u_20 = v_u_5.new()
	local v_u_21 = false
	local v_u_22 = nil
	local v_u_23 = p17 and "why" or "who"
	local v_u_24 = p17
	local v_u_25 = p17 == nil
	local v_u_26 = nil
	local v_u_27 = nil
	local v_u_28 = false
	local v_u_29 = {}
	local v_u_30 = {}
	local function v32() -- name: close
		-- upvalues: (ref) v_u_21, (ref) v_u_16, (ref) v_u_22, (copy) v_u_20, (ref) v_u_8, (copy) p_u_18
		if not v_u_21 then
			v_u_21 = true
			if v_u_16 == v_u_22 then
				v_u_16 = nil
			end
			v_u_20:Clean()
			v_u_8.ui("UiClose")
			local v31 = p_u_18.closed
			if v31 then
				v31()
			end
		end
	end
	local v_u_33 = v_u_11.screen()
	local v_u_34 = v_u_4.report(v_u_33, v_u_23, v_u_25)
	local v_u_35 = v_u_11.modal("ModReport", v_u_13.z.report, {
		["color"] = v_u_9.Color.Soot,
		["alpha"] = v_u_13.dim
	}, v32)
	v_u_20:Add(function()
		-- upvalues: (copy) v_u_35
		v_u_35.trove:Clean()
	end)
	local v_u_36 = v_u_11.sheet(v_u_35, v_u_34, "ReportPanel")
	local v_u_37 = v_u_20:Extend()
	local v_u_38 = v_u_11.label(v_u_36.panel, "Title", v_u_34.parts.title, "", "Title", v_u_13.titleMax)
	v_u_38.TextScaled = true
	local v39 = Instance.new("UITextSizeConstraint")
	v39.MinTextSize = v_u_34.texts.title
	local v40 = v_u_13.titleMax
	local v41 = v_u_34.texts.title
	v39.MaxTextSize = math.max(v40, v41)
	v39.Parent = v_u_38
	local v42 = v_u_11.key(v_u_36.panel, "X", v32)
	v42.button.Name = "Close"
	v_u_11.place(v42.button, v_u_34.parts.close)
	v42.button.TextSize = v_u_34.texts.key
	local v_u_43 = nil
	local function v_u_50(p_u_44) -- name: send
		-- upvalues: (ref) v_u_24, (ref) v_u_28, (ref) v_u_21, (copy) v_u_29, (ref) v_u_8, (copy) p_u_18, (ref) v_u_16, (ref) v_u_22, (copy) v_u_20
		local v_u_45 = v_u_24
		if not v_u_28 and (not v_u_21 and v_u_45 ~= nil) then
			v_u_28 = true
			for _, v46 in v_u_29 do
				v46.setEnabled(false)
			end
			v_u_8.ui("UiClick")
			task.spawn(function()
				-- upvalues: (ref) p_u_18, (copy) v_u_45, (copy) p_u_44, (ref) v_u_21, (ref) v_u_16, (ref) v_u_22, (ref) v_u_20, (ref) v_u_8
				local v47, v48 = p_u_18.report(v_u_45.subject, p_u_44, v_u_45.from)
				if not v_u_21 then
					if not v_u_21 then
						v_u_21 = true
						if v_u_16 == v_u_22 then
							v_u_16 = nil
						end
						v_u_20:Clean()
						v_u_8.ui("UiClose")
						local v49 = p_u_18.closed
						if v49 then
							v49()
						end
					end
					p_u_18.answer(v47, v48)
				end
			end)
		end
	end
	local function v_u_54(p51) -- name: pick
		-- upvalues: (ref) v_u_26, (ref) v_u_21, (ref) v_u_8, (ref) v_u_24, (ref) v_u_23, (ref) v_u_43
		local v52 = v_u_26
		local v53
		if v52 then
			v53 = v52[p51]
		else
			v53 = nil
		end
		if v53 ~= nil and not v_u_21 then
			v_u_8.ui("UiClick")
			v_u_24 = {
				["subject"] = nil,
				["name"] = nil,
				["from"] = "settings",
				["subject"] = v53.ref,
				["name"] = v53.name
			}
			v_u_23 = "why"
			v_u_43()
		end
	end
	local function v_u_65() -- name: whoStep
		-- upvalues: (ref) v_u_34, (ref) v_u_4, (copy) v_u_33, (copy) v_u_25, (copy) v_u_38, (ref) v_u_15, (ref) v_u_7, (ref) v_u_9, (ref) v_u_14, (copy) v_u_36, (ref) v_u_11, (copy) v_u_37, (copy) v_u_30, (ref) v_u_26, (ref) v_u_27, (ref) v_u_6, (ref) v_u_13, (ref) v_u_10, (copy) v_u_54
		v_u_34 = v_u_4.report(v_u_33, "who", v_u_25)
		v_u_38.Text = v_u_15.who
		local v55 = v_u_7.scroll({
			["Name"] = "Who",
			["BackgroundTransparency"] = 1,
			["ScrollBarThickness"] = 6,
			["ScrollBarImageColor3"] = nil,
			["ScrollBarImageTransparency"] = 0.45,
			["ScrollingDirection"] = nil,
			["AutomaticCanvasSize"] = nil,
			["CanvasSize"] = nil,
			["VerticalScrollBarInset"] = nil,
			["List"] = nil,
			["ZIndex"] = 3,
			["Parent"] = nil,
			["ScrollBarImageColor3"] = v_u_9.Color.Bone,
			["ScrollingDirection"] = Enum.ScrollingDirection.Y,
			["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
			["CanvasSize"] = UDim2.new(),
			["VerticalScrollBarInset"] = Enum.ScrollBarInset.ScrollBar,
			["List"] = {
				["Dir"] = "Vertical",
				["Gap"] = nil,
				["Gap"] = v_u_14.rowGap
			},
			["Parent"] = v_u_36.panel
		})
		v_u_11.place(v55, v_u_34.parts.list)
		v_u_37:Add(v55)
		local v56 = v_u_30
		table.clear(v56)
		local v57 = v_u_26
		if v57 == nil or #v57 == 0 then
			local v58 = v_u_27
			if not v58 then
				if v57 then
					v58 = v_u_15.empty
				else
					v58 = v_u_15.loading
				end
			end
			v_u_11.label(v55, "Note", {
				["x"] = 0,
				["y"] = 0,
				["w"] = nil,
				["h"] = nil,
				["w"] = v_u_34.parts.list.w,
				["h"] = v_u_34.parts.row.h
			}, v58, "Label", v_u_34.texts.key, v_u_9.Color.BoneDim, Enum.TextXAlignment.Center).Size = UDim2.new(1, 0, 0, v_u_34.parts.row.h)
		else
			for v_u_59, v60 in v57 do
				local v61 = v_u_7.button({
					["Name"] = nil,
					["LayoutOrder"] = nil,
					["Size"] = nil,
					["BackgroundColor3"] = nil,
					["BackgroundTransparency"] = 0.15,
					["AutoButtonColor"] = false,
					["Corner"] = nil,
					["Text"] = "",
					["Selectable"] = true,
					["SelectionImageObject"] = nil,
					["ZIndex"] = 3,
					["Parent"] = nil,
					["Name"] = ("Row%*"):format(v_u_59),
					["LayoutOrder"] = v_u_59,
					["Size"] = UDim2.new(1, -8, 0, v_u_34.parts.row.h),
					["BackgroundColor3"] = v_u_9.Color.SootSoft,
					["Corner"] = v_u_9.Size.Corner,
					["SelectionImageObject"] = v_u_6.focusRing(),
					["Parent"] = v55
				})
				local v62 = v_u_30
				table.insert(v62, v61)
				local v63
				if v60.tag == "killer" then
					v63 = v_u_15.killer
				elseif v60.tag == "watching" then
					v63 = v_u_15.watching
				else
					v63 = nil
				end
				local v64 = not v63 and 0 or v_u_13.tagWidth
				v_u_7.label({
					["Name"] = "Name",
					["Position"] = nil,
					["Size"] = nil,
					["Role"] = "Title",
					["TextSize"] = nil,
					["Text"] = nil,
					["TextXAlignment"] = nil,
					["TextTruncate"] = nil,
					["ZIndex"] = 4,
					["Parent"] = nil,
					["Position"] = UDim2.fromOffset(v_u_14.namePad, 0),
					["Size"] = UDim2.new(1, -2 * v_u_14.namePad - v64, 1, 0),
					["TextSize"] = v_u_34.texts.name,
					["Text"] = string.upper(v60.name),
					["TextXAlignment"] = Enum.TextXAlignment.Left,
					["TextTruncate"] = Enum.TextTruncate.AtEnd,
					["Parent"] = v61
				})
				if v63 then
					v_u_7.label({
						["Name"] = "Tag",
						["AnchorPoint"] = nil,
						["Position"] = nil,
						["Size"] = nil,
						["Role"] = "Small",
						["TextSize"] = nil,
						["Text"] = nil,
						["TextColor3"] = nil,
						["TextXAlignment"] = nil,
						["ZIndex"] = 4,
						["Parent"] = nil,
						["AnchorPoint"] = Vector2.new(1, 0),
						["Position"] = UDim2.new(1, -v_u_14.namePad, 0, 0),
						["Size"] = UDim2.new(0, v64, 1, 0),
						["TextSize"] = v_u_34.texts.tag,
						["Text"] = v63,
						["TextColor3"] = v_u_9.Color.Ember,
						["TextXAlignment"] = Enum.TextXAlignment.Right,
						["Parent"] = v61
					})
				end
				v_u_37:Add(v_u_10.activated(v61, function()
					-- upvalues: (ref) v_u_54, (copy) v_u_59
					v_u_54(v_u_59)
				end))
			end
		end
	end
	local function v_u_74() -- name: whyStep
		-- upvalues: (ref) v_u_24, (ref) v_u_34, (ref) v_u_4, (copy) v_u_33, (copy) v_u_25, (copy) v_u_38, (ref) v_u_3, (ref) v_u_15, (copy) v_u_29, (ref) v_u_2, (ref) v_u_11, (copy) v_u_36, (copy) v_u_50, (copy) v_u_37, (ref) v_u_28, (ref) v_u_8, (ref) v_u_23, (ref) v_u_43
		local v66 = v_u_24
		v_u_34 = v_u_4.report(v_u_33, "why", v_u_25)
		v_u_38.Text = v_u_3.fill(v_u_15.why, {
			["NAME"] = string.upper(not v66 and "" or v66.name)
		})
		local v67 = v_u_29
		table.clear(v67)
		for v68, v_u_69 in v_u_2.report.reasons do
			local v70 = v_u_34.parts[("why%*"):format(v68)]
			local v71 = v_u_11.key(v_u_36.panel, v_u_2.words.reasons[v_u_69] or v_u_69, function()
				-- upvalues: (ref) v_u_50, (copy) v_u_69
				v_u_50(v_u_69)
			end)
			v71.button.Name = ("Why_%*"):format(v_u_69)
			v71.button.TextSize = v_u_34.texts.key
			v_u_11.place(v71.button, v70)
			v_u_29[v_u_69] = v71
			v_u_37:Add(v71.destroy)
		end
		local v72 = v_u_34.parts.back
		if v72 then
			local v73 = v_u_11.key(v_u_36.panel, v_u_15.back, function()
				-- upvalues: (ref) v_u_28, (ref) v_u_8, (ref) v_u_23, (ref) v_u_43
				if not v_u_28 then
					v_u_8.ui("UiClick")
					v_u_23 = "who"
					v_u_43()
				end
			end)
			v73.button.Name = "Back"
			v73.button.TextSize = v_u_34.texts.key
			v_u_11.place(v73.button, v72)
			v_u_37:Add(v73.destroy)
		end
	end
	v_u_43 = function() -- name: render
		-- upvalues: (copy) v_u_37, (copy) v_u_30, (copy) v_u_29, (ref) v_u_21, (ref) v_u_23, (copy) v_u_65, (copy) v_u_74, (ref) v_u_2, (ref) v_u_11, (copy) v_u_35
		v_u_37:Clean()
		local v75 = v_u_30
		table.clear(v75)
		local v76 = v_u_29
		table.clear(v76)
		if not v_u_21 then
			if v_u_23 == "who" then
				v_u_65()
			else
				v_u_74()
			end
			local v77 = v_u_29[v_u_2.report.reasons[1]]
			local v78 = v_u_11.focus
			local v79 = v_u_35
			local v80
			if v_u_23 == "who" then
				v80 = v_u_30[1]
			elseif v77 then
				v80 = v77.button
			else
				v80 = nil
			end
			v78(v79, v80)
		end
	end
	v_u_43()
	local v_u_81 = v_u_11.appear(v_u_36)
	v_u_8.ui("UiOpen")
	if p17 == nil then
		task.spawn(function()
			-- upvalues: (copy) p_u_18, (ref) v_u_21, (ref) v_u_26, (ref) v_u_15, (ref) v_u_27, (ref) v_u_23, (ref) v_u_43
			local v82, v83, v84 = p_u_18.targets()
			if not v_u_21 then
				if v82 then
					v_u_26 = v84 or {}
				else
					v_u_26 = {}
					local v85 = v_u_15.answers
					v_u_27 = (v85[v83 or ""] or v85.other).text
				end
				if v_u_23 == "who" then
					v_u_43()
				end
			end
		end)
	end
	local v92 = {
		["close"] = v32,
		["pick"] = v_u_54,
		["send"] = v_u_50,
		["state"] = function() -- name: state
			-- upvalues: (copy) v_u_30, (copy) v_u_29, (ref) v_u_23, (copy) v_u_38, (copy) v_u_81, (ref) v_u_28, (ref) v_u_34, (copy) v_u_35, (copy) v_u_36
			local v86 = {}
			for _, v87 in v_u_30 do
				local v88 = v87:FindFirstChild("Name")
				if not (v88 and v88:IsA("TextLabel")) then
					continue
				end
				local v89 = v88.Text
				table.insert(v86, v89)
			end
			local v90 = {}
			for v91 in v_u_29 do
				table.insert(v90, v91)
			end
			table.sort(v90)
			return {
				["step"] = v_u_23,
				["title"] = v_u_38.Text,
				["rows"] = v86,
				["keys"] = v90,
				["motion"] = v_u_81,
				["sending"] = v_u_28,
				["back"] = v_u_34.parts.back ~= nil,
				["layout"] = v_u_34,
				["root"] = v_u_35.root,
				["group"] = v_u_36.group
			}
		end
	}
	v_u_16 = v92
	return v92
end
return v12