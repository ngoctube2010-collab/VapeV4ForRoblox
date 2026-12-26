return {
	["enabled"] = true,
	["windowS"] = 600,
	["earlyS"] = 120,
	["lanes"] = nil,
	["buckets"] = nil,
	["quit"] = "quit",
	["entryStates"] = nil,
	["store"] = nil,
	["flushS"] = 30,
	["closeWaitS"] = 5,
	["keepDeltaS"] = 600,
	["read"] = nil,
	["lanes"] = {
		"t0",
		"t1",
		"t2",
		"t3",
		"duo"
	},
	["buckets"] = {
		{
			["id"] = "1",
			["to"] = 1
		},
		{
			["id"] = "2",
			["to"] = 2
		},
		{
			["id"] = "3",
			["to"] = 3
		},
		{
			["id"] = "4-5",
			["to"] = 5
		},
		{
			["id"] = "6-10",
			["to"] = 10
		},
		{
			["id"] = "11+",
			["to"] = (1 / 0)
		}
	},
	["entryStates"] = {
		"joining",
		"pairing",
		"queued",
		"matched",
		"teleporting",
		"offline"
	},
	["store"] = {
		["marks"] = "sg_requeue_mark_v1",
		["counts"] = "sg_requeue_v1",
		["markPrefix"] = "u_",
		["markGraceS"] = 60,
		["consumedS"] = 60,
		["hourTtlS"] = 93600,
		["dayTtlS"] = 777600
	},
	["read"] = {
		["page"] = 200,
		["cacheS"] = 60
	}
}