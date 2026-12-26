local v1 = require("../AssetIds")
local v2 = require("../Lobby")
require("../../Types/Sounds")
local v3 = {
	["IntakeHum"] = {
		["alias"] = "WallHum",
		["pitch"] = 0.6,
		["volume"] = 0.8,
		["range"] = 70
	},
	["IntakeBed"] = {
		["alias"] = "BroadcastBed",
		["volume"] = 0.22
	},
	["IntakeChime"] = {
		["alias"] = "SpeakerChime",
		["range"] = 260
	},
	["TubeHum"] = {
		["alias"] = "WallHum",
		["pitch"] = 1.05,
		["volume"] = 0.55,
		["range"] = 26
	},
	["TubeCharge"] = {
		["alias"] = "RevealSwell",
		["pitch"] = 0.85,
		["volume"] = 0.7,
		["range"] = 70,
		["group"] = "SFX"
	},
	["SelectedStinger"] = {
		["alias"] = "SpeakerStingerCountdown",
		["volume"] = 1
	},
	["QueueJoined"] = {
		["alias"] = "Notice",
		["pitch"] = 1.08
	},
	["QueueCancelled"] = {
		["alias"] = "UiClose"
	},
	["LobbyBirds"] = {
		["alias"] = "AmbMeadowBirds"
	},
	["LobbyWind"] = {
		["alias"] = "AmbWind"
	},
	["DeerThud"] = {
		["alias"] = "LandHard",
		["pitch"] = 0.7,
		["volume"] = 1.1,
		["range"] = 170
	},
	["PartyInvite"] = {
		["alias"] = "Notice",
		["pitch"] = 1.2
	},
	["PartyFormed"] = {
		["alias"] = "RevealUncommon",
		["volume"] = 0.8
	},
	["PartyLeft"] = {
		["alias"] = "UiClose",
		["pitch"] = 0.85
	},
	["PartyDeclined"] = {
		["alias"] = "UiDenied",
		["pitch"] = 0.95
	}
}
for v4, v5 in v1.voice do
	local v6 = v2.voice.lines[v4]
	local v7
	if v6 then
		v7 = v6.finish
	else
		v7 = nil
	end
	local v8 = string.format("IntakeVoice%02d", v4)
	local v9 = {
		["takes"] = nil,
		["volume"] = 1,
		["range"] = 260,
		["group"] = "Speakers",
		["priority"] = true
	}
	local v10 = {}
	local v11 = {
		["id"] = v5.id,
		["finish"] = v7
	}
	local v12
	if v7 then
		v12 = v2.voice.cutFadeS
	else
		v12 = nil
	end
	v11.fade = v12
	__set_list(v10, 1, {v11})
	v9.takes = v10
	v3[v8] = v9
end
return v3