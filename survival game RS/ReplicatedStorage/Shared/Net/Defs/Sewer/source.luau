local v1 = {
	["domain"] = "Sewer",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Outside"] = "Outside"
	}
}
local v2 = {
	["SewerRespawn"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; the RESPAWN key: the body, alive and in the sewer (Logic/SewerMaze.inside on the server\'s own view of it), is put back on a spawn pad ; reasons: NotReady (no body), Outside [SewerService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["SewerCleared"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ r: \'given\', k: \'crate\' | \'coins\', tier: string?, n: number } | { r: \'known\' | \'full\' | \'owed\' | \'locked\' }) ; this player opened the crate at the sewer\'s exit: what it gave (THE IRON CRATE on a cards account, its coins on a coins account; already in the record, RoleState follows), or that it was given before, waits on a full wallet, is owed (tried again: a later \'given\' follows), or was refused while matched or teleporting (v5.4 finish: a teleport drops it; still tried while they stay) ; only to the clearer [SewerService]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1