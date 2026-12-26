local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = require(v1.Shared.Config.Moderation)
local v_u_3 = require(v1.Shared.Logic.ModCommand)
local v_u_4 = require(v1.Shared.Logic.ModLayout)
require(v1.Shared.Types.Moderation)
local v_u_5 = require(v1.Shared.Util.Trove)
require(v1.Client.UI.Button)
local v_u_6 = require(v1.Client.UI.Create)
local v_u_7 = require(v1.Client.Audio.Sfx)
local v_u_8 = require(v1.Client.UI.Theme)
local v_u_9 = require(v1.Client.UI.Toast)
local v_u_10 = require(script.Parent.Parts)
local v_u_11 = require(script.Parent.PlayerTab)
local v_u_12 = require(script.Parent.StatsTab)
local v13 = {}
local v_u_14 = v_u_2.ui
local v_u_15 = v_u_14.admin
local v_u_16 = v_u_2.words.admin
local v_u_17 = {
	"reports",
	"appeals",
	"bans",
	"player",
	"stats"
}
local v_u_18 = { "reports", "appeals", "bans" }
local v_u_19 = nil
function v13.current() -- name: current
	-- upvalues: (ref) v_u_19
	return v_u_19
end
local function v_u_34(p20) -- name: reasonsOf
	-- upvalues: (copy) v_u_16, (copy) v_u_2, (copy) v_u_3
	local v21 = v_u_16.details
	local v22 = {}
	for v23, v24 in v_u_2.report.reasons do
		local v25 = p20.reasons[v24] or 0
		if v25 <= 0 then
			continue
		end
		table.insert(v22, {
			["id"] = v24,
			["n"] = v25,
			["at"] = v23
		})
	end
	if #v22 == 0 then
		return nil
	end
	table.sort(v22, function(p26, p27)
		if p26.n == p27.n then
			return p26.at < p27.at
		else
			return p26.n > p27.n
		end
	end)
	local v28 = {}
	for _, v29 in v22 do
		local v30 = v_u_2.words.reasons[v29.id] or string.upper(v29.id)
		local v31 = v_u_3.fill
		local v32 = v21.reasonItem
		local v33 = {
			["REASON"] = v30,
			["N"] = v29.n
		}
		table.insert(v28, v31(v32, v33))
	end
	return v_u_3.fill(v21.reason, {
		["REASONS"] = table.concat(v28, v21.reasonSep)
	})
end
local function v_u_65(p35, p36) -- name: evidenceOf
	-- upvalues: (copy) v_u_16, (copy) v_u_3, (copy) v_u_34
	local v37 = v_u_16.details
	local v38 = v_u_3.fill
	local v39 = v37.fly
	local v40 = {
		["N"] = p35.severe
	}
	table.insert(p36, v38(v39, v40))
	local v41 = v_u_3.fill
	local v42 = v37.hover
	local v43 = {}
	local v44 = p35.hoverS + 0.5
	v43.N = math.floor(v44)
	table.insert(p36, v41(v42, v43))
	local v45 = v_u_3.fill
	local v46 = v37.speed
	local v47 = {
		["N"] = p35.speed
	}
	table.insert(p36, v45(v46, v47))
	if p35.noclip > 0 then
		local v48 = v_u_3.fill
		local v49 = v37.noclip
		local v50 = {
			["N"] = p35.noclip
		}
		table.insert(p36, v48(v49, v50))
	end
	local v51 = p35.reach or 0
	local v52 = p35.suspect or 0
	local v53 = p35.worst or 0
	if v51 > 0 then
		local v54 = v_u_3.fill
		local v55 = v37.reach
		table.insert(p36, v54(v55, {
			["N"] = v51
		}))
	end
	if v52 > 0 then
		local v56 = v_u_3.fill
		local v57 = v37.suspect
		table.insert(p36, v56(v57, {
			["N"] = v52
		}))
	end
	if v53 > 0 then
		local v58 = v_u_3.fill
		local v59 = v37.worst
		table.insert(p36, v58(v59, {
			["N"] = v53
		}))
	end
	local v60 = v_u_3.fill
	local v61 = v37.rejects
	local v62 = {
		["N"] = p35.rejects
	}
	table.insert(p36, v60(v61, v62))
	local v63 = v_u_3.fill(v37.reports, {
		["N"] = p35.reporters
	})
	local v64 = v_u_34(p35)
	if v64 then
		v63 = v63 .. " " .. v64
	end
	table.insert(p36, v63)
end
local function v_u_87(p66, p67, p68) -- name: detailsOf
	-- upvalues: (copy) v_u_16, (copy) v_u_65, (copy) v_u_3
	local v69 = v_u_16.details
	local v70 = {}
	if p66 == "reports" then
		if p67.held then
			local v71 = v69.held
			table.insert(v70, v71)
		end
		v_u_65(p67, v70)
		return table.concat(v70, v69.sep)
	end
	local v72 = p67.ban
	if v72 then
		local v73 = v_u_3.reasonText
		local v74 = v72.reason
		table.insert(v70, v73(v74))
		if p66 == "appeals" then
			local v75 = v_u_3.describe
			local v76
			if v72.untilAt == 0 then
				v76 = 0
			else
				local v77 = v72.untilAt - v72.at
				v76 = math.max(60, v77)
			end
			table.insert(v70, v75(v76))
		end
	end
	if p67.by then
		local v78 = v_u_3.fill
		local v79 = v_u_16.by
		local v80 = {
			["NAME"] = string.upper(p67.by)
		}
		table.insert(v70, v78(v79, v80))
	end
	if v72 then
		local v81
		if v72.untilAt == 0 then
			v81 = v_u_16.perm
		else
			local v82 = v_u_3.fill
			local v83 = v_u_16.ends
			local v84 = {}
			local v85 = v_u_3.left
			local v86 = v72.untilAt - p68
			v84.LEFT = v85((math.max(60, v86)))
			v81 = v82(v83, v84)
		end
		table.insert(v70, v81)
	end
	if p66 == "bans" then
		v_u_65(p67, v70)
	end
	return table.concat(v70, v69.sep)
end
local function v_u_89(p88) -- name: actionsOf
	-- upvalues: (copy) v_u_16, (copy) v_u_15
	return p88 == "reports" and {
		{
			["action"] = "clear",
			["word"] = nil,
			["face"] = nil,
			["word"] = v_u_16.clear,
			["face"] = v_u_15.colors.clear
		},
		{
			["action"] = "ban",
			["word"] = nil,
			["face"] = nil,
			["word"] = v_u_16.ban,
			["face"] = v_u_15.colors.ban
		}
	} or (p88 == "appeals" and {
		{
			["action"] = "uphold",
			["word"] = nil,
			["face"] = nil,
			["word"] = v_u_16.uphold,
			["face"] = v_u_15.colors.uphold
		},
		{
			["action"] = "lift",
			["word"] = nil,
			["face"] = nil,
			["word"] = v_u_16.lift,
			["face"] = v_u_15.colors.lift
		}
	} or {
		{
			["action"] = "unban",
			["word"] = nil,
			["face"] = nil,
			["word"] = v_u_16.unban,
			["face"] = v_u_15.colors.unban
		}
	})
end
local function v_u_90() -- name: later
	return false, "TryLater", nil
end
function v13.open(p91, p_u_92) -- name: open
	-- upvalues: (ref) v_u_19, (copy) v_u_5, (copy) v_u_17, (copy) v_u_7, (copy) v_u_10, (copy) v_u_4, (copy) v_u_14, (copy) v_u_8, (copy) v_u_6, (copy) v_u_9, (copy) v_u_16, (copy) v_u_3, (copy) v_u_2, (copy) v_u_89, (copy) v_u_87, (copy) v_u_18, (copy) v_u_15, (copy) v_u_11, (copy) v_u_90, (copy) v_u_12
	local v93 = v_u_19
	if v93 then
		v93.close()
	end
	local v_u_94 = v_u_5.new()
	local v_u_95 = false
	local v_u_96 = nil
	local v_u_97 = not (p91 and table.find(v_u_17, p91)) and "reports" or p91
	local v_u_98 = nil
	local v_u_99 = {}
	local v_u_100 = false
	local v_u_101 = false
	local v_u_102 = false
	local v_u_103 = 0
	local v_u_104 = ""
	local v_u_105 = {}
	local v_u_106 = {}
	local function v109() -- name: close
		-- upvalues: (ref) v_u_95, (ref) v_u_19, (ref) v_u_96, (ref) v_u_98, (copy) v_u_94, (ref) v_u_7, (copy) p_u_92
		if not v_u_95 then
			v_u_95 = true
			if v_u_19 == v_u_96 then
				v_u_19 = nil
			end
			local v107 = v_u_98
			v_u_98 = nil
			if v107 then
				v107.destroy()
			end
			v_u_94:Clean()
			v_u_7.ui("UiClose")
			local v108 = p_u_92.closed
			if v108 then
				v108()
			end
		end
	end
	local v_u_110 = v_u_10.screen()
	local v_u_111 = v_u_4.admin(v_u_110)
	local v_u_112 = v_u_10.modal("ModAdmin", v_u_14.z.admin, {
		["color"] = v_u_8.Color.Soot,
		["alpha"] = v_u_14.dim
	}, v109)
	v_u_94:Add(function()
		-- upvalues: (copy) v_u_112
		v_u_112.trove:Clean()
	end)
	local v_u_113 = v_u_10.sheet(v_u_112, v_u_111, "AdminPanel")
	local v_u_114 = v_u_111.parts
	local v_u_115 = v_u_111.texts
	local v_u_116 = v_u_10.label(v_u_113.panel, "Status", v_u_114.status, "", "Small", v_u_115.status, v_u_8.Color.Bone)
	local v117 = v_u_10.key(v_u_113.panel, "X", v109)
	v117.button.Name = "Close"
	v117.button.TextSize = v_u_115.key
	v_u_10.place(v117.button, v_u_114.close)
	local v_u_118 = v_u_6.scroll({
		["Name"] = "Rows",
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
			["Gap"] = 4,
			["HAlign"] = "Center"
		},
		["Parent"] = v_u_113.panel
	})
	v_u_10.place(v_u_118, v_u_114.list)
	local v_u_119 = v_u_94:Extend()
	local v_u_120 = v_u_114.list.w - 12
	local v_u_121 = nil
	local v_u_122 = nil
	local v_u_123 = nil
	local function v_u_126(p124, p125) -- name: say
		-- upvalues: (ref) v_u_104, (copy) v_u_116, (ref) v_u_9
		v_u_104 = p124
		v_u_116.Text = p124
		v_u_116.TextColor3 = v_u_9.toneColor(p125)
	end
	local function v_u_135(p127, p128, p129, p130) -- name: answer
		-- upvalues: (ref) v_u_16, (ref) v_u_3, (ref) v_u_104, (copy) v_u_116, (ref) v_u_9, (ref) v_u_7
		local v131 = v_u_16.answers
		local v132
		if p128 then
			v132 = v131[p127]
		else
			v132 = v131[p129 or ""] or v131.other
		end
		local v133 = v_u_3.fill(v132.text, {
			["NAME"] = string.upper(p130)
		})
		local v134 = v132.tone
		v_u_104 = v133
		v_u_116.Text = v133
		v_u_116.TextColor3 = v_u_9.toneColor(v134)
		if p128 then
			v_u_7.ui("UiClick")
		else
			v_u_7.ui("UiDenied")
		end
	end
	local function v_u_139(p136) -- name: drop
		-- upvalues: (ref) v_u_99, (ref) v_u_121
		for v137, v138 in v_u_99 do
			if v138.userId ~= p136 then
				continue
			end
			table.remove(v_u_99, v137)
		end
		v_u_121()
	end
	local function v_u_154(p140, p_u_141) -- name: press
		-- upvalues: (ref) v_u_99, (ref) v_u_95, (copy) v_u_105, (ref) v_u_7, (copy) p_u_92, (ref) v_u_2, (copy) v_u_135, (copy) v_u_139
		local v142 = v_u_99[p140]
		if v_u_95 or (v142 == nil or v_u_105[v142.userId]) then
			return
		else
			local v_u_143 = v142.userId
			local v_u_144 = v142.name
			if p_u_141 == "ban" then
				v_u_7.ui("UiClick")
				local v145 = p_u_92.ban
				local v146 = 0
				local v147 = nil
				for _, v148 in v_u_2.report.reasons do
					local v149 = v142.reasons[v148] or 0
					if v146 >= v149 then
						continue
					end
					v147 = v148
					v146 = v149
				end
				v145(v_u_143, v_u_144, v147)
			else
				v_u_105[v_u_143] = true
				task.spawn(function()
					-- upvalues: (copy) p_u_141, (ref) p_u_92, (copy) v_u_143, (ref) v_u_105, (ref) v_u_95, (ref) v_u_135, (copy) v_u_144, (ref) v_u_139
					local v150, v151, v152
					if p_u_141 == "clear" then
						v150, v151 = p_u_92.clear(v_u_143)
						v152 = "cleared"
					elseif p_u_141 == "unban" then
						v150, v151 = p_u_92.unban(v_u_143)
						v152 = "unbanned"
					else
						local v153 = p_u_141 == "lift" and "lift" or "uphold"
						v150, v151 = p_u_92.decide(v_u_143, v153)
						if p_u_141 == "lift" then
							v152 = "lifted"
						else
							v152 = "upheld"
						end
					end
					v_u_105[v_u_143] = nil
					if not v_u_95 then
						v_u_135(v152, v150, v151, v_u_144)
						if v150 or (v151 == "NotBanned" or v151 == "NoAppeal") then
							v_u_139(v_u_143)
						end
					end
				end)
			end
		end
	end
	local function v_u_175(p_u_155, p156) -- name: rowFrame
		-- upvalues: (ref) v_u_89, (ref) v_u_97, (ref) v_u_4, (copy) v_u_120, (copy) v_u_110, (ref) v_u_6, (ref) v_u_8, (copy) v_u_118, (copy) v_u_119, (ref) v_u_10, (copy) v_u_115, (ref) v_u_3, (copy) p_u_92, (ref) v_u_87, (copy) v_u_154, (ref) v_u_122
		local v157 = v_u_89(v_u_97)
		local v158 = v_u_4.adminRow(v_u_120, v_u_97, #v157, v_u_110)
		local v159 = v_u_6.frame({
			["Name"] = nil,
			["LayoutOrder"] = nil,
			["Size"] = nil,
			["BackgroundColor3"] = nil,
			["BackgroundTransparency"] = 0.15,
			["Corner"] = nil,
			["ZIndex"] = 3,
			["Parent"] = nil,
			["Name"] = ("Row%*"):format(p_u_155),
			["LayoutOrder"] = p_u_155,
			["Size"] = UDim2.fromOffset(v_u_120, v158.h),
			["BackgroundColor3"] = v_u_8.Color.SootSoft,
			["Corner"] = v_u_8.Size.Corner,
			["Parent"] = v_u_118
		})
		v_u_119:Add(v159)
		local v160 = v_u_10.label(v159, "Name", v158.name, string.upper(p156.name), "Title", v_u_115.name)
		if v_u_97 == "reports" then
			local v161 = v_u_10.label
			local v162 = v158.name
			local v163 = v_u_3.ago
			local v164 = p_u_92.now() - p156.lastAt
			v161(v159, "Ago", v162, v163((math.max(0, v164))), "Small", v_u_115.detail, v_u_8.Color.BoneDim, Enum.TextXAlignment.Right).ZIndex = 4
			v160.Size = UDim2.fromOffset(v158.name.w * 0.62, v158.name.h)
		end
		v_u_10.label(v159, "Detail", v158.detail, v_u_87(v_u_97, p156, p_u_92.now()), "Small", v_u_115.detail)
		local v165 = v158.text
		local v166 = p156.appeal
		if v165 and v166 then
			local v167 = v_u_10.label(v159, "Text", v165, string.upper(v166.text), "Small", v_u_115.detail, v_u_8.Color.Bone)
			v167.TextWrapped = true
			v167.TextYAlignment = Enum.TextYAlignment.Top
		end
		for v168, v_u_169 in v157 do
			local v170 = v_u_10.key
			local v171 = v_u_169.word
			local function v172()
				-- upvalues: (ref) v_u_154, (copy) p_u_155, (copy) v_u_169
				v_u_154(p_u_155, v_u_169.action)
			end
			local v173 = v_u_169.face
			local v174 = v170(v159, v171, v172, v_u_8.Color[v173] or v_u_8.Color.Bone)
			v174.button.Name = ("Key_%*"):format(v_u_169.action)
			v174.button.TextSize = v_u_115.key
			v174.button.ZIndex = 4
			v_u_10.place(v174.button, v158.keys[v168])
			if p_u_155 ~= 1 or v168 ~= 1 then
				continue
			end
			v_u_122 = v174.button
		end
	end
	local function v_u_187() -- name: draw
		-- upvalues: (ref) v_u_122, (copy) v_u_119, (ref) v_u_95, (copy) v_u_106, (ref) v_u_97, (ref) v_u_18, (ref) v_u_99, (ref) v_u_101, (ref) v_u_100, (ref) v_u_10, (copy) v_u_118, (copy) v_u_120, (ref) v_u_15, (ref) v_u_16, (ref) v_u_102, (copy) v_u_115, (ref) v_u_8, (copy) v_u_175, (ref) v_u_6, (copy) v_u_114, (ref) v_u_123
		v_u_122 = nil
		v_u_119:Clean()
		if v_u_95 then
			return
		else
			for v176, v177 in v_u_106 do
				v177.setSelected(v176 == v_u_97)
			end
			if table.find(v_u_18, v_u_97) == nil then
				return
			elseif #v_u_99 == 0 and (v_u_101 or not v_u_100) then
				local v178 = v_u_10.label
				local v179 = v_u_118
				local v180 = "Note"
				local v181 = {
					["x"] = 0,
					["y"] = 0,
					["w"] = nil,
					["h"] = nil,
					["w"] = v_u_120,
					["h"] = v_u_15.row
				}
				local v182
				if v_u_101 then
					v182 = v_u_16.loading
				elseif v_u_102 then
					v182 = v_u_16.failed
				else
					v182 = v_u_16.empty
				end
				v_u_119:Add((v178(v179, v180, v181, v182, "Label", v_u_115.key, v_u_8.Color.BoneDim, Enum.TextXAlignment.Center)))
			else
				for v183, v184 in v_u_99 do
					v_u_175(v183, v184)
				end
				if v_u_100 or v_u_101 and #v_u_99 > 0 then
					local v185 = v_u_6.frame({
						["Name"] = "Foot",
						["LayoutOrder"] = nil,
						["Size"] = nil,
						["ZIndex"] = 3,
						["Parent"] = nil,
						["LayoutOrder"] = #v_u_99 + 1,
						["Size"] = UDim2.fromOffset(v_u_120, v_u_114.more.h + 8),
						["Parent"] = v_u_118
					})
					v_u_119:Add(v185)
					if v_u_101 then
						v_u_10.label(v185, "Note", {
							["x"] = 0,
							["y"] = 0,
							["w"] = nil,
							["h"] = nil,
							["w"] = v_u_120,
							["h"] = v_u_114.more.h
						}, v_u_16.loading, "Label", v_u_115.key, v_u_8.Color.BoneDim, Enum.TextXAlignment.Center)
						return
					end
					local v186 = v_u_10.key(v185, v_u_16.more, function()
						-- upvalues: (ref) v_u_123
						v_u_123("next")
					end)
					v186.button.Name = "More"
					v186.button.TextSize = v_u_115.key
					v_u_10.place(v186.button, {
						["x"] = nil,
						["y"] = 4,
						["w"] = nil,
						["h"] = nil,
						["x"] = (v_u_120 - v_u_114.more.w) / 2,
						["w"] = v_u_114.more.w,
						["h"] = v_u_114.more.h
					})
				end
			end
		end
	end
	v_u_121 = function() -- name: render
		-- upvalues: (copy) v_u_187, (ref) v_u_95, (copy) v_u_106, (ref) v_u_97, (ref) v_u_10, (copy) v_u_112, (ref) v_u_122
		v_u_187()
		if not v_u_95 then
			local v188 = v_u_106[v_u_97]
			local v189 = v_u_10.focus
			local v190 = v_u_112
			local v191 = v_u_122
			if not v191 then
				if v188 then
					v191 = v188.button
				else
					v191 = nil
				end
			end
			v189(v190, v191)
		end
	end
	v_u_123 = function(p_u_192, p_u_193) -- name: fetch
		-- upvalues: (ref) v_u_95, (ref) v_u_101, (ref) v_u_18, (ref) v_u_97, (ref) v_u_103, (ref) v_u_102, (ref) v_u_99, (ref) v_u_100, (ref) v_u_121, (copy) p_u_92, (ref) v_u_15, (ref) v_u_123, (ref) v_u_16, (ref) v_u_104, (copy) v_u_116, (ref) v_u_9
		if not v_u_95 and (not v_u_101 or p_u_192 ~= "next") and table.find(v_u_18, v_u_97) ~= nil then
			v_u_103 = v_u_103 + 1
			local v_u_194 = v_u_103
			local v_u_195 = v_u_97
			v_u_101 = true
			v_u_102 = false
			if p_u_192 == "first" then
				v_u_99 = {}
				v_u_100 = false
			end
			v_u_121()
			task.spawn(function()
				-- upvalues: (ref) p_u_92, (copy) v_u_195, (copy) p_u_192, (ref) v_u_95, (copy) v_u_194, (ref) v_u_103, (ref) v_u_101, (ref) v_u_99, (ref) v_u_100, (copy) p_u_193, (ref) v_u_15, (ref) v_u_123, (ref) v_u_102, (ref) v_u_16, (ref) v_u_104, (ref) v_u_116, (ref) v_u_9, (ref) v_u_121
				local v196, v197, v198 = p_u_92.list(v_u_195, p_u_192)
				if not v_u_95 and v_u_194 == v_u_103 then
					v_u_101 = false
					if v196 and v198 then
						for _, v199 in v198.rows do
							local v200 = v_u_99
							table.insert(v200, v199)
						end
						v_u_100 = v198.more
						local v201 = p_u_193 or 0
						if #v198.rows == 0 and (v_u_100 and v201 < v_u_15.skipEmpty) then
							v_u_123("next", v201 + 1)
							return
						end
					else
						v_u_100 = false
						v_u_102 = #v_u_99 == 0
						local v202 = v_u_16.answers
						local v203 = v202[v197 or ""] or v202.other
						local v204 = v203.text
						local v205 = v203.tone
						v_u_104 = v204
						v_u_116.Text = v204
						v_u_116.TextColor3 = v_u_9.toneColor(v205)
					end
					v_u_121()
				end
			end)
		end
	end
	local function v_u_209(p206) -- name: mountPane
		-- upvalues: (ref) v_u_98, (ref) v_u_18, (copy) v_u_118, (ref) v_u_103, (ref) v_u_101, (ref) v_u_99, (ref) v_u_100, (ref) v_u_11, (copy) v_u_113, (ref) v_u_4, (copy) v_u_110, (copy) p_u_92, (ref) v_u_90, (copy) v_u_126, (ref) v_u_12
		local v207 = v_u_98
		v_u_98 = nil
		if v207 then
			v207.destroy()
		end
		local v208 = table.find(v_u_18, p206) ~= nil
		v_u_118.Visible = v208
		if v208 then
			return
		else
			v_u_103 = v_u_103 + 1
			v_u_101 = false
			v_u_99 = {}
			v_u_100 = false
			if p206 == "player" then
				v_u_98 = v_u_11.mount(v_u_113.panel, v_u_4.admin(v_u_110, "player"), {
					["players"] = p_u_92.players or v_u_90,
					["setTier"] = p_u_92.setTier or v_u_90,
					["resetCards"] = p_u_92.resetCards or v_u_90,
					["say"] = v_u_126
				})
			else
				v_u_98 = v_u_12.mount(v_u_113.panel, v_u_4.admin(v_u_110, "stats"), {
					["stats"] = p_u_92.stats or v_u_90,
					["say"] = v_u_126
				})
			end
		end
	end
	local function v_u_211(p210) -- name: show
		-- upvalues: (ref) v_u_95, (ref) v_u_17, (ref) v_u_97, (ref) v_u_7, (copy) v_u_209, (ref) v_u_18, (ref) v_u_123, (ref) v_u_121
		if v_u_95 or table.find(v_u_17, p210) == nil then
			return
		else
			v_u_97 = p210
			v_u_7.ui("UiClick")
			v_u_209(p210)
			if table.find(v_u_18, p210) == nil then
				v_u_121()
			else
				v_u_123("first")
			end
		end
	end
	local v_u_212 = v_u_100
	local v_u_213 = v_u_104
	local v_u_214 = v_u_102
	local v_u_215 = v_u_101
	local v_u_216 = v_u_99
	local v_u_217 = v_u_98
	local v_u_218 = v_u_123
	local v219 = v_u_121
	local v_u_220 = v_u_97
	for v221, v_u_222 in v_u_17 do
		local v223 = v_u_10.key(v_u_113.panel, v_u_16.tabs[v_u_222], function()
			-- upvalues: (copy) v_u_211, (copy) v_u_222
			v_u_211(v_u_222)
		end)
		v223.button.Name = ("Tab_%*"):format(v_u_222)
		v223.button.TextSize = v_u_115.tab
		v_u_10.place(v223.button, v_u_114[("tab%*"):format(v221)])
		v_u_106[v_u_222] = v223
	end
	local v_u_224 = v_u_10.appear(v_u_113)
	v_u_7.ui("UiOpen")
	v_u_209(v_u_220)
	if table.find(v_u_18, v_u_220) == nil then
		v219()
	else
		v_u_218("first")
	end
	local v231 = {
		["show"] = v_u_211,
		["more"] = function() -- name: more
			-- upvalues: (ref) v_u_212, (ref) v_u_218
			if v_u_212 then
				v_u_218("next")
			end
		end,
		["press"] = v_u_154,
		["say"] = v_u_126,
		["drop"] = v_u_139,
		["close"] = v109,
		["pane"] = function() -- name: pane
			-- upvalues: (ref) v_u_217
			return v_u_217
		end,
		["state"] = function() -- name: state
			-- upvalues: (ref) v_u_216, (ref) v_u_220, (ref) v_u_212, (ref) v_u_215, (ref) v_u_214, (ref) v_u_213, (copy) v_u_224, (copy) v_u_111, (copy) v_u_112, (copy) v_u_118, (copy) v_u_113, (ref) v_u_217
			local v225 = {}
			for _, v226 in v_u_216 do
				local v227 = string.upper
				local v228 = v226.name
				table.insert(v225, v227(v228))
			end
			local v229 = {
				["tab"] = v_u_220,
				["rows"] = v225,
				["more"] = v_u_212,
				["loading"] = v_u_215,
				["refused"] = v_u_214,
				["status"] = v_u_213,
				["motion"] = v_u_224,
				["layout"] = v_u_111,
				["root"] = v_u_112.root,
				["list"] = v_u_118,
				["group"] = v_u_113.group
			}
			local v230
			if v_u_217 then
				v230 = v_u_217.state()
			else
				v230 = nil
			end
			v229.pane = v230
			return v229
		end
	}
	v_u_19 = v231
	return v231
end
return v13