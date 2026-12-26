local v1 = {
	["domain"] = "Falcon",
	["remotes"] = nil
}
local v2 = {
	["FalconFx"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(fx: Types/Combat.FalconFx) to every player within Config/Falcon.fxStuds of the HUNTER or its target, and to both: go (the next strike\'s target, place and server time, the HUNTER\'s root), hit (a strike landed there then), home (nothing is owed: back to the shoulder, or away when the HUNTER fell) [V4-FALCON]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1