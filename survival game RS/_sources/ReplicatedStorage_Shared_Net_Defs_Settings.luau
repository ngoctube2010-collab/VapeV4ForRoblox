local v1 = {
	["domain"] = "Settings",
	["remotes"] = nil
}
local v2 = {
	["SettingsSet"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "payload {[key]: value}; ProfileService validates every key (Config/Profile) and saves",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby", "arena" }
	},
	["SettingsSnapshot"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "the saved settings table, once the profile loads",
		["places"] = { "lobby", "arena" }
	},
	["ProfileSnapshot"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Queue.ProfileView: the stats line",
		["places"] = { "lobby", "arena" }
	}
}
v1.remotes = v2
return v1