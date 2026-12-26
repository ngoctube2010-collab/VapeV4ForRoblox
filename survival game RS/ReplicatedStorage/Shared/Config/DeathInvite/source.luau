local v1 = {
	["words"] = table.freeze({
		["key"] = "INVITE TO CLAN",
		["busy"] = "ONE MOMENT",
		["sent"] = "INVITED",
		["again"] = "TRY AGAIN"
	}),
	["reasons"] = table.freeze({
		["NoKiller"] = "UNAVAILABLE",
		["Used"] = "INVITED",
		["NotInClan"] = "NO CLAN",
		["NotAllowed"] = "ADMINS ONLY",
		["Full"] = "CLAN FULL",
		["InClan"] = "IN A CLAN",
		["TooMany"] = "TOO MANY INVITES",
		["Gone"] = "UNAVAILABLE",
		["Offline"] = "TRY AGAIN",
		["TooFast"] = "TRY AGAIN",
		["NotReady"] = "TRY AGAIN",
		["Error"] = "TRY AGAIN"
	}),
	["retry"] = table.freeze({
		["Offline"] = true,
		["TooFast"] = true,
		["NotReady"] = true,
		["Error"] = true
	}),
	["ui"] = table.freeze({
		["text"] = 17,
		["face"] = "ConstructInk",
		["ink"] = "Bone",
		["sentInk"] = "ClearGreen",
		["noInk"] = "BoneDim"
	})
}
return table.freeze(v1)