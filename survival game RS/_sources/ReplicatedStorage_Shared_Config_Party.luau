return table.freeze({
	["vote"] = nil,
	["follow"] = nil,
	["regroupS"] = 45,
	["vote"] = table.freeze({
		["windowS"] = 10,
		["stepS"] = 0.25
	}),
	["follow"] = table.freeze({
		["hereTtlS"] = 90,
		["hereEveryS"] = 30,
		["codeTtlS"] = 3600,
		["chaseS"] = 40,
		["chaseEveryS"] = 2,
		["reason"] = "follow"
	})
})