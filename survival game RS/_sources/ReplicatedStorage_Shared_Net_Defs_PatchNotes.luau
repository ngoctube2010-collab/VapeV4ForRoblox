local v1 = {
	["domain"] = "PatchNotes",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Unknown"] = "Unknown"
	}
}
local v2 = {
	["PatchNotesGet"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?, Wire?) ; the player\'s state now (the client\'s start) ; NotReady while the records are not read [PatchNotesService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["PatchNotesSeen"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(id: string) -> (ok, reason?, Wire?) ; the panel showed that entry (by itself or from the UPDATES key): the newest\'s seen mark kept (once) ; BadRequest (not a string), Unknown (not the newest), NotReady (the records not read) [PatchNotesService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["PatchNotesState"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(Wire | false) ; the player\'s state whenever it changed (the records read and decided, the notes seen), only to that player [PatchNotesService]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1