local v1 = {
	["domain"] = "Unbox",
	["remotes"] = nil
}
local v2 = {
	["UnboxNews"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(news: Logic/Unbox.News { name, role }) to every player of the server: an account\'s opening unlocked a LIMITED class (its first card), here or on any server of the experience (MessagingService); at most one each Config/Cards.unbox.gapS; the client writes the line into TextChatService\'s RBXGeneral [WINTER round 3, cards: UnboxService]",
		["places"] = { "lobby", "arena" }
	}
}
v1.remotes = v2
return v1