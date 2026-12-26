local v1 = game:GetService("ReplicatedStorage")
local v_u_2 = game:GetService("SoundService")
local v_u_3 = require(v1.Shared.Config.Ambience)
local v_u_4 = require(v1.Shared.Logic.CardSound)
local v_u_5 = require(v1.Shared.Config.Cards)
local v_u_6 = require(v1.Shared.Config.Sounds)
local v_u_7 = require(script.Parent.Parent.Audio.Mix)
local v_u_8 = require(script.Parent.Parent.Quality)
local v_u_9 = require(script.Parent.Parent.Audio.Sfx)
local v_u_10 = require(script.Parent.SettingsController)
local v_u_11 = {
	["Name"] = "AudioController",
	["Priority"] = 2
}
local v_u_12 = v_u_6.settings.duck
local function v_u_13() -- name: applyTier
	-- upvalues: (copy) v_u_9, (copy) v_u_7, (copy) v_u_6, (copy) v_u_8
	v_u_9.setVoiceLimit(v_u_7.voiceLimit(v_u_6.settings, v_u_8.tier(), v_u_8.phone()))
end
function v_u_11.duck(p14, p15) -- name: duck
	-- upvalues: (copy) v_u_12, (copy) v_u_9
	local v16 = v_u_12[p14]
	if v16 ~= nil then
		v_u_9.duck(p15 or p14, v16.groups, v16.attackS, v16.releaseS)
	end
end
function v_u_11.unduck(p17) -- name: unduck
	-- upvalues: (copy) v_u_9
	v_u_9.unduck(p17)
end
function v_u_11.muffle(p18, p19) -- name: muffle
	-- upvalues: (copy) v_u_9
	v_u_9.muffle(p18, p19)
end
function v_u_11.unavailable() -- name: unavailable
	-- upvalues: (copy) v_u_9
	return v_u_9.unavailable()
end
function v_u_11.bedCap() -- name: bedCap
	-- upvalues: (copy) v_u_3, (copy) v_u_8
	local v20 = v_u_3.mixer
	if v_u_8.potato() then
		return v20.maxBedsPotato
	elseif v_u_8.phone() then
		return v20.maxBedsPhone
	else
		return v20.maxBeds
	end
end
function v_u_11.devState() -- name: devState
	-- upvalues: (copy) v_u_9
	return v_u_9.stats()
end
local v_u_21 = {
	"LevelUpStamp",
	"LevelUpClank",
	"LevelUpThump",
	"CardLevelUpBig",
	"CardUnlock",
	"CardBuildUp",
	"CardLegendary",
	"CardCount",
	"CardCountEnd"
}
function v_u_11.devPlay(p22, p23) -- name: devPlay
	-- upvalues: (copy) v_u_9, (copy) v_u_6, (copy) v_u_2
	local v24 = v_u_9.has(p22)
	local v25 = {
		["important"] = true,
		["pitch"] = nil
	}
	if type(p23) ~= "number" then
		p23 = nil
	end
	v25.pitch = p23
	local v26
	if v24 then
		v26 = v_u_6.entries[p22].looped == true
	else
		v26 = v24
	end
	local v_u_27 = nil
	if v26 then
		v_u_27 = v_u_9.loop(p22, v_u_2, v25)
		if v_u_27 then
			task.delay(4, function()
				-- upvalues: (copy) v_u_27
				v_u_27:Destroy()
			end)
		end
	elseif v24 then
		v_u_27 = v_u_9.ui(p22, v25)
	end
	local v28, v29 = v_u_9.live(p22)
	local v30 = {
		["played"] = v_u_27 ~= nil,
		["name"] = p22,
		["has"] = v24,
		["looped"] = v26
	}
	local v31
	if v_u_27 then
		v31 = v_u_27.TimeLength
	else
		v31 = nil
	end
	v30.length = v31
	local v32
	if v_u_27 then
		v32 = v_u_27.IsLoaded
	else
		v32 = nil
	end
	v30.loaded = v32
	v30.live = v28
	v30.endsIn = v26 and 4 or v29
	return v30
end
function v_u_11.devAudition(p_u_33, p34) -- name: devAudition
	-- upvalues: (copy) v_u_21, (copy) v_u_5, (copy) v_u_11, (copy) v_u_4
	if type(p_u_33) ~= "table" or #p_u_33 <= 0 then
		p_u_33 = v_u_21
	end
	local v_u_35 = (type(p34) ~= "number" or p34 <= 0) and 2.5 or p34
	local v_u_36 = v_u_5.ui.chest.sounds
	task.spawn(function()
		-- upvalues: (copy) p_u_33, (ref) v_u_11, (copy) v_u_36, (ref) v_u_4, (copy) v_u_35
		for v37, v38 in p_u_33 do
			v_u_11.devPlay(v38)
			if v38 == v_u_36.build then
				task.wait(v_u_36.buildS)
			elseif v38 == v_u_36.count.name then
				local v39 = v_u_4.ticks(12, v_u_4.countS(12))
				for v40 = 2, #v39 do
					task.wait(v39[v40].at - v39[v40 - 1].at)
					v_u_11.devPlay(v38, v39[v40].pitch)
				end
				task.wait(0.1)
			else
				if v37 >= #p_u_33 then
					continue
				end
				task.wait(v_u_35)
			end
		end
	end)
	return p_u_33
end
function v_u_11.init() -- name: init
	-- upvalues: (copy) v_u_9, (copy) v_u_10, (copy) v_u_7, (copy) v_u_6, (copy) v_u_8, (copy) v_u_13
	v_u_9.bindSettings(function(p41)
		-- upvalues: (ref) v_u_10
		return v_u_10.get(p41)
	end, function(p_u_42)
		-- upvalues: (ref) v_u_10
		v_u_10.Changed:Connect(function(p43)
			-- upvalues: (copy) p_u_42
			p_u_42(p43)
		end)
	end)
	v_u_9.setVoiceLimit(v_u_7.voiceLimit(v_u_6.settings, v_u_8.tier(), v_u_8.phone()))
	v_u_8.Changed:Connect(v_u_13)
end
function v_u_11.start() -- name: start end
return v_u_11