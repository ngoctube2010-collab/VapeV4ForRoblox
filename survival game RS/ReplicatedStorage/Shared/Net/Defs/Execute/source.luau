local v1 = {
	["domain"] = "Execute",
	["remotes"] = nil
}
local v2 = {
	["CombatExecute"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(claim: Types/Combat.ExecuteClaim) ; an ASSASSIN\'s lunge at its start: a melee swing aimed at a marked enemy within Config/Execute.range ; checks in order (refusals note a reason and send CombatConfirm refused): the shape BadRequest ; the body alive Dead, not Frozen or on the Arbiter\'s run Frozen, not riding, hands down (lowered) Truce, standing (stood up) Prone, not in a bear trap\'s jaws Rooted ; a melee weapon or the fists in the slot named, its equip done Slot NotMelee Equip ; an EXECUTE perk NotAllowed ; the cooldown on the claimed times and their arrivals TooFast ; the target a living enemy body NotFound Dead Teammate, not frozen, on the Arbiter\'s run, undying or invulnerable Protected, its hands down Truce, neither prone nor hidden Hidden ; its health at or under the threshold Health ; root to root within range + slack Far, the rise High, the claimed aim\'s cone Aim ; the claim\'s ray budget Budget, the line from the eye and the dash\'s path (six lanes: the root\'s height and the knee\'s, the body\'s width) clear Blocked ; in front of the recorded facing Facing ; the target read again (Dead Protected Truce Hidden Health) ; then HealthService.execute (kind execute, struck melee, a CONSTRUCT HEART spent as at any death) and CombatConfirm [EXECUTE Combat/Execute]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["CombatExecuteFx"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(fx: Types/Combat.ExecuteFx) to everyone within Config/Execute.fxRange of an execute: the dark burst at `at`, the dash\'s smear `a` -> `b` within range ; `l` set when it came from the ASSASSIN\'s lunge (their client dashed already), else their client dashes to `b` [EXECUTE Combat/Execute]",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1