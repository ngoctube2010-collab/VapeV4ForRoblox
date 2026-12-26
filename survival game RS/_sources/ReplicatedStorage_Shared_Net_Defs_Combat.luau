local v1 = {
	["domain"] = "Combat",
	["remotes"] = nil
}
local v2 = {
	["CombatSwing"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "Types/Combat.Swing at the impact moment (also on a miss)",
		["rate"] = {
			["n"] = 12,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["CombatShoot"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "Types/Combat.Shoot: bow release, blowgun puff, spear throw",
		["rate"] = {
			["n"] = 12,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["CombatShotHit"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "Types/Combat.ShotHit: the shooter\'s flight met something",
		["rate"] = {
			["n"] = 20,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["CombatAct"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(act: \'\'|\'draw\'|\'raise\'|\'aim\', t: number) ; begin/end a held pose; the server stamps Act/ActAt on the character",
		["rate"] = {
			["n"] = 16,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["CombatAim"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(pitch: number) ; degrees, sent at most 5 Hz after a >= 3 degree change (AimPitch attribute)",
		["rate"] = {
			["n"] = 8,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["UseBegin"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(slot: number, t: number) ; start eating the food in that slot",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["UseCancel"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "() ; stop eating",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["MoveSprint"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(on: boolean) ; the player wants to sprint (Shift held, the pad or touch toggle) ; dropped unless a boolean and the body exists ; the server applies it and stamps `Sprinting` [COMBAT MovementService, in the lobby too since 2026-11-20 LOBBY-PARITY]",
		["rate"] = {
			["n"] = 10,
			["perS"] = 1
		},
		["places"] = { "arena", "lobby" }
	},
	["MoveSlide"] = {
		["kind"] = "Event",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(t: number) ; v3: the server time the client began a slide (DESIGN \194\1672; PLAN-v3 D14) ; dropped unless finite and within [now - slack, now + 0.05], slack = clamp(player:GetNetworkPing() + 0.1, 0.25, 0.6), the body may sprint and is sprinting, is grounded (or left the ground within airGrace 0.2 s), its root\'s horizontal speed is at least 0.7 x its sprint speed, no act, not Climb, Perch, Rooted, Frozen or Hidden, and >= 1.05 s after its last accepted slide ; stamps the body\'s `Slide` ; MovementService writes no WalkSpeed for that body until the window ends (the owning client writes it) ; a dropped request changes nothing and the client still runs its whole cycle [COMBAT MovementService] ; (2026-11-20) (t, \"walk\") claims the smaller walk slide: the same checks but the sprint and the least speed ; stamps `SlideKind` before `Slide` [PLAY]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "arena", "lobby" }
	},
	["GadgetUse"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(slot: number, point: Vector3) -> (ok, reason?) ; set down the tool in that hotbar slot (bear trap, hide bush) at a ground point ; slot an integer 1..6, point finite within 1e5 ; reasons in check order: Dead, Frozen, Phase, NotHeld, Equip, TooFast, TooFar, TooLow, TooHigh, NoGround, Steep, Water, Crowded, Blocked [COMBAT GadgetService]",
		["rate"] = {
			["n"] = 3,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["TruceSet"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(on: boolean) -> (ok, reason?) ; (2026-11-20, TRUCE) hands up (true) or down (false) ; BadRequest unless a boolean, NotReady without a contestant body ; a raise is taken from a living, unfrozen contestant in live, countdown or deathmatch (Dead, Frozen, Phase; Logic/Truce.canRaise), puts away what is held (the hotbar selects nothing) and holds the sprint back ; a lowering is always taken and brings the slot back ; the body\'s `HandsUp` is the server\'s word (Combat/Truce) [COMBAT TruceService]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["TauntSet"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(on: boolean) -> (ok, reason?) ; (2026-12-19, TAUNT) the kill taunt\'s dance (true) or its end (false) ; BadRequest unless a boolean, NotReady without a contestant body ; a start is taken from a living, unfrozen contestant in live, countdown or deathmatch whose own kill came at most Config/Taunt.windowS + graceS ago and was not danced yet, standing (not prone, on a zip, climbing, hands up, sliding or looting) (Dead, Frozen, Phase, NoKill, Busy; Logic/Taunt.canStart) ; an end is always taken ; the body\'s `Taunt` (server time, 0 none) is the server\'s word [TauntService]",
		["rate"] = {
			["n"] = 6,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["MoveProne"] = {
		["kind"] = "Function",
		["direction"] = "ClientToServer",
		["rate"] = nil,
		["places"] = nil,
		["doc"] = "(on: boolean, t: number) -> (ok, reason?) ; (2026-11-30, V4 classes) go prone (true) or stand up (false) ; checks in order: a HUNTER of level 3+ (Logic/Roles.perks(Role, RoleLevel).prone) NotAllowed ; alive, not frozen, a play phase (live, countdown, the Pit after its freeze) Dead, Frozen, Phase ; not climbing or perched, sliding, hidden, hands up, in the air, in water deeper than 1.5 studs or wearing the Mask Busy ; 0.8 s since the last accepted toggle TooFast ; `t` within the player\'s latency, as MoveSlide checks Late ; stamps the body\'s `Prone` (server time, 0 standing) and tag `SgProne` [COMBAT Combat/Prone]",
		["rate"] = {
			["n"] = 4,
			["perS"] = 1
		},
		["places"] = { "arena" }
	},
	["CombatConfirm"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Combat.HitConfirm to the attacker",
		["places"] = { "arena" }
	},
	["CombatDamaged"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Combat.Damaged to the victim",
		["places"] = { "arena" }
	},
	["CombatShotFx"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Combat.ShotFx to others near the path (cosmetic copy)",
		["places"] = { "arena" }
	},
	["CombatUseFx"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Combat.UseFx to others within 300 studs (third-person one-shots) ; v2 keys: flinch / flinchH (u = the victim, with d; at most one per body per 0.15 s), place (i = the item), plunge, flourish ; daggers reuse swingA / swingB [COMBAT]",
		["places"] = { "arena" }
	},
	["CombatHealFx"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "Types/Combat.HealFx { u, t, a } ; (v5.9) a body (a player\'s or a bot\'s) healed a HP from a source that flashes (Config/Look/HealFx.sources: a food, a KILL HEAL, the War Blade\'s drain; at most once per gapS per body): everyone within Config/Look/HealFx.range draws its green flash and motes (HealFxController) [HEALFX Combat/HealFx]",
		["places"] = { "arena" }
	},
	["CombatFirework"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "{ p: Vector3, t: number, u: number } ; (2026-11-20) a contestant body died at p (server time t; u its ref): everyone draws its firework (Arena/Effects/Firework, Config/Look/Firework) [PLAY HealthService]",
		["places"] = { "arena" }
	},
	["CombatImpact"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(kind: string, point: Vector3, normal: Vector3?, material: string?, item: string?, victim: number?) ; impact effects and world sticks for everyone near ; (v5.9b, SOUND) a hit on a body (kind melee, or material flesh) names its victim\'s ref: only that player\'s client sounds it (everyone else near hears it once, through CombatHitNear) [COMBAT Combat/Melee, Combat/Shots]",
		["places"] = { "arena" }
	},
	["CombatHitNear"] = {
		["kind"] = "UnreliableEvent",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(hits: buffer) ; (v5.9b, SOUND) the landed weapon hits of a server frame near this player that it took no part in (a blow in hand, an arrow, a dart, a thrown spear; a player\'s or a bot\'s, on anyone), Logic/SoundNear.pack: 13 bytes a hit (x, y, z as f32; the kind, the weapon class, a headshot), the nearest Config/SoundNear.perMessage within Config/SoundNear.range of its focus and within its cap ; never to the attacker\'s or the victim\'s player, never to another pod\'s [COMBAT Combat/SoundNear; Effects/SoundNear plays it]",
		["places"] = { "arena" }
	},
	["UseDone"] = {
		["kind"] = "Event",
		["direction"] = "ServerToClient",
		["places"] = nil,
		["doc"] = "(ok: boolean, item: string?, healed: number?) ; the eat finished (or was refused/cancelled)",
		["places"] = { "arena" }
	}
}
v1.remotes = v2
return v1