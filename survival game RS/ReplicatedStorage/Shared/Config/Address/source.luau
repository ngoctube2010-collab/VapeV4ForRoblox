return {
	["lines"] = nil,
	["labels"] = nil,
	["chatMax"] = 200,
	["lines"] = {
		["launch"] = {
			["text"] = "THE TRIALS BEGIN",
			["sound"] = "SpeakerStingerCountdown",
			["stinger"] = 0.35,
			["holdS"] = 3
		},
		["count"] = {
			["text"] = "",
			["count"] = true,
			["tone"] = "calm",
			["sound"] = "SpeakerTick"
		},
		["begun"] = {
			["text"] = "THE TRIALS HAVE BEGUN",
			["sound"] = "Horn",
			["chime"] = false,
			["holdS"] = 2.5
		},
		["rain"] = {
			["text"] = "RAIN ORDERED. SIGHT REDUCED.",
			["holdS"] = 2.5
		},
		["snow"] = {
			["text"] = "SNOW ORDERED. SIGHT REDUCED.",
			["holdS"] = 2.5
		},
		["restock"] = {
			["text"] = "THE CORNUCOPIA HAS BEEN RESTOCKED",
			["holdS"] = 3
		},
		["supplyWarn"] = {
			["text"] = "SUPPLIES INBOUND. THE CENTRE.",
			["holdS"] = 3.5,
			["timely"] = true
		},
		["tracker"] = {
			["text"] = "TRACKER ONLINE. IT POINTS TO THE NEAREST CONTESTANT.",
			["holdS"] = 4.5,
			["timely"] = true
		},
		["switch"] = {
			["text"] = "A SWITCH HAS BEEN THROWN",
			["holdS"] = 3
		},
		["chosen"] = {
			["text"] = "THE ARBITER HAS CHOSEN",
			["sound"] = "SpeakerStingerWarning",
			["stinger"] = 0.35,
			["holdS"] = 3.5,
			["timely"] = true
		},
		["arbiter"] = {
			["text"] = "THE ARBITER IS WATCHING",
			["sound"] = "PitSiren",
			["stinger"] = 0.35,
			["holdS"] = 3.5,
			["timely"] = true
		},
		["spared"] = {
			["text"] = "DEATH REFUSED: {1}",
			["sound"] = "SpeakerStingerWarning",
			["stinger"] = 0.35,
			["holdS"] = 3,
			["timely"] = true
		},
		["vault"] = {
			["text"] = "THE VAULT IS OPEN",
			["holdS"] = 3
		},
		["sealWarn"] = {
			["text"] = "THE KING STIRS. THE NORTH.",
			["holdS"] = 3.5,
			["timely"] = true
		},
		["seal"] = {
			["text"] = "THE KING\'S DOOR IS OPEN",
			["holdS"] = 3
		},
		["fallen"] = {
			["text"] = "{1} REMAIN",
			["one"] = "1 REMAINS",
			["chime"] = false,
			["duck"] = false,
			["holdS"] = 2.5,
			["stale"] = true
		},
		["toll"] = {
			["text"] = "",
			["chime"] = false,
			["chat"] = false,
			["duck"] = false
		},
		["remain3"] = {
			["text"] = "3 REMAIN",
			["sub"] = "THE TRIALS NARROW",
			["sound"] = "RemainSting",
			["stinger"] = 0.3,
			["holdS"] = 2.5,
			["tone"] = "warn",
			["moment"] = true
		},
		["remain2"] = {
			["text"] = "2 REMAIN",
			["sub"] = "THE FINAL DUEL",
			["sound"] = "DuelSting",
			["stinger"] = 0.3,
			["holdS"] = 2.5,
			["tone"] = "alarm",
			["moment"] = true
		},
		["remainTeams3"] = {
			["text"] = "3 TEAMS REMAIN",
			["sub"] = "THE TRIALS NARROW",
			["sound"] = "RemainSting",
			["stinger"] = 0.3,
			["holdS"] = 2.5,
			["tone"] = "warn",
			["moment"] = true
		},
		["remainTeams2"] = {
			["text"] = "2 TEAMS REMAIN",
			["sub"] = "THE FINAL DUEL",
			["sound"] = "DuelSting",
			["stinger"] = 0.3,
			["holdS"] = 2.5,
			["tone"] = "alarm",
			["moment"] = true
		},
		["finalTrial"] = {
			["text"] = "THE FINAL TRIAL IN {1}",
			["sound"] = "SpeakerStingerCountdown",
			["stinger"] = 0.35,
			["holdS"] = 3,
			["timely"] = true
		},
		["finalCount"] = {
			["text"] = "",
			["count"] = true,
			["tone"] = "alarm",
			["sound"] = "SpeakerTick"
		},
		["pit"] = {
			["text"] = "ENTER THE PIT",
			["sound"] = "SpeakerStingerWarning",
			["stinger"] = 0.35,
			["holdS"] = 2.5
		},
		["pitCount"] = {
			["text"] = "",
			["count"] = true,
			["tone"] = "warn",
			["sound"] = "SpeakerTick"
		},
		["fight"] = {
			["text"] = "BEGIN",
			["chime"] = false,
			["chat"] = false,
			["holdS"] = 1.5,
			["sound"] = "PitHorn"
		},
		["impatient"] = {
			["text"] = "THE CONSTRUCT GROWS IMPATIENT",
			["sound"] = "PitSiren",
			["stinger"] = 0.35,
			["holdS"] = 3
		},
		["victor"] = {
			["text"] = "VICTOR: {1}",
			["sound"] = "VictoryStinger",
			["stinger"] = 0.3,
			["holdS"] = 4.5,
			["urgent"] = true,
			["framed"] = true
		},
		["victors"] = {
			["text"] = "VICTORS: {1} AND {2}",
			["sound"] = "VictoryStinger",
			["stinger"] = 0.3,
			["holdS"] = 4.5,
			["urgent"] = true,
			["framed"] = true
		},
		["praise"] = {
			["text"] = "THE CONSTRUCT IS PLEASED",
			["holdS"] = 3,
			["chime"] = false
		},
		["concluded"] = {
			["text"] = "THE TRIALS ARE CONCLUDED",
			["holdS"] = 3
		},
		["void"] = {
			["text"] = "THE TRIALS ARE VOID",
			["holdS"] = 6,
			["urgent"] = true
		},
		["late"] = {
			["text"] = "THE TRIALS HAVE BEGUN WITHOUT YOU",
			["holdS"] = 6
		},
		["underWay"] = {
			["text"] = "THE TRIALS ARE UNDER WAY",
			["holdS"] = 3
		},
		["refused"] = {
			["text"] = "YOU ARE NOT EXPECTED HERE",
			["holdS"] = 6
		}
	},
	["labels"] = {
		["awaiting"] = "",
		["lateDark"] = "ENTERING THE TRIALS",
		["held"] = "HOLD STILL",
		["fell"] = "YOU FELL",
		["trophy"] = "\240\159\143\134 {1}",
		["killedBy"] = "KILLED BY",
		["world"] = "THE TRIALS TOOK YOU",
		["pit"] = "THE PIT TOOK YOU",
		["fall"] = "YOU FELL TOO FAR",
		["health"] = "{1} HP",
		["kills"] = "KILLS {1}",
		["resultKills"] = "{1} KILLS",
		["resultKill"] = "1 KILL",
		["killerClass"] = "{1} LV {2}",
		["watchedClass"] = "{1} \194\183 {2}",
		["withCoins"] = "{1} \194\183 {2}",
		["watching"] = "WATCHING",
		["gallery"] = "THE GALLERY",
		["nobody"] = "NOBODY LEFT TO WATCH",
		["leave"] = "LEAVE",
		["watch"] = "WATCH",
		["previous"] = "<",
		["nextOne"] = ">",
		["partnerFights"] = "YOUR PARTNER FIGHTS ON",
		["teamFinished"] = "YOUR TEAM FINISHED {1} OF {2}",
		["victor"] = "VICTOR",
		["victors"] = "VICTORS",
		["victorStats"] = "{1} KILLS \194\183 {2} DAMAGE \194\183 {3}",
		["victorStatsOne"] = "1 KILL \194\183 {2} DAMAGE \194\183 {3}",
		["placeKills"] = "YOU FINISHED {1} OF {2} \194\183 {3} KILLS",
		["placeKillsOne"] = "YOU FINISHED {1} OF {2} \194\183 1 KILL",
		["placeOnly"] = "YOU FINISHED {1} OF {2}",
		["statKills"] = "{1} KILLS",
		["statKill"] = "1 KILL",
		["statDamage"] = "{1} DAMAGE",
		["statTime"] = "SURVIVED {1}",
		["returning"] = "RETURNING TO THE INTAKE",
		["staying"] = "STAYING FOR THE NEXT TRIAL",
		["playAgain"] = "PLAY AGAIN",
		["playAgainSolo"] = "PLAY AGAIN SOLO",
		["waitingFor"] = "WAITING FOR {1} \194\183 {2}",
		["goAgainWith"] = "GO AGAIN WITH {1}",
		["mateAsks"] = "{1} WANTS TO GO AGAIN",
		["cancel"] = "CANCEL",
		["entering"] = "ENTERING THE TRIALS",
		["joining"] = "JOINING THE QUEUE",
		["lobby"] = "LOBBY",
		["leaveParty"] = "LEAVE PARTY",
		["partyWaits"] = "WAITING FOR {1}",
		["partyAgain"] = "PLAYING AGAIN",
		["partyLobby"] = "TO THE LOBBY",
		["mateVotedAgain"] = "{1} VOTED PLAY AGAIN",
		["mateVotedLobby"] = "{1} VOTED LOBBY",
		["stillFighting"] = "NOT WHILE YOU FIGHT",
		["finalBanner"] = "THE FINAL TRIAL",
		["impatientBanner"] = "THE CONSTRUCT GROWS IMPATIENT",
		["chatPrefix"] = "THE ADDRESS: "
	}
}