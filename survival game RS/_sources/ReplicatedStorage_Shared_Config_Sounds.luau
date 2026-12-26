local v1 = require("./Taunt")
local function v_u_5(p2) -- name: present
	local v3 = {}
	for _, v4 in p2 do
		if v4.id == "rbxassetid://0" then
			continue
		end
		table.insert(v3, v4)
	end
	return v3
end
local function v12(p6, p7, p8) -- name: e
	-- upvalues: (copy) v_u_5
	local v9
	if p8 then
		v9 = {}
		for _, v10 in p8 do
			local v11 = v_u_5(v10.variants)
			if #v11 <= 0 then
				continue
			end
			v10.variants = v11
			table.insert(v9, v10)
		end
		if #v9 <= 0 then
			v9 = nil
		end
	else
		v9 = nil
	end
	return {
		["variants"] = v_u_5(p7),
		["volume"] = p6.volume,
		["pitch"] = p6.pitch,
		["pitchVariance"] = p6.pitchVariance,
		["range"] = p6.range,
		["looped"] = p6.looped,
		["group"] = p6.group,
		["voices"] = p6.voices,
		["cooldown"] = p6.cooldown,
		["othersGain"] = p6.othersGain,
		["priority"] = p6.priority,
		["combo"] = p6.combo,
		["layers"] = v9
	}
end
local function v_u_19(p13, p14, p15) -- name: backed
	local v16 = table.clone(p13)
	for _, v17 in p14 do
		local v18 = table.clone(v17)
		v18.fallback = true
		v18.pitch = p15 or v17.pitch
		table.insert(v16, v18)
	end
	return v16
end
local function v28(p20) -- name: chimeTakes
	local v21 = p20 > 1 and 0.4 or 0.18
	local v22 = {}
	local v23 = p20 + 0.28
	local v24 = {
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.28,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9114133892,
		["finish"] = v23,
		["fade"] = v21
	}
	local v25 = p20 + 0.425
	local v26 = {
		["id"] = nil,
		["gain"] = 1.03,
		["start"] = 0.425,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9114133893,
		["finish"] = v25,
		["fade"] = v21
	}
	local v27 = p20 + 0.09
	__set_list(v22, 1, {v24, v26, {
	["id"] = nil,
	["gain"] = 1.45,
	["start"] = 0.09,
	["finish"] = nil,
	["fade"] = nil,
	["id"] = "rbxassetid://" .. 9114133612,
	["finish"] = v27,
	["fade"] = v21
}})
	return v22
end
local function v29() -- name: anvilTakes
	return {
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.45,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113133345
		},
		{
			["id"] = nil,
			["gain"] = 1.49,
			["start"] = nil,
			["finish"] = 0.45,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125361323
		},
		{
			["id"] = nil,
			["gain"] = 2.1,
			["start"] = nil,
			["finish"] = 0.45,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125361408
		},
		{
			["id"] = nil,
			["gain"] = 1.69,
			["start"] = nil,
			["finish"] = 0.45,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113133313
		}
	}
end
local function v30() -- name: tickTakes
	return {
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.07,
			["finish"] = 0.14,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116543909
		},
		{
			["id"] = nil,
			["gain"] = 1.4,
			["start"] = 0.066,
			["finish"] = 0.136,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116544101
		},
		{
			["id"] = nil,
			["gain"] = 0.85,
			["start"] = 0.024,
			["finish"] = 0.09,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119717950
		},
		{
			["id"] = nil,
			["gain"] = 1.04,
			["start"] = 0.036,
			["finish"] = 0.1,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9117028601
		}
	}
end
local function v31() -- name: thockTakes
	return {
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.115,
			["fade"] = 0.04,
			["id"] = "rbxassetid://" .. 9117479671
		},
		{
			["id"] = nil,
			["gain"] = 1.11,
			["start"] = nil,
			["finish"] = 0.115,
			["fade"] = 0.04,
			["id"] = "rbxassetid://" .. 9117466237
		}
	}
end
local function v32() -- name: softSteps
	return {
		{
			["id"] = nil,
			["gain"] = 0.76,
			["start"] = nil,
			["finish"] = 0.41,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118685591
		},
		{
			["id"] = nil,
			["gain"] = 1.8,
			["start"] = nil,
			["finish"] = 0.205,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118685799
		},
		{
			["id"] = nil,
			["gain"] = 0.85,
			["start"] = 0.018,
			["finish"] = 0.34,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118686201
		},
		{
			["id"] = nil,
			["gain"] = 1.4,
			["start"] = nil,
			["finish"] = 0.22,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118687051
		},
		{
			["id"] = nil,
			["gain"] = 1.15,
			["start"] = nil,
			["finish"] = 0.15,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118688006
		}
	}
end
local function v33() -- name: bootStomps
	return {
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.14,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9114523345
		},
		{
			["id"] = nil,
			["gain"] = 1.17,
			["start"] = nil,
			["finish"] = 0.14,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9114523358
		},
		{
			["id"] = nil,
			["gain"] = 1.05,
			["start"] = nil,
			["finish"] = 0.14,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9114523629
		}
	}
end
local v34 = {}
local v35 = {
	["volume"] = 3.13,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbMeadowBirds = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.42,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112779471
		},
		{
			["id"] = nil,
			["gain"] = 0.52,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116971174
		},
		{
			["id"] = nil,
			["gain"] = 0.61,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112779493
		}
	}),
	["volume"] = v35.volume,
	["pitch"] = v35.pitch,
	["pitchVariance"] = v35.pitchVariance,
	["range"] = v35.range,
	["looped"] = v35.looped,
	["group"] = v35.group,
	["voices"] = v35.voices,
	["cooldown"] = v35.cooldown,
	["othersGain"] = v35.othersGain,
	["priority"] = v35.priority,
	["combo"] = v35.combo,
	["layers"] = nil
}
local v36 = {
	["volume"] = 3.13,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbForestBirds = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.45,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116971175
		},
		{
			["id"] = nil,
			["gain"] = 0.71,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116971475
		},
		{
			["id"] = nil,
			["gain"] = 0.52,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116971174
		}
	}),
	["volume"] = v36.volume,
	["pitch"] = v36.pitch,
	["pitchVariance"] = v36.pitchVariance,
	["range"] = v36.range,
	["looped"] = v36.looped,
	["group"] = v36.group,
	["voices"] = v36.voices,
	["cooldown"] = v36.cooldown,
	["othersGain"] = v36.othersGain,
	["priority"] = v36.priority,
	["combo"] = v36.combo,
	["layers"] = nil
}
local v37 = {
	["volume"] = 3,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbMeadowCrickets = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.5,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112764546
		},
		{
			["id"] = nil,
			["gain"] = 0.9,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112764558
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112764573
		}
	}),
	["volume"] = v37.volume,
	["pitch"] = v37.pitch,
	["pitchVariance"] = v37.pitchVariance,
	["range"] = v37.range,
	["looped"] = v37.looped,
	["group"] = v37.group,
	["voices"] = v37.voices,
	["cooldown"] = v37.cooldown,
	["othersGain"] = v37.othersGain,
	["priority"] = v37.priority,
	["combo"] = v37.combo,
	["layers"] = nil
}
local v38 = {
	["volume"] = 3,
	["pitch"] = 0.95,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbForestNightLife = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.22,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112765304
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112764573
		}
	}),
	["volume"] = v38.volume,
	["pitch"] = v38.pitch,
	["pitchVariance"] = v38.pitchVariance,
	["range"] = v38.range,
	["looped"] = v38.looped,
	["group"] = v38.group,
	["voices"] = v38.voices,
	["cooldown"] = v38.cooldown,
	["othersGain"] = v38.othersGain,
	["priority"] = v38.priority,
	["combo"] = v38.combo,
	["layers"] = nil
}
local v39 = {
	["volume"] = 3,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbMarshFrogs = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.46,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112763273
		},
		{
			["id"] = nil,
			["gain"] = 0.17,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112786110
		}
	}),
	["volume"] = v39.volume,
	["pitch"] = v39.pitch,
	["pitchVariance"] = v39.pitchVariance,
	["range"] = v39.range,
	["looped"] = v39.looped,
	["group"] = v39.group,
	["voices"] = v39.voices,
	["cooldown"] = v39.cooldown,
	["othersGain"] = v39.othersGain,
	["priority"] = v39.priority,
	["combo"] = v39.combo,
	["layers"] = nil
}
local v40 = {
	["volume"] = 2.4,
	["pitch"] = 1.12,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbFieldInsects = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.5,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112764546
		},
		{
			["id"] = nil,
			["gain"] = 0.9,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112764558
		}
	}),
	["volume"] = v40.volume,
	["pitch"] = v40.pitch,
	["pitchVariance"] = v40.pitchVariance,
	["range"] = v40.range,
	["looped"] = v40.looped,
	["group"] = v40.group,
	["voices"] = v40.voices,
	["cooldown"] = v40.cooldown,
	["othersGain"] = v40.othersGain,
	["priority"] = v40.priority,
	["combo"] = v40.combo,
	["layers"] = nil
}
local v41 = {
	["volume"] = 3,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbWind = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.65,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113286969
		},
		{
			["id"] = nil,
			["gain"] = 1.55,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9114057104
		}
	}),
	["volume"] = v41.volume,
	["pitch"] = v41.pitch,
	["pitchVariance"] = v41.pitchVariance,
	["range"] = v41.range,
	["looped"] = v41.looped,
	["group"] = v41.group,
	["voices"] = v41.voices,
	["cooldown"] = v41.cooldown,
	["othersGain"] = v41.othersGain,
	["priority"] = v41.priority,
	["combo"] = v41.combo,
	["layers"] = nil
}
local v42 = {
	["volume"] = 2.2,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbStream = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.68,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119647236
		},
		{
			["id"] = nil,
			["gain"] = 0.64,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119647207
		}
	}),
	["volume"] = v42.volume,
	["pitch"] = v42.pitch,
	["pitchVariance"] = v42.pitchVariance,
	["range"] = v42.range,
	["looped"] = v42.looped,
	["group"] = v42.group,
	["voices"] = v42.voices,
	["cooldown"] = v42.cooldown,
	["othersGain"] = v42.othersGain,
	["priority"] = v42.priority,
	["combo"] = v42.combo,
	["layers"] = nil
}
local v43 = {
	["volume"] = 2.6,
	["pitch"] = 0.6,
	["range"] = 160,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 1
}
v34.AmbWaterfall = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 2,
			["finish"] = 34,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112852236
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 2,
			["finish"] = 34,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9112852458
		}
	}),
	["volume"] = v43.volume,
	["pitch"] = v43.pitch,
	["pitchVariance"] = v43.pitchVariance,
	["range"] = v43.range,
	["looped"] = v43.looped,
	["group"] = v43.group,
	["voices"] = v43.voices,
	["cooldown"] = v43.cooldown,
	["othersGain"] = v43.othersGain,
	["priority"] = v43.priority,
	["combo"] = v43.combo,
	["layers"] = nil
}
local v44 = {
	["volume"] = 1.4,
	["pitch"] = 0.85,
	["range"] = 90,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.AmbLake = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.68,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119647236
		},
		{
			["id"] = nil,
			["gain"] = 0.64,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119647207
		}
	}),
	["volume"] = v44.volume,
	["pitch"] = v44.pitch,
	["pitchVariance"] = v44.pitchVariance,
	["range"] = v44.range,
	["looped"] = v44.looped,
	["group"] = v44.group,
	["voices"] = v44.voices,
	["cooldown"] = v44.cooldown,
	["othersGain"] = v44.othersGain,
	["priority"] = v44.priority,
	["combo"] = v44.combo,
	["layers"] = nil
}
local v45 = {
	["volume"] = 1,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 2
}
v34.CaveBed = {
	["variants"] = v_u_5((v_u_19({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 11324350046
		}
	}, {
		{
			["id"] = nil,
			["gain"] = 0.65,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113286969
		},
		{
			["id"] = nil,
			["gain"] = 1.55,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9114057104
		}
	}, 0.55))),
	["volume"] = v45.volume,
	["pitch"] = v45.pitch,
	["pitchVariance"] = v45.pitchVariance,
	["range"] = v45.range,
	["looped"] = v45.looped,
	["group"] = v45.group,
	["voices"] = v45.voices,
	["cooldown"] = v45.cooldown,
	["othersGain"] = v45.othersGain,
	["priority"] = v45.priority,
	["combo"] = v45.combo,
	["layers"] = nil
}
local v46 = {
	["volume"] = 0.9,
	["pitch"] = 0.7,
	["range"] = 60,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 6
}
v34.WallHum = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 7,
			["finish"] = 19,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113910099
		}
	}),
	["volume"] = v46.volume,
	["pitch"] = v46.pitch,
	["pitchVariance"] = v46.pitchVariance,
	["range"] = v46.range,
	["looped"] = v46.looped,
	["group"] = v46.group,
	["voices"] = v46.voices,
	["cooldown"] = v46.cooldown,
	["othersGain"] = v46.othersGain,
	["priority"] = v46.priority,
	["combo"] = v46.combo,
	["layers"] = nil
}
local v47 = {
	["volume"] = 0.45,
	["looped"] = true,
	["group"] = "Ambience",
	["voices"] = 1
}
v34.PitDrone = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 4,
			["finish"] = 336,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9043359699
		}
	}),
	["volume"] = v47.volume,
	["pitch"] = v47.pitch,
	["pitchVariance"] = v47.pitchVariance,
	["range"] = v47.range,
	["looped"] = v47.looped,
	["group"] = v47.group,
	["voices"] = v47.voices,
	["cooldown"] = v47.cooldown,
	["othersGain"] = v47.othersGain,
	["priority"] = v47.priority,
	["combo"] = v47.combo,
	["layers"] = nil
}
local v48 = {
	["volume"] = 1.4,
	["pitch"] = 1.12,
	["pitchVariance"] = 0.08,
	["range"] = 95,
	["group"] = "Ambience",
	["voices"] = 4,
	["cooldown"] = 0.12
}
v34.BirdChirp = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.28,
			["finish"] = 1.22,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9117236405
		},
		{
			["id"] = nil,
			["gain"] = 0.9,
			["start"] = 0,
			["finish"] = 0.62,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9117236763
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.75,
			["finish"] = 1.05,
			["fade"] = 0.04,
			["id"] = "rbxassetid://" .. 9117236709
		},
		{
			["id"] = nil,
			["gain"] = 0.9,
			["start"] = 1.12,
			["finish"] = 1.38,
			["fade"] = 0.04,
			["id"] = "rbxassetid://" .. 9117236949
		},
		{
			["id"] = nil,
			["gain"] = 0.6,
			["start"] = 0,
			["finish"] = 1.25,
			["fade"] = 0.06,
			["id"] = "rbxassetid://" .. 9113844972
		},
		{
			["id"] = nil,
			["gain"] = 0.6,
			["start"] = 1.3,
			["finish"] = 2.45,
			["fade"] = 0.06,
			["id"] = "rbxassetid://" .. 9113844972
		},
		{
			["id"] = nil,
			["gain"] = 0.75,
			["start"] = 0.2,
			["finish"] = 1.4,
			["fade"] = 0.06,
			["id"] = "rbxassetid://" .. 9113845099
		}
	}),
	["volume"] = v48.volume,
	["pitch"] = v48.pitch,
	["pitchVariance"] = v48.pitchVariance,
	["range"] = v48.range,
	["looped"] = v48.looped,
	["group"] = v48.group,
	["voices"] = v48.voices,
	["cooldown"] = v48.cooldown,
	["othersGain"] = v48.othersGain,
	["priority"] = v48.priority,
	["combo"] = v48.combo,
	["layers"] = nil
}
local v49 = {
	["volume"] = 0.9,
	["pitch"] = 1.15,
	["pitchVariance"] = 0.08,
	["range"] = 80,
	["group"] = "Ambience",
	["voices"] = 2,
	["cooldown"] = 0.8
}
v34.BirdTakeoff = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.25,
			["finish"] = 2.4,
			["fade"] = 0.3,
			["id"] = "rbxassetid://" .. 9120769674
		},
		{
			["id"] = nil,
			["gain"] = 2.5,
			["start"] = 0.15,
			["finish"] = 1.65,
			["fade"] = 0.2,
			["id"] = "rbxassetid://" .. 9113444792
		}
	}),
	["volume"] = v49.volume,
	["pitch"] = v49.pitch,
	["pitchVariance"] = v49.pitchVariance,
	["range"] = v49.range,
	["looped"] = v49.looped,
	["group"] = v49.group,
	["voices"] = v49.voices,
	["cooldown"] = v49.cooldown,
	["othersGain"] = v49.othersGain,
	["priority"] = v49.priority,
	["combo"] = v49.combo,
	["layers"] = nil
}
local v50 = {
	["volume"] = 0.5,
	["pitchVariance"] = 0.05,
	["range"] = 420,
	["group"] = "Ambience",
	["voices"] = 2,
	["cooldown"] = 3
}
v34.CrowCaw = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118066001
		},
		{
			["id"] = nil,
			["gain"] = 0.85,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118066003
		},
		{
			["id"] = nil,
			["gain"] = 0.95,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118066302
		}
	}),
	["volume"] = v50.volume,
	["pitch"] = v50.pitch,
	["pitchVariance"] = v50.pitchVariance,
	["range"] = v50.range,
	["looped"] = v50.looped,
	["group"] = v50.group,
	["voices"] = v50.voices,
	["cooldown"] = v50.cooldown,
	["othersGain"] = v50.othersGain,
	["priority"] = v50.priority,
	["combo"] = v50.combo,
	["layers"] = nil
}
local v51 = {
	["volume"] = 0.55,
	["pitchVariance"] = 0.04,
	["range"] = 480,
	["group"] = "Ambience",
	["voices"] = 1,
	["cooldown"] = 6
}
v34.HawkCry = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.1,
			["finish"] = 1.3,
			["fade"] = 0.15,
			["id"] = "rbxassetid://" .. 9125598512
		}
	}),
	["volume"] = v51.volume,
	["pitch"] = v51.pitch,
	["pitchVariance"] = v51.pitchVariance,
	["range"] = v51.range,
	["looped"] = v51.looped,
	["group"] = v51.group,
	["voices"] = v51.voices,
	["cooldown"] = v51.cooldown,
	["othersGain"] = v51.othersGain,
	["priority"] = v51.priority,
	["combo"] = v51.combo,
	["layers"] = nil
}
local v52 = {
	["volume"] = 0.75,
	["pitchVariance"] = 0.03,
	["range"] = 240,
	["group"] = "Ambience",
	["voices"] = 1,
	["cooldown"] = 6
}
v34.OwlHoot = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.15,
			["finish"] = 0.9,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9117181540
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 1.35,
			["finish"] = 1.9,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9117181540
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 2.05,
			["finish"] = 2.5,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9117181540
		}
	}),
	["volume"] = v52.volume,
	["pitch"] = v52.pitch,
	["pitchVariance"] = v52.pitchVariance,
	["range"] = v52.range,
	["looped"] = v52.looped,
	["group"] = v52.group,
	["voices"] = v52.voices,
	["cooldown"] = v52.cooldown,
	["othersGain"] = v52.othersGain,
	["priority"] = v52.priority,
	["combo"] = v52.combo,
	["layers"] = nil
}
local v53 = {
	["volume"] = 0.6,
	["pitch"] = 0.5,
	["pitchVariance"] = 0.08,
	["range"] = 60,
	["group"] = "Ambience",
	["voices"] = 2,
	["cooldown"] = 4
}
v34.PineCreak = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.2,
			["finish"] = 2.2,
			["fade"] = 0.4,
			["id"] = "rbxassetid://" .. 9125405388
		},
		{
			["id"] = nil,
			["gain"] = 1.1,
			["start"] = 0.1,
			["finish"] = 1.3,
			["fade"] = 0.3,
			["id"] = "rbxassetid://" .. 9125407698
		}
	}),
	["volume"] = v53.volume,
	["pitch"] = v53.pitch,
	["pitchVariance"] = v53.pitchVariance,
	["range"] = v53.range,
	["looped"] = v53.looped,
	["group"] = v53.group,
	["voices"] = v53.voices,
	["cooldown"] = v53.cooldown,
	["othersGain"] = v53.othersGain,
	["priority"] = v53.priority,
	["combo"] = v53.combo,
	["layers"] = nil
}
v34.StepGrass = v12({
	["volume"] = 2.34,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, v32(), {
	{
		["variants"] = nil,
		["volume"] = 0.1,
		["pitch"] = 1.3,
		["delay"] = 0,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.49,
				["start"] = 0.01,
				["finish"] = 0.45,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9114515381
			}
		}
	}
})
local v54 = {
	["volume"] = 2.34,
	["pitch"] = 0.92,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}
v34.StepDirt = {
	["variants"] = v_u_5((v32())),
	["volume"] = v54.volume,
	["pitch"] = v54.pitch,
	["pitchVariance"] = v54.pitchVariance,
	["range"] = v54.range,
	["looped"] = v54.looped,
	["group"] = v54.group,
	["voices"] = v54.voices,
	["cooldown"] = v54.cooldown,
	["othersGain"] = v54.othersGain,
	["priority"] = v54.priority,
	["combo"] = v54.combo,
	["layers"] = nil
}
v34.StepSand = v12({
	["volume"] = 2.1,
	["pitch"] = 0.8,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 0.6,
		["start"] = nil,
		["finish"] = 0.41,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9118685591
	},
	{
		["id"] = nil,
		["gain"] = 0.9,
		["start"] = 0.018,
		["finish"] = 0.34,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9118686201
	},
	{
		["id"] = nil,
		["gain"] = 0.64,
		["start"] = nil,
		["finish"] = 0.15,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9118688006
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.18,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.79,
				["start"] = 0.1,
				["finish"] = 0.4,
				["fade"] = 0.1,
				["id"] = "rbxassetid://" .. 9114658416
			}
		}
	}
})
v34.StepSnow = v12({
	["volume"] = 1.5,
	["pitch"] = 0.74,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 0.6,
		["start"] = nil,
		["finish"] = 0.41,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9118685591
	},
	{
		["id"] = nil,
		["gain"] = 0.9,
		["start"] = 0.018,
		["finish"] = 0.34,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9118686201
	},
	{
		["id"] = nil,
		["gain"] = 2.15,
		["start"] = nil,
		["finish"] = 0.22,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9118687051
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.5,
		["delay"] = 0,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1.26,
				["start"] = 0.1,
				["finish"] = 0.45,
				["fade"] = 0.12,
				["id"] = "rbxassetid://" .. 9114658419
			}
		}
	}
})
v34.StepIce = v12({
	["volume"] = 1.274,
	["pitch"] = 1.25,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9114523345
	},
	{
		["id"] = nil,
		["gain"] = 1.17,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9114523358
	},
	{
		["id"] = nil,
		["gain"] = 1.05,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9114523629
	},
	{
		["id"] = nil,
		["gain"] = 0.62,
		["start"] = nil,
		["finish"] = 0.1,
		["fade"] = 0.04,
		["id"] = "rbxassetid://" .. 9114523636
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.22,
		["pitch"] = 1.35,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.06,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9118597467
			}
		}
	}
})
v34.StepStone = v12({
	["volume"] = 1.274,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9114523345
	},
	{
		["id"] = nil,
		["gain"] = 1.17,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9114523358
	},
	{
		["id"] = nil,
		["gain"] = 1.05,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9114523629
	},
	{
		["id"] = nil,
		["gain"] = 0.62,
		["start"] = nil,
		["finish"] = 0.1,
		["fade"] = 0.04,
		["id"] = "rbxassetid://" .. 9114523636
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.176,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.06,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9118597467
			}
		}
	}
})
v34.StepConcrete = v12({
	["volume"] = 1.3,
	["pitch"] = 1.06,
	["pitchVariance"] = 0.08,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, v33(), {
	{
		["variants"] = nil,
		["volume"] = 0.12,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.5,
				["start"] = nil,
				["finish"] = 0.075,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9118598279
			}
		}
	}
})
local v55 = {
	["volume"] = 0.83,
	["pitchVariance"] = 0.1,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}
v34.StepWood = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.05,
			["finish"] = 0.42,
			["fade"] = 0.1,
			["id"] = "rbxassetid://" .. 9120946512
		},
		{
			["id"] = nil,
			["gain"] = 1.68,
			["start"] = 0.02,
			["finish"] = 0.3,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9120947304
		},
		{
			["id"] = nil,
			["gain"] = 0.89,
			["start"] = 0.07,
			["finish"] = 0.32,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9120950231
		},
		{
			["id"] = nil,
			["gain"] = 1.52,
			["start"] = 0.07,
			["finish"] = 0.32,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9120950932
		},
		{
			["id"] = nil,
			["gain"] = 2.87,
			["start"] = 0.04,
			["finish"] = 0.3,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9119912562
		}
	}),
	["volume"] = v55.volume,
	["pitch"] = v55.pitch,
	["pitchVariance"] = v55.pitchVariance,
	["range"] = v55.range,
	["looped"] = v55.looped,
	["group"] = v55.group,
	["voices"] = v55.voices,
	["cooldown"] = v55.cooldown,
	["othersGain"] = v55.othersGain,
	["priority"] = v55.priority,
	["combo"] = v55.combo,
	["layers"] = nil
}
v34.StepMetal = v12({
	["volume"] = 1.188,
	["pitch"] = 0.9,
	["pitchVariance"] = 0.08,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}, v33(), {
	{
		["variants"] = nil,
		["volume"] = 0.211,
		["pitch"] = 1.25,
		["delay"] = 0,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116668848
			},
			{
				["id"] = nil,
				["gain"] = 0.86,
				["start"] = nil,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116669793
			},
			{
				["id"] = nil,
				["gain"] = 0.99,
				["start"] = nil,
				["finish"] = 0.185,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116669121
			},
			{
				["id"] = nil,
				["gain"] = 0.98,
				["start"] = nil,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116669163
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = 0.08,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1.3,
				["start"] = 0,
				["finish"] = 0.14,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116670092
			},
			{
				["id"] = nil,
				["gain"] = 1.2,
				["start"] = 0,
				["finish"] = 0.14,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116670099
			},
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0,
				["finish"] = 0.12,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116670187
			}
		}
	}
})
local v56 = {
	["volume"] = 1.6,
	["pitch"] = 1.2,
	["pitchVariance"] = 0.12,
	["range"] = 90,
	["voices"] = 6,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}
v34.StepWater = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.53,
			["start"] = 0.09,
			["finish"] = 0.42,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9120584388
		},
		{
			["id"] = nil,
			["gain"] = 0.84,
			["start"] = 0.05,
			["finish"] = 0.4,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125703162
		},
		{
			["id"] = nil,
			["gain"] = 2.17,
			["start"] = 0.128,
			["finish"] = 0.39,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9117941618
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.173,
			["finish"] = 0.37,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9117940486
		}
	}),
	["volume"] = v56.volume,
	["pitch"] = v56.pitch,
	["pitchVariance"] = v56.pitchVariance,
	["range"] = v56.range,
	["looped"] = v56.looped,
	["group"] = v56.group,
	["voices"] = v56.voices,
	["cooldown"] = v56.cooldown,
	["othersGain"] = v56.othersGain,
	["priority"] = v56.priority,
	["combo"] = v56.combo,
	["layers"] = nil
}
v34.LadderStep = v12({
	["volume"] = 0.9,
	["pitch"] = 1.1,
	["pitchVariance"] = 0.1,
	["range"] = 45,
	["voices"] = 3,
	["cooldown"] = 0.1,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265255
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265374
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265488
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.25,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.058,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113819357
			}
		}
	}
})
v34.Jump = v12({
	["volume"] = 0.566,
	["pitch"] = 1.35,
	["pitchVariance"] = 0.1,
	["range"] = 45,
	["voices"] = 4,
	["cooldown"] = 0.1,
	["othersGain"] = 0.7
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.058,
		["finish"] = 0.22,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113819357
	},
	{
		["id"] = nil,
		["gain"] = 1.5,
		["start"] = 0.058,
		["finish"] = 0.23,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113819837
	},
	{
		["id"] = nil,
		["gain"] = 0.91,
		["start"] = 0.033,
		["finish"] = 0.185,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113820130
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1.292,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.1,
				["fade"] = 0.04,
				["id"] = "rbxassetid://" .. 9114523345
			}
		}
	}
})
v34.Land = v12({
	["volume"] = 0.302,
	["pitchVariance"] = 0.08,
	["range"] = 55,
	["voices"] = 4,
	["cooldown"] = 0.08,
	["othersGain"] = 0.7
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.578,
		["finish"] = 1.275,
		["fade"] = 0.12,
		["id"] = "rbxassetid://" .. 9113470020
	},
	{
		["id"] = nil,
		["gain"] = 0.88,
		["start"] = 0.478,
		["finish"] = 0.965,
		["fade"] = 0.12,
		["id"] = "rbxassetid://" .. 9113469691
	},
	{
		["id"] = nil,
		["gain"] = 0.77,
		["start"] = 1.153,
		["finish"] = 1.675,
		["fade"] = 0.12,
		["id"] = "rbxassetid://" .. 9113469796
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 5.115,
		["pitch"] = 0.95,
		["delay"] = 0,
		["pitchVariance"] = 0.08,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.14,
				["fade"] = 0.05,
				["id"] = "rbxassetid://" .. 9114523345
			},
			{
				["id"] = nil,
				["gain"] = 1.05,
				["start"] = nil,
				["finish"] = 0.14,
				["fade"] = 0.05,
				["id"] = "rbxassetid://" .. 9114523629
			}
		}
	}
})
v34.LandHard = v12({
	["volume"] = 2.254,
	["pitch"] = 0.9,
	["pitchVariance"] = 0.06,
	["range"] = 70,
	["voices"] = 3,
	["cooldown"] = 0.1,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.018,
		["finish"] = 0.3,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113535217
	},
	{
		["id"] = nil,
		["gain"] = 0.69,
		["start"] = 0.058,
		["finish"] = 0.21,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113480915
	},
	{
		["id"] = nil,
		["gain"] = 0.24,
		["start"] = 0.203,
		["finish"] = 0.535,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113524242
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.324,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.058,
				["finish"] = 0.22,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113819357
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 1.011,
		["pitch"] = 0.8,
		["delay"] = 0,
		["pitchVariance"] = 0.06,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.14,
				["fade"] = 0.05,
				["id"] = "rbxassetid://" .. 9114523345
			}
		}
	}
})
local v57 = {
	["volume"] = 1.5,
	["pitch"] = 0.95,
	["pitchVariance"] = 0.1,
	["range"] = 60,
	["voices"] = 4,
	["cooldown"] = 0.2,
	["othersGain"] = 0.8
}
v34.Swim = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 2.17,
			["start"] = 0.128,
			["finish"] = 0.7,
			["fade"] = 0.1,
			["id"] = "rbxassetid://" .. 9117941618
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.173,
			["finish"] = 0.6,
			["fade"] = 0.1,
			["id"] = "rbxassetid://" .. 9117940486
		},
		{
			["id"] = nil,
			["gain"] = 0.53,
			["start"] = 0.09,
			["finish"] = 0.5,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9120584388
		}
	}),
	["volume"] = v57.volume,
	["pitch"] = v57.pitch,
	["pitchVariance"] = v57.pitchVariance,
	["range"] = v57.range,
	["looped"] = v57.looped,
	["group"] = v57.group,
	["voices"] = v57.voices,
	["cooldown"] = v57.cooldown,
	["othersGain"] = v57.othersGain,
	["priority"] = v57.priority,
	["combo"] = v57.combo,
	["layers"] = nil
}
v34.SwimFast = v12({
	["volume"] = 2,
	["pitch"] = 1.1,
	["pitchVariance"] = 0.1,
	["range"] = 80,
	["voices"] = 4,
	["cooldown"] = 0.15,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 2.17,
		["start"] = 0.128,
		["finish"] = 0.7,
		["fade"] = 0.1,
		["id"] = "rbxassetid://" .. 9117941618
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.173,
		["finish"] = 0.6,
		["fade"] = 0.1,
		["id"] = "rbxassetid://" .. 9117940486
	},
	{
		["id"] = nil,
		["gain"] = 0.53,
		["start"] = 0.09,
		["finish"] = 0.5,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9120584388
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1.2,
		["delay"] = 0.04,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.84,
				["start"] = 0.05,
				["finish"] = 0.4,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9125703162
			}
		}
	}
})
local v58 = {
	["volume"] = 2.2,
	["pitchVariance"] = 0.1,
	["range"] = 140,
	["voices"] = 4,
	["cooldown"] = 0.1
}
v34.WaterEnter = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1.48,
			["start"] = 0.088,
			["finish"] = 0.47,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9120584388
		},
		{
			["id"] = nil,
			["gain"] = 1.16,
			["start"] = 0.053,
			["finish"] = 0.2,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125703162
		},
		{
			["id"] = nil,
			["gain"] = 0.58,
			["start"] = 0.088,
			["finish"] = 1.075,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119482201
		}
	}),
	["volume"] = v58.volume,
	["pitch"] = v58.pitch,
	["pitchVariance"] = v58.pitchVariance,
	["range"] = v58.range,
	["looped"] = v58.looped,
	["group"] = v58.group,
	["voices"] = v58.voices,
	["cooldown"] = v58.cooldown,
	["othersGain"] = v58.othersGain,
	["priority"] = v58.priority,
	["combo"] = v58.combo,
	["layers"] = nil
}
local v59 = {
	["volume"] = 1.7,
	["pitch"] = 1.1,
	["pitchVariance"] = 0.1,
	["range"] = 80,
	["voices"] = 3,
	["cooldown"] = 0.1
}
v34.WaterExit = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.173,
			["finish"] = 0.9,
			["fade"] = 0.2,
			["id"] = "rbxassetid://" .. 9117940486
		},
		{
			["id"] = nil,
			["gain"] = 0.84,
			["start"] = 0.05,
			["finish"] = 0.4,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125703162
		},
		{
			["id"] = nil,
			["gain"] = 0.53,
			["start"] = 0.09,
			["finish"] = 0.6,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9120584388
		}
	}),
	["volume"] = v59.volume,
	["pitch"] = v59.pitch,
	["pitchVariance"] = v59.pitchVariance,
	["range"] = v59.range,
	["looped"] = v59.looped,
	["group"] = v59.group,
	["voices"] = v59.voices,
	["cooldown"] = v59.cooldown,
	["othersGain"] = v59.othersGain,
	["priority"] = v59.priority,
	["combo"] = v59.combo,
	["layers"] = nil
}
v34.Whoosh = v12({
	["volume"] = 1.347,
	["pitch"] = 1.1,
	["pitchVariance"] = 0.08,
	["range"] = 60,
	["voices"] = 6,
	["cooldown"] = 0.07,
	["othersGain"] = 0.85
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.14,
		["finish"] = 0.44,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9119692283
	},
	{
		["id"] = nil,
		["gain"] = 0.47,
		["start"] = 0.23,
		["finish"] = 0.4,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9119692278
	},
	{
		["id"] = nil,
		["gain"] = 1.16,
		["start"] = nil,
		["finish"] = 0.2,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9120972321
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.25,
		["pitch"] = 1.7,
		["delay"] = 0,
		["pitchVariance"] = 0.08,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.01,
				["finish"] = 0.49,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9120742729
			}
		}
	}
})
v34.WhooshHeavy = v12({
	["volume"] = 0.9,
	["pitch"] = 1,
	["pitchVariance"] = 0.06,
	["range"] = 70,
	["voices"] = 4,
	["cooldown"] = 0.1,
	["othersGain"] = 0.85
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.5,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9119691084
	},
	{
		["id"] = nil,
		["gain"] = 0.9,
		["start"] = nil,
		["finish"] = 0.45,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9119690853
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1.3,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.26,
				["finish"] = 0.74,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113305631
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.9,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.01,
				["finish"] = 0.35,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9120742716
			}
		}
	}
})
v34.SwordSwing = v12({
	["volume"] = 0.9,
	["pitch"] = 1,
	["pitchVariance"] = 0.06,
	["range"] = 70,
	["voices"] = 4,
	["cooldown"] = 0.1,
	["othersGain"] = 0.85
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.094,
		["finish"] = 0.5,
		["fade"] = 0.12,
		["id"] = "rbxassetid://" .. 9119691084
	},
	{
		["id"] = nil,
		["gain"] = 0.9,
		["start"] = 0.08,
		["finish"] = 0.45,
		["fade"] = 0.12,
		["id"] = "rbxassetid://" .. 9119690853
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1.3,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.331,
				["finish"] = 0.74,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113305631
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.9,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.09,
				["finish"] = 0.35,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9120742716
			}
		}
	}
})
v34.SpearThrust = v12({
	["volume"] = 1.1,
	["pitch"] = 0.8,
	["pitchVariance"] = 0.08,
	["range"] = 60,
	["voices"] = 5,
	["cooldown"] = 0.07,
	["othersGain"] = 0.85
}, {
	{
		["id"] = nil,
		["gain"] = 2.2,
		["start"] = 0.53,
		["finish"] = 0.68,
		["fade"] = 0.04,
		["id"] = "rbxassetid://" .. 9119696702
	},
	{
		["id"] = nil,
		["gain"] = 0.38,
		["start"] = 0.74,
		["finish"] = 0.9,
		["fade"] = 0.04,
		["id"] = "rbxassetid://" .. 9119697375
	},
	{
		["id"] = nil,
		["gain"] = 0.44,
		["start"] = 0.54,
		["finish"] = 0.69,
		["fade"] = 0.04,
		["id"] = "rbxassetid://" .. 9119697668
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.45,
		["pitch"] = 1.3,
		["delay"] = 0,
		["pitchVariance"] = 0.08,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.109,
				["finish"] = 0.45,
				["fade"] = 0.1,
				["id"] = "rbxassetid://" .. 9120742729
			}
		}
	}
})
v34.SpearThrow = v12({
	["volume"] = 1.2,
	["pitch"] = 0.72,
	["pitchVariance"] = 0.08,
	["range"] = 70,
	["voices"] = 4,
	["cooldown"] = 0.1,
	["othersGain"] = 0.85
}, {
	{
		["id"] = nil,
		["gain"] = 0.6,
		["start"] = 0.646,
		["finish"] = 0.8,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9119697796
	},
	{
		["id"] = nil,
		["gain"] = 0.55,
		["start"] = 0.74,
		["finish"] = 0.9,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9119697375
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1.6,
		["pitch"] = 1,
		["delay"] = 0.02,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.891,
				["finish"] = 1.4,
				["fade"] = 0.25,
				["id"] = "rbxassetid://" .. 9113166206
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.35,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = 0.08,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.056,
				["finish"] = 0.33,
				["fade"] = 0.08,
				["id"] = "rbxassetid://" .. 9120742716
			}
		}
	}
})
v34.SpearHit = v12({
	["volume"] = 1.2,
	["pitchVariance"] = 0.07,
	["range"] = 80,
	["voices"] = 5,
	["cooldown"] = 0.04,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.3,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116197520
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.3,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116197517
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.3,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116197790
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.018,
				["finish"] = 0.22,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113535217
			}
		}
	}
})
local v60 = {
	["volume"] = 0.9,
	["pitchVariance"] = 0.06,
	["range"] = 70,
	["voices"] = 4,
	["cooldown"] = 0.04,
	["priority"] = true
}
v34.MeleeStabImpact = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.5,
			["start"] = 0.02,
			["finish"] = 0.3,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9117969892
		},
		{
			["id"] = nil,
			["gain"] = 0.5,
			["start"] = 0,
			["finish"] = 0.32,
			["fade"] = 0.05,
			["id"] = "rbxassetid://" .. 9117969990
		}
	}),
	["volume"] = v60.volume,
	["pitch"] = v60.pitch,
	["pitchVariance"] = v60.pitchVariance,
	["range"] = v60.range,
	["looped"] = v60.looped,
	["group"] = v60.group,
	["voices"] = v60.voices,
	["cooldown"] = v60.cooldown,
	["othersGain"] = v60.othersGain,
	["priority"] = v60.priority,
	["combo"] = v60.combo,
	["layers"] = nil
}
v34.MeleeSlashImpact = v12({
	["volume"] = 0.9,
	["pitchVariance"] = 0.06,
	["range"] = 70,
	["voices"] = 4,
	["cooldown"] = 0.04,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 0.5,
		["start"] = 0.02,
		["finish"] = 0.3,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9117970227
	},
	{
		["id"] = nil,
		["gain"] = 0.5,
		["start"] = 0,
		["finish"] = 0.32,
		["fade"] = 0.05,
		["id"] = "rbxassetid://" .. 9117969990
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.25,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0,
				["finish"] = 0.14,
				["fade"] = 0.03,
				["id"] = "rbxassetid://" .. 9113504681
			}
		}
	}
})
local v61 = {
	["volume"] = 0.8,
	["pitch"] = 1.15,
	["range"] = 60,
	["voices"] = 4,
	["cooldown"] = 0.03
}
v34.DaggerHit = {
	["variants"] = v_u_5((v_u_19({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 6765457325
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 6765470975
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 6765470941
		}
	}, {
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.25,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113566937
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.4,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113568548
		}
	}))),
	["volume"] = v61.volume,
	["pitch"] = v61.pitch,
	["pitchVariance"] = v61.pitchVariance,
	["range"] = v61.range,
	["looped"] = v61.looped,
	["group"] = v61.group,
	["voices"] = v61.voices,
	["cooldown"] = v61.cooldown,
	["othersGain"] = v61.othersGain,
	["priority"] = v61.priority,
	["combo"] = v61.combo,
	["layers"] = nil
}
v34.HitFlesh = v12({
	["volume"] = 1.23,
	["pitchVariance"] = 0.08,
	["range"] = 80,
	["voices"] = 6,
	["cooldown"] = 0.03,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.25,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113566937
	},
	{
		["id"] = nil,
		["gain"] = 0.72,
		["start"] = nil,
		["finish"] = 0.4,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113568548
	},
	{
		["id"] = nil,
		["gain"] = 1.38,
		["start"] = 0.178,
		["finish"] = 0.37,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9117971636
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.6,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.018,
				["finish"] = 0.22,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113535217
			}
		}
	}
})
v34.Glance = v12({
	["volume"] = 1.048,
	["pitchVariance"] = 0.1,
	["range"] = 80,
	["voices"] = 5,
	["cooldown"] = 0.04,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.02,
		["finish"] = 0.2,
		["fade"] = 0.06,
		["id"] = "rbxassetid://" .. 9116685978
	},
	{
		["id"] = nil,
		["gain"] = 0.88,
		["start"] = nil,
		["finish"] = 0.2,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116669163
	},
	{
		["id"] = nil,
		["gain"] = 0.77,
		["start"] = nil,
		["finish"] = 0.2,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116669793
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.08,
		["pitch"] = 1.3,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.14,
				["finish"] = 0.5,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9113634061
			}
		}
	}
})
local v62 = {
	["volume"] = 0.9,
	["pitch"] = 0.9,
	["range"] = 30,
	["looped"] = true,
	["voices"] = 2
}
v34.BowDraw = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.2,
			["finish"] = 2.2,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125405388
		},
		{
			["id"] = nil,
			["gain"] = 1.1,
			["start"] = 0.1,
			["finish"] = 1.3,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125407698
		}
	}),
	["volume"] = v62.volume,
	["pitch"] = v62.pitch,
	["pitchVariance"] = v62.pitchVariance,
	["range"] = v62.range,
	["looped"] = v62.looped,
	["group"] = v62.group,
	["voices"] = v62.voices,
	["cooldown"] = v62.cooldown,
	["othersGain"] = v62.othersGain,
	["priority"] = v62.priority,
	["combo"] = v62.combo,
	["layers"] = nil
}
v34.BowRelease = v12({
	["volume"] = 1.1,
	["pitch"] = 0.95,
	["pitchVariance"] = 0.06,
	["range"] = 40,
	["voices"] = 4,
	["cooldown"] = 0.08,
	["othersGain"] = 0.9
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265374
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265255
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265488
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.7,
		["pitch"] = 1.8,
		["delay"] = 0.02,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.59,
				["start"] = 0.14,
				["finish"] = 0.57,
				["fade"] = 0.1,
				["id"] = "rbxassetid://" .. 9113069142
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.6,
		["pitch"] = 1.1,
		["delay"] = 0.03,
		["pitchVariance"] = 0.1,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.89,
				["finish"] = 1.3,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9113166206
			}
		}
	}
})
local v63 = {
	["volume"] = 0.9,
	["pitch"] = 1.2,
	["pitchVariance"] = 0.06,
	["range"] = 25,
	["voices"] = 2,
	["cooldown"] = 0.1,
	["othersGain"] = 0.8
}
v34.Nock = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.145,
			["finish"] = 0.25,
			["fade"] = 0.03,
			["id"] = "rbxassetid://" .. 9114004190
		},
		{
			["id"] = nil,
			["gain"] = 1.3,
			["start"] = 0.4,
			["finish"] = 0.49,
			["fade"] = 0.03,
			["id"] = "rbxassetid://" .. 9114004212
		}
	}),
	["volume"] = v63.volume,
	["pitch"] = v63.pitch,
	["pitchVariance"] = v63.pitchVariance,
	["range"] = v63.range,
	["looped"] = v63.looped,
	["group"] = v63.group,
	["voices"] = v63.voices,
	["cooldown"] = v63.cooldown,
	["othersGain"] = v63.othersGain,
	["priority"] = v63.priority,
	["combo"] = v63.combo,
	["layers"] = nil
}
local v64 = {
	["volume"] = 0.9,
	["pitchVariance"] = 0.12,
	["range"] = 6,
	["voices"] = 4,
	["cooldown"] = 0.08,
	["priority"] = true
}
v34.ArrowWhizz = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 3.2,
			["start"] = 0.89,
			["finish"] = 1.35,
			["fade"] = 0.2,
			["id"] = "rbxassetid://" .. 9113166206
		},
		{
			["id"] = nil,
			["gain"] = 3.2,
			["start"] = 0.89,
			["finish"] = 1.4,
			["fade"] = 0.2,
			["id"] = "rbxassetid://" .. 9113166561
		},
		{
			["id"] = nil,
			["gain"] = 0.5,
			["start"] = 0.2,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113634444
		}
	}),
	["volume"] = v64.volume,
	["pitch"] = v64.pitch,
	["pitchVariance"] = v64.pitchVariance,
	["range"] = v64.range,
	["looped"] = v64.looped,
	["group"] = v64.group,
	["voices"] = v64.voices,
	["cooldown"] = v64.cooldown,
	["othersGain"] = v64.othersGain,
	["priority"] = v64.priority,
	["combo"] = v64.combo,
	["layers"] = nil
}
v34.ArrowHitBody = v12({
	["volume"] = 1.2,
	["pitchVariance"] = 0.08,
	["range"] = 60,
	["voices"] = 5,
	["cooldown"] = 0.04,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.3,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113997823
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.3,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116197520
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.018,
				["finish"] = 0.22,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113535217
			}
		}
	}
})
v34.ArrowHitWood = v12({
	["volume"] = 1.1,
	["pitch"] = 0.85,
	["pitchVariance"] = 0.1,
	["range"] = 60,
	["voices"] = 5,
	["cooldown"] = 0.04
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.14,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9120962381
	},
	{
		["id"] = nil,
		["gain"] = 1.12,
		["start"] = 0.03,
		["finish"] = 0.17,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9120962638
	},
	{
		["id"] = nil,
		["gain"] = 1.34,
		["start"] = nil,
		["finish"] = 0.25,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9120962232
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.18,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9120962532
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.09,
				["finish"] = 0.3,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9120906272
			}
		}
	}
})
v34.ArrowHitStone = v12({
	["volume"] = 1.1,
	["pitchVariance"] = 0.1,
	["range"] = 60,
	["voices"] = 5,
	["cooldown"] = 0.04
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.15,
		["finish"] = 0.45,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113632278
	},
	{
		["id"] = nil,
		["gain"] = 1.29,
		["start"] = 0.06,
		["finish"] = 0.4,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113632257
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.3,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.88,
				["start"] = nil,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116669163
			}
		}
	}
})
local v65 = {
	["volume"] = 1.4,
	["pitchVariance"] = 0.1,
	["range"] = 60,
	["voices"] = 5,
	["cooldown"] = 0.04
}
v34.ArrowHitDirt = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1.34,
			["start"] = nil,
			["finish"] = 0.3,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118597103
		},
		{
			["id"] = nil,
			["gain"] = 0.59,
			["start"] = nil,
			["finish"] = 0.3,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9118598240
		},
		{
			["id"] = nil,
			["gain"] = 0.77,
			["start"] = 0.018,
			["finish"] = 0.25,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9114109300
		}
	}),
	["volume"] = v65.volume,
	["pitch"] = v65.pitch,
	["pitchVariance"] = v65.pitchVariance,
	["range"] = v65.range,
	["looped"] = v65.looped,
	["group"] = v65.group,
	["voices"] = v65.voices,
	["cooldown"] = v65.cooldown,
	["othersGain"] = v65.othersGain,
	["priority"] = v65.priority,
	["combo"] = v65.combo,
	["layers"] = nil
}
v34.ArrowHitMetal = v12({
	["volume"] = 1.05,
	["pitch"] = 1.1,
	["pitchVariance"] = 0.1,
	["range"] = 60,
	["voices"] = 5,
	["cooldown"] = 0.04
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.02,
		["finish"] = 0.2,
		["fade"] = 0.06,
		["id"] = "rbxassetid://" .. 9116685978
	},
	{
		["id"] = nil,
		["gain"] = 0.88,
		["start"] = nil,
		["finish"] = 0.2,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116669163
	},
	{
		["id"] = nil,
		["gain"] = 0.77,
		["start"] = nil,
		["finish"] = 0.2,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116669793
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1.29,
				["start"] = 0.06,
				["finish"] = 0.4,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113632257
			}
		}
	}
})
v34.BlowgunPuff = v12({
	["volume"] = 0.95,
	["pitch"] = 1.25,
	["pitchVariance"] = 0.05,
	["range"] = 35,
	["voices"] = 3,
	["cooldown"] = 0.1,
	["othersGain"] = 0.9
}, {
	{
		["id"] = nil,
		["gain"] = 0.4,
		["start"] = 0.14,
		["finish"] = 0.45,
		["fade"] = 0.1,
		["id"] = "rbxassetid://" .. 9113069142
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.8,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0,
				["finish"] = 0.12,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9126265374
			}
		}
	}
})
local v66 = {
	["volume"] = 0.85,
	["pitch"] = 1.45,
	["pitchVariance"] = 0.08,
	["range"] = 40,
	["voices"] = 4,
	["cooldown"] = 0.04,
	["priority"] = true
}
v34.DartHit = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.3,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113997823
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = 0.3,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116197520
		}
	}),
	["volume"] = v66.volume,
	["pitch"] = v66.pitch,
	["pitchVariance"] = v66.pitchVariance,
	["range"] = v66.range,
	["looped"] = v66.looped,
	["group"] = v66.group,
	["voices"] = v66.voices,
	["cooldown"] = v66.cooldown,
	["othersGain"] = v66.othersGain,
	["priority"] = v66.priority,
	["combo"] = v66.combo,
	["layers"] = nil
}
v34.HitMarker = v12({
	["volume"] = 1.229,
	["pitch"] = 1.1,
	["pitchVariance"] = 0.03,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.03,
	["priority"] = true,
	["combo"] = "tick"
}, v31(), {
	{
		["variants"] = nil,
		["volume"] = 0.468,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.09,
				["fade"] = 0.03,
				["id"] = "rbxassetid://" .. 9117485620
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.364,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = v30()
	}
})
v34.HeadshotDing = v12({
	["volume"] = 0.812,
	["pitch"] = 1.031,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.06,
	["priority"] = true,
	["combo"] = "continue"
}, v29(), {
	{
		["variants"] = nil,
		["volume"] = 0.714,
		["pitch"] = 1.3,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = v31()
	},
	{
		["variants"] = nil,
		["volume"] = 0.331,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.09,
				["fade"] = 0.03,
				["id"] = "rbxassetid://" .. 9117485620
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.257,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = v30()
	},
	{
		["variants"] = nil,
		["volume"] = 0.8,
		["pitch"] = 1.66,
		["delay"] = 0,
		["pitchVariance"] = 0,
		["variants"] = v28(0.4)
	},
	{
		["variants"] = nil,
		["volume"] = 0.25,
		["pitch"] = 0.971,
		["delay"] = 0,
		["pitchVariance"] = 0,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.1,
				["finish"] = 0.35,
				["fade"] = 0.12,
				["id"] = "rbxassetid://" .. 9126073001
			}
		}
	}
})
v34.KillConfirm = v12({
	["volume"] = 1.905,
	["pitch"] = 0.95,
	["pitchVariance"] = 0.03,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.08,
	["priority"] = true,
	["combo"] = "end"
}, v31(), {
	{
		["variants"] = nil,
		["volume"] = 0.506,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.09,
				["fade"] = 0.03,
				["id"] = "rbxassetid://" .. 9117485620
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.364,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = v30()
	},
	{
		["variants"] = nil,
		["volume"] = 0.773,
		["pitch"] = 0.95,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.083,
				["finish"] = 0.23,
				["fade"] = 0.06,
				["id"] = "rbxassetid://" .. 9117973587
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.526,
		["pitch"] = 1.15,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.018,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113535217
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.316,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.09,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9119603659
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 1.316,
		["pitch"] = 1.66,
		["delay"] = 0.02,
		["pitchVariance"] = 0,
		["variants"] = v28(0.5)
	},
	{
		["variants"] = nil,
		["volume"] = 0.632,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = 0.03,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.6,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9114036511
			}
		}
	}
})
v34.Hurt = v12({
	["volume"] = 2.481,
	["pitch"] = 0.8,
	["pitchVariance"] = 0.06,
	["voices"] = 2,
	["cooldown"] = 0.1,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.25,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113566937
	},
	{
		["id"] = nil,
		["gain"] = 0.75,
		["start"] = nil,
		["finish"] = 0.4,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113568548
	},
	{
		["id"] = nil,
		["gain"] = 1.5,
		["start"] = 0.178,
		["finish"] = 0.37,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9117971636
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1.197,
		["pitch"] = 0.85,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.018,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113535217
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.473,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.05,
				["finish"] = 0.18,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113819357
			}
		}
	}
})
local v67 = {
	["volume"] = 0.55,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 0.2,
	["priority"] = true
}
v34.LowHealth = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.33,
			["finish"] = 1.33,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 1839090417
		}
	}),
	["volume"] = v67.volume,
	["pitch"] = v67.pitch,
	["pitchVariance"] = v67.pitchVariance,
	["range"] = v67.range,
	["looped"] = v67.looped,
	["group"] = v67.group,
	["voices"] = v67.voices,
	["cooldown"] = v67.cooldown,
	["othersGain"] = v67.othersGain,
	["priority"] = v67.priority,
	["combo"] = v67.combo,
	["layers"] = nil
}
v34.Death = v12({
	["volume"] = 0.698,
	["pitch"] = 0.95,
	["pitchVariance"] = 0.05,
	["voices"] = 2,
	["cooldown"] = 0.5,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.22,
		["finish"] = 0.85,
		["fade"] = 0.15,
		["id"] = "rbxassetid://" .. 9113524242
	},
	{
		["id"] = nil,
		["gain"] = 2.85,
		["start"] = nil,
		["finish"] = 0.4,
		["fade"] = 0.12,
		["id"] = "rbxassetid://" .. 9113480915
	},
	{
		["id"] = nil,
		["gain"] = 0.97,
		["start"] = 0.43,
		["finish"] = 1,
		["fade"] = 0.2,
		["id"] = "rbxassetid://" .. 9113469691
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 4.263,
		["pitch"] = 0.65,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.018,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113535217
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.861,
		["pitch"] = 0.9,
		["delay"] = 0.02,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 1,
				["fade"] = 0.3,
				["id"] = "rbxassetid://" .. 9114036511
			}
		}
	}
})
local v68 = {
	["volume"] = 0.35,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 2
}
v34.EarRing = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.2,
			["finish"] = 3.2,
			["fade"] = 1.2,
			["id"] = "rbxassetid://" .. 9125986205
		}
	}),
	["volume"] = v68.volume,
	["pitch"] = v68.pitch,
	["pitchVariance"] = v68.pitchVariance,
	["range"] = v68.range,
	["looped"] = v68.looped,
	["group"] = v68.group,
	["voices"] = v68.voices,
	["cooldown"] = v68.cooldown,
	["othersGain"] = v68.othersGain,
	["priority"] = v68.priority,
	["combo"] = v68.combo,
	["layers"] = nil
}
v34.EquipTool = v12({
	["volume"] = 0.87,
	["pitchVariance"] = 0.05,
	["range"] = 30,
	["voices"] = 3,
	["cooldown"] = 0.1,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.35,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116257572
	},
	{
		["id"] = nil,
		["gain"] = 1.11,
		["start"] = 0.44,
		["finish"] = 0.74,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116257572
	},
	{
		["id"] = nil,
		["gain"] = 1.31,
		["start"] = 0.04,
		["finish"] = 0.29,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116194425
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.05,
				["finish"] = 0.18,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113819357
			}
		}
	}
})
v34.EquipBow = v12({
	["volume"] = 0.9,
	["pitch"] = 1.05,
	["pitchVariance"] = 0.05,
	["range"] = 30,
	["voices"] = 3,
	["cooldown"] = 0.1,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.1,
		["finish"] = 0.6,
		["fade"] = 0.15,
		["id"] = "rbxassetid://" .. 9125405163
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.35,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9116257572
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.4,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.05,
				["finish"] = 0.18,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9113819357
			}
		}
	}
})
local v69 = {
	["volume"] = 0.7,
	["pitchVariance"] = 0.08,
	["range"] = 30,
	["voices"] = 3,
	["cooldown"] = 0.1,
	["othersGain"] = 0.8
}
v34.EquipSoft = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.058,
			["finish"] = 0.22,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113819357
		},
		{
			["id"] = nil,
			["gain"] = 1.5,
			["start"] = 0.058,
			["finish"] = 0.23,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113819837
		},
		{
			["id"] = nil,
			["gain"] = 0.91,
			["start"] = 0.033,
			["finish"] = 0.185,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113820130
		}
	}),
	["volume"] = v69.volume,
	["pitch"] = v69.pitch,
	["pitchVariance"] = v69.pitchVariance,
	["range"] = v69.range,
	["looped"] = v69.looped,
	["group"] = v69.group,
	["voices"] = v69.voices,
	["cooldown"] = v69.cooldown,
	["othersGain"] = v69.othersGain,
	["priority"] = v69.priority,
	["combo"] = v69.combo,
	["layers"] = nil
}
v34.ArmourEquip = v12({
	["volume"] = 0.9,
	["pitchVariance"] = 0.05,
	["range"] = 30,
	["voices"] = 2,
	["cooldown"] = 0.2,
	["othersGain"] = 0.8
}, v_u_19({
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 6760627839
	}
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.058,
		["finish"] = 0.22,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113819357
	},
	{
		["id"] = nil,
		["gain"] = 1.5,
		["start"] = 0.058,
		["finish"] = 0.23,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9113819837
	}
}), {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.2,
		["delay"] = 0.05,
		["pitchVariance"] = 0.05,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.88,
				["start"] = nil,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116669163
			}
		}
	}
})
local v70 = {
	["volume"] = 1.3,
	["pitch"] = 1,
	["pitchVariance"] = 0.06,
	["range"] = 25,
	["voices"] = 2,
	["cooldown"] = 0.2,
	["othersGain"] = 0.8
}
v34.Eat = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1.2,
			["start"] = 0.88,
			["finish"] = 1.46,
			["fade"] = 0.08,
			["id"] = "rbxassetid://" .. 9114224859
		},
		{
			["id"] = nil,
			["gain"] = 2.6,
			["start"] = 3.2,
			["finish"] = 3.76,
			["fade"] = 0.06,
			["id"] = "rbxassetid://" .. 9114224933
		},
		{
			["id"] = nil,
			["gain"] = 2.6,
			["start"] = 4.27,
			["finish"] = 4.62,
			["fade"] = 0.06,
			["id"] = "rbxassetid://" .. 9114224933
		},
		{
			["id"] = nil,
			["gain"] = 3,
			["start"] = 0.88,
			["finish"] = 1.21,
			["fade"] = 0.06,
			["id"] = "rbxassetid://" .. 9114225056
		}
	}),
	["volume"] = v70.volume,
	["pitch"] = v70.pitch,
	["pitchVariance"] = v70.pitchVariance,
	["range"] = v70.range,
	["looped"] = v70.looped,
	["group"] = v70.group,
	["voices"] = v70.voices,
	["cooldown"] = v70.cooldown,
	["othersGain"] = v70.othersGain,
	["priority"] = v70.priority,
	["combo"] = v70.combo,
	["layers"] = nil
}
v34.Drink = v12({
	["volume"] = 1.6,
	["pitchVariance"] = 0.05,
	["range"] = 25,
	["voices"] = 2,
	["cooldown"] = 0.2,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1.5,
		["start"] = 0.592,
		["finish"] = 0.72,
		["fade"] = 0.04,
		["id"] = "rbxassetid://" .. 9114172109
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1,
		["pitch"] = 1.06,
		["delay"] = 0.25,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1.5,
				["start"] = 0.592,
				["finish"] = 0.72,
				["fade"] = 0.04,
				["id"] = "rbxassetid://" .. 9114172109
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.9,
		["pitch"] = 0.95,
		["delay"] = 0.5,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1.5,
				["start"] = 0.592,
				["finish"] = 0.72,
				["fade"] = 0.04,
				["id"] = "rbxassetid://" .. 9114172109
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 0.95,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.09,
				["finish"] = 0.5,
				["fade"] = 0.1,
				["id"] = "rbxassetid://" .. 9120584388
			}
		}
	}
})
v34.Inject = v12({
	["volume"] = 0.45,
	["pitch"] = 1.4,
	["pitchVariance"] = 0.04,
	["range"] = 25,
	["voices"] = 1,
	["cooldown"] = 0.2,
	["othersGain"] = 0.8
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.145,
		["finish"] = 0.25,
		["fade"] = 0.03,
		["id"] = "rbxassetid://" .. 9114004190
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.9,
		["pitch"] = 1.7,
		["delay"] = 0.03,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.15,
				["finish"] = 0.6,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9113069142
			}
		}
	}
})
v34.HealDone = v12({
	["volume"] = 0.38,
	["pitch"] = 0.83,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 0.2
}, v28(0.4), {
	{
		["variants"] = nil,
		["volume"] = 1,
		["pitch"] = 1.245,
		["delay"] = 0.07,
		["pitchVariance"] = 0,
		["variants"] = v28(0.5)
	}
})
local v71 = {
	["volume"] = 0.9,
	["pitch"] = 1.15,
	["pitchVariance"] = 0.08,
	["range"] = 30,
	["voices"] = 3,
	["cooldown"] = 0.05,
	["othersGain"] = 0.7
}
v34.PickUp = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.91,
			["start"] = 0.033,
			["finish"] = 0.185,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113820130
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.058,
			["finish"] = 0.22,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113819357
		},
		{
			["id"] = nil,
			["gain"] = 2.43,
			["start"] = 1.003,
			["finish"] = 1.215,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116250475
		}
	}),
	["volume"] = v71.volume,
	["pitch"] = v71.pitch,
	["pitchVariance"] = v71.pitchVariance,
	["range"] = v71.range,
	["looped"] = v71.looped,
	["group"] = v71.group,
	["voices"] = v71.voices,
	["cooldown"] = v71.cooldown,
	["othersGain"] = v71.othersGain,
	["priority"] = v71.priority,
	["combo"] = v71.combo,
	["layers"] = nil
}
local v72 = {
	["volume"] = 0.9,
	["pitchVariance"] = 0.08,
	["range"] = 40,
	["voices"] = 3,
	["cooldown"] = 0.06,
	["othersGain"] = 0.8
}
v34.Drop = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 1.258,
			["finish"] = 1.54,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113246178
		},
		{
			["id"] = nil,
			["gain"] = 2.43,
			["start"] = 1.003,
			["finish"] = 1.215,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9116250475
		},
		{
			["id"] = nil,
			["gain"] = 0.84,
			["start"] = 0.978,
			["finish"] = 1.785,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113722165
		},
		{
			["id"] = nil,
			["gain"] = 0.49,
			["start"] = 2.273,
			["finish"] = 2.565,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9113968322
		}
	}),
	["volume"] = v72.volume,
	["pitch"] = v72.pitch,
	["pitchVariance"] = v72.pitchVariance,
	["range"] = v72.range,
	["looped"] = v72.looped,
	["group"] = v72.group,
	["voices"] = v72.voices,
	["cooldown"] = v72.cooldown,
	["othersGain"] = v72.othersGain,
	["priority"] = v72.priority,
	["combo"] = v72.combo,
	["layers"] = nil
}
local v73 = {
	["volume"] = 0.7,
	["pitch"] = 0.9,
	["pitchVariance"] = 0.05,
	["range"] = 35,
	["voices"] = 3,
	["cooldown"] = 0.3
}
v34.ChestCreak = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.76,
			["start"] = 0.5,
			["finish"] = 0.95,
			["fade"] = 0.15,
			["id"] = "rbxassetid://" .. 9126282061
		},
		{
			["id"] = nil,
			["gain"] = 1.11,
			["start"] = 0.178,
			["finish"] = 0.62,
			["fade"] = 0.15,
			["id"] = "rbxassetid://" .. 9125407169
		}
	}),
	["volume"] = v73.volume,
	["pitch"] = v73.pitch,
	["pitchVariance"] = v73.pitchVariance,
	["range"] = v73.range,
	["looped"] = v73.looped,
	["group"] = v73.group,
	["voices"] = v73.voices,
	["cooldown"] = v73.cooldown,
	["othersGain"] = v73.othersGain,
	["priority"] = v73.priority,
	["combo"] = v73.combo,
	["layers"] = nil
}
v34.ChestOpen = v12({
	["volume"] = 0.95,
	["pitch"] = 1.35,
	["pitchVariance"] = 0.06,
	["range"] = 45,
	["voices"] = 3,
	["cooldown"] = 0.12
}, {
	{
		["id"] = nil,
		["gain"] = 0.76,
		["start"] = 0.5,
		["finish"] = 1.3,
		["fade"] = 0.2,
		["id"] = "rbxassetid://" .. 9126282061
	},
	{
		["id"] = nil,
		["gain"] = 1.11,
		["start"] = 0.178,
		["finish"] = 0.85,
		["fade"] = 0.2,
		["id"] = "rbxassetid://" .. 9125407169
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.7,
		["pitch"] = 1.3,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.028,
				["finish"] = 0.275,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116723367
			}
		}
	}
})
v34.ChestClose = v12({
	["volume"] = 1.05,
	["pitch"] = 1.3,
	["pitchVariance"] = 0.06,
	["range"] = 45,
	["voices"] = 3,
	["cooldown"] = 0.12
}, {
	{
		["id"] = nil,
		["gain"] = 1.22,
		["start"] = 0.188,
		["finish"] = 0.755,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9114137370
	},
	{
		["id"] = nil,
		["gain"] = 1.25,
		["start"] = 1.003,
		["finish"] = 1.505,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9114137370
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.35,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.94,
				["start"] = nil,
				["finish"] = nil,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9120893758
			}
		}
	}
})
v34.LargeChestOpen = v12({
	["volume"] = 1,
	["pitch"] = 1.05,
	["pitchVariance"] = 0.05,
	["range"] = 50,
	["voices"] = 3,
	["cooldown"] = 0.12
}, {
	{
		["id"] = nil,
		["gain"] = 0.8,
		["start"] = 0.5,
		["finish"] = 1.45,
		["fade"] = 0.25,
		["id"] = "rbxassetid://" .. 9126282061
	},
	{
		["id"] = nil,
		["gain"] = 1.15,
		["start"] = 0.178,
		["finish"] = 1,
		["fade"] = 0.25,
		["id"] = "rbxassetid://" .. 9125407169
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.45,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.88,
				["start"] = nil,
				["finish"] = 0.2,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116669163
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.6,
		["pitch"] = 1,
		["delay"] = 0.05,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.028,
				["finish"] = 0.275,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116723367
			}
		}
	}
})
v34.LargeChestClose = v12({
	["volume"] = 1.1,
	["pitch"] = 1,
	["pitchVariance"] = 0.05,
	["range"] = 55,
	["voices"] = 3,
	["cooldown"] = 0.12
}, {
	{
		["id"] = nil,
		["gain"] = 1.25,
		["start"] = 0.188,
		["finish"] = 0.755,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9114137370
	},
	{
		["id"] = nil,
		["gain"] = 1.3,
		["start"] = 1.003,
		["finish"] = 1.505,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9114137370
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.45,
		["pitch"] = 0.95,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 0.94,
				["start"] = nil,
				["finish"] = nil,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9120893758
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.35,
		["pitch"] = 1.2,
		["delay"] = 0.03,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1.17,
				["start"] = 1.348,
				["finish"] = 1.56,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116640400
			}
		}
	}
})
local v74 = {
	["volume"] = 0.12,
	["pitch"] = 2,
	["range"] = 36,
	["looped"] = true,
	["group"] = "SFX",
	["voices"] = 6
}
v34.ChestGlow = {
	["variants"] = v_u_5((v_u_19({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 10,
			["finish"] = 110,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 1837463526
		}
	}, {
		{
			["id"] = nil,
			["gain"] = 0.6,
			["start"] = 1,
			["finish"] = 17,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125742111
		}
	}, 0.6))),
	["volume"] = v74.volume,
	["pitch"] = v74.pitch,
	["pitchVariance"] = v74.pitchVariance,
	["range"] = v74.range,
	["looped"] = v74.looped,
	["group"] = v74.group,
	["voices"] = v74.voices,
	["cooldown"] = v74.cooldown,
	["othersGain"] = v74.othersGain,
	["priority"] = v74.priority,
	["combo"] = v74.combo,
	["layers"] = nil
}
local v75 = {
	["volume"] = 0.35,
	["pitch"] = 1.3,
	["pitchVariance"] = 0.06,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.03
}
v34.RevealFlicker = {
	["variants"] = v_u_5((v30())),
	["volume"] = v75.volume,
	["pitch"] = v75.pitch,
	["pitchVariance"] = v75.pitchVariance,
	["range"] = v75.range,
	["looped"] = v75.looped,
	["group"] = v75.group,
	["voices"] = v75.voices,
	["cooldown"] = v75.cooldown,
	["othersGain"] = v75.othersGain,
	["priority"] = v75.priority,
	["combo"] = v75.combo,
	["layers"] = nil
}
v34.RevealFlip = v12({
	["volume"] = 0.7,
	["pitch"] = 1.15,
	["pitchVariance"] = 0.05,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.05
}, {
	{
		["id"] = nil,
		["gain"] = 0.88,
		["start"] = 0.168,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 15675024286
	},
	{
		["id"] = nil,
		["gain"] = 1.14,
		["start"] = 0.048,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 15675028888
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.25,
		["pitch"] = 1.4,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = v31()
	}
})
v34.RevealCommon = v12({
	["volume"] = 0.9,
	["pitchVariance"] = 0.03,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.03
}, {
	{
		["id"] = nil,
		["gain"] = 1.66,
		["start"] = nil,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 15675032796
	},
	{
		["id"] = nil,
		["gain"] = 0.6,
		["start"] = nil,
		["finish"] = nil,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 15675059323
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = v31()
	}
})
v34.RevealUncommon = v12({
	["volume"] = 1,
	["pitch"] = 1.245,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.05
}, v28(0.6), {
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = v31()
	}
})
v34.RevealRare = v12({
	["volume"] = 1.2,
	["pitch"] = 1.66,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.05,
	["priority"] = true
}, v28(0.8), {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1.245,
		["delay"] = 0.08,
		["pitchVariance"] = 0,
		["variants"] = v28(0.8)
	},
	{
		["variants"] = nil,
		["volume"] = 0.4,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = v31()
	}
})
v34.RevealEpic = v12({
	["volume"] = 1.3,
	["pitch"] = 2.49,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.05,
	["priority"] = true
}, v28(1), {
	{
		["variants"] = nil,
		["volume"] = 0.7,
		["pitch"] = 1.66,
		["delay"] = 0.08,
		["pitchVariance"] = 0,
		["variants"] = v28(1)
	},
	{
		["variants"] = nil,
		["volume"] = 0.3,
		["pitch"] = 0.971,
		["delay"] = 0.05,
		["pitchVariance"] = 0,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.1,
				["finish"] = 0.5,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9126073001
			}
		}
	},
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 0.9,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = v31()
	}
})
v34.RevealLegendary = v12({
	["volume"] = 1.4,
	["pitch"] = 3.32,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.05,
	["priority"] = true
}, v28(1.2), {
	{
		["variants"] = nil,
		["volume"] = 0.9,
		["pitch"] = 1.031,
		["delay"] = 0,
		["pitchVariance"] = 0,
		["variants"] = v29()
	},
	{
		["variants"] = nil,
		["volume"] = 0.8,
		["pitch"] = 2.49,
		["delay"] = 0.08,
		["pitchVariance"] = 0,
		["variants"] = v28(1.2)
	},
	{
		["variants"] = nil,
		["volume"] = 0.7,
		["pitch"] = 1.66,
		["delay"] = 0.16,
		["pitchVariance"] = 0,
		["variants"] = v28(1.2)
	},
	{
		["variants"] = nil,
		["volume"] = 0.4,
		["pitch"] = 0.971,
		["delay"] = 0.05,
		["pitchVariance"] = 0,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.1,
				["finish"] = 0.6,
				["fade"] = 0.3,
				["id"] = "rbxassetid://" .. 9126073001
			}
		}
	}
})
v34.RevealTick = v12({
	["volume"] = 0.8,
	["pitchVariance"] = 0,
	["group"] = "UI",
	["voices"] = 4,
	["cooldown"] = 0.05,
	["priority"] = true
}, v30(), {
	{
		["variants"] = nil,
		["volume"] = 0.25,
		["pitch"] = 1.2,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.09,
				["fade"] = 0.03,
				["id"] = "rbxassetid://" .. 9117485620
			}
		}
	}
})
local v76 = {
	["volume"] = 0.9,
	["pitchVariance"] = 0.02,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.04,
	["priority"] = true
}
v34.RevealSlowTick = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.9,
			["start"] = 10,
			["finish"] = 10.22,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119992841
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 7.3,
			["finish"] = 7.52,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119992841
		},
		{
			["id"] = nil,
			["gain"] = 0.96,
			["start"] = 13.2,
			["finish"] = 13.42,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119992841
		}
	}),
	["volume"] = v76.volume,
	["pitch"] = v76.pitch,
	["pitchVariance"] = v76.pitchVariance,
	["range"] = v76.range,
	["looped"] = v76.looped,
	["group"] = v76.group,
	["voices"] = v76.voices,
	["cooldown"] = v76.cooldown,
	["othersGain"] = v76.othersGain,
	["priority"] = v76.priority,
	["combo"] = v76.combo,
	["layers"] = nil
}
local v77 = {
	["volume"] = 0.6,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.25,
	["priority"] = true
}
v34.RevealHeartbeat = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.33,
			["finish"] = 1.33,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 1839090417
		}
	}),
	["volume"] = v77.volume,
	["pitch"] = v77.pitch,
	["pitchVariance"] = v77.pitchVariance,
	["range"] = v77.range,
	["looped"] = v77.looped,
	["group"] = v77.group,
	["voices"] = v77.voices,
	["cooldown"] = v77.cooldown,
	["othersGain"] = v77.othersGain,
	["priority"] = v77.priority,
	["combo"] = v77.combo,
	["layers"] = nil
}
local v78 = {
	["volume"] = 0.85,
	["group"] = "UI",
	["voices"] = 1,
	["cooldown"] = 1
}
v34.RevealSwell = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9043335401
		}
	}),
	["volume"] = v78.volume,
	["pitch"] = v78.pitch,
	["pitchVariance"] = v78.pitchVariance,
	["range"] = v78.range,
	["looped"] = v78.looped,
	["group"] = v78.group,
	["voices"] = v78.voices,
	["cooldown"] = v78.cooldown,
	["othersGain"] = v78.othersGain,
	["priority"] = v78.priority,
	["combo"] = v78.combo,
	["layers"] = nil
}
v34.RevealSlam = v12({
	["volume"] = 1,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.3,
	["priority"] = true
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 4,
		["fade"] = 1,
		["id"] = "rbxassetid://" .. 1837831782
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.6,
		["pitch"] = 1.1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = nil,
				["finish"] = 0.6,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9114036511
			}
		}
	}
})
local v79 = {
	["volume"] = 0.981,
	["pitchVariance"] = 0.04,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.03
}
v34.UiClick = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1.66,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 15675032796
		},
		{
			["id"] = nil,
			["gain"] = 0.6,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 15675059323
		}
	}),
	["volume"] = v79.volume,
	["pitch"] = v79.pitch,
	["pitchVariance"] = v79.pitchVariance,
	["range"] = v79.range,
	["looped"] = v79.looped,
	["group"] = v79.group,
	["voices"] = v79.voices,
	["cooldown"] = v79.cooldown,
	["othersGain"] = v79.othersGain,
	["priority"] = v79.priority,
	["combo"] = v79.combo,
	["layers"] = nil
}
local v80 = {
	["volume"] = 1.23,
	["pitchVariance"] = 0.05,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.05
}
v34.UiHover = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.91,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 10066931761
		},
		{
			["id"] = nil,
			["gain"] = 1.1,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 10066936758
		},
		{
			["id"] = nil,
			["gain"] = 1.22,
			["start"] = nil,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 10066942189
		}
	}),
	["volume"] = v80.volume,
	["pitch"] = v80.pitch,
	["pitchVariance"] = v80.pitchVariance,
	["range"] = v80.range,
	["looped"] = v80.looped,
	["group"] = v80.group,
	["voices"] = v80.voices,
	["cooldown"] = v80.cooldown,
	["othersGain"] = v80.othersGain,
	["priority"] = v80.priority,
	["combo"] = v80.combo,
	["layers"] = nil
}
local v81 = {
	["volume"] = 0.555,
	["pitchVariance"] = 0.04,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.1
}
v34.UiOpen = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.88,
			["start"] = 0.168,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 15675024286
		},
		{
			["id"] = nil,
			["gain"] = 1.14,
			["start"] = 0.048,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 15675028888
		}
	}),
	["volume"] = v81.volume,
	["pitch"] = v81.pitch,
	["pitchVariance"] = v81.pitchVariance,
	["range"] = v81.range,
	["looped"] = v81.looped,
	["group"] = v81.group,
	["voices"] = v81.voices,
	["cooldown"] = v81.cooldown,
	["othersGain"] = v81.othersGain,
	["priority"] = v81.priority,
	["combo"] = v81.combo,
	["layers"] = nil
}
local v82 = {
	["volume"] = 0.464,
	["pitchVariance"] = 0.04,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.1
}
v34.UiClose = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.048,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 15674975792
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.008,
			["finish"] = nil,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 15675012262
		}
	}),
	["volume"] = v82.volume,
	["pitch"] = v82.pitch,
	["pitchVariance"] = v82.pitchVariance,
	["range"] = v82.range,
	["looped"] = v82.looped,
	["group"] = v82.group,
	["voices"] = v82.voices,
	["cooldown"] = v82.cooldown,
	["othersGain"] = v82.othersGain,
	["priority"] = v82.priority,
	["combo"] = v82.combo,
	["layers"] = nil
}
v34.UiDenied = v12({
	["volume"] = 0.64,
	["pitch"] = 0.75,
	["pitchVariance"] = 0.04,
	["group"] = "UI",
	["voices"] = 2,
	["cooldown"] = 0.1
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265488
	},
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 0.19,
		["fade"] = nil,
		["id"] = "rbxassetid://" .. 9126265374
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 1.12,
		["pitch"] = 0.8,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.028,
				["finish"] = 0.275,
				["fade"] = nil,
				["id"] = "rbxassetid://" .. 9116723367
			}
		}
	}
})
local v83 = {
	["volume"] = 1.2,
	["pitchVariance"] = 0.03,
	["group"] = "UI",
	["voices"] = 3,
	["cooldown"] = 0.1
}
v34.Notice = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.77,
			["start"] = 0.35,
			["finish"] = 1.9,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9126102058
		},
		{
			["id"] = nil,
			["gain"] = 1.29,
			["start"] = nil,
			["finish"] = 2,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9114133612
		}
	}),
	["volume"] = v83.volume,
	["pitch"] = v83.pitch,
	["pitchVariance"] = v83.pitchVariance,
	["range"] = v83.range,
	["looped"] = v83.looped,
	["group"] = v83.group,
	["voices"] = v83.voices,
	["cooldown"] = v83.cooldown,
	["othersGain"] = v83.othersGain,
	["priority"] = v83.priority,
	["combo"] = v83.combo,
	["layers"] = nil
}
v34.SpeakerChime = v12({
	["volume"] = 1.5,
	["pitch"] = 1.88,
	["pitchVariance"] = 0,
	["range"] = 400,
	["group"] = "Speakers",
	["voices"] = 4,
	["cooldown"] = 0.5
}, v28(0.9), {
	{
		["variants"] = nil,
		["volume"] = 0.9,
		["pitch"] = 1.41,
		["delay"] = 0.34,
		["pitchVariance"] = 0,
		["variants"] = v28(1.2)
	},
	{
		["variants"] = nil,
		["volume"] = 0.18,
		["pitch"] = 0.971,
		["delay"] = 0.34,
		["pitchVariance"] = 0,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.1,
				["finish"] = 0.5,
				["fade"] = 0.2,
				["id"] = "rbxassetid://" .. 9126073001
			}
		}
	}
})
local v84 = {
	["volume"] = 0.9,
	["pitchVariance"] = 0.02,
	["range"] = 400,
	["group"] = "Speakers",
	["voices"] = 4,
	["cooldown"] = 0.2
}
v34.SpeakerTick = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 0.9,
			["start"] = 10,
			["finish"] = 10.22,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119992841
		},
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 7.3,
			["finish"] = 7.52,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119992841
		},
		{
			["id"] = nil,
			["gain"] = 0.96,
			["start"] = 13.2,
			["finish"] = 13.42,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9119992841
		}
	}),
	["volume"] = v84.volume,
	["pitch"] = v84.pitch,
	["pitchVariance"] = v84.pitchVariance,
	["range"] = v84.range,
	["looped"] = v84.looped,
	["group"] = v84.group,
	["voices"] = v84.voices,
	["cooldown"] = v84.cooldown,
	["othersGain"] = v84.othersGain,
	["priority"] = v84.priority,
	["combo"] = v84.combo,
	["layers"] = nil
}
local v85 = {
	["volume"] = 0.5,
	["pitch"] = 0.9,
	["range"] = 400,
	["group"] = "Speakers",
	["voices"] = 2,
	["cooldown"] = 1
}
v34.SpeakerTail = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 0.3,
			["finish"] = 3.2,
			["fade"] = 1,
			["id"] = "rbxassetid://" .. 9125484367
		}
	}),
	["volume"] = v85.volume,
	["pitch"] = v85.pitch,
	["pitchVariance"] = v85.pitchVariance,
	["range"] = v85.range,
	["looped"] = v85.looped,
	["group"] = v85.group,
	["voices"] = v85.voices,
	["cooldown"] = v85.cooldown,
	["othersGain"] = v85.othersGain,
	["priority"] = v85.priority,
	["combo"] = v85.combo,
	["layers"] = nil
}
local v86 = {
	["volume"] = 0.3,
	["pitch"] = 0.6,
	["looped"] = true,
	["group"] = "Speakers",
	["voices"] = 1
}
v34.BroadcastBed = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 1,
			["finish"] = 17,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9125742111
		}
	}),
	["volume"] = v86.volume,
	["pitch"] = v86.pitch,
	["pitchVariance"] = v86.pitchVariance,
	["range"] = v86.range,
	["looped"] = v86.looped,
	["group"] = v86.group,
	["voices"] = v86.voices,
	["cooldown"] = v86.cooldown,
	["othersGain"] = v86.othersGain,
	["priority"] = v86.priority,
	["combo"] = v86.combo,
	["layers"] = nil
}
v34.SpeakerStingerCountdown = v12({
	["volume"] = 1.2,
	["pitch"] = 0.9,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 2
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.1,
		["finish"] = 2.8,
		["fade"] = 0.6,
		["id"] = "rbxassetid://" .. 9125484526
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1.66,
		["delay"] = 0.05,
		["pitchVariance"] = 0,
		["variants"] = v28(0.5)
	}
})
v34.SpeakerStingerWarning = v12({
	["volume"] = 1.3,
	["pitch"] = 0.75,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 2
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.05,
		["finish"] = 3,
		["fade"] = 0.8,
		["id"] = "rbxassetid://" .. 9114630421
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.5,
		["pitch"] = 1,
		["delay"] = 0.05,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.1,
				["finish"] = 2.5,
				["fade"] = 0.6,
				["id"] = "rbxassetid://" .. 9125484367
			}
		}
	}
})
local v87 = {
	["volume"] = 2.4,
	["pitch"] = 0.6,
	["pitchVariance"] = 0.02,
	["group"] = "Speakers",
	["voices"] = 2,
	["cooldown"] = 0.4,
	["priority"] = true
}
v34.DeathToll = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1.09,
			["start"] = nil,
			["finish"] = 3.2,
			["fade"] = 1.2,
			["id"] = "rbxassetid://" .. 9113804171
		},
		{
			["id"] = nil,
			["gain"] = 0.92,
			["start"] = nil,
			["finish"] = 3.2,
			["fade"] = 1.2,
			["id"] = "rbxassetid://" .. 9113804189
		}
	}),
	["volume"] = v87.volume,
	["pitch"] = v87.pitch,
	["pitchVariance"] = v87.pitchVariance,
	["range"] = v87.range,
	["looped"] = v87.looped,
	["group"] = v87.group,
	["voices"] = v87.voices,
	["cooldown"] = v87.cooldown,
	["othersGain"] = v87.othersGain,
	["priority"] = v87.priority,
	["combo"] = v87.combo,
	["layers"] = nil
}
v34.Horn = v12({
	["volume"] = 1.4,
	["pitch"] = 0.85,
	["pitchVariance"] = 0,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 2
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.24,
		["finish"] = 4.6,
		["fade"] = 0.6,
		["id"] = "rbxassetid://" .. 9119077419
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.6,
		["pitch"] = 0.85,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.92,
				["finish"] = 5.4,
				["fade"] = 0.6,
				["id"] = "rbxassetid://" .. 9119077417
			}
		}
	}
})
v34.PitHorn = v12({
	["volume"] = 0.95,
	["pitchVariance"] = 0,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 2
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = 0.286,
		["finish"] = 1.8,
		["fade"] = 0.5,
		["id"] = "rbxassetid://" .. 9119077419
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.4,
		["pitch"] = 1,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.96,
				["finish"] = 2.4,
				["fade"] = 0.5,
				["id"] = "rbxassetid://" .. 9119077417
			}
		}
	}
})
v34.VictoryStinger = v12({
	["volume"] = 1.1,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 4
}, {
	{
		["id"] = nil,
		["gain"] = 1,
		["start"] = nil,
		["finish"] = 5,
		["fade"] = 1.2,
		["id"] = "rbxassetid://" .. 1837831782
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.7,
		["pitch"] = 1.66,
		["delay"] = 0.25,
		["pitchVariance"] = 0,
		["variants"] = v28(0.9)
	},
	{
		["variants"] = nil,
		["volume"] = 0.7,
		["pitch"] = 2.49,
		["delay"] = 0.5,
		["pitchVariance"] = 0,
		["variants"] = v28(0.9)
	},
	{
		["variants"] = nil,
		["volume"] = 0.8,
		["pitch"] = 3.32,
		["delay"] = 0.75,
		["pitchVariance"] = 0,
		["variants"] = v28(1.2)
	}
})
local v88 = {
	["volume"] = 0.7,
	["pitch"] = 0.9,
	["looped"] = true,
	["group"] = "Music",
	["voices"] = 1
}
v34.CountdownDrone = {
	["variants"] = v_u_5({
		{
			["id"] = nil,
			["gain"] = 1,
			["start"] = 4,
			["finish"] = 336,
			["fade"] = nil,
			["id"] = "rbxassetid://" .. 9043359699
		}
	}),
	["volume"] = v88.volume,
	["pitch"] = v88.pitch,
	["pitchVariance"] = v88.pitchVariance,
	["range"] = v88.range,
	["looped"] = v88.looped,
	["group"] = v88.group,
	["voices"] = v88.voices,
	["cooldown"] = v88.cooldown,
	["othersGain"] = v88.othersGain,
	["priority"] = v88.priority,
	["combo"] = v88.combo,
	["layers"] = nil
}
local v89 = {
	["volume"] = 0.85,
	["looped"] = true,
	["group"] = "Music",
	["range"] = 80
}
local v90 = {}
local v91 = v1.music.startS
local v92 = v1.music.startS + v1.music.loopS
__set_list(v90, 1, {{
	["id"] = nil,
	["gain"] = 1,
	["start"] = nil,
	["finish"] = nil,
	["fade"] = nil,
	["id"] = "rbxassetid://" .. 1836161111,
	["start"] = v91,
	["finish"] = v92
}})
v34.TauntSong = {
	["variants"] = v_u_5(v90),
	["volume"] = v89.volume,
	["pitch"] = v89.pitch,
	["pitchVariance"] = v89.pitchVariance,
	["range"] = v89.range,
	["looped"] = v89.looped,
	["group"] = v89.group,
	["voices"] = v89.voices,
	["cooldown"] = v89.cooldown,
	["othersGain"] = v89.othersGain,
	["priority"] = v89.priority,
	["combo"] = v89.combo,
	["layers"] = nil
}
v34.PitSiren = v12({
	["volume"] = 1,
	["pitch"] = 0.6,
	["group"] = "Speakers",
	["voices"] = 1,
	["cooldown"] = 3
}, {
	{
		["id"] = nil,
		["gain"] = 0.9,
		["start"] = 7.3,
		["finish"] = 9.3,
		["fade"] = 0.6,
		["id"] = "rbxassetid://" .. 9119992841
	}
}, {
	{
		["variants"] = nil,
		["volume"] = 0.6,
		["pitch"] = 0.6,
		["delay"] = 0,
		["pitchVariance"] = nil,
		["variants"] = {
			{
				["id"] = nil,
				["gain"] = 1,
				["start"] = 0.05,
				["finish"] = 3,
				["fade"] = 0.8,
				["id"] = "rbxassetid://" .. 9114630421
			}
		}
	}
})
local v93 = v34.UiDenied
local v94
if v93 == nil then
	v94 = false
else
	v94 = v34.CameraShutter == nil
end
assert(v94, "Sounds alias CameraShutter: UiDenied missing or CameraShutter taken")
local v95 = table.clone(v93)
v95.pitch = 1.4
v95.volume = 0.35
v34.CameraShutter = v95
v34.CameraShutter.group = "SFX"
v34.CameraShutter.range = 40
local v96 = v34.HitMarker
local v97
if v96 == nil then
	v97 = false
else
	v97 = v34.HitMarkerShot == nil
end
assert(v97, "Sounds alias HitMarkerShot: HitMarker missing or HitMarkerShot taken")
local v98 = table.clone(v96)
v98.pitch = v96.pitch
v98.volume = v96.volume
v34.HitMarkerShot = v98
v34.HitMarkerShot.combo = nil
local v99 = require("./SoundNear")
local v100 = v34.HeadshotDing
local v101
if v100 == nil then
	v101 = false
else
	v101 = v34.HeadshotNear == nil
end
assert(v101, "Sounds alias HeadshotNear: HeadshotDing missing or HeadshotNear taken")
local v102 = table.clone(v100)
v102.pitch = v100.pitch
v102.volume = 0.45
v34.HeadshotNear = v102
v34.HeadshotNear.group = "SFX"
v34.HeadshotNear.range = v99.range
v34.HeadshotNear.combo = nil
v34.HeadshotNear.priority = nil
v34.HeadshotNear.cooldown = 0.1
require("../Types/Sounds")
local function v_u_112(p103) -- name: packVariants
	local v104 = {}
	for _, v105 in p103 or {} do
		local v106 = v105.id
		local v107 = v105.gain
		local v108 = v105.start
		local v109 = v105.finish
		local v110 = v105.fade
		local v111 = {
			["id"] = "rbxassetid://" .. v106,
			["gain"] = v107 or 1,
			["start"] = v108,
			["finish"] = v109,
			["fade"] = v110,
			["pitch"] = v105.pitch
		}
		table.insert(v104, v111)
	end
	return v104
end
local function v_u_119(p113, p114) -- name: packLayers
	-- upvalues: (copy) v_u_5, (copy) v_u_112
	local v115 = {}
	for _, v116 in p114 or {} do
		local v117
		if v116.alias then
			v117 = table.clone(p113[v116.alias].variants)
		else
			v117 = v_u_5((v_u_112(v116.takes)))
		end
		if #v117 <= 0 then
			continue
		end
		local v118 = {
			["variants"] = v117,
			["volume"] = v116.volume,
			["pitch"] = v116.pitch,
			["delay"] = v116.delay or 0,
			["pitchVariance"] = v116.pitchVariance
		}
		table.insert(v115, v118)
	end
	return v115
end
local function v_u_123(p120, p121) -- name: unmet
	if p121.alias ~= nil and p120[p121.alias] == nil then
		return "aliases", p121.alias
	end
	for _, v122 in p121.layers or {} do
		if v122.alias == nil or p120[v122.alias] ~= nil then
			continue
		end
		return "layers", v122.alias
	end
	return nil, nil
end
local function v_u_139(p124, p125, p126) -- name: mergeRow
	-- upvalues: (copy) v_u_19, (copy) v_u_112, (copy) v_u_5, (copy) v_u_119
	local v127 = {}
	local v128
	if p126.alias then
		local v129 = p124[p126.alias]
		v128 = table.clone(v129)
		v128.pitch = p126.pitch or v129.pitch
		v128.volume = p126.volume or v129.volume
		local v130
		if p126.range == nil then
			v130 = v128.range
		else
			v130 = p126.range
		end
		v128.range = v130
		local v131
		if p126.group == nil then
			v131 = v128.group
		else
			v131 = p126.group
		end
		v128.group = v131
		local v132
		if p126.voices == nil then
			v132 = v128.voices
		else
			v132 = p126.voices
		end
		v128.voices = v132
		local v133
		if p126.cooldown == nil then
			v133 = v128.cooldown
		else
			v133 = p126.cooldown
		end
		v128.cooldown = v133
		local v134
		if p126.priority == nil then
			v134 = v128.priority
		else
			v134 = p126.priority
		end
		v128.priority = v134
		local v135
		if p126.looped == nil then
			v135 = v128.looped
		else
			v135 = p126.looped
		end
		v128.looped = v135
		local v136
		if p126.pitchVariance == nil then
			v136 = v128.pitchVariance
		else
			v136 = p126.pitchVariance
		end
		v128.pitchVariance = v136
		if v129.layers then
			v127 = table.clone(v129.layers)
		else
			v127 = {}
		end
	else
		local v137 = {
			["volume"] = p126.volume or 1,
			["pitch"] = p126.pitch,
			["pitchVariance"] = p126.pitchVariance,
			["range"] = p126.range,
			["looped"] = p126.looped,
			["group"] = p126.group,
			["voices"] = p126.voices,
			["cooldown"] = p126.cooldown,
			["priority"] = p126.priority
		}
		v128 = {
			["variants"] = v_u_5((v_u_19(v_u_112(p126.takes), (v_u_112(p126.fallbacks))))),
			["volume"] = v137.volume,
			["pitch"] = v137.pitch,
			["pitchVariance"] = v137.pitchVariance,
			["range"] = v137.range,
			["looped"] = v137.looped,
			["group"] = v137.group,
			["voices"] = v137.voices,
			["cooldown"] = v137.cooldown,
			["othersGain"] = v137.othersGain,
			["priority"] = v137.priority,
			["combo"] = v137.combo,
			["layers"] = nil
		}
	end
	for _, v138 in v_u_119(p124, p126.layers) do
		table.insert(v127, v138)
	end
	if #v127 <= 0 then
		v127 = nil
	end
	v128.layers = v127
	p124[p125] = v128
end
local function v168(p140, p141, p142) -- name: mergePacks
	-- upvalues: (copy) v_u_123, (copy) v_u_139
	local v143 = p142 or {}
	local v144 = {}
	for v145, v146 in p141 do
		for v147, v148 in v146 do
			local v149 = p140[v147] == nil
			local v150 = ("Sounds pack %*: %* is already defined"):format(v145, v147)
			assert(v149, v150)
			local v151 = v143[v147] == nil
			local v152 = ("Sounds pack %*: %* is already defined by %*"):format(v145, v147, v143[v147])
			assert(v151, v152)
			v143[v147] = v145
			for _, v153 in v148.layers or {} do
				local v154 = v153.alias == nil ~= (v153.takes == nil)
				local v155 = ("Sounds pack %*: %* has a layer with %* takes and alias"):format(v145, v147, v153.alias and "both" or "neither")
				assert(v154, v155)
			end
			table.insert(v144, {
				["pack"] = v145,
				["name"] = v147,
				["row"] = v148
			})
		end
	end
	table.sort(v144, function(p156, p157)
		if p156.pack == p157.pack then
			return p156.name < p157.name
		else
			return p156.pack < p157.pack
		end
	end)
	while #v144 > 0 do
		local v158 = {}
		for _, v159 in v144 do
			if v_u_123(p140, v159.row) == nil then
				v_u_139(p140, v159.name, v159.row)
			else
				table.insert(v158, v159)
			end
		end
		if #v158 == #v144 then
			local v160 = {}
			for _, v161 in v158 do
				v160[v161.name] = true
			end
			for _, v162 in v158 do
				local v163, v164 = v_u_123(p140, v162.row)
				if v160[v164] then
					continue
				end
				error((("Sounds pack %*: %* %* %*, which is not defined"):format(v162.pack, v162.name, v163, (tostring(v164)))))
			end
			local v165 = v158[1]
			local v166, v167 = v_u_123(p140, v165.row)
			error((("Sounds pack %*: %* %* %*, which never resolves (a loop)"):format(v165.pack, v165.name, v166, (tostring(v167)))))
		end
		v144 = v158
	end
end
local v_u_169 = {}
v168(v34, {
	["Lobby"] = require("./SoundPacks/Lobby"),
	["Map"] = require("./SoundPacks/Map"),
	["Loot"] = require("./SoundPacks/Loot"),
	["Combat"] = require("./SoundPacks/Combat"),
	["View"] = require("./SoundPacks/View"),
	["Match"] = require("./SoundPacks/Match"),
	["Hud"] = require("./SoundPacks/Hud"),
	["Look"] = require("./SoundPacks/Look"),
	["Arbiter"] = require("./SoundPacks/Arbiter"),
	["Relics"] = require("./SoundPacks/Relics"),
	["Roles"] = require("./SoundPacks/Roles"),
	["Revenge"] = require("./SoundPacks/Revenge"),
	["Execute"] = require("./SoundPacks/Execute"),
	["Falcon"] = require("./SoundPacks/Falcon"),
	["Chests"] = require("./SoundPacks/Chests"),
	["LobbyCards"] = require("./SoundPacks/LobbyCards"),
	["Gym"] = require("./SoundPacks/Gym"),
	["Snow"] = require("./SoundPacks/Snow"),
	["Snowball"] = require("./SoundPacks/Snowball"),
	["Snowman"] = require("./SoundPacks/Snowman"),
	["Present"] = require("./SoundPacks/Present")
}, v_u_169)
local v_u_170 = {}
local v_u_171 = {
	["Lobby"] = "lobby",
	["LobbyCards"] = "lobby"
}
for v172 in v34 do
	if not string.match(v172, "^IntakeVoice%d%d$") then
		continue
	end
	v_u_170[v172] = true
end
local v173 = {
	["impactOf"] = nil,
	["swing"] = nil,
	["body"] = nil,
	["blow"] = nil,
	["clash"] = nil,
	["glance"] = nil,
	["shot"] = nil,
	["arrow"] = nil,
	["dart"] = nil,
	["snowball"] = nil,
	["equip"] = nil,
	["useBegin"] = nil,
	["channel"] = nil,
	["channelOf"] = nil,
	["useTailS"] = 0.25,
	["useDone"] = nil,
	["chest"] = nil,
	["reveal"] = nil,
	["impactOf"] = table.freeze({
		["Grass"] = "dirt",
		["LeafyGrass"] = "dirt",
		["Ground"] = "dirt",
		["Mud"] = "dirt",
		["Sand"] = "dirt",
		["Snow"] = "dirt",
		["Wood"] = "wood",
		["WoodPlanks"] = "wood",
		["Fabric"] = "wood",
		["Metal"] = "metal",
		["DiamondPlate"] = "metal",
		["CorrodedMetal"] = "metal",
		["Foil"] = "metal",
		["Water"] = "water"
	}),
	["swing"] = {
		["sword"] = {
			["name"] = "SwordSwing",
			["pitch"] = 1.15
		},
		["spear"] = {
			["name"] = "SpearThrust"
		},
		["dagger"] = {
			["name"] = "Whoosh",
			["pitch"] = 1.35,
			["volume"] = 0.7
		},
		["hands"] = {
			["name"] = "Whoosh",
			["pitch"] = 1.2,
			["volume"] = 0.6
		}
	},
	["body"] = {
		["sword"] = {
			["name"] = "HitFlesh"
		},
		["spear"] = {
			["name"] = "SpearHit"
		},
		["dagger"] = {
			["name"] = "DaggerHit"
		},
		["hands"] = {
			["name"] = "HitFlesh",
			["pitch"] = 1.1,
			["volume"] = 0.6
		}
	},
	["blow"] = {
		["spear"] = {
			["name"] = "MeleeStabImpact"
		},
		["sword"] = {
			["name"] = "MeleeSlashImpact"
		},
		["dagger"] = {
			["name"] = "MeleeStabImpact",
			["pitch"] = 1.25,
			["volume"] = 0.7
		}
	},
	["clash"] = {
		["blade"] = {
			["wood"] = {
				["name"] = "ArrowHitWood",
				["pitch"] = 0.8,
				["volume"] = 0.5
			},
			["stone"] = {
				["name"] = "ArrowHitStone",
				["volume"] = 0.5
			},
			["metal"] = {
				["name"] = "ArrowHitMetal",
				["pitch"] = 0.9,
				["volume"] = 0.7
			},
			["dirt"] = {
				["name"] = "ArrowHitDirt",
				["pitch"] = 0.9,
				["volume"] = 0.6
			},
			["leaves"] = {
				["name"] = "BushReveal",
				["pitch"] = 0.8,
				["volume"] = 1.4
			}
		},
		["dagger"] = {
			["wood"] = {
				["name"] = "ArrowHitWood",
				["pitch"] = 0.95,
				["volume"] = 0.35
			},
			["stone"] = {
				["name"] = "ArrowHitStone",
				["pitch"] = 1.2,
				["volume"] = 0.35
			},
			["metal"] = {
				["name"] = "ArrowHitMetal",
				["pitch"] = 1.1,
				["volume"] = 0.5
			},
			["dirt"] = {
				["name"] = "ArrowHitDirt",
				["pitch"] = 1.1,
				["volume"] = 0.45
			},
			["leaves"] = {
				["name"] = "BushReveal",
				["volume"] = 1.2
			}
		},
		["hands"] = {
			["stone"] = {
				["name"] = "ArrowHitDirt",
				["pitch"] = 1.15,
				["volume"] = 0.5
			},
			["leaves"] = {
				["name"] = "BushReveal",
				["volume"] = 1
			}
		}
	},
	["glance"] = {
		["name"] = "Glance"
	},
	["shot"] = {
		["bow"] = {
			["name"] = "BowRelease"
		},
		["blowgun"] = {
			["name"] = "BlowgunPuff"
		},
		["spear"] = {
			["name"] = "SpearThrow"
		},
		["throw"] = {
			["name"] = "SnowballThrow"
		}
	},
	["arrow"] = {
		["flesh"] = {
			["name"] = "ArrowHitBody"
		},
		["wood"] = {
			["name"] = "ArrowHitWood"
		},
		["stone"] = {
			["name"] = "ArrowHitStone"
		},
		["metal"] = {
			["name"] = "ArrowHitMetal"
		},
		["dirt"] = {
			["name"] = "ArrowHitDirt"
		},
		["water"] = {
			["name"] = "WaterEnter",
			["volume"] = 0.4
		},
		["default"] = {
			["name"] = "ArrowHitWood"
		}
	},
	["dart"] = {
		["flesh"] = {
			["name"] = "DartHit"
		},
		["default"] = {
			["name"] = "ArrowHitWood",
			["pitch"] = 1.4,
			["volume"] = 0.5
		}
	},
	["snowball"] = {
		["name"] = "SnowballHit"
	},
	["equip"] = {
		["sword"] = {
			["name"] = "EquipTool"
		},
		["spear"] = {
			["name"] = "EquipTool"
		},
		["bow"] = {
			["name"] = "EquipBow"
		},
		["blowgun"] = {
			["name"] = "EquipTool",
			["pitch"] = 1.15,
			["volume"] = 0.8
		},
		["dagger"] = {
			["name"] = "EquipTool",
			["pitch"] = 1.25
		},
		["throw"] = {
			["name"] = "EquipSoft",
			["pitch"] = 1.2,
			["volume"] = 0.7
		},
		["food"] = {
			["name"] = "EquipSoft",
			["volume"] = 0.7
		},
		["tool"] = {
			["name"] = "EquipSoft",
			["pitch"] = 0.9
		},
		["armour"] = {
			["name"] = "ArmourEquip"
		}
	},
	["useBegin"] = {
		["name"] = "EquipSoft",
		["pitch"] = 1.2,
		["volume"] = 0.6
	},
	["channel"] = {
		["food"] = {
			["name"] = "Eat",
			["at"] = 0.4,
			["every"] = 0.6
		},
		["drink"] = {
			["name"] = "Drink",
			["at"] = 0.25
		},
		["inject"] = {
			["name"] = "Inject",
			["at"] = 0.1
		}
	},
	["channelOf"] = {
		["vital_serum"] = "drink",
		["ironbark_tonic"] = "drink",
		["construct_stim"] = "inject"
	},
	["useDone"] = {
		["name"] = "HealDone"
	},
	["chest"] = {
		["standard"] = {
			["open"] = "ChestOpen",
			["close"] = "ChestClose",
			["glow"] = nil,
			["glow"] = {
				["name"] = "ChestGlow",
				["pitch"] = 1
			}
		},
		["landmark"] = {
			["open"] = "ChestOpen",
			["close"] = "ChestClose",
			["glow"] = nil,
			["glow"] = {
				["name"] = "ChestGlow",
				["pitch"] = 1
			}
		},
		["cornucopia"] = {
			["open"] = "LargeChestOpen",
			["close"] = "LargeChestClose",
			["glow"] = nil,
			["glow"] = {
				["name"] = "ChestGlow",
				["pitch"] = 1.122
			}
		},
		["cache"] = {
			["open"] = "LargeChestOpen",
			["close"] = "LargeChestClose",
			["glow"] = nil,
			["glow"] = {
				["name"] = "ChestGlow",
				["pitch"] = 1.122
			}
		},
		["vault"] = {
			["open"] = "LargeChestOpen",
			["close"] = "LargeChestClose",
			["glow"] = nil,
			["glow"] = {
				["name"] = "ChestGlow",
				["pitch"] = 1.26
			}
		},
		["supply"] = {
			["open"] = "LargeChestOpen",
			["close"] = "LargeChestClose",
			["glow"] = nil,
			["glow"] = {
				["name"] = "ChestGlow",
				["pitch"] = 1.26
			}
		}
	},
	["reveal"] = {
		["COMMON"] = {
			["name"] = "RevealCommon"
		},
		["UNCOMMON"] = {
			["name"] = "RevealUncommon"
		},
		["RARE"] = {
			["name"] = "RevealRare"
		},
		["EPIC"] = {
			["name"] = "RevealEpic"
		},
		["LEGENDARY"] = {
			["name"] = "RevealLegendary"
		},
		["SECRET"] = {
			["name"] = "RevealSecret"
		}
	}
}
local v174 = table.freeze
local v179 = {
	["entries"] = table.freeze(v34),
	["mergePacks"] = v168,
	["packOf"] = table.freeze(v_u_169),
	["preloadPlaces"] = table.freeze(v_u_171),
	["preloadsIn"] = function(p175, p176) -- name: preloadsIn
		-- upvalues: (copy) v_u_170, (copy) v_u_169, (copy) v_u_171
		if v_u_170[p175] then
			return false
		end
		local v177 = v_u_169[p175]
		local v178
		if v177 then
			v178 = v_u_171[v177]
		else
			v178 = nil
		end
		return (p176 == nil or v178 == nil) and true or v178 == p176
	end,
	["surfaces"] = table.freeze({
		["Grass"] = "Grass",
		["LeafyGrass"] = "Grass",
		["Fabric"] = "Grass",
		["Ground"] = "Dirt",
		["Mud"] = "Dirt",
		["Sand"] = "Sand",
		["Salt"] = "Sand",
		["Snow"] = "Snow",
		["Glacier"] = "Snow",
		["Ice"] = "Ice",
		["Sandstone"] = "Stone",
		["Rock"] = "Stone",
		["Slate"] = "Stone",
		["Basalt"] = "Stone",
		["Limestone"] = "Stone",
		["Granite"] = "Stone",
		["Cobblestone"] = "Stone",
		["Pavement"] = "Stone",
		["Asphalt"] = "Stone",
		["Pebble"] = "Stone",
		["Marble"] = "Stone",
		["Wood"] = "Wood",
		["WoodPlanks"] = "Wood",
		["Metal"] = "Metal",
		["DiamondPlate"] = "Metal",
		["CorrodedMetal"] = "Metal",
		["Foil"] = "Metal",
		["Concrete"] = "Concrete",
		["Brick"] = "Concrete",
		["SmoothPlastic"] = "Concrete",
		["Plastic"] = "Concrete",
		["Water"] = "Water"
	}),
	["map"] = table.freeze(v173)
}
local v180 = table.freeze
local v181 = {
	["groups"] = nil,
	["groupSettings"] = nil,
	["groupSwitches"] = nil,
	["maxVoices3d"] = 32,
	["maxVoices3dMid"] = 28,
	["maxVoices3dPhone"] = 20,
	["maxVoices3dPotato"] = 12,
	["cullGain"] = 0.004,
	["fadeOut"] = 0.025,
	["cutS"] = 0.05,
	["startsPerFrame"] = 8,
	["compressor"] = nil,
	["combo"] = nil,
	["preloadHoldMaxS"] = 60,
	["duck"] = nil,
	["groups"] = table.freeze({
		["Master"] = 1,
		["SFX"] = 1,
		["Ambience"] = 1,
		["Speakers"] = 1,
		["UI"] = 1,
		["Music"] = 1
	}),
	["groupSettings"] = table.freeze({
		["Master"] = "master",
		["SFX"] = "effects",
		["Ambience"] = "ambient",
		["UI"] = "interface",
		["Music"] = "music"
	}),
	["groupSwitches"] = table.freeze({
		["Music"] = "musicOn"
	}),
	["compressor"] = table.freeze({
		["threshold"] = -14,
		["ratio"] = 3,
		["attack"] = 0.006,
		["release"] = 0.18,
		["makeup"] = 0
	}),
	["combo"] = table.freeze({
		["window"] = 1.2,
		["step"] = 0.03,
		["maxSteps"] = 4
	}),
	["duck"] = table.freeze({
		["announce"] = table.freeze({
			["groups"] = nil,
			["attackS"] = 0.3,
			["releaseS"] = 1,
			["groups"] = table.freeze({
				["Ambience"] = 0.5,
				["Music"] = 0.6
			})
		}),
		["counter"] = table.freeze({
			["groups"] = nil,
			["attackS"] = 0.2,
			["releaseS"] = 0.6,
			["groups"] = table.freeze({
				["Ambience"] = 0.35,
				["Music"] = 0.35
			})
		}),
		["opening"] = table.freeze({
			["groups"] = nil,
			["attackS"] = 0.25,
			["releaseS"] = 0.8,
			["groups"] = table.freeze({
				["Ambience"] = 0.45,
				["Music"] = 0.5,
				["SFX"] = 0.6
			})
		})
	})
}
v179.settings = v180(v181)
return v174(v179)