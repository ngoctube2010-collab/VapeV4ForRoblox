local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Shared.Logic.ModCommand)
local v_u_4 = require(v1.Shared.Logic.ModLayout)
require(v1.Shared.Types.Moderation)
local v_u_5 = require(v1.Shared.Util.Trove)
local v_u_6 = require(v1.Client.Audio.Sfx)
local v_u_7 = require(v1.Client.UI.Theme)
local v_u_8 = require(script.Parent.Parts)
local v9 = {}
local v_u_10 = v2.ui
local v_u_11 = v2.words.reset
local v_u_12 = nil
function v9.current() -- name: current
	-- upvalues: (ref) v_u_12
	return v_u_12
end
local function v_u_18(p13) -- name: thousands
	local v14 = math.floor(p13)
	local v15 = math.max(0, v14)
	local v16 = tostring(v15)
	repeat
		local v17
		v16, v17 = string.gsub(v16, "^(%d+)(%d%d%d)", "%1,%2")
	until v17 == 0
	return v16
end
function v9.open(p_u_19, p_u_20) -- name: open
	-- upvalues: (ref) v_u_12, (copy) v_u_5, (copy) v_u_6, (copy) v_u_8, (copy) v_u_4, (copy) v_u_10, (copy) v_u_7, (copy) v_u_3, (copy) v_u_11, (copy) v_u_18
	local v21 = v_u_12
	if v21 then
		v21.close()
	end
	local v_u_22 = v_u_5.new()
	local v_u_23 = false
	local v_u_24 = false
	local v_u_25 = nil
	local v_u_26 = p_u_19.name
	local function v28() -- name: close
		-- upvalues: (ref) v_u_23, (ref) v_u_12, (ref) v_u_25, (copy) v_u_22, (ref) v_u_6, (copy) p_u_20
		if not v_u_23 then
			v_u_23 = true
			if v_u_12 == v_u_25 then
				v_u_12 = nil
			end
			v_u_22:Clean()
			v_u_6.ui("UiClose")
			local v27 = p_u_20.closed
			if v27 then
				v27()
			end
		end
	end
	local v29 = v_u_8.screen()
	local v_u_30 = v_u_4.reset(v29)
	local v_u_31 = v_u_8.modal("ModReset", v_u_10.z.reset, {
		["color"] = v_u_7.Color.Soot,
		["alpha"] = v_u_10.dim
	}, v28)
	v_u_22:Add(function()
		-- upvalues: (copy) v_u_31
		v_u_31.trove:Clean()
	end)
	local v_u_32 = v_u_8.sheet(v_u_31, v_u_30, "ResetSheet")
	local v33 = v_u_30.parts
	local v_u_34 = v_u_8.label(v_u_32.panel, "Title", v33.title, v_u_3.fill(v_u_11.title, {
		["NAME"] = string.upper(v_u_26)
	}), "Title", v_u_10.reset.title)
	v_u_34.TextScaled = true
	local v35 = Instance.new("UITextSizeConstraint")
	v35.MinTextSize = v_u_30.texts.title
	local v36 = v_u_10.reset.title
	local v37 = v_u_30.texts.title
	v35.MaxTextSize = math.max(v36, v37)
	v35.Parent = v_u_34
	local v38 = p_u_19.pending - (p_u_19.kept or 0)
	local v39 = {
		["CHESTS"] = v_u_18((math.max(0, v38))),
		["CARDS"] = v_u_18(p_u_19.cards)
	}
	local v_u_40 = v_u_25
	local v_u_41 = v_u_23
	local v_u_42 = {}
	for v43, v44 in v_u_11.lines do
		local v45 = v_u_3.fill(v44, v39)
		table.insert(v_u_42, v45)
		local v46 = v_u_8.label
		local v47 = v_u_32.panel
		local v48 = ("Line%*"):format(v43)
		local v49 = v33[("line%*"):format(v43)]
		local v50 = "Small"
		local v51 = v_u_30.texts.line
		local v52
		if v43 == 1 then
			v52 = v_u_7.Color.Bone
		else
			v52 = v_u_7.Color.BoneDim
		end
		v46(v47, v48, v49, v45, v50, v51, v52, Enum.TextXAlignment.Center).TextWrapped = true
	end
	local v_u_53 = v_u_8.key(v_u_32.panel, v_u_11.cancel, v28)
	local v_u_54 = nil
	local function v58() -- name: confirm
		-- upvalues: (ref) v_u_24, (ref) v_u_41, (copy) v_u_53, (ref) v_u_54, (ref) v_u_6, (copy) p_u_20, (copy) p_u_19, (ref) v_u_12, (ref) v_u_40, (copy) v_u_22, (copy) v_u_26
		if not (v_u_24 or v_u_41) then
			v_u_24 = true
			v_u_53.setEnabled(false)
			v_u_54.setEnabled(false)
			v_u_6.ui("UiClick")
			task.spawn(function()
				-- upvalues: (ref) p_u_20, (ref) p_u_19, (ref) v_u_41, (ref) v_u_12, (ref) v_u_40, (ref) v_u_22, (ref) v_u_6, (ref) v_u_26
				local v55, v56 = p_u_20.reset(p_u_19.userId)
				if not v_u_41 then
					v_u_41 = true
					if v_u_12 == v_u_40 then
						v_u_12 = nil
					end
					v_u_22:Clean()
					v_u_6.ui("UiClose")
					local v57 = p_u_20.closed
					if v57 then
						v57()
					end
				end
				p_u_20.answer(v55, v56, v_u_26)
			end)
		end
	end
	v_u_53.button.Name = "Cancel"
	v_u_53.button.TextSize = v_u_30.texts.key
	v_u_8.place(v_u_53.button, v33.cancel)
	v_u_54 = v_u_8.key(v_u_32.panel, v_u_11.reset, v58, v_u_7.Color[v_u_10.reset.face])
	v_u_54.button.Name = "ResetNow"
	v_u_54.button.TextSize = v_u_30.texts.key
	v_u_8.place(v_u_54.button, v33.reset)
	local v_u_59 = v_u_8.appear(v_u_32)
	v_u_8.focus(v_u_31, v_u_53.button)
	v_u_6.ui("UiOpen")
	v_u_25 = {
		["close"] = v28,
		["confirm"] = v58,
		["state"] = function() -- name: state
			-- upvalues: (copy) v_u_34, (copy) v_u_42, (ref) v_u_24, (copy) v_u_59, (copy) v_u_30, (copy) v_u_31, (copy) v_u_32
			return {
				["title"] = v_u_34.Text,
				["lines"] = v_u_42,
				["sending"] = v_u_24,
				["motion"] = v_u_59,
				["layout"] = v_u_30,
				["root"] = v_u_31.root,
				["group"] = v_u_32.group
			}
		end
	}
	v_u_12 = v_u_25
	return v_u_25
end
return v9