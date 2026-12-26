local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Shared.Logic.ModCommand)
local v_u_4 = require(v1.Shared.Logic.ModLayout)
require(v1.Shared.Types.Moderation)
local v_u_5 = require(v1.Shared.Util.Trove)
require(v1.Client.UI.Button)
local v_u_6 = require(v1.Client.Audio.Sfx)
local v_u_7 = require(v1.Client.UI.Theme)
local v_u_8 = require(script.Parent.Parts)
local v9 = {}
local v_u_10 = v_u_2.ui
local v_u_11 = v_u_2.words.confirm
local v_u_12 = nil
function v9.current() -- name: current
	-- upvalues: (ref) v_u_12
	return v_u_12
end
function v9.open(p_u_13, p_u_14, p_u_15, p_u_16) -- name: open
	-- upvalues: (ref) v_u_12, (copy) v_u_5, (copy) v_u_2, (copy) v_u_6, (copy) v_u_8, (copy) v_u_4, (copy) v_u_10, (copy) v_u_7, (copy) v_u_3, (copy) v_u_11
	local v17 = v_u_12
	if v17 then
		v17.close()
	end
	local v_u_18 = v_u_5.new()
	local v_u_19 = false
	local v_u_20 = false
	local v_u_21 = nil
	if not (p_u_15 and table.find(v_u_2.report.reasons, p_u_15)) then
		p_u_15 = v_u_2.ban.sheetReason
	end
	local v_u_22 = v_u_2.ban.sheetDefault
	local v_u_23 = {}
	local v_u_24 = {}
	local v_u_25 = {}
	local function v27() -- name: close
		-- upvalues: (ref) v_u_19, (ref) v_u_12, (ref) v_u_21, (copy) v_u_18, (ref) v_u_6, (copy) p_u_16
		if not v_u_19 then
			v_u_19 = true
			if v_u_12 == v_u_21 then
				v_u_12 = nil
			end
			v_u_18:Clean()
			v_u_6.ui("UiClose")
			local v26 = p_u_16.closed
			if v26 then
				v26()
			end
		end
	end
	local v28 = v_u_8.screen()
	local v_u_29 = v_u_4.confirm(v28)
	local v_u_30 = v_u_8.modal("ModConfirm", v_u_10.z.confirm, {
		["color"] = v_u_7.Color.Soot,
		["alpha"] = v_u_10.dim
	}, v27)
	v_u_18:Add(function()
		-- upvalues: (copy) v_u_30
		v_u_30.trove:Clean()
	end)
	local v_u_31 = v_u_8.sheet(v_u_30, v_u_29, "ConfirmSheet")
	local v32 = v_u_29.parts
	local v_u_33 = v_u_8.label(v_u_31.panel, "Title", v32.title, v_u_3.fill(v_u_11.title, {
		["NAME"] = string.upper(p_u_14)
	}), "Title", v_u_10.titleMax)
	v_u_33.TextScaled = true
	local v34 = Instance.new("UITextSizeConstraint")
	v34.MinTextSize = v_u_29.texts.title
	local v35 = v_u_10.titleMax
	local v36 = v_u_29.texts.title
	v34.MaxTextSize = math.max(v35, v36)
	v34.Parent = v_u_33
	v_u_8.label(v_u_31.panel, "WhyLabel", v32.whyLabel, v_u_11.why, "Small", v_u_29.texts.caption, v_u_7.Color.BoneDim)
	v_u_8.label(v_u_31.panel, "LengthLabel", v32.lengthLabel, v_u_11.length, "Small", v_u_29.texts.caption, v_u_7.Color.BoneDim)
	local function v_u_41() -- name: paint
		-- upvalues: (copy) v_u_23, (ref) p_u_15, (copy) v_u_24, (ref) v_u_22
		for v37, v38 in v_u_23 do
			v38.setSelected(v37 == p_u_15)
		end
		for v39, v40 in v_u_24 do
			v40.setSelected(v39 == v_u_22)
		end
	end
	local function v43(p42) -- name: pickReason
		-- upvalues: (ref) v_u_20, (ref) v_u_19, (ref) v_u_2, (ref) p_u_15, (ref) v_u_6, (copy) v_u_41
		if not v_u_20 and (not v_u_19 and table.find(v_u_2.report.reasons, p42) ~= nil) then
			p_u_15 = p42
			v_u_6.ui("UiClick")
			v_u_41()
		end
	end
	local function v45(p44) -- name: pickLength
		-- upvalues: (ref) v_u_20, (ref) v_u_19, (ref) v_u_2, (ref) v_u_22, (ref) v_u_6, (copy) v_u_41
		if not v_u_20 and (not v_u_19 and v_u_2.ban.lengths[p44] ~= nil) then
			v_u_22 = p44
			v_u_6.ui("UiClick")
			v_u_41()
		end
	end
	local function v52() -- name: confirm
		-- upvalues: (ref) v_u_20, (ref) v_u_19, (copy) v_u_25, (ref) v_u_6, (ref) p_u_15, (ref) v_u_22, (copy) p_u_16, (copy) p_u_13, (ref) v_u_12, (ref) v_u_21, (copy) v_u_18, (copy) p_u_14
		if not (v_u_20 or v_u_19) then
			v_u_20 = true
			for _, v46 in v_u_25 do
				v46.setEnabled(false)
			end
			v_u_6.ui("UiClick")
			local v_u_47 = p_u_15
			local v_u_48 = v_u_22
			task.spawn(function()
				-- upvalues: (ref) p_u_16, (ref) p_u_13, (copy) v_u_48, (copy) v_u_47, (ref) v_u_19, (ref) v_u_12, (ref) v_u_21, (ref) v_u_18, (ref) v_u_6, (ref) p_u_14
				local v49, v50 = p_u_16.ban(p_u_13, v_u_48, v_u_47)
				if not v_u_19 then
					v_u_19 = true
					if v_u_12 == v_u_21 then
						v_u_12 = nil
					end
					v_u_18:Clean()
					v_u_6.ui("UiClose")
					local v51 = p_u_16.closed
					if v51 then
						v51()
					end
				end
				p_u_16.answer(v49, v50, p_u_14)
			end)
		end
	end
	local v_u_53 = v_u_22
	for v54, v_u_55 in v_u_2.report.reasons do
		local v57 = v_u_8.key(v_u_31.panel, v_u_2.words.reasons[v_u_55] or v_u_55, function()
			-- upvalues: (copy) v_u_55, (ref) v_u_20, (ref) v_u_19, (ref) v_u_2, (ref) p_u_15, (ref) v_u_6, (copy) v_u_41
			local v56 = v_u_55
			if not (v_u_20 or v_u_19) then
				if table.find(v_u_2.report.reasons, v56) == nil then
					return
				end
				p_u_15 = v56
				v_u_6.ui("UiClick")
				v_u_41()
			end
		end)
		v57.button.Name = ("Why_%*"):format(v_u_55)
		v57.button.TextSize = v_u_29.texts.key
		v_u_8.place(v57.button, v32[("why%*"):format(v54)])
		v_u_23[v_u_55] = v57
		table.insert(v_u_25, v57)
	end
	for v58, v_u_59 in v_u_2.ban.sheet do
		local v61 = v_u_8.key(v_u_31.panel, v_u_11.lengths[v_u_59] or v_u_59, function()
			-- upvalues: (copy) v_u_59, (ref) v_u_20, (ref) v_u_19, (ref) v_u_2, (ref) v_u_53, (ref) v_u_6, (copy) v_u_41
			local v60 = v_u_59
			if not (v_u_20 or v_u_19) then
				if v_u_2.ban.lengths[v60] == nil then
					return
				end
				v_u_53 = v60
				v_u_6.ui("UiClick")
				v_u_41()
			end
		end)
		v61.button.Name = ("Length_%*"):format(v_u_59)
		v61.button.TextSize = v_u_29.texts.key
		v_u_8.place(v61.button, v32[("length%*"):format(v58)])
		v_u_24[v_u_59] = v61
		table.insert(v_u_25, v61)
	end
	local v62 = v_u_8.key(v_u_31.panel, v_u_11.cancel, v27)
	v62.button.Name = "Cancel"
	v62.button.TextSize = v_u_29.texts.key
	v_u_8.place(v62.button, v32.cancel)
	table.insert(v_u_25, v62)
	local v63 = v_u_8.key(v_u_31.panel, v_u_11.ban, v52, v_u_7.Color[v_u_10.confirm.face])
	v63.button.Name = "BanNow"
	v63.button.TextSize = v_u_29.texts.key
	v_u_8.place(v63.button, v32.ban)
	table.insert(v_u_25, v63)
	v_u_41()
	local v_u_64 = v_u_8.appear(v_u_31)
	local v65 = v_u_23[p_u_15]
	local v66 = v_u_8.focus
	local v67
	if v65 then
		v67 = v65.button
	else
		v67 = nil
	end
	v66(v_u_30, v67)
	v_u_6.ui("UiOpen")
	local v68 = {
		["close"] = v27,
		["pickReason"] = v43,
		["pickLength"] = v45,
		["confirm"] = v52,
		["state"] = function() -- name: state
			-- upvalues: (copy) v_u_33, (ref) p_u_15, (ref) v_u_53, (copy) v_u_64, (ref) v_u_20, (copy) v_u_29, (copy) v_u_30, (copy) v_u_31
			return {
				["title"] = v_u_33.Text,
				["reason"] = p_u_15,
				["length"] = v_u_53,
				["motion"] = v_u_64,
				["sending"] = v_u_20,
				["layout"] = v_u_29,
				["root"] = v_u_30.root,
				["group"] = v_u_31.group
			}
		end
	}
	v_u_12 = v68
	return v68
end
return v9