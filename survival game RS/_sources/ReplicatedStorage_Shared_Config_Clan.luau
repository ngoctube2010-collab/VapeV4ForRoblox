local v1 = {
	["GRAY"] = {
		["ink"] = "#A3A5A8"
	},
	["WHITE"] = {
		["ink"] = "#F7F5EF"
	},
	["BLUE"] = {
		["ink"] = "#5AA9FF"
	},
	["GOLD"] = {
		["ink"] = "#F2C94C",
		["gradient"] = nil,
		["rotation"] = 90,
		["gradient"] = {
			{
				["at"] = 0,
				["hex"] = "#FFF0B0"
			},
			{
				["at"] = 0.5,
				["hex"] = "#F2C94C"
			},
			{
				["at"] = 1,
				["hex"] = "#C48A1A"
			}
		}
	},
	["SILVER"] = {
		["ink"] = "#E3E9F0",
		["gradient"] = nil,
		["rotation"] = 90,
		["gradient"] = {
			{
				["at"] = 0,
				["hex"] = "#FFFFFF"
			},
			{
				["at"] = 0.42,
				["hex"] = "#E6ECF3"
			},
			{
				["at"] = 1,
				["hex"] = "#8E9BAA"
			}
		}
	},
	["BRONZE"] = {
		["ink"] = "#E0955A",
		["gradient"] = nil,
		["rotation"] = 90,
		["gradient"] = {
			{
				["at"] = 0,
				["hex"] = "#FFD2AE"
			},
			{
				["at"] = 0.5,
				["hex"] = "#D9874A"
			},
			{
				["at"] = 1,
				["hex"] = "#94531F"
			}
		}
	}
}
for _, v2 in v1 do
	local v3 = v2.gradient
	if v3 then
		for _, v4 in v3 do
			table.freeze(v4)
		end
		table.freeze(v3)
	end
	table.freeze(v2)
end
local v5 = {
	{
		["total"] = 200,
		["tier"] = "iron",
		["count"] = 1
	},
	{
		["total"] = 800,
		["tier"] = "iron",
		["count"] = 2
	},
	{
		["total"] = 2000,
		["tier"] = "construct",
		["count"] = 1
	},
	{
		["total"] = 4000,
		["tier"] = "construct",
		["count"] = 2
	},
	{
		["total"] = 6400,
		["tier"] = "construct",
		["count"] = 3
	}
}
for _, v6 in v5 do
	table.freeze(v6)
end
local v7 = table.freeze
local v8 = {
	["battle"] = nil,
	["points"] = nil,
	["rewards"] = nil,
	["topRanks"] = 3,
	["grantSource"] = "clan",
	["levels"] = nil,
	["maxLevel"] = 3,
	["defaultColour"] = "GRAY",
	["medals"] = nil,
	["colours"] = nil,
	["words"] = nil,
	["call"] = nil,
	["stores"] = nil,
	["battle"] = table.freeze({
		["openHour"] = 15,
		["closeDays"] = 2,
		["closeHour"] = 19,
		["standardOffset"] = -28800,
		["daylightOffset"] = -25200,
		["switchHour"] = 2,
		["writeGraceS"] = 480,
		["raiseGraceS"] = 540,
		["payGraceS"] = 600
	}),
	["points"] = table.freeze({
		["kill"] = 8,
		["place"] = nil,
		["cap"] = 300,
		["place"] = table.freeze({
			50,
			25,
			20,
			15,
			12,
			10,
			8,
			6,
			4,
			2
		})
	}),
	["rewards"] = table.freeze(v5),
	["levels"] = table.freeze({
		[2] = table.freeze({
			["price"] = 5000,
			["colour"] = "WHITE"
		}),
		[3] = table.freeze({
			["price"] = 15000,
			["colour"] = "BLUE"
		})
	}),
	["medals"] = table.freeze({ "GOLD", "SILVER", "BRONZE" }),
	["colours"] = table.freeze(v1),
	["words"] = table.freeze({
		["level"] = "CLAN LEVEL {1}: {2} TAG",
		["crate"] = nil,
		["crates"] = nil,
		["reward"] = "CLAN BATTLE REWARD: {1}",
		["coins"] = "+{1} COINS",
		["paid"] = "CLAN BATTLE OVER: +{1} CLAN POINTS",
		["crate"] = table.freeze({
			["iron"] = "IRON CRATE",
			["construct"] = "CONSTRUCT CRATE"
		}),
		["crates"] = table.freeze({
			["iron"] = "IRON CRATES",
			["construct"] = "CONSTRUCT CRATES"
		})
	}),
	["call"] = table.freeze({
		["enabled"] = true,
		["send"] = true,
		["messageId"] = "94e26649-7f23-804f-b3ad-089bd1f22516",
		["universe"] = 10777148863,
		["preview"] = true,
		["text"] = "{leader} requests help in the {tag} clan battle.",
		["params"] = nil,
		["secretName"] = "sg_notify_key",
		["url"] = "https://apis.roblox.com/cloud/v2/users/{userId}/notifications",
		["launchData"] = "clancall",
		["category"] = "clan_battle_call",
		["afterS"] = 10800,
		["stopS"] = 7200,
		["tickS"] = 30,
		["clansPerTick"] = 3,
		["sendsPerTick"] = 20,
		["scan"] = 50,
		["leaseS"] = 120,
		["recheckS"] = 1800,
		["markEveryS"] = 20,
		["timeoutS"] = 10,
		["tripAfter"] = 5,
		["pauseS"] = 900,
		["optIn"] = nil,
		["stores"] = nil,
		["params"] = table.freeze({
			["leader"] = "leader",
			["tag"] = "tag"
		}),
		["optIn"] = table.freeze({
			["freshS"] = 600
		}),
		["stores"] = table.freeze({
			["key"] = "call:",
			["map"] = "ClanCall"
		})
	}),
	["stores"] = table.freeze({
		["clans"] = "Clans",
		["weekPrefix"] = "ClanWeek_",
		["payLeaseS"] = 300,
		["payPollS"] = 90,
		["boardRows"] = 10,
		["boardCacheS"] = 60,
		["tallyS"] = 45,
		["rewardWeeks"] = 4,
		["raiseRetryS"] = nil,
		["raiseReserve"] = 2,
		["rewardTries"] = 20,
		["rewardEveryS"] = 15,
		["raiseRetryS"] = table.freeze({
			1,
			3,
			8,
			20
		})
	})
}
return v7(v8)