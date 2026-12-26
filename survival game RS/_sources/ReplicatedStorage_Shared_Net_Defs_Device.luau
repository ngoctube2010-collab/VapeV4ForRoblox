local v1 = {
	["domain"] = "Device",
	["remotes"] = nil
}
local v2 = {
	["DeviceReport"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(kind: \"computer\" | \"touch\" | \"console\") once a session: the client\'s reading (a keyboard and a mouse a computer, a ten-foot screen a console, else touch; Studio\'s DevTouch touch). Anything else is dropped; the session\'s first word stands (never stored: only the bracket record\'s mark is); a computer\'s account starts at tier 2 (Logic/BracketDevice) [BRACKETS]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 10
		},
		["places"] = { "lobby", "arena" }
	}
}
v1.remotes = v2
return v1