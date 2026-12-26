local v_u_1 = game:GetService("Players")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("TextChatService")
local v_u_5 = game:GetService("Workspace")
local v_u_6 = require(v_u_2.Shared.Config.Moderation)
local v7 = require(v_u_2.Shared.Util.Log)
local v_u_8 = require(v_u_2.Shared.Logic.ModCommand)
local v_u_9 = require(v_u_2.Shared.Net.Remotes)
local v_u_10 = require(v_u_2.Shared.Util.Sandbox)
local v11 = require(v_u_2.Shared.Util.Signal)
local v_u_12 = require(v_u_2.Shared.Util.Trove)
require(v_u_2.Shared.Types.Moderation)
local v_u_13 = require(v_u_2.Client.UI.Toast)
local v14 = v_u_2.Client.Moderation
local v_u_15 = require(v14.AdminPanel)
local v_u_16 = require(v14.ConfirmSheet)
local v_u_17 = require(v14.ResetSheet)
local v_u_18 = require(v14.ReportKey)
local v_u_19 = require(v14.ReportPanel)
local v_u_20 = v7.scope("ModerationController")
local v_u_21 = v_u_6.words
local v_u_22 = v_u_6.admins.attribute
local v_u_23 = {
	["Name"] = "ModerationController",
	["Priority"] = 17,
	["Changed"] = nil,
	["Changed"] = v11.new()
}
local v_u_24 = {
	["admin"] = false
}
local v_u_25 = false
local v_u_26 = false
local v_u_27 = nil
local v_u_28 = nil
local v_u_29 = nil
local v_u_30 = {}
local v_u_31 = v_u_12.new()
local function v_u_32() -- name: now
	-- upvalues: (copy) v_u_5
	return v_u_5:GetServerTimeNow()
end
function v_u_23.state() -- name: state
	-- upvalues: (ref) v_u_24
	return v_u_24
end
function v_u_23.isAdmin() -- name: isAdmin
	-- upvalues: (ref) v_u_24, (copy) v_u_18
	return v_u_24.admin == true and true or v_u_18.isAdmin()
end
local function v_u_39(p_u_33, p34) -- name: systemLine
	-- upvalues: (copy) v_u_4, (copy) v_u_13
	local v35 = v_u_4:FindFirstChild("TextChannels")
	local v_u_36
	if v35 then
		v_u_36 = v35:FindFirstChild("RBXSystem")
	else
		v_u_36 = nil
	end
	if not (v_u_36 and (v_u_36:IsA("TextChannel") and pcall(function()
		-- upvalues: (copy) v_u_36, (copy) p_u_33
		v_u_36:DisplaySystemMessage(p_u_33)
	end))) then
		local v37 = p34 or "Neutral"
		local v38 = v37 ~= "Friendly" and (v37 ~= "Hostile" and v37 ~= "Hazard") and "Neutral" or v37
		v_u_13.show({
			["text"] = nil,
			["tone"] = nil,
			["key"] = "ModLine",
			["text"] = p_u_33,
			["tone"] = v38
		})
	end
end
function v_u_23.openReport(p40) -- name: openReport
	-- upvalues: (ref) v_u_29, (ref) v_u_28, (copy) v_u_19, (copy) v_u_9, (copy) v_u_21, (copy) v_u_13
	local v41 = v_u_29
	if p40 and (p40.from == "card" and v41) then
		local v42 = v41()
		if v42 then
			p40 = v42 ~= "" and {
				["subject"] = nil,
				["name"] = nil,
				["from"] = "card",
				["subject"] = p40.subject,
				["name"] = v42
			} or p40
		end
	end
	if p40 and p40.from == "spectate" then
		local v43 = v_u_28
		if v43 then
			local v44, v45 = v43()
			if v44 then
				p40 = v45 and {
					["subject"] = nil,
					["name"] = nil,
					["from"] = "spectate",
					["subject"] = v44,
					["name"] = v45
				} or p40
			end
		end
	end
	local v61 = {
		["targets"] = function() -- name: targets
			-- upvalues: (ref) v_u_9
			local v46, v47, v48 = v_u_9.invoke("ModTargets")
			if type(v48) == "table" then
				return v46, v47, v48
			else
				return v46, v47, nil
			end
		end,
		["report"] = function(p49, p50, p51) -- name: report
			-- upvalues: (ref) v_u_9
			local v52, v53 = v_u_9.invoke("ModReport", p49, p50, p51)
			return v52, v53
		end,
		["answer"] = function(p54, p55) -- name: answer
			-- upvalues: (ref) v_u_21, (ref) v_u_13
			local v56 = v_u_21.report.answers
			local v57
			if p54 then
				v57 = v56.ok
			else
				v57 = v56[p55 or ""] or v56.other
			end
			local v58 = v57.text
			local v59 = v57.tone
			local v60 = v59 ~= "Friendly" and (v59 ~= "Hostile" and v59 ~= "Hazard") and "Neutral" or v59
			v_u_13.show({
				["text"] = nil,
				["tone"] = nil,
				["key"] = "ModReport",
				["text"] = v58,
				["tone"] = v60
			})
		end
	}
	v_u_19.open(p40, v61)
end
local function v_u_72(p62, p63, p64, p65) -- name: banAnswer
	-- upvalues: (copy) v_u_21, (copy) v_u_8, (copy) v_u_15, (copy) v_u_13
	local v66 = v_u_21.confirm.answers
	local v67
	if p62 then
		v67 = v66.ok
	else
		v67 = v66[p63 or ""] or v66.other
	end
	local v68 = v_u_8.fill(v67.text, {
		["NAME"] = string.upper(p64)
	})
	local v69 = v_u_15.current()
	if v69 then
		v69.say(v68, v67.tone)
		if p62 then
			v69.drop(p65)
		end
	else
		local v70 = v67.tone
		local v71 = v70 ~= "Friendly" and (v70 ~= "Hostile" and v70 ~= "Hazard") and "Neutral" or v70
		v_u_13.show({
			["text"] = nil,
			["tone"] = nil,
			["key"] = "ModBan",
			["text"] = v68,
			["tone"] = v71
		})
	end
end
function v_u_23.openBan(p_u_73, p74, p75) -- name: openBan
	-- upvalues: (copy) v_u_23, (copy) v_u_16, (copy) v_u_9, (copy) v_u_72, (copy) v_u_6
	if not v_u_23.isAdmin() or type(p_u_73) ~= "number" then
		return false
	end
	local v84 = {
		["ban"] = function(p76, p77, p78) -- name: ban
			-- upvalues: (ref) v_u_9
			local v79, v80 = v_u_9.invoke("ModBan", p76, p77, p78)
			return v79, v80
		end,
		["answer"] = function(p81, p82, p83) -- name: answer
			-- upvalues: (ref) v_u_72, (copy) p_u_73
			v_u_72(p81, p82, p83, p_u_73)
		end
	}
	local v_u_85 = v_u_16.open(p_u_73, p74, p75, v84)
	if p75 == nil then
		local v_u_86 = v_u_85.state().reason
		task.spawn(function()
			-- upvalues: (ref) v_u_9, (ref) v_u_16, (copy) v_u_85, (copy) p_u_73, (ref) v_u_6, (copy) v_u_86
			local v87, _, v88 = v_u_9.invoke("ModTargets")
			if v87 and (type(v88) == "table" and v_u_16.current() == v_u_85) then
				for _, v89 in v88 do
					if type(v89) ~= "table" or v89.ref ~= p_u_73 then
						continue
					end
					local v90 = v89.top
					if type(v90) == "string" and (table.find(v_u_6.report.reasons, v90) and v_u_85.state().reason == v_u_86) then
						v_u_85.pickReason(v90)
					end
					return
				end
			end
		end)
	end
	return true
end
function v_u_23.openAdmin(p91) -- name: openAdmin
	-- upvalues: (copy) v_u_23, (copy) v_u_15, (copy) v_u_9, (copy) v_u_32
	if not v_u_23.isAdmin() then
		return false
	end
	local v124 = {
		["list"] = function(p92, p93) -- name: list
			-- upvalues: (ref) v_u_9
			local v94, v95, v96 = v_u_9.invoke("ModList", p92, p93)
			if type(v96) == "table" then
				return v94, v95, v96
			else
				return v94, v95, nil
			end
		end,
		["unban"] = function(p97) -- name: unban
			-- upvalues: (ref) v_u_9
			local v98, v99 = v_u_9.invoke("ModUnban", p97)
			return v98, v99
		end,
		["decide"] = function(p100, p101) -- name: decide
			-- upvalues: (ref) v_u_9
			local v102, v103 = v_u_9.invoke("ModDecide", p100, p101)
			return v102, v103
		end,
		["clear"] = function(p104) -- name: clear
			-- upvalues: (ref) v_u_9
			local v105, v106 = v_u_9.invoke("ModClear", p104)
			return v105, v106
		end,
		["ban"] = function(p107, p108, p109) -- name: ban
			-- upvalues: (ref) v_u_23
			v_u_23.openBan(p107, p108, p109)
		end,
		["now"] = v_u_32,
		["players"] = function() -- name: players
			-- upvalues: (ref) v_u_9
			local v110, v111, v112 = v_u_9.invoke("ModPlayers")
			if type(v112) == "table" then
				return v110, v111, v112
			else
				return v110, v111, nil
			end
		end,
		["setTier"] = function(p113, p114) -- name: setTier
			-- upvalues: (ref) v_u_9
			local v115, v116 = v_u_9.invoke("ModSetTier", p113, p114)
			return v115, v116
		end,
		["resetCards"] = function(p117) -- name: resetCards
			-- upvalues: (ref) v_u_9
			local v118, v119 = v_u_9.invoke("ModResetCards", p117)
			return v118, v119
		end,
		["stats"] = function(p120) -- name: stats
			-- upvalues: (ref) v_u_9
			local v121, v122, v123 = v_u_9.invoke("ModStats", p120)
			if type(v123) == "table" then
				return v121, v122, v123
			else
				return v121, v122, nil
			end
		end
	}
	v_u_15.open(p91, v124)
	return true
end
local v_u_125 = {
	["mod"] = "reports",
	["reports"] = "reports",
	["appeals"] = "appeals",
	["player"] = "player",
	["stats"] = "stats"
}
function v_u_23.command(p126) -- name: command
	-- upvalues: (copy) v_u_6, (copy) v_u_8, (copy) v_u_125, (copy) v_u_9, (copy) v_u_39, (copy) v_u_21, (copy) v_u_23
	if type(p126) == "string" then
		local v127 = v_u_6.commandMax
		local v_u_128 = string.sub(p126, 1, v127)
		local v129 = v_u_8.parse(v_u_128)
		local v_u_130
		if v129 then
			v_u_130 = v_u_125[v129.cmd]
		else
			v_u_130 = nil
		end
		task.spawn(function()
			-- upvalues: (ref) v_u_9, (copy) v_u_128, (ref) v_u_39, (ref) v_u_21, (copy) v_u_130, (ref) v_u_23
			local v131, v132, v133 = v_u_9.invoke("ModCommand", v_u_128)
			if type(v133) == "string" and v133 ~= "" then
				v_u_39(v133)
			elseif not v131 then
				local v134 = v_u_39
				local v135
				if v132 == "NotAdmin" then
					v135 = v_u_21.commands.notAdmin
				else
					v135 = v_u_21.commands.tryLater
				end
				v134(v135, "Hazard")
			end
			if v131 and v_u_130 then
				v_u_23.openAdmin(v_u_130)
			end
		end)
	end
end
local function v_u_143(p136) -- name: makeCommands
	-- upvalues: (ref) v_u_27, (copy) v_u_6, (copy) v_u_23, (copy) v_u_4
	local v137 = v_u_27
	if p136 then
		if not v137 then
			local v138 = Instance.new("Folder")
			v138.Name = "SgModeration"
			for _, v139 in {
				"ban",
				"unban",
				"mod",
				"reports",
				"appeals",
				"player",
				"stats"
			} do
				local v140 = v_u_6.commands[v139]
				local v141 = Instance.new("TextChatCommand")
				v141.Name = ("SgMod_%*"):format(v139)
				v141.PrimaryAlias = v140
				v141.AutocompleteVisible = false
				v141.Triggered:Connect(function(_, p142)
					-- upvalues: (ref) v_u_23
					v_u_23.command(p142)
				end)
				v141.Parent = v138
			end
			v138.Parent = v_u_4:FindFirstChild("TextChatCommands") or v_u_4
			v_u_27 = v138
		end
	else
		if v137 then
			v137:Destroy()
			v_u_27 = nil
		end
		return
	end
end
local function v_u_146() -- name: adminChanged
	-- upvalues: (copy) v_u_143, (copy) v_u_23, (copy) v_u_15, (copy) v_u_16
	v_u_143(v_u_23.isAdmin())
	if not v_u_23.isAdmin() then
		local v144 = v_u_15.current()
		if v144 then
			v144.close()
		end
		local v145 = v_u_16.current()
		if v145 then
			v145.close()
		end
	end
end
local function v_u_149(p147) -- name: onState
	-- upvalues: (ref) v_u_24, (copy) v_u_146, (copy) v_u_23
	if type(p147) == "table" then
		local v148 = v_u_24
		v_u_24 = {
			["admin"] = p147.admin == true
		}
		if v148.admin ~= v_u_24.admin then
			v_u_146()
		end
		v_u_23.Changed:Fire(v_u_24)
	end
end
local function v_u_154(p150, p151, p152) -- name: onNotice
	-- upvalues: (copy) v_u_39, (copy) v_u_13
	if type(p150) == "string" and p150 ~= "" then
		if p152 then
			v_u_39(p150, p151)
		else
			local v153 = p151 ~= "Friendly" and (p151 ~= "Hostile" and p151 ~= "Hazard") and "Neutral" or p151
			v_u_13.show({
				["text"] = nil,
				["tone"] = nil,
				["key"] = nil,
				["text"] = p150,
				["tone"] = v153
			})
		end
	else
		return
	end
end
local function v_u_162(p155, p156, p157) -- name: mount
	-- upvalues: (copy) v_u_30, (copy) v_u_18
	local v158 = v_u_30[p155]
	if p156 == nil or p157 == nil then
		local v159 = v_u_30[p155]
		if v159 then
			v_u_30[p155] = nil
			v159.destroy()
		end
	else
		if v158 then
			local v160 = v158.button()
			if v160 and v160.Parent == p156 then
				v158.set(p157)
				return
			end
			local v161 = v_u_30[p155]
			if v161 then
				v_u_30[p155] = nil
				v161.destroy()
			end
		end
		v_u_30[p155] = v_u_18.new(p156, p157)
	end
end
function v_u_23.attach(p_u_163) -- name: attach
	-- upvalues: (copy) v_u_12, (copy) v_u_162, (ref) v_u_28, (ref) v_u_29, (copy) v_u_30, (copy) v_u_31
	local v_u_164 = v_u_12.new()
	local v165 = p_u_163.card
	if v165 then
		v_u_164:Add(v165:Connect(function(p166)
			-- upvalues: (copy) p_u_163, (ref) v_u_162
			local v167 = p_u_163.killer
			local v168
			if v167 then
				v168 = v167()
			else
				v168 = nil
			end
			v_u_162("card", p166, p166 and {
				["subject"] = "killer",
				["name"] = nil,
				["from"] = "card",
				["name"] = v168 or ""
			} or nil)
		end))
	end
	local v169 = p_u_163.plate
	local v_u_170 = p_u_163.watched
	v_u_28 = v_u_170
	v_u_29 = p_u_163.killer
	if v169 then
		v_u_164:Add(v169:Connect(function(p171)
			-- upvalues: (copy) v_u_170, (ref) v_u_162
			local v172, v173
			if v_u_170 then
				v172, v173 = v_u_170()
			else
				v172 = nil
				v173 = nil
			end
			v_u_162("plate", p171, p171 and v172 and {
				["subject"] = nil,
				["name"] = nil,
				["from"] = "spectate",
				["subject"] = v172,
				["name"] = v173 or ""
			} or nil)
		end))
	end
	v_u_164:Add(function()
		-- upvalues: (ref) v_u_30, (ref) v_u_28, (copy) v_u_170, (ref) v_u_29, (copy) p_u_163
		local v174 = v_u_30.card
		if v174 then
			v_u_30.card = nil
			v174.destroy()
		end
		local v175 = v_u_30.plate
		if v175 then
			v_u_30.plate = nil
			v175.destroy()
		end
		if v_u_28 == v_u_170 then
			v_u_28 = nil
		end
		if v_u_29 == p_u_163.killer then
			v_u_29 = nil
		end
	end)
	v_u_31:Add(v_u_164)
	return function()
		-- upvalues: (copy) v_u_164
		v_u_164:Clean()
	end
end
function v_u_23.devState() -- name: devState
	-- upvalues: (copy) v_u_10, (copy) v_u_19, (copy) v_u_16, (copy) v_u_15, (copy) v_u_30, (ref) v_u_24, (copy) v_u_23, (ref) v_u_25, (ref) v_u_27, (copy) v_u_17
	if not v_u_10.studio() then
		return nil
	end
	local v176 = v_u_19.current()
	local v177 = v_u_16.current()
	local v178 = v_u_15.current()
	local v179 = {}
	local function v184(p180) -- name: plain
		if p180 == nil then
			return nil
		end
		local v181 = {}
		for v182, v183 in p180 do
			if type(v183) == "userdata" then
				continue
			end
			v181[v182] = v183
		end
		return v181
	end
	for v185, v186 in v_u_30 do
		v179[v185] = v186.mode()
	end
	local v187 = {
		["state"] = v_u_24,
		["admin"] = v_u_23.isAdmin(),
		["arena"] = v_u_25,
		["commands"] = v_u_27 ~= nil,
		["mounts"] = v179
	}
	local v188
	if v176 then
		v188 = v176.state()
	else
		v188 = nil
	end
	v187.report = v184(v188)
	local v189
	if v177 then
		v189 = v177.state()
	else
		v189 = nil
	end
	v187.confirm = v184(v189)
	local v190
	if v178 then
		v190 = v178.state()
	else
		v190 = nil
	end
	v187.admin_panel = v184(v190)
	local v191
	if v178 and v178.pane() then
		v191 = v178.pane().state()
	else
		v191 = nil
	end
	v187.pane = v184(v191)
	local v192
	if v_u_17.current() then
		v192 = v_u_17.current().state()
	else
		v192 = nil
	end
	v187.reset = v184(v192)
	return v187
end
function v_u_23.devOpen(p193) -- name: devOpen
	-- upvalues: (copy) v_u_10, (copy) v_u_23
	if not v_u_10.studio() then
		return nil
	end
	if p193 == "admin" then
		v_u_23.openAdmin(nil)
	elseif p193 == "player" or p193 == "stats" then
		v_u_23.openAdmin(p193)
	else
		v_u_23.openReport(nil)
	end
	return v_u_23.devState()
end
function v_u_23.devPane(p194, p195) -- name: devPane
	-- upvalues: (copy) v_u_10, (copy) v_u_15, (copy) v_u_17, (copy) v_u_23
	if not v_u_10.studio() then
		return nil
	end
	local v196 = v_u_15.current()
	local v197
	if v196 then
		v197 = v196.pane()
	else
		v197 = nil
	end
	local v198 = v_u_17.current()
	if p194 == "confirm" or p194 == "cancel" then
		if v198 then
			if p194 == "confirm" then
				v198.confirm()
			else
				v198.close()
			end
		end
	elseif v197 then
		if p194 == "pick" and (type(p195) == "number" and v197.pick) then
			v197.pick(p195)
		elseif p194 == "tier" and (type(p195) == "number" and v197.setTier) then
			v197.setTier(p195)
		elseif p194 == "reset" and v197.reset then
			v197.reset()
		elseif p194 == "period" and (p195 == "24h" or p195 == "7d") and v197.show then
			v197.show(p195)
		elseif p194 == "refresh" and v197.refresh then
			v197.refresh()
		end
	end
	return v_u_23.devState()
end
function v_u_23.devCommand(p199) -- name: devCommand
	-- upvalues: (copy) v_u_10, (copy) v_u_23
	if not v_u_10.studio() then
		return nil
	end
	v_u_23.command(p199)
	return v_u_23.devState()
end
function v_u_23.devCheat(p200, p201, p202) -- name: devCheat
	-- upvalues: (copy) v_u_10, (copy) v_u_1, (copy) v_u_3, (copy) v_u_5
	if not v_u_10.studio() then
		return nil
	end
	local v203 = v_u_1.LocalPlayer
	local v204
	if v203 then
		v204 = v203.Character
	else
		v204 = nil
	end
	local v_u_205
	if v204 then
		v_u_205 = v204:FindFirstChild("HumanoidRootPart")
	else
		v_u_205 = nil
	end
	local v206
	if v204 then
		v206 = v204:FindFirstChildOfClass("Humanoid")
	else
		v206 = nil
	end
	if v_u_205 == nil or (not v_u_205:IsA("BasePart") or v204 == nil) then
		return {
			["ok"] = false,
			["reason"] = "NoBody"
		}
	end
	local v207 = v_u_205.CFrame.LookVector
	local v208 = v207.X
	local v209 = v207.Z
	local v210 = Vector3.new(v208, 0, v209)
	local v_u_211 = v210.Magnitude <= 0.001 and Vector3.new(0, 0, -1) or v210.Unit
	if p200 == "fly" then
		local v_u_212 = v_u_205.CFrame + Vector3.new(0, p202 or 15, 0)
		local v_u_213 = os.clock() + (p201 or 4)
		local v_u_214 = nil
		v_u_214 = v_u_3.Heartbeat:Connect(function()
			-- upvalues: (copy) v_u_213, (copy) v_u_205, (ref) v_u_214, (copy) v_u_212
			if v_u_213 <= os.clock() or v_u_205.Parent == nil then
				v_u_214:Disconnect()
			else
				v_u_205.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
				v_u_205.CFrame = v_u_212
			end
		end)
	elseif p200 == "speed" then
		local v_u_215 = p201 or 2
		local v_u_216 = not v206 and 16 or v206.WalkSpeed
		local v_u_217 = os.clock() + (p202 or 6)
		local v_u_218 = nil
		v_u_218 = v_u_3.Heartbeat:Connect(function(p219)
			-- upvalues: (copy) v_u_217, (copy) v_u_205, (ref) v_u_218, (copy) v_u_211, (copy) v_u_216, (copy) v_u_215
			if v_u_217 <= os.clock() or v_u_205.Parent == nil then
				v_u_218:Disconnect()
			else
				local v220 = v_u_205
				v220.CFrame = v220.CFrame + v_u_211 * v_u_216 * v_u_215 * p219
			end
		end)
	elseif p200 == "teleport" then
		v_u_205.CFrame = v_u_205.CFrame + v_u_211 * (p201 or 60)
	else
		if p200 ~= "noclip" then
			return {
				["ok"] = false,
				["reason"] = "BadRequest"
			}
		end
		local v221 = RaycastParams.new()
		v221.FilterType = Enum.RaycastFilterType.Exclude
		v221.FilterDescendantsInstances = { v204 }
		local v222 = v_u_5:Raycast(v_u_205.Position, v_u_211 * 40, v221)
		if v222 == nil then
			return {
				["ok"] = false,
				["reason"] = "NoWall"
			}
		end
		local v223 = v_u_5:Raycast(v222.Position + v_u_211 * 40, -v_u_211 * 40, v221)
		local v224
		if v223 then
			v224 = v223.Position
		else
			v224 = v222.Position + v_u_211 * 4
		end
		v_u_205.CFrame = CFrame.lookAt(v224 + v_u_211 * 3, v224 + v_u_211 * 4)
	end
	return {
		["ok"] = true,
		["kind"] = nil,
		["kind"] = p200
	}
end
function v_u_23.init() -- name: init
	-- upvalues: (copy) v_u_2, (ref) v_u_25, (copy) v_u_18, (copy) v_u_23, (ref) v_u_28
	local v225 = v_u_2:FindFirstChild("Place")
	local v226
	if v225 == nil then
		v226 = false
	else
		v226 = v225:GetAttribute("Place") == "arena"
	end
	v_u_25 = v226
	local v233 = {
		["report"] = function(p227) -- name: report
			-- upvalues: (ref) v_u_23
			v_u_23.openReport(p227)
		end,
		["who"] = function() -- name: who
			-- upvalues: (ref) v_u_23
			v_u_23.openReport(nil)
		end,
		["ban"] = function(p228, p229) -- name: ban
			-- upvalues: (ref) v_u_28, (ref) v_u_23
			local v230 = v_u_28
			local v231, v232
			if v230 then
				v231, v232 = v230()
				if v231 then
					if not v232 then
						v232 = p229
						v231 = p228
					end
				else
					v232 = p229
					v231 = p228
				end
			else
				v232 = p229
				v231 = p228
			end
			v_u_23.openBan(v231, v232, nil)
		end,
		["admin"] = function() -- name: admin
			-- upvalues: (ref) v_u_23
			v_u_23.openAdmin(nil)
		end
	}
	v_u_18.bind(v233)
end
function v_u_23.start() -- name: start
	-- upvalues: (ref) v_u_26, (copy) v_u_31, (copy) v_u_9, (copy) v_u_149, (copy) v_u_154, (copy) v_u_1, (copy) v_u_22, (copy) v_u_146, (copy) v_u_20
	if not v_u_26 then
		v_u_26 = true
		local function v235()
			-- upvalues: (ref) v_u_31, (ref) v_u_9, (ref) v_u_149, (ref) v_u_154, (ref) v_u_1, (ref) v_u_22, (ref) v_u_146
			v_u_31:Add(v_u_9.onClient("ModState", v_u_149))
			v_u_31:Add(v_u_9.onClient("ModNotice", v_u_154))
			local v234 = v_u_1.LocalPlayer
			if v234 then
				v_u_31:Add(v234:GetAttributeChangedSignal(v_u_22):Connect(v_u_146))
			end
			v_u_146()
		end
		local v236, v237 = pcall(v235)
		if not v236 then
			v_u_20.warn((("ModerationController start failed: %*"):format(v237)))
		end
	end
end
return v_u_23