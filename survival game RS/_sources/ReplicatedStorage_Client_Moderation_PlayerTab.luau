local v1 = game:GetService("ReplicatedStorage")
local v2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Shared.Logic.ModCommand)
require(v1.Shared.Logic.ModLayout)
require(v1.Shared.Types.Moderation)
local v_u_4 = require(v1.Shared.Util.Trove)
local v_u_5 = require(v1.Client.UI.Button)
local v_u_6 = require(v1.Client.UI.Create)
local v_u_7 = require(v1.Client.Audio.Sfx)
local v_u_8 = require(v1.Client.UI.Theme)
require(v1.Client.UI.Toast)
local v_u_9 = require(v1.Client.Input.Touches)
local v_u_10 = require(script.Parent.Parts)
local v_u_11 = require(script.Parent.ResetSheet)
local v12 = {}
local v_u_13 = v2.ui.admin.player
local v_u_14 = v2.words.admin.player
local v_u_15 = v2.words.admin
local function v_u_21(p16) -- name: thousands
	local v17 = math.floor(p16)
	local v18 = math.max(0, v17)
	local v19 = tostring(v18)
	repeat
		local v20
		v19, v20 = string.gsub(v19, "^(%d+)(%d%d%d)", "%1,%2")
	until v20 == 0
	return v19
end
local function v_u_29(p22) -- name: tierText
	-- upvalues: (copy) v_u_14, (copy) v_u_3
	local v23 = p22.tier
	if v23 == nil then
		return v_u_14.tierUnknown
	end
	local v24
	if p22.poor == 1 then
		v24 = v_u_14.poorOne
	else
		v24 = v_u_3.fill(v_u_14.poorMany, {
			["N"] = p22.poor
		})
	end
	local v25 = v_u_3.fill
	local v26 = v_u_14.tier
	local v27 = {}
	local v28
	if v23 == 0 then
		v28 = v_u_14.tierZero
	else
		v28 = tostring(v23)
	end
	v27.N = v28
	v27.POOR = v24
	return v25(v26, v27)
end
local function v_u_32(p30) -- name: cardsText
	-- upvalues: (copy) v_u_14, (copy) v_u_3, (copy) v_u_21
	if p30.variant == "coins" then
		return v_u_14.coins
	end
	if p30.variant ~= "cards" then
		return v_u_14.cardsUnknown
	end
	local v31
	if p30.classes == 1 then
		v31 = v_u_14.classOne
	else
		v31 = v_u_3.fill(v_u_14.classMany, {
			["N"] = p30.classes
		})
	end
	return v_u_3.fill(v_u_14.cards, {
		["CLASSES"] = v31,
		["TOP"] = p30.top,
		["PENDING"] = v_u_21(p30.pending),
		["CARDS"] = v_u_21(p30.cards)
	})
end
function v12.mount(p33, p34, p_u_35) -- name: mount
	-- upvalues: (copy) v_u_4, (copy) v_u_6, (copy) v_u_8, (copy) v_u_13, (copy) v_u_10, (copy) v_u_14, (copy) v_u_3, (copy) v_u_7, (copy) v_u_15, (copy) v_u_29, (copy) v_u_32, (copy) v_u_5, (copy) v_u_9, (copy) v_u_11
	local v_u_36 = v_u_4.new()
	local v_u_37 = p34.parts
	local v_u_38 = p34.texts
	local v_u_39 = false
	local v_u_40 = {}
	local v_u_41 = nil
	local v_u_42 = false
	local v_u_43 = false
	local v_u_44 = false
	local v_u_45 = 0
	local v_u_46 = v_u_6.frame({
		["Name"] = "PlayerPane",
		["Size"] = nil,
		["ZIndex"] = 3,
		["Parent"] = nil,
		["Size"] = UDim2.fromScale(1, 1),
		["Parent"] = p33
	})
	v_u_36:Add(v_u_46)
	local v47 = v_u_6.scroll
	local v48 = {
		["Name"] = "Who",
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
		["ScrollBarImageColor3"] = v_u_8.Color.Bone,
		["ScrollingDirection"] = Enum.ScrollingDirection.Y,
		["AutomaticCanvasSize"] = Enum.AutomaticSize.Y,
		["CanvasSize"] = UDim2.new(),
		["List"] = {
			["Dir"] = "Vertical",
			["Gap"] = nil,
			["HAlign"] = "Left",
			["Gap"] = v_u_13.rowGap
		},
		["Parent"] = v_u_46
	}
	local v_u_49 = v47(v48)
	v_u_10.place(v_u_49, v_u_37.who)
	local v50 = v_u_6.frame({
		["Name"] = "Card",
		["BackgroundColor3"] = nil,
		["BackgroundTransparency"] = 0.15,
		["Corner"] = nil,
		["ZIndex"] = 2,
		["Parent"] = nil,
		["BackgroundColor3"] = v_u_8.Color.SootSoft,
		["Corner"] = v_u_8.Size.Corner,
		["Parent"] = v_u_46
	})
	v_u_10.place(v50, v_u_37.card)
	local v_u_51 = v_u_10.label(v_u_46, "Name", v_u_37.name, "", "Title", v_u_38.cardName)
	local v_u_52 = v_u_10.label(v_u_46, "Handle", v_u_37.handle, "", "Small", v_u_38.small, v_u_8.Color.BoneDim)
	local v_u_53 = v_u_10.label(v_u_46, "Tier", v_u_37.tierLine, "", "Small", v_u_38.small, v_u_8.Color.Bone)
	local v_u_54 = v_u_10.label(v_u_46, "Cards", v_u_37.cardsLine, "", "Small", v_u_38.small, v_u_8.Color.Bone)
	local v_u_55 = v_u_10.label(v_u_46, "Caption", v_u_37.caption, v_u_14.setTier, "Small", v_u_38.small, v_u_8.Color.BoneDim)
	local v56 = v_u_37.note
	if v56 then
		v_u_10.label(v_u_46, "Note", v56, v_u_14.note, "Small", v_u_38.note, v_u_8.Color.BoneDim).TextWrapped = true
	end
	local v_u_57 = v_u_36:Extend()
	local v_u_58 = {}
	local v_u_59 = nil
	local function v_u_73(p60, p61, p62, p63, p64) -- name: answer
		-- upvalues: (ref) v_u_14, (copy) p_u_35, (ref) v_u_3, (ref) v_u_7
		local v65 = v_u_14.answers
		local v66
		if p61 then
			v66 = v65[p60]
		else
			v66 = v65[p62 or ""] or v65.other
		end
		local v67 = p_u_35.say
		local v68 = v_u_3.fill
		local v69 = v66.text
		local v70 = {
			["NAME"] = string.upper(p63)
		}
		local v71 = p64 or 0
		local v72
		if v71 == 0 then
			v72 = v_u_14.tierZero
		else
			v72 = tostring(v71)
		end
		v70.N = v72
		v67(v68(v69, v70), v66.tone)
		v_u_7.ui(p61 and "UiClick" or "UiDenied")
	end
	local function v_u_89() -- name: paintCard
		-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_44, (ref) v_u_42, (copy) v_u_51, (ref) v_u_15, (ref) v_u_43, (ref) v_u_14, (copy) v_u_52, (copy) v_u_53, (copy) v_u_54, (copy) v_u_55, (ref) v_u_3, (ref) v_u_29, (ref) v_u_32, (copy) v_u_58, (ref) v_u_59
		for _, v75 in v_u_40 do
			if v75.userId ~= v_u_41 then
				continue
			end
		end
		local v75 = nil
		local v76 = v75 ~= nil and not v_u_44
		if v76 then
			v76 = not v_u_42
		end
		if v75 == nil then
			local v77 = v_u_51
			local v78
			if v_u_42 then
				v78 = v_u_15.loading
			elseif v_u_43 then
				v78 = v_u_15.failed
			else
				v78 = v_u_14.empty
			end
			v77.Text = v78
			v_u_52.Text = ""
			v_u_53.Text = ""
			v_u_54.Text = ""
			v_u_55.Text = v_u_14.setTier
		else
			v_u_51.Text = string.upper(v75.name)
			v_u_52.Text = v_u_3.fill(v_u_14.handle, {
				["USER"] = string.upper(v75.user),
				["ID"] = v75.userId
			})
			v_u_53.Text = v_u_29(v75)
			v_u_54.Text = v_u_32(v75)
			local v79 = v_u_55
			local v80
			if v75.busy then
				v80 = v_u_14.busy
			else
				v80 = v_u_14.setTier
			end
			v79.Text = v80
		end
		for v81, v82 in v_u_58 do
			local v83 = v82.setSelected
			local v84
			if v75 == nil then
				v84 = false
			else
				v84 = v75.tier == v81
			end
			v83(v84)
			local v85 = v82.setEnabled
			local v86
			if v76 then
				if v75 == nil then
					v86 = false
				else
					v86 = not v75.busy
				end
			else
				v86 = v76
			end
			v85(v86)
		end
		local v87 = v_u_59.setEnabled
		local v88 = v76 and (v75 ~= nil and not v75.busy)
		if v88 then
			v88 = v75.variant == "cards"
		end
		v87(v88)
	end
	local function v_u_119() -- name: drawWho
		-- upvalues: (copy) v_u_57, (ref) v_u_40, (ref) v_u_10, (copy) v_u_49, (copy) v_u_37, (ref) v_u_42, (ref) v_u_15, (ref) v_u_43, (ref) v_u_14, (copy) v_u_38, (ref) v_u_8, (ref) v_u_41, (ref) v_u_6, (ref) v_u_5, (ref) v_u_13, (ref) v_u_9, (ref) v_u_39, (ref) v_u_7, (copy) v_u_119, (copy) v_u_89
		v_u_57:Clean()
		if #v_u_40 == 0 then
			local v90 = v_u_10.label
			local v91 = v_u_49
			local v92 = "Note"
			local v93 = {
				["x"] = 0,
				["y"] = 0,
				["w"] = nil,
				["h"] = nil,
				["w"] = v_u_37.whoRow.w,
				["h"] = v_u_37.whoRow.h
			}
			local v94
			if v_u_42 then
				v94 = v_u_15.loading
			elseif v_u_43 then
				v94 = v_u_15.failed
			else
				v94 = v_u_14.empty
			end
			v_u_57:Add((v90(v91, v92, v93, v94, "Label", v_u_38.key, v_u_8.Color.BoneDim, Enum.TextXAlignment.Center)))
		else
			for v95, v96 in v_u_40 do
				local v97 = v96.userId == v_u_41
				local v98 = v_u_6.button
				local v99 = {
					["Name"] = nil,
					["LayoutOrder"] = nil,
					["Size"] = nil,
					["BackgroundColor3"] = nil,
					["BackgroundTransparency"] = nil,
					["Corner"] = nil,
					["Text"] = "",
					["AutoButtonColor"] = false,
					["Selectable"] = true,
					["SelectionImageObject"] = nil,
					["ZIndex"] = 3,
					["Parent"] = nil,
					["Name"] = ("Who%*"):format(v95),
					["LayoutOrder"] = v95,
					["Size"] = UDim2.fromOffset(v_u_37.whoRow.w, v_u_37.whoRow.h)
				}
				local v100
				if v97 then
					v100 = v_u_8.Color.Ember
				else
					v100 = v_u_8.Color.SootSoft
				end
				v99.BackgroundColor3 = v100
				v99.BackgroundTransparency = v97 and 0.1 or 0.15
				v99.Corner = v_u_8.Size.Corner
				v99.SelectionImageObject = v_u_5.focusRing()
				v99.Parent = v_u_49
				local v101 = v98(v99)
				v_u_57:Add(v101)
				local v102 = not v96.you and 0 or v_u_13.tagW
				local v103 = v_u_10.label
				local v104 = "Name"
				local v105 = {
					["x"] = 8,
					["y"] = 0,
					["w"] = nil,
					["h"] = nil
				}
				local v106 = v_u_37.whoRow.w - 16 - v102
				v105.w = math.max(0, v106)
				v105.h = v_u_37.whoRow.h
				local v107 = string.upper(v96.name)
				local v108 = "Label"
				local v109 = v_u_38.small
				local v110
				if v97 then
					v110 = v_u_8.Color.Soot
				else
					v110 = v_u_8.Color.Bone
				end
				v103(v101, v104, v105, v107, v108, v109, v110).ZIndex = 4
				if v96.you then
					local v111 = v_u_10.label
					local v112 = "You"
					local v113 = {
						["x"] = nil,
						["y"] = 0,
						["w"] = nil,
						["h"] = nil,
						["x"] = v_u_37.whoRow.w - 8 - v102,
						["w"] = v102,
						["h"] = v_u_37.whoRow.h
					}
					local v114 = v_u_14.you
					local v115 = "Small"
					local v116 = v_u_38.note
					local v117
					if v97 then
						v117 = v_u_8.Color.Soot
					else
						v117 = v_u_8.Color.BoneDim
					end
					v111(v101, v112, v113, v114, v115, v116, v117, Enum.TextXAlignment.Right).ZIndex = 4
				end
				local v_u_118 = v96.userId
				v_u_57:Add(v_u_9.activated(v101, function()
					-- upvalues: (ref) v_u_39, (ref) v_u_41, (copy) v_u_118, (ref) v_u_7, (ref) v_u_119, (ref) v_u_89
					if not v_u_39 and v_u_41 ~= v_u_118 then
						v_u_41 = v_u_118
						v_u_7.ui("UiClick")
						v_u_119()
						v_u_89()
					end
				end))
			end
		end
	end
	local function v_u_130() -- name: refresh
		-- upvalues: (ref) v_u_39, (ref) v_u_45, (ref) v_u_42, (ref) v_u_43, (copy) v_u_89, (ref) v_u_40, (copy) v_u_119, (copy) p_u_35, (ref) v_u_41, (ref) v_u_14
		if not v_u_39 then
			v_u_45 = v_u_45 + 1
			local v_u_120 = v_u_45
			v_u_42 = true
			v_u_43 = false
			v_u_89()
			if #v_u_40 == 0 then
				v_u_119()
			end
			task.spawn(function()
				-- upvalues: (ref) p_u_35, (ref) v_u_39, (copy) v_u_120, (ref) v_u_45, (ref) v_u_42, (ref) v_u_40, (ref) v_u_41, (ref) v_u_43, (ref) v_u_14, (ref) v_u_119, (ref) v_u_89
				local v121, v122, v123 = p_u_35.players()
				if v_u_39 or v_u_120 ~= v_u_45 then
					return
				else
					v_u_42 = false
					if v121 and type(v123) == "table" then
						v_u_40 = v123
						local v124 = false
						for _, v125 in v_u_40 do
							if v125.userId ~= v_u_41 then
								continue
							end
							v124 = true
						end
						if not v124 then
							local v126 = v_u_40[1]
							local v127
							if v126 then
								v127 = v126.userId
							else
								v127 = nil
							end
							v_u_41 = v127
						end
					else
						v_u_43 = #v_u_40 == 0
						local v128 = v_u_14.answers
						local v129 = v128[v122 or ""] or v128.other
						p_u_35.say(v129.text, v129.tone)
					end
					if not v_u_39 then
						v_u_119()
						v_u_89()
					end
				end
			end)
		end
	end
	local function v_u_136(p_u_131) -- name: setTier
		-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_39, (ref) v_u_44, (ref) v_u_42, (copy) v_u_89, (ref) v_u_7, (copy) p_u_35, (copy) v_u_73, (ref) v_u_130
		for _, v_u_133 in v_u_40 do
			if v_u_133.userId ~= v_u_41 then
				continue
			end
		end
		local v_u_133 = nil
		if not v_u_39 and (not v_u_44 and (not v_u_42 and (v_u_133 ~= nil and (not v_u_133.busy and v_u_133.tier ~= p_u_131)))) then
			v_u_44 = true
			v_u_89()
			v_u_7.ui("UiClick")
			task.spawn(function()
				-- upvalues: (ref) p_u_35, (copy) v_u_133, (copy) p_u_131, (ref) v_u_44, (ref) v_u_39, (ref) v_u_73, (ref) v_u_130
				local v134, v135 = p_u_35.setTier(v_u_133.userId, p_u_131)
				v_u_44 = false
				if not v_u_39 then
					v_u_73("tier", v134, v135, v_u_133.name, p_u_131)
					v_u_130()
				end
			end)
		end
	end
	local function v142() -- name: reset
		-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_39, (ref) v_u_44, (ref) v_u_42, (ref) v_u_7, (ref) v_u_11, (copy) p_u_35, (copy) v_u_73, (ref) v_u_130
		for _, v138 in v_u_40 do
			if v138.userId ~= v_u_41 then
				continue
			end
		end
		local v138 = nil
		if not v_u_39 and (not v_u_44 and (not v_u_42 and (v138 ~= nil and (not v138.busy and v138.variant == "cards")))) then
			v_u_7.ui("UiClick")
			v_u_11.open(v138, {
				["reset"] = p_u_35.resetCards,
				["answer"] = function(p139, p140, p141) -- name: answer
					-- upvalues: (ref) v_u_39, (ref) v_u_73, (ref) v_u_130
					if not v_u_39 then
						v_u_73("reset", p139, p140, p141, nil)
						v_u_130()
					end
				end
			})
		end
	end
	local v143 = v_u_130
	for v_u_144 = 0, 3 do
		local v145 = v_u_10.key
		local v146
		if v_u_144 == 0 then
			v146 = v_u_14.tierZero
		else
			v146 = tostring(v_u_144)
		end
		local v147 = v145(v_u_46, v146, function()
			-- upvalues: (copy) v_u_136, (copy) v_u_144
			v_u_136(v_u_144)
		end)
		v147.button.Name = ("Tier%*"):format(v_u_144)
		v147.button.TextSize = v_u_38.key
		v_u_10.place(v147.button, v_u_37[("tier%*"):format(v_u_144)])
		v_u_58[v_u_144] = v147
	end
	v_u_59 = v_u_10.key(v_u_46, v_u_14.reset, v142, v_u_8.Color[v_u_13.resetFace])
	v_u_59.button.Name = "ResetCards"
	v_u_59.button.TextSize = v_u_38.key
	v_u_10.place(v_u_59.button, v_u_37.reset)
	v_u_36:Add(function()
		-- upvalues: (ref) v_u_11
		local v148 = v_u_11.current()
		if v148 then
			v148.close()
		end
	end)
	if not v_u_39 then
		v_u_119()
		v_u_89()
	end
	v143()
	return {
		["refresh"] = v143,
		["pick"] = function(p149) -- name: pick
			-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_39, (copy) v_u_119, (copy) v_u_89
			for _, v150 in v_u_40 do
				if v150.userId ~= p149 then
					continue
				end
				v_u_41 = p149
				if not v_u_39 then
					v_u_119()
					v_u_89()
				end
			end
		end,
		["setTier"] = v_u_136,
		["reset"] = v142,
		["destroy"] = function() -- name: destroy
			-- upvalues: (ref) v_u_39, (copy) v_u_36
			if not v_u_39 then
				v_u_39 = true
				v_u_36:Clean()
			end
		end,
		["state"] = function() -- name: state
			-- upvalues: (ref) v_u_40, (ref) v_u_41, (ref) v_u_42, (ref) v_u_43, (ref) v_u_44, (copy) v_u_51, (copy) v_u_52, (copy) v_u_53, (copy) v_u_54, (copy) v_u_55, (ref) v_u_59, (copy) v_u_46
			local v151 = {}
			for _, v152 in v_u_40 do
				local v153 = string.upper
				local v154 = v152.name
				table.insert(v151, v153(v154))
			end
			for _, v156 in v_u_40 do
				if v156.userId ~= v_u_41 then
					continue
				end
			end
			local v156 = nil
			local v157 = {
				["rows"] = v151,
				["picked"] = v_u_41,
				["loading"] = v_u_42,
				["refused"] = v_u_43,
				["sending"] = v_u_44,
				["name"] = v_u_51.Text,
				["handle"] = v_u_52.Text,
				["tier"] = v_u_53.Text,
				["cards"] = v_u_54.Text,
				["caption"] = v_u_55.Text
			}
			local v158
			if v156 then
				v158 = v156.tier
			else
				v158 = nil
			end
			v157.tierShown = v158
			v157.resetOn = v_u_59.button.Active
			v157.root = v_u_46
			return v157
		end
	}
end
return v12