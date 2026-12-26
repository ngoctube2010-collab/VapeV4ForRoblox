local v1 = {
	["domain"] = "Gym",
	["Reason"] = nil,
	["remotes"] = nil,
	["Reason"] = {
		["Taken"] = "Taken",
		["Seated"] = "Seated",
		["Busy"] = "Busy",
		["NoOffer"] = "NoOffer",
		["Top"] = "Top"
	}
}
local v2 = {
	["GymTake"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(station: number) -> (ok, reason?) ; a station\'s prompt (LIFT): the body lies down on it ; an integer 1..#stations, the body alive and within Config/Gym.station.reach of its seat, the station free, the player on no other, not matched or teleporting ; reasons: BadRequest, NotReady (no body), TooFar, Taken, Seated, Busy [GymService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["GymLeave"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; (v5.4) a jump while lifting (space, the touch jump, the pad\'s A: the client holds the engine\'s jump while it lies there): the body leaves its station and stands beside the bench ; reasons: NotFound (on no station) [GymService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["GymPump"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(offer: number) -> (ok, reason?) ; (v5.4) the PUMP key: the press and the pay run Config/Gym.pump.mult x for pump.activeS ; the id of the offer open now (GymOffer), the body seated and paid on its station, the offer not yet taken, the tap no later than its close + pump.graceS on the server\'s clock ; reasons: BadRequest, NotFound (on no station), NoOffer [GymService]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["GymUpgrade"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() -> (ok, reason?) ; (v5.5) the green UPGRADE key: THE BAR\'s next level, taken by the player\'s press (a completed step no longer levels it) ; the body seated on its station, not matched or teleporting, the bar settled and READY (Logic/GymBell.ready) ; the level written to the cards record, GymBell sent with `up`, the station\'s `Bell` set ; reasons: NotFound (on no station), Busy (matched, teleporting, or the record not writable now), NotReady, Top [GymService]",
		["rate"] = {
			["n"] = 2,
			["perS"] = 1
		},
		["places"] = { "lobby" }
	},
	["GymIdle"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(seconds: number) ; (2026-12-20, GYM ANALYTICS; docs/CARDS-PLAN.md G1) the client\'s Player.Idled (it fires on clients only), sent while its body lies on a station: the seconds it has been idle ; kept on the lifter only while seated, a finite number 0..Config/Analytics.gymSit.maxIdleS (else dropped, never answered) ; read only by GymSit\'s end word (a leave after a fresh report of gymSit.idleS or more is `idle`, Roblox\'s 20-minute disconnect, not a quit) ; changes nothing in the gym [GymService]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 30
		},
		["places"] = { "lobby" }
	},
	["GymOwed"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ f: number, r: number, p: number, n: number, t: number }) ; (v5.5) the lifter\'s next-card bar: the share `f` (0..1) of the next card (or the next ten coins) owed at server time `t`; (v5.8) `r` the share a second it grows at now (PUMP and THE BAR in it; 0 while paused or while a whole grant is held back: the bar\'s own pace, the slope two words give), `p` the running pump\'s end in server time (0: none; after it the share grows at r / Config/Gym.pump.mult), `n` the bar\'s cycles on this server (grants taken off what is owed: a card, ten coins, or one nothing could be dealt for) ; to the lifter alone: at once on the seat, a pump, an upgrade, a pause and a resume, at a tick whose `n`, `r` or `p` changed, else every Config/Gym.pay.wordS (1 s) while seated and paid ; never the day\'s boost\'s state (no timer, seconds left or multiplier) [GymService]",
		["places"] = { "lobby" }
	},
	["GymOffer"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ id: number, at: number, til: number }) ; (v5.4) a PUMP offer opened for this lifter (server times: the key shows from `at` to `til`) ; only to the lifter while seated and paid, (v5.5) Config/Gym.pump.everyS after the last offer ended (its tap, or its close) [GymService]",
		["places"] = { "lobby" }
	},
	["GymBell"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ level: number, top: boolean, kind: \'kills\' | \'wins\' | nil, have: number, need: number, ready: boolean, up: boolean }) ; (v5.4) this player\'s bar: its level and the next level\'s progress (Logic/GymBell); (v5.5) `ready` when the next level waits for the UPGRADE press, `up` when the press just levelled it ; sent once the records are read, whenever the profile changes and after an upgrade [GymService]",
		["places"] = { "lobby" }
	},
	["GymPaid"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "({ k: \'cards\', r: role, n: count } | { k: \'coins\', n: amount }) ; what a station just paid this player (already in their record: RoleState follows), for the card pop and the sparks over the station ; only to the earner, never a rate or a time [GymService]",
		["places"] = { "lobby" }
	}
}
v1.remotes = v2
return v1