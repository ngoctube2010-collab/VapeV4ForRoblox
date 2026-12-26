local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Shared.Logic.ModCommand)
require(v1.Shared.Logic.ModLayout)
local v_u_4 = require(v1.Shared.Logic.Requeue)
local v_u_5 = require(v1.Shared.Config.Requeue)
require(v1.Shared.Types.Moderation)
local v_u_6 = require(v1.Shared.Util.Trove)
require(v1.Client.UI.Button)
local v_u_7 = require(v1.Client.UI.Create)
local v_u_8 = require(v1.Client.Audio.Sfx)
local v_u_9 = require(v1.Client.UI.Theme)
require(v1.Client.UI.Toast)
local v_u_10 = require(script.Parent.Parts)
local v11 = {}
local v_u_12 = v2.words.admin.stats
local v_u_13 = v2.words.admin
local v_u_18 = (function() -- name: rowIds
	-- upvalues: (copy) v_u_5
	local v14 = {}
	for _, v15 in v_u_5.buckets do
		local v16 = v15.id
		table.insert(v14, v16)
	end
	local v17 = v_u_5.quit
	table.insert(v14, v17)
	table.insert(v14, "all")
	return v14
end)()
local v_u_19 = table.clone(v_u_5.lanes)
table.insert(v_u_19, "all")
local function v_u_22(p20) -- name: rangeText
	-- upvalues: (copy) v_u_3, (copy) v_u_12, (copy) v_u_4
	local v21
	if p20.period == "24h" then
		v21 = v_u_3.fill(v_u_12.hours, {
			["FROM"] = v_u_4.dateText(p20.from, v_u_12.months, true),
			["TO"] = v_u_4.dateText(p20.to, v_u_12.months, true)
		})
	else
		v21 = v_u_3.fill(v_u_12.days, {
			["FROM"] = v_u_4.dateText(p20.from, v_u_12.months, false),
			["TO"] = v_u_4.dateText(p20.to - 86400, v_u_12.months, false)
		})
	end
	if p20.partial then
		v21 = v21 .. v_u_12.partial
	end
	return v21
end
function v11.mount(p23, p24, p_u_25) -- name: mount
	-- upvalues: (copy) v_u_6, (copy) v_u_7, (copy) v_u_5, (copy) v_u_10, (copy) v_u_3, (copy) v_u_12, (copy) v_u_9, (copy) v_u_19, (copy) v_u_18, (copy) v_u_4, (copy) v_u_22, (copy) v_u_13, (copy) v_u_8
	local v_u_26 = v_u_6.new()
	local v27 = p24.parts
	local v28 = p24.texts
	local v_u_29 = v_u_7.frame({
		["Name"] = "StatsPane",
		["Size"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = p23
	})
	v_u_26:Add(v_u_29)
	local v30 = v_u_5.windowS / 60 + 0.5
	local v31 = {
		["MIN"] = math.floor(v30)
	}
	local v_u_32 = v_u_10.label(v_u_29, "Caption", v27.captionTop, v_u_3.fill(v_u_12.caption, v31), "Small", v28.caption, v_u_9.Color.Bone)
	local v_u_33 = v_u_10.label(v_u_29, "Range", v27.captionBottom, "", "Small", v28.caption, v_u_9.Color.BoneDim)
	local v34 = v27.gridRow.w
	local v35 = v27.gridLabel.w
	local v36 = (v34 - v35) / #v_u_19
	local v37 = v_u_12.columns
	local v_u_38 = nil
	local v_u_39 = false
	local v_u_40 = false
	local v_u_41 = {}
	local v_u_42 = 0
	local v_u_43 = false
	local v_u_44 = "24h"
	for v45, _ in v_u_19 do
		v_u_10.label(v_u_29, ("Head%*"):format(v45), {
			["x"] = v27.head.x + v35 + (v45 - 1) * v36,
			["y"] = v27.head.y,
			["w"] = v36,
			["h"] = v27.head.h
		}, v37[v45] or "", "Small", v28.caption, v_u_9.Color.BoneDim, Enum.TextXAlignment.Center)
	end
	local v_u_46 = v_u_7.scroll({
		["Name"] = "Grid",
		["BackgroundTransparency"] = 1,
		["ScrollBarThickness"] = 6,
		["ScrollBarImageColor3"] = nil,
		["ScrollBarImageTransparency"] = 0.45,
		["ScrollingDirection"] = nil,
		["AutomaticCanvasSize"] = nil,
		["CanvasSize"] = nil,
		["List"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["ScrollBarImageColor3"] = v_u_9.Color.Bone,
		["ScrollingDirection"] = Enum.ScrollingDirection.Y,
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["List"] = {
			["Dir"] = "Vertical",
			["Gap"] = 2,
			["HAlign"] = "Left"
		},
		["Parent"] = v_u_29
	})
	v_u_10.place(v_u_46, v27.grid)
	local v_u_47 = {}
	for v48, v49 in v_u_18 do
		local v50 = v49 == "all"
		local v51 = v_u_7.frame
		local v52 = {
			["Name"] = nil,
			["LayoutOrder"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = nil,
			["Corner"] = nil,
			["ZIndex"] = 3,
			["Parent"] = nil,
			["Name"] = ("Row%*"):format(v48),
			["LayoutOrder"] = v48,
			["Size"] = UDim2.fromOffset(v34, v27.gridRow.h)
		}
		local v53
		if v50 then
			v53 = v_u_9.Color.Ash
		else
			v53 = v_u_9.Color.SootSoft
		end
		v52.BackgroundColor3 = v53
		v52.BackgroundTransparency = v50 and 0.6 or 0.15
		v52.Corner = v_u_9.Size.Corner
		v52.Parent = v_u_46
		local v54 = v51(v52)
		v_u_10.label(v54, "Label", {
			["x"] = 8,
			["y"] = 0,
			["w"] = nil,
			["h"] = nil,
			["w"] = v35 - 8,
			["h"] = v27.gridRow.h
		}, v_u_12.rows[v48] or v49, "Label", v28.rate, v_u_9.Color.Bone).ZIndex = 4
		local v55 = v27.gridRow.h
		local v56 = v28.rate + 4
		local v57 = math.min(v55, v56)
		local v58 = v27.gridRow.h - v57
		local v59 = math.max(0, v58)
		local v60 = {}
		for v61, v62 in v_u_19 do
			local v63 = v35 + (v61 - 1) * v36
			local v64 = v_u_10.label(v54, ("Rate_%*"):format(v62), {
				["x"] = nil,
				["y"] = 0,
				["w"] = nil,
				["h"] = nil,
				["x"] = v63,
				["w"] = v36,
				["h"] = v57 + (v59 > 0 and 2 or 0)
			}, "", "Label", v28.rate, v_u_9.Color.Bone, Enum.TextXAlignment.Center)
			v64.ZIndex = 4
			local v65 = v_u_10.label(v54, ("Count_%*"):format(v62), {
				["x"] = v63,
				["y"] = v57,
				["w"] = v36,
				["h"] = v59
			}, "", "Small", v28.count, v_u_9.Color.BoneDim, Enum.TextXAlignment.Center)
			v65.ZIndex = 4
			v60[v62] = {
				["rate"] = v64,
				["count"] = v65
			}
		end
		v_u_47[v49] = v60
	end
	local v_u_66 = {}
	local function v_u_85() -- name: paint
		-- upvalues: (ref) v_u_43, (copy) v_u_66, (ref) v_u_44, (ref) v_u_38, (ref) v_u_4, (copy) v_u_33, (ref) v_u_22, (ref) v_u_9, (ref) v_u_39, (ref) v_u_13, (ref) v_u_40, (ref) v_u_41, (copy) v_u_47, (ref) v_u_12
		if not v_u_43 then
			for v67, v68 in v_u_66 do
				if v67 ~= "24h" and v67 ~= "7d" then
					continue
				end
				v68.setSelected(v67 == v_u_44)
			end
			local v69 = v_u_38
			local v70
			if v69 and v69.period == v_u_44 then
				v70 = v_u_4.totals(v69.cells)
			else
				v70 = nil
			end
			if v70 and v69 then
				v_u_33.Text = v_u_22(v69)
				v_u_33.TextColor3 = v_u_9.Color.BoneDim
			else
				local v71 = v_u_33
				local v72
				if v_u_39 then
					v72 = v_u_13.loading
				else
					v72 = not v_u_40 and "" or v_u_13.failed
				end
				v71.Text = v72
				local v73 = v_u_33
				local v74
				if v_u_40 then
					v74 = v_u_9.Color.Hostile
				else
					v74 = v_u_9.Color.BoneDim
				end
				v73.TextColor3 = v74
			end
			v_u_41 = {}
			for v75, v76 in v_u_47 do
				local v77 = {}
				for v78, v79 in v76 do
					local v80
					if v70 then
						v80 = (v70[v78] or {})[v75]
					else
						v80 = nil
					end
					local v81, v82 = v_u_4.rateText(v80, v_u_12)
					if v70 == nil then
						v81 = ""
						v82 = ""
					end
					v79.rate.Text = v81
					v79.count.Text = v82
					local v83 = v79.rate
					local v84
					if v81 == v_u_12.none then
						v84 = v_u_9.Color.BoneDim
					else
						v84 = v_u_9.Color.Bone
					end
					v83.TextColor3 = v84
					if v82 ~= "" then
						v81 = ("%* %*"):format(v81, v82)
					end
					v77[v78] = v81
				end
				v_u_41[v75] = v77
			end
		end
	end
	local function v_u_95(p86) -- name: fetch
		-- upvalues: (ref) v_u_43, (ref) v_u_42, (ref) v_u_44, (ref) v_u_39, (ref) v_u_40, (ref) v_u_38, (copy) v_u_85, (copy) p_u_25, (ref) v_u_13
		if not v_u_43 then
			v_u_42 = v_u_42 + 1
			local v_u_87 = v_u_42
			local v_u_88 = v_u_44
			v_u_39 = true
			v_u_40 = false
			if p86 or v_u_38 ~= nil and v_u_38.period ~= v_u_88 then
				v_u_38 = nil
			end
			v_u_85()
			task.spawn(function()
				-- upvalues: (ref) p_u_25, (copy) v_u_88, (ref) v_u_43, (copy) v_u_87, (ref) v_u_42, (ref) v_u_39, (ref) v_u_38, (ref) v_u_40, (ref) v_u_13, (ref) v_u_85
				local v89, v90, v91 = p_u_25.stats(v_u_88)
				if v_u_43 or v_u_87 ~= v_u_42 then
					return
				end
				v_u_39 = false
				local v92, v93
				if v89 and type(v91) == "table" then
					local v94 = v91.cells
					if type(v94) == "table" then
						v_u_38 = v91
						v_u_85()
					else
						v_u_40 = true
						v92 = v_u_13.answers
						v93 = v92[v90 or ""] or v92.other
						p_u_25.say(v93.text, v93.tone)
						v_u_85()
					end
				else
					v_u_40 = true
					v92 = v_u_13.answers
					v93 = v92[v90 or ""] or v92.other
					p_u_25.say(v93.text, v93.tone)
					v_u_85()
					return
				end
			end)
		end
	end
	local function v97(p96) -- name: show
		-- upvalues: (ref) v_u_43, (ref) v_u_44, (ref) v_u_8, (ref) v_u_95
		if not v_u_43 and (p96 == "24h" or p96 == "7d") then
			v_u_44 = p96
			v_u_8.ui("UiClick")
			v_u_95(false)
		end
	end
	local v98 = v_u_10.key(v_u_29, v_u_12.day, function()
		-- upvalues: (ref) v_u_43, (ref) v_u_44, (ref) v_u_8, (ref) v_u_95
		if not v_u_43 then
			v_u_44 = "24h"
			v_u_8.ui("UiClick")
			v_u_95(false)
		end
	end)
	v98.button.Name = "Day"
	v98.button.TextSize = v28.key
	v_u_10.place(v98.button, v27.day)
	v_u_66["24h"] = v98
	local v99 = v_u_10.key(v_u_29, v_u_12.week, function()
		-- upvalues: (ref) v_u_43, (ref) v_u_44, (ref) v_u_8, (ref) v_u_95
		if not v_u_43 then
			v_u_44 = "7d"
			v_u_8.ui("UiClick")
			v_u_95(false)
		end
	end)
	v99.button.Name = "Week"
	v99.button.TextSize = v28.key
	v_u_10.place(v99.button, v27.week)
	v_u_66["7d"] = v99
	local v100 = v_u_10.key(v_u_29, v_u_12.refresh, function()
		-- upvalues: (ref) v_u_8, (ref) v_u_95
		v_u_8.ui("UiClick")
		v_u_95(true)
	end)
	v100.button.Name = "Refresh"
	v100.button.TextSize = v28.key
	v_u_10.place(v100.button, v27.refresh)
	v_u_66.refresh = v100
	v_u_95(false)
	return {
		["show"] = v97,
		["refresh"] = function() -- name: refresh
			-- upvalues: (ref) v_u_95
			v_u_95(true)
		end,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_43, (copy) v_u_26
			if not v_u_43 then
				v_u_43 = true
				v_u_26:Clean()
			end
		end,
		["state"] = function() -- name: state
			-- upvalues: (ref) v_u_44, (ref) v_u_39, (ref) v_u_40, (copy) v_u_32, (copy) v_u_33, (ref) v_u_41, (copy) v_u_29, (copy) v_u_46
			return {
				["period"] = v_u_44,
				["loading"] = v_u_39,
				["refused"] = v_u_40,
				["caption"] = v_u_32.Text,
				["range"] = v_u_33.Text,
				["cells"] = v_u_41,
				["root"] = v_u_29,
				["grid"] = v_u_46
			}
		end
	}
end
return v11