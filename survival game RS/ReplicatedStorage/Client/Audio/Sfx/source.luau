local v_u_1 = game:GetService("ContentProvider")
local v_u_2 = game:GetService("ReplicatedStorage")
local v_u_3 = game:GetService("RunService")
local v_u_4 = game:GetService("SoundService")
local v_u_5 = game:GetService("TweenService")
local v_u_6 = game:GetService("Workspace")
local v_u_7 = require(v_u_2.Shared.Config.Sounds)
local v_u_8 = require(script.Parent.Combo)
local v_u_9 = require(script.Parent.Mix)
local v_u_10 = require(script.Parent.Muffle)
local v_u_11 = {}
local v_u_12 = v_u_7.settings
local v_u_13 = Random.new()
local v_u_14 = v_u_12.fadeOut
local v_u_15 = v_u_12.maxVoices3d
local v_u_16 = v_u_12.cullGain
local v_u_17 = v_u_12.startsPerFrame
local v_u_18 = {}
local v_u_19 = nil
local v_u_20 = {}
local v_u_21 = {}
local v_u_22 = {}
local v_u_23 = {}
local v_u_24 = {}
local v_u_25 = {}
local v_u_26 = {}
local v_u_27 = 0
local v_u_28 = {}
local v_u_29 = {}
local v_u_30 = 0
local v_u_31 = 0
local v_u_32 = 0
local v_u_33 = nil
local v_u_34 = false
local v_u_35 = {}
local v_u_36 = v_u_8.new()
local v_u_37 = {}
local v_u_38 = {}
local v_u_39 = {}
local v_u_40 = {}
local v_u_41 = {}
local function v_u_42(_)
	return nil
end
local v_u_43 = {}
local function v_u_45() -- name: liveLoops
	-- upvalues: (copy) v_u_43
	for v44 = #v_u_43, 1, -1 do
		if v_u_43[v44].Parent ~= nil then
			continue
		end
		table.remove(v_u_43, v44)
	end
	return #v_u_43
end
local function v_u_48(p46) -- name: entry
	-- upvalues: (copy) v_u_29, (copy) v_u_7
	if type(p46) ~= "string" then
		if not v_u_29["<nil>"] then
			v_u_29["<nil>"] = true
			warn((("[Sfx] sound name is %*, expected a string"):format((typeof(p46)))))
		end
		return nil
	end
	local v47 = v_u_7.entries[p46]
	if v47 then
		return v47
	end
	if not v_u_29[p46] then
		v_u_29[p46] = true
		warn((("[Sfx] unknown sound \"%*\""):format(p46)))
	end
	return nil
end
local v_u_49 = {
	"SFX",
	"Ambience",
	"Speakers",
	"UI",
	"Music"
}
local function v_u_66(p_u_50, p51) -- name: applyGroup
	-- upvalues: (copy) v_u_18, (copy) v_u_35, (copy) v_u_12, (copy) v_u_9, (ref) v_u_42, (copy) v_u_39, (copy) v_u_41, (copy) v_u_5
	local v52 = v_u_18[p_u_50]
	if v52 == nil then
		return
	else
		local v53 = v_u_35[p_u_50] or (v_u_12.groups[p_u_50] or 1)
		local v54 = v_u_12.groupSettings[p_u_50]
		local v55 = v_u_12.groupSwitches[p_u_50]
		local v56 = v_u_9.groupVolume
		local v57
		if v54 and v54 ~= nil then
			local v58 = v_u_42
			local v59
			v59, v57 = pcall(v58, v54)
			if not v59 then
				v57 = nil
			end
		else
			v57 = nil
		end
		local v60
		if v55 and v55 ~= nil then
			local v61 = v_u_42
			local v62
			v62, v60 = pcall(v61, v55)
			if not v62 then
				v60 = nil
			end
		else
			v60 = nil
		end
		local v63 = v56(v53, v57, v60) * v_u_9.duckFactor(v_u_39, p_u_50)
		local v64 = v_u_41[p_u_50]
		if v64 then
			v64:Cancel()
			v_u_41[p_u_50] = nil
		end
		if p51 and p51 > 0 then
			local v_u_65 = v_u_5:Create(v52, TweenInfo.new(p51, Enum.EasingStyle.Sine), {
				["Volume"] = v63
			})
			v_u_41[p_u_50] = v_u_65
			v_u_65.Completed:Once(function()
				-- upvalues: (ref) v_u_41, (copy) p_u_50, (copy) v_u_65
				if v_u_41[p_u_50] == v_u_65 then
					v_u_41[p_u_50] = nil
				end
			end)
			v_u_65:Play()
		else
			v52.Volume = v63
		end
	end
end
local function v_u_102() -- name: init
	-- upvalues: (ref) v_u_34, (copy) v_u_4, (copy) v_u_12, (copy) v_u_18, (copy) v_u_49, (ref) v_u_19, (copy) v_u_35, (copy) v_u_9, (ref) v_u_42, (copy) v_u_39, (copy) v_u_41
	if not v_u_34 then
		v_u_34 = true
		local v67 = v_u_4
		local v68 = v_u_4:FindFirstChild("Master", true)
		if not (v68 and v68:IsA("SoundGroup")) then
			v68 = Instance.new("SoundGroup")
			v68.Name = "Master"
			v68.Volume = v_u_12.groups.Master or 1
			v68.Parent = v67
		end
		v_u_18.Master = v68
		for _, v69 in v_u_49 do
			local v70 = v_u_18
			local v71 = v_u_4:FindFirstChild(v69, true)
			if not (v71 and v71:IsA("SoundGroup")) then
				v71 = Instance.new("SoundGroup")
				v71.Name = v69
				v71.Volume = v_u_12.groups[v69] or 1
				v71.Parent = v68
			end
			v70[v69] = v71
		end
		if not v68:FindFirstChildOfClass("CompressorSoundEffect") then
			local v72 = v_u_12.compressor
			local v73 = Instance.new("CompressorSoundEffect")
			v73.Name = "SfxCompressor"
			v73.Threshold = v72.threshold
			v73.Ratio = v72.ratio
			v73.Attack = v72.attack
			v73.Release = v72.release
			v73.GainMakeup = v72.makeup
			v73.Parent = v68
		end
		local v74 = v_u_4:FindFirstChild("SfxPool")
		if not (v74 and v74:IsA("Folder")) then
			v74 = Instance.new("Folder")
			v74.Name = "SfxPool"
			v74.Parent = v_u_4
		end
		v_u_19 = v74
		local v75 = v_u_18.Master
		if v75 ~= nil then
			local v76 = v_u_35.Master or (v_u_12.groups.Master or 1)
			local v77 = v_u_12.groupSettings.Master
			local v78 = v_u_12.groupSwitches.Master
			local v79 = v_u_9.groupVolume
			local v80
			if v77 and v77 ~= nil then
				local v81 = v_u_42
				local v82
				v82, v80 = pcall(v81, v77)
				if not v82 then
					v80 = nil
				end
			else
				v80 = nil
			end
			local v83
			if v78 and v78 ~= nil then
				local v84 = v_u_42
				local v85
				v85, v83 = pcall(v84, v78)
				if not v85 then
					v83 = nil
				end
			else
				v83 = nil
			end
			local v86 = v79(v76, v80, v83) * v_u_9.duckFactor(v_u_39, "Master")
			local v87 = v_u_41.Master
			if v87 then
				v87:Cancel()
				v_u_41.Master = nil
			end
			v75.Volume = v86
		end
		for _, v88 in v_u_49 do
			local v89 = v_u_18[v88]
			if v89 == nil then
				continue
			end
			local v90 = v_u_35[v88] or (v_u_12.groups[v88] or 1)
			local v91 = v_u_12.groupSettings[v88]
			local v92 = v_u_12.groupSwitches[v88]
			local v93 = v_u_9.groupVolume
			local v94
			if v91 and v91 ~= nil then
				local v95 = v_u_42
				local v96
				v96, v94 = pcall(v95, v91)
				if not v96 then
					v94 = nil
				end
			else
				v94 = nil
			end
			local v97
			if v92 and v92 ~= nil then
				local v98 = v_u_42
				local v99
				v99, v97 = pcall(v98, v92)
				if not v99 then
					v97 = nil
				end
			else
				v97 = nil
			end
			local v100 = v93(v90, v94, v97) * v_u_9.duckFactor(v_u_39, v88)
			local v101 = v_u_41[v88]
			if v101 then
				v101:Cancel()
				v_u_41[v88] = nil
			end
			v89.Volume = v100
		end
	end
end
function v_u_11.bindSettings(p103, p104) -- name: bindSettings
	-- upvalues: (ref) v_u_42, (copy) v_u_102, (copy) v_u_12, (copy) v_u_18, (copy) v_u_35, (copy) v_u_9, (copy) v_u_39, (copy) v_u_41, (copy) v_u_49
	v_u_42 = p103
	v_u_102()
	local v_u_105 = {}
	for v106, v107 in v_u_12.groupSettings do
		v_u_105[v107] = v106
	end
	for v108, v109 in v_u_12.groupSwitches do
		v_u_105[v109] = v108
	end
	p104(function(p110)
		-- upvalues: (copy) v_u_105, (ref) v_u_18, (ref) v_u_35, (ref) v_u_12, (ref) v_u_9, (ref) v_u_42, (ref) v_u_39, (ref) v_u_41
		local v111 = v_u_105[p110]
		if v111 then
			local v112 = v_u_18[v111]
			if v112 == nil then
				return
			end
			local v113 = v_u_35[v111] or (v_u_12.groups[v111] or 1)
			local v114 = v_u_12.groupSettings[v111]
			local v115 = v_u_12.groupSwitches[v111]
			local v116 = v_u_9.groupVolume
			local v117
			if v114 and v114 ~= nil then
				local v118 = v_u_42
				local v119
				v119, v117 = pcall(v118, v114)
				if not v119 then
					v117 = nil
				end
			else
				v117 = nil
			end
			local v120
			if v115 and v115 ~= nil then
				local v121 = v_u_42
				local v122
				v122, v120 = pcall(v121, v115)
				if not v122 then
					v120 = nil
				end
			else
				v120 = nil
			end
			local v123 = v116(v113, v117, v120) * v_u_9.duckFactor(v_u_39, v111)
			local v124 = v_u_41[v111]
			if v124 then
				v124:Cancel()
				v_u_41[v111] = nil
			end
			v112.Volume = v123
		end
	end)
	local v125 = v_u_18.Master
	if v125 ~= nil then
		local v126 = v_u_35.Master or (v_u_12.groups.Master or 1)
		local v127 = v_u_12.groupSettings.Master
		local v128 = v_u_12.groupSwitches.Master
		local v129 = v_u_9.groupVolume
		local v130
		if v127 and v127 ~= nil then
			local v131 = v_u_42
			local v132
			v132, v130 = pcall(v131, v127)
			if not v132 then
				v130 = nil
			end
		else
			v130 = nil
		end
		local v133
		if v128 and v128 ~= nil then
			local v134 = v_u_42
			local v135
			v135, v133 = pcall(v134, v128)
			if not v135 then
				v133 = nil
			end
		else
			v133 = nil
		end
		local v136 = v129(v126, v130, v133) * v_u_9.duckFactor(v_u_39, "Master")
		local v137 = v_u_41.Master
		if v137 then
			v137:Cancel()
			v_u_41.Master = nil
		end
		v125.Volume = v136
	end
	for _, v138 in v_u_49 do
		local v139 = v_u_18[v138]
		if v139 == nil then
			continue
		end
		local v140 = v_u_35[v138] or (v_u_12.groups[v138] or 1)
		local v141 = v_u_12.groupSettings[v138]
		local v142 = v_u_12.groupSwitches[v138]
		local v143 = v_u_9.groupVolume
		local v144
		if v141 and v141 ~= nil then
			local v145 = v_u_42
			local v146
			v146, v144 = pcall(v145, v141)
			if not v146 then
				v144 = nil
			end
		else
			v144 = nil
		end
		local v147
		if v142 and v142 ~= nil then
			local v148 = v_u_42
			local v149
			v149, v147 = pcall(v148, v142)
			if not v149 then
				v147 = nil
			end
		else
			v147 = nil
		end
		local v150 = v143(v140, v144, v147) * v_u_9.duckFactor(v_u_39, v138)
		local v151 = v_u_41[v138]
		if v151 then
			v151:Cancel()
			v_u_41[v138] = nil
		end
		v139.Volume = v150
	end
end
function v_u_11.setGroupVolume(p152, p153) -- name: setGroupVolume
	-- upvalues: (copy) v_u_102, (copy) v_u_35, (copy) v_u_18, (copy) v_u_12, (copy) v_u_9, (ref) v_u_42, (copy) v_u_39, (copy) v_u_41
	v_u_102()
	v_u_35[p152] = math.max(0, p153)
	local v154 = v_u_18[p152]
	if v154 ~= nil then
		local v155 = v_u_35[p152] or (v_u_12.groups[p152] or 1)
		local v156 = v_u_12.groupSettings[p152]
		local v157 = v_u_12.groupSwitches[p152]
		local v158 = v_u_9.groupVolume
		local v159
		if v156 and v156 ~= nil then
			local v160 = v_u_42
			local v161
			v161, v159 = pcall(v160, v156)
			if not v161 then
				v159 = nil
			end
		else
			v159 = nil
		end
		local v162
		if v157 and v157 ~= nil then
			local v163 = v_u_42
			local v164
			v164, v162 = pcall(v163, v157)
			if not v164 then
				v162 = nil
			end
		else
			v162 = nil
		end
		local v165 = v158(v155, v159, v162) * v_u_9.duckFactor(v_u_39, p152)
		local v166 = v_u_41[p152]
		if v166 then
			v166:Cancel()
			v_u_41[p152] = nil
		end
		v154.Volume = v165
	end
end
function v_u_11.duck(p167, p168, p169, p170) -- name: duck
	-- upvalues: (copy) v_u_102, (copy) v_u_39, (copy) v_u_40, (copy) v_u_66
	v_u_102()
	local v171 = {}
	local v172 = v_u_39[p167]
	if v172 then
		for v173 in v172 do
			v171[v173] = true
		end
	end
	v_u_39[p167] = table.clone(p168)
	v_u_40[p167] = math.max(p170, 0)
	for v174 in p168 do
		v171[v174] = true
	end
	for v175 in v171 do
		v_u_66(v175, p169)
	end
end
function v_u_11.unduck(p176) -- name: unduck
	-- upvalues: (copy) v_u_39, (copy) v_u_40, (copy) v_u_66
	local v177 = v_u_39[p176]
	if v177 ~= nil then
		v_u_39[p176] = nil
		local v178 = v_u_40[p176] or 0
		v_u_40[p176] = nil
		for v179 in v177 do
			v_u_66(v179, v178)
		end
	end
end
function v_u_11.group(p180) -- name: group
	-- upvalues: (copy) v_u_102, (copy) v_u_18
	v_u_102()
	return v_u_18[p180]
end
function v_u_11.setVoiceLimit(p181) -- name: setVoiceLimit
	-- upvalues: (ref) v_u_15
	local v182 = math.floor(p181)
	v_u_15 = math.max(4, v182)
end
function v_u_11.setMasterMuffle(p183) -- name: setMasterMuffle
	-- upvalues: (copy) v_u_102, (copy) v_u_37, (copy) v_u_10, (copy) v_u_18
	v_u_102()
	if p183 == nil then
		for v184, v185 in v_u_37 do
			v185:Destroy()
			v_u_37[v184] = nil
		end
	else
		for _, v186 in v_u_10.groups do
			local v187 = v_u_18[v186]
			if v187 == nil then
				continue
			end
			local v188 = v_u_37[v186]
			if v188 == nil or v188.Parent ~= v187 then
				v188 = Instance.new("EqualizerSoundEffect")
				v188.Name = "Muffle"
				v188.Parent = v187
				v_u_37[v186] = v188
			end
			local v189 = v_u_10.gains(p183)
			v188.LowGain = v189.low
			v188.MidGain = v189.mid
			v188.HighGain = v189.high
		end
	end
end
function v_u_11.muffle(p190, p191) -- name: muffle
	-- upvalues: (copy) v_u_38, (copy) v_u_11, (copy) v_u_10
	if p191 == nil then
		v_u_38[p190] = nil
	else
		v_u_38[p190] = p191
	end
	v_u_11.setMasterMuffle(v_u_10.lowest(v_u_38))
end
function v_u_11.has(p192) -- name: has
	-- upvalues: (copy) v_u_7
	local v193
	if type(p192) == "string" then
		v193 = v_u_7.entries[p192] ~= nil
	else
		v193 = false
	end
	return v193
end
function v_u_11.baseVolume(p194) -- name: baseVolume
	-- upvalues: (copy) v_u_48
	local v195 = v_u_48(p194)
	return not v195 and 0 or v195.volume
end
local function v_u_200(p196, p197) -- name: giveSound
	-- upvalues: (ref) v_u_19, (copy) v_u_21
	p196:Stop()
	local v198 = p196:FindFirstChild("Muffle")
	if v198 then
		v198:Destroy()
	end
	p196.Parent = v_u_19
	local v199 = v_u_21[p197]
	if not v199 then
		v199 = {}
		v_u_21[p197] = v199
	end
	if #v199 < 6 then
		table.insert(v199, p196)
	else
		p196:Destroy()
	end
end
local function v_u_208(p201) -- name: closeVoice
	-- upvalues: (copy) v_u_200, (copy) v_u_20, (ref) v_u_30, (copy) v_u_22, (copy) v_u_23
	if not p201.closed then
		p201.closed = true
		for _, v202 in p201.slots do
			if v202.done then
				continue
			end
			v202.done = true
			if v202.ended then
				v202.ended:Disconnect()
				v202.ended = nil
			end
			if v202.sound.Parent then
				v_u_200(v202.sound, v202.id)
			else
				v202.sound:Destroy()
			end
		end
		if p201.host then
			local v203 = p201.host
			if #v_u_20 < 24 then
				local v204 = v_u_20
				table.insert(v204, v203)
			else
				v203:Destroy()
			end
			p201.host = nil
		end
		if p201.is3d then
			v_u_30 = v_u_30 - 1
		end
		local v205 = v_u_22[p201.name]
		local v206 = v205 and table.find(v205, p201)
		if v206 then
			table.remove(v205, v206)
		end
		local v207 = table.find(v_u_23, p201)
		if v207 then
			table.remove(v_u_23, v207)
		end
	end
end
local function v_u_219() -- name: step
	-- upvalues: (ref) v_u_31, (copy) v_u_23, (copy) v_u_200, (copy) v_u_208
	v_u_31 = 0
	local v209 = os.clock()
	for v210 = #v_u_23, 1, -1 do
		local v211 = v_u_23[v210]
		local v212 = false
		for _, v213 in v211.slots do
			if v213.done then
				continue
			end
			if v213.started then
				if v213.stopAt then
					local v214 = v213.stopAt - v209
					if v214 <= 0 then
						if v213.done then
							continue
						end
						v213.done = true
						if v213.ended then
							v213.ended:Disconnect()
							v213.ended = nil
						end
						if v213.sound.Parent then
							v_u_200(v213.sound, v213.id)
						else
							v213.sound:Destroy()
						end
					else
						if v214 < v213.fade then
							v213.sound.Volume = v213.base * (v214 / v213.fade)
						end
						v212 = true
					end
				else
					local v215 = v213.sound
					if v215.Parent then
						if not v213.deadline and (v215.IsLoaded and v215.TimeLength > 0) then
							local v216 = v213.startAt
							local v217 = v215.TimeLength
							local v218 = v215.PlaybackSpeed
							v213.deadline = v216 + v217 / math.max(v218, 0.05) + 0.5
						end
					else
						v213.finished = true
					end
					if v213.finished or (v213.deadline or v213.startAt + 15) < v209 then
						if v213.done then
							continue
						end
						v213.done = true
						if v213.ended then
							v213.ended:Disconnect()
							v213.ended = nil
						end
						if v213.sound.Parent then
							v_u_200(v213.sound, v213.id)
						else
							v213.sound:Destroy()
						end
					else
						v212 = true
					end
				end
			else
				if v213.startAt <= v209 then
					if v213.needsLoad and not v213.sound.IsLoaded then
						if v209 - v213.startAt > 2 and not v213.done then
							v213.done = true
							if v213.ended then
								v213.ended:Disconnect()
								v213.ended = nil
							end
							if v213.sound.Parent then
								v_u_200(v213.sound, v213.id)
							else
								v213.sound:Destroy()
							end
						end
					else
						v213.started = true
						v213.startAt = v209
						v213.sound.TimePosition = v213.timePosition
						v213.sound:Play()
						if v213.length then
							v213.stopAt = v209 + v213.length
						end
					end
				end
				v212 = v212 or not v213.done
			end
		end
		if v212 then
			break
		end
		v_u_208(v211)
	end
end
local function v_u_222(p220) -- name: positionOf
	if p220:IsA("BasePart") then
		return p220.Position
	elseif p220:IsA("Attachment") then
		return p220.WorldPosition
	elseif p220:IsA("Model") then
		local v221 = p220.PrimaryPart or p220:FindFirstChildWhichIsA("BasePart", true)
		if v221 then
			return v221.Position
		else
			return nil
		end
	else
		return nil
	end
end
local function v_u_231(p223) -- name: usable
	-- upvalues: (copy) v_u_28, (ref) v_u_27, (copy) v_u_26
	local v224 = v_u_28[p223]
	if v224 and v224.version == v_u_27 then
		return v224.list
	end
	local v225 = {}
	local v226 = {}
	for _, v227 in p223 do
		local v228 = v_u_26
		local v229 = v227.id
		if v228[string.match(v229, "%d+") or v229] then
			continue
		end
		local v230
		if v227.fallback then
			v230 = v225
		else
			v230 = v226
		end
		table.insert(v230, v227)
	end
	if #v226 > 0 then
		v225 = v226
	end
	v_u_28[p223] = {
		["version"] = v_u_27,
		["list"] = v225
	}
	return v225
end
local function v_u_258(p232, p233, p234, p235, p236, p237, p238, p239, p240, p241, p242, p243) -- name: addSlot
	-- upvalues: (copy) v_u_21, (copy) v_u_18, (copy) v_u_9, (copy) v_u_10, (copy) v_u_14
	local v244 = p233.id
	local v245 = v_u_21[v244]
	local v246
	if v245 then
		v246 = table.remove(v245)
	else
		v246 = nil
	end
	if not (v246 and v246.Parent) then
		v246 = Instance.new("Sound")
		v246.SoundId = v244
	end
	local v247 = p236 * (p233.pitch or 1)
	v246.Volume = p235 * p233.gain
	v246.PlaybackSpeed = v247
	v246.Looped = false
	v246.PlaybackRegionsEnabled = false
	v246.SoundGroup = v_u_18[p237]
	if p234 then
		local v248
		if p243 == "Linear" then
			v248 = Enum.RollOffMode.Linear
		else
			v248 = Enum.RollOffMode.InverseTapered
		end
		v246.RollOffMode = v248
		v246.RollOffMinDistance = v_u_9.minDistance(p234, p242)
		v246.RollOffMaxDistance = p234
	end
	if p241 then
		local v249 = Instance.new("EqualizerSoundEffect")
		v249.Name = "Muffle"
		local v250 = v_u_10.gains(p241)
		v249.LowGain = v250.low
		v249.MidGain = v250.mid
		v249.HighGain = v250.high
		v249.Parent = v246
	end
	v246.Parent = p239
	local v251 = p233.start or 0
	local v252 = p233.finish
	local v253
	if v252 then
		v253 = (v252 - v251) / math.max(v247, 0.05)
	else
		v253 = nil
	end
	local v_u_254 = {
		["sound"] = nil,
		["id"] = nil,
		["timePosition"] = nil,
		["length"] = nil,
		["fade"] = nil,
		["needsLoad"] = nil,
		["startAt"] = nil,
		["started"] = false,
		["base"] = nil,
		["finished"] = false,
		["done"] = false,
		["sound"] = v246,
		["id"] = p233.id,
		["timePosition"] = v251,
		["length"] = v253
	}
	local v255
	if p233.fade and v253 then
		local v256 = p233.fade
		v255 = math.min(v256, v253)
	else
		v255 = v_u_14
	end
	v_u_254.fade = v255
	v_u_254.needsLoad = v251 > 0
	v_u_254.startAt = p240 + p238
	v_u_254.base = v246.Volume
	if not v_u_254.length then
		v_u_254.ended = v246.Ended:Once(function()
			-- upvalues: (copy) v_u_254
			v_u_254.finished = true
		end)
	end
	local v257 = p232.slots
	table.insert(v257, v_u_254)
	return v_u_254
end
function v_u_11.play(p259, p260, p261) -- name: play
	-- upvalues: (copy) v_u_48, (copy) v_u_102, (ref) v_u_33, (copy) v_u_3, (copy) v_u_219, (copy) v_u_24, (ref) v_u_31, (copy) v_u_17, (ref) v_u_19, (copy) v_u_222, (copy) v_u_6, (copy) v_u_9, (copy) v_u_16, (copy) v_u_231, (copy) v_u_13, (copy) v_u_25, (copy) v_u_22, (copy) v_u_208, (copy) v_u_23, (copy) v_u_45, (ref) v_u_15, (copy) v_u_20, (copy) v_u_8, (copy) v_u_36, (copy) v_u_12, (copy) v_u_258, (ref) v_u_30, (ref) v_u_32
	local v262 = v_u_48(p259)
	if not v262 then
		return nil
	end
	if v262.looped then
		warn((("[Sfx] \"%*\" is a loop: use Sfx.loop"):format(p259)))
		return nil
	end
	v_u_102()
	if not v_u_33 then
		v_u_33 = v_u_3.Heartbeat:Connect(v_u_219)
	end
	local v263 = os.clock()
	local v264
	if p261 == nil then
		v264 = false
	else
		v264 = p261.important == true
	end
	local v265 = v264 or v262.priority == true
	if not v264 then
		local v266 = v262.cooldown
		if v266 and (v266 > 0 and v263 - (v_u_24[p259] or -1) < v266) then
			return nil
		end
	end
	if not v265 and v_u_17 <= v_u_31 then
		return nil
	end
	local v267 = v_u_19
	local v268 = nil
	if typeof(p260) == "Vector3" then
		v268 = p260
	elseif typeof(p260) == "Instance" then
		v268 = v_u_222(p260)
		if p260:IsA("Model") then
			v267 = p260.PrimaryPart or (p260:FindFirstChildWhichIsA("BasePart", true) or v_u_19)
		else
			v267 = p260
		end
	end
	local v269 = v268 ~= nil
	local v270 = not (p261 and p261.volume) and 1 or p261.volume
	if not v264 and v262.othersGain then
		v270 = v270 * v262.othersGain
	end
	local v271
	if p261 and p261.range then
		v271 = p261.range
	else
		v271 = v262.range
	end
	local v272
	if p261 then
		v272 = p261.near
	else
		v272 = nil
	end
	local v273
	if p261 then
		v273 = p261.rolloff
	else
		v273 = nil
	end
	local v274
	if v269 and (v271 and v268) then
		local v275 = v_u_6.CurrentCamera
		local v276 = not v275 and 0 or (v275.CFrame.Position - v268).Magnitude
		v274 = v_u_9.rolloffGain(v276, v271, v272, v273)
		if v274 <= 0 or v274 * v262.volume * v270 < v_u_16 and not v265 then
			return nil
		end
	else
		v274 = 1
	end
	local v277 = v_u_231(v262.variants)
	local v278 = #v277
	local v279
	if v278 <= 1 then
		v279 = v277[1]
	else
		local v280 = v_u_13:NextInteger(1, v278)
		if v277[v280] == v_u_25[p259] then
			v280 = v280 % v278 + 1
		end
		v_u_25[p259] = v277[v280]
		v279 = v277[v280]
	end
	if not v279 then
		return nil
	end
	local v281 = v_u_22[p259]
	if not v281 then
		v281 = {}
		v_u_22[p259] = v281
	end
	if #v281 >= (v262.voices or 6) then
		local v282 = v281[1]
		for _, v283 in v281 do
			if v283.gain >= v282.gain then
				continue
			end
			v282 = v283
		end
		if v274 < v282.gain and not v265 then
			return nil
		end
		v_u_208(v282)
	end
	if v_u_15 <= #v_u_23 + v_u_45() then
		local v284 = nil
		for _, v285 in v_u_23 do
			if v284 and v285.gain >= v284.gain then
				continue
			end
			v284 = v285
		end
		if v284 then
			if v274 < v284.gain and not v265 then
				return nil
			end
			v_u_208(v284)
		elseif not v265 then
			return nil
		end
	end
	local v286
	if typeof(p260) == "Vector3" then
		v267 = table.remove(v_u_20)
		if not (v267 and v267.Parent) then
			v267 = Instance.new("Attachment")
			v267.Name = "SfxHost"
			v267.Parent = v_u_6.Terrain
		end
		v267.WorldPosition = p260
		v286 = v267
	else
		v286 = nil
	end
	local v287 = not (p261 and p261.pitch) and 1 or p261.pitch
	if v262.combo then
		v287 = v287 * v_u_8.hit(v_u_36, v262.combo, v263, v_u_12.combo)
	end
	local v288
	if p261 then
		v288 = p261.muffle
	else
		v288 = nil
	end
	local v289 = v262.group or "SFX"
	local v290 = {
		["name"] = nil,
		["slots"] = nil,
		["host"] = nil,
		["gain"] = nil,
		["is3d"] = nil,
		["closed"] = false,
		["name"] = p259,
		["slots"] = {},
		["host"] = v286,
		["gain"] = v274,
		["is3d"] = v269
	}
	local v291 = (v262.pitch or 1) * v287
	local v292 = v262.pitchVariance
	if v292 and v292 > 0 then
		v291 = v291 * (1 + v_u_13:NextNumber(-v292, v292))
	end
	local v293 = v_u_258(v290, v279, v271, v262.volume * v270, v291, v289, 0, v267, v263, v288, v272, v273)
	if v262.layers then
		for _, v294 in v262.layers do
			local v295 = v_u_231(v294.variants)
			if #v295 == 0 then
				continue
			end
			local v296 = v295[v_u_13:NextInteger(1, #v295)]
			local v297 = v294.pitch * v287
			local v298 = v294.pitchVariance or v262.pitchVariance
			if v298 and v298 > 0 then
				v297 = v297 * (1 + v_u_13:NextNumber(-v298, v298))
			end
			v_u_258(v290, v296, v271, v262.volume * v294.volume * v270, v297, v289, v294.delay, v267, v263, v288, v272, v273)
		end
	end
	table.insert(v281, v290)
	local v299 = v_u_23
	table.insert(v299, v290)
	if v269 then
		v_u_30 = v_u_30 + 1
	end
	v_u_24[p259] = v263
	v_u_31 = v_u_31 + 1
	v_u_32 = v_u_32 + 1
	for _, v300 in v290.slots do
		if v300.startAt > v263 or v300.needsLoad and not v300.sound.IsLoaded then
			continue
		end
		v300.started = true
		v300.startAt = v263
		v300.sound.TimePosition = v300.timePosition
		v300.sound:Play()
		if not v300.length then
			continue
		end
		v300.stopAt = v263 + v300.length
	end
	return v293.sound
end
function v_u_11.ui(p301, p302) -- name: ui
	-- upvalues: (copy) v_u_11
	return v_u_11.play(p301, nil, p302)
end
function v_u_11.stop(p303, p304) -- name: stop
	-- upvalues: (copy) v_u_14, (copy) v_u_23, (copy) v_u_200, (copy) v_u_208, (ref) v_u_33, (copy) v_u_3, (copy) v_u_219
	if p303 == nil then
		return false
	end
	local v305 = os.clock()
	if not p304 or p304 ~= p304 then
		p304 = v_u_14
	end
	local v306 = math.max(p304, 0)
	for _, v307 in v_u_23 do
		if v307.closed or (v307.slots[1] == nil or v307.slots[1].sound ~= p303) then
			continue
		end
		local v308 = false
		for _, v309 in v307.slots do
			if v309.done then
				continue
			end
			if v309.started and v306 > 0 then
				local v310 = v305 + v306
				if v309.stopAt == nil or v310 < v309.stopAt then
					v309.stopAt = v310
					v309.fade = v306
					v309.base = v309.sound.Volume
				end
				v308 = true
			else
				if v309.done then
					continue
				end
				v309.done = true
				if v309.ended then
					v309.ended:Disconnect()
					v309.ended = nil
				end
				if v309.sound.Parent then
					v_u_200(v309.sound, v309.id)
				else
					v309.sound:Destroy()
				end
			end
		end
		if not v308 then
			v_u_208(v307)
		end
		if not v_u_33 then
			v_u_33 = v_u_3.Heartbeat:Connect(v_u_219)
		end
		return true
	end
	return false
end
function v_u_11.live(p311) -- name: live
	-- upvalues: (copy) v_u_22
	local v312 = v_u_22[p311] or {}
	local v313 = os.clock()
	local v314 = 0
	local v315 = 0
	for _, v316 in v312 do
		if v316.closed then
			continue
		end
		v314 = v314 + 1
		for _, v317 in v316.slots do
			if v317.done then
				continue
			end
			local v318 = v317.stopAt
			if not v317.started then
				local v319 = v317.length
				if v319 then
					v318 = v317.startAt + v319
				else
					v318 = nil
				end
			end
			if v318 == nil then
				v315 = nil
			else
				if v315 == nil then
					continue
				end
				local v320 = v318 - v313
				v315 = math.max(v315, v320)
			end
		end
	end
	if v314 > 0 then
		return v314, v315
	else
		return v314, nil
	end
end
local v_u_321 = {}
local function v_u_330(p322, p323, p324, p325, p326, p327) -- name: dress
	local v328 = p323.volume * p324.gain * p325
	p322.SoundId = p324.id
	p322:SetAttribute("BaseVolume", v328)
	p322:SetAttribute("VolumeScale", p325)
	p322:SetAttribute("BaseSpeed", p327)
	p322.Volume = v328 * p326
	p322.PlaybackSpeed = p327 * (p324.pitch or 1)
	if p324.start or p324.finish then
		local v329 = NumberRange.new(p324.start or 0, p324.finish or 60000)
		p322.PlaybackRegionsEnabled = true
		p322.PlaybackRegion = v329
		p322.LoopRegion = v329
	else
		p322.PlaybackRegionsEnabled = false
	end
end
local function v_u_342(p331) -- name: rescueLoops
	-- upvalues: (copy) v_u_43, (copy) v_u_7, (copy) v_u_231, (copy) v_u_330, (copy) v_u_13
	for _, v332 in table.clone(v_u_43) do
		if v332.Parent == nil or v332.SoundId ~= p331 then
			continue
		end
		local v333 = v_u_7.entries[v332.Name]
		if v333 == nil then
			continue
		end
		local v334 = v_u_231(v333.variants)
		if #v334 == 0 then
			v332:Stop()
		else
			local v335 = v332:GetAttribute("BaseVolume")
			local v336 = v332:GetAttribute("VolumeScale")
			local v337 = v332:GetAttribute("BaseSpeed")
			local v338 = (type(v335) ~= "number" or v335 <= 0) and 1 or v332.Volume / v335
			local v339 = v_u_330
			local v340 = v334[v_u_13:NextInteger(1, #v334)]
			local v341 = type(v336) ~= "number" and 1 or v336
			if type(v337) ~= "number" then
				v337 = v332.PlaybackSpeed
			end
			v339(v332, v333, v340, v341, v338, v337)
			v332.TimePosition = 0
			v332:Play()
		end
	end
end
function v_u_11.loop(p343, p344, p345) -- name: loop
	-- upvalues: (copy) v_u_48, (copy) v_u_102, (copy) v_u_231, (copy) v_u_13, (copy) v_u_330, (copy) v_u_18, (copy) v_u_43, (copy) v_u_321, (copy) v_u_1, (copy) v_u_26, (ref) v_u_27, (copy) v_u_342
	local v346 = v_u_48(p343)
	if not v346 then
		return nil
	end
	v_u_102()
	local v347 = v_u_231(v346.variants)
	if #v347 == 0 then
		return nil
	end
	local v348 = v347[v_u_13:NextInteger(1, #v347)]
	local v_u_349 = Instance.new("Sound")
	v_u_349.Name = p343
	v_u_349.Looped = true
	local v350 = v_u_330
	local v351 = not (p345 and p345.volume) and 1 or p345.volume
	local v352
	if p345 and p345.level then
		local v353 = p345.level
		v352 = math.max(v353, 0)
	else
		v352 = 1
	end
	local v354 = (v346.pitch or 1) * (not (p345 and p345.pitch) and 1 or p345.pitch)
	local v355 = v346.pitchVariance
	if v355 and v355 > 0 then
		v354 = v354 * (1 + v_u_13:NextNumber(-v355, v355))
	end
	v350(v_u_349, v346, v348, v351, v352, v354)
	v_u_349.SoundGroup = v_u_18[v346.group or "SFX"]
	local v356
	if p345 and p345.range then
		v356 = p345.range
	else
		v356 = v346.range
	end
	if v356 then
		v_u_349.RollOffMode = Enum.RollOffMode.InverseTapered
		local v357
		if p345 and p345.near then
			v357 = p345.near
		else
			local v358 = v356 * 0.08
			v357 = math.max(6, v358)
		end
		v_u_349.RollOffMinDistance = v357
		v_u_349.RollOffMaxDistance = v356
	end
	v_u_349.Parent = p344
	v_u_349:Play()
	local v359 = v_u_43
	table.insert(v359, v_u_349)
	local v_u_360 = v348.id
	if v_u_321[v_u_360] then
		return v_u_349
	end
	v_u_321[v_u_360] = true
	task.spawn(function()
		-- upvalues: (ref) v_u_1, (copy) v_u_349, (copy) v_u_360, (ref) v_u_26, (ref) v_u_27, (ref) v_u_342
		local v_u_361 = false
		local function v363()
			-- upvalues: (ref) v_u_1, (ref) v_u_349, (ref) v_u_361
			v_u_1:PreloadAsync({ v_u_349 }, function(_, p362)
				-- upvalues: (ref) v_u_361
				if p362 == Enum.AssetFetchStatus.Failure then
					v_u_361 = true
				end
			end)
		end
		pcall(v363)
		if v_u_361 then
			task.wait(3)
			local v_u_364 = false
			local function v366()
				-- upvalues: (ref) v_u_1, (ref) v_u_349, (ref) v_u_364
				v_u_1:PreloadAsync({ v_u_349 }, function(_, p365)
					-- upvalues: (ref) v_u_364
					if p365 == Enum.AssetFetchStatus.Failure then
						v_u_364 = true
					end
				end)
			end
			pcall(v366)
			if v_u_364 then
				local v367 = v_u_360
				local v368 = string.match(v367, "%d+") or v367
				if v_u_26[v368] then
					return
				end
				v_u_26[v368] = true
				v_u_27 = v_u_27 + 1
				warn((("[Sfx] audio asset %* failed to load and is skipped"):format(v368)))
				v_u_342(v367)
			end
		end
	end)
	return v_u_349
end
function v_u_11.level(p369, p370) -- name: level
	if p369 then
		local v371 = p369:GetAttribute("BaseVolume")
		p369.Volume = (type(v371) ~= "number" and 1 or v371) * math.max(p370, 0)
	end
end
function v_u_11.fade(p_u_372, p373, p374, p375) -- name: fade
	-- upvalues: (copy) v_u_11, (copy) v_u_5
	if p_u_372 then
		if p374 <= 0 or not p_u_372.Parent then
			v_u_11.level(p_u_372, p373)
			if p375 then
				p_u_372:Destroy()
			end
		else
			local v376 = v_u_5
			local v377 = TweenInfo.new(p374, Enum.EasingStyle.Sine)
			local v378 = {}
			local v379 = p_u_372:GetAttribute("BaseVolume")
			v378.Volume = (type(v379) ~= "number" and 1 or v379) * math.max(p373, 0)
			local v380 = v376:Create(p_u_372, v377, v378)
			if p375 then
				v380.Completed:Once(function()
					-- upvalues: (copy) p_u_372
					p_u_372:Destroy()
				end)
			end
			v380:Play()
		end
	else
		return
	end
end
function v_u_11.preload() -- name: preload
	-- upvalues: (copy) v_u_102, (ref) v_u_19, (copy) v_u_2, (copy) v_u_7, (copy) v_u_321, (copy) v_u_1, (copy) v_u_21, (copy) v_u_26, (ref) v_u_27, (copy) v_u_342
	v_u_102()
	local v_u_381 = {}
	local v_u_382 = {}
	local v_u_383 = {}
	local function v_u_388(p384) -- name: made
		-- upvalues: (ref) v_u_19
		local v385 = {}
		for _, v386 in p384 do
			local v387 = Instance.new("Sound")
			v387.SoundId = v386
			v387.Volume = 0
			v387.Parent = v_u_19
			table.insert(v385, v387)
		end
		return v385
	end
	local function v397(p389) -- name: addEntry
		-- upvalues: (copy) v_u_382, (copy) v_u_383, (copy) v_u_381
		for _, v390 in p389.variants do
			local v391 = v390.id
			v_u_382[v391] = true
			if v_u_383[v391] then
				continue
			end
			v_u_383[v391] = true
			local v392 = v_u_381
			table.insert(v392, v391)
		end
		if p389.layers then
			for _, v393 in p389.layers do
				for _, v394 in v393.variants do
					local v395 = v394.id
					v_u_382[v395] = true
					if v_u_383[v395] then
						continue
					end
					v_u_383[v395] = true
					local v396 = v_u_381
					table.insert(v396, v395)
				end
			end
		end
	end
	local v398 = v_u_2:FindFirstChild("Place")
	if v398 then
		v398 = v398:GetAttribute("Place")
	end
	if type(v398) ~= "string" then
		v398 = nil
	end
	local v399 = {}
	for v400 in v_u_7.entries do
		if not v_u_7.preloadsIn(v400, v398) then
			continue
		end
		table.insert(v399, v400)
	end
	table.sort(v399)
	for v401 = 1, 2 do
		for _, v402 in v399 do
			local v403 = v_u_7.entries[v402]
			local v404 = (v403.group == nil or v403.group == "SFX") and true or v403.group == "UI"
			if v403.looped or v401 == 1 ~= v404 then
				continue
			end
			v397(v403)
		end
	end
	for _, v405 in v399 do
		local v406 = v_u_7.entries[v405]
		if not v406.looped then
			continue
		end
		local v407 = false
		for _, v408 in v406.variants do
			v407 = v407 or v408.fallback == true
		end
		if not v407 then
			break
		end
		for _, v409 in v406.variants do
			if v409.fallback then
				continue
			end
			local v410 = v409.id
			if not v_u_383[v410] then
				v_u_383[v410] = true
				table.insert(v_u_381, v410)
			end
			v_u_321[v409.id] = true
		end
	end
	task.spawn(function()
		-- upvalues: (copy) v_u_381, (copy) v_u_388, (ref) v_u_1, (copy) v_u_382, (ref) v_u_21, (copy) v_u_383, (ref) v_u_19, (ref) v_u_26, (ref) v_u_27, (ref) v_u_342
		local v_u_411 = {}
		for v412 = 1, #v_u_381, 24 do
			local v413 = v_u_388
			local v414 = table.move
			local v415 = v_u_381
			local v416 = v412 + 23
			local v417 = #v_u_381
			local v_u_418 = v413(v414(v415, v412, math.min(v416, v417), 1, {}))
			local function v421()
				-- upvalues: (ref) v_u_1, (copy) v_u_418, (copy) v_u_411
				v_u_1:PreloadAsync(v_u_418, function(p419, p420)
					-- upvalues: (ref) v_u_411
					if p420 == Enum.AssetFetchStatus.Failure then
						v_u_411[string.match(p419, "%d+") or p419] = true
					end
				end)
			end
			pcall(v421)
			for _, v422 in v_u_418 do
				local v423 = v422.SoundId
				local v424 = string.match(v423, "%d+") or v423
				if v_u_382[v422.SoundId] and not v_u_411[v424] then
					local v425 = v_u_21[v422.SoundId]
					if not v425 then
						v425 = {}
						v_u_21[v422.SoundId] = v425
					end
					table.insert(v425, v422)
				else
					v422:Destroy()
				end
			end
			task.wait()
		end
		if next(v_u_411) ~= nil then
			task.wait(3)
			local v426 = {}
			for v427 in v_u_383 do
				if not v_u_411[string.match(v427, "%d+") or v427] then
					continue
				end
				local v428 = Instance.new("Sound")
				v428.SoundId = v427
				v428.Volume = 0
				v428.Parent = v_u_19
				table.insert(v426, v428)
			end
			local v_u_429 = {}
			for v430 = 1, #v426, 24 do
				local v431 = table.move
				local v432 = v430 + 23
				local v433 = #v426
				local v_u_434 = v431(v426, v430, math.min(v432, v433), 1, {})
				local function v437()
					-- upvalues: (ref) v_u_1, (copy) v_u_434, (copy) v_u_429
					v_u_1:PreloadAsync(v_u_434, function(p435, p436)
						-- upvalues: (ref) v_u_429
						if p436 == Enum.AssetFetchStatus.Failure then
							v_u_429[string.match(p435, "%d+") or p435] = true
						end
					end)
				end
				pcall(v437)
				task.wait()
			end
			for _, v438 in v426 do
				v438:Destroy()
			end
			local v439 = {}
			for v440 in v_u_429 do
				if v_u_26[v440] then
					continue
				end
				v_u_26[v440] = true
				table.insert(v439, v440)
			end
			if #v439 > 0 then
				v_u_27 = v_u_27 + 1
				table.sort(v439)
				warn((("[Sfx] %* audio assets failed to load and are skipped: %*"):format(#v439, (table.concat(v439, ", ")))))
				for _, v441 in v439 do
					v_u_342("rbxassetid://" .. v441)
				end
			end
		end
	end)
end
function v_u_11.stats() -- name: stats
	-- upvalues: (copy) v_u_18, (copy) v_u_26, (ref) v_u_30, (copy) v_u_23, (ref) v_u_32, (copy) v_u_45, (ref) v_u_15, (copy) v_u_37, (copy) v_u_38, (copy) v_u_9, (copy) v_u_39
	local v442 = {}
	for v443, v444 in v_u_18 do
		v442[v443] = v444.Volume
	end
	local v445 = 0
	for _ in v_u_26 do
		v445 = v445 + 1
	end
	return {
		["voices3d"] = v_u_30,
		["voices"] = #v_u_23,
		["started"] = v_u_32,
		["loops"] = v_u_45(),
		["total"] = #v_u_23 + v_u_45(),
		["limit"] = v_u_15,
		["groups"] = v442,
		["muffled"] = next(v_u_37) ~= nil,
		["muffles"] = table.clone(v_u_38),
		["ducks"] = v_u_9.duckLevels(v_u_39),
		["unavailable"] = v445
	}
end
function v_u_11.unavailable() -- name: unavailable
	-- upvalues: (copy) v_u_26
	local v446 = {}
	for v447 in v_u_26 do
		table.insert(v446, v447)
	end
	table.sort(v446)
	return v446
end
local v_u_448 = false
local v_u_449 = false
local function v450() -- name: autoPreload
	-- upvalues: (ref) v_u_449, (ref) v_u_448, (copy) v_u_11
	if not (v_u_449 or v_u_448) then
		v_u_449 = true
		v_u_11.preload()
	end
end
function v_u_11.holdPreload() -- name: holdPreload
	-- upvalues: (ref) v_u_448
	v_u_448 = true
end
function v_u_11.releasePreload() -- name: releasePreload
	-- upvalues: (ref) v_u_448, (ref) v_u_449, (copy) v_u_11
	v_u_448 = false
	if not v_u_449 then
		if v_u_448 then
			return
		end
		v_u_449 = true
		v_u_11.preload()
	end
end
function v_u_11.preloadStarted() -- name: preloadStarted
	-- upvalues: (ref) v_u_449
	return v_u_449
end
task.defer(v450)
return v_u_11